---
title: "radiance libgfx1030 GEMM/MoE — MXFP4 fdot2/sdot4, nt_f32 tiled32, i8v SK, i8a8 64x128"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gemm_nt_f32.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gemm_fp8a8.hip
---

# radiance libgfx1030 GEMM/MoE — tip `581a9c1c`

GEMM and MoE HIP/ISA delta for radiance `libgfx1030` from `8a2249d1a401a6bc64e847128a8f99cbce9b789b` to `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head]

Re-checked at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`: `r2d_moe_mxfp4.hip`, `r2d_gemm_nt_f32.hip` and `r2d_gemm_fp8a8.hip` are byte-identical to `f8255c35f421ccabff3495c5b07a484db2c124e3`. The occupancy tables below remain the live lock.[^c-recheck]

## MXFP4 MoE decode (`fdot2`)

*(Historical, `8a2249d1`)* Decode was `mx_moe_decode_kernel` `(128)` only.

Head decode gate: `T <= 4 * n_expert && T <= 512 && n_expert <= 512`. Inner product on the live decode kernels is `mx_fdot2` = `__builtin_amdgcn_fdot2` after E4M3 LUT unpack and `r2d_mx_frag8_f16`.[^f-dec]

| Gate | Kernel | Bound |
|---|---|---|
| `K==768` | `mx_moe_decode_k768_kernel` | 128 |
| fused relu2, `K==768`, `N<=1024`, `a_group==32`, `N%64==0` | `k768_ldsa_r2_256` | 256 |
| same, `N%64 != 0` | `k768_ldsa` | 128 |
| `N<2048`, K multiple of 1024, `K>=2048`, `T>=160` | `n768_k4096` | 256 |
| `N<2048`, `a_group==32`, `K==1024` | `k1024` THR 256 | 256 |
| `N<2048`, `a_group==32` | `mx_moe_decode_kernel<2,32,...,256>` | 256 |
| `N<2048`, `a_group==128` | `mx_moe_decode_kernel<2,128,...,128>` | 128 |
| else | `mx_moe_decode_kernel<4, AG>` | 128 |

k768 LDS includes `sh_e4m3_h[256]` (512 B). ldsa_r2 `sh_a[2][384]` is 3,072 B. n768 `sh_a[4][512]` is 8,192 B. Comment-only: k768 "<=128 VGPRs"; ldsa_r2 "V=80".[^f-lds]

## MXFP4 MoE prefill (`fdot2` and INT8 `sdot4`)

*(Historical, `8a2249d1`)* Prefill was `mx_moe_prefill_fdot2_kernel` `(128)`.

| Gate | Kernel | Bound | DOT |
|---|---|---|---|
| `N∈[768,1024]`, `K<=1024`, `T>=2048`, scratch + `K%64==0` | prequant `(256)` + `idot4_v9d` | 256, waves `(4, 8)` | `r2d_sdot4` / `v_dot4_i32_i8` |
| same, no scratch | `idot4_v9b` | 256 | `r2d_sdot4` |
| `T>=2048` and (`N>=2048` or mid-N small-K) | `v7_bn256_bk32` | 256 | `mx_fdot2` |
| `N>=256` and large T | `v6_bn256` | 256 | `mx_fdot2` |
| else `N>=128` | `v5` | 256 | `mx_fdot2` |
| `N<128` | `v2` | 128 | `mx_fdot2` |

v9d LDS: `sh_a[2][2][8*64]` = 8,192 B, `sh_w[2][2][8*128]` = 16,384 B. v7 A/W tiles: 18,432 B. `r2d_sdot4` is `__builtin_amdgcn_sdot4`.[^f-pf][^f-sdot]

Comment-only: v9d "V<=120"; v7 "~19.8 KiB → 3 WGs/WGP".

## `gemm_nt_f32` tiled32

New `gemm_nt_f32_tiled32_bf16_kernel`: `__launch_bounds__(512, 2)`. Host: bf16 weights, `M>=32`, `N>=32`, `K%8==0`, 16-byte aligned X/W and `ldx`/`ldw` multiples of 8. LDS `sx[2][32][128]` + `sw[2][32][128]` = 32,768 B. Decode `(128)` and the older tiled `(256)` remain for the other shapes.[^f-f32]

Comment-only: "VGPR <= 128, SCR = 0".

## i8v SK, i8a8 64×128, router BM=8

`i8v_sk` at head: SK 1 when `nu<=3 && tiles>=144`; SK 2 when `tiles>=192 && N*K<4500000 && nu` even and `>=6`; large matrices (`N*K>=4500000`) use `I8V_WAVES` when `tiles>=256 && nu>=12`, else 384 if `nu>=12` else 192.[^f-i8v]

i8a8 prefill takes the 64×128 `(128)` tile when `g128 < 56 && M >= 256`, in addition to the previous 64-tile gates.[^f-i8a8]

`router_sigmoid_gemv_scatter`: `M<=8`, `K>=256`, `K%256==0`, `grid.y=1`, BM 1/4/8, block 256.[^f-router]

## Still live from `8a2249d1`

`gemm_nt_bias` `M<=16` decode `(256)`; i8v NT loads; IQR gated-m1 `WPE=8`; 128-row IQR `(4, 6)`; HcWCache 128 MiB headroom.[^f-live]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| MXFP4 decode `fdot2` shape kernels | radiance | **Take** | **Now** |
| MXFP4 prefill `fdot2` v5–v7 and INT8 `sdot4` v9 | radiance | **Take** | **Now** |
| `gemm_nt_f32` tiled32 `(512, 2)` | radiance | **Take** | **Now** |
| i8a8 64×128 for `g128<56 && M>=256` | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| INT8 `sdot4` MXFP4 prefill as an idea | hix2 | **Import** | **Later** |
| MXFP4 `(128)`-only decode/prefill | radiance | **Leave** | **Dead** |
| Comment timings and comment-only VGPR | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4). Base [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^f-dec]: `libgfx1030/r2d_moe_mxfp4.hip` L176-L177, L3031, L3119-L3126, L3938, L4121, L4436-L4528, L4713-L4749 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Base decode launch L1098-L1118 at `8a2249d1`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip#L4436-L4528
[^f-lds]: same file L3037-L3038, L3499, L3640, L4194. Comment VGPR lines L3118 and L4181-L4183 are comment-only.
[^f-pf]: same file L236, L599, L983, L1448-L1458, L1797-L1807, L2078, L4531-L4622. Base prefill L1130-L1136 at `8a2249d1`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_moe_mxfp4.hip#L4531-L4622
[^f-sdot]: `libgfx1030/r2d_common.h` L365-L367 and `r2d_moe_mxfp4.hip` L1227, L1654. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_common.h#L365-L367
[^f-f32]: `libgfx1030/r2d_gemm_nt_f32.hip` L129-L136, L440-L478 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gemm_nt_f32.hip#L129-L136
[^f-i8v]: `libgfx1030/r2d_gemm_fp8a8.hip` L1166-L1176 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gemm_fp8a8.hip#L1166-L1176
[^f-i8a8]: same file L2612-L2632; commit [`63cb788b3792f122845865892a010ded1a412858`](https://github.com/opengfx1030/radiance/commit/63cb788b3792f122845865892a010ded1a412858). https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_gemm_fp8a8.hip#L2612-L2632
[^f-router]: `libgfx1030/r2d_router_scatter.hip` L723-L744 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_router_scatter.hip#L723-L744
[^f-live]: Previous lock re-checked at `581a9c1c` in `r2d_gemm_nt_bias.hip`, `r2d_gemm_fp8a8.hip`, `r2d_moe_iqr.hip`, `r2d_hc_read.hip`.
[^c-recheck]: `git diff --quiet f8255c35f421ccabff3495c5b07a484db2c124e3 581a9c1c0f8c48ea599f845569581f79a0c7dbf4` on the HIP files cited on this page.
