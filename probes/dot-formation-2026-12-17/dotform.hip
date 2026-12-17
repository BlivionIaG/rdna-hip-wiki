// Plain-C int8 / fp16 dot-product idioms vs packed DOT builtins on gfx1030 (idle probe 2026-12-17).
// No HIP headers (CE clang-rocm-* has no device libs). Each kernel: one lane = one output, K loop of 256.
#define __global__ __attribute__((global))
#define K extern "C" __global__ __attribute__((amdgpu_flat_work_group_size(1,256)))
#define TID (__builtin_amdgcn_workgroup_id_x()*256u + __builtin_amdgcn_workitem_id_x())
typedef _Float16 h2 __attribute__((ext_vector_type(2)));
typedef signed char c4 __attribute__((ext_vector_type(4)));
typedef unsigned char uc4 __attribute__((ext_vector_type(4)));
#define NK 64   /* packed words per row */

// ---------------- int8 x int8 -> i32, single dot (no loop) ----------------
K void k_i8_vec(const c4* __restrict__ a, const c4* __restrict__ b, int* __restrict__ y){unsigned i=TID; c4 x=a[i], w=b[i];
  y[i] = y[i] + x.x*w.x + x.y*w.y + x.z*w.z + x.w*w.w; }
K void k_u8_vec(const uc4* __restrict__ a, const uc4* __restrict__ b, unsigned* __restrict__ y){unsigned i=TID; uc4 x=a[i], w=b[i];
  y[i] = y[i] + x.x*w.x + x.y*w.y + x.z*w.z + x.w*w.w; }
// bytes pulled out of an int with shifts (typical quant-kernel shape)
K void k_i8_shift(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; int x=a[i], w=b[i];
  int s=y[i];
  s += (int)(signed char)(x    ) * (int)(signed char)(w    );
  s += (int)(signed char)(x>> 8) * (int)(signed char)(w>> 8);
  s += (int)(signed char)(x>>16) * (int)(signed char)(w>>16);
  s += (x>>24) * (w>>24);
  y[i]=s; }
K void k_u8_shift(const unsigned* __restrict__ a, const unsigned* __restrict__ b, unsigned* __restrict__ y){unsigned i=TID; unsigned x=a[i], w=b[i];
  unsigned s=y[i];
  s += (x&255u)*(w&255u); s += ((x>>8)&255u)*((w>>8)&255u); s += ((x>>16)&255u)*((w>>16)&255u); s += (x>>24)*(w>>24);
  y[i]=s; }
// mixed sign (signed act x unsigned weight): sudot4 is gfx11+, gfx1030 has none
K void k_su8_vec(const c4* __restrict__ a, const uc4* __restrict__ b, int* __restrict__ y){unsigned i=TID; c4 x=a[i]; uc4 w=b[i];
  y[i] = y[i] + x.x*w.x + x.y*w.y + x.z*w.z + x.w*w.w; }
// builtin references
K void k_i8_bi(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; y[i]=__builtin_amdgcn_sdot4(a[i],b[i],y[i],false);}
K void k_u8_bi(const unsigned* __restrict__ a, const unsigned* __restrict__ b, unsigned* __restrict__ y){unsigned i=TID; y[i]=__builtin_amdgcn_udot4(a[i],b[i],y[i],false);}

// ---------------- int8 GEMV-style K loops ----------------
K void k_i8_loop_vec(const c4* __restrict__ a, const c4* __restrict__ b, int* __restrict__ y){unsigned i=TID; int s=0;
  for(int k=0;k<NK;++k){ c4 x=a[i*NK+k], w=b[k]; s += x.x*w.x + x.y*w.y + x.z*w.z + x.w*w.w; } y[i]=s; }
K void k_i8_loop_shift(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; int s=0;
  for(int k=0;k<NK;++k){ int x=a[i*NK+k], w=b[k];
    s += (int)(signed char)x*(int)(signed char)w + (int)(signed char)(x>>8)*(int)(signed char)(w>>8)
       + (int)(signed char)(x>>16)*(int)(signed char)(w>>16) + (x>>24)*(w>>24); } y[i]=s; }
// array-of-bytes loop (what a naive port writes): K bytes, inner loop of 4
K void k_i8_loop_bytes(const signed char* __restrict__ a, const signed char* __restrict__ b, int* __restrict__ y){unsigned i=TID; int s=0;
  for(int k=0;k<NK*4;++k) s += a[i*NK*4+k]*b[k]; y[i]=s; }
K void k_i8_loop_bi(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; int s=0;
  for(int k=0;k<NK;++k) s=__builtin_amdgcn_sdot4(a[i*NK+k],b[k],s,false); y[i]=s; }

// ---------------- int4 x int4 (dot8) ----------------
K void k_i4_shift(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; int x=a[i], w=b[i]; int s=y[i];
  #pragma unroll
  for(int j=0;j<8;++j) s += ((x<<(28-4*j))>>28) * ((w<<(28-4*j))>>28);
  y[i]=s; }
K void k_i4_bi(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; y[i]=__builtin_amdgcn_sdot8(a[i],b[i],y[i],false);}

// ---------------- fp16 x fp16 -> f32 ----------------
K void k_h2_f32(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; h2 x=a[i], w=b[i];
  y[i] = y[i] + (float)x.x*(float)w.x + (float)x.y*(float)w.y; }
K void k_h2_f32_fma(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; h2 x=a[i], w=b[i];
  y[i] = __builtin_fmaf((float)x.y,(float)w.y, __builtin_fmaf((float)x.x,(float)w.x, y[i])); }
// __hfma2-into-half-accumulator then widen (half acc idiom)
K void k_h2_hacc(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; h2 p=a[i]*b[i];
  y[i] = y[i] + (float)(p.x+p.y); }
K void k_h2_bi(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; y[i]=__builtin_amdgcn_fdot2(a[i],b[i],y[i],false);}

// ---------------- fp16 GEMV-style K loops ----------------
K void k_h2_loop_f32(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; float s=0.f;
  for(int k=0;k<NK;++k){ h2 x=a[i*NK+k], w=b[k]; s += (float)x.x*(float)w.x + (float)x.y*(float)w.y; } y[i]=s; }
K void k_h2_loop_hacc(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; h2 s={0,0};
  for(int k=0;k<NK;++k) s = __builtin_elementwise_fma(a[i*NK+k], b[k], s); y[i]=(float)s.x+(float)s.y; }
K void k_h2_loop_bi(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; float s=0.f;
  for(int k=0;k<NK;++k) s=__builtin_amdgcn_fdot2(a[i*NK+k],b[k],s,false); y[i]=s; }

// ---------------- shape variants (added after first pass) ----------------
// left-deep statement chain on bit-cast char4 (no shifts)
K void k_i8_cast_chain(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID;
  c4 x=__builtin_bit_cast(c4,a[i]), w=__builtin_bit_cast(c4,b[i]); int s=y[i];
  s += x.x*w.x; s += x.y*w.y; s += x.z*w.z; s += x.w*w.w; y[i]=s; }
// shift idiom on unsigned word, sign via (signed char) cast of the shifted value
K void k_i8_ushift(const unsigned* __restrict__ a, const unsigned* __restrict__ b, int* __restrict__ y){unsigned i=TID; unsigned x=a[i], w=b[i];
  int s=y[i];
  s += (signed char)(x    ) * (signed char)(w    );
  s += (signed char)(x>> 8) * (signed char)(w>> 8);
  s += (signed char)(x>>16) * (signed char)(w>>16);
  s += (signed char)(x>>24) * (signed char)(w>>24);
  y[i]=s; }
K void k_i8_loop_ushift(const unsigned* __restrict__ a, const unsigned* __restrict__ b, int* __restrict__ y){unsigned i=TID; int s=0;
  for(int k=0;k<NK;++k){ unsigned x=a[i*NK+k], w=b[k];
    s += (signed char)(x)*(signed char)(w); s += (signed char)(x>>8)*(signed char)(w>>8);
    s += (signed char)(x>>16)*(signed char)(w>>16); s += (signed char)(x>>24)*(signed char)(w>>24); } y[i]=s; }
K void k_u8_loop_shift(const unsigned* __restrict__ a, const unsigned* __restrict__ b, unsigned* __restrict__ y){unsigned i=TID; unsigned s=0;
  for(int k=0;k<NK;++k){ unsigned x=a[i*NK+k], w=b[k];
    s += (x&255u)*(w&255u); s += ((x>>8)&255u)*((w>>8)&255u); s += ((x>>16)&255u)*((w>>16)&255u); s += (x>>24)*(w>>24); } y[i]=s; }
// fp16 loop, left-deep chain: s = s + a*b + c*d  (fma(c,d, fma(a,b,s)))
K void k_h2_loop_chain(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; float s=0.f;
  for(int k=0;k<NK;++k){ h2 x=a[i*NK+k], w=b[k]; s = s + (float)x.x*(float)w.x + (float)x.y*(float)w.y; } y[i]=s; }
// fp16 loop, explicit fmaf nest
K void k_h2_loop_fmaf(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){unsigned i=TID; float s=0.f;
  for(int k=0;k<NK;++k){ h2 x=a[i*NK+k], w=b[k]; s = __builtin_fmaf((float)x.y,(float)w.y,__builtin_fmaf((float)x.x,(float)w.x,s)); } y[i]=s; }
// same chain with fp-contract off
K void k_h2_chain_nocontract(const h2* __restrict__ a, const h2* __restrict__ b, float* __restrict__ y){
  #pragma clang fp contract(off)
  unsigned i=TID; h2 x=a[i], w=b[i]; y[i] = y[i] + (float)x.x*(float)w.x + (float)x.y*(float)w.y; }
// signed bytes read through a signed-char pointer into the packed words (no shifts, no vector type)
K void k_i8_ptr(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID;
  const signed char* x=(const signed char*)(a+i); const signed char* w=(const signed char*)(b+i); int s=y[i];
  s += x[0]*w[0]; s += x[1]*w[1]; s += x[2]*w[2]; s += x[3]*w[3]; y[i]=s; }
K void k_i8_loop_ptr(const int* __restrict__ a, const int* __restrict__ b, int* __restrict__ y){unsigned i=TID; int s=0;
  for(int k=0;k<NK;++k){ const signed char* x=(const signed char*)(a+i*NK+k); const signed char* w=(const signed char*)(b+k);
    s += x[0]*w[0]; s += x[1]*w[1]; s += x[2]*w[2]; s += x[3]*w[3]; } y[i]=s; }
// extras' dequant idiom (int8_t)((x>>8)&0xFF), used here in an integer dot
K void k_i8_maskcast(const unsigned* __restrict__ a, const unsigned* __restrict__ b, int* __restrict__ y){unsigned i=TID; unsigned x=a[i], w=b[i]; int s=y[i];
  s += (signed char)(x&0xFFu)*(signed char)(w&0xFFu); s += (signed char)((x>>8)&0xFFu)*(signed char)((w>>8)&0xFFu);
  s += (signed char)((x>>16)&0xFFu)*(signed char)((w>>16)&0xFFu); s += (signed char)((x>>24)&0xFFu)*(signed char)((w>>24)&0xFFu); y[i]=s; }
