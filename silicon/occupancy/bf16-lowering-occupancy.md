---
title: "bf16 math lowering (__hip_bfloat16 / __hfma2 / bf16 accumulators) vs effective occupancy (gfx1030)"
updated: 2026-12-16
sources:
  - https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/SIISelLowering.cpp
  - https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/CodeGen/SelectionDAG/TargetLowering.cpp
  - https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/GCNFeatures.td
  - https://github.com/ROCm/rocm-systems/blob/81f82feea7120c02434d4432a2f373af0aa18dd0/projects/clr/hipamd/include/hip/amd_detail/amd_hip_bf16.h
  - https://github.com/ROCm/llvm-project/tree/46fcb339fb61119b337f973c7ca9e710a319fdd0
  - https://github.com/opengfx1030/vllm-rdna/tree/4569f249bdfbecd2959912cdd384e5a457fbafca
  - https://godbolt.org/api/compiler/clang-rocm-71400/compile
---

# bf16 math lowering (`__hip_bfloat16`, `__hfma2`, bf16 accumulators) vs effective occupancy (gfx1030)

Lock: **gfx1030 has no bf16 ALU at all: no packed bf16 math, no bf16 convert, no bf16 DOT.** LLVM promotes every bf16 FP op (`fadd`, `fmul`, `fma`, `fmaxnum`, `setcc`, …) to f32 and expands every f32 → bf16 round with an integer RNE sequence. Only `fabs`/`fneg` stay legal (sign-bit ops).[^llvm-promote][^llvm-expand] Packed bf16 (`bf16-pk-insts`) exists only on gfx1250 and gfx13. `bf16-cvt-insts` exists on gfx950, gfx1250 and gfx13. `v_dot2_f32_bf16` (`dot12-insts`) exists on gfx11, gfx12, gfx950 and later. The gfx1030 feature set (`FeatureISAVersion10_3_0`) has none of them: its dot list is Dot1/2/5/6/7/10.[^feat]

What this means for occupancy: **bf16 never costs waves on gfx1030. It costs VALU issue slots inside a held slot.** Every probe kernel stays at ≤ 12 VGPR, 0 LDS, 0 scratch, so 16 waves/SIMD32 from VGPR ([vgpr-occupancy.md](vgpr-occupancy.md)). The cost is a fixed number of VALU ops per element. Each one is a full-rate issue that the SIMD can't spend on DOT/FMA work ([dot-issue-occupancy.md](dot-issue-occupancy.md), [issue-pipe-occupancy.md](issue-pipe-occupancy.md)). The rows below are ROCm 7.14.0 (`clang-rocm-71400`, ROCm/llvm-project `46fcb339`) on Compiler Explorer, `-O3`, gfx1030, unless marked otherwise.[^probe]

Does **not** change extras HIP or any UNC card (see §5). No tok/s. Do not restate the FA pin. Rounding of the final f32 → bf16 store is the epilogue topic: see `cvt-pack-epilogue-occupancy.md` on branch `idle/cvt-pack-epilogue-2026-12-09`. This page covers bf16 used as an **arithmetic** type.

Date: **2026-12-16** Europe/Paris.

Companions: [valu.md](../arch-and-memory/valu.md) (no bf16 DOT row), [hip-craft.md](../hip-craft/hip-craft.md) §7.1 (bf16 emulation, force fp16), [dot-issue-occupancy.md](dot-issue-occupancy.md), [trans-occupancy.md](trans-occupancy.md), [exec-divergence-occupancy.md](exec-divergence-occupancy.md), [vgpr-occupancy.md](vgpr-occupancy.md).

## 1. Take / Leave

| Verdict | Rule | Timing |
|---|---|---|
| **Take** | Treat bf16 as a **storage** type on gfx1030. Unpack once to f32 (1 VALU: `v_lshlrev_b32 16` for the low half, `v_and_b32 0xffff0000` for the high half, or free through `global_load_short_d16_hi` on a scalar load). Do all math and accumulation in f32, and round once at the store. | Now (review rule for new HIP) |
| **Take** | Budget **+5 VALU per bf16 result** for every op whose result type is `__hip_bfloat16` (`v_bfe_u32` + `v_or_b32 0x400000` + `v_cmp_u_f32` + `v_add3_u32 …0x7fff` + `v_cndmask`). This includes `__hmax`/`__hmin`, where the round is a no-op on non-NaN inputs (host model: 100 000 / 100 000 identical), and the compiler still emits it.[^probe][^llvm-expand] | Now |
| **Take** | For fp16 GEMV/GEMM inner loops, plain C `fmaf((float)a.x,(float)b.x, fmaf((float)a.y,(float)b.y,acc))` is enough. ROCm 7.14 folds it to `v_dot2c_f32_f16` on gfx1030 (same loop as the `__builtin_amdgcn_fdot2` version: 18 instructions, 4 `v_dot2c`). LLVM's `performFMACombine` does this under fp-contract when Dot10 is present and the f32 denormal mode is IEEE.[^llvm-fdot2][^probe] There is **no** bf16 analogue of this fold. | Now (awareness) |
| **Leave** | `__hfma2` / `__hadd2` / `__hmul2` on `__hip_bfloat162` as a "packed" fast path. On gfx1030 one `__hfma2` is **19 VALU** (6 unpack, 2 `v_fmac_f32`, 2 × 5 RNE, 1 `v_perm_b32` repack). The same shape in fp16 is **1** `v_pk_fma_f16`.[^probe] | Dead on gfx1030 |
| **Leave** | bf16 accumulators (`acc = __hfma2(w, x, acc)` in a loop). Each step rounds back to bf16, so the probe GEMV loop goes from 39 to **88 instructions / 69 VALU** per 16 B weight load and from 9 to 12 VGPR. It is also less accurate than an f32 accumulator.[^probe] | Dead |
| **Leave** | Expecting gfx1100 to save naive bf16 code. gfx1100 lowers C bf16 math **the same way** (promote + RNE). `v_dot2_f32_bf16` shows up **only** through `__builtin_amdgcn_fdot2_f32_bf16`, never from C `fmaf` pairs.[^probe] | Later (only if a gfx1100 tile ships) |
| **Leave** | Relying on `__hfma` being a correctly rounded bf16 FMA. Both headers (ROCm 7.14 native `__bf16`, hipcc 5.7.1 struct) compute an f32 FMA and then round to bf16. That double-rounds in 47 of 200 000 targeted triples (host model; for example `a=0xc2cc b=0xc0e0 c=0x37e2` → `0x4432`, correctly rounded `0x4433`).[^model] Fine for inference. Not bit-exact against a true bf16 FMA reference. | Later (only for bit-exact tests) |
| **Leave** | Native `__bf16` arithmetic built with the box's Debian clang 17 / hipcc 5.7.1. clang 17 stores the f32 result's high half with `global_store_short_d16_hi`, i.e. it **truncates** (rounds toward zero). In the host model, 36 523 / 100 000 random adds differ from RNE. ROCm 7.14 emits RNE.[^probe][^model] | Dead (dest is 7.14) |

## 2. Per-op cost (whole kernel, one element per lane)

The kernels are 1-D elementwise, `amdgpu_flat_work_group_size(1,256)`, `__restrict__` everywhere. The address math is the same in every row, so the useful number is the **VALU delta** against the f16/f32 row of the same shape.[^probe]

| Kernel (gfx1030, 7.14) | Total insts | VALU | Math ops seen | RNE ops | VGPR | waves/SIMD (VGPR) |
|---|---|---|---|---|---|---|
| `f32` fma | 20 | 12 | 1 `v_fmac_f32` | 0 | 8 | 16 |
| `f16` fma | 20 | 12 | 1 `v_fmac_f16` | 0 | 8 | 16 |
| `bf16` fma | 27 | 19 | 1 `v_fmac_f32` (+0 unpack: `global_load_short_d16_hi` puts bf16 in the f32 high half) | 5 | 11 | 16 |
| `bf16` add / mul | 24 | 16 | 1 `v_add_f32` / `v_mul_f32` | 5 | 8 | 16 |
| `bf16` max | 24 | 16 | 1 `v_max_f32` | 5 (redundant) | 8 | 16 |
| `bf16` `<` | 22 | 14 | 1 `v_cmp_lt_f32` + `v_cndmask` | 0 | 8 | 16 |
| `bf16` negate | 14 | 8 | `v_xor_b32 0x8000` | 0 | 4 | 16 |
| `bf16` → f32 | 15 | 9 | 1 `v_lshlrev_b32 16` | 0 | 4 | 16 |
| `h2` fma (fp16 x2) | 20 | 12 | 1 `v_pk_fma_f16` | 0 | 8 | 16 |
| `bf16x2` fma | 40 | 30 | 6 unpack + 2 `v_fmac_f32` + 1 `v_perm_b32` | 10 | 8 | 16 |
| `h2` add | 18 | 10 | 1 `v_pk_add_f16` | 0 | 6 | 16 |
| `bf16x2` add | 35 | 26 | 4 unpack + 2 `v_add_f32` + 1 `v_perm_b32` | 10 | 8 | 16 |

gfx1100 (same compiler) gives the same op classes and RNE counts. The totals are higher only because of `s_delay_alu`, and every gfx1100 kernel reports `next_free_sgpr` 16.[^probe]

The hipcc 5.7.1 header (`struct __hip_bfloat16`, hand-written RNE in `__float2bfloat16`) is worse in a different way. Its RNE tests the exponent and **branches**: `s_and_saveexec_b32` / `s_xor_b32` / `s_andn2_saveexec_b32` / `s_or_b32 exec_lo` around the two arms. `__hadd` is 34 instructions / 20 VALU, `__hfma` 37 / 23, `__hfma2` 59 / 37, and `__hmax` 36 / 22, with 3 `v_max_f32` (two canonicalizes plus the max).[^probe][^h571] That is EXEC bookkeeping on SALU inside the slot ([exec-divergence-occupancy.md](exec-divergence-occupancy.md), [salu-occupancy.md](salu-occupancy.md)).

## 3. Reductions and inner loops

| Kernel (gfx1030, 7.14) | What | Total | VALU | RNE ops | VGPR |
|---|---|---|---|---|---|
| `k_f16_acc8` | 8-element sum, `_Float16` accumulator | 23 | 17 | 0 (7 `v_add_f16`) | 7 |
| `k_f32acc8_bf16in` | 8 bf16 in, f32 accumulator, 1 round at the end | 37 | 31 | 2 (one round) | 8 |
| `k_bf16_acc8` | 8-element sum, `__bf16` accumulator | 72 | 66 | 14 (7 rounds) | 8 |

GEMV inner loop, per iteration. Each iteration is one 16 B weight load = 8 MACs. `x` is wave-uniform, so it comes in through `s_load_dwordx4`. Accumulation is f32 unless stated.[^probe]

| Loop (gfx1030, 7.14) | Loop insts | VALU | MAC ops | Unpack | VGPR |
|---|---|---|---|---|---|
| fp16, `__builtin_amdgcn_fdot2` | 18 | 8 | 4 `v_dot2c_f32_f16` | 0 | 8 |
| fp16, plain C `fmaf` pairs | 18 | 8 | 4 `v_dot2c_f32_f16` (auto-folded) | 0 | 8 |
| bf16 → f32, plain C | 39 | 20 | 8 `v_fmac_f32` | 8 VALU + 8 SALU (`s_lshl_b32 16` / `s_and_b32 0xffff0000` for uniform `x`) | 9 |
| bf16, `__hfma2`-style bf16 accumulator | 88 | 69 | 8 `v_fmac_f32` | 16 | 12 |
| gfx1100: bf16 → f32, plain C | 44 | 16 lines (VOPD pairs `v_dual_fmac_f32 :: v_dual_lshlrev/and`) | 8 FMAC | 8 | 9 |
| gfx1100: `__builtin_amdgcn_fdot2_f32_bf16` | 22 | 8 | 4 `v_dot2_f32_bf16` | 0 | 8 |

Reading it: on gfx1030, at the same bytes per iteration, the MAC part is **16 VALU for bf16 (8 unpack + 8 FMAC) vs 4 for fp16 (DOT2)**, i.e. 4× the issue for one weight vector. The uniform activation side adds 8 more SALU. That is the arithmetic behind "force `--dtype float16`" in [hip-craft.md](../hip-craft/hip-craft.md) §7.1 at the instruction level. It does not depend on VGPR occupancy: VGPR goes 8 → 9, still 16 waves/SIMD.

Debian clang 17 deleted the loop in the three plain-C GEMV kernels (stored 0). This was not investigated, and those rows are unused. The builtin fdot2 loop compiled normally (7 instructions, 4 `v_dot2`).[^probe]

## 4. Why (LLVM main @ `86a6cddc`)

1. **Promote.** When bf16 is a legal type, `SITargetLowering` sets `Promote` for `FADD`, `FSUB`, `FMUL`, `FDIV`, `FMA`, `FMINNUM`/`FMAXNUM`, `FMINIMUM`/`FMAXIMUM`, the transcendental ops, `FCANONICALIZE` and `SETCC` on `MVT::bf16`. Promoting to `v2bf16` happens only under `hasBF16PackedInsts()`, which the source comment describes as "Only targets with packed bf16 instructions, e.g. gfx13". `FP_ROUND` to bf16 is `Expand`. `FABS`/`FNEG` are `Legal`.[^llvm-promote]
2. **Expand = integer RNE.** `TargetLowering::expandFP_ROUND` builds `lsb = (u >> 16) & 1; u + 0x7fff + lsb`, and on NaN uses `u | 0x400000` instead of rounding. That is exactly the `v_bfe_u32` / `v_add3_u32 …0x7fff` / `v_cmp_u_f32` / `v_or_b32 0x400000` / `v_cndmask` group in every bf16 row.[^llvm-expand]
3. **Features.** `bf16-cvt-insts` = "Has bf16 conversion instructions", `bf16-pk-insts` = "Has bf16 packed instructions (fma, add, mul, max, min)", and `dot12-insts` = "Has v_dot2_f32_bf16 instructions". They are listed under gfx950 (`FeatureISAVersion9_5_Common`), gfx11 (`FeatureISAVersion11_Common`, Dot12 only), gfx12 (Dot12 only), gfx1250 (`FeatureISAVersion12_50_Common`, cvt + pk) and gfx13 (cvt + pk). `FeatureISAVersion10_3_0` lists none of them.[^feat]
4. **The fp16 fold has no bf16 twin.** `performFMACombine` exits unless `hasDot10Insts()` and the result is f32. It then matches `FMA((F32)S0.x, (F32)S1.x, FMA((F32)S0.y, (F32)S1.y, z))` → `FDOT2` on v2f16, guarded by contract flags and the f32 denormal mode.[^llvm-fdot2]
5. **Headers.** ROCm 7.14 `amd_hip_bf16.h` writes `__hadd` as `(__bf16)a + (__bf16)b`, `__hfma` as `__builtin_elementwise_fma` on `__bf16`, and `__hfma2` the same on `__bf16_2`. So the native-`__bf16` probe is the header's real lowering.[^hdr714]

## 5. extras check (read-only, `rdna_extras` @ `4569f249`)

The gfx1030 HIP files that take bf16 already follow the Take row: they convert to f32 at load and back at store. `ple_short_conv_rdna2.cu` uses `to_f32<__hip_bfloat16>` → `__bfloat162float`, `from_f32` → `__float2bfloat16`, and `load_weight_f32`.[^x-ple] `fa_rdna2_kv_traits.cuh` converts bf16 KV to fp16 per element (`__float2half_rn(__bfloat162float(v))`, 8 per `uint4`) so the FA hot loop stays fp16/DOT2.[^x-fa] `mrope_rdna2.cu` and `rdna/dsv4/mhc.cu` use the same `to_f32` pattern. A grep for `__hadd2`/`__hsub2`/`__hmul2` on bf16 types in `csrc/rocm` finds only `q_gemm_rdna3_wmma.cu` (gfx11 path) and `quickreduce/base.h` (CDNA quick-reduce). Neither is a gfx1030 hot path.[^x-grep]

Verdict: **Take, already Live** for the RDNA2 files. **Leave / no action**: nothing here changes extras HIP or any UNC card. Possible **Later** item for whoever owns FA KV traits: the bf16 → fp16 KV conversion costs 2 VALU per element (shift + `v_cvt_f16_f32`). That only matters if bf16 KV ever becomes a produce path. Today dest forces fp16.

## Sources

1. LLVM `SIISelLowering.cpp` @ `86a6cddc` (bf16 Promote list, `hasBF16PackedInsts`, FP_ROUND Expand, `performFMACombine`).
2. LLVM `TargetLowering.cpp` @ `86a6cddc` (`expandFP_ROUND`).
3. LLVM `GCNFeatures.td` @ `86a6cddc` (feature definitions and per-generation feature sets).
4. ROCm/rocm-systems `release/therock-7.14` @ `81f82fee` `amd_hip_bf16.h`.
5. Compiler Explorer `clang-rocm-71400` = ROCm/llvm-project `46fcb339` (version string in probe), Debian clang 17.0.6 / HIP 5.7.31921 on the box.
6. opengfx1030/vllm-rdna `rdna_extras` @ `4569f249` (read-only).
7. Probe folder [`probes/bf16-lowering-2026-12-16/`](../../probes/bf16-lowering-2026-12-16/README.md).

[^llvm-promote]: llvm/llvm-project [`SIISelLowering.cpp` L226–L262 @ `86a6cddca5e76ec3a7563f940e114bff8e1e934b`](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L226-L262).
[^llvm-expand]: llvm/llvm-project [`TargetLowering.cpp` L14084–L14130 @ `86a6cddca5e76ec3a7563f940e114bff8e1e934b`](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/CodeGen/SelectionDAG/TargetLowering.cpp#L14084-L14130) (`expandFP_ROUND`: `+0x7fff + lsb`, NaN `| 0x400000`).
[^feat]: llvm/llvm-project [`GCNFeatures.td` @ `86a6cddca5e76ec3a7563f940e114bff8e1e934b`](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/GCNFeatures.td): definitions [L728–L734](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/GCNFeatures.td#L728-L734), [L951–L953](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/GCNFeatures.td#L951-L953); gfx1030 set [L2366–L2380](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/GCNFeatures.td#L2366-L2380); gfx950 L2262/L2268, gfx11 L2395, gfx12 L2519, gfx1250 L2623–L2624, gfx13 L2879–L2880.
[^llvm-fdot2]: llvm/llvm-project [`SIISelLowering.cpp` L18820–L18875 @ `86a6cddca5e76ec3a7563f940e114bff8e1e934b`](https://github.com/llvm/llvm-project/blob/86a6cddca5e76ec3a7563f940e114bff8e1e934b/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L18820-L18875) (`performFMACombine`: `hasDot10Insts()`, f32 only, FMA-tree → FDOT2 v2f16, contract + denorm guard). The fold firing in ROCm 7.14 is shown by the probe, not by reading the ROCm/llvm-project `46fcb339` source.
[^hdr714]: ROCm/rocm-systems [`amd_hip_bf16.h` L804–L805, L849–L851, L936–L938 @ `81f82feea7120c02434d4432a2f373af0aa18dd0`](https://github.com/ROCm/rocm-systems/blob/81f82feea7120c02434d4432a2f373af0aa18dd0/projects/clr/hipamd/include/hip/amd_detail/amd_hip_bf16.h#L804-L851).
[^h571]: Box Debian HIP 5.7.31921 `/usr/include/hip/amd_detail/amd_hip_bf16.h` L137–L170 (`__float2bfloat16` exponent-test RNE), L314–L342 (`__hadd`, `__hfma` via `__ocml_fma_f32`). This is a package file with no git SHA; it was compiled as `k_hdr_*` in the probe.
[^probe]: [`probes/bf16-lowering-2026-12-16/`](../../probes/bf16-lowering-2026-12-16/README.md): `results_ce714_gfx1030.txt`, `results_ce714_gfx1100.txt`, `results_clang17_gfx1030.txt`, `results_clang17_gfx1100.txt`, `results_hipcc571_hdr_gfx1030.txt`, plus the `.s` for each. CE `clang-rocm-71400` reports `clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)`.
[^model]: [`probes/bf16-lowering-2026-12-16/check_model.out`](../../probes/bf16-lowering-2026-12-16/check_model.out) from `check_model.py` (seed 20261216; exact rational reference).
[^x-ple]: opengfx1030/vllm-rdna [`csrc/rocm/ple_short_conv_rdna2.cu` L355–L380 @ `4569f249bdfbecd2959912cdd384e5a457fbafca`](https://github.com/opengfx1030/vllm-rdna/blob/4569f249bdfbecd2959912cdd384e5a457fbafca/csrc/rocm/ple_short_conv_rdna2.cu#L355-L380).
[^x-fa]: opengfx1030/vllm-rdna [`csrc/rocm/fa_rdna2_kv_traits.cuh` L75–L95 @ `4569f249bdfbecd2959912cdd384e5a457fbafca`](https://github.com/opengfx1030/vllm-rdna/blob/4569f249bdfbecd2959912cdd384e5a457fbafca/csrc/rocm/fa_rdna2_kv_traits.cuh#L75-L95).
[^x-grep]: `rg -n "__h(fma|mul|add|sub)2?\s*\(" csrc/rocm | rg -i "bf|bfloat"` on opengfx1030/vllm-rdna [`4569f249bdfbecd2959912cdd384e5a457fbafca`](https://github.com/opengfx1030/vllm-rdna/tree/4569f249bdfbecd2959912cdd384e5a457fbafca) (read-only sparse clone of `csrc/`).
