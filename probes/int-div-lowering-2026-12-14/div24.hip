#include <stdint.h>
#define __device__ __attribute__((device))
#define __global__ __attribute__((global))
#define __restrict__ __restrict
#define TID __builtin_amdgcn_workitem_id_x()
#define BID __builtin_amdgcn_workgroup_id_x()
#define BDIM __builtin_amdgcn_workgroup_size_x()
static __device__ inline uint32_t __umulhi(uint32_t a, uint32_t b){ return (uint32_t)(((uint64_t)a*b)>>32); }

extern "C" __global__ void k_udiv_rt(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; o[i]=a[i]/d; }
extern "C" __global__ void k_udiv_24(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; o[i]=(a[i]&0xffffffu)/(d&0xffffffu); }
extern "C" __global__ void k_udivrem_24(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; uint32_t x=a[i]&0xffffffu, y=d&0xffffffu; o[2*i]=x/y; o[2*i+1]=x%y; }
extern "C" __global__ void k_udiv_16(const uint32_t* __restrict__ a, uint32_t* __restrict__ o, uint32_t d){ uint32_t i=BID*BDIM+TID; o[i]=(uint16_t)a[i]/(uint16_t)d; }
