---
title: "W8A8 / W8A16 / W4A8 GEMM kernels at e7dce791"
updated: 2026-12-07
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hc_prefill_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/moe_w4a8_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/w4a8_sdot4_rdna2.cuh
  - https://github.com/opengfx1030/vllm-rdna/pull/265
  - https://github.com/opengfx1030/vllm-rdna/pull/267
  - https://github.com/opengfx1030/vllm-rdna/pull/269
---
# W8A8 / W8A16 / W4A8 GEMM kernels at `e7dce791`

Kernel contract for the int8-weight GEMMs on dest `rdna_extras` tip `e7dce791` (#269, 2026-12-07 02:07 Paris).[^e7-tip] The format pages stay in [quant/w8a8.md](../quant/w8a8.md), [quant/w8a16.md](../quant/w8a16.md) and [quant/w4a8.md](../quant/w4a8.md); this page holds the occupancy facts for the kernels that #265, #267 and #269 add or change. Back to the [GEMM/MoE index](README.md).

**Occupancy rule used below.** gfx1030 WGP mode: 4 SIMD32 per WGP, 16 wave slots and 1,024 VGPRs per SIMD, VGPR granule 16, 128 KiB LDS per WGP. waves/SIMD = min(16, ⌊1024 / alignTo(VGPR, 16)⌋); WG/WGP = min(⌊4 × waves/SIMD / waves-per-WG⌋, ⌊131072 / LDS⌋). The arithmetic is ours; see [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md).

**Where the counts come from.** VGPR, spill and scratch counts are from a box device-only compile with clang 17.0.6, not ROCm 7.14.[^e7-box] Where a PR body quotes ROCm 7.14 ELF counts, they are given next to ours. The two compilers do not agree on every kernel, and the disagreements are listed under red flags.

## `gemm_w8a8_i8_kernel` tile family

`__launch_bounds__(P::T, P::MIN_WGP)` since #267 (all designs set `MIN_WGP = 1`). The kernel also gained `WScaleT`, `SPLITK` and `ROW_SCALE` template parameters and `out_stride` / `out_col_off` / `k_splits` arguments.[^e7-w8a8-kernel] LDS is `DesignI8::LDS_BYTES = 2 × (BM + BN) × BK`, all static.[^e7-w8a8-design] Inner loop is `v_dot4_i32_i8` (`sdot4`); no DPP, no `permlane`.[^e7-box]

| Design (BM×BN×BK, TM×TN) | Threads | LDS (B) | VGPR / spill / scratch (box, clang 17): `315fcb70` → `ef865a0f` → `e7dce791` | WG/WGP at `e7dce791` (VGPR term, LDS term) | static `v_dot4` |
|---|---|---|---|---|---|
| D1 128×128×64, 8×16 | 128 | 32,768 | 228 / 0 / 0 → 228 / 0 / 0 → **256 / 7–8 / 24 B** | 4 (4, 4) | 512 |
| D4 256×128×64, 8×16 | 256 | 49,152 | 220 / 0 / 0 → 220 / 0 / 0 → **256 / 6 / 20 B** | **2** (2, 2) | 512 |
| D6 64×128×64, 8×8 | 128 | 24,576 | 138 → 138 → 138 (SPLITK) / 152 | 5 (6–7, 5) | 256 |
| D7 64×64×64, 8×8 | 64 | 16,384 | 148 → 148 → 148 / 156 | 8 (12, 8) | 256 |
| D8 32×64×64, 4×8 (new #265) | 64 | 12,288 | — → 98 → 98 / 100 | 10 (18, 10) | 128 |
| D9 64×128×32, 8×8 (new #267) | 128 | 12,288 | — → — → 134 / 141 | 7 (7, 10) | 256 |
| D10 128×128×32, 8×16 (new #269) | 128 | 16,384 | — → — → **256 / 7 / 24 B** | 4 (4, 8) | 512 |

The spill appears at `12e29405` (#267) and is unchanged at `e7dce791`; the same compiler at `ef865a0f` gives 220–228 VGPR with 0 spills, and PR #265 quotes 99–229 VGPR, 0 spills, 0 scratch on ROCm 7.14 at that point.[^e7-box][^e7-pr265] Removing `P::MIN_WGP` from the launch bounds in a scratch copy does not remove the clang 17 spill, so the cause is the #267 body (split-K K range, extra epilogue arguments), not the new launch-bounds argument.[^e7-box] #267 and #269 publish no VGPR figure for this kernel, so the ROCm 7.14 spill state at `e7dce791` is **not known**.[^e7-pr267][^e7-pr269]

## Other kernels in `gemm_w8a8_i8_rdna2.cu`

| Kernel (line) | Commit | Block / bounds | VGPR (box) | Spill / scratch | LDS (B) | WG/WGP | DOT / cross-lane |
|---|---|---|---|---|---|---|---|
| `w8a8_act_quant_per_token_k` (L125) | #267, #269 | 256, `(256)` | 38–39 (was 26) | 0 / 0 | 64–96 | 8 | `fdot2` 24 in `<true>`; `ds_bpermute` |
| `gemm_w8a8_i8_splitk_reduce_k` (L500) | #267 | 256 | 14 | 0 / 0 | 0 | 8 | none |
| `gemv_w8a8_i8_prequant_kernel` (L527) | #265 | `WAVES × 32` (32–256) | 27–75 | 0 / 0 | 0 | 6–64 | `sdot4`; `ds_bpermute` reduce |
| `gemv_w8a8_i8_prequant_splitk_kernel` (L607) | #265 | `SPLIT_K × 32` (64, 128) | 18–37 | 0 / 0 | 8–192 | 16–32 | `sdot4` |
| `hc_silu_quant_k` (L1367) | #267 | `NTHR` = 128 | 28 | 0 / 0 | 4,128 | 16 | `ds_bpermute` |
| `hc_up_mix_prefill_i8_k` (L1567) | #267, #269 | 256, `waves_per_eu(4, 8)` | `<4, 64>` 81, `<8, 32>` 113 (was 125) | 0 / 0 | 25,344 / 16,768 | 5 / 4 | `sdot4` 32 / 64 |
| `hc_down_splitk_silu_quant_k` (L1731) | #269 | 128 | 61 | 0 / **11 SGPR** | 4,128 | 16 | `ds_bpermute` |
| `se_gate_mul_f16_k` (L2270) | #267 | 256 | 16 | 0 / 0 | 32 | 8 | `fdot2` 4; `ds_bpermute` |
| `gemm_skinny_n_f16_k` (L2323) | #267 | 256 | 117 | 0 / 0 | 12,544 | 4 | `fdot2` 128 |
| `se_silu_mul_quant_f16_k` (L2517) | #269 | 256 | 10–13 | 0 / 0 | 64 | 8 | `ds_bpermute` |
| `se_splitk_silu_mul_quant_i8_k` (L2632) | #269 | 256 | 22–40 | 0 / 0 | 64 | 8 | `ds_bpermute` |
| `gdn_gated_rms_norm_quant_k` (L2789) | #269 | 256 | 38–72 | 0 / 0 | 64 | 6–8 | `ds_bpermute` |
| `qsa_gate_mul_quant_k` (L3338) | #269 | 256 | 24–35 | 0 / 0 | 64 | 8 | `ds_bpermute` |
| `qsa_gate_mul_f16_k` (L3477) | #269 | 256 | 58 | 0 / 0 | 0 | 8 | none |

All rows: box clang 17 counts.[^e7-box] Line numbers point at `__global__` in `gemm_w8a8_i8_rdna2.cu` at `e7dce791`.[^e7-w8a8-kernel] The #267 message quotes `hc_up_mix_prefill_i8_k` going from 216 to 120 VGPR with 0 spills after `waves_per_eu(4, 8)`; the box gets 113 for `<8, 32>` and 81 for the #269 `<4, 64>` tile.[^e7-pr267][^e7-box] HC-up tile choice: `VLLM_RDNA_HC_UP_TILE` (0 = auto, 1 = BM 128 / K 32, 2 = BM 64 / K 64). Auto picks `<4, 64>` (BM 64) when `R % 64 == 0` and either M ≤ 192, or M ≤ 384 with `M % 128 != 0`.[^e7-hcup]

## W8A16 small-M (`hc_prefill_rdna2.cu`, #269)

Two new kernels: fp16 activations × per-row int8 weights, `fdot2` inner loop, double-buffered LDS A (and LDS B for the unpacked variant).[^e7-w8a16-kernels] `__launch_bounds__(TY × TN × 32)`, no `waves_per_eu`. The host picks a template by M when `K % 64 == 0`, `N ≥ 1536` and `M ≤ 40`; `large_n` is `N ≥ 8192`.[^e7-w8a16-dispatch]

| M range (host) | Kernel `<TY, TN, TM, NR>` (large_n / not) | Threads | VGPR (box) | LDS (B) | WG/WGP |
|---|---|---|---|---|---|
| ≤ 8, K % 128 = 0 | `w8a16_lds_a_k<2,4,4,4>` / `<2,4,4,2>` | 256 | 102 / 79 | 20,480 / 12,288 | 4 / 6 |
| ≤ 12, K % 128 = 0 | `w8a16_lds_a_k<3,4,4,4>` / `<3,4,4,2>` | 384 | 102 / 79 | 22,528 / 14,336 | 3 / 4 |
| ≤ 12, else | `w8a16_unpacked_b_k<3,2,4,4>` / `<3,1,4,4>` | 192 / 96 | 130 / 131 | 19,456 / 11,264 | 4 / 9 |
| ≤ 16 | `<4,2,4,4>` / `<4,1,4,4>` | 256 / 128 | 121 / 124 | 20,480 / 12,288 | 4 / 8 |
| ≤ 18 | `<6,2,3,4>` / `<6,1,3,4>` | 384 / 192 | 109 / 109 | 20,992 / 12,800 | 3 / 6 |
| ≤ 21 | `<7,2,3,4>` / `<7,1,3,4>` | 448 / 224 | 109 / 109 | 21,760 / 13,568 | **2** / 5 |
| ≤ 24 | `<6,2,4,4>` / `<6,1,4,4>` | 384 / 192 | 121 / 122 | 22,528 / 14,336 | **2** / 5 |
| ≤ 32 | `<8,2,4,4>` / `<8,1,4,4>` | 512 / 256 | 122 / 122 | 24,576 / 16,384 | **2** / 4 |
| ≤ 40 | `<8,2,5,4>` / `<8,1,5,4>` | 512 / 256 | 133 / 139 | 26,624 / 18,432 | **1** / 3 |

0 spills, 0 scratch on all 18 instantiations (box).[^e7-box] The `large_n` 448- and 512-thread tiles are VGPR-bound at 1–2 WG/WGP: at 109–133 VGPR (112–144 allocated, 7–9 waves/SIMD) one WGP holds 28–36 waves, so only one or two of these 12-, 14- or 16-wave workgroups fit. LDS alone would allow 4–6.

## W4A8 (`moe_w4a8_rdna2.cu`, `w4a8_sdot4_rdna2.cuh`, #267)

| Kernel (line) | Change | Block | VGPR (box) `315fcb70` → `e7dce791` | Spill | WG/WGP | DOT |
|---|---|---|---|---|---|---|
| `moe_w4a8_gemm_kernel_v2<BLOCK_M, …>` (L288) | `a_sum` / `a_scale` hoisted through `readfirstlane` | 256, `(kThreads)` | 67–169 → 66–165 | `<16, 128, *>`: **0 → 18 SGPR** | BLOCK_M 4: 6, 8: 4, 16: **2** | `sdot4` |
| `moe_w4a8_silu_quant_active_kernel` (L508, new) | fused SiLU × up + G = 32 quant over active EP rows | 256 | 21 | 0 | 8 | none |
| `w4a8_act_quant_kernel` (`.cuh` L428) | single-pass register-cached G = 32 quant | `THREADS` = 256 | 19 → 47 | 0 | 8 | none |

v2 LDS is dynamic, `BLOCK_M × k_block` with `k_block ≤ 32768 / BLOCK_M`, so the A window stays ≤ 32 KiB (≥ 4 WG/WGP by LDS); BLOCK_M = 16 is VGPR-bound at 2 both before and after.[^e7-w4a8][^e7-box] The #267 message quotes 120 VGPR, 0 spills for the v2 change.[^e7-pr267]

## Gates that pick these kernels (defaults at `e7dce791`)

| Gate | Default | Picks |
|---|---|---|
| `VLLM_RDNA_W4A8_FUSED_SILU` | `"1"` (on) | `moe_w4a8_silu_quant_active_kernel` instead of SiLU + separate quant[^e7-gate-silu] |
| `VLLM_RDNA2_W4A8_MOE_MIN_TOKENS` | `384` | token threshold for the W4A8 MoE route (new in `envs.py`, #269)[^e7-envs] |
| `VLLM_RDNA_MTP_MOE_QUANT` | `"w4a16"` | load-time W4A16 (uint4b8, group 32) quantization of the unquantized MTP FP16 MoE experts; `none` keeps FP16 (new in `envs.py`, #269)[^e7-envs][^e7-mtpq] |
| `VLLM_RDNA_HC_COMBINE_QUANT` | `"1"` (on) | fused `hc_combine_norm_quant_4x2560_kernel` + `gemv_w8a8_i8_prequant` path (see [models/qwen4-35b-a3b-hip.md](../models/qwen4-35b-a3b-hip.md))[^e7-gate-hcq] |
| `VLLM_RDNA_HIP_PREFILL_GEMM` | `"0"` (off) | `rdna_hint_flex_dense_gemm` D7–D12 small-N designs (#264)[^e7-gate-flex] |
| `VLLM_RDNA_HC_UP_TILE` | unset = auto | HC-up int8 tile (C++ `getenv`)[^e7-hcup] |

## Red flags

- **D1 / D4 / D10 spill on clang 17.** 256 VGPR, 6–8 VGPR spills, 20–24 B/lane scratch at `e7dce791`, from `12e29405`. Not in any PR table; re-check on ROCm 7.14 before quoting 0 spills.[^e7-box]
- **D4 is 2 WG/WGP** (LDS 49,152 B and the 256-VGPR cap both give 2), unchanged from `8d141bdc`.
- **W8A16 small-M large_n tiles at 1–2 WG/WGP** (M 19–40, N ≥ 8192).
- **`moe_w4a8_gemm_kernel_v2<16, 128>` gains 18 SGPR spills** on clang 17; BLOCK_M = 16 stays at 2 WG/WGP.
- **`hc_down_splitk_silu_quant_k` has 11 SGPR spills** (new kernel).

Take: D8–D10 and the W8A16 small-M tiles as the small-M int8 path. Leave: quoting "0 spills" for D1 / D4 / D10 at `e7dce791` without a ROCm 7.14 ELF read. Later: ROCm 7.14 `llvm-readobj --notes` on `gemm_w8a8_i8_rdna2.hip.o` at `e7dce791`.

## Sources

[^e7-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), "perf(rdna2): MixedStepController, prefill fusions, W8A16 small-M, and adaptive MTP concurrency (rebased #262 onto rdna_extras) (#269)", committed 2026-12-07 02:07 Europe/Paris; range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) = `b13917f1` (#264), `ef865a0f` (#265), `6f64da6d` (#266), `b31f9a6e` (#268), `12e29405` (#267), `e7dce791` (#269).
[^e7-box]: Box device-only compile, 2026-12-07 Paris: Debian clang 17.0.6, `clang++-17 -x hip --offload-arch=gfx1030 --cuda-device-only -O3 -std=c++20 -D__HIP_PLATFORM_AMD__ -save-temps -Rpass-analysis=kernel-resource-usage` on each whole translation unit at `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`, at `315fcb7045283f8be0ee1697e64d4ca18f971042`, and for `gemm_w8a8_i8_rdna2.cu` also at `ef865a0f71d09d531322634aff742692a9848ccd` and `12e29405fa256ea4ee0d4d68ae56c86e922ec20d`. Host code compiles against a torch mock; `cuda*` names map to `hip*`; `__hip_bfloat16` gets float conversion operators (hipcc 5.7 lacks them); and, for clang < 19, `__builtin_amdgcn_make_buffer_rsrc` / `__builtin_amdgcn_raw_buffer_load_b128` are shimmed onto `llvm.amdgcn.raw.buffer.load.v4i32` with the same 4-dword descriptor, and `__builtin_amdgcn_exp2f` onto `llvm.amdgcn.exp2.f32`. The same harness compiles both SHAs. VGPR / SGPR / spill / scratch / LDS are the `kernel-resource-usage` remarks; block size is `.max_flat_workgroup_size`; DOT, DPP and `ds_bpermute` counts are static opcode counts in the `.s`. The MIN_WGP test is a scratch copy with `__launch_bounds__(P::T)`. Not public; the counts are reproducible with the flags above.
[^e7-pr265]: PR #265 body, <https://github.com/opengfx1030/vllm-rdna/pull/265> (read 2026-12-07 via `gh pr view`): "All new/modified kernels in `gemm_w8a8_i8_rdna2.hip.o` and `hi2_rdna2.hip.o` compiled for `gfx1030` with 0 SGPR spills, 0 VGPR spills, and 0 scratch bytes"; `gemm_w8a8_i8_kernel` "99..229 VGPR / 38..39 SGPR / 0..49152 B LDS / 0 / 0".
[^e7-pr267]: PR #267 squash message, commit [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d): "Add amdgpu_waves_per_eu(4, 8) + unroll 1 on kp in hc_up_mix_prefill_i8_k, dropping VGPRs from 216 -> 120 (0 spills, 2 WGs/CU, …)"; "hoist a_sum/a_scale via readfirstlane scalar loads in moe_w4a8_gemm_kernel_v2 (… 120 VGPR, 0 spills, bit-exact)"; "Add bit-exact int32 split-K (k_splits=3 …) to D7_I8 for HC down". The message does not say which compiler produced these counts.
[^e7-pr269]: PR #269 body, <https://github.com/opengfx1030/vllm-rdna/pull/269> (read 2026-12-07): rebase notes and receipt tables; no per-kernel VGPR table. Its RDNA receipt (59e41450 against 12e29405) lists token-exact FAIL and 8 speed cells marked REGRESSION.
[^e7-w8a8-kernel]: `csrc/rocm/gemm_w8a8_i8_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`, `gemm_w8a8_i8_kernel` [L281-L497](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L281-L497); other kernels at the lines in the table, e.g. [L125](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L125), [L527](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L527), [L1567-L1568](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L1567-L1568), [L2789](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L2789), [L3338](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L3338).
[^e7-w8a8-design]: `DesignI8` and D1–D10 @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [csrc/rocm/gemm_w8a8_i8_rdna2.cu:48-85](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L48-L85) (`MIN_WGP_` parameter, `LDS_BYTES = NBUF * STAGE`, `static_assert(LDS_BYTES <= 65536)`).
[^e7-hcup]: `VLLM_RDNA_HC_UP_TILE` read and BM 64 rule @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [csrc/rocm/gemm_w8a8_i8_rdna2.cu:1963-1969](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L1963-L1969).
[^e7-w8a16-kernels]: `w8a16_lds_a_k` / `w8a16_unpacked_b_k` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [csrc/rocm/hc_prefill_rdna2.cu:1118-1475](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hc_prefill_rdna2.cu#L1118-L1475) (`__launch_bounds__(TY * TN * 32)` at L1119 and L1296).
[^e7-w8a16-dispatch]: `rdna_gemm_w8a16_smallm` dispatcher @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [csrc/rocm/hc_prefill_rdna2.cu:1483-1607](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hc_prefill_rdna2.cu#L1483-L1607) (`k % 64 == 0 && n >= 1536 && m <= 40` at L1516, `large_n = (n >= 8192)` at L1517).
[^e7-w4a8]: `csrc/rocm/moe_w4a8_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: v2 kernel [L288-L500](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/moe_w4a8_rdna2.cu#L288-L500), `moe_w4a8_silu_quant_active_kernel` [L508-L601](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/moe_w4a8_rdna2.cu#L508-L601), `resolve_k_block` (`kb = min(kb, 32768 / block_m)`) [L781-L785](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/moe_w4a8_rdna2.cu#L781-L785), dynamic-LDS launch [L811-L813](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/moe_w4a8_rdna2.cu#L811-L813); `w4a8_act_quant_kernel` [csrc/rocm/w4a8_sdot4_rdna2.cuh:428-571](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/w4a8_sdot4_rdna2.cuh#L428-L571).
[^e7-gate-silu]: [vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py:776](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py#L776) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^e7-envs]: [vllm/envs.py:2577-2602](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/envs.py#L2577-L2602) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`, type stubs L429-L434, and the compile-hash exclusion list L2909-L2916 ("Scheduling-only and runtime-dispatched MoE threshold knobs do not affect the compiled computation graph"). `git diff 315fcb70 e7dce791 -- vllm/envs.py` is +39 / −0; the file mode is `100755` on both sides, so there is no mode change.
[^e7-gate-hcq]: [vllm/model_executor/layers/rdna_ops.py:1026](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/rdna_ops.py#L1026) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^e7-gate-flex]: [vllm/model_executor/layers/utils.py:57](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/utils.py#L57) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^e7-mtpq]: `_mtp_moe_quant_mode` docstring @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [vllm/model_executor/layers/fused_moe/experts/rdna2_unquantized_moe.py:52-59](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/fused_moe/experts/rdna2_unquantized_moe.py#L52-L59).
