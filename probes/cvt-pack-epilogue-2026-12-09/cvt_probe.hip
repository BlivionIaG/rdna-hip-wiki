// Epilogue conversion lowering probe for gfx1030 (compile-only).
// Header-free: build with -nogpulib -nogpuinc (Compiler Explorer clang-rocm-71400).
typedef _Float16 h2 __attribute__((ext_vector_type(2)));
typedef float f2 __attribute__((ext_vector_type(2)));
typedef float f4 __attribute__((ext_vector_type(4)));
typedef unsigned u4 __attribute__((ext_vector_type(4)));
#define K extern "C" __attribute__((global)) __attribute__((amdgpu_flat_work_group_size(256,256)))
#define TID (__builtin_amdgcn_workgroup_id_x()*256u + __builtin_amdgcn_workitem_id_x())
static __attribute__((device)) inline float fmaxf_(float a,float b){return __builtin_fmaxf(a,b);}
static __attribute__((device)) inline float fminf_(float a,float b){return __builtin_fminf(a,b);}

// k0: per-element cast pair (what HIP __float22half2_rn does: RNE)
K void k0_cast_rn(const f2* __restrict__ x, h2* __restrict__ y){ unsigned i=TID; f2 a=x[i]; h2 r={(_Float16)a.x,(_Float16)a.y}; y[i]=r; }
// k1: v_cvt_pkrtz_f16_f32 (round toward zero)
K void k1_pkrtz(const f2* __restrict__ x, h2* __restrict__ y){ unsigned i=TID; f2 a=x[i]; y[i]=__builtin_bit_cast(h2,__builtin_amdgcn_cvt_pkrtz(a.x,a.y)); }
// k2: KV-store epilogue, 8 fp32 -> 4 packed half2 (one dwordx4 store), RNE casts
K void k2_kv8_rn(const f4* __restrict__ x, u4* __restrict__ y, float s){ unsigned i=TID; f4 a=x[2*i]*s, b=x[2*i+1]*s;
  h2 p0={(_Float16)a.x,(_Float16)a.y}, p1={(_Float16)a.z,(_Float16)a.w}, p2={(_Float16)b.x,(_Float16)b.y}, p3={(_Float16)b.z,(_Float16)b.w};
  u4 o={__builtin_bit_cast(unsigned,p0),__builtin_bit_cast(unsigned,p1),__builtin_bit_cast(unsigned,p2),__builtin_bit_cast(unsigned,p3)}; y[i]=o; }
// k3: same with pkrtz
K void k3_kv8_rtz(const f4* __restrict__ x, u4* __restrict__ y, float s){ unsigned i=TID; f4 a=x[2*i]*s, b=x[2*i+1]*s;
  u4 o={__builtin_bit_cast(unsigned,__builtin_amdgcn_cvt_pkrtz(a.x,a.y)),__builtin_bit_cast(unsigned,__builtin_amdgcn_cvt_pkrtz(a.z,a.w)),
        __builtin_bit_cast(unsigned,__builtin_amdgcn_cvt_pkrtz(b.x,b.y)),__builtin_bit_cast(unsigned,__builtin_amdgcn_cvt_pkrtz(b.z,b.w))}; y[i]=o; }
// k4: int8 activation quant, fminf/fmaxf clamp + rintf + shift/or pack
#define Q8(v) ((unsigned)((int)__builtin_rintf(fminf_(fmaxf_((v)*inv,-127.f),127.f))&255))
K void k4_i8_minmax(const f4* __restrict__ x, unsigned* __restrict__ y, float inv){ unsigned i=TID; f4 a=x[i];
  y[i]=Q8(a.x)|(Q8(a.y)<<8)|(Q8(a.z)<<16)|(Q8(a.w)<<24); }
// k5: same with explicit v_med3_f32
#define Q8M(v) ((unsigned)((int)__builtin_rintf(__builtin_amdgcn_fmed3f((v)*inv,-127.f,127.f))&255))
K void k5_i8_med3(const f4* __restrict__ x, unsigned* __restrict__ y, float inv){ unsigned i=TID; f4 a=x[i];
  y[i]=Q8M(a.x)|(Q8M(a.y)<<8)|(Q8M(a.z)<<16)|(Q8M(a.w)<<24); }
// k6: int clamp after cvt (clamp in integer domain)
#define Q8I(v) ((unsigned)(__builtin_elementwise_min(__builtin_elementwise_max((int)__builtin_rintf((v)*inv),-127),127)&255))
K void k6_i8_intclamp(const f4* __restrict__ x, unsigned* __restrict__ y, float inv){ unsigned i=TID; f4 a=x[i];
  y[i]=Q8I(a.x)|(Q8I(a.y)<<8)|(Q8I(a.z)<<16)|(Q8I(a.w)<<24); }
// k7: bf16 RNE by hand (gfx1030 has no bf16 cvt), 2 floats -> 1 dword
static __attribute__((device)) inline unsigned bf_rne(float f){ unsigned u=__builtin_bit_cast(unsigned,f); return (u + 0x7fffu + ((u>>16)&1u))>>16; }
K void k7_bf16_rne(const f2* __restrict__ x, unsigned* __restrict__ y){ unsigned i=TID; f2 a=x[i]; y[i]=bf_rne(a.x)|(bf_rne(a.y)<<16); }
// k8: bf16 truncate (hi halves) -> expect one v_perm_b32
K void k8_bf16_trunc(const f2* __restrict__ x, unsigned* __restrict__ y){ unsigned i=TID; f2 a=x[i];
  y[i]=(__builtin_bit_cast(unsigned,a.x)>>16)|(__builtin_bit_cast(unsigned,a.y)&0xffff0000u); }
