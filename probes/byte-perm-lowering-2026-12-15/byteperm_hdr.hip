// Same old-__byte_perm runtime-selector case, through the real HIP header (hipcc 5.7.1).
#include <hip/hip_runtime.h>
extern "C" __global__ void k_hdr_bp_rt(const unsigned* a, const unsigned* b, unsigned* o, unsigned s) {
  unsigned i = blockIdx.x * blockDim.x + threadIdx.x; o[i] = __byte_perm(a[i], b[i], s); }
extern "C" __global__ __launch_bounds__(256) void k_hdr_bp_rt_lb256(const unsigned* a, const unsigned* b, unsigned* o, unsigned s) {
  unsigned i = blockIdx.x * blockDim.x + threadIdx.x; o[i] = __byte_perm(a[i], b[i], s); }
extern "C" __global__ void k_hdr_bp_const(const unsigned* a, const unsigned* b, unsigned* o) {
  unsigned i = blockIdx.x * blockDim.x + threadIdx.x; o[i] = __byte_perm(a[i], b[i], 0x5140); }
