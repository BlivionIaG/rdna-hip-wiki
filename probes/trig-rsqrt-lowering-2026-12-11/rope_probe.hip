// RoPE sin/cos + RMSNorm rsqrt lowering probe for gfx1030. 256 threads, 0 LDS.
// Each lane rotates 2 pairs (head_dim 128 = 64 pairs over 32 lanes) of q and k (NeoX layout).
#include <hip/hip_runtime.h>
#define TID (threadIdx.x + blockIdx.x * 256u)
#define LB __launch_bounds__(256)
#ifndef THETA
#define THETA 10000.f
#endif
static __device__ inline void rot(float* q, int base, int i, float c, float s) {
  float x0 = q[base + i], x1 = q[base + i + 64];
  q[base + i] = x0 * c - x1 * s; q[base + i + 64] = x1 * c + x0 * s; }
extern "C" {
// scalar: one angle per lane
LB __global__ void a0_sincosf(const float* x, float* y) { unsigned i = TID; float s, c; sincosf(x[i], &s, &c); y[2*i] = s; y[2*i+1] = c; }
LB __global__ void a1_sinf_cosf(const float* x, float* y) { unsigned i = TID; y[2*i] = sinf(x[i]); y[2*i+1] = cosf(x[i]); }
LB __global__ void a2_fast(const float* x, float* y) { unsigned i = TID; y[2*i] = __sinf(x[i]); y[2*i+1] = __cosf(x[i]); }
LB __global__ void a3_fsincos(const float* x, float* y) { unsigned i = TID; float s, c; __sincosf(x[i], &s, &c); y[2*i] = s; y[2*i+1] = c; }
LB __global__ void a4_amdgcn(const float* x, float* y) { unsigned i = TID; float r = x[i] * 0.15915494309189535f; y[2*i] = __builtin_amdgcn_sinf(r); y[2*i+1] = __builtin_amdgcn_cosf(r); }
LB __global__ void a5_sincospif(const float* x, float* y) { unsigned i = TID; float s, c; sincospif(x[i], &s, &c); y[2*i] = s; y[2*i+1] = c; }
// inv_freq
LB __global__ void f0_powf(float* y, int d) { unsigned i = threadIdx.x; y[i] = powf(THETA, -2.f * (float)i / (float)d); }
LB __global__ void f1_exp2f(float* y, int d) { unsigned i = threadIdx.x; y[i] = exp2f(-2.f * (float)i / (float)d * 13.287712379549449f); }
LB __global__ void f2_amdgcn_exp2(float* y, int d) { unsigned i = threadIdx.x; y[i] = __builtin_amdgcn_exp2f(-2.f * (float)i / (float)d * 13.287712379549449f); }
// full RoPE on q,k: [tok][heads=8][128]; one wave per (tok, head)
#define ROPE(NAME, SC) \
LB __global__ void NAME(float* q, float* k, const int* pos, const float* inv, const float* cache) { \
  unsigned w = TID / 32u, l = threadIdx.x & 31u; unsigned t = w / 8u; int base = w * 128; float p = (float)pos[t]; \
  _Pragma("unroll") for (int h = 0; h < 2; ++h) { int i = l + 32 * h; float s, c; SC; rot(q, base, i, c, s); rot(k, base, i, c, s); } }
ROPE(r0_cache, (c = cache[pos[t] * 128 + i], s = cache[pos[t] * 128 + 64 + i]))
ROPE(r1_sincosf, sincosf(p * inv[i], &s, &c))
ROPE(r2_fast, (s = __sinf(p * inv[i]), c = __cosf(p * inv[i])))
ROPE(r3_amdgcn, (s = __builtin_amdgcn_sinf(p * inv[i] * 0.15915494309189535f), c = __builtin_amdgcn_cosf(p * inv[i] * 0.15915494309189535f)))
ROPE(r4_rev_fract, { float r = p * (inv[i] * 0.15915494309189535f); r = r - floorf(r); s = __builtin_amdgcn_sinf(r); c = __builtin_amdgcn_cosf(r); })
// RMSNorm: 128 elems per wave (4 per lane), sum of squares reduced by caller (given), one rsqrt per lane
#define NORM(NAME, EXPR) \
LB __global__ void NAME(const float* x, const float* ss, const float* w, float* y, float eps) { \
  unsigned i = TID; float v = ss[i / 32u] * (1.f / 128.f) + eps; float r = EXPR; \
  _Pragma("unroll") for (int j = 0; j < 4; ++j) y[i * 4 + j] = x[i * 4 + j] * r * w[(i & 31u) * 4 + j]; }
NORM(n0_rsqrtf, rsqrtf(v))
NORM(n1_one_over_sqrtf, 1.f / sqrtf(v))
NORM(n2_amdgcn_rsq, __builtin_amdgcn_rsqf(v))
NORM(n3_frsqrt_rn, __frsqrt_rn(v))
NORM(n4_sqrtf_only, sqrtf(v))
}
