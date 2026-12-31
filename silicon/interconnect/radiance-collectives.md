---
title: "radiance libgfx1030 collectives — junction mailbox, JuncSplit, Q4/Q6 opt-in, 8-rank fence"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_ihc_junction.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_entry.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h
---

# radiance libgfx1030 collectives — tip `8a2249d1`

Collective and AQL delta for radiance from `eff4f5a8254144088b8dc09e7aa5e664c522762d` to `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. This page is the radiance `libgfx1030` path. The vLLM `rdna_ar` lock stays on [rdna-allreduce.md](rdna-allreduce.md). No throughput numbers. Parent lock: [../hip-craft/radiance-libgfx1030.md](../hip-craft/radiance-libgfx1030.md).[^c-head]

Radiance is the main gfx1030 engine. hix2 drives KFD AQL directly.

## Host mailbox on the 4-rank iHC junction (PR #118, `2c9158fc`)

*(Historical, `eff4f5a8254144088b8dc09e7aa5e664c522762d`)* The previous lock recorded fused MHC host mailbox without `in->host`. The 4-rank iHC junction entry still required `in->host` for `use_host_mb`.

At head, `r2d_rad_ar_rmsnorm_ihc_junction_4rank` sets `use_host_mb` from `shared_host_mb && my_scratch_host && j.M * j.r.n * 2 <= host_slot_bytes`. A mailbox launch keeps the link hold (`early_x = 0`). The row is now on the host-twin / collective list.[^f-mb][^c-mb]

Inside the kernel, `shared_mb` is `peers.scratch[0] == my_base`. The mailbox path stores plain `int4`. The P2P path walks `kOff[NPEERS] = {1, 3, 2}` and stores with `r2d_ar_store_nt_i4`. Launch bound stays `kThreads` 512.[^f-nt]

`PRIV=0` is a commit-title claim. The junction source has no `PRIV` token. Unverified without an ELF dump.

## JuncSplit row-split (`e4a4de11`)

`kSplitRows = 8`. When `junc_split && j.tail && M <= 8 && nb == M && max_split_blocks >= 2 * M`, `parts` starts at 16 and halves until `M * parts <= max_split_blocks`. The split kernel launches `M * parts` blocks of 512. Block `sub == 0` runs the AR handshake; other subs prefetch their `fn` slice. Comment-only: 384 KiB `fn` matrix. `max_split_blocks` is `min(single_card ? 16 : 32, max_blocks)`.[^f-split]

## Q6 / Q4 HOST_BCAST + shard_w + WRES (`a717d100`, `d93c0008`)

New templates on `r2d_ar_twoshot_4rank_coded_u4.h`: `twoshot_4rank_q6_kernel` and `twoshot_4rank_q4_kernel`, each with `HOST_BCAST` and `WRES` parameters. Source comments name Q6 as 6.25-bit and Q4 as 4.25-bit single-uint4 encodings.

Dispatch is opt-in and gated:

- Q4: `use_wres && q4_prefill_enabled() && n_elem >= 131072` and the slot fits. `q4_prefill_enabled` is true only when `RADIANCE_AR4_PREFILL_Q4` is exactly `1`.
- Q6: the same shape with `RADIANCE_AR4_PREFILL_Q6`.
- Comment: decode stays exact.

Default build leaves both env vars unset, so the live 4-rank path stays the existing coded / exact kernels. Host-broadcast on the older coded path is `in->host && host_bcast != 0` (launch parameter default 1).[^f-q][^f-hostbcast]

## Chained 8-rank / wide two-shot fence (`bc71ea04`)

Chained `r2d_r4dchain_ar_twoshot_wide_exact` now calls `r2d_ar_aql_next_fence(st, kR2dArFenceAcqSys)` before the launch. Oneshot 4-rank and 8-rank exact entries pass `ar_chain(a, c.numel)` instead of the raw `chain` flag.[^f-fence]

## TP8 decode prefetch WGP budget (`a727ff9c`)

Host declare in `arch/qwen4exp_fp8/qwen4exp_fp8.cpp`, not a kernel. At `world >= 8`, `ar8_nb(rows) = clamp((rows * n_embd * esize / 16) / 1400, 4, 16)`, matching `nb_for`. Prefetch block counts are capped so concurrent prefetch plus `ar8_nb` stays at most 35. `nb_for` comment says the arch mirror must stay in sync.[^f-wgp]

## Still live from `eff4f5a8`

- Fused MHC `use_host_mb`: `shared_host_mb && my_scratch_host && tail_nbt == 0 && rows * n * 2 <= host_slot_bytes`.[^f-mhc]
- Three-rank lane `tArTs3Lane`: `nblocks` default 4, `nthreads` 1024; entry clamps `nblocks` to 4 when `overlap == 1`.[^f-lane]
- `r2d_ar3_auto_pieces`: `< 262144 → 1`, `< 524288 → 2`, `< 1048576 → 4` if lane else `8`, else `16`.[^f-pieces]
- Gather-4 pack `nb_local = tot16 < 72 ? tot16 : 72`, block 512. Fine and coarse `kOff = {1, 3, 2}`.[^f-pack]
- AQL `module_load` retries twice under `g_hsa_load_mu`.[^f-aql]
- `qsa_use` still lives on `rad_block_attn_gated_q.h`. `world == 3` still keeps `pipe_on` false.[^f-span]
- libgeneric 1024-thread decode joins still require `gcnArchName` `gfx1030`.[^f-deep]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| Junction host mailbox without `in->host` | radiance | **Take** | **Now** |
| P2P `{1,3,2}` NT stores on that junction | radiance | **Take** | **Now** |
| JuncSplit `M <= 8` row split | radiance | **Take** | **Now** |
| Opt-in Q4/Q6 WRES prefill AR | radiance | **Take** | **Later** |
| Chained wide two-shot acquire-system fence | radiance | **Take** | **Now** |
| TP8 prefetch WGP cap from `ar8_nb` | radiance | **Take** | **Now** |
| Same HIP collective runtime as an hix2 change | hix2 | **Leave** | **Now** |
| Mailbox / NT-store / WGP-budget ideas | hix2 | **Import** | **Later** |
| Comment multipliers, PRIV claims, PR timings | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b). Base [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^c-mb]: commit [`2c9158fc48675ecc77107c419f7d3ba01e5c14aa`](https://github.com/opengfx1030/radiance/commit/2c9158fc48675ecc77107c419f7d3ba01e5c14aa).
[^f-mb]: `libgfx1030/r2d_ar_entry.hip` L3171-L3190 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_entry.hip#L3171-L3173
[^f-nt]: `libgfx1030/r2d_ar_ihc_junction.hip` L208, L238-L266 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_ihc_junction.hip#L250-L266
[^f-split]: `libgfx1030/r2d_ihc.h` L41, L358 and `r2d_ar_ihc_junction.hip` L311-L315, L494-L505; `r2d_ar_entry.hip` L3174; commit [`e4a4de11345ded178e960199771fbf5472e16eab`](https://github.com/opengfx1030/radiance/commit/e4a4de11345ded178e960199771fbf5472e16eab). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_ihc_junction.hip#L494-L505
[^f-q]: `libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h` L473-L475, L812-L814, L1103-L1116, L1187, L1213 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h#L1187-L1213
[^f-hostbcast]: `libgfx1030/r2d_ar_entry.hip` L1607-L1608 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_entry.hip#L1607-L1608
[^f-fence]: `libgfx1030/r2d_ar_twoshot_Nrank_exact.hip` L338-L346 and `r2d_ar_entry.hip` L1499, L1519; commit [`bc71ea046c48ca6fa5e614143f1c8ebdfcad374d`](https://github.com/opengfx1030/radiance/commit/bc71ea046c48ca6fa5e614143f1c8ebdfcad374d). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_twoshot_Nrank_exact.hip#L340-L346
[^f-wgp]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L145-L148, L2099-L2120 and `libgfx1030/r2d_ar_entry.hip` L804-L814; commit [`a727ff9c02eaecffe7dfc8d837aa1a786f2c5487`](https://github.com/opengfx1030/radiance/commit/a727ff9c02eaecffe7dfc8d837aa1a786f2c5487). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L2099-L2120
[^f-mhc]: `libgfx1030/r2d_ar_entry.hip` L2980-L2986 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_entry.hip#L2980-L2982
[^f-lane]: `libgfx1030/r2d_rows.cpp` L2267-L2270 and `r2d_ar_entry.hip` L1555-L1556 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_rows.cpp#L2267-L2270
[^f-pieces]: `libgfx1030/r2d_ar_shards.h` L70-L75 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_shards.h#L70-L75
[^f-pack]: `libgfx1030/r2d_ar_gather_Nrank.hip` L375, L669-L671 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_gather_Nrank.hip#L669-L671
[^f-aql]: `core/device/aql.cpp` L576-L591 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/core/device/aql.cpp#L590-L591
[^f-span]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L1301 and `arch/common/rad_block_attn_gated_q.h` L263 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L1301
[^f-deep]: `libgeneric/gen_chain.h` L109-L115 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgeneric/gen_chain.h#L109-L115
