---
title: "radiance libgfx1030 quant — W4A8/W8A8 A-tile unshuffle, Hy4 i8 quant"
updated: 2026-12-28
sources:
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w4a8_tiled.hip
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w8a8_tiled.hip
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_fused_quant_fp8.hip
---

# radiance libgfx1030 quant — tip `eff4f5a8`

Quant-side HIP/ISA delta for radiance `libgfx1030` at `eff4f5a8254144088b8dc09e7aa5e664c522762d`, versus `6b7e23aba1f1060acafeb0b2e405a270679629d5`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

## A-tile unshuffle (PR #99)

`r2d_gemm_w4a8_tiled_kernel` and `r2d_gemm_w8a8_tiled_kernel` keep launch bound `WM*WN*32`. After the A tile is staged, each fragment loads dwords in order `u*4+0`, `u*4+2`, `u*4+1`, `u*4+3`. The source comment says the tile is stored in `quant_act_i8` step order `[Q0, Q2, Q1, Q3]` and the swap restores consecutive K order for the WMMA fragment.[^f-w4][^f-w8]

The integer product still goes through the shared WMMA emulator (`tmmai` / `r2d_wmma_iu8`), which at this lock uses `v_dot4c_i32_i8_dpp` with dpp8.[^f-dpp]

## Hy4 activation quant

New `swiglu_clamped_had_quant_i8g_kernel` is `__launch_bounds__(1024)`. The comment states clamped SwiGLU, bf16 round, FWHT-128, then i8.[^f-swi]

`r2d_q8.h` and `r2d_row_i8.h` are new headers used by the Hy4 MLA path. The MLA sink reads an int8 latent row when the op declares `kv_dtype i8`.[^f-mla]

Default QSA QK stays `fdot2`. `R2D_KVR_INT_QK` defaults to 0; the `sdot8` body is compiled only when that macro is non-zero.[^f-int]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| A-tile unshuffle before W4A8 / W8A8 WMMA | radiance | **Take** | **Now** |
| dpp8 `sdot4` WMMA on those tiles | radiance | **Take** | **Now** |
| Clamped SwiGLU + FWHT + i8 at 1024 threads | radiance | **Take** | **Now** |
| Default `fdot2` QK; `sdot8` only behind the macro | radiance | **Take** | **Now** |
| Same quant kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Unshuffle-before-DOT as an idea | hix2 | **Import** | **Later** |

## Sources

[^c-head]: opengfx1030/radiance [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^f-w4]: `libgfx1030/r2d_gemm_w4a8_tiled.hip` L92 and L230-L236 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w4a8_tiled.hip#L230-L236
[^f-w8]: `libgfx1030/r2d_gemm_w8a8_tiled.hip` L50 and L176-L182 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w8a8_tiled.hip#L176-L182
[^f-dpp]: `libgfx1030/r2d_common.h` L549-L564 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_common.h#L549-L564
[^f-swi]: `libgfx1030/r2d_fused_quant_fp8.hip` L1403-L1405 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_fused_quant_fp8.hip#L1403-L1405
[^f-mla]: `libgfx1030/r2d_mla_sink.hip` L1-L6 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_mla_sink.hip#L1-L6
[^f-int]: `libgfx1030/r2d_attn_paged_gqa8.hip` L575-L576 and L697-L699 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_gqa8.hip#L575-L576
