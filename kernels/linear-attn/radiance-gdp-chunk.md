---
title: "radiance libgfx1030 GDP — native F32 chunk scans, prep waves (8, 12)"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip
---

# radiance libgfx1030 GDP — tip `581a9c1c`

GDP (`gdp_update`, `gdp_chunk`) HIP/ISA delta for radiance `libgfx1030` from `8a2249d1a401a6bc64e847128a8f99cbce9b789b` to `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

Re-checked at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`: `r2d_gdp.hip` is byte-identical to `f8255c35f421ccabff3495c5b07a484db2c124e3`. The occupancy tables below remain the live lock.[^c-recheck]

This page exists because the native F32 chunk scans do not fit the attention, GEMM/MoE, or quant companions. Linear-attention is the recurrent folder.

The file header still names gfx1201 and still describes the split scan as WMMA. Head launch uses native F32 v4/v8 when the grid is small; the wide fallback `r2d_gdp_scan_kernel` still includes `r2d_gdp_wmma.h`.[^f-hdr]

## Prep

`r2d_gdp_prep_kernel`: `__launch_bounds__(256)` `amdgpu_waves_per_eu(8, 12)`. `static_assert(sizeof(PrepSmem) <= 28672)`. Body comment at the Pt stage: native F32, one thread per `(qi, j0..j0+7)`.[^f-prep]

## Split scan dispatch

When scratch is present and large enough:[^f-scan]

| Gate | Kernel | Bound | LDS |
|---|---|---|---|
| `N*H <= 12`, `V` multiple of 4 | `r2d_gdp_scan_f32_v4_256_kernel` | 256 | `sizeof(ScanSmemF32V4<HN>) <= 32768` |
| else `N*H <= 24`, `V` multiple of 8 | `r2d_gdp_scan_f32_v8_256_kernel` | 256 | `sizeof(ScanSmemF32V8<HN>) <= 65536` |
| else | `r2d_gdp_scan_kernel` | 256 | `ScanSmem<HN> <= 65536` |

v4 keeps `float2` state, 8-way K-split, `GVS4 = 4`. v8 uses `GVS8 = 8`. Both accumulate with f32 tiles in LDS. No scratch, or a short scratch, falls back to fused `r2d_gdp_chunk_kernel` `(256)`.[^f-fused]

`gdp_sum4_shfl` / `gdp_sum8_shfl` are DPP16 `r2d_dpp_xor_add`, not `__shfl_xor`.[^f-dpp]

## Unlaunched specialisations

`r2d_gdp_scan_v16_kernel` `(256)` `R2D_WAVES(4)` and `r2d_gdp_scan_v32_16w_kernel` `(512)` `R2D_WAVES(4)` are still compiled. Head `gdp_launch` does not call them.[^f-dead]

*(Historical, `8a2249d1`)* Split scan launched v16 (waves `(6, 4)` for `HN>=3`) and v32_16w.

`ba542804fd` changed v16 to `R2D_WAVES(4)`. The kernel is unlaunched at head; the waves attribute is still a compile fact.[^c-v16]

## Anchor v64

`r2d_gdp_anchor_v64_kernel`: `(THR)` `waves_per_eu((THR == 256 && HN == 3) ? 8 : 4, 12)`.[^f-anchor]

Comment-only: prep "V=100"; v4 "96-WG".

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| Native F32 scan v4/v8 `(256)` | radiance | **Take** | **Now** |
| Prep `(256)` waves `(8, 12)`, LDS ≤ 28 KiB | radiance | **Take** | **Now** |
| WMMA `r2d_gdp_scan_kernel` as the wide fallback | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| F32 scan without WMMA emulation | hix2 | **Import** | **Later** |
| v16 / v32_16w as the live split-scan path | radiance | **Leave** | **Dead** |
| File-header WMMA claim for every split scan | radiance | **Leave** | **Dead** |
| Comment-only VGPR figures | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4). Base [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^f-hdr]: `libgfx1030/r2d_gdp.hip` L1, L21-L24, L39 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip#L1
[^f-prep]: same file L2281-L2284, L2854. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip#L2281-L2284
[^f-scan]: same file L4251-L4253, L4301-L4307, L4674-L4675, L5387-L5411. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip#L5387-L5411
[^f-fused]: same file L1574, L5368-L5414. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip#L5413-L5414
[^f-dpp]: same file L4267-L4277. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip#L4267-L4277
[^f-dead]: definitions at L3416 and L3827; `git grep hipLaunchKernelGGL` for those kernels at head finds no launch. Base launches at `8a2249d1` `r2d_gdp.hip` L4511-L4521.
[^c-v16]: [`ba542804fdc6da800fa68436be0bc01192c2044b`](https://github.com/opengfx1030/radiance/commit/ba542804fdc6da800fa68436be0bc01192c2044b).
[^f-anchor]: same file L1437-L1438. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gdp.hip#L1437-L1438
[^c-recheck]: `git diff --quiet f8255c35f421ccabff3495c5b07a484db2c124e3 581a9c1c0f8c48ea599f845569581f79a0c7dbf4` on the HIP files cited on this page.
