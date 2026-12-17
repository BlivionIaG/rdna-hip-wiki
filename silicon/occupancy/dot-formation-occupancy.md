---
title: "Plain-C int8 / fp16 dot products vs packed DOT builtins: when LLVM forms v_dot4 / v_dot2 on gfx1030"
sources:
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/AMDGPU.td
  - https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/SIISelLowering.cpp
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/opengfx1030/vllm-rdna/tree/4569f249bdfbecd2959912cdd384e5a457fbafca
---

# Plain-C int8 / fp16 dot products vs packed DOT builtins (gfx1030)

Lock: **ROCm 7.14 LLVM does form `v_dot4c_i32_i8`, `v_dot4_u32_u8` and `v_dot2c_f32_f16` from plain C, but only for narrow source shapes. On gfx1030 the only reliable path is the builtin.** Two DAG combines do the work. One is an integer add-chain matcher in `performAddCombine` that emits `sdot4`/`udot4`. The other is an FMA-nest matcher in `performFMACombine` that emits `FDOT2`. Both walk a **left-deep** chain, and the int8 one needs every byte to trace back to **one** 32-bit source per operand. A shape that misses produces one of three things: no DOT at all (4 × `v_mul_i32_i24_sdwa` + adds), a DOT with up to 10 VALU of `v_perm_b32` repacking in front of it, or `v_fma_mix_f32` pairs. **There is no matcher for `sdot8` (int4) or for mixed sign.** None of this is a PIX / `llvm-calc-occupancy` MaxWaves row. Every probe kernel sits at 6–21 VGPR, LDS 0, **16 waves/SIMD32**. The cost is VALU issue inside a held slot: **1.25 VALU per packed word for the builtin loop vs 9–10 for the misses**, which is the [dot-issue-occupancy.md](dot-issue-occupancy.md) budget spent on shuffles.[^llvm-add][^llvm-fma][^probe]

No tok/s. No ms. Do not restate the FA pin. Not a V620 run: compile-only probe on the box and Compiler Explorer.

Date: **2026-12-17** Europe/Paris.

Refines (does not overturn) [valu.md](../arch-and-memory/valu.md) and [fp16-rdna2.md](../arch-and-memory/fp16-rdna2.md), which say "hipcc will not peephole `__hfma2` into DOT2". That holds for a **half** accumulator: `k_h2_loop_hacc` stays `v_pk_fma_f16`. An **f32**-accumulated fp16 product pair does fold when it is written as an FMA nest. The fp16 `fmaf`-pair fold also appears on the unmerged branch `idle/bf16-lowering-2026-12-16`. This page adds the int8 matcher, the parenthesisation trap and the miss costs.[^probe]

## 1. Take / Leave / Import

| Verdict | What | When |
|---|---|---|
| **Take** | For **signed int8 × int8 → i32**, call `__builtin_amdgcn_sdot4(a, b, acc, false)`. Every plain-C signed shape in the probe either missed the DOT or paid for a repack. Shift idiom `(int)(signed char)(x>>8)`: 1 DOT + 11 perm-class VALU, **20 VALU vs 10**. Mask-then-cast `(signed char)((x>>8)&0xFF)` (extras' dequant spelling) is the same 20. `char4` vector, `__builtin_bit_cast` to `char4`, or a `signed char*` view: **no DOT**, 18 VALU. In a K loop the builtin runs at **1.25 VALU/word**, the shift idiom at **10.00** and `char4` at **9.00**.[^probe] | Now (awareness) |
| **Take** | The **unsigned** mask idiom `((x>>s)&255u)*((w>>s)&255u)` is the one plain-C int8 shape that lowers exactly like the builtin: 1 `v_dot4_u32_u8`, 10 VALU, 6 VGPR, and the loop does 4 DOT per 4 words at **2.00 VALU/word**. This is the clean path when weights and activations really are u8. `udot4` has no VOP2 `C` form, so it is always the 8-byte VOP3P encoding.[^probe] | Now (awareness) |
| **Take** | For **fp16 × fp16 → f32**, write the accumulation **left-deep**: `s = s + a.x*b.x + a.y*b.y` or `fmaf(a.y,b.y,fmaf(a.x,b.x,s))`. Both give 8 `v_dot2c_f32_f16` per 8 words, **1.50 VALU/word**, 13 VGPR. `s += a.x*b.x + a.y*b.y` groups the two products first and **misses**: 16 `v_fma_mix_f32` + 8 `v_add_f32` per 8 words, **3.50 VALU/word**, 14 VGPR. `-ffast-math` does not rescue it (2.50, still no DOT).[^probe][^llvm-fma] | Now (awareness) |
| **Take** | Treat the fp16 fold as a **numerics change**. LLVM's own comment says `fdot2_f32_f16` "always flushes fp32 denormal operand and output to zero, regardless of the denorm mode setting", and the fold is allowed under fp-contract alone. A kernel validated as `v_fma_mix` pairs can switch to DOT semantics after a harmless-looking re-parenthesisation. With `#pragma clang fp contract(off)` the fold disappears (2 `v_fma_mix_f32`, 13 VALU vs 10).[^llvm-fma][^probe] | Now |
| **Leave** | Expecting **int4 / `sdot8`** from plain C. ROCm 7.14 has no matcher. 8 nibble products become 16 `v_bfe_i32`/`v_ashrrev` + 8 `v_mad_i32_i24`, **33 VALU vs 10** for `__builtin_amdgcn_sdot8`.[^probe][^llvm-add] | Dead (no matcher) |
| **Leave** | **Mixed-sign** (signed act × unsigned weight) from plain C. The matcher requires every product to have the same signedness, and gfx1030 has no `sudot4` anyway (Dot8 is not in its feature set). Result: 19 VALU, no DOT.[^llvm-add][^td][^probe] | Dead on gfx1030 |
| **Leave** | Relying on a plain-C shape that worked on an older compiler. The `signed char*` view formed a clean `v_dot4c_i32_i8` on clang 17 (10 VALU). On ROCm 7.14 the SLP vectorizer turns the same four byte loads into `<4 x i8>` → `mul <4 x i32>` → `llvm.vector.reduce.add.v4i32`, the add-chain matcher never sees a chain, and the result is **0 DOT / 18 VALU** (loop: clang 17 at 4 DOT per 4 words vs ROCm 7.14 at 0 DOT and 9.50 VALU/word). `-fno-slp-vectorize` brings it back (10 VALU; loop 1.50 VALU/word). The shift idiom goes the other way: clang 17 = 0 DOT, ROCm 7.14 = DOT + repack.[^probe] | Now |
| **Import** | Nothing. Extras `rdna_extras` @ `4569f249` already calls the builtins on the integer and fp16 dot paths (`sdot4u` wrapper in `gemm_w8a8_i8_rdna2.cu` L93–L96; `fdot2` in `hi2_rdna2.cu` L354). The `(int8_t)((x>>8)&0xFF)` sites found by grep are int8→fp16 **dequant** (`qdq_8_rdna2.cuh` L43–L46), not integer dots, so the repack trap does not apply.[^x-gemm][^x-hi2][^x-qdq] | Later (review rule only) |

## 2. What the matchers accept (ROCm/llvm-project `46fcb339`)

**int8 → `sdot4` / `udot4`** (`SITargetLowering::performAddCombine`):[^llvm-add]

- Gate: `Subtarget->hasDot7Insts() && (hasDot1Insts() || hasDot8Insts())`. gfx1030 has Dot1, Dot2, Dot5, Dot6, Dot7 and Dot10, so the gate is open.[^td]
- Walk: starting at the `add`, take the operand that is a `mul` / `MUL_I24` / `MUL_U24`, then step into the other operand, up to 4 times. The walk is **linear**, so a balanced tree `(m0+m1)+(m2+m3)` or a `vector.reduce.add` (which legalises into a tree) stops it after at most one step. `ChainLength < 2` gives up.
- Each mul operand must be a single byte (`handleMulOperand`: byte 0 non-zero provider, byte 1 zero/absent). Signedness comes from `checkDot4MulSignedness` and must match across the chain.
- **Repack rule:** the sources are used as-is only when the chain is length 4, each side has **one** source node, and both sides share one permutation mask. Otherwise `resolveSources` builds the operand with `v_perm_b32`. Signed byte extracts `(signed char)(x>>8)` become `ashr(shl x, 16), 24` in IR, so their bytes trace back to **different** shift nodes (`x`, `x<<8`, `x<<16`). That is where the 10 repack VALU come from. The unsigned `(x>>8)&255` traces straight back to `x`.
- Upstream LLVM at `86a6cddc` adds a `VT.getSizeInBits() <= 32` and non-vector guard but has the same walk.[^llvm-add-up]

**fp16 → `FDOT2`** (`SITargetLowering::performFMACombine`):[^llvm-fma]

- Gate: `hasDot10Insts()` and an f32 result.
- Shape: `FMA(fpext S0.x, fpext S1.x, FMA(fpext S0.y, fpext S1.y, z))`, where the four extends are `extract_vector_elt` from two distinct `v2f16` vectors at distinct indices.
- Allowed when `AllowFPOpFusion == Fast` or both FMAs carry `contract`. HIP's default contraction turns `s + a*b + c*d` into exactly this nest. `s + (a*b + c*d)` becomes `fadd(s, fma(a,b,c*d))`, which does not match.

## 3. Probe numbers (ROCm 7.14, gfx1030, wave32)

Occupancy first: **every kernel is 16 waves/SIMD32** (VGPR 6–21, granule 16 → ≤ 32 → 16 waves; LDS 0; SGPR does not limit on GFX10+, see [sgpr-occupancy.md](sgpr-occupancy.md)). Nothing on this page moves a MaxWaves row.[^probe]

Single dot (one lane = one output; every row includes the same 10-instruction address/load skeleton):

| Kernel (shape) | VGPR | VALU | DOT | other notable |
|---|---|---|---|---|
| `k_i8_bi` (`sdot4` builtin) | 6 | 10 | 1 `v_dot4c_i32_i8` | — |
| `k_i8_shift` `(int)(signed char)(x>>8)` | 9 | 20 | 1 | 11 perm-class (`v_lshlrev`, `v_perm_b32`, `v_or`) |
| `k_i8_maskcast` `(signed char)((x>>8)&0xFF)` | 9 | 20 | 1 | 11 perm-class |
| `k_i8_vec` (`char4` `.x*.x+…`) | 9 | 18 | **0** | 4 `v_mul_i32_i24_sdwa` |
| `k_i8_cast_chain` (`bit_cast` → `char4`, statement chain) | 9 | 18 | **0** | SLP → `vector.reduce.add` |
| `k_i8_ptr` (`signed char*` view) | 9 | 18 | **0** | clang 17: 1 DOT, 10 VALU |
| `k_u8_shift` `((x>>8)&255u)` | 6 | 10 | 1 `v_dot4_u32_u8` | identical to `k_u8_bi` |
| `k_su8_vec` (mixed sign) | 9 | 19 | **0** | no `sudot4` on gfx1030 |
| `k_i4_shift` (8 nibbles) | 9 | 33 | **0** | 8 `v_mad_i32_i24` + 16 bfe/ashr |
| `k_i4_bi` (`sdot8`) | 6 | 10 | 1 `v_dot8_i32_i4` | — |
| `k_h2_f32` `y + a.x*b.x + a.y*b.y` | 6 | 10 | 1 `v_dot2c_f32_f16` | identical to `k_h2_bi` |
| `k_h2_chain_nocontract` (same, `fp contract(off)`) | 6 | 13 | **0** | 2 `v_fma_mix_f32` |
| `k_h2_hacc` (`h2` product, half add, widen) | 6 | 12 | **0** | 1 `v_fma_mix_f32` |

K loop (NK = 64 packed words per lane; `valu/w` = loop-body VALU ÷ words per iteration):

| Kernel | VGPR | words/iter | DOT/iter | loop VALU | **VALU/word** |
|---|---|---|---|---|---|
| `k_i8_loop_bi` | 21 | 16 | 16 | 20 | **1.25** |
| `k_i8_loop_bytes` (`signed char[]`, scalar loop) | 7 | 2 | 2 | 4 | **2.00** |
| `k_u8_loop_shift` | 9 | 4 | 4 | 8 | **2.00** |
| `k_i8_loop_shift` | 21 | 4 | 4 | 40 | **10.00** |
| `k_i8_loop_vec` (`char4`) | 19 | 4 | 0 | 36 | **9.00** |
| `k_i8_loop_ptr` (`signed char*` view) | 19 | 4 | 0 | 38 | **9.50** |
| `k_i8_loop_vec`, `-fno-slp-vectorize` | 9 | 4 | 4 | 8 | 2.00 |
| `k_h2_loop_bi` | 21 | 16 | 16 | 20 | **1.25** |
| `k_h2_loop_chain` / `k_h2_loop_fmaf` | 13 | 8 | 8 | 12 | **1.50** |
| `k_h2_loop_f32` (`s += a*b + c*d`) | 14 | 8 | 0 (16 mix) | 28 | **3.50** |
| `k_h2_loop_f32`, `-ffast-math` | 13 | 8 | 0 (16 mix) | 20 | 2.50 |
| `k_h2_loop_hacc` (half acc `pk_fma`) | 21 | 16 | 0 | 20 | 1.25 (fp16 accumulator) |

Notes. The builtin loops are unrolled ×16, which costs VGPR (21 vs 7–14) but no waves. Every formed DOT loop is still one serial accumulator chain, so the 5-cycle dependent-issue rule from [dot-issue-occupancy.md](dot-issue-occupancy.md) applies to the plain-C and builtin forms alike. `k_i8_loop_bytes` gets its DOT because the unrolled scalar byte chain stays left-deep and the DAG merges the byte loads into `global_load_dwordx2`. Debian clang 17.0.6 matches all fp16 rows except `k_h2_loop_f32` (8 mix + 8 mul, no DOT). For int8 it forms only `k_i8_ptr`, `k_i8_loop_ptr` and `k_i8_loop_bytes`, and never the shift idiom.[^probe]

## 4. Review rule for HIP on gfx1030

1. Integer DOT: use the builtin. If plain C is unavoidable, use unsigned `(x>>s)&255` on both sides and ISA-dump it.
2. fp16 → f32 DOT: use the builtin, or a left-deep FMA nest whose numerics were validated **with** the DOT (FTZ on f32 denormals).
3. int4, mixed sign: builtin (`sdot8`) or explicit decode. There is no compiler path.
4. Re-dump after any compiler bump. SLP and combine ordering decide whether a DOT forms (§1, clang 17 vs ROCm 7.14).

## Sources

1. ROCm/llvm-project `SIISelLowering.cpp` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0` (the CE `clang-rocm-71400` compiler): `isMul` L17103–L17108, `handleMulOperand` L16916–L16929, `placeSources`/`resolveSources`/`fixMasks` L16951–L17101, dot4 add-chain matcher L17197–L17337, `performFMACombine` L17747–L17818.
2. ROCm/llvm-project `AMDGPU.td` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`: `FeatureISAVersion10_3_0` L1861–L1872.
3. llvm/llvm-project `SIISelLowering.cpp` @ `86a6cddca5e76ec3a7563f940e114bff8e1e934b`: dot4 matcher L18114–L18258.
4. AMD RDNA 2 ISA reference (`V_DOT4_I32_I8`, `V_DOT4_U32_U8`, `V_DOT8_I32_I4`, `V_DOT2_F32_F16`, `V_DOT4C_I32_I8`, `V_DOT2C_F32_F16`): https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture (PDF, no commit SHA).
5. opengfx1030/vllm-rdna `rdna_extras` @ `4569f249bdfbecd2959912cdd384e5a457fbafca` (read-only sparse clone of `csrc/`, 2026-12-17).
6. Probe: [`probes/dot-formation-2026-12-17/`](../../probes/dot-formation-2026-12-17/README.md).

[^llvm-add]: ROCm/llvm-project [`SIISelLowering.cpp` L17197–L17337 @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L17197-L17337) (dot4 chain walk, `ChainLength < 2` bail, `UseOriginalSrc` single-source rule, `sdot4`/`udot4` emit), with [`handleMulOperand` L16916–L16929](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L16916-L16929) and [`isMul` L17103–L17108](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L17103-L17108). No `sdot8` or `sudot4` emit exists in this combine.
[^llvm-add-up]: llvm/llvm-project [`SIISelLowering.cpp` L18114–L18258 @ `86a6cddca5e76ec3a7563f940e114bff8e1e934b`](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L18114-L18258).
[^llvm-fma]: ROCm/llvm-project [`SIISelLowering.cpp` L17747–L17818 @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L17747-L17818) (`hasDot10Insts()`, f32 only, FMA-nest shape, FTZ comment L17766–L17768, contract gate L17770–L17772).
[^td]: ROCm/llvm-project [`AMDGPU.td` L1861–L1872 @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/AMDGPU.td#L1861-L1872) (gfx1030: Dot1/2/5/6/7/10; no Dot8).
[^probe]: [`probes/dot-formation-2026-12-17/`](../../probes/dot-formation-2026-12-17/README.md): `results_ce714_gfx1030.txt`, `results_ce714_gfx1030_noslp.txt`, `results_ce714_gfx1030_fast.txt`, `results_clang17_gfx1030.txt`, the matching `.s`, and `ce714_gfx1030.ll`. CE `clang-rocm-71400` reports `clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)`. Box: Debian clang 17.0.6. Compiled 2026-12-17.
[^x-gemm]: opengfx1030/vllm-rdna [`csrc/rocm/gemm_w8a8_i8_rdna2.cu` L93–L96 @ `4569f249bdfbecd2959912cdd384e5a457fbafca`](https://github.com/opengfx1030/vllm-rdna/blob/4569f249bdfbecd2959912cdd384e5a457fbafca/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L93-L96).
[^x-hi2]: opengfx1030/vllm-rdna [`csrc/rocm/hi2_rdna2.cu` L352–L356 @ `4569f249bdfbecd2959912cdd384e5a457fbafca`](https://github.com/opengfx1030/vllm-rdna/blob/4569f249bdfbecd2959912cdd384e5a457fbafca/csrc/rocm/hi2_rdna2.cu#L352-L356).
[^x-qdq]: opengfx1030/vllm-rdna [`csrc/rocm/qdq_8_rdna2.cuh` L43–L46 @ `4569f249bdfbecd2959912cdd384e5a457fbafca`](https://github.com/opengfx1030/vllm-rdna/blob/4569f249bdfbecd2959912cdd384e5a457fbafca/csrc/rocm/qdq_8_rdna2.cuh#L43-L46).
