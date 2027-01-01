# Dequant unpack lowering on gfx1030 (nibble/byte → f32/f16)

Occupancy-first note on how HIP C for INT4/INT8 weight unpack lowers on gfx1030 (Wave32, no WMMA, no bf16). Idle HIP/ISA pass 2027-01-01.

Up: [silicon/occupancy/](README.md) · See also: [kernels/quant/w4a16.md](../../kernels/quant/w4a16.md) (0x6400 dequant contract), [cvt-pack-epilogue-occupancy.md](cvt-pack-epilogue-occupancy.md), [byte-perm-lowering-occupancy.md](byte-perm-lowering-occupancy.md), [bf16-lowering-occupancy.md](bf16-lowering-occupancy.md)

## Occupancy

All 14 probe kernels use 6–16 VGPR, 0 LDS and 0 scratch, so they all get **16 waves/SIMD** (the VGPR granule-16 ceiling).[^probe] Unpack style does not change occupancy by itself. What changes is the VALU issue count per weight element, and inside a fused GEMV loop fewer temporaries also means fewer live VGPRs. The table counts compute VALU only. It subtracts the 15 address VALU that every kernel shares.

## Measured (CE clang-rocm-71400, `-O3`, gfx1030)

| Kernel | Output | Pattern | VALU / elem | VGPR |
|---|---|---|---|---|
| a1 | f32 ×8 | `(float)((int)nib - 8) * s` | 4.0 (bfe, add, cvt_f32_i32, mul) | 12 |
| a2 | f32 ×8 | `0x4B000000\|nib` magic, then sub and mul | 3.9 | 12 |
| a6 | f32 ×8 | same magic + `fmaf(x, s, -bias*s)` | 3.0 | 16 |
| a7 | f32 ×8 | `fmaf((float)(unsigned)nib, s, -8*s)` | 3.1 (bfe, cvt_f32_ubyte0, fma) | 16 |
| a3 | f32 ×4 | `(float)byte - 128.f`, then mul | 3.25 (add_sdwa, cvt_f32_i32, mul) | 10 |
| a5 | f32 ×4 | `fmaf((float)byte, s, -128*s)` | **2.25** (v_cvt_f32_ubyte0..3, fma) | 10 |
| a4 | f32 ×4 | `(float)(int8_t)b * s` | **2.0** (v_cvt_f32_i32_sdwa BYTE_n, mul) | 9 |
| b1 | f16 ×8 | per-element int→float→half cast | 5.0 | 11 |
| b5 | f16 ×8 | `(_Float16)(unsigned short)nib` + pk_fma | 3.5 (v_cvt_f16_u16 + v_pack_b32_f16) | 12 |
| b2 | f16 ×8 | `(w>>4k)&0x000F000F \| 0x64006400`, pk_add, pk_mul | 1.9 | 9 |
| b3 | f16 ×8 | b2 with the bias folded into one `v_pk_fma_f16` | **1.5** | 10 |
| b4 | f16 ×8 | Marlin-style `0x00F000F0` high mask, ×1/16 fma | 1.6 | 10 |
| b6 | f16 ×4 | `(_Float16)(short)(int8_t)b` | 2.75 (v_cvt_f16_i16_sdwa + v_pack) | 7 |
| b7 | f16 ×4 | `v_perm_b32(0x64646464, w^0x80808080)` → `half(1024+u)` − 1152 | **1.75** | 6 |

## Rules (Take)

1. **The compiler never forms the fp16 magic.** Plain casts (b1, b5) cost 3.5–5 VALU per element. `0x6400` with a folded `v_pk_fma_f16` (b3) costs 1.5. Write the magic by hand. `-ffast-math` changes none of a1/a2/a3/b1/b2.[^probe]
2. **Fold the zero point into an FMA yourself.** clang does not contract `(x - c) * s` into `fma(x, s, -c*s)` even with `-ffast-math` (a2 vs a6, −8 VALU per 8 elements). It is a different rounding, so the compiler is right not to do it.
3. **For fp32 output, the 2^23 magic gives nothing over `v_cvt_f32_ubyte0`.** a6 = 24 VALU and a7 = 25 VALU per 8 nibbles. Pick whichever reads better. The unpack cost is the shift/mask, not the convert.
4. **Keep byte sources unsigned and unshifted until the convert.** `performUCharToFloatCombine` only emits `CVT_F32_UBYTE0` when the top 24 bits of the i32 are known zero, and `performCvtF32UByteNCombine` folds a byte-aligned shift into `UBYTE1..3`.[^ll-uchar][^ll-ubyten] Subtracting the zero point in integer first (a3) gives a signed value, so it falls back to sub + `v_cvt_f32_i32`. Nibbles are not byte-aligned, so a7 still needs `v_bfe_u32`.
5. **Signed int8 → f32 is already 1 op** via SDWA `src0_sel:BYTE_n` on `v_cvt_f32_i32` (a4). No trick is needed.
6. **int8 → fp16: two `v_perm_b32` beat the cast.** XOR 0x80 turns int8 into biased u8. `v_perm_b32` with selectors `0x07010600` / `0x07030602` and `0x64646464` builds `half2(1024+u)` for bytes 0,1 / 2,3. One `v_pk_add_f16` (−1152) gives back the exact signed value (b7: 7 VALU per 4 elements vs 11 for the cast). Exact because 1024+255 < 2048 fits the 10-bit fp16 mantissa.

## Where this lands

- **Extras / UNC:** no change. The W4A16 paths already use the 0x6400 + hfma2 form (see [w4a16.md](../../kernels/quant/w4a16.md)).
- **Take Later:** the skinny-GEMM int8 → fp16 path goes through `__floats2half2_rn` ([skinny-gemm.md](../../kernels/gemm-moe/skinny-gemm.md)). Rule 6 is a candidate there, pending a ROCm 7.14 compile and a silicon A/B owned by the fork. No tok/s claim here.
- **Leave:** fp32 magic (rule 3). It is not worth a code change.

## Caveats

- ISA counts only, from Compiler Explorer `clang-rocm-71400` (ROCm/llvm-project `46fcb339`), with `-nogpulib -nogpuinc`. This is not the box hipcc, and the kernels were not run on silicon.
- b2/b3 use the interleaved layout: `(w>>4k)&0x000F000F` pairs nibbles k and k+4. The weight shuffle must match.

## Sources

[^probe]: Probe `probes/dequant-unpack-lowering-2027-01-01/` (`unpack.hip`, `build.sh`, `ce714_gfx1030.s`, `ce714_gfx1030_fast.s`, `results.txt`), compiled 2027-01-01 on godbolt.org `clang-rocm-71400` = ROCm/llvm-project [`46fcb339fb61119b337f973c7ca9e710a319fdd0`](https://github.com/ROCm/llvm-project/tree/46fcb339fb61119b337f973c7ca9e710a319fdd0).
[^ll-uchar]: `SITargetLowering::performUCharToFloatCombine`, [SIISelLowering.cpp L13953–13972 @ 46fcb339](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L13953-L13972).
[^ll-ubyten]: `SITargetLowering::performCvtF32UByteNCombine`, [SIISelLowering.cpp L18249–18280 @ 46fcb339](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L18249-L18280).
