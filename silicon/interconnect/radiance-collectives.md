---
title: "radiance libgfx1030 collectives — host mailbox, three-rank two-shot, AQL load"
updated: 2026-12-28
sources:
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_entry.hip
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_shards.h
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/core/device/aql.cpp
---

# radiance libgfx1030 collectives — tip `eff4f5a8`

Collective and AQL delta for radiance from `6b7e23aba1f1060acafeb0b2e405a270679629d5` to `eff4f5a8254144088b8dc09e7aa5e664c522762d`. This page is the radiance `libgfx1030` path. The vLLM `rdna_ar` lock stays on [rdna-allreduce.md](rdna-allreduce.md). No throughput numbers. Parent lock: [../hip-craft/radiance-libgfx1030.md](../hip-craft/radiance-libgfx1030.md).[^c-head]

Radiance is the main gfx1030 engine. hix2 drives KFD AQL directly.

## Host mailbox (PR #54, #88)

*(Historical, `6b7e23aba1f1060acafeb0b2e405a270679629d5`)* The previous lock recorded that gather-4 already took `shared_host_mb` without requiring `in->host`. The fused MHC path at that SHA still required `in->host`.

At head, fused MHC sets `use_host_mb` from `shared_host_mb && my_scratch_host && tail_nbt == 0 && rows * n * 2 <= host_slot_bytes`. The comment says three ranks may pick the mirror too. A mailbox launch keeps the link hold (`early_x = 0`).[^f-mb]

## Three-rank lane rows and pieces (PR #88, #89, #112)

Lane tunable `tArTs3Lane`: `nblocks` choices `{0, 4, 8, 16}`, default 4; `nthreads` default 1024; `drain` default 3 (`s_waitcnt_vscnt`). The entry clamps `nblocks` to 4 when `overlap == 1`.[^f-lane]

`r2d_ar3_auto_pieces`: below 262144 elements → 1; below 524288 → 2; below 1048576 → 4 on the lane row else 8; otherwise 16. A launch `pieces` parameter overrides the rule.[^f-pieces]

## Three-rank HC write and iHC junction (PR #92, #87)

`r2d_rad_ar_hc_write_3rank` refuses `world != 3` and refuses a non-zero wire mode. Host mailbox is selected when the message fits `host_slot_bytes`.[^f-hc3]

New `ar_ihc_junction_4rank_kernel`: `__launch_bounds__(512)`, `WS = 4`, `NPEERS = 3`.[^f-junc]

## Gather pack and coarse push order (PR #93)

Gather-4 pack place uses `nb_local = tot16` when `tot16 < 72`, else 72, block 512.[^f-pack]

Fine gather push still uses `kOff[3] = {1, 3, 2}`, already locked at `6b7e23ab`. Coarse coded-u4 push at head uses the same `kOff`.[^f-koff]

## AQL (PR #75, #85)

`module_load` takes `g_hsa_load_mu` and tries the HSA reader / executable / agent load / freeze at most twice.[^f-load]

On playback, a chain-capable kernel that is not chained on this play clears the recycled slot with `chain_record(..., false, 0)`.[^f-clear]

## Host gates that do not change a kernel (PR #74, #117)

`qsa_use` returns the same use on the attention-zero rank as on its peers.[^f-qsa]

At `world == 3`, `pipe_on` is forced off so the span pass stays serial. The comment attributes that choice to host-mailbox lane all-reduces holding CUs; the multiplier in that comment is not a lock fact.[^f-span]

## libgeneric joins on gfx1030 (PR #67)

`gen_decode_forms_gfx1030` is true only when `gcnArchName` is `gfx1030`. Decode joins with `M <= 64` then launch the 1024-thread forms.[^f-deep]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| Host-mailbox fused MHC without `in->host` | radiance | **Take** | **Now** |
| Three-rank lane clamp and piece rule | radiance | **Take** | **Now** |
| Three-rank HC write and 4-rank iHC junction `(512)` | radiance | **Take** | **Now** |
| AQL load retry and chain-record clear | radiance | **Take** | **Now** |
| World-3 serial span host gate | radiance | **Take** | **Now** |
| gfx1030-only 1024-thread libgeneric joins | radiance | **Take** | **Now** |
| Same HIP collective runtime as an hix2 change | hix2 | **Leave** | **Now** |
| Piece thresholds and mailbox-vs-peer split as ideas | hix2 | **Import** | **Later** |
| Comment multipliers and PR timings | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d). Base [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5).
[^f-mb]: `libgfx1030/r2d_ar_entry.hip` L2750-L2762 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_entry.hip#L2756-L2762
[^f-lane]: `libgfx1030/r2d_rows.cpp` L2132-L2136 and `libgfx1030/r2d_ar_entry.hip` L1541-L1545 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_rows.cpp#L2132-L2135
[^f-pieces]: `libgfx1030/r2d_ar_shards.h` L70-L75 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_shards.h#L70-L75
[^f-hc3]: `libgfx1030/r2d_ar_entry.hip` L2491-L2507 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_entry.hip#L2491-L2507
[^f-junc]: `libgfx1030/r2d_ar_ihc_junction.hip` L245-L249 and `libgfx1030/r2d_ihc.h` L41 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_ihc_junction.hip#L245-L249
[^f-pack]: `libgfx1030/r2d_ar_gather_Nrank.hip` L669-L671 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_gather_Nrank.hip#L669-L671
[^f-koff]: `libgfx1030/r2d_ar_gather_Nrank.hip` L375-L377 and `libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h` L540-L542 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_gather_Nrank.hip#L375-L377
[^f-load]: `core/device/aql.cpp` L567-L610 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/core/device/aql.cpp#L583-L610
[^f-clear]: `core/device/aql.cpp` L1897-L1900 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/core/device/aql.cpp#L1897-L1900
[^f-qsa]: `arch/common/rad_block_attn_gated_q.h` L263-L272 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/arch/common/rad_block_attn_gated_q.h#L263-L272
[^f-span]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L1182-L1188 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L1186-L1188
[^f-deep]: `libgeneric/gen_chain.h` (`gen_decode_forms_gfx1030`) and `libgeneric/gen_norm_join_bf16.hip` L254-L255, L479 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgeneric/gen_norm_join_bf16.hip#L254-L255
