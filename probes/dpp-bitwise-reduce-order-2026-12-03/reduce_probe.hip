// Probe: wave32 float sum/max reductions on gfx1030 in warp_sum order (xor 16,8,4,2,1).
// Header-free (-nogpuinc -nogpulib) so the same text compiles on Compiler Explorer and on the box.
// VARIANT selects the reduction; NV independent values are reduced per lane (like Strata's s0[j]/s1[j]).
#ifndef NV
#define NV 4
#endif
#define __global__ __attribute__((global))
#define __device__ __attribute__((device))
#define FI inline __attribute__((always_inline))
typedef unsigned int u32;
__device__ FI int   f2i(float f) { return __builtin_bit_cast(int, f); }
__device__ FI float i2f(int i)   { return __builtin_bit_cast(float, i); }

// (a) hipcc 5.7.1 header form (/usr/include/hip/amd_detail/amd_warp_functions.h:403): mbcnt_hi(mbcnt_lo) lane id,
//     out-of-width select, ds_bpermute.
__device__ FI float shfl_xor_old(float v, int m, int width = 32) {
  int self = __builtin_amdgcn_mbcnt_hi(-1, __builtin_amdgcn_mbcnt_lo(-1, 0));
  int index = self ^ m;
  index = index >= ((self + width) & ~(width - 1)) ? self : index;
  return i2f(__builtin_amdgcn_ds_bpermute(index << 2, f2i(v)));
}
// (b) current ROCm/rocm-systems header form (amd_warp_functions.h:523 @ f6f2c21b): wave32 lane id = mbcnt_lo,
//     __builtin_amdgcn_wave_shuffle when the compiler has it, else ds_bpermute.
__device__ FI float shfl_xor_new(float v, int m) {
  const int width = 32;  // wave32 (gfx1030 default); header reads warpSize
  int self = __builtin_amdgcn_mbcnt_lo(-1, 0);
  int index = self ^ m;
  index = index >= ((self + width) & ~(width - 1)) ? self : index;
#if __has_builtin(__builtin_amdgcn_wave_shuffle)
  return i2f(__builtin_amdgcn_wave_shuffle(f2i(v), index));
#else
  return i2f(__builtin_amdgcn_ds_bpermute(index << 2, f2i(v)));
#endif
}
__device__ FI float shfl_down_old(float v, int d, int width = 32) {
  int self = __builtin_amdgcn_mbcnt_hi(-1, __builtin_amdgcn_mbcnt_lo(-1, 0));
  int index = self + d;
  index = (int)((self & (width - 1)) + d) >= width ? self : index;
  return i2f(__builtin_amdgcn_ds_bpermute(index << 2, f2i(v)));
}
// (c) raw lane xor, no width bounds check (Strata/maya-style helper)
__device__ FI float shfl_xor_raw(float v, int m) {
  int self = __builtin_amdgcn_mbcnt_lo(-1, 0);
  return i2f(__builtin_amdgcn_ds_bpermute((self ^ m) << 2, f2i(v)));
}
#define DPP(v, ctrl) i2f(__builtin_amdgcn_update_dpp(0, f2i(v), ctrl, 0xf, 0xf, false))
#define MDPP(v, ctrl) i2f(__builtin_amdgcn_mov_dpp(f2i(v), ctrl, 0xf, 0xf, true))
#define PX16S(v) i2f(__builtin_amdgcn_permlanex16(f2i(v), f2i(v), 0x76543210, 0xfedcba98, false, false))
#define PX16(v) i2f(__builtin_amdgcn_permlanex16(0, f2i(v), 0x76543210, 0xfedcba98, false, false))

__device__ FI float red(float v) {
#if VARIANT == 0      // warp_sum, old header: 5 x shfl_xor
  for (int o = 16; o > 0; o >>= 1) v += shfl_xor_old(v, o);
#elif VARIANT == 1    // warp_sum, current header
  for (int o = 16; o > 0; o >>= 1) v += shfl_xor_new(v, o);
#elif VARIANT == 8    // warp_sum with the raw lane-xor helper (no bounds select)
  for (int o = 16; o > 0; o >>= 1) v += shfl_xor_raw(v, o);
#elif VARIANT == 2    // Strata exp_dpp_sum32 (patch 0008): permlanex16, xor 8/4 still shuffles, quad_perm 0x4E/0xB1
  v += PX16(v); v += shfl_xor_old(v, 8); v += shfl_xor_old(v, 4); v += DPP(v, 0x4E); v += DPP(v, 0xB1);
#elif VARIANT == 3    // same order, all VALU: permlanex16, row_xmask:8 (0x168), row_xmask:4 (0x164), quad_perm 0x4E, 0xB1
  v += PX16(v); v += DPP(v, 0x168); v += DPP(v, 0x164); v += DPP(v, 0x4E); v += DPP(v, 0xB1);
#elif VARIANT == 7    // as 3, but mov_dpp(bound_ctrl=1, no old) and permlanex16 old = v: lets DPPCombine drop the old=0 copies
  v += PX16S(v); v += MDPP(v, 0x168); v += MDPP(v, 0x164); v += MDPP(v, 0x4E); v += MDPP(v, 0xB1);
#elif VARIANT == 4    // same order, row_ror:8 (0x128) for xor 8 (lane (j+8)%16 == j^8)
  v += PX16(v); v += DPP(v, 0x128); v += DPP(v, 0x164); v += DPP(v, 0x4E); v += DPP(v, 0xB1);
#elif VARIANT == 5    // ascending order (row_xmask 1,2,4,8 then permlanex16): NOT warp_sum's grouping
  v += DPP(v, 0x161); v += DPP(v, 0x162); v += DPP(v, 0x164); v += DPP(v, 0x168); v += PX16(v);
#elif VARIANT == 6    // shfl_down tree, result valid in lane 0
  for (int o = 16; o > 0; o >>= 1) v += shfl_down_old(v, o);
#elif VARIANT == 10   // max, old header shuffles
  for (int o = 16; o > 0; o >>= 1) v = __builtin_fmaxf(v, shfl_xor_old(v, o));
#elif VARIANT == 11   // max, all VALU same order
  v = __builtin_fmaxf(v, PX16(v)); v = __builtin_fmaxf(v, DPP(v, 0x168)); v = __builtin_fmaxf(v, DPP(v, 0x164));
  v = __builtin_fmaxf(v, DPP(v, 0x4E)); v = __builtin_fmaxf(v, DPP(v, 0xB1));
#else
#error VARIANT
#endif
  return v;
}

extern "C" __global__ void __attribute__((amdgpu_flat_work_group_size(1, 256)))
k(const float* __restrict__ in, float* __restrict__ out) {
  u32 t = __builtin_amdgcn_workitem_id_x(), b = __builtin_amdgcn_workgroup_id_x();
  float v[NV];
#pragma unroll
  for (int j = 0; j < NV; ++j) v[j] = in[(b * NV + j) * 256 + t];
#pragma unroll
  for (int j = 0; j < NV; ++j) v[j] = red(v[j]);
  if ((t & 31) == 0) {
#pragma unroll
    for (int j = 0; j < NV; ++j) out[(b * NV + j) * 8 + (t >> 5)] = v[j];
  }
}
