// host model: rocBLAS gemvt_warp_reduce (NB=256, wave32, 2-stage shfl_down) vs furnace out_order==2 replay vs xor butterfly
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
static float rnd(int mode){ float r=(float)rand()/RAND_MAX*2-1;
  if(mode==1) r*=ldexpf(1,(rand()%60)-30);           // wide exponents
  if(mode==2) r*=ldexpf(1,-75);                          // products may underflow to -0/denorm
  if(mode==3 && rand()%4==0) r=-0.0f; return r;}
static void shfl_down_reduce(float*v,int n){ // HIP __shfl_down width=warpSize(32): src lane >= 32 -> own value
  for(int off=n/2;off>0;off>>=1){ float t[32]; for(int l=0;l<32;l++) t[l]= (l+off<32)? v[l+off]: v[l]; for(int l=0;l<32;l++) v[l]+=t[l]; } }
static float rocblas(const float*A,const float*x,int m){
  float wave[8][32]; for(int w=0;w<8;w++) for(int l=0;l<32;l++){int tx=w*32+l; float res=0.0f; if(tx<m) res=fmaf(A[tx],x[tx],res); wave[w][l]=res;}
  float ps[32]; for(int i=0;i<32;i++) ps[i]=0.0f;
  for(int w=0;w<8;w++){ float v[32]; memcpy(v,wave[w],sizeof v); shfl_down_reduce(v,32); ps[w]=v[0]; }
  float v[32]; for(int l=0;l<32;l++) v[l]= l<8? ps[l]:0.0f;
  // rocblas_wavefront_reduce<8>: offsets 4,2,1 (width 32 shuffle)
  for(int off=4;off>0;off>>=1){ float t[32]; for(int l=0;l<32;l++) t[l]=(l+off<32)?v[l+off]:v[l]; for(int l=0;l<32;l++) v[l]+=t[l]; }
  return v[0]; }
static float replay(const float*A,const float*x,int S){ float L[8];
  for(int l=0;l<8;l++) L[l]= l<S? fmaf(A[l],x[l],0.0f):0.0f;
  for(int l=0;l<8;l++){ L[l]=L[l]+0.0f; L[l]=L[l]+0.0f; }
  for(int off=4;off>0;off>>=1){ float n[8]; for(int l=0;l<8;l++) n[l]=L[l]+(l+off<8? L[(l+off)%8]:0.0f); memcpy(L,n,sizeof L);} return L[0]; }
static float xorbf(const float*A,const float*x,int S){ float L[32]; for(int l=0;l<32;l++) L[l]= l<S? fmaf(A[l],x[l],0.0f):0.0f;
  for(int off=16;off>0;off>>=1){ float n[32]; for(int l=0;l<32;l++) n[l]=L[l]+L[l^off]; memcpy(L,n,sizeof L);} return L[0]; }
static float seq(const float*A,const float*x,int S){ float r=0.0f; for(int s=0;s<S;s++) r=fmaf(A[s],x[s],r); return r; }
int main(){ srand(1204); int Ss[]={2,3,4,5,6,7,8};
 for(int si=0;si<7;si++){ int S=Ss[si]; long mis_rep=0,mis_xor=0,mis_seq=0,N=0;
  for(int mode=0;mode<4;mode++) for(int t=0;t<50000;t++){ float A[8],x[8]; for(int i=0;i<S;i++){A[i]=rnd(mode);x[i]=rnd(mode);}
   float r=rocblas(A,x,S), a=replay(A,x,S), b=xorbf(A,x,S), c=seq(A,x,S); uint32_t ur,ua,ub,uc; memcpy(&ur,&r,4);memcpy(&ua,&a,4);memcpy(&ub,&b,4);memcpy(&uc,&c,4);
   N++; mis_rep+=ur!=ua; mis_xor+=ur!=ub; mis_seq+=ur!=uc; }
  printf("S=%d trials=%ld  replay!=rocblas:%ld  xor-butterfly!=rocblas:%ld  sequential-fma!=rocblas:%ld\n",S,N,mis_rep,mis_xor,mis_seq);}
}
