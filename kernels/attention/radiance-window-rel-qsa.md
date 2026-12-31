---
title: "radiance libgfx1030 attention — MQA h4 fdot2, dsa_token_score 2D, MLA sink still live"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_nemochonk.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_mla_sink.hip
---

# radiance libgfx1030 attention — tip `f8255c35`

Attention-side HIP/ISA delta for radiance `libgfx1030` from `8a2249d1a401a6bc64e847128a8f99cbce9b789b` to `f8255c35f421ccabff3495c5b07a484db2c124e3`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head][^c-base]

Radiance is Blivion's main gfx1030 engine. hix2 is the custom engine. Take / Leave below uses those two targets.

## MQA sparse h256 heads ≤ 4

Host gate: `fp8 && heads <= 4` launches `mqa_sparse_h256_fp8_h4_kernel`; `!fp8 && heads <= 4` launches `mqa_sparse_h256_bf16_h4_kernel`. Both use `kThreads` 128. Wider head counts stay on `mqa_sparse_h256_kernel` `(128)` `R2D_WAVES(H8 ? 6 : 5)`.[^f-gate]

FP8 h4: LDS is a union whose largest member is `o[4][4][256]` floats = 16,384 B. The same union holds the 256-entry E4M3→f16 LUT and the merge `m`/`l` tables. QK and PV call `mqa_fdot2` (`__builtin_amdgcn_fdot2`).[^f-fp8]

BF16 h4: `sh_o[4][4][256]` + `sh_m[4][4]` + `sh_l[4][4]` = 16,512 B. No E4M3 LUT.[^f-bf16]

Comment-only: fp8 merge "4 WGs/CU vs 3".

*(Historical, `8a2249d1`)* Only `mqa_sparse_h256_kernel` was locked.

Reverted: W28B/W29A LDS shrink (`f18a888f1a`, `01bae53e96`) was undone by `8c6fc6b664`. Head is the later 16,384 B union (`85fc9da67c`).[^c-rev]

## `dsa_token_score` heads=4, n=128

When `h == 4 && n == 128`:[^f-dsa]

| Rows | Kernel | Launch |
|---|---|---|
| `>= 16` | `dsa_token_score_h4_n128_2d_kernel` | grid `((rows+7)/8, (cols+511)/512)`, block 128 |
| `>= 5` | `dec2d<8, 2>` | grid `((rows+7)/8, (cols+255)/256)`, block 128 |
| `>= 2` | `dec2d<4, 2>` | grid `((rows+3)/4, (cols+255)/256)`, block 128 |
| `1` | `1lpk<1>` | grid `((cols+127)/128, rows)`, block 128, min blocks/EU 4 |

2D LDS: `sh_q[8][4][64]` uint32 + `sh_cf[8][4]` + `sh_lut[256]` uint16 + seq tables = 8,904 B. Inner loop is `nc_fdot2`. LUT pairs use `ds_read_u16_d16_hi`. Other `(heads, n)` still take `dsa_token_score_kernel` `(128)` with dynamic `heads * n` bytes.[^f-dsa-lds]

`dsa_token_select` stays 256 threads. Decode split-K 12-bit path: `dsa_sel_split_p1_hist12` … `p4`. Prefill: `dsa_token_select_prefill12_kernel`.[^f-sel]

## Still live from `8a2249d1`

Direct `fdot2` MLA sink `(128)`; zero-LDS expand GEMV; `attn_kv_sink` F16 dpp8 + union; `qk_norm_rope` `(128)`; window scalar `(256)` / WMMA `(512)`; QSA union `(256)` `(4, 8)`.[^f-live]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| MQA h4 `(128)` 16 KiB union + native `fdot2` | radiance | **Take** | **Now** |
| DSA h4/n128 2D / dec2d / 1lpk | radiance | **Take** | **Now** |
| Wide MQA `(128)` waves `(6,6)` / `(5,5)` | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Native `fdot2` h4 sparse attention | hix2 | **Import** | **Later** |
| W28B LDS shrink | radiance | **Leave** | **Dead** |
| Comment-only VGPR, LDS WG counts and speedup figures | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3).
[^c-base]: opengfx1030/radiance [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^f-gate]: `libgfx1030/r2d_attn_mqa_sparse_h256.hip` L64-L65, L1284-L1285, L2415-L2425 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L2415-L2425
[^f-fp8]: same file L1452-L1453, L1479-L1493, L1699-L1702. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1479-L1493
[^f-bf16]: same file L1882-L1889. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1882-L1889
[^c-rev]: [`8c6fc6b6649c5364b398ab411fb3dd0e282dc373`](https://github.com/opengfx1030/radiance/commit/8c6fc6b6649c5364b398ab411fb3dd0e282dc373); [`85fc9da67c69e1d3ad35da745ffdfc10b4fa89dc`](https://github.com/opengfx1030/radiance/commit/85fc9da67c69e1d3ad35da745ffdfc10b4fa89dc).
[^f-dsa]: `libgfx1030/r2d_nemochonk.hip` L4855-L4886 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_nemochonk.hip#L4855-L4886
[^f-dsa-lds]: same file L1030-L1031, L1055-L1056, L1073-L1085, L1606. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_nemochonk.hip#L1073-L1085
[^f-sel]: same file L2008, L2440, L3875. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_nemochonk.hip#L2008
[^f-live]: Previous lock re-checked at `f8255c35f421ccabff3495c5b07a484db2c124e3` in `r2d_mla_sink.hip`, `r2d_mla_kv_bf16.hip`, `r2d_attn_kv_sink_h256.hip`, `r2d_qk_norm_rope.hip`, `r2d_attn_paged_window_impl.h`, `r2d_attn_paged_gqa8.hip`.
