// Toy Q4_0 x Q8_1 row dot (MMVQ-like: one wave32 per output row, lanes stride over 32-elem blocks).
// Compile-only occupancy / ISA probe for gfx1030. Not llama.cpp code; layout mirrors ggml block_q4_0
// (qs[j] = elem j in low nibble, elem j+16 in high nibble) and block_q8_1 (int8 qs[32], half2 ds = {d, d*sum}).
#ifdef NOHIP   // header-free build for Compiler Explorer (-nogpulib -nogpuinc)
typedef unsigned char uint8_t; typedef signed char int8_t; typedef unsigned short uint16_t; typedef unsigned int uint32_t; typedef unsigned long size_t;
#define __global__ __attribute__((global))
#define __device__ __attribute__((device))
#define __forceinline__ __attribute__((always_inline)) inline
#define __launch_bounds__(n) __attribute__((amdgpu_flat_work_group_size(1, n)))
#define __restrict__ __restrict
struct __half { _Float16 x; }; struct __half2 { _Float16 x, y; };
struct float2 { float x, y; };
__device__ __forceinline__ float __half2float(__half h) { return (float)h.x; }
__device__ __forceinline__ float2 __half22float2(__half2 h) { return {(float)h.x, (float)h.y}; }
__device__ __forceinline__ float __low2float(__half2 h) { return (float)h.x; }
__device__ __forceinline__ float __shfl_xor(float v, int m, int) {
  int l = __builtin_amdgcn_mbcnt_lo(~0u, 0);
  return __builtin_bit_cast(float, __builtin_amdgcn_ds_bpermute((l ^ m) << 2, __builtin_bit_cast(int, v))); }
struct { __device__ unsigned get_x() const { return __builtin_amdgcn_workitem_id_x(); } __declspec(property(get = get_x)) unsigned x; } constexpr threadIdx{};
struct { __device__ unsigned get_x() const { return __builtin_amdgcn_workgroup_id_x(); } __declspec(property(get = get_x)) unsigned x; } constexpr blockIdx{};
#else
#include <hip/hip_runtime.h>
#include <hip/hip_fp16.h>
#include <stdint.h>
#endif

struct bq4 { __half d; uint8_t qs[16]; };            // 18 B
struct bq8 { __half2 ds; int8_t qs[32]; };           // 36 B
struct bq8p { __half2 ds; uint32_t yh[4], yl[4]; };  // pre-packed u4 planes (FA-style prologue output)

__device__ __forceinline__ uint32_t ld32(const uint8_t* p) {   // ggml get_int_b2-style 2x16-bit load
  const uint16_t* q = (const uint16_t*)p; return q[0] | (uint32_t(q[1]) << 16);
}
template<int NT> __device__ __forceinline__ float ldd(const bq4* p) {   // block scale
  if constexpr (NT == 2) { uint16_t r = __builtin_nontemporal_load((const uint16_t*)&p->d); return (float)__builtin_bit_cast(_Float16, r); }
  else return __half2float(p->d);
}
template<int NT> __device__ __forceinline__ uint32_t ldw(const uint8_t* p) {
  if constexpr (NT) { const uint16_t* q=(const uint16_t*)p;
    return __builtin_nontemporal_load(q) | (uint32_t(__builtin_nontemporal_load(q+1)) << 16); }
  else return ld32(p);
}
__device__ __forceinline__ void pack_u4(uint32_t u0s, uint32_t u1s, uint32_t& yh, uint32_t& yl) {
  uint32_t u0 = u0s ^ 0x80808080u, u1 = u1s ^ 0x80808080u;     // y+128 in [0,255]
  yh = ((u0 >> 4) & 0x0F0F0F0Fu) | (u1 & 0xF0F0F0F0u);
  yl = (u0 & 0x0F0F0F0Fu) | ((u1 & 0x0F0F0F0Fu) << 4);
}
// exact signed digits: y = 16*a + b + 8 with a = y>>4 (raw high nibble, already signed i4)
// and b = (y & 15) - 8 (low nibble ^ 8). Covers every y in [-128,127]; costs a sum(w_s) term.
__device__ __forceinline__ void pack_i4_exact(uint32_t u0s, uint32_t u1s, uint32_t& ya, uint32_t& yb) {
  ya = ((u0s >> 4) & 0x0F0F0F0Fu) | (u1s & 0xF0F0F0F0u);
  yb = ((u0s & 0x0F0F0F0Fu) | ((u1s & 0x0F0F0F0Fu) << 4)) ^ 0x88888888u;
}
// balanced digits (the rejected single-pass form): t = y+8, y = 16*(t>>4) + ((t&15)-8).
// Only valid for y <= 119 (t must not overflow int8) -> needs Q clamped/requantized to [-119,119].
__device__ __forceinline__ uint32_t add8_bytes(uint32_t x) {        // carry-less per-byte +8
  return ((x & 0x7F7F7F7Fu) + 0x08080808u) ^ (x & 0x80808080u);
}
__device__ __forceinline__ void pack_i4_bal(uint32_t u0s, uint32_t u1s, uint32_t& ya, uint32_t& yb) {
  uint32_t t0 = add8_bytes(u0s), t1 = add8_bytes(u1s);
  ya = ((t0 >> 4) & 0x0F0F0F0Fu) | (t1 & 0xF0F0F0F0u);
  yb = ((t0 & 0x0F0F0F0Fu) | ((t1 & 0x0F0F0F0Fu) << 4)) ^ 0x88888888u;
}

template<int MODE, int NT>   // NT: 0 plain, 1 nontemporal qs words only, 2 nontemporal qs + scale
__global__ void __launch_bounds__(32) row_dot(const bq4* __restrict__ W, const bq8* __restrict__ Y,
                                              const bq8p* __restrict__ YP, float* __restrict__ out, int nb) {
  const bq4* w = W + (size_t)blockIdx.x * nb;
  float acc = 0.f;
  for (int ib = threadIdx.x; ib < nb; ib += 32) {
    const float dw = ldd<NT>(&w[ib]);
    if constexpr (MODE == 0) {            // baseline: nibble unpack + v_dot4_i32_i8 (ggml vec_dot_q4_0_q8_1 shape)
      int s = 0;
#pragma unroll
      for (int q = 0; q < 4; ++q) {
        uint32_t v = ldw<NT>(w[ib].qs + 4*q);
        s = __builtin_amdgcn_sdot4((int)(v & 0x0F0F0F0F), *(const int*)(Y[ib].qs + 4*q), s, false);
        s = __builtin_amdgcn_sdot4((int)((v >> 4) & 0x0F0F0F0F), *(const int*)(Y[ib].qs + 16 + 4*q), s, false);
      }
      float2 ds = __half22float2(Y[ib].ds);
      acc += dw * (ds.x * s - 8.f * ds.y);
    } else if constexpr (MODE == 1 || MODE == 2) {  // udot8: 1 = pack Y per block (O(K)), 2 = Y pre-packed (O(1))
      uint32_t sw = 0, uh = 0, ul = 0;
#pragma unroll
      for (int q = 0; q < 4; ++q) {
        uint32_t v = ldw<NT>(w[ib].qs + 4*q), yh, yl;
        if constexpr (MODE == 1) pack_u4(*(const uint32_t*)(Y[ib].qs + 4*q), *(const uint32_t*)(Y[ib].qs + 16 + 4*q), yh, yl);
        else { yh = YP[ib].yh[q]; yl = YP[ib].yl[q]; }
        sw = __builtin_amdgcn_udot8(v, 0x11111111u, sw, false);
        uh = __builtin_amdgcn_udot8(v, yh, uh, false);
        ul = __builtin_amdgcn_udot8(v, yl, ul, false);
      }
      int s = int((uh << 4) + ul) - int(sw << 7);
      float2 ds = __half22float2(MODE == 1 ? Y[ib].ds : YP[ib].ds);
      acc += dw * (ds.x * s - 8.f * ds.y);
    } else if constexpr (MODE == 3) {     // sdot8 exact: w^8 = q-8 signed, y = 16a+b+8, correction 8*sum(w_s)
      int a = 0, b = 0, sws = 0;
#pragma unroll
      for (int q = 0; q < 4; ++q) {
        int v = (int)(ldw<NT>(w[ib].qs + 4*q) ^ 0x88888888u), ya, yb;
        uint32_t pa, pb; pack_i4_exact(*(const uint32_t*)(Y[ib].qs + 4*q), *(const uint32_t*)(Y[ib].qs + 16 + 4*q), pa, pb);
        ya = (int)pa; yb = (int)pb;
        sws = __builtin_amdgcn_sdot8(v, 0x11111111, sws, false);
        a = __builtin_amdgcn_sdot8(v, ya, a, false);
        b = __builtin_amdgcn_sdot8(v, yb, b, false);
      }
      int s = 16*a + b + 8*sws;           // = sum (q-8)*y exactly
      acc += dw * __low2float(Y[ib].ds) * s;
    } else {                              // MODE 4: balanced (lossy, needs y<=119): no weight-sum term
      int a = 0, b = 0;
#pragma unroll
      for (int q = 0; q < 4; ++q) {
        int v = (int)(ldw<NT>(w[ib].qs + 4*q) ^ 0x88888888u);
        uint32_t pa, pb; pack_i4_bal(*(const uint32_t*)(Y[ib].qs + 4*q), *(const uint32_t*)(Y[ib].qs + 16 + 4*q), pa, pb);
        a = __builtin_amdgcn_sdot8(v, (int)pa, a, false);
        b = __builtin_amdgcn_sdot8(v, (int)pb, b, false);
      }
      acc += dw * __low2float(Y[ib].ds) * (16*a + b);
    }
  }
#pragma unroll
  for (int o = 16; o > 0; o >>= 1) acc += __shfl_xor(acc, o, 32);
  if (threadIdx.x == 0) out[blockIdx.x] = acc;
}

template __global__ void row_dot<0,0>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<1,0>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<2,0>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<3,0>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<4,0>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<0,1>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<1,1>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<0,2>(const bq4*, const bq8*, const bq8p*, float*, int);
template __global__ void row_dot<1,2>(const bq4*, const bq8*, const bq8p*, float*, int);

// NT width check: ggml nt_int_b2 (2 x 16-bit halves) vs nt_int_b4 (one aligned 32-bit word), 4 words per lane.
template<int B4>
__global__ void __launch_bounds__(32) nt_width(const uint8_t* __restrict__ x, uint32_t* __restrict__ out) {
  const uint8_t* p = x + (size_t)(blockIdx.x * 32 + threadIdx.x) * 16;
  uint32_t s = 0;
#pragma unroll
  for (int i = 0; i < 4; ++i) {
    if constexpr (B4) s += __builtin_nontemporal_load((const uint32_t*)p + i);
    else { const uint16_t* q = (const uint16_t*)p;
           s += __builtin_nontemporal_load(q + 2*i) | (uint32_t(__builtin_nontemporal_load(q + 2*i + 1)) << 16); }
  }
  out[blockIdx.x * 32 + threadIdx.x] = s;
}
template __global__ void nt_width<0>(const uint8_t*, uint32_t*);
template __global__ void nt_width<1>(const uint8_t*, uint32_t*);
