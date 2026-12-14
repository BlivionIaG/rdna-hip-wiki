#include <stdint.h>
#define __device__ __attribute__((device))
#define __global__ __attribute__((global))
#define __restrict__ __restrict
#define TID __builtin_amdgcn_workitem_id_x()
#define BID __builtin_amdgcn_workgroup_id_x()
#define BDIM __builtin_amdgcn_workgroup_size_x()
static __device__ inline uint32_t __umulhi(uint32_t a, uint32_t b){ return (uint32_t)(((uint64_t)a*b)>>32); }

extern "C" __global__ void k_loop_rt(const float* __restrict__ x, float* __restrict__ o, uint32_t D, uint32_t n){ float acc=0.f; for(uint32_t k=TID;k<n;k+=BDIM){ uint32_t r=k/D, c=k-r*D; acc+=x[r*(D+8)+c]; } o[BID*BDIM+TID]=acc; }
extern "C" __global__ void k_loop_fast(const float* __restrict__ x, float* __restrict__ o, uint32_t D, uint32_t n, uint32_t mp, uint32_t L){ float acc=0.f; for(uint32_t k=TID;k<n;k+=BDIM){ uint32_t r=(__umulhi(k,mp)+k)>>L, c=k-r*D; acc+=x[r*(D+8)+c]; } o[BID*BDIM+TID]=acc; }
extern "C" __global__ void k_loop_carry(const float* __restrict__ x, float* __restrict__ o, uint32_t D, uint32_t n){ float acc=0.f; uint32_t k=TID; uint32_t r=k/D, c=k-r*D; uint32_t S=BDIM, sr=S/D, sc=S-sr*D; for(;k<n;k+=S){ acc+=x[r*(D+8)+c]; r+=sr; c+=sc; if(c>=D){c-=D; r+=1;} } o[BID*BDIM+TID]=acc; }
