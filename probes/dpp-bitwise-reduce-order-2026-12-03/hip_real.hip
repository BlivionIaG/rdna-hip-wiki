// Real HIP headers: what __shfl_xor / __shfl_down lower to (compile with the local hipcc 5.7.1).
#include <hip/hip_runtime.h>
__device__ __forceinline__ float warp_sum(float v) {
#pragma unroll
  for (int o = 16; o > 0; o >>= 1) v += __shfl_xor(v, o, 32);
  return v;
}
__device__ __forceinline__ float warp_sum_down(float v) {
#pragma unroll
  for (int o = 16; o > 0; o >>= 1) v += __shfl_down(v, o, 32);
  return v;
}
extern "C" __global__ void __launch_bounds__(256) k_xor(const float* in, float* out) {
  float v = warp_sum(in[blockIdx.x * 256 + threadIdx.x]);
  if ((threadIdx.x & 31) == 0) out[blockIdx.x * 8 + (threadIdx.x >> 5)] = v;
}
extern "C" __global__ void __launch_bounds__(256) k_down(const float* in, float* out) {
  float v = warp_sum_down(in[blockIdx.x * 256 + threadIdx.x]);
  if ((threadIdx.x & 31) == 0) out[blockIdx.x * 8 + (threadIdx.x >> 5)] = v;
}
