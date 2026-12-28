---
title: "radiance libgfx1030 HIP/ISA lock — tip eff4f5a8 (#53–#117)"
updated: 2026-12-28
sources:
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/compare/6b7e23aba1f1060acafeb0b2e405a270679629d5...eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_common.h
  - https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/CMakeLists.txt
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_common.h
---

# radiance libgfx1030 HIP/ISA lock — tip `eff4f5a8` (#53–#117)

Date: **2026-12-28**. Silicon lock for [`opengfx1030/radiance`](https://github.com/opengfx1030/radiance) branch `gfx1030`, library `libgfx1030`. Occupancy first. This page quotes no throughput numbers.

Since **24 Dec 2026**, `opengfx1030/radiance` (branch `gfx1030`, `libgfx1030`) is Blivion's main gfx1030 inference engine. [`BlivionIaG/hix2`](https://github.com/BlivionIaG/hix2) is his custom engine. Engine review of hix2 stays on [../../engine/alt-engines/hix2.md](../../engine/alt-engines/hix2.md).

Lock window: base [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5) (2026-12-25T14:33:33Z, merge of PR #73, the previous lock) → head [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d) (2026-12-28T01:49:12Z, merge of PR #117).[^c-base][^c-head][^cmp] Range: 339 commits, 49 first-parent PR merges. Source-checked HIP/ISA delta. **0** commits marked "AI-generated, not human-verified". **64** commits in the range carry `Co-Authored-By: Claude Opus 5.5`; one carries `Co-authored-by: quark-stack`. Those trailers are noted and are not treated as unverified.[^ai]

Companions (same lock): [../../kernels/attention/radiance-window-rel-qsa.md](../../kernels/attention/radiance-window-rel-qsa.md), [../../kernels/gemm-moe/radiance-iqr-w2a8.md](../../kernels/gemm-moe/radiance-iqr-w2a8.md), [../../kernels/quant/radiance-w4a8-w8a8-act.md](../../kernels/quant/radiance-w4a8-w8a8-act.md), [../interconnect/radiance-collectives.md](../interconnect/radiance-collectives.md). Prior lock: this page at `6b7e23ab` (wiki PR #95).

Vocabulary: **Take / Leave / Import**, **Now / Later / Dead**.

---

## 1. Occupancy, VGPR, and launch_bounds

Occupancy first. Head-state launch attributes below are the live lock at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. VGPR counts that appear only in source comments are labelled comment-only. No device compile was run for this lock.

### 1.1 Shared WMMA emulators (`libgfx1030/r2d_common.h`, PR #57)

*(Historical, `6b7e23aba1f1060acafeb0b2e405a270679629d5`)* The shared 16×16×16 emulators read A with `v_dot4c_i32_i8_dpp` / sibling dots and `row_share`.[^f-base-rowshare]

Head places A once per k with `quad_perm:[1,1,3,3]` (`row_mask:0x2`) then `v_permlane16` (`0xECA86420`), and reads it with `dpp8:[e,e,e,e,e,e,e,e]`. Ops: `v_dot4c_i32_i8_dpp` (`r2d_wmma_iu8`), `v_dot2c_f32_f16_dpp` (`r2d_wmma_f16`, and half-height `r2d_wmma_f16_m8` selectors 0..3), `v_fmac_f32_dpp` (`r2d_wmma_bf16`). Step k places step k+1's A and pins it on the first dot. Comment-only: placed A holds two VGPRs (bf16 split halves at most three). The header states that with all 32 lanes active the dpp8 form is bit-identical to the old `row_shl` + `row_share` form.[^f-wmma-dpp8]

`r2d_wmma.h` still routes `mma` to `r2d_wmma_bf16` / `r2d_wmma_f16`; the comment now names dpp8.[^f-wmma-h]

Hy4 kernels use a second emulator, `r2d_hy4_wmma.h` (new): gfx12 fragment layout, `permlane16` / `permlanex16` placement, same dpp8 dots (`v_fmac_f32_dpp`, `v_dot2c_f32_f16_dpp`).[^f-hy4-wmma]

### 1.2 Windowed WMMA attention (`r2d_attn_paged_window_impl.h`)

| Kernel | `__launch_bounds__` | Notes at head |
|---|---|---|
| `attn_kernel` / chained / `merge_kernel` | 256 | scalar path, unchanged bound |
| `attn_wmma_kernel` | **512** (`kWThreads`) | prefill WMMA; `kWmmaMinQ = 64` |
| `attn_wmma_split_kernel` / chained split | **512** | new split-KV WMMA verify |

`WGeo<HD>`: `DQ = min(HD, 128)`, `NS = HD/DQ`, `R = (16/NS)*16`, `KS = HD*2+16`, `VS = 48`. Head_dim 256 and 512 with an 8-bit cache take `WIDE`, `VH`, `VPAD = 32`. Interior tiles skip the per-key mask.[^f-win-geo][^f-win-launch][^f-win-mask]

Prefill WMMA gate: `!TREE && !SHARED && qmax_w >= 64 && rows >= n_seq * 32`, 16-byte aligned Q/O.[^f-win-gate]

Split-KV WMMA verify (`r2d_attn_paged_window_pick.h`, new): `head_dim == 512 && gqa == 8 && kv8 ∈ {1,2} && !tree && !shared && n_seq == 1 && rows >= 2 && rows * gqa <= 64 && n_split > 1 && aligned`.[^f-win-pick]

Detail: [attention companion](../../kernels/attention/radiance-window-rel-qsa.md).

### 1.3 QSA union GQA 8

`r2d_attn_qsa_union_i8_kernel` stays `__launch_bounds__(256)`, `amdgpu_waves_per_eu(4, 8)`. `SPILL_ACC_LDS` is still `(KVB==0 && R_QH==3 && GQ==3)`, so GQA 8 (`R_QH = 4`) does not take that spill. `kG8UnionR` is 8 when `G8_GQA` is 8, 6, 4 or 3. The h256 GQA8 bs4 wrapper now defines `G8_UNION 1`. Default QK remains `fdot2` (`R2D_KVR_INT_QK` defaults to 0); the `sdot8` / `sdot4` integer-Q path stays behind that macro.[^f-qsa8][^f-qsa-wrap][^f-intqk]

### 1.4 IQR MoE prefill

*(Still live from the `6b7e23ab` lock)* `moe_iqr_pf_i8_kernel`: 128×128×128, `__launch_bounds__(256)`, `amdgpu_waves_per_eu(4, 6)`, comment `~37,888 B` LDS.[^f-iqr-pf]

PR #61 adds `CompleteRun` and `r2d_moe_complete_run(...)`, true only for `target == "gfx1030"` and two exact `(n, k, m, t, parts, sorted)` shapes with `experts` in 78..96, `top_k == 6`, `a_group == 128`. New `moe_iqr_gated_m1_kernel`: `__launch_bounds__(128)`, `amdgpu_waves_per_eu(1, WPE)` with default `WPE = 4`.[^f-complete][^f-iqr-m1]

### 1.5 Other occupancy deltas

| Surface | Head state |
|---|---|
| `r2d_gemm_w2a8_gemv_kernel` | `(128)`; `KU = 8` for `MT <= 4`, `KU = 2` for `MT == 8`; LDS A tile when `MT >= 8`; `sdot4` [^f-w2a8] |
| `gemm_nt_f32_decode8x8_kernel` | `(64)`, 8×8, BK 64, LDS `sx[8][64]` + `sw[8][64]`, `fmaf` + `__shfl_xor` (no DOT). Landed with the Hy4 follow-up, not in the PR #53 hip diff [^f-ntf32-8] |
| `hcf_dsum_dec1_kernel` | `(128)`; `lr == 320 && rows <= 16`: `MR == 1` may fuse into `hcf_up_mix_quant_dec1` `(256)`; `MR >= 2` launches `hcf_dsum_dec1` then `hcf_up_dec1` `(128)` then `hcf_mix_quant_dec1` `(32)` [^f-dsum] |
| `gdn_chunk_o_gnorm_had_i8g_kernel` | `(128)`, `(4, 8)`; comment-only 29,184 B LDS / 122 VGPR [^f-gdn-fuse] |
| `swiglu_clamped_had_quant_i8g_kernel` | `(1024)` [^f-swiglu] |
| Hy4 MLA sink | `mla_sink_rows` `(HG * 128)`; window prefill `mla_sink_rows_4row_win` `(512)` [^f-mla-sink] |
| Hy4 kv project | `kv_project_wmma` `(128)`; expand staged `(512)`; gate-quant `(1024)` [^f-mla-kv] |
| `attn_kv_sink_kernel` | `(BQ * 4)`: 512 at BQ 128, 256 at BQ 64. Comment-only VGPR/LDS on that file [^f-kvsink] |
| `idx_score_kernel` / tiled | `(128)` / `(256)`; tiled when `M >= 256` or (`M >= 4` and `out_cols >= 2048`) [^f-idx] |
| `ar_ihc_junction_4rank_kernel` | `(512)` (`r2d_ihc::kThreads`) [^f-ihc-j] |
| libgeneric deep joins | `(1024)` when `M <= 64` and the device name is `gfx1030` [^f-deep] |

`sdot8` (`__builtin_amdgcn_sdot8`) is present on the optional integer-Q path. The default build leaves `R2D_KVR_INT_QK` at 0.[^f-intqk]

---

## 2. ISA, DOT builtins, and cross-lane ops

Head WMMA dots are the dpp8 forms in §1.1. Packed `fdot2` / `sdot4` from the previous lock remain the non-WMMA DOT atoms. `r2d_xor_lane` DPP / `permlanex16` from that lock is unchanged in `r2d_common.h`.[^f-wmma-dpp8]

W4A8 and W8A8 tiled kernels unshuffle the staged A tile from `quant_act_i8` order `[Q0, Q2, Q1, Q3]` back to consecutive K by swapping the middle two dwords before the integer WMMA.[^f-unshuffle]

`gemm_nt_f32` accepts `w_dtype` `bf16` or `f32`. BF16 weights widen to f32 on load. Any other `w_dtype` returns `RAD_E_UNSUPPORTED`. Accumulation is `fmaf` plus an xor butterfly, not a DOT builtin.[^f-ntf32]

---

## 3. LDS tiles, caches, and KV quant paths

Window WMMA LDS at head: `s_k[16 * KS / 16]`, `s_vt[(HD * VS + (HD/8) * VPAD) / 16]`, `s_x` sized `kWWaves * 32 * 2` float4 when `NS > 1`, `s_sc[32]` when `KV8 == 2`.[^f-win-lds]

Inkling relative WMMA prefill (`rel_wmma_kernel`): `__launch_bounds__(256, 1)` because `kWBQ >= 128`. Q, K, P and V enter the WMMA as f16; an int8 K is widened with the packed convert. Prefill gate: aligned and `qmax >= 32 && rows >= n_seq * 16`.[^f-rel]

Dense h128 prefix-self dispatch now covers GQA 3, 5 and 6: GQA 3 uses NQB 4 when `max_q >= 2048 * num_seqs`, else NQB 2; GQA 5 and 6 use NQB 1. Launch bound stays `NQB * GQA * 32`.[^f-attn-gen]

HcWCache hit re-launches `hcf_plane_pair_i8_kernel<<<nup_blk+ndn_blk, 256>>>` with `done_flag`, so a recorded pass issues the same dispatch count as a miss. Allocation requires `free_b >= alloc_bytes + (256 << 20)`.[^f-hc-hit]

`RADIANCE_HC_PF_I8` and `RADIANCE_HC_W_CACHE` stay default on unless the value starts with `0`. `RADIANCE_IQR_W_CACHE` is the same default in `r2d_gemm_iqr_impl.h`.[^f-hc-env]

---

## 4. Collectives, P2P, and AQL

Detail: [radiance collectives](../interconnect/radiance-collectives.md).

- Fused MHC all-reduce takes the shared host mailbox when `shared_host_mb && my_scratch_host && tail_nbt == 0 && rows * n * 2 <= host_slot_bytes`, including when the instance is not host-only. Mailbox launches keep the link hold (`early_x = 0`).[^f-hostmb]
- Three-rank lane rows: default `nblocks = 4`, `nthreads = 1024`; the entry clamps `nblocks` to 4 when `overlap == 1`.[^f-lane]
- Three-rank two-shot pieces: `numel < 262144 → 1`, `< 524288 → 2`, `< 1048576 → 4` if lane else `8`, else `16`.[^f-pieces]
- Gather-4 pack place launches `nb_local = min(tot16, 72)` blocks of 512. Coarse coded-u4 push uses `kOff = {1, 3, 2}`. The fine gather push already used that order at the previous lock.[^f-pack][^f-koff]
- AQL code-object load: global mutex, two attempts.[^f-aql-load]
- Chain playback clears a recycled slot when the kernel is chain-capable but this play is not chained.[^f-chain-clear]
- PR #117 sets `pipe_on` false at `world == 3`. That is a host gate, not a kernel change.[^f-span]
- PR #74 drops the attention-zero special case in `qsa_use` so every rank returns the same use.[^f-qsa-use]

`hipDeviceMallocUncached` and `s_waitcnt_vscnt` drain paths in the collective headers are the same mechanisms as at `6b7e23ab`.

---

## 5. Build and env/config defaults

`libgfx1030/CMakeLists.txt` adds units `r2d_attn_kv_sink_h256`, `r2d_dfly`, `r2d_engram_bf16`, `r2d_idx_pool_gated_f32`, `r2d_idx_score_bf16`, `r2d_ihc_bf16`, `r2d_ar_ihc_junction`, `r2d_mla_kv_bf16`, `r2d_mla_sink`, `r2d_keyed`, `r2d_qsa_work_pool_tail_bf16`. Seven GEMM/logits units carry `-Wno-pass-failed`. The file comment now says fragments are emulated with DPP lane reads.[^f-cmake]

Root `CMakeLists.txt` project version is `2.13.0` (PR #79). `arch/mistrallarge5` is a host C++ plugin (`mistrallarge5.cpp`); it adds no `libgfx1030` translation unit of its own.[^f-ml5]

Skipped as docs/CI/Docker-only, after a file check: #80, #84, #94, #100, #103, #104, #105, #107, #108, #109, #111. PR #64, #78, #81 and #83 touch arch/scheduler/engine files and no `libgfx1030` kernel.

---

## 6. Historical notes from the `6b7e23ab` lock

Still live at `eff4f5a8`, cited on the previous lock at `6b7e23aba1f1060acafeb0b2e405a270679629d5`: IQR 128-row `(256)` `(4, 6)`; QSA union `(256)` `(4, 8)`; HC down-64 and upmix bounds; `r2d_sdot4_3op_zero`; gather `kOff = {1, 3, 2}`; IQR/HC weight caches default on.

Superseded:

| Previous lock claim | Head state |
|---|---|
| Shared WMMA A read via DPP `row_share` | dpp8 + `place_a` (§1.1). Cite base `6b7e23aba1f1060acafeb0b2e405a270679629d5`. |
| Window WMMA was one unsplit kernel | Head adds split-KV WMMA verify and h256 8-bit LDS layouts (§1.2). |
| QSA union documented on the gqa6 path | h256 GQA8 bs4 now compiles `G8_UNION 1` (§1.3). |
| HC dec1 described as a three-kernel split for `rows <= 16` | `MR == 1` may fuse; `MR >= 2` still launches `hcf_dsum_dec1` (§1.5). |
| Fused MHC mailbox required `in->host` | Head drops that requirement (§4). |

---

## 7. Take / Leave / Import

Targets: **radiance** = main gfx1030 engine (`libgfx1030` at this lock); **hix2** = custom engine.

| Item | Engine | Verdict | Timing | Notes |
|---|---|---|---|---|
| dpp8 WMMA place-ahead (`r2d_wmma_*`) | radiance | **Take** | **Now** | Live at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. Occupancy first. |
| Same dpp8 place-ahead atom | hix2 | **Import** | **Later** | gfx1030 cross-lane craft; re-audit against hix2's ISA gate. |
| `row_share` half-rate WMMA read | radiance | **Leave** | **Dead** | Superseded at this lock. Base `6b7e23aba1f1060acafeb0b2e405a270679629d5`. |
| Window WMMA 512-thread prefill and h512 GQA8 split verify | radiance | **Take** | **Now** | Gates in §1.2. |
| Hy4 gfx12-layout dpp8 emulator and new MLA/indexer units | radiance | **Take** | **Now** | New `libgfx1030` units. |
| Same Hy4 units as a hix2 drop-in | hix2 | **Leave** | **Now** | hix2 is Zig + KFD AQL, not a `libgfx1030` plugin. Ideas only, **Import** / **Later**. |
| QSA union GQA 8, `(256)` `(4, 8)` | radiance | **Take** | **Now** | `SPILL_ACC_LDS` stays off for GQA 8. |
| Default `fdot2` QK; optional `sdot8` behind `R2D_KVR_INT_QK` | radiance | **Take** | **Now** | Default macro is 0. |
| IQR complete-run gate and gated-m1 `(128)` `(1, 4)` | radiance | **Take** | **Now** | 128-row `(4, 6)` prefill still live. |
| w2a8 GEMV `KU` 8 / 2 and A-tile unshuffle | radiance | **Take** | **Now** | §1.5 and §2. |
| HcWCache hit relaunch with `done_flag` | radiance | **Take** | **Now** | Keeps tape launch count stable. |
| Host-mailbox fused MHC, three-rank lane AR, piece rule | radiance | **Take** | **Now** | Collectives page. |
| AQL load retry (2 attempts) and chain-record clear | radiance | **Take** | **Now** | Runtime of radiance. |
| HIP AQL runtime changes as a hix2 runtime change | hix2 | **Leave** | **Now** | hix2 drives `/dev/kfd` AQL directly. |
| libgeneric 1024-thread gfx1030 decode joins | radiance | **Take** | **Now** | Gated on `gcnArchName` `gfx1030`. |
| PR #117 world-3 serial span | radiance | **Take** | **Now** | Host gate only. |
| Throughput figures from PR bodies, comments, or commit titles | radiance / hix2 | **Leave** | **Dead** | This lock is occupancy / ISA only. |
| Treating gfx1201 radiance-vllm-mxfp4 / radiance-vllm-r9700 Leave rows as this engine | silicon/ | **Leave** | **Now** | Those rows are RDNA4 / gfx1201. |

---

## Sources

Primary sources for this page, cited inline as footnotes. Commit URLs use the full 40-character SHA.

[^c-base]: opengfx1030/radiance commit [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5) (2026-12-25T14:33:33Z) — merge of PR #73; previous wiki lock.
[^c-head]: opengfx1030/radiance commit [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d) (2026-12-28T01:49:12Z) — "Merge pull request #117 from sethjones/tp3/span-pass".
[^cmp]: Compare [`6b7e23aba1f1060acafeb0b2e405a270679629d5...eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/compare/6b7e23aba1f1060acafeb0b2e405a270679629d5...eff4f5a8254144088b8dc09e7aa5e664c522762d) (339 commits). `libgfx1030` diff: 86 files, +17164 / −1075.
[^ai]: `git log 6b7e23aba1f1060acafeb0b2e405a270679629d5..eff4f5a8254144088b8dc09e7aa5e664c522762d`: no subject or body contains "AI-generated" or "not human-verified". 64 commits contain `Co-Authored-By: Claude Opus 5.5`.
[^f-base-rowshare]: `libgfx1030/r2d_common.h` at `6b7e23aba1f1060acafeb0b2e405a270679629d5` L481-L488 (`row_share` dots). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_common.h#L481-L488
[^f-wmma-dpp8]: `libgfx1030/r2d_common.h` L468-L701 at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (`r2d_wmma_place_a`, `R2D_DPP8`, `r2d_wmma_iu8` / `f16` / `f16_m8` / `bf16`). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_common.h#L468-L701
[^f-wmma-h]: `libgfx1030/r2d_wmma.h` L65-L77 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_wmma.h#L65-L77
[^f-hy4-wmma]: `libgfx1030/r2d_hy4_wmma.h` L1-L56 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hy4_wmma.h#L1-L56
[^f-win-geo]: `libgfx1030/r2d_attn_paged_window_impl.h` L95-L110 and L640-L655 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L640-L651
[^f-win-launch]: same file L1386-L1415 (`__launch_bounds__(kThreads)` = 256, `__launch_bounds__(kWThreads)` = 512). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L1386-L1415
[^f-win-mask]: same file L1109-L1128 (interior tile skips the per-key mask). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L1109-L1128
[^f-win-gate]: same file L1554-L1584. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L1554-L1584
[^f-win-pick]: `libgfx1030/r2d_attn_paged_window_pick.h` L29-L35 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_pick.h#L29-L35
[^f-win-lds]: `libgfx1030/r2d_attn_paged_window_impl.h` L730-L755 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_window_impl.h#L730-L755
[^f-qsa8]: `libgfx1030/r2d_attn_paged_gqa8.hip` L370 and L735-L745 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_gqa8.hip#L735-L745
[^f-qsa-wrap]: `libgfx1030/r2d_attn_paged_h256_gqa8_bs4.hip` at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (`G8_UNION 1`; absent at base). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_h256_gqa8_bs4.hip
[^f-intqk]: `libgfx1030/r2d_attn_paged_gqa8.hip` L575-L576 and L697-L699 at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (`R2D_KVR_INT_QK` default 0; `sdot8` behind the macro). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_paged_gqa8.hip#L575-L576
[^f-iqr-pf]: `libgfx1030/r2d_moe_iqr.hip` L1434-L1438 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_iqr.hip#L1434-L1438
[^f-complete]: `libgfx1030/r2d_moe_complete_run.h` L9-L18 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_complete_run.h#L9-L18
[^f-iqr-m1]: `libgfx1030/r2d_moe_iqr.hip` L2113-L2116 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_moe_iqr.hip#L2113-L2116
[^f-w2a8]: `libgfx1030/r2d_gemm_w2a8_nt.hip` L251-L274 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w2a8_nt.hip#L251-L274
[^f-ntf32-8]: `libgfx1030/r2d_gemm_nt_f32.hip` L167-L175 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_nt_f32.hip#L167-L175
[^f-ntf32]: `libgfx1030/r2d_gemm_nt_f32.hip` L1-L4 and the `w_dtype` gate; PR #53 merge [`a40826b8a28f869e515e088f33007c4e39ffac07`](https://github.com/opengfx1030/radiance/commit/a40826b8a28f869e515e088f33007c4e39ffac07) changes the non-f32/bf16 return from `RAD_E_DTYPE` to `RAD_E_UNSUPPORTED` and the comment that BF16 weights widen on load. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_nt_f32.hip
[^f-dsum]: `libgfx1030/r2d_hc_read.hip` L3555-L3556 and L4625-L4647 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hc_read.hip#L4625-L4647
[^f-gdn-fuse]: `libgfx1030/r2d_gdn_chunk_scan.hip` L1255-L1260 at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (launch attributes; LDS/VGPR figures are in the comment on L1255-L1257). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gdn_chunk_scan.hip#L1255-L1260
[^f-swiglu]: `libgfx1030/r2d_fused_quant_fp8.hip` L1405 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_fused_quant_fp8.hip#L1405
[^f-mla-sink]: `libgfx1030/r2d_mla_sink.hip` L815 and L842 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_mla_sink.hip#L815
[^f-mla-kv]: `libgfx1030/r2d_mla_kv_bf16.hip` L339, L360-L363, L485, L641 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. The 176 figure on L140 is a constexpr VGPR budget in the chunk picker, not a compiled count. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_mla_kv_bf16.hip#L339
[^f-kvsink]: `libgfx1030/r2d_attn_kv_sink_h256.hip` L64-L78, L190, L478-L480 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. Comment L40-L41 states 176/168 VGPR and 28/37 KiB; those figures are comment-only. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_kv_sink_h256.hip#L190
[^f-idx]: `libgfx1030/r2d_idx_score_bf16.hip` L52-L61, L243, L256, L350 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_idx_score_bf16.hip#L350
[^f-ihc-j]: `libgfx1030/r2d_ihc.h` L41 and `libgfx1030/r2d_ar_ihc_junction.hip` L245-L249 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_ihc_junction.hip#L245-L249
[^f-deep]: `libgeneric/gen_chain.h` (`gen_decode_forms_gfx1030`) and `libgeneric/gen_norm_join_bf16.hip` L254-L255, L479 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgeneric/gen_norm_join_bf16.hip#L479
[^f-unshuffle]: `libgfx1030/r2d_gemm_w4a8_tiled.hip` L230-L236 and `libgfx1030/r2d_gemm_w8a8_tiled.hip` L176-L182 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_gemm_w4a8_tiled.hip#L230-L236
[^f-rel]: `libgfx1030/r2d_attn_rel.hip` L66-L69, L868, L877-L879, L1966-L1967 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_rel.hip#L868
[^f-attn-gen]: `libgfx1030/r2d_attn_gen.hip` L104 and L1186-L1198 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_attn_gen.hip#L1186-L1198
[^f-hc-hit]: `libgfx1030/r2d_hc_read.hip` L4250-L4257 and L4270-L4271 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hc_read.hip#L4250-L4257
[^f-hc-env]: `libgfx1030/r2d_hc_read.hip` L1567-L1574 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_hc_read.hip#L1567-L1574
[^f-hostmb]: `libgfx1030/r2d_ar_entry.hip` L2756-L2762 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_entry.hip#L2756-L2762
[^f-lane]: `libgfx1030/r2d_rows.cpp` L2132-L2135 and `libgfx1030/r2d_ar_entry.hip` L1541-L1545 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_rows.cpp#L2132-L2135
[^f-pieces]: `libgfx1030/r2d_ar_shards.h` L70-L75 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_shards.h#L70-L75
[^f-pack]: `libgfx1030/r2d_ar_gather_Nrank.hip` L669-L671 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_gather_Nrank.hip#L669-L671
[^f-koff]: `libgfx1030/r2d_ar_gather_Nrank.hip` L375-L377 and `libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h` L540-L542 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h#L540-L542
[^f-aql-load]: `core/device/aql.cpp` L567-L610 at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (`g_hsa_load_mu`, `attempt < 2`). https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/core/device/aql.cpp#L567-L610
[^f-chain-clear]: `core/device/aql.cpp` L1897-L1900 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/core/device/aql.cpp#L1897-L1900
[^f-span]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L1186-L1188 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L1186-L1188
[^f-qsa-use]: `arch/common/rad_block_attn_gated_q.h` L263-L272 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/arch/common/rad_block_attn_gated_q.h#L263-L272
[^f-cmake]: `libgfx1030/CMakeLists.txt` L1-L6 and the new `R2D_UNITS` lines plus L193-L195 at `eff4f5a8254144088b8dc09e7aa5e664c522762d`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/libgfx1030/CMakeLists.txt
[^f-ml5]: `arch/mistrallarge5/CMakeLists.txt` at `eff4f5a8254144088b8dc09e7aa5e664c522762d` (`rad_add_plugin(mistrallarge5 ... mistrallarge5.cpp)`). Root `CMakeLists.txt` `project(radiance VERSION 2.13.0 ...)`. https://github.com/opengfx1030/radiance/blob/eff4f5a8254144088b8dc09e7aa5e664c522762d/arch/mistrallarge5/CMakeLists.txt
