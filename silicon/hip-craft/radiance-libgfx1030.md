---
title: "radiance libgfx1030 HIP/ISA lock — tip 581a9c1c (#146)"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
  - https://github.com/opengfx1030/radiance/compare/f8255c35f421ccabff3495c5b07a484db2c124e3...581a9c1c0f8c48ea599f845569581f79a0c7dbf4
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_qsa_work_pool_tail_bf16.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_sdsa.hip
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/core/device/aql.cpp
  - https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/abi/rad_abi.h
---

# radiance libgfx1030 HIP/ISA lock — tip `581a9c1c` (#146)

Date: **2027-01-01**. Silicon lock for [`opengfx1030/radiance`](https://github.com/opengfx1030/radiance) branch `gfx1030`, library `libgfx1030`. Occupancy first. This page quotes no throughput numbers.

Since **24 Dec 2026**, `opengfx1030/radiance` (branch `gfx1030`, `libgfx1030`) is Blivion's main gfx1030 inference engine. [`BlivionIaG/hix2`](https://github.com/BlivionIaG/hix2) is his custom engine. Engine review of hix2 stays on [../../engine/alt-engines/hix2.md](../../engine/alt-engines/hix2.md).

Lock window: base [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3) (2026-12-31T16:07:07Z, merge of PR #136, the previous lock) → head [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) (2027-01-01T07:30:33Z, merge of PR #146).[^c-base][^c-head][^cmp] Range: 18 commits, 7 first-parent PR merges. Every commit in the range was checked. Source-checked HIP/ISA and AQL-queue delta. **0** commits marked "AI-generated, not human-verified".[^ai]

Companions (same lock): [../../kernels/attention/radiance-window-rel-qsa.md](../../kernels/attention/radiance-window-rel-qsa.md), [../../kernels/gemm-moe/radiance-iqr-w2a8.md](../../kernels/gemm-moe/radiance-iqr-w2a8.md), [../../kernels/quant/radiance-w4a8-w8a8-act.md](../../kernels/quant/radiance-w4a8-w8a8-act.md), [../../kernels/linear-attn/radiance-gdp-chunk.md](../../kernels/linear-attn/radiance-gdp-chunk.md), [../interconnect/radiance-collectives.md](../interconnect/radiance-collectives.md). Prior lock: this page at `f8255c35` (wiki PR #98, merge `b6b265df`).

Vocabulary: **Take / Leave / Import**, **Now / Later / Dead**.

No device compile was run for this lock. VGPR, spill and PRIV figures that appear only in source comments or commit bodies are labelled comment-only. LDS sizes below are computed from the declared `__shared__` arrays, or taken from a `static_assert` bound.

Silicon-level movement in this window is the QSA fused indexer registration, the SDSA file extract, and the AQL / Fleet queue-pool rules. Existing MQA, MXFP4, GDP, GEMM and collective HIP bodies are byte-identical to `f8255c35`.[^f-unchanged]

---

## 1. Occupancy, VGPR, and launch_bounds

Occupancy first. Head-state launch attributes below are the live lock at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`.

### 1.1 Fused QSA indexer `qsa_norm_work_pool_tail_{fp8,i8}` (PR #146)

`libgfx1030/r2d_qsa_work_pool_tail_bf16.hip` is unchanged in this range. The fp8 and i8 entry points were already compiled at `f8255c35`. PR #146 (`fdf6b7cd98193aeb023e436e3e8cba38f184c2c7`) registers those rows, ports the shape callbacks from `libr4d/r4d_shapes.cpp`, and adds both names to `kChainedR2d`.[^c-146][^f-qsa-reg]

`arch/hyv4flash/hyv4flash_indexer.h` already selected `qsa_norm_work_pool_tail_fp8` / `_i8` when the op is declared. At `f8255c35` those names were absent from the gfx1030 row table, so the plugin took the unfused sequence `rmsnorm` + `qsa_work` + `idx_pool_gated_{fp8,i8}` + `qsa_tail_store`. Head declares the fused rows, so that plugin path is one launch.[^f-hy4]

| Kernel | Bound | Grid | Declared LDS | Inner loop |
|---|---|---|---|---|
| `qsa_work_pool_tail_kernel<GPW, …>` | `kThreads` = 128 (4 waves) | `(W + GPW - 1) / GPW`; `GPW = 4` when `W >= 16`, else `1` | GPW=1: 2,621 B; GPW=4: 10,409 B | scalar f32 FMA; RMSNorm `r2d_wave_sum`; fp8/i8 `r2d_fwht_wave` |

Launch is `dim3(kThreads)` with dynamic LDS 0. Host requires `n == 128`, `ratio == 4`, `ring >= 4`, `rotary_dim` even in `[2, n]`. Chain is on when `chain != 0` and `T <= 64`.[^f-qsa-launch]

Declared LDS on the NORM + FULL_TAIL specializations: `xs[GPW][4][128]` floats, `norm_lds[4]`, `ps[GPW][3]`, five `int32` group tables, `closed`, `any_long`, `ys[GPW][128]`, `rs[GPW]`, and `s_last`. Both sizes sit under the 64 KiB workgroup cap. At 128 threads the occupancy ceiling is the wave and VGPR budget.[^f-qsa-lds]

The pool arithmetic in `idx_pool_math` is one thread per channel. Weight dots are scalar f32 multiply-add. The file comment says the unit is built `-ffp-contract=off`. RMSNorm sums squares with `r2d_wave_sum` (DPP xor-add). The fp8 and i8 stores run `r2d_fwht_wave` (in-register FWHT, DPP `r2d_xor_lane`) then pack E4M3 or INT8. This kernel file and `r2d_idx_pool_body.h` contain no `fdot2` or `sdot4` builtin.[^f-qsa-isa]

The i8 row reuses `r2d_shape_qsa_norm_work_pool_tail_fp8`, matching `libr4d`. Both packed caches are `u8 [W, 1, 4, 34]`.[^f-qsa-shape]

Comment-only: the file header still says the fused path is bf16-only and "Not chainable". Head registers the fp8/i8 rows and lists them in `kChainedR2d`.[^f-qsa-stale]

PR #146 claims the fused launch is bit-identical to the unfused sequence. `r2d_selftest.cpp` adds `qsa_norm_work_pool_tail_case` for that check. Bit-identity stays unverified on this lock: the GPU selftest was left unrun.

*(Historical, `f8255c35`)* The previous lock listed QSA as the score/select union `(256)` `(4, 8)`. Those score/select bounds remain live (§1.3). Head adds the fused fp8/i8 indexer rows.

Detail: [radiance attention](../../kernels/attention/radiance-window-rel-qsa.md).

### 1.2 SDSA extract (`r2d_sdsa.hip`, PR #140)

PR #140 (`92ede4302fa82fc56862a91a1ba6441845a376f7`) removes the legacy `arch/nemochonk` plugin and nine legacy ops, and extracts the live SDSA indexer from `libgfx1030/r2d_nemochonk.hip` into `libgfx1030/r2d_sdsa.hip`. CMake swaps the unit name only.[^c-140][^f-cmake]

The thirteen remaining `__global__` kernels, including `dsa_token_score_h4_n128_1lpk_kernel`, are byte-identical to the same bodies in `r2d_nemochonk.hip` at `f8255c35`. Host dispatch for `h == 4 && n == 128` is also identical. Launch bounds stay 128 for score and 256 for select.[^f-sdsa-id]

2D LDS is still `sh_q[8][4][64]` + `sh_cf` + `sh_lut[256]` + seq tables = 8,904 B. Inner product is still `nc_fdot2` = `__builtin_amdgcn_fdot2`. LUT pairs still use `ds_read_u16` + `ds_read_u16_d16_hi`.[^f-dsa]

*(Historical, `f8255c35`)* Wiki citations of `libgfx1030/r2d_nemochonk.hip` describe that SHA only. Head path is `libgfx1030/r2d_sdsa.hip`.

Removed with the plugin, and historical at `f8255c35`: `wide_res_*`, `clamped_relu2`, `gdp_conv_step`, `gdp_recurrence`, `gdp_rmsnorm_gated`, `quant_fp8_pow2`, `sparse_mqa_attn`. Live GDP remains `r2d_gdp.hip`. Live sparse MQA remains `r2d_attn_mqa_sparse_h256.hip`.[^c-140]

### 1.3 Still live from `f8255c35`

These HIP files are byte-identical at head, so the previous occupancy lock still holds:[^f-unchanged]

MQA h4 `(128)` with the 16,384 B fp8 union; DSA h4/n128 2D / dec2d / 1lpk `(128)`; native F32 GDP scan v4/v8 `(256)`; MXFP4 decode `fdot2` and prefill `fdot2` / INT8 `sdot4`; `gemm_nt_f32_tiled32` `(512, 2)` 32 KiB LDS; MLA `fdot2` sink `(128)`; QSA score `(256)` and prefill `(128)` `waves_per_eu(4, 8)`; QSA select `(256)`.

---

## 2. ISA, DOT builtins, and cross-lane ops

No new packed-DOT kernel body landed in this window. The fused QSA indexer uses scalar f32 FMA, DPP wave sums, and the FWHT xor-lane path in §1.1. DSA score still uses `nc_fdot2`.[^f-qsa-isa][^f-dsa]

Still live from `f8255c35`: native `__builtin_amdgcn_fdot2` on MXFP4, MQA h4 and DSA h4; `r2d_sdot4` on MXFP4 INT8 prefill; DPP xor-add on GDP and MXFP4 k768; `ds_read_u16_d16_hi` on DSA 2D and MXFP4 k1024.

---

## 3. LDS tiles, caches, and KV quant paths

Fused QSA LDS is the 2,621 B / 10,409 B declaration in §1.1. DSA 2D LDS stays 8,904 B. Other LDS figures from the `f8255c35` lock stay live because those HIP files did not change.

KV quant paths from the previous lock stay live: `quant_act_fp8_g32` `(256)`, `kv_store_fp8ds` `(128)`, MXFP4 `a_group` 32 or 128. The fused fp8/i8 indexer writes the packed `u8` page with a scale at byte 128.[^f-qsa-pack]

---

## 4. Collectives, P2P, and AQL

Detail: [radiance collectives](../interconnect/radiance-collectives.md).

Collective HIP files `r2d_ar_entry.hip` and `r2d_fused_quant_fp8.hip` are unchanged. TP4 fused AR+norm / wres launch rules from `f8255c35` stay live.[^f-unchanged]

### 4.1 Unified AQL `g_spare` pool (PR #144)

`core/device/aql.cpp` at `94190d85b232a14a3df7a530d58893fedaa7a9ae` replaces `g_spare[kMaxDevices][2]` with one `g_spare[kMaxDevices]` vector per card. A create with a non-empty pool pops a queue whose `pipe_hint` matches the requested pipe (`1` for high priority, else `0`), then calls `hsa_amd_queue_set_priority` when the stored priority differs. The empty-pool high-priority path still calls `rad::dev_downgrade_high_priority`.[^c-144][^f-aql]

`a_stream_trim` now walks the unified vector. When `keep <= 0 && !any_live && left == 0`, it stores `g_queue_seq[ord] = 0` before `dma_trim`. That resets creation-order pipe parity on an idle card.[^f-aql-trim]

*(Historical, `f8255c35`)* High-priority create looked only at `g_spare[ord][1]`. A high-priority lane could open another hardware queue while normal-priority reserve queues sat in `g_spare[ord][0]`.

hix2 drives `/dev/kfd` AQL directly. The spare-pool rule is a radiance HSA runtime change. The occupancy note for hix2 is the same hardware fact: extra compute queues change pipe pairing. hix2 keeps its own queue code.

PR #144 quotes throughput figures. This lock records queue-pool behaviour only.

### 4.2 Fleet `memory.queue-reserve=0` (PR #145)

`core/fleet/fleet.cpp` at `b44529748ffd16d4623177cea813e0aaa9fd0dcd` changes `card_queue_limits` from `explicit_reserve > 0` to `explicit_reserve >= 0`. Config already treated `-1` as unset and `0` as "keep no pre-opened idle reserve queues". After the fix, `queue-reserve: 0` sets `reserve = 0` and `keep = 0`. The startup log now treats `< 0` as auto.[^c-145][^f-fleet]

This changes how many hardware queues Fleet pre-opens. It belongs on the AQL/queue notes with §4.1.

---

## 5. Build and env/config defaults

`libgfx1030/CMakeLists.txt` renames the `r2d_nemochonk` unit to `r2d_sdsa`. `RAD_ABI_VERSION` stays **54**. Project version stays `2.14.0`.[^f-abi]

`abi/rad_op_schemas.h` drops the nine legacy nemochonk op schemas listed in §1.2.[^f-schema]

Skipped as Docker / CI: PR #143 (`docker/Dockerfile.rdna`) and the two `pr-review.yml` commits on PR #137. Skipped as host I/O: PR #137 `core/mem/prefix_file.cpp`. Skipped as test harness: PR #141 `r2d_selftest.cpp` (also touched later by PR #146 for the QSA case). Merge commits `1196be7a`, `35d27580`, `f86ba171`, `462981d2`, `acda62be`, `160790b7`, `d256ba04`, `843b4e6a` and `581a9c1c` carry no extra silicon diff beyond the PR they merge.

---

## 6. Historical notes from the `f8255c35` lock

Still live at `581a9c1c`, cited on the previous lock at `f8255c35f421ccabff3495c5b07a484db2c124e3`: MQA h4; DSA h4/n128; GDP v4/v8; MXFP4 shape kernels; tiled32; TP4 fused AR; ABI 54.

Superseded:

| Previous lock claim | Head state |
|---|---|
| DSA citations name `libgfx1030/r2d_nemochonk.hip` | Head file is `libgfx1030/r2d_sdsa.hip`. Cite base `f8255c35f421ccabff3495c5b07a484db2c124e3` for the old path. |
| QSA lock is the score/select union only | Head also registers fused `qsa_norm_work_pool_tail_{fp8,i8}` (§1.1). |
| AQL spare queues are split by `high_priority` | Head uses one `g_spare[kMaxDevices]` pool (§4.1). |
| `card_queue_limits` treats `queue-reserve=0` as auto | Head honours `0` as no reserve (§4.2). |

---

## 7. Take / Leave / Import

Targets: **radiance** = main gfx1030 engine (`libgfx1030` at this lock); **hix2** = custom engine.

| Item | Engine | Verdict | Timing | Notes |
|---|---|---|---|---|
| Fused QSA indexer `(128)`, LDS 2,621 / 10,409 B, scalar FMA + FWHT | radiance | **Take** | **Now** | Live at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Occupancy first. |
| SDSA kernels at the same bounds as `f8255c35`, now in `r2d_sdsa.hip` | radiance | **Take** | **Now** | §1.2. |
| Unified AQL spare pool and pipe-parity reset on trim | radiance | **Take** | **Now** | §4.1. |
| `memory.queue-reserve=0` honoured as zero reserve queues | radiance | **Take** | **Now** | §4.2. |
| Still-live MQA / MXFP4 / GDP / tiled32 / TP4 AR from `f8255c35` | radiance | **Take** | **Now** | Files unchanged. |
| Same kernels as a hix2 drop-in | hix2 | **Leave** | **Now** | hix2 is Zig + KFD AQL. Ideas only, **Import** / **Later**. |
| Unified spare-pool / pipe-parity idea | hix2 | **Import** | **Later** | hix2 owns its own `/dev/kfd` queues. |
| Native `fdot2` h4 attention / INT8 `sdot4` MXFP4 prefill / F32 GDP scan | hix2 | **Import** | **Later** | gfx1030 craft. |
| Citations of `r2d_nemochonk.hip` as the live DSA path | radiance | **Leave** | **Dead** | Historical at `f8255c35f421ccabff3495c5b07a484db2c124e3`. |
| Split `g_spare[card][priority]` | radiance | **Leave** | **Dead** | Superseded at this lock. |
| Throughput figures from PR bodies, comments, or commit titles | radiance / hix2 | **Leave** | **Dead** | This lock is occupancy / ISA / queue count only. |
| Comment-only VGPR / PRIV / spill figures as compiled facts | radiance / hix2 | **Leave** | **Dead** | No device compile on this lock. |

---

## Sources

Primary sources for this page, cited inline as footnotes. Commit URLs use the full 40-character SHA.

[^c-base]: opengfx1030/radiance commit [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3) (2026-12-31T16:07:07Z) — merge of PR #136; previous wiki lock.
[^c-head]: opengfx1030/radiance commit [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) (2027-01-01T07:30:33Z) — "Merge pull request #146 from opengfx1030/libgfx1030/register-qsa-norm-work-pool-tail".
[^cmp]: Compare [`f8255c35f421ccabff3495c5b07a484db2c124e3...581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/compare/f8255c35f421ccabff3495c5b07a484db2c124e3...581a9c1c0f8c48ea599f845569581f79a0c7dbf4) (18 commits).
[^ai]: `git log f8255c35f421ccabff3495c5b07a484db2c124e3..581a9c1c0f8c48ea599f845569581f79a0c7dbf4`: no subject or body contains "AI-generated, not human-verified".
[^c-146]: [`fdf6b7cd98193aeb023e436e3e8cba38f184c2c7`](https://github.com/opengfx1030/radiance/commit/fdf6b7cd98193aeb023e436e3e8cba38f184c2c7) — register `qsa_norm_work_pool_tail_{fp8,i8}`.
[^c-140]: [`92ede4302fa82fc56862a91a1ba6441845a376f7`](https://github.com/opengfx1030/radiance/commit/92ede4302fa82fc56862a91a1ba6441845a376f7) — remove legacy nemochonk plugin and extract `r2d_sdsa.hip`.
[^c-144]: [`94190d85b232a14a3df7a530d58893fedaa7a9ae`](https://github.com/opengfx1030/radiance/commit/94190d85b232a14a3df7a530d58893fedaa7a9ae) — unify AQL `g_spare`.
[^c-145]: [`b44529748ffd16d4623177cea813e0aaa9fd0dcd`](https://github.com/opengfx1030/radiance/commit/b44529748ffd16d4623177cea813e0aaa9fd0dcd) — Fleet `memory.queue-reserve=0`.
[^f-qsa-reg]: `libgfx1030/r2d_hy4_ops.inc` L249-L266, `r2d_plugin.h` L1186-L1188 and L1215-L1216, `r2d_rows.cpp` L8308 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. Base `r2d_hy4_ops.inc` L249-L253 at `f8255c35f421ccabff3495c5b07a484db2c124e3` registered only the bf16 row, with a null shape callback. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_hy4_ops.inc#L249-L266
[^f-hy4]: `arch/hyv4flash/hyv4flash_indexer.h` L123-L124, L173-L176, L195-L264 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. The file is unchanged in `f8255c35..581a9c1c`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/arch/hyv4flash/hyv4flash_indexer.h#L173-L176
[^f-qsa-launch]: `libgfx1030/r2d_qsa_work_pool_tail_bf16.hip` L298, L310-L311, L365, L484-L496, L514-L516 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. `kThreads = kN = 128` is `r2d_idx_pool_body.h` L36-L38. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_qsa_work_pool_tail_bf16.hip#L298
[^f-qsa-lds]: same file L92-L101 and L261; `r2d_idx_pool_body.h` L66-L67. Declared sizes: GPW=1 → 2,621 B; GPW=4 → 10,409 B.
[^f-qsa-isa]: `r2d_qsa_work_pool_tail_bf16.hip` L56; `r2d_idx_pool_body.h` L19, L84-L90, L197-L203; `r2d_common.h` L189-L195; `r2d_fwht.h` L40. `git grep` of `fdot2|sdot4|__builtin_amdgcn_fdot2|__builtin_amdgcn_sdot4` in those two QSA files at head is empty.
[^f-qsa-shape]: `libgfx1030/r2d_hy4_shapes.inc` L273-L313 at head, matching `libr4d/r4d_shapes.cpp` L195-L226. i8 row uses the fp8 shape callback: `r2d_hy4_ops.inc` L266 and `libr4d/r4d_rows.cpp` L6541.
[^f-qsa-stale]: `r2d_qsa_work_pool_tail_bf16.hip` L11-L13 and L25-L26 at head. `kChainedR2d` at `r2d_rows.cpp` L8308 lists both new names.
[^f-qsa-pack]: `r2d_idx_pool_body.h` L232-L238 at head.
[^f-cmake]: `libgfx1030/CMakeLists.txt` L175 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/CMakeLists.txt#L175
[^f-sdsa-id]: Kernel bodies and the `h == 4 && n == 128` dispatch compared between `r2d_nemochonk.hip` at `f8255c35f421ccabff3495c5b07a484db2c124e3` and `r2d_sdsa.hip` at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`.
[^f-dsa]: `libgfx1030/r2d_sdsa.hip` L117-L120, L142-L143, L160-L172, L693, L1095, L3282-L3313 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/libgfx1030/r2d_sdsa.hip#L3282-L3313
[^f-unchanged]: `git diff --quiet f8255c35f421ccabff3495c5b07a484db2c124e3 581a9c1c0f8c48ea599f845569581f79a0c7dbf4` on `r2d_attn_mqa_sparse_h256.hip`, `r2d_gdp.hip`, `r2d_moe_mxfp4.hip`, `r2d_gemm_nt_f32.hip`, `r2d_gemm_fp8a8.hip`, `r2d_mla_sink.hip`, `r2d_ar_entry.hip`, `r2d_fused_quant_fp8.hip`, `r2d_qsa_score_bf16.hip`, `r2d_qsa_select_bf16.hip`, `r2d_qsa_work_pool_tail_bf16.hip`.
[^f-aql]: `core/device/aql.cpp` L854-L865, L2341-L2361, L2388-L2392 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/core/device/aql.cpp#L2341-L2361
[^f-aql-trim]: same file L2631-L2658. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/core/device/aql.cpp#L2653-L2658
[^f-fleet]: `core/fleet/fleet.cpp` L325-L332 and L5354-L5358; `core/fleet/config.h` L184-L187; `core/fleet/config.cpp` L495 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/core/fleet/fleet.cpp#L325-L332
[^f-abi]: `abi/rad_abi.h` L23 and root `CMakeLists.txt` L4 at `581a9c1c0f8c48ea599f845569581f79a0c7dbf4`. `git diff f8255c35..581a9c1c -- abi/rad_abi.h` is empty.
[^f-schema]: `abi/rad_op_schemas.h` diff `f8255c35..581a9c1c` (−27 lines). https://github.com/opengfx1030/radiance/blob/581a9c1c0f8c48ea599f845569581f79a0c7dbf4/abi/rad_op_schemas.h
