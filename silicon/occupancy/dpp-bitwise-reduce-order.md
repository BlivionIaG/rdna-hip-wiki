---
title: "Bit-identical wave32 reductions: DPP / permlanex16 in warp_sum order, and the compiler doing it for you (gfx1030)"
updated: 2026-12-03
sources:
  - https://github.com/Vop3p/dual-6900xt-flash-next-tuning/commit/08887bdadfe3b98b2147948b301fa8717645a358
  - https://github.com/Vop3p/Strata/blob/10b9ea881ec54b19f3e909a2497821323d1fa786/engine/src/kernels/cuda/iq_kernels.cu
  - https://github.com/unixyo/strata-rdna2-gfx1030-recipe/tree/d63a33ba07362e6a4f9d0f7bda073d134daae02d
  - https://github.com/llvm/llvm-project/commit/17cc4f77109d91e42731bc128ecec12569afb7f5
  - https://github.com/llvm/llvm-project/commit/c9355b8eb0e27299853f17d9ea823bf37fd01d9f
  - https://github.com/llvm/llvm-project/blob/371fc071d84f2af2e6bb78bbbb3d6cb820976d83/llvm/lib/Target/AMDGPU/AMDGPUInstCombineIntrinsic.cpp
  - https://github.com/llvm/llvm-project/blob/371fc071d84f2af2e6bb78bbbb3d6cb820976d83/llvm/lib/Target/AMDGPU/GCNDPPCombine.cpp
  - https://github.com/llvm/llvm-project/blob/371fc071d84f2af2e6bb78bbbb3d6cb820976d83/llvm/lib/Target/AMDGPU/SIInstrInfo.cpp
  - https://github.com/ROCm/rocm-systems/blob/f6f2c21b4a0f7cca5770660f7378eb3ea7e4e88b/projects/clr/hipamd/include/hip/amd_detail/amd_warp_functions.h
  - https://github.com/ROCm/rocm-systems/commit/df0895c23da2d11af942ab0bf435e52b51dfa192
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
---

# Bit-identical wave32 reductions: DPP / permlanex16 in warp_sum order (gfx1030)

Lock: **Occupancy first: no change.** Every variant probed (5-step `__shfl_xor` butterfly, Strata's hybrid, all-VALU DPP, `__shfl_down`, max) sits at **13-17 VGPR, 0 LDS bytes, `; Occupancy: 16`** waves/SIMD on gfx1030 with ROCm 7.14.0, ROCm 10.0.0, LLVM trunk and Debian clang 17 (hipcc 5.7.1). Moving a reduction from `ds_bpermute` to DPP is not a MaxWaves row. What changes is the work inside the slot you already hold: for 4 reduced values, LDS-pipe ops go from 20 to 0, `lgkmcnt` waits from 18 to 1, and kernel instructions from 136 to 90 (ROCm 7.14.0).[^probe] This page extends [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md) (cost model, legal `dpp_ctrl` on GFX10, hazards). It adds the **summation-order** rule that keeps results bitwise equal to a `__shfl_xor` `warp_sum`, and the LLVM InstCombine that now does the rewrite on its own.

Trigger: Vop3p/dual-6900xt-flash-next-tuning `08887bdadfe3b98b2147948b301fa8717645a358` (2026-12-02 18:09 Paris), Strata patch 0008: `STRATA_EXP_TABLE=4` expert kernels use "DPP / permlanex16 reductions in warp_sum order, bitwise". The commit reports gate/up kernels at "-7..-24% per kernel"; that is **their** number, measured on 2x RX 6900 XT, and not re-measured here.[^vop3p-commit] The helpers were ported from unixyo/strata-rdna2-gfx1030-recipe `d63a33ba07362e6a4f9d0f7bda073d134daae02d`, patch `v2/0001`.[^recipe]

No tok/s or ms of our own. No silicon run: the box has no GPU, so "bitwise" below is established by ISA semantics plus a host model of the order, not on gfx1030. Date: **2026-12-03** Europe/Paris.

Companions: [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md), [waitcnt-occupancy.md](waitcnt-occupancy.md) (`lgkmcnt` parks), [exec-divergence-occupancy.md](exec-divergence-occupancy.md) (DPP under full EXEC), [../hip-craft/hip-craft.md](../hip-craft/hip-craft.md) §5.2, [../../toolchain/compiler/README.md](../../toolchain/compiler/README.md) (`__shfl_xor` bounds-check gotcha), [../../kernels/models/inkling2-mini-hip.md](../../kernels/models/inkling2-mini-hip.md) (`row_xmask` encodings).

## Take / Leave

| | |
|---|---|
| **Take** | **Bitwise = same pairing per step, not same instructions.** `warp_sum` is `for (o = 16; o; o >>= 1) v += __shfl_xor(v, o)`. Any replacement that, at every step, adds each lane's value to the value of lane `l ^ o`, with `o` going 16, 8, 4, 2, 1, gives the same float bits, because each step is one IEEE add of the same two operands. The xor-16 step maps to `v_permlanex16_b32` with selects `0x76543210` / `0xfedcba98`. Xor 8 maps to `row_ror:8` (`0x128`) or `row_xmask:8` (`0x168`), xor 4 to `row_xmask:4` (`0x164`), xor 2 to `quad_perm [2,3,0,1]` (`0x4E`) and xor 1 to `quad_perm [1,0,3,2]` (`0xB1`).[^isa70648][^ic-matchers][^model] |
| **Take** | **Operand swap is free for `+`.** The combined instruction is `v_add_f32_dpp vD, vS, vS row_…`: DPP applies to src0, so the hardware computes *partner + own* where the source code says `own + partner`. IEEE add is commutative, so the bits match. The host model found 0 differing lanes in 200,000 trials.[^probe][^model] For `max`, the RDNA 2 `V_MAX_F32` pseudo-code is symmetric for ±0 (+0 wins either way), but with two quiet NaNs it returns S1, and with an sNaN in S0 it returns `Quiet(S0)`. So a swapped max can differ **only in the NaN payload**, and only when both inputs are NaN. Not silicon-tested.[^isa70648] |
| **Take** | **Strata's hybrid leaves two `ds_bpermute` per value that could also go.** `exp_dpp_sum32` replaces xor 16, 2 and 1 but keeps `__shfl_xor_sync(v, 8)` and `(v, 4)`.[^strata-src] On gfx1030, `row_xmask:8` / `row_xmask:4` (or `row_ror:8`) give the same pairing, so the order and the bits are unchanged. Probe at ROCm 7.14.0, NV=4: Strata form 120 instructions, 8 `ds_bpermute`, 9 `lgkmcnt` waits. All-VALU form 94 / 0 / 1, or **90** / 0 / 1 when written with `__builtin_amdgcn_mov_dpp(…, bound_ctrl=true)` and `permlanex16(old = v)`.[^probe] This is an upstream suggestion, not ours to push. |
| **Take** | **`old = 0`, `bound_ctrl = false` costs moves.** For `row_xmask`, `row_ror` and `quad_perm` with full row/bank masks every lane has a source, so `old` is never read. But `update_dpp(0, …, false)` makes LLVM materialise `v_mov_b32 vN, 0` copies, which is 94 vs 90 instructions in the probe. GCNDPPCombine folds when masks are full **and** (`bound_ctrl` = zero **or** `old` = 0). Otherwise it needs `old` = the identity of the op.[^dppcombine][^probe] |
| **Take** | **LLVM trunk now does this rewrite itself, bitwise.** `[AMDGPU][InstCombine] Optimize constant shuffle patterns` (`17cc4f77`, llvm#192246, 2026-05-13) evaluates `ds_bpermute` / `wave.shuffle` lane indices per lane. When the map is a fixed pattern it emits `update_dpp` (quad_perm, mirror, `row_ror`, `row_share`, `row_xmask` on GFX10+), `mov_dpp8`, `permlane16`, `permlanex16` or `ds_swizzle`, one-for-one, with `old = poison` and `bound_ctrl = 1`. Nothing is re-associated, so order and bits are kept.[^llvm-17cc4f77][^ic-matchers] On LLVM trunk `d4390a9e`, the plain 5-step `__shfl_xor` `warp_sum` (both header forms) compiles to `permlanex16` → `row_ror:8` → `row_xmask:4` → `quad_perm 0x4E` → `0xB1`, with **0 `ds_bpermute`, 86 instructions**. That beats the hand-written DPP (90-94). The max butterfly gets `v_max_f32_dpp` in 102 instructions, against 146 for hand-written DPP max at every compiler.[^probe] |
| **Take** | **Which pin folds what (gfx1030, probe):** ROCm **7.14.0** amd-llvm `46fcb339` has neither `17cc4f77` nor `c9355b8e`: 20 `ds_bpermute` for every shuffle form. ROCm **10.0.0** amd-llvm `8f497e09` has `17cc4f77` but not `c9355b8e`. It folds a **raw** lane-xor helper (`ds_bpermute(((mbcnt_lo ^ m) << 2))`, no bounds select) to the DPP form in 86 instructions. It does **not** fold HIP's own `__shfl_xor`, whose `index >= ((self + width) & ~(width - 1)) ? self : index` select survives as `v_cndmask` and keeps all 20 `ds_bpermute`. LLVM **trunk** has both and folds both. Ancestry was checked with the GitHub compare API.[^probe][^llvm-c9355b8e][^hip-hdr] |
| **Take** | **The last step does not fuse when only lane 0 consumes it.** In a `warp_sum` that feeds `if ((t & 31) == 0) store`, the final add is sunk into the store branch, after `v_cmpx`. The `v_mov_b32_dpp quad_perm:[1,0,3,2]` stays above it under full EXEC, which is correct because it must read lanes the branch disables. GCNDPPCombine only folds a `mov_dpp` whose uses are in the same basic block, so you pay +1 VALU per value. This is cheap, and it is not a bug.[^dppcombine][^probe] |
| **Leave** | **Ascending order is not `warp_sum`.** `row_xmask:1,2,4,8` then `permlanex16`, the full-reduce shape in [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md) Take row 1 and what LLVM's atomic optimizer emits, gives the same sum with a different grouping. It differs in lane 0 in **59.0%** of host-model trials. `row_shr:8,4,2,1` + cross-row (the extras `REDUCE_SUM_DPP_WAVE32` shape) differs in **57.6%**. Both are fine as reductions. Neither may be called "bitwise warp_sum".[^model] |
| **Leave** | **`__shfl_down` trees do not become DPP.** `shfl_down(v, d)` reads `l + d`, with self-fallback past the width. That crosses rows and is not a fixed row/quad pattern, so trunk and ROCm 10.0 only turn the `d = 16` step into a `ds_swizzle` (4 `ds_swizzle` + 16 `ds_bpermute`), which is still the LDS pipe. Lane 0 of a `shfl_down` tree equals lane 0 of the xor `warp_sum` bitwise (same pairs for `l < d`; model: 0 differences). So if you want the compiler to remove LDS traffic, write the reduction as a **xor** butterfly.[^probe][^model] |
| **Leave** | `__builtin_amdgcn_wave_shuffle` exists in ROCm 7.14.0, ROCm 10.0.0 and trunk clang (not Debian clang 17). The current rocm-systems header uses it in `__shfl_xor` / `__shfl_down` (`df0895c2`, 2026-07-21), but on ROCm 7.14.0 it still lowers to `ds_bpermute`: the builtin alone does not buy DPP.[^hip-hdr][^probe] |

## 1. Order algebra (why the bits match)

At step `o`, `warp_sum` sets `v[l] = v[l] + v[l ^ o]` for all 32 lanes at once. After the five steps every lane holds the same tree, `((… (x0 + x16) + (x8 + x24)) …)`, so all 32 lanes are bit-identical (host model: 200,000 / 200,000). A replacement keeps the bits if and only if each step pairs the same lanes. Which instruction moves the data does not matter: DPP, `permlanex16` and `ds_bpermute` all copy 32-bit values unchanged. RDNA 2 lane maps:[^isa70648]

| xor `o` | gfx1030 VALU op | `dpp_ctrl` | Why it is `l ^ o` |
|---|---|---|---|
| 16 | `v_permlanex16_b32 v, v, 0x76543210, 0xfedcba98` | — (VOP3) | lane `j` of one 16-lane row reads lane `j` of the other row |
| 8 | `row_ror:8` / `row_xmask:8` | `0x128` / `0x168` | `(j + 8) mod 16 == j ^ 8` for `j < 16` |
| 4 | `row_xmask:4` | `0x164` | `row_xmask:M` reads `j ^ M` in the row (GFX10+) |
| 2 | `quad_perm [2,3,0,1]` | `0x4E` | `j ^ 2` in the quad |
| 1 | `quad_perm [1,0,3,2]` | `0xB1` | `j ^ 1` in the quad |

`row_share` / `row_xmask` are legal from GFX10 (`SIInstrInfo` rejects them below GFX10 except the GFX90A `row_newbcast` subset). `row_bcast` and wave shifts are illegal on GFX10+, so a gfx9 reduce copy cannot sneak in.[^siinstrinfo] InstCombine tries these matchers in a fixed order: quad_perm, half/full mirror, `row_ror`, `row_share`, `row_xmask`, DPP8, `permlane16`, `permlanex16`, then `ds_swizzle`. That order is why xor 8 comes out as `row_ror:8`, not `row_xmask:8`. Both pair the same lanes.[^ic-matchers]

## 2. Probe (NV = 4 values per lane, gfx1030, wave32)

Source: [probes/dpp-bitwise-reduce-order-2026-12-03/](../../probes/dpp-bitwise-reduce-order-2026-12-03/README.md). Counts are inside kernel `k`.[^probe]

| Variant | ROCm 7.14.0 insts / `ds_bpermute` / lgkm waits | ROCm 10.0.0 | LLVM trunk | VGPR / Occ |
|---|---|---|---|---|
| `__shfl_xor` warp_sum (hipcc 5.7.1 body) | 136 / 20 / 18 | 136 / 20 / 18 | **86 / 0 / 1** | 15 / 16 |
| `__shfl_xor` warp_sum (rocm-systems `f6f2c21b` body, `wave_shuffle`) | 136 / 20 / 18 | 136 / 20 / 18 | **86 / 0 / 1** | 15 / 16 |
| raw lane-xor `ds_bpermute`, no bounds select | 121 / 20 / 18 | **86 / 0 / 1** | **86 / 0 / 1** | 15 / 16 |
| Strata `exp_dpp_sum32` (x16 + xor8/4 shfl + quad_perm) | 120 / 8 / 9 | 120 / 8 / 9 | 94 / 0 / 1 | 15-16 / 16 |
| all-VALU same order, `update_dpp(old=0)` | 94 / 0 / 1 | 94 / 0 / 1 | 94 / 0 / 1 | 15-16 / 16 |
| all-VALU same order, `mov_dpp(bc=1)`, `permlanex16(old=v)` | **90 / 0 / 1** | 90 / 0 / 1 | 90 / 0 / 1 | 15 / 16 |
| ascending `row_xmask 1,2,4,8` + x16 (**not bitwise**) | 86 / 0 / 1 | 86 / 0 / 1 | 86 / 0 / 1 | 15-16 / 16 |
| `__shfl_down` tree | 130 / 20 / 18 | 128 / 16 (+4 `ds_swizzle`) / 18 | 128 / 16 (+4 `ds_swizzle`) / 18 | 15 / 16 |
| max: `__shfl_xor` / hand DPP | 164 / 20 / 18 · 146 / 0 / 1 | same | **102** / 0 / 1 · 146 / 0 / 1 | 13 / 17, 16 |

Real HIP 5.7.1 headers through `hipcc --offload-arch=gfx1030` (Debian clang 17.0.6): `__shfl_xor` and `__shfl_down` warp sums are 5 `ds_bpermute_b32` + 5 `s_waitcnt lgkmcnt(0)` each, 6 VGPR, Occupancy 16. Debian clang 17 (header-free probe, `results.txt`) has the same `ds_bpermute` / DPP / `permlanex16` counts as ROCm 7.14.0 in every variant; its instruction totals differ by up to 10.[^probe]

## 3. What this means for gfx1030 code

- If a kernel must stay bitwise equal to its `__shfl_xor` fallback (as Strata's mode 9 vs mode 8 must), write the DPP chain **descending**, with the xor masks 16, 8, 4, 2, 1 in that order. That is the only constraint.
- On the ROCm 7.14.0 pin, hand-written DPP is the only way to get there. Use `mov_dpp(…, bound_ctrl=true)` and `permlanex16(v, v, …)` to save the `old`-copies.
- On a compiler with `17cc4f77` + `c9355b8e`, a plain `__shfl_xor` butterfly is already the optimal DPP chain, so hand-written helpers become redundant (but still correct).
- The xor butterfly is the shape the compiler can rewrite. A `__shfl_down` tree is not.

## Sources

1. AMD "RDNA 2" Instruction Set Architecture Reference Guide (Document 70648): §6.9 DPP, Table 91 DPP_CTRL, `V_PERMLANEX16_B32`, `V_MAX_F32` pseudo-code.
2. LLVM `llvm/lib/Target/AMDGPU/AMDGPUInstCombineIntrinsic.cpp`, `GCNDPPCombine.cpp`, `SIInstrInfo.cpp` at `371fc071d84f2af2e6bb78bbbb3d6cb820976d83`; commits `17cc4f77109d91e42731bc128ecec12569afb7f5`, `c9355b8eb0e27299853f17d9ea823bf37fd01d9f`.
3. ROCm/rocm-systems `projects/clr/hipamd/include/hip/amd_detail/amd_warp_functions.h` at `f6f2c21b4a0f7cca5770660f7378eb3ea7e4e88b`; commit `df0895c23da2d11af942ab0bf435e52b51dfa192`.
4. Vop3p/dual-6900xt-flash-next-tuning `08887bdadfe3b98b2147948b301fa8717645a358`; Vop3p/Strata `prod/0217dec` at `10b9ea881ec54b19f3e909a2497821323d1fa786`; unixyo/strata-rdna2-gfx1030-recipe `d63a33ba07362e6a4f9d0f7bda073d134daae02d`.
5. Probe: [probes/dpp-bitwise-reduce-order-2026-12-03/](../../probes/dpp-bitwise-reduce-order-2026-12-03/README.md) (Compiler Explorer `clang-rocm-71400`, `clang-rocm-100000`, `clang_trunk`; box Debian hipcc 5.7.1 / clang 17.0.6), 2026-12-03.

Footnotes:

[^vop3p-commit]: Vop3p/dual-6900xt-flash-next-tuning commit `08887bdadfe3b98b2147948b301fa8717645a358` (2026-12-02 18:09 Paris), `patches/strata/0008-0217dec-2x6900xt.patch` L669-L709 (`exp_dpp_sum32` / `exp_dpp_max32`). <https://github.com/Vop3p/dual-6900xt-flash-next-tuning/commit/08887bdadfe3b98b2147948b301fa8717645a358>
[^strata-src]: Vop3p/Strata `engine/src/kernels/cuda/iq_kernels.cu` @ `10b9ea881ec54b19f3e909a2497821323d1fa786` (branch `prod/0217dec`) L867-L871 (`warp_sum`), L873-L921 (`exp_dpp_sum32`, gated `__GFX10__ || __GFX11__ || __GFX12__`, not `STRATA_HIP_GFX906`). <https://github.com/Vop3p/Strata/blob/10b9ea881ec54b19f3e909a2497821323d1fa786/engine/src/kernels/cuda/iq_kernels.cu#L867-L921>
[^recipe]: unixyo/strata-rdna2-gfx1030-recipe @ `d63a33ba07362e6a4f9d0f7bda073d134daae02d`, `patches/v2/0001-phase1-rdna2-kernels-and-smart-v1.patch` L638-L668 ("Exact descending XOR order … bitwise identical to __shfl_xor_sync"). <https://github.com/unixyo/strata-rdna2-gfx1030-recipe/blob/d63a33ba07362e6a4f9d0f7bda073d134daae02d/patches/v2/0001-phase1-rdna2-kernels-and-smart-v1.patch>
[^isa70648]: AMD "RDNA 2" ISA Reference Guide, doc 70648: §6.9 DPP, Table 91 DPP_CTRL, `V_PERMLANEX16_B32` (opcode 888), `V_MAX_F32` (VOP2 16) pseudo-code. <https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture> (PDF, no commit SHA; read from the box copy 2026-12-03)
[^ic-matchers]: `llvm/lib/Target/AMDGPU/AMDGPUInstCombineIntrinsic.cpp` @ `371fc071d84f2af2e6bb78bbbb3d6cb820976d83`: `matchRowRotatePattern` L844, `matchRowXMaskPattern` L865, `isCrossRowPattern` L910, `createUpdateDpp` (poison old, bound_ctrl=1) L988, `matchShuffleToHWIntrinsic` L1049-L1124, `tryOptimizeShufflePattern` L1128, dispatch for `amdgcn_wave_shuffle` L1941. <https://github.com/llvm/llvm-project/blob/371fc071d84f2af2e6bb78bbbb3d6cb820976d83/llvm/lib/Target/AMDGPU/AMDGPUInstCombineIntrinsic.cpp#L844-L1160>
[^llvm-17cc4f77]: llvm/llvm-project commit `17cc4f77109d91e42731bc128ecec12569afb7f5` "[AMDGPU][InstCombine] Optimize constant shuffle patterns (#192246)", 2026-05-13. <https://github.com/llvm/llvm-project/commit/17cc4f77109d91e42731bc128ecec12569afb7f5>
[^llvm-c9355b8e]: llvm/llvm-project commit `c9355b8eb0e27299853f17d9ea823bf37fd01d9f` "[AMDGPU] Tighten mbcnt result range in InstCombine (#232066)", 2026-10-14: folds HIP `__shfl_xor` bounds check when width is the wave size. Ancestry (GitHub compare): not an ancestor of ROCm/llvm-project `46fcb339fb61119b337f973c7ca9e710a319fdd0` (ROCm 7.14.0) or `8f497e0992fb7513f7f78a6f6b6f1056c375e961` (ROCm 10.0.0); `17cc4f77` is an ancestor of `8f497e09` only; both are ancestors of trunk `d4390a9e3def0f28902be9112d04cff4ebd5e253`. <https://github.com/llvm/llvm-project/commit/c9355b8eb0e27299853f17d9ea823bf37fd01d9f>
[^dppcombine]: `llvm/lib/Target/AMDGPU/GCNDPPCombine.cpp` @ `371fc071d84f2af2e6bb78bbbb3d6cb820976d83` L22-L37 (combining rules: full masks and bound_ctrl zero or old==0, else old==identity; "mov_dpp … should reside in the same BB as all its uses"). <https://github.com/llvm/llvm-project/blob/371fc071d84f2af2e6bb78bbbb3d6cb820976d83/llvm/lib/Target/AMDGPU/GCNDPPCombine.cpp#L22-L37>
[^siinstrinfo]: `llvm/lib/Target/AMDGPU/SIInstrInfo.cpp` @ `371fc071d84f2af2e6bb78bbbb3d6cb820976d83` L6340-L6362 (wave shifts / broadcasts "not supported on GFX10+"; `ROW_SHARE_FIRST`…`ROW_XMASK_LAST` need GFX10, GFX90A only for row_newbcast/row_share). <https://github.com/llvm/llvm-project/blob/371fc071d84f2af2e6bb78bbbb3d6cb820976d83/llvm/lib/Target/AMDGPU/SIInstrInfo.cpp#L6340-L6362>
[^hip-hdr]: ROCm/rocm-systems `projects/clr/hipamd/include/hip/amd_detail/amd_warp_functions.h` @ `f6f2c21b4a0f7cca5770660f7378eb3ea7e4e88b` L141-L151 (`__lane_id`), L400-L413 (`__shfl_down`), L523-L535 (`__shfl_xor`: bounds select, then `__builtin_amdgcn_wave_shuffle` if available else `ds_bpermute`); switch to `wave_shuffle` in commit `df0895c23da2d11af942ab0bf435e52b51dfa192` (2026-07-21). Debian hipcc 5.7.1 `/usr/include/hip/amd_detail/amd_warp_functions.h` L403-L408 is the older `ds_bpermute` body. <https://github.com/ROCm/rocm-systems/blob/f6f2c21b4a0f7cca5770660f7378eb3ea7e4e88b/projects/clr/hipamd/include/hip/amd_detail/amd_warp_functions.h#L523-L535>
[^probe]: [probes/dpp-bitwise-reduce-order-2026-12-03/](../../probes/dpp-bitwise-reduce-order-2026-12-03/README.md) `results.txt`, run 2026-12-03 via Compiler Explorer API: `clang-rocm-71400` (`.ident` ROCm/llvm-project `46fcb339fb61119b337f973c7ca9e710a319fdd0`), `clang-rocm-100000` (`8f497e0992fb7513f7f78a6f6b6f1056c375e961`, needs `-g0`), `clang_trunk` (llvm/llvm-project `d4390a9e3def0f28902be9112d04cff4ebd5e253`); box Debian clang 17.0.6 and hipcc 5.7.1. Compile-only; no GPU.
[^model]: [probes/dpp-bitwise-reduce-order-2026-12-03/order_model.c](../../probes/dpp-bitwise-reduce-order-2026-12-03/order_model.c) → `order_model.out` (200,000 trials, 4 input distributions, host binary32 RNE, `-ffp-contract=off`). Models lane pairing order only; not silicon; NaN payloads and denormal mode not modelled.
