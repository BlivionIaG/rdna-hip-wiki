#include <stdint.h>
#define __device__ __attribute__((device))
#define __global__ __attribute__((global))
#define __restrict__ __restrict
#define TID __builtin_amdgcn_workitem_id_x()
#define BID __builtin_amdgcn_workgroup_id_x()
#define BDIM __builtin_amdgcn_workgroup_size_x()
static __device__ inline uint32_t __umulhi(uint32_t a, uint32_t b){ return (uint32_t)(((uint64_t)a*b)>>32); }
extern "C" __global__ void k_udiv_rt(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; o[i]=a[i]/d; }
extern "C" __global__ void k_urem_rt(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; o[i]=a[i]%d; }
extern "C" __global__ void k_udivrem_rt(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; uint32_t x=a[i]; o[2*i]=x/d; o[2*i+1]=x%d; }
extern "C" __global__ void k_sdiv_rt(const int32_t* __restrict__ a, int32_t* __restrict__ o, int32_t d){ uint32_t i=BID*BDIM+TID; o[i]=a[i]/d; }
extern "C" __global__ void k_udiv_const(const uint32_t* __restrict__ a, uint32_t* __restrict__ o){ uint32_t i=BID*BDIM+TID; o[i]=a[i]/96u; }
extern "C" __global__ void k_udiv_vv(const uint32_t* __restrict__ a, const uint32_t* __restrict__ b, uint32_t* __restrict__ o){ uint32_t i=BID*BDIM+TID; o[i]=a[i]/b[i]; }
extern "C" __global__ void k_udiv64_rt(const uint64_t* __restrict__ a, uint64_t* __restrict__ o, uint64_t d){ uint32_t i=BID*BDIM+TID; o[i]=a[i]/d; }
// ggml-style fastdiv: mp,L precomputed on host; q = (umulhi(n,mp)+n)>>L
extern "C" __global__ void k_fastdiv(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t mp, uint32_t L, uint32_t d){ uint32_t i=BID*BDIM+TID; uint32_t n=a[i]; uint32_t q=(__umulhi(n,mp)+n)>>L; o[2*i]=q; o[2*i+1]=n-q*d; }
// float-reciprocal trick (exact only for n,d < 2^22 or so)
extern "C" __global__ void k_fdiv_trick(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, float rd){ uint32_t i=BID*BDIM+TID; o[i]=(uint32_t)((float)a[i]*rd); }
// index decode i -> (t,h,d) with runtime H, D (typical KV / rope indexing): 2 divmods
extern "C" __global__ void k_decode_rt(const float* __restrict__ x, float* __restrict__ o, uint32_t H, uint32_t D, uint32_t sT, uint32_t sH){ uint32_t i=BID*BDIM+TID; uint32_t d=i%D; uint32_t r=i/D; uint32_t h=r%H; uint32_t t=r/H; o[i]=x[t*sT+h*sH+d]; }
extern "C" __global__ void k_decode_fast(const float* __restrict__ x, float* __restrict__ o, uint32_t H, uint32_t D, uint32_t sT, uint32_t sH, uint32_t mD, uint32_t LD, uint32_t mH, uint32_t LH){ uint32_t i=BID*BDIM+TID; uint32_t r=(__umulhi(i,mD)+i)>>LD; uint32_t d=i-r*D; uint32_t t=(__umulhi(r,mH)+r)>>LH; uint32_t h=r-t*H; o[i]=x[t*sT+h*sH+d]; }
// grid-mapped decode: blockIdx carries (t,h), threadIdx carries d -> no divide at all
extern "C" __global__ void k_decode_grid(const float* __restrict__ x, float* __restrict__ o, uint32_t D, uint32_t sT, uint32_t sH){ uint32_t d=TID, h=BID, t=__builtin_amdgcn_workgroup_id_y(); uint32_t G=__builtin_amdgcn_grid_size_x()/BDIM; o[(t*G+h)*D+d]=x[t*sT+h*sH+d]; }
// templated D (constexpr) -> magic mul / shift
template<uint32_t D> __global__ void k_decode_tpl(const float* __restrict__ x, float* __restrict__ o, uint32_t H, uint32_t sT, uint32_t sH){ uint32_t i=BID*BDIM+TID; uint32_t d=i%D; uint32_t r=i/D; uint32_t h=r%H; uint32_t t=r/H; o[i]=x[t*sT+h*sH+d]; }
template __global__ void k_decode_tpl<128>(const float* __restrict__, float* __restrict__, uint32_t, uint32_t, uint32_t);
template __global__ void k_decode_tpl<80>(const float* __restrict__, float* __restrict__, uint32_t, uint32_t, uint32_t);
