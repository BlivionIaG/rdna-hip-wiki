---
title: "radiance libgfx1030 attention — MLA fdot2 sink, kv_expand GEMV, MQA sparse, qk_norm_rope"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_sink.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_kv_sink_h256.hip
---

# radiance libgfx1030 attention — tip `8a2249d1`

Attention-side HIP/ISA delta for radiance `libgfx1030` from `eff4f5a8254144088b8dc09e7aa5e664c522762d` to `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head][^c-base]

Radiance is Blivion's main gfx1030 engine. hix2 is the custom engine. Take / Leave below uses those two targets.

## Direct `fdot2` MLA sink (PR #118)

`mla_sink_fdot2_h8_kernel` is `__launch_bounds__(128)`. QK and PV use `sink_fdot2` = `__builtin_amdgcn_fdot2`. Host selects it when `wide && !last_reduce && heads % 8 == 0 && heads <= 16`. Older `mla_sink_rows` (`HG * 128`) and `mla_sink_rows_4row_win` (512) remain for the other shapes.[^f-sink]

Shared arrays: `sK[16][292]`, `sQ[8][288]`, `sS[4][8][16]`, `sP[8][8]`. Comment-only: 31.7 KiB LDS, `V <= 112`, `PRIV = 0`.

*(Historical, `eff4f5a8`)* The previous lock listed only `mla_sink_rows` and `mla_sink_rows_4row_win`.

## `kv_expand` / `kv_absorb` decode GEMV (PR #118)

| Kernel | Bound | Gate |
|---|---|---|
| `kv_expand_gemv_kernel` | 256 | `!absorb`, aligned, `rows <= 16`. No LDS. Prefetch weights before chain wait. `MT=16` uses two 8-row passes.[^f-exp] |
| `kv_expand_gate_quant_gemv_kernel` | `NW * 32` | `M <= 16`, group 128 or 256. Comment `<= 2 KiB` LDS.[^f-gq] |
| `kv_absorb_gemv_vec_kernel` | `NW * 32` | absorb, aligned, `rows <= 8`. `uint2` global loads.[^f-abs] |
| `kv_absorb_tiled_fdot2_kernel` | `BM * 4` | absorb, aligned, `rows > 8`. Native `fdot2`. LDS `sX[BM][18]` + `sW[4][16][32]`.[^f-tile] |
| `kv_project_wmma` | `NW * 32` when absorb | still present for the WMMA path |
| `kv_expand_staged` | 512 | still present |
| `kv_expand_gate_quant` | `kQThreads` | `M > 16` |

`df0cbfff` comment: `MT=16` stays `<= 96` VGPRs versus 153. Comment-only.

## `attn_kv_sink_h256` (PR #118)

Bound remains `BQ * 4`. Q is widened to f16 once; QK calls `wmma_f16` → `r2d_wmma_f16_gfx12_emu` (`v_dot2c_f32_f16_dpp`). `s_k` and `s_x` share a union. Comment-only LDS after the union: 28.7 KiB at BQ 128, 20.8 KiB at BQ 64. The header still quotes the older 176/168 VGPR and 28/37 KiB figures.[^f-kvsink]

## MQA sparse h256 (PR #119)

New unit `r2d_attn_mqa_sparse_h256`. Kernel `__launch_bounds__(128)`, `R2D_WAVES(H8 ? 6 : 5)`. FP8 body LDS: `s_k[32 * kD]`, `s_vt[16 * 512]`. Accumulate with `wmma_bf16_raw` in native `r2d::mma` layout, then `wmma_to_gfx12`.[^f-mqa]

## `qk_norm_rope` (PR #132)

New `r2d_qk_norm_rope_kernel`: `__launch_bounds__(128)`, 4 waves, one wave per `(row, head)`. LDS `cs_s[512]` + `sn_s[512]` floats. Row constraints: `M <= 1024`, `mode neox`, `rotary_dim` multiple of 64, `head_dim` multiple of 32 up to 1024. Chained at `M <= 64`. Reduction is `__shfl_xor`, no DOT.[^f-qk]

## Still live from `eff4f5a8`

Window scalar `(256)` / WMMA `(512)`; split-KV WMMA verify gate; rel WMMA `(256, 1)`; QSA union GQA 8 `(256)` `(4, 8)`; dense h128 GQA 3/5/6 NQB rules; indexer `(128)` / tiled `(256)`.[^f-win][^f-qsa]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| Direct `fdot2` MLA sink `(128)` | radiance | **Take** | **Now** |
| Zero-LDS expand GEMV and absorb `uint2` / tiled `fdot2` | radiance | **Take** | **Now** |
| `attn_kv_sink` F16 dpp8 + LDS union | radiance | **Take** | **Now** |
| MQA sparse h256 `(128)` waves `(6,6)` / `(5,5)` | radiance | **Take** | **Now** |
| `qk_norm_rope` one wave per `(row, head)` | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| Native `fdot2` decode attention / GEMV ideas | hix2 | **Import** | **Later** |
| Comment-only VGPR, LDS and microsecond figures | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^c-base]: opengfx1030/radiance [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^f-sink]: `libgfx1030/r2d_mla_sink.hip` L1120-L1154, L1866-L1881 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_sink.hip#L1133-L1154
[^f-exp]: `libgfx1030/r2d_mla_kv_bf16.hip` L992-L1062, L1200-L1214 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L998-L1024
[^f-gq]: same file L648-L656, L1397-L1420. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L648-L656
[^f-abs]: same file L798-L822, L1133-L1153. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L798-L822
[^f-tile]: same file L900-L910, L1165-L1182. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L900-L910
[^f-kvsink]: `libgfx1030/r2d_attn_kv_sink_h256.hip` L40-L41, L141-L142, L183-L193, L301-L309 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_kv_sink_h256.hip#L183-L193
[^f-mqa]: `libgfx1030/r2d_attn_mqa_sparse_h256.hip` L64-L65, L361-L362, L1270-L1285 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1284-L1285
[^f-qk]: `libgfx1030/r2d_qk_norm_rope.hip` L40-L42, L76-L82 and `r2d_rows.cpp` L1961-L1965 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_qk_norm_rope.hip#L76-L82
[^f-win]: `libgfx1030/r2d_attn_paged_window_impl.h` L1386-L1412 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_paged_window_impl.h#L1386-L1402
[^f-qsa]: `libgfx1030/r2d_attn_paged_gqa8.hip` L575-L576, L735-L736 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_paged_gqa8.hip#L735-L736
