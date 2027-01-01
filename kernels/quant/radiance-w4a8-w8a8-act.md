---
title: "radiance libgfx1030 quant — MXFP4 INT8 prequant, fused AR+had+i8g, g32 still live"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_fused_quant_fp8.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_quant_act_fp8.hip
---

# radiance libgfx1030 quant — tip `581a9c1c`

Quant-side HIP/ISA delta for radiance `libgfx1030` at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`, versus `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

Re-checked at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`: `r2d_moe_mxfp4.hip`, `r2d_fused_quant_fp8.hip` and `r2d_quant_act_fp8.hip` are byte-identical to `f8255c35f421ccabff3495c5b07a484db2c124e3`. The occupancy tables below remain the live lock.[^c-recheck]

## MXFP4 E4M3→INT8 prequant (v9d)

New `mx_prequant_e4m3_to_i8_g32_kernel`: `__launch_bounds__(256)`. Scratch is the padded `Arows * K` int8 plane plus `Arows * (K/32)` f32 scales, refused above 256 MiB or when `K % 64 != 0`. The following prefill kernel is the INT8 `r2d_sdot4` v9d tile `(256)` `waves_per_eu(4, 8)`. Without scratch the same shape uses v9b, which still dots INT8 with `r2d_sdot4` after in-kernel unpack.[^f-pq][^f-v9]

`a_group` remains 32 or 128. Decode stays on `fdot2` after E4M3 unpack; the INT8 path is the large-T prefill tile.[^f-dec]

## Fused AR + RMSNorm + Hadamard + i8g

New / extended 4-rank fused quant rows, all `__launch_bounds__(THR)`:

| Row | Threads | Notes |
|---|---|---|
| `ar_rmsnorm_had_quant_i8g_4rank` | `r2d_act_threads(M, n)` ∈ {1024, 512, 256} | chained fence `kR2dArFenceAgent`[^f-arln] |
| `ar_rmsnorm_4rank` | same | `M>64` falls back to oneshot AR + norm[^f-arrms] |
| `ar_wres_write_read_had_quant_i8g_4rank` | 512 if `n>=3072`, else 256 | dynamic LDS `ports * n * 2` ≤ 32,768 B[^f-arw] |
| `wres_write_read_had_quant_i8g` | 512 if `n > 2048`, else 256 | post-reduce local fuse[^f-local] |

Group is 128 or 256. Collectives and fallbacks: [../../silicon/interconnect/radiance-collectives.md](../../silicon/interconnect/radiance-collectives.md).

## Still live from `8a2249d1`

`quant_act_fp8_g32` `(256)`; pow2 E4M3 / `kv_store_fp8ds` `(128)`; `gelu_tanh` gated quant at 1024; W4A8/W8A8 A-tile unshuffle; dpp8 `v_dot4c_i32_i8_dpp` WMMA; default QSA QK `fdot2`.[^f-live]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| MXFP4 prequant `(256)` + INT8 `sdot4` prefill | radiance | **Take** | **Now** |
| Fused 4-rank AR + had + i8g | radiance | **Take** | **Now** |
| `quant_act_fp8_g32` and pow2 E4M3 | radiance | **Take** | **Now** |
| Same quant kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Group-32 INT8 prequant as an idea | hix2 | **Import** | **Later** |

## Sources

[^c-head]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4). Base [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^f-pq]: `libgfx1030/r2d_moe_mxfp4.hip` L1350-L1361 and L4539-L4556 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip#L1350-L1361
[^f-v9]: same file L1448-L1458, L1654-L1680, L1227. `r2d_sdot4` at `r2d_common.h` L365-L367. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip#L1448-L1458
[^f-dec]: same file L4121 and L4436-L4445. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip#L4121
[^f-arln]: `libgfx1030/r2d_fused_quant_fp8.hip` L1291, L1485-L1486, L1542-L1543 and `r2d_common.h` L329-L332 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_fused_quant_fp8.hip#L1542-L1543
[^f-arrms]: `libgfx1030/r2d_ar_entry.hip` L2274-L2295 and `r2d_fused_quant_fp8.hip` L1843-L1844. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_ar_entry.hip#L2274-L2295
[^f-arw]: `libgfx1030/r2d_fused_quant_fp8.hip` L2231, L2620-L2635. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_fused_quant_fp8.hip#L2620-L2635
[^f-local]: `libgfx1030/r2d_fused_quant_fp8.hip` L2669 and L2834 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Schema row `wres_write_read_had_quant_i8g` in `abi/rad_op_schemas.h`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_fused_quant_fp8.hip#L2834
[^f-live]: Previous lock re-checked at `581a9c1c` in `r2d_quant_act_fp8.hip`, `r2d_quant_pow2_e4m3.hip`, `r2d_fused_quant_fp8.hip`, `r2d_gemm_w4a8_tiled.hip`, `r2d_common.h`, `r2d_attn_paged_gqa8.hip`.
[^c-recheck]: `git diff --quiet f8255c35f421ccabff3495c5b07a484db2c124e3 581a9c1c0f8c48ea599f845569581f79a0c7dbf4` on the HIP files cited on this page.
