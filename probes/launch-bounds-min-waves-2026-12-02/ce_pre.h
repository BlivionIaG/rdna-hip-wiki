// Header-free shim so the verbatim kernel body compiles with -nogpuinc -nogpulib (Compiler Explorer).
typedef unsigned int uint32_t; typedef unsigned short uint16_t; typedef unsigned char uint8_t; typedef unsigned long size_t;
#define __global__ __attribute__((global))
#define __device__ __attribute__((device))
#define __shared__ __attribute__((shared))
#define __forceinline__ inline __attribute__((always_inline))
#define __align__(n) __attribute__((aligned(n)))
#define INFINITY __builtin_inff()
struct __attribute__((aligned(8))) float2 { float x, y; };
struct __attribute__((aligned(16))) uint4 { unsigned x, y, z, w; };
struct D3 { __device__ unsigned get_x() const; };
#define threadIdx_x __builtin_amdgcn_workitem_id_x()
struct TI { __declspec(property(get = gx)) unsigned x; __device__ unsigned gx() const { return __builtin_amdgcn_workitem_id_x(); } };
struct BI { __declspec(property(get = gx)) unsigned x; __declspec(property(get = gy)) unsigned y; __device__ unsigned gx() const { return __builtin_amdgcn_workgroup_id_x(); } __device__ unsigned gy() const { return __builtin_amdgcn_workgroup_id_y(); } };
struct BD { __declspec(property(get = gx)) unsigned x; __device__ unsigned gx() const { return __builtin_amdgcn_workgroup_size_x(); } };
static __device__ const TI threadIdx; static __device__ const BI blockIdx; static __device__ const BD blockDim;
__device__ inline void __syncthreads() { __builtin_amdgcn_fence(__ATOMIC_RELEASE, "workgroup"); __builtin_amdgcn_s_barrier(); __builtin_amdgcn_fence(__ATOMIC_ACQUIRE, "workgroup"); }
__device__ inline int min(int a, int b) { return a < b ? a : b; }
__device__ inline int max(int a, int b) { return a > b ? a : b; }
__device__ inline float fmaxf(float a, float b) { return __builtin_fmaxf(a, b); }
__device__ inline float fabsf(float a) { return __builtin_fabsf(a); }
__device__ inline float expf(float a) { return __builtin_expf(a); }
__device__ inline float ldexpf(float a, int e) { return __builtin_ldexpf(a, e); }
__device__ inline float frexpf(float a, int* e) { return __builtin_frexpf(a, e); }
__device__ inline bool isfinite(float a) { return __builtin_isfinite(a); }
typedef _Float16 __half;
__device__ inline __half __ushort_as_half(unsigned short u) { return __builtin_bit_cast(__half, u); }
__device__ inline float __half2float(__half h) { return (float) h; }
__device__ inline uint32_t __byte_perm(uint32_t x, uint32_t y, uint32_t s) {
  unsigned long long v = ((unsigned long long) y << 32) | x; uint32_t r = 0;
  for (int i = 0; i < 4; ++i) r |= (uint32_t) ((v >> (8 * ((s >> (4 * i)) & 7))) & 0xff) << (8 * i);
  return r; }
template <int M> __device__ inline float maya_lane_xor(float v) {
  int l = __builtin_amdgcn_mbcnt_lo(~0u, 0);
  return __builtin_bit_cast(float, __builtin_amdgcn_ds_bpermute((l ^ M) << 2, __builtin_bit_cast(int, v))); }
