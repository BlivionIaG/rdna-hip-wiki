typedef unsigned int uint32_t; typedef signed char int8_t;
#define __global__ __attribute__((global))
#define __launch_bounds__(n) __attribute__((amdgpu_flat_work_group_size(1,n)))
#define TID (__builtin_amdgcn_workgroup_id_x()*256+__builtin_amdgcn_workitem_id_x())
typedef _Float16 h2 __attribute__((ext_vector_type(2)));
typedef float f4 __attribute__((ext_vector_type(4)));
#define K extern "C" __global__ __launch_bounds__(256)
// A1: nibble -> float via shift/and + int->float cvt
K void a1_nib_cvt(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4];
  #pragma unroll
  for(int k=0;k<8;k++) o[i*8+k]=(float)((int)((w>>(4*k))&0xF)-8)*sc;
}
// A2: nibble -> float via 2^23 magic OR
K void a2_nib_magic(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4];
  #pragma unroll
  for(int k=0;k<8;k++) o[i*8+k]=(__builtin_bit_cast(float,0x4B000000u|((w>>(4*k))&0xF))-8388616.f)*sc;
}
// A3: byte -> float (expect v_cvt_f32_ubyteN)
K void a3_byte_cvt(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4];
  #pragma unroll
  for(int k=0;k<4;k++) o[i*4+k]=((float)((w>>(8*k))&0xFF)-128.f)*sc;
}
// A4: signed byte -> float
K void a4_sbyte_cvt(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4];
  #pragma unroll
  for(int k=0;k<4;k++) o[i*4+k]=(float)((int8_t)(w>>(8*k)))*sc;
}
// B1: nibble -> half2 via per-element cvt
K void b1_nib_h2_cvt(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]; h2 sc=s[i>>4];
  #pragma unroll
  for(int k=0;k<4;k++){ h2 v; v.x=(_Float16)(int)(((w>>(8*k))&0xF)-8); v.y=(_Float16)(int)(((w>>(8*k+4))&0xF)-8); o[i*4+k]=v*sc; }
}
// B2: nibble -> half2 via 0x6400 magic (interleaved layout: lanes k and k+4 nibbles)
K void b2_nib_h2_magic(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]; h2 sc=s[i>>4];
  const h2 bias={(_Float16)1032.f,(_Float16)1032.f};
  #pragma unroll
  for(int k=0;k<4;k++){ uint32_t u=((w>>(4*k))&0x000F000Fu)|0x64006400u; h2 v=__builtin_bit_cast(h2,u); o[i*4+k]=(v-bias)*sc; }
}
// B3: magic with fused fma: (v*sc) - bias*sc  -> one v_pk_fma
K void b3_nib_h2_magic_fma(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]; h2 sc=s[i>>4];
  const h2 bias={(_Float16)1032.f,(_Float16)1032.f}; h2 nb=-(bias*sc);
  #pragma unroll
  for(int k=0;k<4;k++){ uint32_t u=((w>>(4*k))&0x000F000Fu)|0x64006400u; h2 v=__builtin_bit_cast(h2,u); o[i*4+k]=__builtin_elementwise_fma(v,sc,nb); }
}
// B4: Marlin-style: low via mask 0x000F000F, high via mask 0x00F000F0 (value*16) and fma with 1/16 (no shift)
K void b4_nib_h2_lop(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]; h2 sc=s[i>>4];
  const h2 bias={(_Float16)1032.f,(_Float16)1032.f}; const h2 sx={(_Float16)0.0625f,(_Float16)0.0625f}; const h2 hb={(_Float16)(-72.f),(_Float16)(-72.f)};
  #pragma unroll
  for(int k=0;k<2;k++){ uint32_t ww=w>>(8*k);
    h2 lo=__builtin_bit_cast(h2,(ww&0x000F000Fu)|0x64006400u);
    h2 hi=__builtin_bit_cast(h2,(ww&0x00F000F0u)|0x64006400u);
    o[i*4+2*k]=(lo-bias)*sc; o[i*4+2*k+1]=__builtin_elementwise_fma(hi,sx,hb)*sc; }
}

// A5: ubyte -> float with folded zero point (hope v_cvt_f32_ubyteN + fma)
K void a5_ubyte_fma(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4]; float zb=-128.f*sc;
  #pragma unroll
  for(int k=0;k<4;k++) o[i*4+k]=__builtin_fmaf((float)((w>>(8*k))&0xFF),sc,zb);
}
// A6: nibble magic fp32 with folded bias fma
K void a6_nib_magic_fma(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4]; float zb=-8388616.f*sc;
  #pragma unroll
  for(int k=0;k<8;k++) o[i*8+k]=__builtin_fmaf(__builtin_bit_cast(float,0x4B000000u|((w>>(4*k))&0xF)),sc,zb);
}
// A7: nibble -> float unsigned cvt + fma zero point
K void a7_nib_cvt_fma(const uint32_t* __restrict__ q, const float* __restrict__ s, float* __restrict__ o){
  int i=TID; uint32_t w=q[i]; float sc=s[i>>4]; float zb=-8.f*sc;
  #pragma unroll
  for(int k=0;k<8;k++) o[i*8+k]=__builtin_fmaf((float)((w>>(4*k))&0xFu),sc,zb);
}
// B5: nibble -> half via u16 cvt (no f32 detour?) + fma
K void b5_nib_h2_cvtu16(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]; h2 sc=s[i>>4]; h2 nb={(_Float16)-8.f,(_Float16)-8.f}; nb=nb*sc;
  #pragma unroll
  for(int k=0;k<4;k++){ h2 v; v.x=(_Float16)(unsigned short)((w>>(8*k))&0xF); v.y=(_Float16)(unsigned short)((w>>(8*k+4))&0xF); o[i*4+k]=__builtin_elementwise_fma(v,sc,nb); }
}
// B6: signed int8 -> half2
K void b6_sbyte_h2(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]; h2 sc=s[i>>4];
  #pragma unroll
  for(int k=0;k<2;k++){ h2 v; v.x=(_Float16)(short)(int8_t)(w>>(16*k)); v.y=(_Float16)(short)(int8_t)(w>>(16*k+8)); o[i*2+k]=v*sc; }
}
// B7: int8 -> half2 via magic 0x6400|(b^0x80) - 1152 (byte-perm style)
K void b7_sbyte_h2_magic(const uint32_t* __restrict__ q, const h2* __restrict__ s, h2* __restrict__ o){
  int i=TID; uint32_t w=q[i]^0x80808080u; h2 sc=s[i>>4]; const h2 bias={(_Float16)1152.f,(_Float16)1152.f};
  uint32_t lo=__builtin_amdgcn_perm(0x64646464u,w,0x07010600u); uint32_t hi=__builtin_amdgcn_perm(0x64646464u,w,0x07030602u);
  o[i*2]=(__builtin_bit_cast(h2,lo)-bias)*sc; o[i*2+1]=(__builtin_bit_cast(h2,hi)-bias)*sc;
}
