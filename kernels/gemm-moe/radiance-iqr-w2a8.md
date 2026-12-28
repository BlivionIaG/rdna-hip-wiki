---
title: "radiance libgfx1030 GEMM/MoE — IQR complete-run, w2a8 prefetch, BF16 nt_f32"
updated: 2026-12-28
sources:
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_iqr.hip
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w2a8_nt.hip
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_nt_f32.hip
---

# radiance libgfx1030 GEMM/MoE — tip `eff4f5a8`

GEMM and MoE HIP/ISA delta for radiance `libgfx1030` from `6b7e23aba1f1060acafeb0b2e405a270679629d5` to `eff4f5a8254144088b8dc09e7aa5e664c522762d`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

## IQR MoE prefill (PR #61)

The 128-row prefill kernel is unchanged from the previous lock: `__launch_bounds__(256)`, `amdgpu_waves_per_eu(4, 6)`, comment tile 128×128×128 and `~37,888 B` LDS.[^f-iqr]

PR #61 adds template `CompleteRun` on that kernel and host predicate `r2d_moe_complete_run`. The predicate requires `target == "gfx1030"`, `ncls == 2`, equal odd/even `n` and `k`, `experts` in 78..96, `top_k == 6`, `skip_tail`, `a_group == 128`, weight dtype `0x4230f026`, `t == 12288`, and one of two exact shapes: unsorted `parts == 2`, `n == 4608`, `k == 5120`, `m == 2048`; or sorted `parts == 1`, `n == 5120`, `k == 2304`, `m == 12288`.[^f-run]

New `moe_iqr_gated_m1_kernel`: block 128 (4 waves), `__launch_bounds__(128)`, `amdgpu_waves_per_eu(1, WPE)` with default `WPE = 4`. Waves 0..1 do the gate tile and waves 2..3 the up tile, both `KW = 2`.[^f-m1]

## w2a8 GEMV prefetch (PR #69, #97)

`r2d_gemm_w2a8_gemv_kernel` is `__launch_bounds__(128)`, one thread per output column. `KU` groups of 128-K codes and scales are loaded before use: `KU = 8` when `MT <= 4`, `KU = 2` when `MT == 8`. `USE_LDS` is true for `MT >= 8`. The comment on the `KU` choice quotes a V620 timing comparison; that timing is not a lock fact.[^f-w2]

## `gemm_nt_f32` BF16 weights (PR #53) and 8×8 decode

PR #53's hip diff widens the accepted weight dtype: `bf16` or `f32`, otherwise `RAD_E_UNSUPPORTED`. The comment states BF16 compressor weights widen exactly to f32 on load. The kernels accumulate with `fmaf` and an xor butterfly.[^f-53]

Head also has `gemm_nt_f32_decode8x8_kernel`, `__launch_bounds__(64)`, tile 8×8, BK 64, LDS `sx[8][64]` and `sw[8][64]`. That kernel is not in the PR #53 hip diff.[^f-8x8]

## HC decode and weight cache (PR #98, #101)

`hcf_dsum_dec1_kernel` is `__launch_bounds__(128)`. For `lr == 320 && rows <= 16`, `MR == 1` may launch fused `hcf_up_mix_quant_dec1_kernel` at 256 threads; `MR >= 2` launches `hcf_dsum_dec1` (128), `hcf_up_dec1` (128), then `hcf_mix_quant_dec1` (32).[^f-dsum]

A HcWCache hit still launches `hcf_plane_pair_i8_kernel` with grid `nup_blk + ndn_blk` and 256 threads, passing `done_flag`.[^f-hit]

`RADIANCE_HC_W_CACHE` and `RADIANCE_HC_PF_I8` remain on unless the env value starts with `0`.[^f-env]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| IQR 128-row `(4, 6)` plus complete-run gate | radiance | **Take** | **Now** |
| w2a8 `KU` 8 / 2 | radiance | **Take** | **Now** |
| BF16 weights widened on load in `gemm_nt_f32` | radiance | **Take** | **Now** |
| HcWCache hit relaunch | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Prefetch-depth and complete-run ideas | hix2 | **Import** | **Later** |
| Comment timings on the `KU` choice | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d). Base [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5).
[^f-iqr]: `libgfx1030/r2d_moe_iqr.hip` L1434-L1438 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_iqr.hip#L1434-L1438
[^f-run]: `libgfx1030/r2d_moe_complete_run.h` L9-L18 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_complete_run.h#L9-L18
[^f-m1]: `libgfx1030/r2d_moe_iqr.hip` L2108-L2116 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_iqr.hip#L2108-L2116
[^f-w2]: `libgfx1030/r2d_gemm_w2a8_nt.hip` L251-L274 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w2a8_nt.hip#L251-L274
[^f-53]: PR #53 merge [`a40826b8a28f869e515e088f33007c4e39ffac07`](https://github.com/opengfx1030/radiance/commit/a40826b8a28f869e515e088f33007c4e39ffac07) diff of `libgfx1030/r2d_gemm_nt_f32.hip`; head file comment L1-L4 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_nt_f32.hip#L1-L4
[^f-8x8]: `libgfx1030/r2d_gemm_nt_f32.hip` L164-L175 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_nt_f32.hip#L167-L175
[^f-dsum]: `libgfx1030/r2d_hc_read.hip` L3555-L3556 and L4625-L4647 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hc_read.hip#L4625-L4647
[^f-hit]: `libgfx1030/r2d_hc_read.hip` L4250-L4257 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hc_read.hip#L4250-L4257
[^f-env]: `libgfx1030/r2d_hc_read.hip` L1567-L1574 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hc_read.hip#L1567-L1574
