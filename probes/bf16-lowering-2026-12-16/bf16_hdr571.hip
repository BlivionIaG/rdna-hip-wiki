// Same ops through the real Debian HIP 5.7.1 header (struct __hip_bfloat16, manual RNE in __float2bfloat16).
#include <hip/hip_runtime.h>
#include <hip/hip_bf16.h>
#define K extern "C" __global__ __launch_bounds__(256)
#define TID (blockIdx.x*256u + threadIdx.x)
K void k_hdr_hadd(const __hip_bfloat16* __restrict__ a, const __hip_bfloat16* __restrict__ b, __hip_bfloat16* __restrict__ y){unsigned i=TID; y[i]=__hadd(a[i],b[i]);}
K void k_hdr_hfma(const __hip_bfloat16* __restrict__ a, const __hip_bfloat16* __restrict__ b, const __hip_bfloat16* __restrict__ c, __hip_bfloat16* __restrict__ y){unsigned i=TID; y[i]=__hfma(a[i],b[i],c[i]);}
K void k_hdr_hfma2(const __hip_bfloat162* __restrict__ a, const __hip_bfloat162* __restrict__ b, const __hip_bfloat162* __restrict__ c, __hip_bfloat162* __restrict__ y){unsigned i=TID; y[i]=__hfma2(a[i],b[i],c[i]);}
K void k_hdr_hmax(const __hip_bfloat16* __restrict__ a, const __hip_bfloat16* __restrict__ b, __hip_bfloat16* __restrict__ y){unsigned i=TID; y[i]=__hmax(a[i],b[i]);}
