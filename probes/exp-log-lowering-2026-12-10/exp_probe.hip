// exp/log lowering probe for gfx1030 (softmax lens). 256 threads, 0 LDS.
#ifdef NOHIP
#define __global__ __attribute__((global))
#define __device__ __attribute__((device))
#define __launch_bounds__(x) __attribute__((amdgpu_flat_work_group_size(1, x)))
static __device__ inline unsigned tid() { return __builtin_amdgcn_workitem_id_x() + __builtin_amdgcn_workgroup_id_x() * 256u; }
static __device__ inline float expf_(float x) { return __builtin_expf(x); }
static __device__ inline float exp2f_(float x) { return __builtin_exp2f(x); }
static __device__ inline float logf_(float x) { return __builtin_logf(x); }
static __device__ inline float log2f_(float x) { return __builtin_log2f(x); }
// Bodies copied from upstream clang __clang_hip_math.h @ llvm-project bb8b6e5d:
// __expf = __builtin_amdgcn_exp2f(0x1.715476p+0f * x); __logf = __builtin_logf(x)
static __device__ inline float fexpf_(float x) { return __builtin_amdgcn_exp2f(0x1.715476p+0f * x); }
static __device__ inline float flogf_(float x) { return __builtin_logf(x); }
#else
#include <hip/hip_runtime.h>
static __device__ inline unsigned tid() { return threadIdx.x + blockIdx.x * 256u; }
static __device__ inline float expf_(float x) { return expf(x); }
static __device__ inline float exp2f_(float x) { return exp2f(x); }
static __device__ inline float logf_(float x) { return logf(x); }
static __device__ inline float log2f_(float x) { return log2f(x); }
static __device__ inline float fexpf_(float x) { return __expf(x); }
static __device__ inline float flogf_(float x) { return __logf(x); }
#endif
extern "C" {
__global__ __launch_bounds__(256) void e0_expf(const float* x, float* y) { unsigned i = tid(); y[i] = expf_(x[i]); }
__global__ __launch_bounds__(256) void e1_fast_expf(const float* x, float* y) { unsigned i = tid(); y[i] = fexpf_(x[i]); }
__global__ __launch_bounds__(256) void e2_exp2f(const float* x, float* y) { unsigned i = tid(); y[i] = exp2f_(x[i]); }
__global__ __launch_bounds__(256) void e3_amdgcn_exp2(const float* x, float* y) { unsigned i = tid(); y[i] = __builtin_amdgcn_exp2f(x[i]); }
__global__ __launch_bounds__(256) void l0_logf(const float* x, float* y) { unsigned i = tid(); y[i] = logf_(x[i]); }
__global__ __launch_bounds__(256) void l1_fast_logf(const float* x, float* y) { unsigned i = tid(); y[i] = flogf_(x[i]); }
__global__ __launch_bounds__(256) void l2_log2f(const float* x, float* y) { unsigned i = tid(); y[i] = log2f_(x[i]); }
__global__ __launch_bounds__(256) void l3_amdgcn_log(const float* x, float* y) { unsigned i = tid(); y[i] = __builtin_amdgcn_logf(x[i]); }
// softmax row: 16 scores per lane, max-subtracted, sum + normalized store
#define ROW(NAME, EXPR) \
__global__ __launch_bounds__(256) void NAME(const float* s, float* p, float scale) { \
  unsigned i = tid(); float v[16]; float m = -3.0e38f; \
  _Pragma("unroll") for (int j = 0; j < 16; ++j) { v[j] = s[i * 16 + j]; m = v[j] > m ? v[j] : m; } \
  float l = 0.f; \
  _Pragma("unroll") for (int j = 0; j < 16; ++j) { float t = v[j] - m; v[j] = EXPR; l += v[j]; } \
  float r = __builtin_amdgcn_rcpf(l); \
  _Pragma("unroll") for (int j = 0; j < 16; ++j) p[i * 16 + j] = v[j] * r; }
ROW(s0_expf, expf_(t * scale))
ROW(s1_fast_expf, fexpf_(t * scale))
ROW(s2_exp2f_log2e, exp2f_(t * (scale * 1.4426950408889634f)))
ROW(s3_amdgcn_exp2_log2e, __builtin_amdgcn_exp2f(t * (scale * 1.4426950408889634f)))
}
