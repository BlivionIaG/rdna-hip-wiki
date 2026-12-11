---
title: "FP32 sin / cos / pow / rsqrt lowering vs effective occupancy (gfx1030, RoPE + RMSNorm lens)"
updated: 2026-12-11
sources:
  - https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h
  - https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/llvm/lib/Target/AMDGPU/GCNFeatures.td
  - https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/llvm/lib/Target/AMDGPU/SIISelLowering.cpp
  - https://gitlab.freedesktop.org/mesa/mesa/-/blob/ce00f0f97465171ac83d5eb9988097da2aafa8c0/src/amd/compiler/instruction_selection/aco_select_nir_alu.cpp
  - https://github.com/opengfx1030/vllm-rdna/tree/151e579b25d04ac15afa8f1063869836005d8baf
---

# FP32 sin / cos / pow / rsqrt lowering vs effective occupancy (gfx1030, RoPE + RMSNorm lens)

Lock: **On gfx1030, `v_sin_f32` / `v_cos_f32` take the argument in revolutions with no ±256 input limit, so `__sinf` / `__cosf` / `__sincosf` / `__builtin_amdgcn_sinf` are one multiply by 1/(2π) plus one TRANS op, with no `v_fract`.** LLVM sets `trig-reduced-range` (the "requires fract on trig arguments" feature) only on Southern Islands and Sea Islands; Mesa ACO inserts `v_fract` only below GFX9.[^feat][^trig][^mesa] Plain `sinf` / `cosf` / `sincosf` go to the device-lib accurate path (`__ocml_sin/cos/sincos_f32`): a small-argument Cody-Waite path plus a **Payne-Hanek branch for |x| ≥ 2^17 rad (`0x48000000`)** made of seven `v_mad_u64_u32` against the 2/π bit table.[^hdr][^probe] None of this is a PIX / `llvm-calc-occupancy` MaxWaves input: every probe row is **16 waves/SIMD**, 0 LDS, 0 scratch. The cost is VALU slots and, for RoPE at ≥128k positions, an EXEC-divergent second path.

`rsqrtf` is **not** a bare `v_rsq_f32` under default flags (denormal input scaling: +2 VGPR, 2 `v_cndmask`), `__frsqrt_rn` / `__builtin_amdgcn_rsqf` are bare `v_rsq` (approximate despite the `_rn` name), and `1.f/sqrtf(x)` is the most expensive spelling (correctly-rounded `sqrt` sequence plus a divide).[^hdr][^probe]

Does **not** change extras HIP or any UNC card (§4 notes are Later only). No tok/s. Do not restate the FA pin.

Date: **2026-12-11** Europe/Paris.

Companions: [trans-occupancy.md](trans-occupancy.md) (`v_sin` / `v_cos` / `v_rsq` / `v_sqrt` are ¼-rate TRANS), [vgpr-occupancy.md](vgpr-occupancy.md), [constant-bus-occupancy.md](constant-bus-occupancy.md) (the 1/(2π) literal `0x3e22f983` takes the literal slot). Sibling lowering pages on idle branches `idle/fdiv-lowering-2026-12-08` and `idle/exp-log-lowering-2026-12-10` (not yet on `main`).

## 1. Who decides the lowering

| Spelling | HIP header body (upstream `6e4fa101`) | gfx1030 ISA |
|---|---|---|
| `__sinf` / `__cosf` / `__sincosf` | `__ocml_native_sin/cos_f32`[^hdr] | `v_mul 1/(2π)` + `v_sin` / `v_cos` |
| `__builtin_amdgcn_sinf(r)` | builtin (input already in revolutions) | `v_sin` only |
| `__builtin_sinf` (`llvm.sin.f32`) | not used by the HIP header | `LowerTrig`: `fmul 1/(2π)`, `FRACT` only if `hasTrigReducedRange()`[^trig] → bare `v_sin` on gfx1030 (ROCm 7.14 probe) |
| `sinf` / `cosf` | `__FAST_OR_SLOW(__sinf, __ocml_sin_f32)`: fast only under `__CLANG_GPU_APPROX_TRANSCENDENTALS__`[^hdr] | accurate ocml path |
| `sincosf` | `__ocml_sincos_f32`[^hdr] | accurate, shares one reduction for sin and cos |
| `sincospif` | `__ocml_sincospi_f32`[^hdr] | no Payne-Hanek (π-scaled reduction is exact) |
| `powf` | `__ocml_pow_f32`[^hdr] | full log2·mul·exp2 with specials |
| `rsqrtf` | `__ocml_rsqrt_f32`[^hdr] | `v_rsq` + denormal-input scale (default); bare under FTZ |
| `__frsqrt_rn` | `__builtin_amdgcn_rsqf`[^hdr] | bare `v_rsq` (approximate) |
| `sqrtf` | `__builtin_sqrtf`[^hdr] | correctly-rounded sequence around `v_sqrt` |

## 2. Probe (2026-12-11)

Compile-only. Main table: Debian `hipcc` 5.7.1 (clang 17.0.6, device libs `rocm-device-libs-17`), `--offload-arch=gfx1030 --cuda-device-only -O3 -S`, real HIP headers, so the ocml bodies are linked. Builtin rows re-checked on Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0, header-free; CE has no device libs for this compiler, so the ocml paths could **not** be compiled at 7.14). 256-thread kernels, **Occupancy 16 waves/SIMD, 0 LDS, 0 scratch in every row**.[^probe]

One angle per lane (sin + cos stored), default flags, VGPR / instructions:

| Kernel | VGPR | Insts | Notes |
|---|---|---|---|
| a0 `sincosf` | 15 | 138 | 1 branch (|x| ≥ 2^17), 7 `v_mad_u64_u32`, 25 `v_cndmask` |
| a1 `sinf` + `cosf` | 17 | 256 | two independent reductions: 2 branches, 14 `v_mad_u64_u32`, 46 `v_cndmask` |
| a2 `__sinf` + `__cosf` | 5 | 22 | 2 `v_mul` + `v_sin` + `v_cos` |
| a3 `__sincosf` | 4 | 18 | one shared `v_mul` |
| a4 `__builtin_amdgcn_sinf/cosf(x·1/2π)` | 4 | 18 | same ISA as a3 (also ROCm 7.14: 4 / 18) |
| a5 `sincospif` | 10 | 53 | no branch, no `v_mad_u64` |
| (7.14) `__builtin_sinf/cosf` | 5 | 22 | bare `v_sin`/`v_cos`, **no `v_fract`** |

Full RoPE, NeoX layout, head_dim 128, one wave per (token, head), 2 pairs per lane, q and k rotated in place:

| Kernel | VGPR | Insts | TRANS |
|---|---|---|---|
| r0 cos/sin **cache** load (vLLM style) | 15 | 87 | 0 |
| r1 `sincosf(p·inv[i])` | 19 | 325 | 0 (all in ocml VALU) |
| r2 `__sinf` / `__cosf` | 13 | 82 | 2 `v_sin` + 2 `v_cos` |
| r3 `__builtin_amdgcn_sinf/cosf` | 13 | 82 | same |
| r4 r3 + explicit `r - floorf(r)` | 13 | 86 | same + 4 VALU for the floor/subtract (no `v_fract` emitted) |

`inv_freq = θ^(−2i/d)`: `powf` 14 VGPR / 149 insts (4 `v_ldexp`, 10 selects); `exp2f(−2i/d·log2 θ)` 8 / 28; `__builtin_amdgcn_exp2f` 8 / 23. `-ffast-math` collapses `powf` to 4 / 21.[^probe]

RMSNorm scale (one rsqrt per lane, 4 elems), default → FTZ:

| Kernel | default VGPR / insts | FTZ | Notes |
|---|---|---|---|
| n0 `rsqrtf` | 10 / 53 | 8 / 48 | default adds input scale (2 `v_cndmask`) |
| n1 `1.f / sqrtf` | 13 / 74 | 13 / 75 | `sqrt` sequence + divide; fast-math 13 / 60 |
| n2 `__builtin_amdgcn_rsqf` | 8 / 48 | 8 / 48 | bare `v_rsq` (ROCm 7.14: same) |
| n3 `__frsqrt_rn` | 8 / 48 | 8 / 48 | identical to n2 |
| n4 `sqrtf` alone | 13 / 63 | 12 / 62 | ROCm 7.14 `__builtin_sqrtf`: 8 VGPR, 5 selects |

Read:

- **Precomputed cache vs on-the-fly fast trig is a memory-vs-TRANS trade, not an occupancy trade.** r0 and r2 sit within 2 VGPRs and both at 16 waves; r2 drops the two cache gathers per pair (one `cache[pos·128+i]` row per token) for 4 TRANS ops per lane.
- **`sincosf` costs ~4× the instructions of the fast path, but still only 19 VGPRs.** At typical RoPE angles (pos < 2^17 with inv ≤ 1) the Payne-Hanek block is skipped by `s_cbranch_execz`. Past 131072 positions the low-`i` lanes take it and the high-`i` lanes do not, so the wave runs both paths under EXEC masks ([exec-divergence-occupancy.md](exec-divergence-occupancy.md)).
- **`sinf` + `cosf` is twice `sincosf`.** clang 17 did not merge the two reductions (a1 vs a0).
- **fp32 angle precision, not trig, bounds long-context RoPE.** `p·inv` in fp32 at p = 131072 has ulp 2^-6 rad before any trig runs. `__sinf` adds one more rounding (the 1/(2π) multiply, ~1 ulp of the angle) on top. Reducing in fp64 first (as extras `inkling2_dspark_rdna2.cu` does) is the way to fix it, not switching `__sinf` → `sincosf`. Hardware `v_sin` accuracy on gfx1030 is **unsourced here and not measured on silicon**.

## 3. Take / Leave / Import

| Verdict | What |
|---|---|
| **Take (Now)** | Fused RoPE in new gfx1030 HIP: `__sincosf` (or `__builtin_amdgcn_sinf/cosf` on a revolutions-scaled angle) when the angle is already range-reduced or bounded (ViT patch grid, short context); no `fract` / `floorf` needed on gfx1030.[^feat][^mesa] |
| **Take (Now)** | `inv_freq` on device: `exp2f(k·log2 θ)` (or the builtin), never `powf` (149 → 23–28 insts). Better: compute it once on host / at load time. |
| **Take (Now)** | RMSNorm / L2-norm scale: `__builtin_amdgcn_rsqf` (= `__frsqrt_rn`) once per row; avoid `1.f/sqrtf`. Keep `rsqrtf` where the sum can be denormal and eps is not added (eps > 2^-126 makes the input normal, so the bare op is safe after `+eps`). |
| **Leave (Now)** | Accurate `sincosf` for long-context RoPE unless the angle is first reduced in fp64; once reduced to [−π, π] the Payne-Hanek path never runs and the remaining cost is the small-argument ocml path (~4× the instructions of `__sincosf`, a0 vs a3). |
| **Leave (Now)** | Do not copy CUDA/GFX6-era `fract` guards before `v_sin` into gfx1030 code; LLVM and Mesa both drop them from GFX8/9 on.[^feat][^mesa] |
| **Dead** | Expecting `__frsqrt_rn` to be correctly rounded on AMD: it is `v_rsq_f32`.[^hdr] |

## 4. Extras check (grep only, `rdna_extras` tip `151e579b`)

No change made. **Later** notes, not cards:

- `inkling2_dspark_rdna2.cu:907-911` reduces `pos·inv_freq` in **fp64** to [−π, π] then calls `sincosf`: correct for long context; the Payne-Hanek branch is never taken. `__sincosf` there would replace the small-argument ocml path with one multiply + 2 TRANS (2 angles per lane per token) at an accuracy cost that is unmeasured.[^extras]
- `rdna/hy4/indexpool_rdna2.cu:110` calls **`__sincosf(freq)`** with `freq = t·inv` unreduced (L80–96): legal on gfx1030 (no ±256 limit), but at long context the angle carries fp32 rounding plus one more from the 1/(2π) multiply. If an indexer A/B ever shows long-context drift versus the reference, look here first.[^extras]
- `inkling2_vit_rdna2.cu:596` `sincosf` on patch-grid angles (small): fast-path only, ~4× the VALU of `__sincosf`; small kernel.[^extras]
- `rsqrtf` is used for every RMSNorm in `inkling2_glue`, `inkling2_dspark`, `hc_rdna2`, `rdna/hy4/*`, `rdna/dsv4/*`, `mono_qsa_decode`, `gemm_w8a8_i8` (once per row, after `+eps`): +2 selects each, no occupancy effect. `gdn_leapquant_rdna2.cu:630-631` already uses `__frsqrt_rn`.[^extras]

No UNC card changes: nothing here alters an LDS/VGPR lock, `__launch_bounds__`, or a numerics contract on the extras tip.

## Sources

1. LLVM HIP math header `__clang_hip_math.h` at llvm-project `6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713`.
2. `GCNFeatures.td` and `SIISelLowering.cpp` (`LowerTrig`) at the same SHA.
3. Mesa ACO `aco_select_nir_alu.cpp` at `ce00f0f97465171ac83d5eb9988097da2aafa8c0`.
4. Probe [`probes/trig-rsqrt-lowering-2026-12-11/`](../../probes/trig-rsqrt-lowering-2026-12-11/README.md): hipcc 5.7.1 `.s` for default / FTZ / fast-math, CE `clang-rocm-71400` builtin rows, parser output.
5. opengfx1030/vllm-rdna `rdna_extras` tip `151e579b25d04ac15afa8f1063869836005d8baf` (read 2026-12-11), grep only.

[^hdr]: llvm/llvm-project [`6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713`](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L43-L47) `__FAST_OR_SLOW`; [L161](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L161) `__cosf` = `__ocml_native_cos_f32`; [L259](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L259) `__frsqrt_rn` = `__builtin_amdgcn_rsqf`; [L305](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L305) `__sincosf`; [L311](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L311) `__sinf` = `__ocml_native_sin_f32`; [L365](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L365) `cosf`; [L581](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L581) `powf` = `__ocml_pow_f32`; [L638](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L638) `rsqrtf` = `__ocml_rsqrt_f32`; [L656](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L656) `sincosf`; [L670](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L670) `sincospif`; [L680](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L680) `sinf` via `__FAST_OR_SLOW`; [L689](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/clang/lib/Headers/__clang_hip_math.h#L689) `sqrtf` = `__builtin_sqrtf`. clang 17.0.6's shipped header has the same `__sinf` / `__sincosf` / `__frsqrt_rn` bodies (checked on the box).
[^feat]: llvm/llvm-project [`6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713` `GCNFeatures.td` L1568–1571](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/llvm/lib/Target/AMDGPU/GCNFeatures.td#L1568-L1571) `TrigReducedRange` "Requires use of fract on arguments to trig instructions"; listed only in `FeatureSouthernIslands` ([L1777](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/llvm/lib/Target/AMDGPU/GCNFeatures.td#L1777)) and `FeatureSeaIslands` ([L1796](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/llvm/lib/Target/AMDGPU/GCNFeatures.td#L1796)).
[^trig]: llvm/llvm-project [`6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713` `SIISelLowering.cpp` L14524–14550](https://github.com/llvm/llvm-project/blob/6e4fa1017cf5b2b0b5cdbcab1b15f85fef3ab713/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L14524-L14550) `LowerTrig`: `fmul(x, 0.5·inv_pi)`, `AMDGPUISD::FRACT` only when `hasTrigReducedRange()`, then `SIN_HW` / `COS_HW`.
[^mesa]: Mesa [`ce00f0f97465171ac83d5eb9988097da2aafa8c0` `aco_select_nir_alu.cpp` L2584–2588](https://gitlab.freedesktop.org/mesa/mesa/-/blob/ce00f0f97465171ac83d5eb9988097da2aafa8c0/src/amd/compiler/instruction_selection/aco_select_nir_alu.cpp#L2584-L2588): "before GFX9, v_sin and v_cos had a valid input domain of [-256, +256]"; `v_fract` inserted only for `gfx_level < GFX9`.
[^probe]: This repo, [`probes/trig-rsqrt-lowering-2026-12-11/`](../../probes/trig-rsqrt-lowering-2026-12-11/README.md): `rope_probe.hip`, `h571_{default,ftz,fastmath}.s`, `results_h571.txt`; `nohip.hip`, `ce_clang-rocm-71400_n714.s`, `results_ce714.txt`. The `0x48000000` (2^17) compare and the `0xa2f9836e…` 2/π words are in `a0_sincosf` of `h571_default.s`. Occupancy is the compiler's `; Occupancy:` comment. ocml bodies are `rocm-device-libs-17` (Debian `6.0+git20231212.5a852ed`), not ROCm 7.14.0.
[^extras]: opengfx1030/vllm-rdna [`151e579b25d04ac15afa8f1063869836005d8baf`](https://github.com/opengfx1030/vllm-rdna/tree/151e579b25d04ac15afa8f1063869836005d8baf) (`rdna_extras` tip, read 2026-12-11): `csrc/rocm/inkling2_dspark_rdna2.cu:907-911`; `csrc/rocm/rdna/hy4/indexpool_rdna2.cu:80-96,110`; `csrc/rocm/inkling2_vit_rdna2.cu:594-596`; `csrc/rocm/gdn_leapquant_rdna2.cu:630-631`; `rsqrtf` sites per `grep -rn rsqrtf csrc/rocm`.
