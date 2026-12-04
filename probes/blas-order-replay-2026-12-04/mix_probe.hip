#include <hip/hip_runtime.h>
#include <cstdint>
#define WARP_SIZE 32
#define GGML_CUDA_MIX_PREP_MAX_STATES 8
#define GGML_CUDA_MIX_ATTN_MAX_Q 8
static constexpr __device__ int ggml_cuda_get_physical_warp_size(){return 32;}
static __device__ __forceinline__ float ggml_cuda_shfl_xor(float x,int o,int w){return __shfl_xor(x,o,w);}
template<int width = WARP_SIZE> static __device__ __forceinline__ float warp_reduce_sum(float x){
#pragma unroll
 for(int offset=width/2;offset>0;offset>>=1) x+=ggml_cuda_shfl_xor(x,offset,width); return x;}
template<int width = WARP_SIZE> static __device__ __forceinline__ float warp_reduce_max(float x){
#pragma unroll
 for(int offset=width/2;offset>0;offset>>=1) x=fmaxf(x,ggml_cuda_shfl_xor(x,offset,width)); return x;}
static __device__ __forceinline__ void ggml_cuda_mad(float & acc, const float v, const float u){acc+=v*u;}
struct ggml_cuda_mix_prep_srcs { const float * ptr[8]; int64_t stride[8]; float * raw[8]; bool copy[8]; };
struct ggml_cuda_mix_attn_args { ggml_cuda_mix_prep_srcs srcs; const float * query; int64_t query_stride; float * out;
 int64_t ncols, nstates, nq, ntok; float eps, scale; int score_block; int out_order; };
template <int score_block, int S_T, int NQ_T, int OO>
static __global__ void __launch_bounds__(1024, 1) mix_attn_f32(const ggml_cuda_mix_attn_args a) {
    const int t   = blockIdx.x;
    const int tid = threadIdx.x;
    const int E   = a.ncols;
    const int S   = S_T  ? S_T  : a.nstates;
    const int nq  = NQ_T ? NQ_T : a.nq;
    constexpr int MS = S_T  ? S_T  : GGML_CUDA_MIX_PREP_MAX_STATES;
    constexpr int MQ = NQ_T ? NQ_T : GGML_CUDA_MIX_ATTN_MAX_Q;

    constexpr int warp_size = ggml_cuda_get_physical_warp_size();
    constexpr int ngroups   = 1024/score_block;
    constexpr int nrounds   = (MS + ngroups - 1)/ngroups;

    __shared__ float s_scale[GGML_CUDA_MIX_PREP_MAX_STATES];
    __shared__ float s_red[GGML_CUDA_MIX_PREP_MAX_STATES*GGML_CUDA_MIX_ATTN_MAX_Q][32];
    __shared__ float s_p[GGML_CUDA_MIX_ATTN_MAX_Q][GGML_CUDA_MIX_PREP_MAX_STATES];
    extern __shared__ float s_x[]; // the raw states, [S][E]

    const float * q    = a.query + (int64_t) t*a.query_stride;
    const int     warp = tid / warp_size;
    const int     lane = tid % warp_size;

    // norms of all states at once, each as block_reduce<SUM, 1024> in mix_prep_f32<true>:
    // the per-thread partial, the warp butterfly, then the 32 warp sums reduced by one warp
    {
        float tmp[MS];
#pragma unroll
        for (int s = 0; s < MS; ++s) {
            tmp[s] = 0.0f;
            if (s < S && tid < E/4) {
                const float * x = a.srcs.ptr[s] + (int64_t) t*a.srcs.stride[s];
                const float4 xs = make_float4(x[4*tid + 0], x[4*tid + 1], x[4*tid + 2], x[4*tid + 3]);
                tmp[s] += xs.x*xs.x + xs.y*xs.y + xs.z*xs.z + xs.w*xs.w;
                float * xd = s_x + s*E + 4*tid;
                xd[0] = xs.x; xd[1] = xs.y; xd[2] = xs.z; xd[3] = xs.w;
            }
        }
#pragma unroll
        for (int s = 0; s < MS; ++s) {
            if (s < S) {
                const float v = warp_reduce_sum(tmp[s]);
                if (lane == 0) {
                    s_red[s][warp] = v;
                }
            }
        }
        __syncthreads();
        if (warp < S) {
            const float v = warp_reduce_sum(s_red[warp][lane]);
            if (lane == 0) {
                s_scale[warp] = rsqrtf(v / E + a.eps);
            }
        }
        __syncthreads();
    }

    // scores, each (state, query) as one mul_mat_vec_f<float, float, nq, score_block> block: group g takes
    // the states g, g + ngroups, ...; the cross-warp sums sit in a zero-padded row of 32
    {
        const int g  = tid / score_block;
        const int gt = tid % score_block;
        for (int k = tid; k < S*nq*32; k += 1024) {
            (&s_red[0][0])[k] = 0.0f;
        }
        __syncthreads();
        float sumf[nrounds][MQ];
#pragma unroll
        for (int r = 0; r < nrounds; ++r) {
#pragma unroll
            for (int j = 0; j < MQ; ++j) {
                sumf[r][j] = 0.0f;
            }
            const int s = g + r*ngroups;
            if (s < S) {
                const float * x     = s_x + s*E;
                const float   scale = s_scale[s];
                for (int col2 = gt; col2 < E/2; col2 += score_block) {
                    const float2 tmpx = make_float2(scale * x[2*col2 + 0], scale * x[2*col2 + 1]);
#pragma unroll
                    for (int j = 0; j < MQ; ++j) {
                        if (j < nq) {
                            const float2 tmpy = make_float2(q[j*E + 2*col2 + 0], q[j*E + 2*col2 + 1]);
                            ggml_cuda_mad(sumf[r][j], tmpx.x, tmpy.x);
                            ggml_cuda_mad(sumf[r][j], tmpx.y, tmpy.y);
                        }
                    }
                }
            }
        }
#pragma unroll
        for (int r = 0; r < nrounds; ++r) {
            const int s = g + r*ngroups;
#pragma unroll
            for (int j = 0; j < MQ; ++j) {
                if (s < S && j < nq) {
                    const float v = warp_reduce_sum<warp_size>(sumf[r][j]);
                    if (score_block > warp_size) {
                        if (lane == 0) {
                            s_red[s*nq + j][gt/warp_size] = v;
                        }
                    } else if (gt == 0) {
                        s_p[j][s] = v;
                    }
                }
            }
        }
        __syncthreads();
        if (score_block > warp_size) {
            for (int c = warp; c < S*nq; c += 1024/warp_size) {
                const float v = warp_reduce_sum<warp_size>(s_red[c][lane]);
                if (lane == 0) {
                    s_p[c % nq][c / nq] = v;
                }
            }
        }
        __syncthreads();
    }

    // softmax over the states, as soft_max_f32 with one warp, no mask and no sinks
    {
        const int w  = tid / WARP_SIZE;
        const int ln = tid % WARP_SIZE;
        if (w < nq) {
            const float * mask = nullptr;
            float max_val = -INFINITY;
            float val     = 0.0f;
            if (ln < S) {
                val = s_p[w][ln]*a.scale + (mask ? mask[ln] : 0.0f);
                max_val = max(max_val, val);
            }
            max_val = warp_reduce_max(max_val);
            float tmp = 0.0f;
            if (ln < S) {
                val = expf(val - max_val);
                tmp += val;
            }
            tmp = warp_reduce_sum(tmp);
            const float inv_sum = 1.0f / tmp;
            if (ln < S) {
                s_p[w][ln] = val * inv_sum;
            }
        }
    }
    __syncthreads();

    // out[e, j] = sum_s norm[s, e] p[j, s]
    float * out = a.out + (int64_t) t*E*nq;
    for (int e = tid; e < E; e += 1024) {
        float v[MS];
#pragma unroll
        for (int s = 0; s < MS; ++s) {
            if (s < S) {
                v[s] = s_scale[s] * s_x[s*E + e];
            }
        }
#pragma unroll
        for (int j = 0; j < MQ; ++j) {
            if (j >= nq) {
                break;
            }
            float r;
            if ((OO >= 0 ? OO : a.out_order) == 1) {
                r = 0.0f;
#pragma unroll
                for (int s = 0; s < MS; ++s) {
                    if (s < S) {
                        r = fmaf(v[s], s_p[j][s], r);
                    }
                }
            } else if ((OO >= 0 ? OO : a.out_order) == 2) {
                // rocBLAS gemvt_warp_reduce: thread s < S holds fma(A[s], x[s], 0), the others 0, then the 32-lane
                // shuffle-down reduction (the lanes past 8 only ever add zeros); checked against hipBLAS for 2..8 tokens.
                // The fma keeps each product rounded on its own (a plain product could be contracted into the tree),
                // the clamped index only keeps the array access constant
                float lanes[8];
#pragma unroll
                for (int l = 0; l < 8; ++l) {
                    lanes[l] = l < MS && l < S ? fmaf(v[l < MS ? l : 0], s_p[j][l < MS ? l : 0], 0.0f) : 0.0f;
                }
#pragma unroll
                for (int l = 0; l < 8; ++l) {
                    lanes[l] = lanes[l] + 0.0f; // offset 16
                    lanes[l] = lanes[l] + 0.0f; // offset 8
                }
#pragma unroll
                for (int off = 4; off > 0; off >>= 1) {
                    float nxt[8];
#pragma unroll
                    for (int l = 0; l < 8; ++l) {
                        nxt[l] = lanes[l] + (l + off < 8 ? lanes[(l + off) % 8] : 0.0f);
                    }
#pragma unroll
                    for (int l = 0; l < 8; ++l) {
                        lanes[l] = nxt[l];
                    }
                }
                r = lanes[0];
            } else {
                // mul_mat_vec_f<float, float, nq, 32>: lane l < S/2 holds mad(mad(0, x[2l], y[2l]), x[2l+1], y[2l+1])
                float lanes[8];
#pragma unroll
                for (int l = 0; l < 8; ++l) {
                    float acc = 0.0f;
                    if (2*l + 1 < MS && 2*l < S) {
                        ggml_cuda_mad(acc, v[2*l + 0], s_p[j][2*l + 0]);
                        ggml_cuda_mad(acc, v[2*l + 1], s_p[j][2*l + 1]);
                    }
                    lanes[l] = acc;
                }
                // the xor butterfly of warp_reduce_sum: offsets 16 and 8 pair these lanes with zero lanes
#pragma unroll
                for (int l = 0; l < 8; ++l) {
                    lanes[l] = lanes[l] + 0.0f;
                    lanes[l] = lanes[l] + 0.0f;
                }
#pragma unroll
                for (int off = 4; off > 0; off >>= 1) {
                    float nxt[8];
#pragma unroll
                    for (int l = 0; l < 8; ++l) {
                        nxt[l] = lanes[l] + lanes[l ^ off];
                    }
#pragma unroll
                    for (int l = 0; l < 8; ++l) {
                        lanes[l] = nxt[l];
                    }
                }
                r = lanes[0];
            }
            out[j*E + e] = r;
        }
    }
}


#define I(S,Q,O) template __global__ void mix_attn_f32<256,S,Q,O>(const ggml_cuda_mix_attn_args);
I(3,1,0) I(3,1,1) I(3,1,2) I(3,1,-1) I(5,1,0) I(5,1,1) I(5,1,2) I(5,1,-1) I(0,0,-1) I(4,1,0) I(4,1,-1)

// rocBLAS-shaped replica: rocblas_gemvt_warp_reduce_kernel<NB=256> calc + rocblas_dot_block_reduce<32,256>
template <int N> __device__ float wf_reduce(float v){
#pragma unroll
 for(int o=N/2;o>0;o>>=1) v+=__shfl_down(v,o); return v;}
extern "C" __global__ void __launch_bounds__(256) gemvt_wr_replica(int m,float alpha,const float* __restrict__ A,int lda,const float* __restrict__ x,float* __restrict__ y){
 int tx=threadIdx.x, col=blockIdx.x; if(tx<m) A+=tx; A+=col*lda; float res=0; int m_full=(m/256)*256;
 for(int i=0;tx+i<m_full;i+=256) res+=A[i]*x[tx+i];
 if(tx+m_full<m) res+=A[m_full]*x[tx+m_full];
 __shared__ float psums[32]; int wf=tx/32, wl=tx%32; if(wf==0) psums[wl]=0; __syncthreads();
 res=wf_reduce<32>(res); if(wl==0) psums[wf]=res; __syncthreads();
 res=(tx<8)?psums[wl]:0.f; if(wf==0) res=wf_reduce<8>(res);
 if(tx==0) y[col]=alpha*res; }
