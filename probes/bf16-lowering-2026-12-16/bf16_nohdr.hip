// bf16 math lowering probe (2026-12-16). No HIP headers: CE clang-rocm-* has no device libs.
// __bf16 / ext_vector __bf16 is exactly what ROCm 7.14 amd_hip_bf16.h (rocm-systems 81f82fee)
// lowers __hadd/__hmul/__hfma/__hfma2 to: native __bf16 operators and __builtin_elementwise_fma.
#define __global__ __attribute__((global))
#define K extern "C" __global__ __attribute__((amdgpu_flat_work_group_size(1,256)))
#define TID (__builtin_amdgcn_workgroup_id_x()*256u + __builtin_amdgcn_workitem_id_x())
typedef __bf16   bf2 __attribute__((ext_vector_type(2)));
typedef _Float16 h2  __attribute__((ext_vector_type(2)));
typedef short    s2  __attribute__((ext_vector_type(2)));
struct U4 { unsigned x,y,z,w; };

// ---- scalar elementwise -------------------------------------------------
K void k_bf16_add(const __bf16* __restrict__ a, const __bf16* __restrict__ b, __bf16* __restrict__ y){unsigned i=TID; y[i]=a[i]+b[i];}
K void k_bf16_mul(const __bf16* __restrict__ a, const __bf16* __restrict__ b, __bf16* __restrict__ y){unsigned i=TID; y[i]=a[i]*b[i];}
K void k_bf16_fma(const __bf16* __restrict__ a, const __bf16* __restrict__ b, const __bf16* __restrict__ c, __bf16* __restrict__ y){unsigned i=TID; y[i]=__builtin_elementwise_fma(a[i],b[i],c[i]);}
K void k_f16_fma (const _Float16* __restrict__ a, const _Float16* __restrict__ b, const _Float16* __restrict__ c, _Float16* __restrict__ y){unsigned i=TID; y[i]=__builtin_elementwise_fma(a[i],b[i],c[i]);}
K void k_f32_fma (const float* __restrict__ a, const float* __restrict__ b, const float* __restrict__ c, float* __restrict__ y){unsigned i=TID; y[i]=__builtin_fmaf(a[i],b[i],c[i]);}
K void k_bf16_max(const __bf16* __restrict__ a, const __bf16* __restrict__ b, __bf16* __restrict__ y){unsigned i=TID; y[i]=__builtin_elementwise_max(a[i],b[i]);}
K void k_bf16_lt (const __bf16* __restrict__ a, const __bf16* __restrict__ b, int* __restrict__ y){unsigned i=TID; y[i]=a[i]<b[i];}
K void k_bf16_neg(const __bf16* __restrict__ a, __bf16* __restrict__ y){unsigned i=TID; y[i]=-a[i];}
K void k_bf16_to_f32(const __bf16* __restrict__ a, float* __restrict__ y){unsigned i=TID; y[i]=(float)a[i];}

// ---- packed x2 (__hfma2 / __hadd2 / __hmul2 shape) ----------------------
K void k_bf162_fma(const bf2* __restrict__ a, const bf2* __restrict__ b, const bf2* __restrict__ c, bf2* __restrict__ y){unsigned i=TID; y[i]=__builtin_elementwise_fma(a[i],b[i],c[i]);}
K void k_bf162_add(const bf2* __restrict__ a, const bf2* __restrict__ b, bf2* __restrict__ y){unsigned i=TID; y[i]=a[i]+b[i];}
K void k_h2_fma   (const h2* __restrict__ a, const h2* __restrict__ b, const h2* __restrict__ c, h2* __restrict__ y){unsigned i=TID; y[i]=__builtin_elementwise_fma(a[i],b[i],c[i]);}
K void k_h2_add   (const h2* __restrict__ a, const h2* __restrict__ b, h2* __restrict__ y){unsigned i=TID; y[i]=a[i]+b[i];}

// ---- 8-element row sums: bf16 accumulator vs f32 accumulator -------------
K void k_bf16_acc8(const __bf16* __restrict__ x, __bf16* __restrict__ y){unsigned i=TID; __bf16 s=x[i*8];
  #pragma unroll
  for(int j=1;j<8;++j) s+=x[i*8+j]; y[i]=s;}
K void k_f32acc8_bf16in(const __bf16* __restrict__ x, __bf16* __restrict__ y){unsigned i=TID; float s=0.f;
  #pragma unroll
  for(int j=0;j<8;++j) s+=(float)x[i*8+j]; y[i]=(__bf16)s;}
K void k_f16_acc8(const _Float16* __restrict__ x, _Float16* __restrict__ y){unsigned i=TID; _Float16 s=x[i*8];
  #pragma unroll
  for(int j=1;j<8;++j) s+=x[i*8+j]; y[i]=s;}

// ---- GEMV inner loop: 8 weights per 16 B load, x in same dtype, f32 acc ---
// bf16 x bf16 -> f32 (the only form gfx1030 has: unpack + v_fmac_f32)
K void k_gemv_bf16(const U4* __restrict__ w, const U4* __restrict__ x, float* __restrict__ y, int n){
  unsigned r=TID; float acc=0.f;
  for(int k=0;k<n;++k){ U4 a=w[r*n+k], b=x[k]; unsigned aw[4]={a.x,a.y,a.z,a.w}, bw[4]={b.x,b.y,b.z,b.w};
    #pragma unroll
    for(int q=0;q<4;++q){ bf2 av=__builtin_bit_cast(bf2,aw[q]), bv=__builtin_bit_cast(bf2,bw[q]);
      acc=__builtin_fmaf((float)av.x,(float)bv.x,acc); acc=__builtin_fmaf((float)av.y,(float)bv.y,acc);} }
  y[r]=acc;}
// fp16 x fp16 -> f32 with v_dot2_f32_f16 (fdot2, live on gfx1030)
K void k_gemv_f16_dot2(const U4* __restrict__ w, const U4* __restrict__ x, float* __restrict__ y, int n){
  unsigned r=TID; float acc=0.f;
  for(int k=0;k<n;++k){ U4 a=w[r*n+k], b=x[k]; unsigned aw[4]={a.x,a.y,a.z,a.w}, bw[4]={b.x,b.y,b.z,b.w};
    #pragma unroll
    for(int q=0;q<4;++q) acc=__builtin_amdgcn_fdot2(__builtin_bit_cast(h2,aw[q]),__builtin_bit_cast(h2,bw[q]),acc,false);}
  y[r]=acc;}
// fp16 x fp16 -> f32 plain C (lets the compiler pick v_fma_mix_f32 / cvt)
K void k_gemv_f16_c(const U4* __restrict__ w, const U4* __restrict__ x, float* __restrict__ y, int n){
  unsigned r=TID; float acc=0.f;
  for(int k=0;k<n;++k){ U4 a=w[r*n+k], b=x[k]; unsigned aw[4]={a.x,a.y,a.z,a.w}, bw[4]={b.x,b.y,b.z,b.w};
    #pragma unroll
    for(int q=0;q<4;++q){ h2 av=__builtin_bit_cast(h2,aw[q]), bv=__builtin_bit_cast(h2,bw[q]);
      acc=__builtin_fmaf((float)av.x,(float)bv.x,acc); acc=__builtin_fmaf((float)av.y,(float)bv.y,acc);} }
  y[r]=acc;}
// bf16 x bf16 with bf16 accumulator (what naive __hfma2 code does)
K void k_gemv_bf16_bfacc(const U4* __restrict__ w, const U4* __restrict__ x, float* __restrict__ y, int n){
  unsigned r=TID; bf2 acc={0,0};
  for(int k=0;k<n;++k){ U4 a=w[r*n+k], b=x[k]; unsigned aw[4]={a.x,a.y,a.z,a.w}, bw[4]={b.x,b.y,b.z,b.w};
    #pragma unroll
    for(int q=0;q<4;++q) acc=__builtin_elementwise_fma(__builtin_bit_cast(bf2,aw[q]),__builtin_bit_cast(bf2,bw[q]),acc);}
  y[r]=(float)acc.x+(float)acc.y;}
#ifdef GFX11
// gfx11 only: v_dot2_f32_bf16 (dot12-insts). Absent on gfx1030.
K void k_gemv_bf16_dot2(const U4* __restrict__ w, const U4* __restrict__ x, float* __restrict__ y, int n){
  unsigned r=TID; float acc=0.f;
  for(int k=0;k<n;++k){ U4 a=w[r*n+k], b=x[k]; unsigned aw[4]={a.x,a.y,a.z,a.w}, bw[4]={b.x,b.y,b.z,b.w};
    #pragma unroll
    for(int q=0;q<4;++q) acc=__builtin_amdgcn_fdot2_f32_bf16(__builtin_bit_cast(s2,aw[q]),__builtin_bit_cast(s2,bw[q]),acc,false);}
  y[r]=acc;}
#endif
