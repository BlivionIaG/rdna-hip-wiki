---
title: "radiance libgfx1030 attention — window WMMA, rel f16, QSA GQA8, Hy4 MLA"
updated: 2026-12-28
sources:
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_rel.hip
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_gqa8.hip
---

# radiance libgfx1030 attention — tip `eff4f5a8`

Attention-side HIP/ISA delta for radiance `libgfx1030` from `6b7e23aba1f1060acafeb0b2e405a270679629d5` to `eff4f5a8254144088b8dc09e7aa5e664c522762d`. Occupancy first. No throughput numbers. Parent lock: [../../silicon/hip-craft/radiance-libgfx1030.md](../../silicon/hip-craft/radiance-libgfx1030.md).[^c-head][^c-base]

Radiance is Blivion's main gfx1030 engine. hix2 is the custom engine. Take / Leave below uses those two targets.

## Windowed WMMA (PR #56, #58, #63)

Scalar kernels stay `__launch_bounds__(256)`. WMMA kernels are `__launch_bounds__(512)`.[^f-launch]

| HD | `WGeo` rows `R` | slices `NS` | K-row bytes `KS` |
|---|---|---|---|
| 256 | 128 | 2 | 528 |
| 512 | 64 | 4 | 1040 |

`R`, `NS` and `KS` follow `WGeo<HD>` at head: `DQ = 128` for these heads, `NS = HD/DQ`, `RG = 16/NS`, `R = RG*16`, `KS = HD*2+16`, `VS = 48`.[^f-wgeo]

Head_dim ≥ 256 sets `WIDE`. With `KV8 != 0`, `VH` is true, `VPAD = 32`, and V staging uses 16 items per chunk group. Q/K and P/V run as f16 through `DT16<1>`.[^f-wide]

A key tile wholly inside the visible range, causal bound and window takes the interior path and skips the per-key mask.[^f-mask]

Prefill WMMA launches when the step is not a tree or shared anchor, longest query ≥ 64, rows ≥ `n_seq * 32`, and Q/O are 16-byte aligned. Block is 512.[^f-prefill]

Split-KV WMMA verify is compiled only for `HD == 512 && GQA == 8 && KV8 != 0`. The host rule also requires one sequence, 2..8 rows, `rows * gqa <= 64`, `n_split > 1`, and aligned Q/O. A single row stays on the scalar kernel.[^f-pick]

## Relative attention (PR #71, #72)

`rel_wmma_kernel` is `__launch_bounds__(256, 1)`. `kWThreads = 256`, `kWBQ = 128`, `kWKS = 272`, `kWVS = 48`. The source comment says Q, K, P and V enter the WMMA as f16, with an int8 K converted by the packed path. Prefill WMMA requires alignment and `qmax >= 32 && rows >= n_seq * 16`.[^f-rel]

## QSA union GQA 8 (PR #70)

`r2d_attn_paged_h256_gqa8_bs4.hip` defines `G8_UNION 1`. The union kernel remains `(256)` and `waves_per_eu(4, 8)`. `kG8UnionR` includes GQA 8. `SPILL_ACC_LDS` stays false for GQA 8 because `R_QH` is 4. Default integer-Q macro `R2D_KVR_INT_QK` is 0, so the live QK path is `fdot2`.[^f-qsa]

## Dense h128 GQA 3/5/6 (PR #82)

`r2d_attn_ps_kernel` bound is `NQB * GQA * 32`. Head dispatch: GQA 3 and 4 use NQB 4 when `max_q >= 2048 * num_seqs`, else NQB 2; GQA 5 and 6 use NQB 1.[^f-gen]

## Hy4 MLA, sink, indexer (PR #76, #87)

New units use `r2d_hy4_wmma.h` (gfx12 layout, dpp8).[^f-hy4]

| Kernel | Bound | Source |
|---|---|---|
| `mla_sink_rows` | `HG * 128` | `r2d_mla_sink.hip` L815 |
| `mla_sink_rows_4row_win` | 512 | same file L842 |
| `kv_project_wmma` | 128 | `r2d_mla_kv_bf16.hip` L339 |
| `kv_expand_staged` | 512 | same file L360-L363 |
| `kv_expand_gate_quant` | 1024 | same file L485, L641 |
| `attn_kv_sink_kernel<BQ>` | `BQ * 4` | `r2d_attn_kv_sink_h256.hip` L78, L190 |
| `idx_score_kernel` | 128 | `r2d_idx_score_bf16.hip` L52, L243 |
| `idx_score_tile_kernel` | 256 | same file L57, L256 |

Indexer tiled form runs when `M >= 256` or (`M >= 4` and `out_cols >= 2048`).[^f-idx]

Comment-only on `r2d_attn_kv_sink_h256.hip`: 176 vs 168 VGPR and 28 vs 37 KiB LDS for the 64-row vs 128-row forms. Those figures are not launch attributes.[^f-kvsink-c]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| Window WMMA 512-thread prefill, interior mask skip, h512 GQA8 split verify | radiance | **Take** | **Now** |
| Rel WMMA f16 Q/K on the int8 cache | radiance | **Take** | **Now** |
| QSA union GQA 8 at `(256)` `(4, 8)` | radiance | **Take** | **Now** |
| Hy4 MLA / indexer / kv-sink units | radiance | **Take** | **Now** |
| Same kernels as an hix2 drop-in | hix2 | **Leave** | **Now** |
| dpp8 / gfx12-layout emulator ideas | hix2 | **Import** | **Later** |
| Comment-only VGPR and microsecond figures | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^c-base]: opengfx1030/radiance [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5).
[^f-launch]: `libgfx1030/r2d_attn_paged_window_impl.h` L1386-L1415 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L1386-L1415
[^f-wgeo]: same file L640-L651. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L640-L651
[^f-wide]: same file L730-L755. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L730-L755
[^f-mask]: same file L1109-L1128. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L1109-L1128
[^f-prefill]: same file L1554-L1584. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L1554-L1584
[^f-pick]: `libgfx1030/r2d_attn_paged_window_pick.h` L29-L35 and impl L1618-L1635 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_pick.h#L29-L35
[^f-rel]: `libgfx1030/r2d_attn_rel.hip` L66-L69, L868, L877-L879, L1966-L1967 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_rel.hip#L868
[^f-qsa]: `libgfx1030/r2d_attn_paged_h256_gqa8_bs4.hip` and `r2d_attn_paged_gqa8.hip` L370, L575-L576, L735-L745 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_gqa8.hip#L735-L745
[^f-gen]: `libgfx1030/r2d_attn_gen.hip` L104 and L1186-L1198 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_gen.hip#L1186-L1198
[^f-hy4]: `libgfx1030/r2d_hy4_wmma.h` L1-L8 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hy4_wmma.h#L1-L8
[^f-idx]: `libgfx1030/r2d_idx_score_bf16.hip` L52-L61 and L350 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_idx_score_bf16.hip#L350
[^f-kvsink-c]: `libgfx1030/r2d_attn_kv_sink_h256.hip` L40-L41 at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (comment-only). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_kv_sink_h256.hip#L40-L41
