---
title: "radiance libgfx1030 quant — fp8 g32, MXFP4 a_group 32, gelu_tanh, pow2 E4M3"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_quant_act_fp8.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_mxfp4.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_fused_quant_fp8.hip
---

# radiance libgfx1030 quant — tip `8a2249d1`

Quant-side HIP/ISA delta for radiance `libgfx1030` at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`, versus `eff4f5a8254144088b8dc09e7aa5e664c522762d`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

## `quant_act_fp8_g32` (PR #123)

New `quant_act_fp8_g32_kernel` and chained twin: `__launch_bounds__(256)` (`kThreads`). A v8 form is `__launch_bounds__(THR)`. Scale block is 32. MXFP4 MoE accepts `a_group` 32 or 128; any other value returns `RAD_E_SHAPE`. Prefill `mx_moe_prefill_fdot2_kernel` and decode `mx_moe_decode_kernel` stay `(128)`.[^f-g32][^f-mx]

## Power-of-two E4M3 (PR #119)

New unit `r2d_quant_pow2_e4m3`: `dsa_quant_pow2_kernel` and `kv_store_fp8ds_kernel`, both `__launch_bounds__(128)`. File comment: one wave a row or a 128-wide group, no LDS stage. `kv_store_fp8ds` writes a 528-byte row: K e4m3, V e4m3, f32 scale per 128-wide group.[^f-pow2]

## `gelu_tanh` gated quantisers (PR #127)

`gated_quant_fp8_kernel` stays `__launch_bounds__(1024)`. The fused body now takes act mode 2 for `gelu_tanh`. `gated_had_quant_i8g` documents mode 2 the same way. One older form still refuses `gelu_tanh` (`mode != 0 && mode != 1`).[^f-gelu]

## Still live from `eff4f5a8`

W4A8 / W8A8 tiled kernels still unshuffle `[Q0, Q2, Q1, Q3]` before the integer WMMA. Shared WMMA still uses dpp8 `v_dot4c_i32_i8_dpp`. `swiglu_clamped_had_quant_i8g_kernel` stays `(1024)`. Default QSA QK stays `fdot2`; `R2D_KVR_INT_QK` defaults to 0.[^f-w4][^f-dpp][^f-swi][^f-int]

Hy4 expand-gate GEMV (`M <= 16`) writes the same i8g quant as the staged kernel; see the attention companion.

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| `quant_act_fp8_g32` `(256)` and MXFP4 `a_group` 32 | radiance | **Take** | **Now** |
| Power-of-two E4M3 quant / `kv_store_fp8ds` `(128)` | radiance | **Take** | **Now** |
| `gelu_tanh` gated quant at 1024 threads | radiance | **Take** | **Now** |
| A-tile unshuffle and dpp8 `sdot4` WMMA | radiance | **Take** | **Now** |
| Default `fdot2` QK; `sdot8` only behind the macro | radiance | **Take** | **Now** |
| Same quant kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Group-32 FP8 scale as an idea | hix2 | **Import** | **Later** |

## Sources

[^c-head]: opengfx1030/radiance [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b). Base [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^f-g32]: `libgfx1030/r2d_quant_act_fp8.hip` L35, L314-L327 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_quant_act_fp8.hip#L314-L327
[^f-mx]: `libgfx1030/r2d_moe_mxfp4.hip` L186-L190, L787, L1043-L1044 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_mxfp4.hip#L1043-L1044
[^f-pow2]: `libgfx1030/r2d_quant_pow2_e4m3.hip` L1-L15, L158, L231 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_quant_pow2_e4m3.hip#L1-L15
[^f-gelu]: `libgfx1030/r2d_fused_quant_fp8.hip` L241-L259, L896, L1566, L1674 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_fused_quant_fp8.hip#L241-L259
[^f-w4]: `libgfx1030/r2d_gemm_w4a8_tiled.hip` L230 and `r2d_gemm_w8a8_tiled.hip` L176 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_w4a8_tiled.hip#L230
[^f-dpp]: `libgfx1030/r2d_common.h` L527-L532 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_common.h#L527-L532
[^f-swi]: `libgfx1030/r2d_fused_quant_fp8.hip` L1695 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_fused_quant_fp8.hip#L1695
[^f-int]: `libgfx1030/r2d_attn_paged_gqa8.hip` L575-L576 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_paged_gqa8.hip#L575-L576
