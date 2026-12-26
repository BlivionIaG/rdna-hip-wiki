---
title: "radiance libgfx1030 HIP/ISA lock — PR #73 (6b7e23ab)"
updated: 2026-12-25
sources:
  - https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/compare/178168645452ddf1f09da9a0c6b11f3301d04005...6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/pull/73
  - https://github.com/opengfx1030/radiance/commit/b889c548666243b76e30d486faf1975a0217c7dd
  - https://github.com/opengfx1030/radiance/commit/2a884a4147c0acb56ce76489a623fbea498bbc88
  - https://github.com/opengfx1030/radiance/commit/d5fd26bcfa77caf2a1d2d574c848b3909d1681c4
  - https://github.com/opengfx1030/radiance/commit/9b6b6c628383db06d07873c2f8783a1c77768552
  - https://github.com/opengfx1030/radiance/commit/c54e34714182b58c6264fb2b133b4e945e39aeca
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_args.h
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_hc_read.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_fp8a8.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_common.h
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_iqr_impl.h
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gdn_recurrent_update_k128_v128_bf16_fp32state.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/arch/common/rad_block_moe_q.h
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/device/aql.h
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/device/aql.cpp
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/CMakeLists.txt
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_ar_gather_Nrank.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_ar_wide.h
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_ar_entry.hip
  - https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_rows.cpp
---

# radiance libgfx1030 HIP/ISA lock — PR #73 (`6b7e23ab`)

Date: **2026-12-25**. Silicon lock for [`opengfx1030/radiance`](https://github.com/opengfx1030/radiance) branch `gfx1030`, library `libgfx1030`. Occupancy first. This page quotes no throughput numbers.

Since **24 Dec 2026**, `opengfx1030/radiance` (branch `gfx1030`, `libgfx1030`) is Blivion's main gfx1030 inference engine. [`BlivionIaG/hix2`](https://github.com/BlivionIaG/hix2) is his custom engine. Engine review of hix2 stays on [../../engine/alt-engines/hix2.md](../../engine/alt-engines/hix2.md).

Lock window: base [`178168645452ddf1f09da9a0c6b11f3301d04005`](https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005) (2026-12-23T15:33:39Z) → head [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5) (2026-12-25T14:33:33Z, merge of [PR #73](https://github.com/opengfx1030/radiance/pull/73) from `opengfx1030/perf/gfx1030-qfn-optimizations`).[^c-base][^c-head][^pr-73][^cmp-base-head] Source-checked HIP/ISA delta at those two SHAs; 0 AI-unverified commits.

Companions: [hip-craft.md](hip-craft.md) (launch bounds, DOT, DPP), [../occupancy/vgpr-occupancy.md](../occupancy/vgpr-occupancy.md), [../occupancy/dpp-crosslane-occupancy.md](../occupancy/dpp-crosslane-occupancy.md), [../lds-and-tiles/lds-tiles.md](../lds-and-tiles/lds-tiles.md).

Vocabulary: **Take / Leave / Import**, **Now / Later / Dead**.

---

## 1. Occupancy, VGPR, and launch_bounds

Occupancy first. Head-state launch attributes below are the live lock at `6b7e23aba1f1060acafeb0b2e405a270679629d5`. Commit-title VGPR / waves figures that are **not** printed in source are labelled as such.

### 1.1 `moe_iqr_pf_i8_kernel` (`libgfx1030/r2d_moe_iqr.hip`)

| | Base `178168645452ddf1f09da9a0c6b11f3301d04005` | Head `6b7e23aba1f1060acafeb0b2e405a270679629d5` |
|---|---|---|
| Tile | 64×128×128 | **128×128×128** |
| `__launch_bounds__` | 256 | 256 |
| `waves_per_eu` | `(4, 8)` | **`(4, 6)`** |
| Comment / LDS | 4 blocks/WGP, <=128 VGPR, 25,088 B LDS | `sA[2][32][64]`, `s_tok[128]`, `s_xs[128]`, ~37,888 B LDS |

Head kernel: `__launch_bounds__(256)` and `amdgpu_waves_per_eu(4, 6)`.[^f-moe-iqr-pf] Row mapping splits runs by `>> 7` / `& 127`; the tail is `(T-live+127)>>7`.[^f-moe-iqr-map] `a_hi` is loaded inside the K loop rather than prefetched ahead.[^f-moe-iqr-ahi]

*(Historical)* Commit [`b889c548666243b76e30d486faf1975a0217c7dd`](https://github.com/opengfx1030/radiance/commit/b889c548666243b76e30d486faf1975a0217c7dd) title mentioned <=128 VGPR / 8w/SIMD. That title is superseded by the 128-row `(4, 6)` head state.[^c-b889c548]

### 1.2 `r2d_attn_qsa_union_i8_kernel` (`libgfx1030/r2d_attn_paged_gqa8.hip`)

`__launch_bounds__(256)`, `waves_per_eu(4, 8)` at **both** SHAs.[^f-qsa-union]

Head adds `SPILL_ACC_LDS = (KVB==0 && R_QH==3 && GQ==3)`, overlaying `sK/sV0/sV1` with `sAcc[8][2][16][32]` in a union and spilling `acc[1..2]` to LDS before the epilogue.[^f-qsa-spill] `load_kv` is split into scoped `load_k` / `load_v` inside the loop right before `store_kv`, dropping register prefetch and `off[]`.[^f-qsa-load] PV probabilities switch from `__shfl` to `__builtin_amdgcn_readlane` (lanes `LO_` and `16+LO_`).[^f-qsa-readlane]

Commit [`2a884a4147c0acb56ce76489a623fbea498bbc88`](https://github.com/opengfx1030/radiance/commit/2a884a4147c0acb56ce76489a623fbea498bbc88) reports 6→7 waves/SIMD (155→132 VGPR, 32,768 B LDS).[^c-2a884a41] Commit [`d5fd26bcfa77caf2a1d2d574c848b3909d1681c4`](https://github.com/opengfx1030/radiance/commit/d5fd26bcfa77caf2a1d2d574c848b3909d1681c4) title reports 126 VGPR / 8 waves/SIMD / 4 blocks/WGP — **not printed in source**.[^c-d5fd26bc]

`libgfx1030/r2d_attn_args.h` gates `chain` to `chain != 0 && total_q <= 64`.[^f-attn-args]

### 1.3 `hcf_down_i8_64_kernel` (`libgfx1030/r2d_hc_read.hip`)

New kernel: `__launch_bounds__(128)`, `waves_per_eu(4, 8)`, 64×64 double-buffered tile (2M×2N waves), 17 KiB LDS, 7 blocks/WGP = 7 waves/SIMD, one `lds_barrier()` per `kt`, 16-VGPR half-step overlap.[^f-hcf-down64] Replaces `hcf_down_i8_kernel` and `hcf_down_i8_160_kernel` whenever `lr % 64 == 0`.[^f-hcf-down64-gate]

### 1.4 `hcf_upmix_i8_kernel` (`libgfx1030/r2d_hc_read.hip`)

`__launch_bounds__(256)`, `waves_per_eu(4, 8)`. Preloads `sD[nkt][16][64]` with single-buffered `sW[16][128]`. LDS drops from 28.25 KiB (2 WGs/CU at base) to 25.25 KiB (4 blocks/WGP = 8 waves/SIMD, 20 barriers at head). Adds `HAS_Q` / `HAS_RQ` template flags.[^f-hcf-upmix]

### 1.5 Other occupancy changes

| Kernel / helper | Delta |
|---|---|
| `r2d_attn_decode_i8_fdot2_kernel` | launch bounds `GQA*2*32` → `GQA*QR_WAVES*32`; `waves_per_eu(8, 8)` → `(4, 8)` [^f-attn-decode] |
| new `moe_iqr_dot_kernel` | `waves_per_eu(4, 4)` [^f-moe-iqr-dot] |
| `iqr_tile_kernel` | unions `s_tr` and `s_red` [^f-iqr-tile-union] |
| `gemv_max()` | 8 → **4** [^f-gemv-max] |

### 1.6 Already in base (not net delta)

Already present at base `178168645452ddf1f09da9a0c6b11f3301d04005`, so **not** a PR #73 net change:[^c-base]

- `iqr_pf_dot4_128_kernel`: `(256)`, `(4, 6)`, 128×128×64, K-tile pipelining, gate `M >= 128 && g128 >= 108`
- `slc dlc` P2P store helpers
- `__builtin_nontemporal_load` P2P scratch loads

---

## 2. ISA, DOT builtins, and cross-lane ops

### 2.1 `r2d_sdot4_3op_zero` and i8a8 prefill

New `r2d_sdot4_3op_zero` in `libgfx1030/r2d_common.h`: `asm("v_dot4_i32_i8 %0, %1, %2, 0" ...)`.[^f-sdot4-zero]

Used by new double-buffered i8a8 prefill kernels in `r2d_gemm_fp8a8.hip`:[^f-i8a8-128][^f-i8a8-64]

| Kernel | Bounds | Tile / occupancy (source comment) |
|---|---|---|
| 128×128×64 | `(256)`, `(4, 6)` | 4w/SIMD, 33.75 KB LDS, `kGroupM=4` |
| 64×64×64 | `(128)`, `(4, 8)` | 7w/SIMD, 16.5 KB LDS |

Gate: `M >= 128 && g128 >= 32 && !(g128 > 72 && g128 <= 80 && K <= 1536)`.[^f-i8a8-gate]

### 2.2 IQR trellis decode

IQR trellis decode in `moe_iqr_pf_i8*` switches from `__umul24` + `r2d_sdot4` to `r2d_mad_u24_ss` + `r2d_udot4` (`__builtin_amdgcn_udot4`).[^f-iqr-udot]

### 2.3 Packed `fdot2` operands

`r2d_gdn_chunk_scan.hip` passes packed operands to `cs_fdot2`.[^f-cs-fdot2] `mtp_enter` uses `r2d_hcf::fdot2`.[^f-mtp-fdot2]

### 2.4 Cross-lane ops

`__shfl_xor` / `__shfl` call sites migrate onto `r2d_xor_lane<N>` across `r2d_moe_iqr.hip`, `r2d_gemm_iqr_impl.h`, `r2d_gemm_w2a8_nt.hip`, `r2d_gemm_fp8a8.hip`, `r2d_hc_read.hip`, `r2d_mtp_enter.hip`, `r2d_logits_gemm.hip` (`r2d_wave_sum`), and `r2d_rowtopk_bf16.hip`.[^f-xor-lane]

`r2d_xor_lane<N>` is `__builtin_amdgcn_update_dpp(..., 0x160|N, ...)` for `N<16` and `__builtin_amdgcn_permlanex16` for `N=16`.[^f-xor-lane] No `ds_bpermute_b32` instruction remains in head sources. `__shfl_up` remains in `r2d_gdn_conv_w4_h128_bf16.hip`.[^f-shfl-up]

### 2.5 GDN fused t512

`r2d_gdn_recurrent_update_k128_v128_bf16_fp32state.hip`: new fused `r2d_gdn_conv_recurrent_t512_kernel` (`__launch_bounds__(512)`, 4 threads/row, HK=32), launched when `oq_mode == 2` on grid `(N, H)`.[^f-gdn-t512] Uses `r2d_xor_lane<1/2>` for 4-lane reductions, `<16/8/4>` for squared-sum, `r2d_fwht_wave<128>` once after the token loop. `cv_mode` selects CVT 8/12/16; rejects `mql > 16`.[^f-gdn-cv]

---

## 3. LDS tiles, caches, and KV quant paths

### 3.1 Half-step MMA overlap

Half-step MMA overlap (`mma16` / `dot_half` / `mma_half`) issues the next LDS fragment load between MMA halves in 16/32-row `moe_iqr_pf_i8` and `hcf_upmix_i8`.[^c-head]

### 3.2 Column-stripped MoE down

`arch/common/rad_block_moe_q.h` final form: `kDnStrips = 2`, `kDnStripW = 1280` (superseding intermediate G=4/5 and S=5 commits). Gated on dtype `w4nl64a8i8h`, `n_embd == 2560`, and `rows * k >= 24576`. Below threshold falls back to full-width `moe_gather_inv` reusing `inv_strip`.[^f-dn-strip]

### 3.3 Decoded-weight caches

**IQR cache** (`r2d_gemm_iqr_impl.h`, default on unless `RADIANCE_IQR_W_CACHE=0`): cross-stream `hipDeviceSynchronize` under `inst->mu`, deferred miss insertion until emit succeeds, acquire-loaded done flag.[^f-iqr-cache]

**HC pre-tiled cache** (`r2d_hc_read.hip`, default on unless `RADIANCE_HC_W_CACHE=0`, requires `RADIANCE_HC_PF_I8`): pre-tiled `Wup_q` `[n/128, 4, lr/64, 128, 64]` and `Wdn_q` `[lr/64, HN/64, 64, 64]`, cross-stream `hipDeviceSynchronize` under `inst->mu`.[^f-hc-cache]

### 3.4 KV i8 decode

`r2d_attn_paged_gqa8.hip`: `kMaxQLen = 16` when `G8_GQA==6 && KVB==0` (else 8). `QR_WAVES` = 4 (`q_len > 12`), 3 (`q_len > 8`), else 2.[^f-kv-qlen]

`r2d_attn_decode_h256_gqa6.hip` adds chained `r4dchain` split-KV combine forms.[^c-head]

`r2d_fused_quant_fp8.hip` splits across `grid.y` for `M < 36 && nkb > 1` (1/2/4 waves for `M<=2` / `<=8` / else).[^f-quant-split]

---

## 4. Collectives, P2P, and AQL

### 4.1 AQL fences

`core/device/aql.h` adds `kFenceOverridePeer = 4`.[^f-aql-h] `aql.cpp` suppresses forced system-scope acquire/release on peer launches and exports `rad_aql_set_next_fence`.[^f-aql-cpp] `core/CMakeLists.txt` exports that symbol via `--export-dynamic-symbol`.[^f-cmake-core] `libgfx1030/CMakeLists.txt` is unchanged.[^c-head]

### 4.2 AQL blit chain

`aql_blit.hip` adds `r4dchain_copy1` for unaligned non-link copies, or link copies without `rel_sys` and `bytes <= 1024`, when chaining is enabled.[^f-aql-blit]

### 4.3 Spin / barriers

`r2d_ar_wide.h`: handshake/await loops sleep only once `z >= 8`; explicit release/barrier/acquire fences in `publish` / `await`.[^f-ar-wide]

### 4.4 Peer push order

`r2d_ar_gather_Nrank.hip`: `r2d_ar_gather4_push_kernel` and `r2d_ar_gather4_pack_push_kernel` switch from `rank ^ step` to `kOff[3] = {1, 3, 2}` (`dst_rank = (rank + kOff[i]) & 3`).[^f-koff]

Simultaneous 3-peer interleaved `store_nt` push (commit [`9b6b6c628383db06d07873c2f8783a1c77768552`](https://github.com/opengfx1030/radiance/commit/9b6b6c628383db06d07873c2f8783a1c77768552)) was reverted in [`c54e34714182b58c6264fb2b133b4e945e39aeca`](https://github.com/opengfx1030/radiance/commit/c54e34714182b58c6264fb2b133b4e945e39aeca) due to PCIe root-complex congestion when two lanes' traffic overlapped.[^c-9b6b6c62][^c-c54e3471]

### 4.5 Small messages

`r2d_rad_ar_gather_4rank` drops `in->host &&` so `shared_host_mb` routes small messages even with P2P on: `words16 <= 512` → `nb=1`, `nt=256` if `<=64` else 512; register-kept fast path for `WS==4` when `end - start <= nt`.[^f-gather4-hostmb]

### 4.6 Coarse collective rows

`r2d_rows.cpp` registers `all_gather_pack` and `ar_reduce_scatter` via `r2d_rad_ar_coarse_init` (minimum `numel` 131,072 bytes for world 4 on device memory).[^f-rows-coarse]

---

## 5. Decode-side kernels

| Surface | Head state at `6b7e23aba1f1060acafeb0b2e405a270679629d5` |
|---|---|
| `moe_iqr` | `kDotRows` 2 → 4; `dot_only = T <= 16*top_k`, `low_t = T <= 8*top_k`; hybrid launch routing across uncapped `KW=2,RTB=2`, `(4,4)`-capped `moe_iqr_dot_kernel` (`KW=4,RTB=1` or `KW=1,RTB=4`), and uncapped `KW=1,RTB=4`; constant-address-space-4 scales (`r2d_iqr_cf32`), on-the-fly `perm` activation broadcast, vectorized `off[]` search. [^f-moe-iqr-dot][^f-moe-iqr-route] |
| `moe_w4nl` (`r2d_moe_gemv.hip`) | new `moe_w4nl_gemv_2lpr_kernel` (2 lanes/row, `slc` nontemporal weight/scale loads, f16 activations in dynamic LDS, 16-byte alignment gate, `ROWS=1/2/4` tiers). [^f-w4nl-2lpr] |
| `logits_gemm` | WMMA `MIN_M` 9 → 7, inner unroll 1, `KG=1` for `MT==1 && TB==0`, nontemporal code loads for `TB==0`, chained form. [^f-logits] |
| `hcf_*_dec1` | split when `lr == 320 && rows <= 16`: `hcf_dsum_dec1` `(128)`, `hcf_up_dec1` `(128)` staging `Dd` in `sDd[MR*320]` with nontemporal `dwordx4` loads + DPP `hcf_qperm`, `hcf_mix_quant_dec1` `(32)`; `hcf_down_dec1` switched from nontemporal to plain loads. [^f-hcf-dec1] |
| `router_gemm_scatter` | `rg_m16_group` covers `MT <= 16`, plain `int4` loads (`rg_load_i4`). [^f-router] |
| `mtp_enter` | new `mtf_gemv_fused_fdot2_kernel<4,4>` (`<<<(n/4, rows), 128>>>`, zero LDS, DPP xor 1/2/4/8 + `r2d_xor_lane<16>`, gated on `fused_norm && hc==4 && rows<=2 && n==2560`). [^f-mtp-fused] |

---

## 6. Build and env/config defaults

- `core/CMakeLists.txt` exports `rad_aql_set_next_fence`. `libgfx1030/CMakeLists.txt` unchanged.[^f-cmake-core][^c-head]
- Env flags default **ON** (disable with `0`): `RADIANCE_IQR_W_CACHE`, `RADIANCE_HC_W_CACHE`, `RADIANCE_HC_PF_I8`, `RADIANCE_SP_HC`.[^f-iqr-cache][^f-hc-cache][^f-sp-hc]

---

## 7. Take / Leave / Import

Targets: **radiance** = main gfx1030 engine (`libgfx1030` at this lock); **hix2** = custom engine.

| Item | Engine | Verdict | Timing | Notes |
|---|---|---|---|---|
| Occupancy-first launch bounds / `waves_per_eu` on IQR 128-row `(4, 6)`, QSA union `(4, 8)`, HC down-64 `(4, 8)`, upmix `(4, 8)` | radiance | **Take** | **Now** | Live at `6b7e23aba1f1060acafeb0b2e405a270679629d5`. Occupancy first. |
| Same occupancy attributes as a later hix2 audit seed | hix2 | **Import** | **Later** | Ideas only; hix2 is Zig + KFD AQL, not a `libgfx1030` drop-in. |
| `r2d_xor_lane` DPP / `permlanex16` in place of `__shfl` / `ds_bpermute_b32` | radiance | **Take** | **Now** | Head sources have no `ds_bpermute_b32`. |
| DPP xor / `permlanex16` butterfly | hix2 | **Import** | **Later** | gfx1030 cross-lane craft; re-audit against hix2's own ISA gate. |
| `r2d_sdot4_3op_zero` + i8a8 128/64 prefill tiles | radiance | **Take** | **Now** | Gate as in §2.1. |
| 3-op zero-init `v_dot4_i32_i8` | hix2 | **Import** | **Later** | DOT atom only. |
| IQR / HC decoded-weight caches, default ON | radiance | **Take** | **Now** | Disable with `=0`. Cross-stream sync under `inst->mu`. |
| Column-stripped MoE down `kDnStrips=2`, `kDnStripW=1280` | radiance | **Take** | **Now** | Threshold `rows * k >= 24576`; below that, full-width `moe_gather_inv`. |
| AQL `kFenceOverridePeer` + `rad_aql_set_next_fence` | radiance | **Take** | **Now** | HIP/AQL runtime of radiance. |
| HIP AQL fence export as a hix2 runtime change | hix2 | **Leave** | **Now** | hix2 drives `/dev/kfd` AQL directly. |
| Peer push order `kOff = {1, 3, 2}` | radiance | **Take** | **Now** | Replaces `rank ^ step`. |
| Simultaneous 3-peer interleaved `store_nt` push | radiance | **Leave** | **Dead** | Reverted in `c54e34714182b58c6264fb2b133b4e945e39aeca` (PCIe root-complex congestion). |
| Same 3-peer interleaved push | hix2 | **Leave** | **Dead** | Same congestion class on 4× V620 PCIe. |
| Commit-title occupancy (`b889c548` <=128 VGPR / 8w/SIMD; `d5fd26bc` 126 VGPR / 8 waves/SIMD) | radiance | **Leave** | **Dead** | Head source is the 128-row `(4, 6)` IQR state; `d5fd26bc` figures are not printed in source. |
| Base-already-present `iqr_pf_dot4_128`, `slc dlc` P2P stores, nontemporal P2P scratch loads | radiance | **Leave** | **Now** | Not a PR #73 net delta. |
| Throughput figures from the PR body or commit titles | radiance / hix2 | **Leave** | **Dead** | This lock is occupancy / ISA only. |
| Treating gfx1201 radiance-vllm-mxfp4 / radiance-vllm-r9700 Leave rows as this engine | silicon/ | **Leave** | **Now** | Those rows are RDNA4 / gfx1201. They are not superseded by this page. |

No existing page in `silicon/` carried an older **opengfx1030/radiance Leave** row. The radiance Leave / clamp notes already in `silicon/` are the gfx1201 projects (`ggz14/radiance-vllm-mxfp4` @ `22c69cd`, `drwolfen/radiance-vllm-r9700`) and stay as written.

---

## Sources

Primary sources for this page, cited inline as footnotes. Commit URLs use the full 40-character SHA.

[^c-base]: opengfx1030/radiance commit [`178168645452ddf1f09da9a0c6b11f3301d04005`](https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005) (2026-12-23T15:33:39Z) — merge of PR #62; PR #73 base.
[^c-head]: opengfx1030/radiance commit [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5) (2026-12-25T14:33:33Z) — "Merge pull request #73 from opengfx1030/perf/gfx1030-qfn-optimizations". Parents `178168645452ddf1f09da9a0c6b11f3301d04005` and `1e46ed198dc84f106708f476f85a08cbc81a4f89`.
[^pr-73]: opengfx1030/radiance PR [#73](https://github.com/opengfx1030/radiance/pull/73) — merged 2026-12-25T14:33:34Z; merge commit `6b7e23aba1f1060acafeb0b2e405a270679629d5`.
[^cmp-base-head]: Compare [`178168645452ddf1f09da9a0c6b11f3301d04005...6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/compare/178168645452ddf1f09da9a0c6b11f3301d04005...6b7e23aba1f1060acafeb0b2e405a270679629d5).
[^c-b889c548]: opengfx1030/radiance commit [`b889c548666243b76e30d486faf1975a0217c7dd`](https://github.com/opengfx1030/radiance/commit/b889c548666243b76e30d486faf1975a0217c7dd) (2026-12-18T07:39:09Z) — title occupancy claim superseded by the head 128-row `(4, 6)` state.
[^c-2a884a41]: opengfx1030/radiance commit [`2a884a4147c0acb56ce76489a623fbea498bbc88`](https://github.com/opengfx1030/radiance/commit/2a884a4147c0acb56ce76489a623fbea498bbc88) (2026-12-18T14:21:28Z) — reports 6→7 waves/SIMD (155→132 VGPR, 32,768 B LDS) on `r2d_attn_qsa_union_i8_kernel<3,6,0>`.
[^c-d5fd26bc]: opengfx1030/radiance commit [`d5fd26bcfa77caf2a1d2d574c848b3909d1681c4`](https://github.com/opengfx1030/radiance/commit/d5fd26bcfa77caf2a1d2d574c848b3909d1681c4) (2026-12-18T15:28:18Z) — title reports 126 VGPR / 8 waves/SIMD / 4 blocks/WGP; not printed in source.
[^c-9b6b6c62]: opengfx1030/radiance commit [`9b6b6c628383db06d07873c2f8783a1c77768552`](https://github.com/opengfx1030/radiance/commit/9b6b6c628383db06d07873c2f8783a1c77768552) (2026-12-18T13:40:31Z) — simultaneous 3-peer interleaved `all_gather_pack` push.
[^c-c54e3471]: opengfx1030/radiance commit [`c54e34714182b58c6264fb2b133b4e945e39aeca`](https://github.com/opengfx1030/radiance/commit/c54e34714182b58c6264fb2b133b4e945e39aeca) (2026-12-18T14:06:45Z) — revert of the 3-peer interleaved push.
[^f-moe-iqr-pf]: `libgfx1030/r2d_moe_iqr.hip` L1423-L1429 and L1483-L1487 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`moe_iqr_pf_i8_kernel`, 128×128×128, `(256)`, `(4, 6)`, `sA[2][32][64]`, `s_tok[128]`, `s_xs[128]`, ~37,888 B LDS). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip#L1423-L1487
[^f-moe-iqr-map]: `libgfx1030/r2d_moe_iqr.hip` L731-L741 and L796-L828 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`>> 7` / `& 127`, tail `(T-live+127)>>7`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip#L731-L828
[^f-moe-iqr-ahi]: `libgfx1030/r2d_moe_iqr.hip` L1573-L1577 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`a_hi` loaded inside the K loop). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip#L1573-L1577
[^f-qsa-union]: `libgfx1030/r2d_attn_paged_gqa8.hip` L726-L729 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`r2d_attn_qsa_union_i8_kernel`, `(256)`, `(4, 8)`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip#L726-L729
[^f-qsa-spill]: `libgfx1030/r2d_attn_paged_gqa8.hip` L737-L745 and L1111-L1116 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`SPILL_ACC_LDS`, union, spill `acc[1..2]`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip#L737-L745
[^f-qsa-load]: `libgfx1030/r2d_attn_paged_gqa8.hip` L832-L842 and L1103-L1104 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`load_k` / `load_v`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip#L832-L842
[^f-qsa-readlane]: `libgfx1030/r2d_attn_paged_gqa8.hip` L1075-L1076 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`__builtin_amdgcn_readlane` lanes `LO_` and `16+LO_`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip#L1075-L1076
[^f-attn-args]: `libgfx1030/r2d_attn_args.h` L163 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`chain != 0 && total_q <= 64`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_args.h#L163
[^f-hcf-down64]: `libgfx1030/r2d_hc_read.hip` L2036-L2040 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`hcf_down_i8_64_kernel`, `(128)`, `(4, 8)`, 17 KiB LDS, 7 blocks/WGP). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_hc_read.hip#L2036-L2040
[^f-hcf-down64-gate]: `libgfx1030/r2d_hc_read.hip` L4106-L4108 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`lr % 64 == 0` launches `hcf_down_i8_64_kernel`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_hc_read.hip#L4106-L4108
[^f-hcf-upmix]: `libgfx1030/r2d_hc_read.hip` L2378-L2392 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`hcf_upmix_i8_kernel`, `(256)`, `(4, 8)`, `sD[nkt][16][64]`, `sW[16][128]`, 25.25 KiB, `HAS_Q`/`HAS_RQ`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_hc_read.hip#L2378-L2392
[^f-attn-decode]: `libgfx1030/r2d_attn_paged_gqa8.hip` L1778-L1780 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`__launch_bounds__(GQA * QR_WAVES * 32)`, `waves_per_eu(4, 8)`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip#L1778-L1780
[^f-moe-iqr-dot]: `libgfx1030/r2d_moe_iqr.hip` L153 and L693-L696 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`kDotRows = 4`, `moe_iqr_dot_kernel` `waves_per_eu(4, 4)`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip#L693-L696
[^f-iqr-tile-union]: `libgfx1030/r2d_gemm_iqr_impl.h` L573-L576 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`iqr_tile_kernel` union of trellis tile and reduce scratch). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_iqr_impl.h#L573-L576
[^f-gemv-max]: `libgfx1030/r2d_gemm_iqr_impl.h` L1666 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`gemv_max()` returns 4). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_iqr_impl.h#L1666
[^f-sdot4-zero]: `libgfx1030/r2d_common.h` L401-L405 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`r2d_sdot4_3op_zero`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_common.h#L401-L405
[^f-i8a8-128]: `libgfx1030/r2d_gemm_fp8a8.hip` L1641-L1658 and L1746 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (128×128×64, `(256)`, `(4, 6)`, `kGroupM=4`, `r2d_sdot4_3op_zero`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_fp8a8.hip#L1641-L1658
[^f-i8a8-64]: `libgfx1030/r2d_gemm_fp8a8.hip` L1887-L1890 and L1989 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (64×64×64, `(128)`, `(4, 8)`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_fp8a8.hip#L1887-L1890
[^f-i8a8-gate]: `libgfx1030/r2d_gemm_fp8a8.hip` L2295-L2296 at `6b7e23aba1f1060acafeb0b2e405a270679629d5`. https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_fp8a8.hip#L2295-L2296
[^f-iqr-udot]: `libgfx1030/r2d_moe_iqr.hip` L1599-L1600 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`r2d_mad_u24_ss` + `r2d_udot4`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip#L1599-L1600
[^f-cs-fdot2]: `libgfx1030/r2d_gdn_chunk_scan.hip` L40 and packed `cs_fdot2` call sites at `6b7e23aba1f1060acafeb0b2e405a270679629d5`. https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gdn_chunk_scan.hip#L40
[^f-mtp-fdot2]: `libgfx1030/r2d_mtp_enter.hip` L336 and L390 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`r2d_hcf::fdot2`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_mtp_enter.hip#L336
[^f-xor-lane]: `libgfx1030/r2d_common.h` L146-L158 and L189 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`r2d_xor_lane`, `r2d_wave_sum`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_common.h#L146-L158
[^f-shfl-up]: `libgfx1030/r2d_gdn_conv_w4_h128_bf16.hip` L147 and L190 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`__shfl_up` remains). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gdn_conv_w4_h128_bf16.hip#L147
[^f-gdn-t512]: `libgfx1030/r2d_gdn_recurrent_update_k128_v128_bf16_fp32state.hip` L870-L872, L1290-L1292, L1525-L1531 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`t512`, `(512)`, `oq_mode == 2`, grid `(N, H)`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gdn_recurrent_update_k128_v128_bf16_fp32state.hip#L1290-L1292
[^f-gdn-cv]: `libgfx1030/r2d_gdn_recurrent_update_k128_v128_bf16_fp32state.hip` L1218-L1220, L1258, L1539-L1540, L1796-L1797 at `6b7e23aba1f1060acafeb0b2e405a270679629d5`. https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gdn_recurrent_update_k128_v128_bf16_fp32state.hip#L1796-L1797
[^f-dn-strip]: `arch/common/rad_block_moe_q.h` L527-L528, L2133, L2860 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`kDnStrips = 2`, `kDnStripW = 1280`, `w4nl64a8i8h`, `rows * k >= 24576`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/arch/common/rad_block_moe_q.h#L527-L528
[^f-iqr-cache]: `libgfx1030/r2d_gemm_iqr_impl.h` L105-L107, L122-L187 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`RADIANCE_IQR_W_CACHE` default on, `hipDeviceSynchronize` under `inst->mu`, deferred insert). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_gemm_iqr_impl.h#L105-L187
[^f-hc-cache]: `libgfx1030/r2d_hc_read.hip` L1516-L1523, L1568-L1569, L3997 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`RADIANCE_HC_PF_I8` / `RADIANCE_HC_W_CACHE` default on, pre-tiled layouts, cross-stream sync). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_hc_read.hip#L1516-L1569
[^f-kv-qlen]: `libgfx1030/r2d_attn_paged_gqa8.hip` L1790 and L1800-L1845 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`kMaxQLen`, `QR_WAVES` 4/3/2). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_attn_paged_gqa8.hip#L1790
[^f-quant-split]: `libgfx1030/r2d_fused_quant_fp8.hip` L916-L918 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`M < 36 && nkb > 1`, waves 1/2/4). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_fused_quant_fp8.hip#L916-L918
[^f-aql-h]: `core/device/aql.h` L72-L74 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`kFenceOverridePeer = 4`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/device/aql.h#L72-L74
[^f-aql-cpp]: `core/device/aql.cpp` L6251-L6253 and L6334 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (peer fence override, `rad_aql_set_next_fence`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/device/aql.cpp#L6251-L6253
[^f-cmake-core]: `core/CMakeLists.txt` L122-L125 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`--export-dynamic-symbol` includes `rad_aql_set_next_fence`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/CMakeLists.txt#L122-L125
[^f-aql-blit]: `core/device/aql_blit.hip` L111 and L334-L335 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`r4dchain_copy1`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/core/device/aql_blit.hip#L334-L335
[^f-ar-wide]: `libgfx1030/r2d_ar_wide.h` L128, L141-L149, L241 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`z >= 8` sleep; publish fences). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_ar_wide.h#L128
[^f-koff]: `libgfx1030/r2d_ar_gather_Nrank.hip` L375-L377 and L547-L549 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`kOff[3] = {1, 3, 2}`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_ar_gather_Nrank.hip#L375-L377
[^f-gather4-hostmb]: `libgfx1030/r2d_ar_entry.hip` L1000-L1008 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`shared_host_mb` without requiring `in->host`; `words16 <= 512` → `nb=1`, `nt=256/512`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_ar_entry.hip#L1000-L1008
[^f-rows-coarse]: `libgfx1030/r2d_rows.cpp` L5166-L5200 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`all_gather_pack` / `ar_reduce_scatter` via `r2d_rad_ar_coarse_init`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_rows.cpp#L5166-L5200
[^f-moe-iqr-route]: `libgfx1030/r2d_moe_iqr.hip` L1846-L1849 and L1982-L1983 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`dot_only` / `low_t` and hybrid `KW`/`RTB` routing). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_iqr.hip#L1846-L1983
[^f-w4nl-2lpr]: `libgfx1030/r2d_moe_gemv.hip` L584-L587, L807-L809, L907, L971-L994 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`moe_w4nl_gemv_2lpr_kernel`, `ROWS=1/2/4`, 16-byte alignment). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_moe_gemv.hip#L807-L809
[^f-logits]: `libgfx1030/r2d_logits_gemm.hip` L311, L370, L425, L489-L490 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`MIN_M = 7`, `KG` for `MT==1 && TB==0`, unroll 1, nontemporal loads). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_logits_gemm.hip#L489-L490
[^f-hcf-dec1]: `libgfx1030/r2d_hc_read.hip` L3526-L3527, L3561-L3562, L3576, L3692-L3693, L4353-L4364 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (dec1 split at `lr == 320 && rows <= 16`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_hc_read.hip#L4353-L4364
[^f-router]: `libgfx1030/r2d_router_gemm_scatter.hip` L197, L202, L350-L352 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`rg_load_i4`, `rg_m16_group` `MT <= 16`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_router_gemm_scatter.hip#L350-L352
[^f-mtp-fused]: `libgfx1030/r2d_mtp_enter.hip` L426-L428 and L1340-L1342 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`mtf_gemv_fused_fdot2_kernel<4,4>`, gate `fused_norm && hc==4 && rows<=2 && n==2560`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/libgfx1030/r2d_mtp_enter.hip#L1340-L1342
[^f-sp-hc]: `arch/qwen4exp_fp8/qwen4exp_fp8.cpp` L344-L346 at `6b7e23aba1f1060acafeb0b2e405a270679629d5` (`RADIANCE_SP_HC` default on unless `0`). https://github.com/opengfx1030/radiance/blob/6b7e23aba1f1060acafeb0b2e405a270679629d5/arch/qwen4exp_fp8/qwen4exp_fp8.cpp#L344-L346
