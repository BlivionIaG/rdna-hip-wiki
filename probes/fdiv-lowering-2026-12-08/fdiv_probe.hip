// FP32 divide / reciprocal / rsqrt lowering probe for gfx1030 (compile-only).
// Each kernel: one element per lane, 256 threads, no LDS. Flags vary per build (see build.sh).
#ifdef NOHIP   // header-free build for Compiler Explorer (-nogpulib -nogpuinc)
#define __global__ __attribute__((global))
#define __device__ __attribute__((device))
#define __forceinline__ __attribute__((always_inline)) inline
#define __launch_bounds__(n) __attribute__((amdgpu_flat_work_group_size(1, n)))
// Same bodies as clang/lib/Headers/__clang_hip_math.h (llvm d5f6842f): __fdividef / __frcp_rn (non-OCML path) are plain '/'
__device__ __forceinline__ float __fdividef(float x, float y) { return x / y; }
__device__ __forceinline__ float sqrtf(float x) { return __builtin_sqrtf(x); }
#else
#include <hip/hip_runtime.h>
#endif
#define TID (__builtin_amdgcn_workgroup_id_x() * 256u + __builtin_amdgcn_workitem_id_x())

// k0: plain a/b (CUDA ports: softmax normalize, mean = sum/n, scale = amax/127)
extern "C" __global__ __launch_bounds__(256) void k0_div(const float* __restrict a, const float* __restrict b, float* __restrict o)
{ unsigned i = TID; o[i] = a[i] / b[i]; }
// k1: __fdividef (CUDA: fast approximate divide). In HIP it is the same '/'.
extern "C" __global__ __launch_bounds__(256) void k1_fdividef(const float* __restrict a, const float* __restrict b, float* __restrict o)
{ unsigned i = TID; o[i] = __fdividef(a[i], b[i]); }
// k2: explicit hardware reciprocal (v_rcp_f32, ~1 ulp, flushes denormal input)
extern "C" __global__ __launch_bounds__(256) void k2_rcp_builtin(const float* __restrict a, const float* __restrict b, float* __restrict o)
{ unsigned i = TID; o[i] = a[i] * __builtin_amdgcn_rcpf(b[i]); }
// k3: 1/x
extern "C" __global__ __launch_bounds__(256) void k3_recip(const float* __restrict b, float* __restrict o)
{ unsigned i = TID; o[i] = 1.0f / b[i]; }
// k4: 1/sqrt(x) (RMSNorm inverse rms)
extern "C" __global__ __launch_bounds__(256) void k4_inv_sqrt(const float* __restrict b, float* __restrict o)
{ unsigned i = TID; o[i] = 1.0f / sqrtf(b[i]); }
// k5: explicit v_rsq_f32
extern "C" __global__ __launch_bounds__(256) void k5_rsq_builtin(const float* __restrict b, float* __restrict o)
{ unsigned i = TID; o[i] = __builtin_amdgcn_rsqf(b[i]); }
// k6: FA-style epilogue, 8 accumulators divided by one row sum l
extern "C" __global__ __launch_bounds__(256) void k6_epi_div8(const float* __restrict acc, const float* __restrict l, float* __restrict o)
{ unsigned i = TID; float d = l[i];
#pragma unroll
  for (int j = 0; j < 8; ++j) o[i * 8 + j] = acc[i * 8 + j] / d; }
// k7: same epilogue, hoisted reciprocal (one 1/l, 8 multiplies)
extern "C" __global__ __launch_bounds__(256) void k7_epi_rcp8(const float* __restrict acc, const float* __restrict l, float* __restrict o)
{ unsigned i = TID; float r = 1.0f / l[i];
#pragma unroll
  for (int j = 0; j < 8; ++j) o[i * 8 + j] = acc[i * 8 + j] * r; }
