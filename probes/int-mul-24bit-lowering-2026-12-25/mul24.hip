// gfx1030 (RDNA2) 24-bit vs 32-bit integer multiply & MAD lowering probe
// Compile: -x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S --offload-arch=gfx1030
#include <stdint.h>
#include <stddef.h>

#define K __attribute__((global)) __attribute__((noinline))
#define D __attribute__((device)) static inline
D unsigned tid_x() { return __builtin_amdgcn_workitem_id_x(); }
D unsigned bid_x() { return __builtin_amdgcn_workgroup_id_x(); }
D unsigned bid_y() { return __builtin_amdgcn_workgroup_id_y(); }

// Same IR intrinsic that ROCm ockl __ockl_mul24_u32 / __ockl_mul24_i32 lower to:
extern "C" __attribute__((device)) uint32_t llvm_mul_u24(uint32_t, uint32_t) __asm__("llvm.amdgcn.mul.u24.i32");
extern "C" __attribute__((device)) int32_t  llvm_mul_i24(int32_t, int32_t)   __asm__("llvm.amdgcn.mul.i24.i32");

D uint32_t c_umul24(uint32_t a, uint32_t b) { return (a & 0xFFFFFFu) * (b & 0xFFFFFFu); }
D int32_t  c_imul24(int32_t a, int32_t b)   { return ((a << 8) >> 8) * ((b << 8) >> 8); }

// 1. Plain divergent 32-bit mul / mad
K void k_u32_mul(uint32_t *out, const uint32_t *a, const uint32_t *b) {
  unsigned i = tid_x();
  out[i] = a[i] * b[i];
}

K void k_u32_mad(uint32_t *out, const uint32_t *a, const uint32_t *b, const uint32_t *c) {
  unsigned i = tid_x();
  out[i] = a[i] * b[i] + c[i];
}

// 2. Thread index x runtime stride (32-bit)
K void k_tid_mul_arg(uint32_t *out, uint32_t stride) {
  unsigned i = tid_x();
  out[i] = i * stride;
}

K void k_tid_mad_arg(uint32_t *out, uint32_t stride, uint32_t base) {
  unsigned i = tid_x();
  out[i] = i * stride + base;
}

K void k_tid_mad_arg_assume(uint32_t *out, uint32_t stride, uint32_t base) {
  __builtin_assume(stride < (1u << 24));
  unsigned i = tid_x();
  out[i] = i * stride + base;
}

K void k_tid_mad_arg_mask24(uint32_t *out, uint32_t stride, uint32_t base) {
  unsigned i = tid_x();
  out[i] = i * (stride & 0xFFFFFFu) + base;
}

K void k_tid_mad_u16_arg(uint32_t *out, uint16_t stride, uint32_t base) {
  unsigned i = tid_x();
  out[i] = i * (uint32_t)stride + base;
}

K void k_tid_mad_u24_intrin(uint32_t *out, uint32_t stride, uint32_t base) {
  unsigned i = tid_x();
  out[i] = llvm_mul_u24(i, stride) + base;
}

K void k_tid_mad_const48(uint32_t *out, uint32_t base) {
  unsigned i = tid_x();
  out[i] = i * 48u + base;
}

K void k_tid_mad_const1000(uint32_t *out, uint32_t base) {
  unsigned i = tid_x();
  out[i] = i * 1000u + base;
}

// 3. Explicit 24-bit idioms (divergent x divergent): plain-C mask/shift vs llvm.amdgcn.mul.{u,i}24
K void k_mask_u24_mul(uint32_t *out, const uint32_t *a, const uint32_t *b) {
  unsigned i = tid_x();
  out[i] = c_umul24(a[i], b[i]);
}

K void k_mask_u24_mad(uint32_t *out, const uint32_t *a, const uint32_t *b, const uint32_t *c) {
  unsigned i = tid_x();
  out[i] = c_umul24(a[i], b[i]) + c[i];
}

K void k_intrin_u24_mad(uint32_t *out, const uint32_t *a, const uint32_t *b, const uint32_t *c) {
  unsigned i = tid_x();
  out[i] = llvm_mul_u24(a[i], b[i]) + c[i];
}

K void k_shift_i24_mad(int32_t *out, const int32_t *a, const int32_t *b, const int32_t *c) {
  unsigned i = tid_x();
  out[i] = c_imul24(a[i], b[i]) + c[i];
}

K void k_intrin_i24_mad(int32_t *out, const int32_t *a, const int32_t *b, const int32_t *c) {
  unsigned i = tid_x();
  out[i] = llvm_mul_i24(a[i], b[i]) + c[i];
}

// 4. Uniform (SGPR) multiply
K void k_uniform_mul(uint32_t *out, uint32_t stride) {
  uint32_t u = bid_x() * stride + bid_y();
  out[tid_x()] = u;
}

K void k_uniform_u24_intrin(uint32_t *out, uint32_t stride) {
  uint32_t u = llvm_mul_u24(bid_x(), stride) + bid_y();
  out[tid_x()] = u;
}

// 5. 64-bit pointer / size_t / int64_t indexing
K void k_ptr_u64_u32stride(float *out, const float *src, uint32_t stride, uint32_t col) {
  unsigned i = tid_x();
  out[i] = src[(uint64_t)i * (uint64_t)stride + col];
}

K void k_ptr_i64_i64stride(float *out, const float *src, int64_t stride, int64_t col) {
  unsigned i = tid_x();
  out[i] = src[(int64_t)i * stride + col];
}

K void k_ptr_u64_mask24(float *out, const float *src, uint32_t stride, uint32_t col) {
  unsigned i = tid_x();
  out[i] = src[(uint64_t)i * (uint64_t)(stride & 0xFFFFFFu) + col];
}

K void k_ptr_u32_u24idx(float *out, const float *src, uint32_t stride, uint32_t col) {
  unsigned i = tid_x();
  uint32_t idx = llvm_mul_u24(i, stride) + col;
  out[i] = src[idx];
}

// 6. 16-bit integer multiply
K void k_u16_mul(uint16_t *out, const uint16_t *a, const uint16_t *b) {
  unsigned i = tid_x();
  out[i] = (uint16_t)(a[i] * b[i]);
}

// 7. Inner-loop multiplicative hash (8 steps, HI2-v6-style)
static constexpr uint32_t kC[8] = {
  0x9e3779u, 0x85ebcau, 0xc2b2aeu, 0x27d4ebu,
  0x165667u, 0x94d049u, 0x6c6227u, 0x517cc1u
};

K void k_loop_u32_hash(uint32_t *out, const uint32_t *in, uint32_t n) {
  unsigned i = tid_x();
  uint32_t x = in[i];
  uint32_t acc = 0;
  for (uint32_t k = 0; k < n; ++k) {
    #pragma unroll
    for (int p = 0; p < 8; ++p) {
      x = x * kC[p] + (uint32_t)(p + 1);
      acc ^= x;
    }
  }
  out[i] = acc;
}

K void k_loop_u24_intrin_hash(uint32_t *out, const uint32_t *in, uint32_t n) {
  unsigned i = tid_x();
  uint32_t x = in[i];
  uint32_t acc = 0;
  for (uint32_t k = 0; k < n; ++k) {
    #pragma unroll
    for (int p = 0; p < 8; ++p) {
      x = llvm_mul_u24(x, kC[p]) + (uint32_t)(p + 1);
      acc ^= x;
    }
  }
  out[i] = acc;
}

K void k_loop_mask24_hash(uint32_t *out, const uint32_t *in, uint32_t n) {
  unsigned i = tid_x();
  uint32_t x = in[i];
  uint32_t acc = 0;
  for (uint32_t k = 0; k < n; ++k) {
    #pragma unroll
    for (int p = 0; p < 8; ++p) {
      x = (x & 0xFFFFFFu) * kC[p] + (uint32_t)(p + 1);
      acc ^= x;
    }
  }
  out[i] = acc;
}
