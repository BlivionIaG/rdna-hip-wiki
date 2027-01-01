---
title: "radiance libgfx1030 attention — fused QSA indexer, MQA h4 fdot2, SDSA in r2d_sdsa.hip"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/fdf6b7cd98193aeb023e436e3e8cba38f184c2c7
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_qsa_work_pool_tail_bf16.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_sdsa.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_attn_mqa_sparse_h256.hip
---

# radiance libgfx1030 attention — tip `581a9c1c`

Attention-side HIP/ISA delta for radiance `libgfx1030` from `f8255c35f421ccabff3495c5b07a484db2c124e3` to `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head][^c-base]

Radiance is Blivion's main gfx1030 engine. hix2 is the custom engine. Take / Leave below uses those two targets.

## Fused QSA indexer key side

PR #146 (`fdf6b7cd98193aeb023e436e3e8cba38f184c2c7`) registers `qsa_norm_work_pool_tail_fp8` and `qsa_norm_work_pool_tail_i8`. The HIP file `r2d_qsa_work_pool_tail_bf16.hip` was already compiled at `f8255c35`. Head adds the row table entries, the libr4d-ported shapes, and `kChainedR2d` names.[^c-146][^f-reg]

Hy4-flash already asked for those op names when declared. At `f8255c35` the names were missing from the gfx1030 table, so the plugin declared `rmsnorm`, `qsa_work`, `idx_pool_gated_{fp8,i8}` and `qsa_tail_store`. Head takes the fused op.[^f-hy4]

| Item | Value |
|---|---|
| Block | `kThreads` 128 (`kN` 128, one thread per channel) |
| Wide form | `GPW = 4` when `W >= 16`, else `GPW = 1` |
| Grid | `(W + GPW - 1) / GPW` |
| Declared LDS | 2,621 B at GPW=1; 10,409 B at GPW=4 |
| Chain | `chain != 0` and `T <= 64` |
| DOT builtins | none in this kernel; scalar f32 FMA |
| Cross-lane | `r2d_wave_sum` on RMSNorm; `r2d_fwht_wave` on fp8/i8 |

Host rejects shapes other than `n == 128`, `ratio == 4`. fp8 and i8 share the packed `u8 [W,1,4,34]` cache shape. The i8 row uses the fp8 shape callback, matching libr4d.[^f-launch][^f-shape]

PR #146 says the fused path is bit-identical to the four unfused launches. The selftest case exists. Bit-identity stays unverified on this lock.

*(Historical, `f8255c35`)* Only `qsa_norm_work_pool_tail_bf16` was registered, and its shape callback was null.

## `dsa_token_score` heads=4, n=128

PR #140 moved these kernels from `r2d_nemochonk.hip` to `r2d_sdsa.hip`. Bodies and host dispatch are byte-identical to `f8255c35`.[^c-140][^f-sdsa]

When `h == 4 && n == 128`:[^f-dsa]

| Rows | Kernel | Launch |
|---|---|---|
| `>= 16` | `dsa_token_score_h4_n128_2d_kernel` | grid `((rows+7)/8, (cols+511)/512)`, block 128 |
| `>= 5` | `dec2d<8, 2>` | grid `((rows+7)/8, (cols+255)/256)`, block 128 |
| `>= 2` | `dec2d<4, 2>` | grid `((rows+3)/4, (cols+255)/256)`, block 128 |
| `1` | `1lpk<1>` | grid `((cols+127)/128, rows)`, block 128, min blocks/EU 4 |

2D LDS: `sh_q[8][4][64]` uint32 + `sh_cf[8][4]` + `sh_lut[256]` uint16 + seq tables = 8,904 B. Inner loop is `nc_fdot2`. LUT pairs use `ds_read_u16_d16_hi`. Other `(heads, n)` still take `dsa_token_score_kernel` `(128)` with dynamic `heads * n` bytes.[^f-dsa-lds]

`dsa_token_select` stays 256 threads. Decode split-K 12-bit path: `dsa_sel_split_p1_hist12` … `p4`. Prefill: `dsa_token_select_prefill12_kernel`.[^f-sel]

*(Historical, `f8255c35`)* These citations named `libgfx1030/r2d_nemochonk.hip`. That path is gone at head.

## Still live from `f8255c35`

MQA sparse h256 heads ≤ 4: fp8/bf16 h4 kernels at 128 threads, fp8 LDS union 16,384 B, QK/PV `fdot2`. Direct `fdot2` MLA sink `(128)`; zero-LDS expand GEMV; `attn_kv_sink` F16 dpp8 + union; `qk_norm_rope` `(128)`; window scalar `(256)` / WMMA `(512)`; QSA score `(256)` and prefill `(128)` `(4, 8)`. Those HIP files are unchanged in this range.[^f-live]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| Fused QSA indexer `(128)`, LDS ≤ 10,409 B | radiance | **Take** | **Now** |
| MQA h4 `(128)` 16 KiB union + native `fdot2` | radiance | **Take** | **Now** |
| DSA h4/n128 2D / dec2d / 1lpk in `r2d_sdsa.hip` | radiance | **Take** | **Now** |
| Wide MQA `(128)` waves `(6,6)` / `(5,5)` | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Native `fdot2` h4 sparse attention | hix2 | **Import** | **Later** |
| Live citations of `r2d_nemochonk.hip` | radiance | **Leave** | **Dead** |
| Comment-only VGPR, LDS WG counts and speedup figures | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4).
[^c-base]: opengfx1030/radiance [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3).
[^c-146]: [`fdf6b7cd98193aeb023e436e3e8cba38f184c2c7`](https://github.com/opengfx1030/radiance/commit/fdf6b7cd98193aeb023e436e3e8cba38f184c2c7).
[^c-140]: [`92ede4302fa82fc56862a91a1ba6441845a376f7`](https://github.com/opengfx1030/radiance/commit/92ede4302fa82fc56862a91a1ba6441845a376f7).
[^f-reg]: `libgfx1030/r2d_hy4_ops.inc` L249-L266 and `r2d_rows.cpp` L8308 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_hy4_ops.inc#L255-L266
[^f-hy4]: `arch/hyv4flash/hyv4flash_indexer.h` L173-L176 and L195-L264 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/arch/hyv4flash/hyv4flash_indexer.h#L173-L176
[^f-launch]: `libgfx1030/r2d_qsa_work_pool_tail_bf16.hip` L298, L310-L311, L365, L484-L496 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. `kThreads` is `r2d_idx_pool_body.h` L36-L38. LDS arrays: same HIP file L92-L101 and L261, plus `r2d_idx_pool_body.h` L66-L67. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_qsa_work_pool_tail_bf16.hip#L484-L496
[^f-shape]: `libgfx1030/r2d_hy4_shapes.inc` L273-L313; i8 row `r2d_hy4_ops.inc` L266. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_hy4_shapes.inc#L273-L313
[^f-sdsa]: Kernel bodies compared between `r2d_nemochonk.hip` at `f8255c35f421ccabff3495c5b07a484db2c124e3` and `r2d_sdsa.hip` at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`.
[^f-dsa]: `libgfx1030/r2d_sdsa.hip` L3282-L3313 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_sdsa.hip#L3282-L3313
[^f-dsa-lds]: same file L117-L120, L142-L143, L160-L172. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_sdsa.hip#L169-L172
[^f-sel]: same file L1095, L1527, L2962. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_sdsa.hip#L1095
[^f-live]: Previous lock re-checked at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4` in `r2d_attn_mqa_sparse_h256.hip`, `r2d_mla_sink.hip`, `r2d_mla_kv_bf16.hip`, `r2d_attn_kv_sink_h256.hip`, `r2d_qk_norm_rope.hip`, `r2d_attn_paged_window_impl.h`, `r2d_attn_paged_gqa8.hip`, `r2d_qsa_score_bf16.hip`, `r2d_qsa_select_bf16.hip`. `r2d_qsa_score_bf16.hip` L39 is `kThreads = 256`; L592-L593 is prefill `(128)` `waves_per_eu(4, 8)`.
