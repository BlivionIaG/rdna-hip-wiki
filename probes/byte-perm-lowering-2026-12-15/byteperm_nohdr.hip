// byte-permute lowering probe, gfx1030. No HIP headers (Compiler Explorer clang-rocm has no device libs).
// Build: -x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3 -S
typedef unsigned int u32;
#define __device__ __attribute__((device))
#define __global__ __attribute__((global))
#define __shared__ __attribute__((shared))
#define K extern "C" __global__ __attribute__((amdgpu_flat_work_group_size(64,256)))
#define TID (__builtin_amdgcn_workgroup_id_x()*256u + __builtin_amdgcn_workitem_id_x())

// ---- HIP __byte_perm, OLD body (hipcc 5.7.1 header; rocm-systems 65575fbb fallback branch) ----
struct ucharHolder { union { unsigned char c[4]; u32 ui; }; } __attribute__((aligned(4)));
struct uchar2Holder { union { u32 ui[2]; unsigned char c[8]; }; } __attribute__((aligned(8)));
__device__ static inline u32 byte_perm_old(u32 x, u32 y, u32 s) {
  struct uchar2Holder cHoldVal; struct ucharHolder cHoldKey;
  cHoldKey.ui = s; cHoldVal.ui[0] = x; cHoldVal.ui[1] = y;
  u32 result;
  result  = cHoldVal.c[cHoldKey.c[0] & 0x07];
  result += (cHoldVal.c[(cHoldKey.c[0] & 0x70) >> 4] << 8);
  result += (cHoldVal.c[cHoldKey.c[1] & 0x07] << 16);
  result += (cHoldVal.c[(cHoldKey.c[1] & 0x70) >> 4] << 24);
  return result;
}
// ---- HIP __byte_perm, NEW body (rocm-systems 7854e2f6, develop 2026-12-03) ----
__device__ static inline u32 byte_perm_new(u32 x, u32 y, u32 s) {
  u32 sel = __builtin_amdgcn_perm(0u, s, 0x04010400u);
  sel = (sel | (sel << 4)) & 0x07070707u;
  return __builtin_amdgcn_perm(y, x, sel);
}

// 1-4: CUDA-style interleave selector 0x5140 = {x.b0, y.b0, x.b1, y.b1}
K void k_bp_old_const(const u32* a, const u32* b, u32* o) { u32 i=TID; o[i]=byte_perm_old(a[i],b[i],0x5140u); }
K void k_bp_old_rt   (const u32* a, const u32* b, u32* o, u32 s) { u32 i=TID; o[i]=byte_perm_old(a[i],b[i],s); }
K void k_bp_new_const(const u32* a, const u32* b, u32* o) { u32 i=TID; o[i]=byte_perm_new(a[i],b[i],0x5140u); }
K void k_bp_new_rt   (const u32* a, const u32* b, u32* o, u32 s) { u32 i=TID; o[i]=byte_perm_new(a[i],b[i],s); }
K void k_bp_old_vsel (const u32* a, const u32* b, const u32* s, u32* o) { u32 i=TID; o[i]=byte_perm_old(a[i],b[i],s[i]); }
K void k_bp_new_vsel (const u32* a, const u32* b, const u32* s, u32* o) { u32 i=TID; o[i]=byte_perm_new(a[i],b[i],s[i]); }
// 5: the builtin directly (v_perm selector: byte per output byte; 0-3 = src1 bytes, 4-7 = src0 bytes)
K void k_amdgcn_perm (const u32* a, const u32* b, u32* o) { u32 i=TID; o[i]=__builtin_amdgcn_perm(b[i],a[i],0x05010400u); }
// 6: same interleave written as shifts/masks (does matchPERM / performOrCombine catch it?)
K void k_shiftor_ilv (const u32* a, const u32* b, u32* o) { u32 i=TID; u32 x=a[i],y=b[i];
  o[i]=(x&0xffu)|((y&0xffu)<<8)|((x&0xff00u)<<8)|((y&0xff00u)<<16); }
// 7: two-source byte select that is a clean or-of-ands (x lo half bytes 0,2 ; y bytes 1,3)
K void k_andor_mix   (const u32* a, const u32* b, u32* o) { u32 i=TID; o[i]=(a[i]&0x00ff00ffu)|(b[i]&0xff00ff00u); }
// 8: bswap
K void k_bswap       (const u32* a, u32* o) { u32 i=TID; o[i]=__builtin_bswap32(a[i]); }
// 9: byte extract to float (v_cvt_f32_ubyteN)
K void k_ubyte_f32   (const u32* a, float* o) { u32 i=TID; u32 x=a[i];
  o[i]=(float)(x&0xff)+(float)((x>>8)&0xff)*2.f+(float)((x>>16)&0xff)*3.f+(float)(x>>24)*4.f; }
// 10: signed int8 -> f16 x4, plain C casts
K void k_i8_f16_cast (const u32* a, _Float16* o) { u32 i=TID; u32 x=a[i];
  o[4*i+0]=(_Float16)(signed char)(x); o[4*i+1]=(_Float16)(signed char)(x>>8);
  o[4*i+2]=(_Float16)(signed char)(x>>16); o[4*i+3]=(_Float16)(signed char)(x>>24); }
// 11: signed int8 -> f16 x4, perm + 0x6400 magic: (0x64XX as f16) = 1024 + XX; x^0x80 biases by +128
typedef _Float16 h2 __attribute__((ext_vector_type(2)));
K void k_i8_f16_magic(const u32* a, h2* o) { u32 i=TID; u32 x=a[i]^0x80808080u;
  u32 lo=__builtin_amdgcn_perm(0x64646464u,x,0x04010400u);   // {x.b0,0x64,x.b1,0x64}
  u32 hi=__builtin_amdgcn_perm(0x64646464u,x,0x04030402u);   // {x.b2,0x64,x.b3,0x64}
  h2 bias={(_Float16)1152.f,(_Float16)1152.f};
  o[2*i]=__builtin_bit_cast(h2,lo)-bias; o[2*i+1]=__builtin_bit_cast(h2,hi)-bias; }

// ---- int4 -> int8 decode of one uint4 (32 nibbles -> 8 dwords of int8), consumed by sdot4 ----
// (a) SWAR: nibble mask + signed offset (-8) per byte, no table
__device__ static inline void dec_swar(u32 w, u32& lo, u32& hi) {
  lo=w&0x0f0f0f0fu; hi=(w>>4)&0x0f0f0f0fu;
  lo=((lo|0x80808080u)-0x08080808u)^0x80808080u; hi=((hi|0x80808080u)-0x08080808u)^0x80808080u; }
// (b) 16-entry int8 codebook in 4 dwords, 2x v_perm + bit-3 select (v_bfi)
#define CB0 0x03020100u
#define CB1 0x0a080604u
#define CB2 0xfdfeff00u
#define CB3 0xf6f8fafcu
__device__ static inline u32 lut16(u32 n) { // n: 4 nibbles in low nibble of each byte
  u32 s=n&0x07070707u; u32 r0=__builtin_amdgcn_perm(CB1,CB0,s), r1=__builtin_amdgcn_perm(CB3,CB2,s);
  u32 m=((n>>3)&0x01010101u)*0xffu; return (r0&~m)|(r1&m); }
__device__ static inline void dec_perm(u32 w, u32& lo, u32& hi) { lo=lut16(w&0x0f0f0f0fu); hi=lut16((w>>4)&0x0f0f0f0fu); }
// (c) same codebook via HIP-old __byte_perm emulation with runtime selector built per byte
__device__ static inline u32 lut16_bpold(u32 n) {
  u32 s=n&0x07070707u; u32 s16=(s&7)|((s>>4)&0x70)|((s>>8)&0x700)|((s>>12)&0x7000);
  u32 r0=byte_perm_old(CB0,CB1,s16), r1=byte_perm_old(CB2,CB3,s16);
  u32 m=((n>>3)&0x01010101u)*0xffu; return (r0&~m)|(r1&m); }
__device__ static inline void dec_bpold(u32 w, u32& lo, u32& hi) { lo=lut16_bpold(w&0x0f0f0f0fu); hi=lut16_bpold((w>>4)&0x0f0f0f0fu); }

typedef u32 u4v __attribute__((ext_vector_type(4)));
#define DECK(NAME, DEC) \
K void NAME(const u4v* W, const u32* A, int* o) { u32 i=TID; u4v w=W[i]; int acc=0; \
  _Pragma("unroll") for (int j=0;j<4;j++){ u32 lo,hi; DEC(w[j],lo,hi); \
    acc=__builtin_amdgcn_sdot4((int)lo,(int)A[2*j],acc,false); acc=__builtin_amdgcn_sdot4((int)hi,(int)A[2*j+1],acc,false);} \
  o[i]=acc; }
DECK(k_dec_swar, dec_swar)
DECK(k_dec_perm, dec_perm)
DECK(k_dec_bpold, dec_bpold)
// (d) LDS table: 16-byte codebook in __shared__, one ds_read_u8 per nibble
K void k_dec_lds(const u4v* W, const u32* A, int* o) { __shared__ signed char cb[16];
  u32 t=__builtin_amdgcn_workitem_id_x(); if (t<16) cb[t]=(signed char)((t<8)?(int)t*((t<5)?1:2)-((t>4)?4:0):0); __builtin_amdgcn_s_barrier();
  u32 i=TID; u4v w=W[i]; int acc=0;
  _Pragma("unroll") for (int j=0;j<4;j++){ u32 lo=0,hi=0;
    _Pragma("unroll") for(int b=0;b<4;b++){ lo|=(u32)(unsigned char)cb[(w[j]>>(8*b))&15]<<(8*b); hi|=(u32)(unsigned char)cb[(w[j]>>(8*b+4))&15]<<(8*b);} 
    acc=__builtin_amdgcn_sdot4((int)lo,(int)A[2*j],acc,false); acc=__builtin_amdgcn_sdot4((int)hi,(int)A[2*j+1],acc,false);}
  o[i]=acc; }

// ---- LDS side effect of the OLD __byte_perm with a runtime selector (AMDGPUPromoteAlloca -> LDS) ----
// no flat-work-group-size attribute: HIP default max 1024
extern "C" __global__ void k_bp_old_rt_wg1024(const u32* a, const u32* b, u32* o, u32 s) { u32 i=TID; o[i]=byte_perm_old(a[i],b[i],s); }
extern "C" __global__ __attribute__((amdgpu_flat_work_group_size(64,64))) void k_bp_old_rt_wg64(const u32* a, const u32* b, u32* o, u32 s) { u32 i=TID; o[i]=byte_perm_old(a[i],b[i],s); }
// kernel already using 40 KiB LDS at WG 256 (tile-like): does promotion still happen?
K void k_bp_old_rt_tile40k(const u32* a, const u32* b, u32* o, u32 s) { __shared__ u32 tile[10240];
  u32 t=__builtin_amdgcn_workitem_id_x(); for (u32 k=t;k<10240;k+=256) tile[k]=a[k]; __builtin_amdgcn_s_barrier();
  u32 i=TID; o[i]=byte_perm_old(tile[(t*37)%10240],b[i],s); }
K void k_bp_new_rt_tile40k(const u32* a, const u32* b, u32* o, u32 s) { __shared__ u32 tile[10240];
  u32 t=__builtin_amdgcn_workitem_id_x(); for (u32 k=t;k<10240;k+=256) tile[k]=a[k]; __builtin_amdgcn_s_barrier();
  u32 i=TID; o[i]=byte_perm_new(tile[(t*37)%10240],b[i],s); }

// (b2) same 16-entry codebook, bit-3 select done by a third v_perm (no v_mul_lo_u32 mask spread)
__device__ static inline u32 lut16_p3(u32 n) {
  u32 s=n&0x07070707u; u32 r0=__builtin_amdgcn_perm(CB1,CB0,s), r1=__builtin_amdgcn_perm(CB3,CB2,s);
  u32 sel2=((n>>1)&0x04040404u)|0x03020100u;          // byte i -> r0.byte i, or r1.byte i if bit3
  return __builtin_amdgcn_perm(r1,r0,sel2); }
__device__ static inline void dec_perm3(u32 w, u32& lo, u32& hi) { lo=lut16_p3(w&0x0f0f0f0fu); hi=lut16_p3((w>>4)&0x0f0f0f0fu); }
DECK(k_dec_perm3, dec_perm3)

// (b3) bit-3 select via shift/sub SWAR mask (shape of extras hi2_v6_rdna2.cu swar_mux4 @ 5cc78d52 L282-L288)
__device__ static inline u32 swar_mux4(u32 lo, u32 hi, u32 sel) {
  u32 b=(sel>>3)&0x01010101u; u32 x=(b<<4)-b; u32 mask=(x<<4)+x; return lo^((lo^hi)&mask); }
__device__ static inline u32 lut16_mux(u32 n) {
  u32 s=n&0x07070707u; return swar_mux4(__builtin_amdgcn_perm(CB1,CB0,s), __builtin_amdgcn_perm(CB3,CB2,s), n); }
__device__ static inline void dec_mux(u32 w, u32& lo, u32& hi) { lo=lut16_mux(w&0x0f0f0f0fu); hi=lut16_mux((w>>4)&0x0f0f0f0fu); }
DECK(k_dec_mux4, dec_mux)
