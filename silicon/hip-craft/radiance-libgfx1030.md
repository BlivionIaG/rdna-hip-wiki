---
title: "radiance libgfx1030 HIP/ISA lock — tip 8a2249d1 (#49–#132)"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/compare/eff4f5a8254144088b8dc09e7aa5e664c522762d...8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/CMakeLists.txt
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_sink.hip
  - https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/abi/rad_abi.h
---

# radiance libgfx1030 HIP/ISA lock — tip `8a2249d1` (#49–#132)

Date: **2026-12-31**. Silicon lock for [`opengfx1030/radiance`](https://github.com/opengfx1030/radiance) branch `gfx1030`, library `libgfx1030`. Occupancy first. This page quotes no throughput numbers.

Since **24 Dec 2026**, `opengfx1030/radiance` (branch `gfx1030`, `libgfx1030`) is Blivion's main gfx1030 inference engine. [`BlivionIaG/hix2`](https://github.com/BlivionIaG/hix2) is his custom engine. Engine review of hix2 stays on [../../engine/alt-engines/hix2.md](../../engine/alt-engines/hix2.md).

Lock window: base [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d) (2026-12-28T01:49:12Z, merge of PR #117, the previous lock) → head [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b) (2026-12-30T23:30:42Z, merge of PR #132).[^c-base][^c-head][^cmp] Range: 156 commits, 18 first-parent PR merges. Source-checked HIP/ISA delta. **0** commits marked "AI-generated, not human-verified". **9** commits carry `Co-Authored-By: Claude Opus 5.5`; **4** carry `Co-Authored-By: Mistral Vibe`. Those trailers are noted and are not treated as unverified.[^ai]

Companions (same lock): [../../kernels/attention/radiance-window-rel-qsa.md](../../kernels/attention/radiance-window-rel-qsa.md), [../../kernels/gemm-moe/radiance-iqr-w2a8.md](../../kernels/gemm-moe/radiance-iqr-w2a8.md), [../../kernels/quant/radiance-w4a8-w8a8-act.md](../../kernels/quant/radiance-w4a8-w8a8-act.md), [../interconnect/radiance-collectives.md](../interconnect/radiance-collectives.md). Prior lock: this page at `eff4f5a8` (wiki PR #96).

Vocabulary: **Take / Leave / Import**, **Now / Later / Dead**.

No device compile was run for this lock. VGPR, spill and PRIV figures that appear only in source comments or commit bodies are labelled comment-only.

---

## 1. Occupancy, VGPR, and launch_bounds

Occupancy first. Head-state launch attributes below are the live lock at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`.

### 1.1 Shared WMMA emulators

Still live from the `eff4f5a8` lock: `r2d_common.h` places A with `quad_perm` then `v_permlane16` and reads it with dpp8 dots (`v_dot4c_i32_i8_dpp`, `v_dot2c_f32_f16_dpp`, `v_fmac_f32_dpp`). `r2d::mma` still routes to `r2d_wmma_bf16` / `r2d_wmma_f16`.[^f-wmma]

New `r2d_gfx12_wmma_emu.h` (PR #119 / commit `fff3286b4a`): gather a gfx12 8-bf16 k-slice into a full `r2d::mma` 16-bf16 fragment with `__shfl_xor(..., 16)`. `wmma_bf16_raw` accumulates in native `r2d::mma` layout (`row 2*e + hh`) and skips the output shuffle. `r2d_to_gfx12` converts that layout to gfx12 (`row 8*hh + e`) with four `__shfl_xor` pairs. The header comment says reusing a pre-gathered fragment avoids repeating four `ds_bpermute` gathers.[^f-gfx12][^f-mma-raw]

Hy4 `r2d_hy4_wmma.h` still uses `v_dot2c_f32_f16_dpp` for the F16 emulator.[^f-hy4]

### 1.2 Direct `v_dot2_f32_f16` MLA sink (PR #118, `7ea09cbd`)

New `mla_sink_fdot2_h8_kernel`: `__launch_bounds__(128)`. Shared arrays at head: `sK[16][292]` (comment 18,688 B), `sQ[8][288]` (comment 9,216 B), `sS[4][8][16]` (comment 2,048 B), `sP[8][8]` (comment 256 B), plus scale / span / visible tables. QK and PV call `sink_fdot2`, which is `__builtin_amdgcn_fdot2` on packed f16 pairs. Host gate: `wide && !last_reduce && (heads % 8 == 0) && heads <= 16`. Grid is `(rows, heads/8, splits)`, block 128. The older `mla_sink_rows` (`HG * 128`) and `mla_sink_rows_4row_win` (512) remain for shapes that miss that gate.[^f-mla-fdot2][^f-mla-gate]

Comment-only on that kernel: total LDS 31.7 KiB, `V <= 112`, `PRIV = 0`, "2 WGs/WGP". Those figures are not launch attributes and were not recompiled here.

`7f116c6d` is the companion Hy4.1 pass. At head, `r2d_mla_sink.hip` and `r2d_attn_kv_sink_h256.hip` contain no `ds_bpermute` / `__shfl` tokens. `r2d_mla_kv_bf16.hip` mentions `ds_bpermute_b32` only in comments. The "zero `ds_bpermute`" claim is a source-token check, not an ISA dump.[^f-hy4-noshfl]

### 1.3 `attn_kv_sink_h256` F16 WMMA and LDS union (PR #118, `ffc7f00b`)

`attn_kv_sink_kernel<BQ>` stays `__launch_bounds__(BQ * 4)` (512 at BQ 128, 256 at BQ 64). Q is converted bf16→f16 once, then QK runs `wmma_f16`, which is `r2d_wmma_f16_gfx12_emu` (`v_dot2c_f32_f16_dpp`). `s_k` and `s_x` share a `__shared__ union` because their lifetimes are disjoint inside a K-tile. Comment-only LDS: BQ=128 37.2→28.7 KiB, BQ=64 29.2→20.8 KiB. The file header still quotes the previous lock's 176/168 VGPR and 28/37 KiB figures; those remain comment-only and now sit beside the union comment.[^f-kvsink]

### 1.4 Zero-LDS / low-LDS `kv_expand` GEMV (PR #118)

| Kernel | Bound | LDS / notes |
|---|---|---|
| `kv_expand_gemv_kernel` | 256 | no `__shared__`. Host: `!ABSORB && vec && rows <= 16`. Weight row prefetched before `r2d_chain_wait`. `MT=16` walks rows in chunks of 8 (`CHUNK`).[^f-kve-gemv] |
| `kv_expand_gate_quant_gemv_kernel` | `NW * 32` | comment: gated bf16 stage `<= 2 KiB`. Host: `M <= 16`, group 128 or 256. Column 0 of `kv_b` prefetched before chain wait. `M == 1` uses NT weight loads.[^f-kvq-gemv] |
| `kv_absorb_gemv_vec_kernel` | `NW * 32` | `NW` 8 or 16. `uint2` (`kv_u32x2`) `address_space(1)` loads. Prefetch before `r2d_chain_wait_vec`. Host: absorb, `rows <= 8`, aligned.[^f-kva-vec] |
| `kv_absorb_tiled_fdot2_kernel` | `BM * 4` | `sX[BM][18]`, `sW[4][16][32]`. Native `kv_fdot2` (`__builtin_amdgcn_fdot2`). Host: absorb, aligned, `rows > 8`; BM 32 / 128 threads when `rows <= 64`, else BM 64 / 256 threads, unchained.[^f-kva-tile] |
| `kv_absorb_gemv_kernel` | 128 | unaligned absorb fallback, `rows <= 8`.[^f-kva-fb] |

`df0cbfff` chunks `kv_expand_gemv_kernel<16>` into two 8-row passes and keeps `w0`/`w1` resident. The source comment says that keeps `MT=16` at `<= 96` VGPRs versus 153. The commit body quotes 153→89 and `PRIV=0`. Both are comment-only; no compile was run.[^f-vgpr-cliff]

`kv_project_wmma` stays `(ABSORB ? NW * 32 : kvp_threads(false))`. Staged expand stays 512. The older `kv_expand_gate_quant` stays `kQThreads` for `M > 16`.[^f-mla-kv-old]

### 1.5 `gemm_nt_bias` decode and `gemm_nt_f32` rewrite (PR #118)

`r2d_gemm_nt_bias_decode_kernel`: `__launch_bounds__(256)`, 8 waves, one output column a wave. Host gate: `M <= 16` and 16-byte aligned A/W with `lda`/`ldw` multiples of 8. `MT` 1 and 2 keep A in registers (`LDS_A` false); `MT` 4/8/16 stage A in LDS `sA[MT][256]`. Inner product is `r2d_fdot2_f32_bf16`, which widens bf16 pairs to f32 and accumulates with two `fmaf`s (not packed `fdot2`). Weight loads are nontemporal. The first weight tile is loaded before `r2d_chain_wait`.[^f-ntbias-dec]

Prefill `r2d_gemm_nt_bias_kernel` stays `(2 * WN * 32)` with `waves_per_eu(4, 8)`. Inner product is `nb_fdot2` = `__builtin_amdgcn_fdot2`.[^f-ntbias-pf]

*(Historical, `eff4f5a8`)* `gemm_nt_f32_decode8x8_kernel` was `__launch_bounds__(64)` with LDS `sx[8][64]` + `sw[8][64]`.

Head replaces that path: `gemm_nt_f32_decode_kernel` `(128)`, comment zero LDS, for `M=1..8`; `gemm_nt_f32_tiled_kernel` `(256)` with `sx[16][64]` + `sw[16][64]` for `M > 8` and `N >= 8`; fallback `gemm_nt_f32_kernel` `(32)`. Accumulation is still `fmaf` plus `r2d_wave_sum`.[^f-ntf32]

### 1.6 New MQA sparse, GDP, NemoChonk, `qk_norm_rope`

| Kernel | Bound | waves_per_eu | Notes |
|---|---|---|---|
| `mqa_sparse_h256_kernel` | 128 (`kWaves = 4`) | `R2D_WAVES(H8 ? 6 : 5)` = `(6,6)` or `(5,5)` | FP8 body stages `s_k[32 * kD]`, `s_vt[16 * 512]`. Uses `wmma_bf16_raw` then `wmma_to_gfx12`.[^f-mqa] |
| `r2d_gdp_scan_kernel` / prep / chunk | 256 | — | GDP unit. File header still says "on gfx1201"; the unit is in the gfx103x plugin list.[^f-gdp] |
| `r2d_gdp_scan_v16_kernel` | 256 | `(HN >= 3 ? 6 : 4)` both min and max | |
| `r2d_gdp_scan_v32_16w_kernel` | 512 | `(4, 4)` | |
| `wres_*` / `relu2_*` in `r2d_nemochonk_elem_bf16.hip` | `kThreads` | — | new unit with PR #119.[^f-nemo] |
| `dsa_quant_pow2_kernel` / `kv_store_fp8ds_kernel` | 128 | — | one wave a row / 128-wide group; file comment: no LDS stage.[^f-pow2] |
| `r2d_qk_norm_rope_kernel` | 128 (`4` waves) | — | one wave per `(row, head)`. LDS `cs_s[512]` + `sn_s[512]` floats = 4,096 B. Host row: `M <= 1024`, `mode neox`, `head_dim` multiple of 32 up to 1024. Chained at `M <= 64`.[^f-qk] |

`qk_norm_rope` reduction is an xor `__shfl_xor` butterfly, not a DOT. Comment timings in that file and in `r2d_rows.cpp` are not lock facts.

### 1.7 IQR, i8v, router, HC GLP / CAST

IQR 128-row prefill is unchanged: `__launch_bounds__(256)`, `waves_per_eu(4, 6)`, comment `~37,888 B` LDS.[^f-iqr]

`moe_iqr_gated_m1_kernel` default `WPE` is **8** at head (was 4 at `eff4f5a8`). Launch bound is `KW * 2 * 32`: 128 when `KW = 2`, 256 when `ncls == 2 && K >= 1024 && (K % 512) == 0` (`use_kw4`).[^f-iqr-m1][^c-wpe]

`r2d_gemm_i8v_kernel` stays `__launch_bounds__(512)`. Weight loads use `address_space(1)` and, at head, `__builtin_nontemporal_load` for every `MR`. The `MR >= 5` NT gate landed in `658080f97e` and was widened to all `MR` in `bac913be`. Inner product is `r2d_sudot4` (`sdot4`). The D=2 weight ring is issued before `r2d_chain_wait`.[^f-i8v][^c-i8v-nt]

Fused router: `router_sigmoid_gemv_scatter_kernel` `(8 * 32)` = 256; `router_sigmoid_gemm_scatter_kernel` `(16 * 32)` = 512. Both prefetch static router weights before `r2d_chain_wait_vec`.[^f-router]

`hc_glp_kernel` is `__launch_bounds__(256)` (`kThreads`), LDS `s_w[4][8]` + `s_coeff[64]`. CAST route/add kernels in the same file use the same 256-thread bound.[^f-glp][^f-cast]

`quant_act_fp8_g32_kernel` is `__launch_bounds__(256)`. `moe_mxfp4` decode/prefill stay `(128)`; `a_group` may be 32 or 128.[^f-g32][^f-mx]

Detail: GEMM/MoE and quant companions.

### 1.8 Still live from `eff4f5a8`

Window scalar `(256)` / WMMA `(512)`; QSA union `(256)` `(4, 8)` with `R2D_KVR_INT_QK` default 0; w2a8 `KU = MT <= 4 ? 8 : 2`; W4A8/W8A8 A-tile unshuffle; HcWCache hit relaunch of `hcf_plane_pair_i8_kernel` at 256 threads; `hcf_dsum_dec1` `(128)` with the `MR == 1` fuse; `ar_ihc_junction_4rank_kernel` `(512)`.[^f-win][^f-qsa][^f-w2][^f-unshuffle][^f-hc-hit][^f-dsum][^f-ihc]

---

## 2. ISA, DOT builtins, and cross-lane ops

Head packed DOT atoms:

- Native `__builtin_amdgcn_fdot2` on the MLA sink, absorb tiled GEMM, and `gemm_nt_bias` prefill.
- DPP `v_dot2c_f32_f16_dpp` on the Hy4 / gfx12 F16 WMMA emulator, including `attn_kv_sink_h256` QK.
- `sdot4` (`r2d_sudot4`) on i8v.
- `r2d_fdot2_f32_bf16` is two f32 `fmaf`s after bf16 widen, used by the new decode GEMVs.
- Default QSA QK remains `fdot2`; `sdot8` stays behind `R2D_KVR_INT_QK` (default 0).[^f-intqk]

`r2d_gfx12_wmma_emu.h` uses `__shfl_xor` for k-slice gather and for the optional gfx12 layout convert. The raw MMA path leaves the accumulator in `r2d::mma` order.[^f-gfx12]

`gemm_nt_f32` comment claims `zero ds_bpermute_b32` and `PRIV = 0`. That is comment-only.

---

## 3. LDS tiles, caches, and KV quant paths

MLA sink fdot2 LDS is the arrays in §1.2. Absorb tiled LDS is `sX[BM][18]` + `sW[4][16][32]`. `kv_expand_gemv_kernel` uses no LDS. Gate-quant GEMV comment: `<= 2 KiB`. `qk_norm_rope` LDS is 4,096 B of sin/cos. MQA FP8 tiles are `s_k[32 * kD]` and `s_vt[16 * 512]`.

KV quant: Hy4 MLA still reads int8 latent rows when declared. New `quant_act_fp8_g32` writes E4M3 with one scale per 32. New `kv_store_fp8ds` writes a 528-byte FP8 row: K e4m3, V e4m3, f32 scale per 128-wide group, power-of-two scale.[^f-g32][^f-pow2]

`RADIANCE_HC_PF_I8`, `RADIANCE_HC_W_CACHE` and `RADIANCE_IQR_W_CACHE` stay on unless the value starts with `0`.[^f-hc-env][^f-iqr-env]

*(Historical, `eff4f5a8`)* HcWCache allocation required `free_b >= alloc_bytes + (256ull << 20)`, and `RADIANCE_HC_W_CACHE_HEADROOM_MIB` could override a 128 MiB default through `hc_wcache_headroom_bytes()`.

Head drops that env var. Headroom is `constexpr kHcWCacheHeadroomBytes = 128ull << 20`. Allocation requires `free_b >= alloc_bytes + headroom`.[^c-headroom][^f-hc-head]

HcWCache failure tracking is per-key at head (`bc71ea046c`).[^c-fence]

---

## 4. Collectives, P2P, and AQL

Detail: [radiance collectives](../interconnect/radiance-collectives.md).

- Four-rank iHC junction takes the shared host mailbox when `shared_host_mb && my_scratch_host && M * n * 2 <= host_slot_bytes`, without requiring `in->host`. Mailbox launches keep the link hold (`early_x = 0`).[^f-junc-mb]
- P2P junction stores walk `kOff = {1, 3, 2}` and `r2d_ar_store_nt_i4`. Shared-mailbox stores are plain `int4` writes.[^f-junc-nt]
- JuncSplit: when `junc_split && tail && M <= 8 && nb == M && max_split_blocks >= 2 * M`, `parts` starts at 16 and halves until `M * parts <= max_split_blocks`. Grid is `M * parts` blocks of 512. Split kernel bound is still `kThreads` 512.[^f-junc-split]
- Q4 / Q6 4-rank coded AR is opt-in: `RADIANCE_AR4_PREFILL_Q4=1` or `RADIANCE_AR4_PREFILL_Q6=1`, and only when `use_wres && n_elem >= 131072` and the slot fits. Decode stays on the exact path.[^f-q4q6]
- Chained wide two-shot sets `r2d_ar_aql_next_fence(st, kR2dArFenceAcqSys)` before the chained launch. Oneshot 4-rank and 8-rank exact entries pass `ar_chain(a, c.numel)`.[^f-fence]
- Fused MHC host-mailbox gate is unchanged from `eff4f5a8`: `shared_host_mb && my_scratch_host && tail_nbt == 0 && rows * n * 2 <= host_slot_bytes`.[^f-hostmb]
- Three-rank lane: default `nblocks = 4`, `nthreads = 1024`; overlap-1 still clamps `nblocks` to 4. Piece rule unchanged.[^f-lane][^f-pieces]
- Gather-4 pack `nb_local = min(tot16, 72)` block 512; fine and coarse `kOff = {1, 3, 2}` unchanged.[^f-pack][^f-koff]
- AQL code-object load still retries twice under `g_hsa_load_mu`.[^f-aql]
- `world == 3` still forces `pipe_on` off (`g.world != 3`).[^f-span]
- TP8 decode prefetch WGP budget (`a727ff9c`) is a host declare rule: `ar8_nb = clamp(words16 / 1400, 4, 16)`, cap concurrent prefetch so the sum stays `<= 35`. It mirrors `nb_for`. Not a kernel body change.[^f-wgp]
- libgeneric 1024-thread decode joins stay gated on `gcnArchName` `gfx1030`.[^f-deep]

`PRIV=0` on the junction path is a commit-title / comment claim. The junction source has no `PRIV` token. Treat ELF PRIV as unverified.

---

## 5. Build and env/config defaults

`libgfx1030/CMakeLists.txt` still requires `RAD_GPU_TARGETS` to name a gfx103x part or `gfx10-3-generic`. New units: `r2d_attn_mqa_sparse_h256`, `r2d_gdp`, `r2d_nemochonk_elem_bf16`, `r2d_quant_pow2_e4m3`, `r2d_qk_norm_rope`.[^f-cmake]

Root `CMakeLists.txt` project version is `2.14.0` (PR #122). `RAD_ABI_VERSION` is **54** at head; base lock was **53**. Commit `00ed2bfb` added the GLP seam at ABI 52; PR #49's merge of `gfx1030` landed ABI 54.[^f-abi][^c-abi52]

Env / config that turn paths on or off:

| Knob | Head default | Effect |
|---|---|---|
| `RADIANCE_HC_W_CACHE` | on unless starts with `0` | HcWCache |
| `RADIANCE_HC_W_CACHE_HEADROOM_MIB` | **removed** | was optional MiB override; now fixed 128 MiB |
| `RADIANCE_HC_PF_I8` | on unless starts with `0` | HC prefill i8 |
| `RADIANCE_IQR_W_CACHE` | on unless starts with `0` | IQR weight cache |
| `RADIANCE_AR4_PREFILL_Q4` | off unless exactly `1` | Q4 coded 4-rank prefill AR |
| `RADIANCE_AR4_PREFILL_Q6` | off unless exactly `1` | Q6 coded 4-rank prefill AR |
| `R2D_KVR_INT_QK` | 0 | integer QK `sdot8`/`sdot4` |

Skipped as docs/CI/test-only, after a file check: #133, #134, #135. PR #121, #114, #120 and #129 touch no `libgfx1030` file on the first-parent merge diff. PR #120 is the CPU-tail IQ3R host path. PR #122 syncs upstream 2.14.0 and changes `libgeneric`, not a new gfx1030 fatbin unit.

---

## 6. Historical notes from the `eff4f5a8` lock

Still live at `8a2249d1`, cited on the previous lock at `eff4f5a8254144088b8dc09e7aa5e664c522762d`: dpp8 WMMA place-ahead; window WMMA 512; QSA union `(256)` `(4, 8)`; IQR 128-row `(4, 6)`; w2a8 `KU` 8/2; A-tile unshuffle; fused MHC host mailbox; three-rank lane clamp and piece rule; gather `kOff = {1, 3, 2}`; AQL load retry; IQR/HC weight caches default on.

Superseded:

| Previous lock claim | Head state |
|---|---|
| Hy4 MLA sink bounds `HG * 128` / window 512 as the wide path | Wide 8/16-head shapes take `mla_sink_fdot2_h8_kernel` `(128)` (§1.2). Cite base `eff4f5a8254144088b8dc09e7aa5e664c522762d`. |
| `attn_kv_sink` comment 176/168 VGPR and 28/37 KiB as the LDS picture | Head unions `s_k`/`s_x` and runs F16 `v_dot2c` WMMA (§1.3). Old comment remains in the header. |
| `kv_expand_staged` `(512)` as the decode expand path | `M <= 16` aligned expand takes zero-LDS `kv_expand_gemv_kernel` `(256)` (§1.4). |
| `gemm_nt_f32_decode8x8_kernel` `(64)` | Replaced by decode `(128)` / tiled `(256)` / narrow `(32)` (§1.5). |
| IQR gated-m1 default `WPE = 4`, bound `(128)` only | Default `WPE = 8`; bound 128 or 256 by `KW` (§1.7). |
| HcWCache headroom `(256 << 20)` plus optional env override | Fixed `128 MiB`; env var removed (§3). |
| 4-rank iHC junction required `in->host` for the host mailbox | Head drops that requirement (§4). |
| ABI 53 | Head ABI 54 (§5). |

---

## 7. Take / Leave / Import

Targets: **radiance** = main gfx1030 engine (`libgfx1030` at this lock); **hix2** = custom engine.

| Item | Engine | Verdict | Timing | Notes |
|---|---|---|---|---|
| Direct `fdot2` MLA sink `(128)` for heads 8/16 | radiance | **Take** | **Now** | Live at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. Occupancy first. |
| Zero-LDS `kv_expand` GEMV and absorb `uint2` / tiled `fdot2` | radiance | **Take** | **Now** | §1.4. Comment-only VGPR cliff figures stay off the occupancy card. |
| `gemm_nt_bias` `M <= 16` decode `(256)` with pre-chain NT weights | radiance | **Take** | **Now** | Decode DOT helper is bf16→f32 `fmaf`, not packed `fdot2`. |
| `attn_kv_sink` F16 dpp8 WMMA + LDS union | radiance | **Take** | **Now** | §1.3. |
| Native `r2d::mma` accumulate + fragment pre-gather | radiance | **Take** | **Now** | MQA sparse / GDP. |
| `qk_norm_rope` one wave per `(row, head)`, `(128)`, 4 KiB LDS | radiance | **Take** | **Now** | Prefill `M > 1024` stays on libgeneric. |
| i8v NT weight loads, all `MR`, prefetch before chain wait | radiance | **Take** | **Now** | Head state after `bac913be`. |
| IQR gated-m1 `WPE = 8` | radiance | **Take** | **Now** | 128-row `(4, 6)` prefill still live. |
| Fixed 128 MiB HcWCache headroom | radiance | **Take** | **Now** | Env override is Dead. |
| Junction host mailbox, `{1,3,2}` NT stores, JuncSplit | radiance | **Take** | **Now** | Collectives page. |
| Opt-in Q4/Q6 WRES 4-rank prefill AR | radiance | **Take** | **Later** | Default off. Exact path remains the live default. |
| Chained 8-rank acquire-system fence | radiance | **Take** | **Now** | §4. |
| TP8 prefetch WGP cap from `ar8_nb` | radiance | **Take** | **Now** | Host declare, not a kernel. |
| Same kernels as a hix2 drop-in | hix2 | **Leave** | **Now** | hix2 is Zig + KFD AQL. Ideas only, **Import** / **Later**. |
| dpp8 / native `fdot2` decode GEMV / pre-chain weight prefetch | hix2 | **Import** | **Later** | gfx1030 craft. |
| `decode8x8` `(64)` and 256 MiB HcWCache headroom | radiance | **Leave** | **Dead** | Superseded at this lock. Base `eff4f5a8254144088b8dc09e7aa5e664c522762d`. |
| Throughput figures from PR bodies, comments, or commit titles | radiance / hix2 | **Leave** | **Dead** | This lock is occupancy / ISA only. |
| Comment-only VGPR / PRIV / spill figures as compiled facts | radiance / hix2 | **Leave** | **Dead** | No device compile on this lock. |
| Treating gfx1201 radiance-vllm-mxfp4 / radiance-vllm-r9700 Leave rows as this engine | silicon/ | **Leave** | **Now** | Those rows are RDNA4 / gfx1201. GDP's file header naming gfx1201 does not move this lock. |

---

## Sources

Primary sources for this page, cited inline as footnotes. Commit URLs use the full 40-character SHA.

[^c-base]: opengfx1030/radiance commit [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d) (2026-12-28T01:49:12Z) — merge of PR #117; previous wiki lock.
[^c-head]: opengfx1030/radiance commit [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b) (2026-12-30T23:30:42Z) — "Merge pull request #132 from quark-stack/perf/gfx1030-gemma4-qk-norm-rope".
[^cmp]: Compare [`eff4f5a8254144088b8dc09e7aa5e664c522762d...8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/compare/eff4f5a8254144088b8dc09e7aa5e664c522762d...8a2249d1a401a6bc64e847128a8f99cbce9b789b) (156 commits). `libgfx1030` diff: 54 files, +19283 / −1041.
[^ai]: `git log eff4f5a8254144088b8dc09e7aa5e664c522762d..8a2249d1a401a6bc64e847128a8f99cbce9b789b`: no subject or body contains "AI-generated, not human-verified". 9 commits contain `Co-Authored-By: Claude Opus 5.5`; 4 contain `Co-Authored-By: Mistral Vibe`.
[^f-wmma]: `libgfx1030/r2d_common.h` L513-L532 and `libgfx1030/r2d_wmma.h` L65-L77 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_common.h#L513-L532
[^f-gfx12]: `libgfx1030/r2d_gfx12_wmma_emu.h` L29-L85 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gfx12_wmma_emu.h#L29-L85
[^f-mma-raw]: `libgfx1030/r2d_attn_mqa_sparse_h256.hip` L1270-L1278 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`fff3286b4ace6c72fce61c77955c33a74beefb1c`](https://github.com/opengfx1030/radiance/commit/fff3286b4ace6c72fce61c77955c33a74beefb1c).
[^f-hy4]: `libgfx1030/r2d_hy4_wmma.h` L117-L145 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hy4_wmma.h#L117-L145
[^f-mla-fdot2]: `libgfx1030/r2d_mla_sink.hip` L1120-L1154 and L1417-L1421 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`7ea09cbd7da9298ba941f3456ddab06308e76cde`](https://github.com/opengfx1030/radiance/commit/7ea09cbd7da9298ba941f3456ddab06308e76cde). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_sink.hip#L1133-L1154
[^f-mla-gate]: same file L1866-L1881. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_sink.hip#L1866-L1881
[^f-hy4-noshfl]: `git grep` of `ds_bpermute|__shfl` on `r2d_mla_sink.hip`, `r2d_attn_kv_sink_h256.hip`, `r2d_mla_kv_bf16.hip` at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`7f116c6d9ae1137ccdc0b7f1644d7919c69ec808`](https://github.com/opengfx1030/radiance/commit/7f116c6d9ae1137ccdc0b7f1644d7919c69ec808).
[^f-kvsink]: `libgfx1030/r2d_attn_kv_sink_h256.hip` L40-L41, L78, L141-L142, L183-L193, L220-L236, L301-L309 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`ffc7f00bd9685b16171ebe3c3ae7c27abac1b758`](https://github.com/opengfx1030/radiance/commit/ffc7f00bd9685b16171ebe3c3ae7c27abac1b758). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_kv_sink_h256.hip#L183-L193
[^f-kve-gemv]: `libgfx1030/r2d_mla_kv_bf16.hip` L992-L1062 and L1200-L1214 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`48056f19b4d37ee2ba700ba090845c8f6b6127c7`](https://github.com/opengfx1030/radiance/commit/48056f19b4d37ee2ba700ba090845c8f6b6127c7). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L998-L1015
[^f-kvq-gemv]: same file L648-L680 and L1397-L1420; commit [`241aac5c44595b210581487bc663405fad2bb06a`](https://github.com/opengfx1030/radiance/commit/241aac5c44595b210581487bc663405fad2bb06a). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L656-L680
[^f-kva-vec]: same file L791-L822 and L1133-L1153. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L798-L822
[^f-kva-tile]: same file L896-L910 and L1165-L1182. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L900-L910
[^f-kva-fb]: same file L1064-L1067 and L1156-L1163. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L1066
[^f-vgpr-cliff]: same file L1021-L1024; commit [`df0cbfffbb791fceda7bba3015f9d3f3d3bcbd52`](https://github.com/opengfx1030/radiance/commit/df0cbfffbb791fceda7bba3015f9d3f3d3bcbd52). Comment-only VGPR figures.
[^f-mla-kv-old]: same file L339, L363, L641. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_mla_kv_bf16.hip#L339
[^f-ntbias-dec]: `libgfx1030/r2d_gemm_nt_bias.hip` L198-L247 and L325-L340 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_nt_bias.hip#L203-L247
[^f-ntbias-pf]: same file L33-L34, L51-L55, L158. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_nt_bias.hip#L54-L55
[^f-ntf32]: `libgfx1030/r2d_gemm_nt_f32.hip` L27-L32, L125-L136, L254-L256 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. Base `eff4f5a8` still had `gemm_nt_f32_decode8x8_kernel` `(64)`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_nt_f32.hip#L32
[^f-mqa]: `libgfx1030/r2d_attn_mqa_sparse_h256.hip` L64-L65, L361-L366, L1284-L1285 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. `R2D_WAVES(n)` is `amdgpu_waves_per_eu((n),(n))` in `r2d_common.h` L62. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1284-L1285
[^f-gdp]: `libgfx1030/r2d_gdp.hip` L1, L1571, L3370, L3781 and `libgfx1030/CMakeLists.txt` new unit lines at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gdp.hip#L3370
[^f-nemo]: `libgfx1030/r2d_nemochonk_elem_bf16.hip` L492, L1172 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_nemochonk_elem_bf16.hip#L1172
[^f-pow2]: `libgfx1030/r2d_quant_pow2_e4m3.hip` L1-L15, L158, L231 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_quant_pow2_e4m3.hip#L158
[^f-qk]: `libgfx1030/r2d_qk_norm_rope.hip` L40-L42, L76-L82, L167-L176 and `libgfx1030/r2d_rows.cpp` L1961-L1965 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`18624b12d3920d64515b568e53b64695d112cc52`](https://github.com/opengfx1030/radiance/commit/18624b12d3920d64515b568e53b64695d112cc52). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_qk_norm_rope.hip#L76-L82
[^f-iqr]: `libgfx1030/r2d_moe_iqr.hip` L1529-L1533 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_iqr.hip#L1532-L1533
[^f-iqr-m1]: same file L2230-L2233 and L2469-L2474. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_iqr.hip#L2230-L2233
[^c-wpe]: commit [`f748bcad68a2796fded283647858afb36f7992b2`](https://github.com/opengfx1030/radiance/commit/f748bcad68a2796fded283647858afb36f7992b2) raises gated-m1 default `WPE` from 4 to 8. Base file at `eff4f5a8` L2113-L2116 still had `WPE = 4`.
[^f-i8v]: `libgfx1030/r2d_gemm_fp8a8.hip` L944-L946, L966-L974, L1003-L1007, L1108 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_fp8a8.hip#L966-L1007
[^c-i8v-nt]: [`658080f97e3545e87cb0b5f942a37358ae5258de`](https://github.com/opengfx1030/radiance/commit/658080f97e3545e87cb0b5f942a37358ae5258de) gated NT loads on `MR >= 5`; [`bac913be240dfb0f958d61df6c32adc2de5f0e9e`](https://github.com/opengfx1030/radiance/commit/bac913be240dfb0f958d61df6c32adc2de5f0e9e) made NT loads unconditional. Head matches `bac913be`.
[^f-router]: `libgfx1030/r2d_router_scatter.hip` L212, L237-L245, L357, L371-L374 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`ea09d9ed8dd74ef9e852a370f5a4ef770acd8c9e`](https://github.com/opengfx1030/radiance/commit/ea09d9ed8dd74ef9e852a370f5a4ef770acd8c9e). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_router_scatter.hip#L237-L245
[^f-glp]: `libgfx1030/r2d_hc_bf16.hip` L77, L263-L273 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_bf16.hip#L266-L273
[^f-cast]: same file L594-L595; PR #59 merge [`efb05999e93ad0e0b5a24d4def1afd4f61809013`](https://github.com/opengfx1030/radiance/commit/efb05999e93ad0e0b5a24d4def1afd4f61809013).
[^f-g32]: `libgfx1030/r2d_quant_act_fp8.hip` L35, L314-L318 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_quant_act_fp8.hip#L314
[^f-mx]: `libgfx1030/r2d_moe_mxfp4.hip` L186-L190, L787, L1043-L1044 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_moe_mxfp4.hip#L1043-L1044
[^f-win]: `libgfx1030/r2d_attn_paged_window_impl.h` L1386-L1412 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_paged_window_impl.h#L1386-L1402
[^f-qsa]: `libgfx1030/r2d_attn_paged_gqa8.hip` L735-L736 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_paged_gqa8.hip#L735-L736
[^f-w2]: `libgfx1030/r2d_gemm_w2a8_nt.hip` L274 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_w2a8_nt.hip#L274
[^f-unshuffle]: `libgfx1030/r2d_gemm_w4a8_tiled.hip` L230 and `r2d_gemm_w8a8_tiled.hip` L176 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_w4a8_tiled.hip#L230
[^f-hc-hit]: `libgfx1030/r2d_hc_read.hip` L1655, L4284-L4285 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L4284-L4285
[^f-dsum]: same file L3589-L3590 and L4718-L4738. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L4718-L4738
[^f-ihc]: `libgfx1030/r2d_ihc.h` L41 and `r2d_ar_ihc_junction.hip` L208 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_ihc_junction.hip#L208
[^f-intqk]: `libgfx1030/r2d_attn_paged_gqa8.hip` L575-L576 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_attn_paged_gqa8.hip#L575-L576
[^f-hc-env]: `libgfx1030/r2d_hc_read.hip` L1569-L1576 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L1569-L1576
[^f-iqr-env]: `libgfx1030/r2d_gemm_iqr_impl.h` L144-L145 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_gemm_iqr_impl.h#L144-L145
[^c-headroom]: commit [`6afb38abc07db14dd4bf84e78592a658ad4404ab`](https://github.com/opengfx1030/radiance/commit/6afb38abc07db14dd4bf84e78592a658ad4404ab) removes `RADIANCE_HC_W_CACHE_HEADROOM_MIB`. Base `eff4f5a8` `r2d_hc_read.hip` L4271 used `(256ull << 20)`.
[^f-hc-head]: `libgfx1030/r2d_hc_read.hip` L1579 and L4297, L4325 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_hc_read.hip#L1579
[^c-fence]: commit [`bc71ea046c48ca6fa5e614143f1c8ebdfcad374d`](https://github.com/opengfx1030/radiance/commit/bc71ea046c48ca6fa5e614143f1c8ebdfcad374d).
[^f-junc-mb]: `libgfx1030/r2d_ar_entry.hip` L3171-L3173 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`2c9158fc48675ecc77107c419f7d3ba01e5c14aa`](https://github.com/opengfx1030/radiance/commit/2c9158fc48675ecc77107c419f7d3ba01e5c14aa). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_entry.hip#L3171-L3173
[^f-junc-nt]: `libgfx1030/r2d_ar_ihc_junction.hip` L238-L266 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_ihc_junction.hip#L250-L266
[^f-junc-split]: `libgfx1030/r2d_ihc.h` L358 and `r2d_ar_ihc_junction.hip` L311, L494-L505 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`e4a4de11345ded178e960199771fbf5472e16eab`](https://github.com/opengfx1030/radiance/commit/e4a4de11345ded178e960199771fbf5472e16eab). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_ihc_junction.hip#L494-L505
[^f-q4q6]: `libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h` L1103-L1116 and L1187, L1213 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commits [`a717d10037f79a0778e23fe90a3bde31e834a813`](https://github.com/opengfx1030/radiance/commit/a717d10037f79a0778e23fe90a3bde31e834a813) and [`d93c0008a2e0ffc28efca8bae0aa7320a930dc8a`](https://github.com/opengfx1030/radiance/commit/d93c0008a2e0ffc28efca8bae0aa7320a930dc8a). https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_twoshot_4rank_coded_u4.h#L1103-L1116
[^f-fence]: `libgfx1030/r2d_ar_twoshot_Nrank_exact.hip` L338-L346 and `r2d_ar_entry.hip` L1499, L1519 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_twoshot_Nrank_exact.hip#L340-L346
[^f-hostmb]: `libgfx1030/r2d_ar_entry.hip` L2980-L2986 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_entry.hip#L2980-L2982
[^f-lane]: `libgfx1030/r2d_rows.cpp` L2267-L2270 and `r2d_ar_entry.hip` L1555-L1556 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_rows.cpp#L2267-L2270
[^f-pieces]: `libgfx1030/r2d_ar_shards.h` L70-L75 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_shards.h#L70-L75
[^f-pack]: `libgfx1030/r2d_ar_gather_Nrank.hip` L669-L671 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_gather_Nrank.hip#L669-L671
[^f-koff]: same file L375 and L547. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/r2d_ar_gather_Nrank.hip#L375
[^f-aql]: `core/device/aql.cpp` L576-L591 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/core/device/aql.cpp#L590-L591
[^f-span]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L1301 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L1301
[^f-wgp]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L145-L148 and L2099-L2120 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`; commit [`a727ff9c02eaecffe7dfc8d837aa1a786f2c5487`](https://github.com/opengfx1030/radiance/commit/a727ff9c02eaecffe7dfc8d837aa1a786f2c5487). `nb_for` at `r2d_ar_entry.hip` L809-L814. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L2099-L2120
[^f-deep]: `libgeneric/gen_chain.h` L109-L115 and `libgeneric/gen_norm_join_bf16.hip` L484 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgeneric/gen_chain.h#L109-L115
[^f-cmake]: `libgfx1030/CMakeLists.txt` L1-L6 and L124-L127, L180 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/libgfx1030/CMakeLists.txt
[^f-abi]: `abi/rad_abi.h` L23 and root `CMakeLists.txt` L4 at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. Base `eff4f5a8` `RAD_ABI_VERSION` was 53. https://github.com/opengfx1030/radiance/blob/8a2249d1a401a6bc64e847128a8f99cbce9b789b/abi/rad_abi.h#L23
[^c-abi52]: commit [`00ed2bfb87dd9742d320aeec85fde914cc5c44fb`](https://github.com/opengfx1030/radiance/commit/00ed2bfb87dd9742d320aeec85fde914cc5c44fb) "libgfx1030: add unified hc_glp kernel and ABI 52 GLP control-vector seam"; PR #49 merge [`c4b7e9aba492f38d887425d0dcbeff9c64c9826b`](https://github.com/opengfx1030/radiance/commit/c4b7e9aba492f38d887425d0dcbeff9c64c9826b).
