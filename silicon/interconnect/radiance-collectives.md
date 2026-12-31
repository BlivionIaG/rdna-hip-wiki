---
title: "radiance libgfx1030 collectives — TP4 fused AR+norm/wres, P2P fallbacks, coded nb_c 8/16"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_fused_quant_fp8.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/arch/mistrallarge5/rad_block_latent_moe.h
---

# radiance libgfx1030 collectives — tip `f8255c35`

Collective and AQL delta for radiance from `8a2249d1a401a6bc64e847128a8f99cbce9b789b` to `f8255c35f421ccabff3495c5b07a484db2c124e3`. This page is the radiance `libgfx1030` path. The vLLM `rdna_ar` lock stays on [rdna-allreduce.md](rdna-allreduce.md). No throughput numbers. Parent lock: [../hip-craft/radiance-libgfx1030.md](../hip-craft/radiance-libgfx1030.md).[^c-head]

Radiance is the main gfx1030 engine. hix2 drives KFD AQL directly.

## TP4 fused AR + RMSNorm + Hadamard + i8g

`ar_rmsnorm_had_quant_i8g_4rank` launches with `r2d_act_threads(M, n)`: 1024 when `M <= 32`, else 512 or 256 by the K/M limits in `r2d_common.h`. A chained launch sets `kR2dArFenceAgent` before the kernel.[^f-arln]

Host mailbox on this family: `!in->host && shared_host_mb && my_scratch_host && msg_bytes <= host_slot_bytes` on the wres fuse; `ar_rmsnorm_4rank` uses the same `!in->host` mailbox test.[^f-mb]

## `ar_rmsnorm_4rank` fallback

New 4-rank AR+RMSNorm. If `M > 64` or `M*K/8 > slot16`, the entry runs oneshot 4-rank exact AR, then `add_rmsnorm` or `rmsnorm`. Otherwise it launches `ar_rmsnorm_4rank_kernel` with `r2d_act_threads`.[^f-arrms]

## `ar_wres_write_read_had_quant_i8g_4rank`

World must be 4. Threads: 512 when `n >= 3072`, else 256. Dynamic LDS is `ports * n * sizeof(uint16_t)` and is rejected above 32,768 B.[^f-wres-k]

Host decode fuse (`can_fuse`): `M <= 64`, message fits the slot, `ports * n * 2 <= 32768`, and either host mailbox or `M*n <= 65536` within `max_numel`.[^f-fuse]

If that fails, prefill coded fuse (`can_coded_fuse`) requires device P2P coarse scratch, `M*n >= 65536`, `chain == 0`, `n` multiple of 64, `n/8 <= 512`. Coarse `nb_c` is `overlap==1 ? 8 : 16`. Assemble+read uses the returned `nb_local`.[^f-coded]

If coded fuse also fails: `ar_wres_write_4rank` then `wres_read_had_quant_i8g` or the dual read.[^f-unfused]

`nb` on the fused decode launch is capped at 16 when `chain && M <= 32`, else 32.[^f-nb]

## `ar_wres_write_4rank` paths

1. Oneshot / host-mailbox when the message fits (`M*n <= 65536` or host slot). Host mailbox with default nblocks and `words16 <= 512` uses `nb=1`, `nt=512`.
2. Coarse coded two-shot when `!host`, coarse scratch exists, `M*n >= 65536`, `chain==0`. `nb_c = overlap ? 8 : 16`.
3. Else the older coded kernel, default `nb = overlap ? 8 : 32`, 256 threads.[^f-w4]

## Arch fallbacks

Mistral-Large-5 declares `ar_rmsnorm_had_quant_i8g` only when the latent is int8-fed and rotated. If the optional declare fails, it emits `decl_all_reduce` plus the latent norm. Comment names non-P2P host and rad-kbench.[^f-arch]

Wide-residual fuse requires world 2 or 4, exact wire, and a declared `ar_wres_write_read_had_quant_i8g`. Otherwise the junction writes then reads with the unfused ops.[^f-wide]

## Reverts (not live)

| SHA | What was reverted | Head |
|---|---|---|
| `533c70714b68de08cfe943166d5b9895e371b60c` | host-mailbox `nblocks` cap 1/2/4/8 on the fused wres row | no cap[^c-mb] |
| `21f36e6807a7eea59df68682a10bfc8f267cb01a` | W12B coded4 prefill fusion | later coded assemble path is a different body[^c-w12] |
| `c17fa32d895aa88bc7021e15ed0b91a3919ccba5` | `nb_c` 16/32 | 8/16[^c-nbc] |
| `9a047b37e5ed22ed6a5246fea9f1a2cd32359ab5` | coded4 `sh_wcoef` / `ns==3` unroll | unroll gone[^c-w19] |
| `30087a6f77972f6b555ff98afb8a4c3b612ff894` | coded4 self-B move | not live[^c-w28] |

## Still live from `8a2249d1`

Junction host mailbox without `in->host`; P2P `{1,3,2}` NT stores; JuncSplit; opt-in Q4/Q6; chained 8-rank acquire-system fence; TP8 prefetch WGP cap; three-rank lane clamp; gather pack 72 × 512; AQL load retry.[^f-live]

## Take / Leave

| Item | Engine | Verdict | Timing |
|---|---|---|---|
| TP4 fused AR+norm / wres with P2P and host-mailbox | radiance | **Take** | **Now** |
| Decode fuse `M<=64`; prefill coded fuse `M*n>=65536` | radiance | **Take** | **Now** |
| Unfused AR + read fallback | radiance | **Take** | **Now** |
| Coarse `nb_c` 8/16 | radiance | **Take** | **Now** |
| Same HIP collective runtime as an hix2 change | hix2 | **Leave** | **Now** |
| Mailbox / fuse / fallback ideas | hix2 | **Import** | **Later** |
| Reverted nblocks cap, W12B, `nb_c` 16/32 | radiance | **Leave** | **Dead** |
| Comment multipliers and PR timings | radiance / hix2 | **Leave** | **Dead** |

## Sources

[^c-head]: opengfx1030/radiance [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3). Base [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^f-arln]: `libgfx1030/r2d_fused_quant_fp8.hip` L1485-L1486, L1542-L1543 and `r2d_common.h` L329-L332 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_fused_quant_fp8.hip#L1542-L1543
[^f-mb]: `libgfx1030/r2d_ar_entry.hip` L2269-L2270 and L3206-L3207. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3206-L3207
[^f-arrms]: same file L2235-L2295. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L2274-L2295
[^f-wres-k]: `libgfx1030/r2d_fused_quant_fp8.hip` L2231, L2620-L2635. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_fused_quant_fp8.hip#L2635
[^f-fuse]: `libgfx1030/r2d_ar_entry.hip` L3209-L3211. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3209-L3211
[^f-coded]: same file L3214-L3279. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3214-L3279
[^f-unfused]: same file L3303-L3350. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3303-L3324
[^f-nb]: same file L3402-L3406. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3402-L3406
[^f-w4]: same file L3048-L3125. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3048-L3096
[^f-arch]: `arch/mistrallarge5/rad_block_latent_moe.h` L878-L966 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/arch/mistrallarge5/rad_block_latent_moe.h#L955-L966
[^f-wide]: `arch/mistrallarge5/rad_block_wide_resid.h` L337-L345, L404-L410. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/arch/mistrallarge5/rad_block_wide_resid.h#L337-L345
[^c-mb]: [`533c70714b68de08cfe943166d5b9895e371b60c`](https://github.com/opengfx1030/radiance/commit/533c70714b68de08cfe943166d5b9895e371b60c).
[^c-w12]: [`21f36e6807a7eea59df68682a10bfc8f267cb01a`](https://github.com/opengfx1030/radiance/commit/21f36e6807a7eea59df68682a10bfc8f267cb01a).
[^c-nbc]: [`c17fa32d895aa88bc7021e15ed0b91a3919ccba5`](https://github.com/opengfx1030/radiance/commit/c17fa32d895aa88bc7021e15ed0b91a3919ccba5). Head L3096 / L3279.
[^c-w19]: [`9a047b37e5ed22ed6a5246fea9f1a2cd32359ab5`](https://github.com/opengfx1030/radiance/commit/9a047b37e5ed22ed6a5246fea9f1a2cd32359ab5).
[^c-w28]: [`30087a6f77972f6b555ff98afb8a4c3b612ff894`](https://github.com/opengfx1030/radiance/commit/30087a6f77972f6b555ff98afb8a4c3b612ff894).
[^f-live]: Previous collectives lock re-checked at `f8255c35` in `r2d_ar_entry.hip`, `r2d_ar_ihc_junction.hip`, `r2d_ar_twoshot_4rank_coded_u4.h`, `r2d_ar_twoshot_Nrank_exact.hip`.
