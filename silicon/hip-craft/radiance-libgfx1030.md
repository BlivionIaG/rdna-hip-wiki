---
title: "radiance libgfx1030 HIP/ISA lock — tip f8255c35 (#136)"
updated: 2026-12-31
sources:
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/compare/8a2249d1a401a6bc64e847128a8f99cbce9b789b...f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gdp.hip
  - https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/abi/rad_abi.h
---

# radiance libgfx1030 HIP/ISA lock — tip `f8255c35` (#136)

Date: **2026-12-31**. Silicon lock for [`opengfx1030/radiance`](https://github.com/opengfx1030/radiance) branch `gfx1030`, library `libgfx1030`. Occupancy first. This page quotes no throughput numbers.

Since **24 Dec 2026**, `opengfx1030/radiance` (branch `gfx1030`, `libgfx1030`) is Blivion's main gfx1030 inference engine. [`BlivionIaG/hix2`](https://github.com/BlivionIaG/hix2) is his custom engine. Engine review of hix2 stays on [../../engine/alt-engines/hix2.md](../../engine/alt-engines/hix2.md).

Lock window: base [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b) (2026-12-30T23:30:42Z, merge of PR #132, the previous lock) → head [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3) (2026-12-31T16:07:07Z, merge of PR #136).[^c-base][^c-head][^cmp] Range: 117 commits, 1 first-parent PR merge. Every commit in the range was checked. Source-checked HIP/ISA delta. **0** commits marked "AI-generated, not human-verified".[^ai]

Companions (same lock): [../../kernels/attention/radiance-window-rel-qsa.md](../../kernels/attention/radiance-window-rel-qsa.md), [../../kernels/gemm-moe/radiance-iqr-w2a8.md](../../kernels/gemm-moe/radiance-iqr-w2a8.md), [../../kernels/quant/radiance-w4a8-w8a8-act.md](../../kernels/quant/radiance-w4a8-w8a8-act.md), [../../kernels/linear-attn/radiance-gdp-chunk.md](../../kernels/linear-attn/radiance-gdp-chunk.md), [../interconnect/radiance-collectives.md](../interconnect/radiance-collectives.md). Prior lock: this page at `8a2249d1` (wiki PR #97, merge `59bfcabb`).

Vocabulary: **Take / Leave / Import**, **Now / Later / Dead**.

No device compile was run for this lock. VGPR, spill and PRIV figures that appear only in source comments or commit bodies are labelled comment-only. LDS sizes below are computed from the declared `__shared__` arrays, or taken from a `static_assert` bound.

---

## 1. Occupancy, VGPR, and launch_bounds

Occupancy first. Head-state launch attributes below are the live lock at `f8255c35f421ccabff3495c5b07a484db2c124e3`.

### 1.1 `mqa_attn_sparse_h256` heads ≤ 4 (PRs in #136)

Host now selects a 4-head kernel when `heads <= 4`. Bound stays `kThreads` = 128 (4 waves).[^f-mqa-gate]

| Kernel | Bound | LDS | Inner loop |
|---|---|---|---|
| `mqa_sparse_h256_fp8_h4_kernel` | 128 | union `MqaSh`: `o[4][4][256]` floats = 16,384 B, overlaying a 512 B E4M3→f16 LUT and the `m`/`l` merge tables | `mqa_fdot2` = `__builtin_amdgcn_fdot2` on QK and PV[^f-mqa-fp8] |
| `mqa_sparse_h256_bf16_h4_kernel` | 128 | `sh_o[4][4][256]` + `sh_m[4][4]` + `sh_l[4][4]` = 16,512 B | same 4-wave KV loop, no E4M3 LUT[^f-mqa-bf16] |
| `mqa_sparse_h256_kernel` | 128, `R2D_WAVES(H8 ? 6 : 5)` | FP8 `s_k[32 * kD]` + `s_vt[16 * 512]` still live | heads > 4[^f-mqa-wide] |

Comment-only on the fp8 h4 merge: "16,384 B total → 4 WGs/CU vs 3". The 16,384 B figure matches the union's `o` array. The WG/CU claim is comment-only.

*(Historical, `8a2249d1`)* The previous lock listed only `mqa_sparse_h256_kernel` `(128)` with waves `(6,6)` / `(5,5)`.

Reverted, not live: `f18a888f1a` (W28B) and `01bae53e96` (W29A) shrank the fp8 h4 LDS; `8c6fc6b664` reverted that shrink. Head is the later union in `85fc9da67c`.[^c-mqa-rev]

### 1.2 `dsa_token_score` heads=4, n=128

New kernels, all `__launch_bounds__(128)` except the 1lpk form, which is `__launch_bounds__(128, (QT <= 4) ? 4 : 3)`. Inner product is `nc_fdot2` = `__builtin_amdgcn_fdot2`. The 2D prefill kernel packs LUT pairs with `ds_read_u16` + `ds_read_u16_d16_hi`.[^f-dsa]

| Shape | Kernel | Bound | Declared LDS |
|---|---|---|---|
| `h==4 && n==128 && rows>=16` | `dsa_token_score_h4_n128_2d_kernel` QT=8 | 128 | `sh_q[8][4][64]` + `sh_cf` + `sh_lut[256]` + seq tables = 8,904 B |
| `rows>=5` | `dec2d<8,2>` | 128 | same `sh_q` / `sh_cf` / `sh_lut` / seq tables as the 2D kernel, QT=8 |
| `rows>=2` | `dec2d<4,2>` | 128 | QT=4 |
| `rows==1` | `1lpk<1>` | `(128, 4)` | `sh_q` + `sh_k[4][32][17]` + scales |
| other `(h, n)` | `dsa_token_score_kernel` | 128 | `coeffs[64]` + `sh_e4m3[256]` + dynamic `heads * n` |

`dsa_token_select` stays `kSelThreads` 256. Split-K 12-bit decode uses `dsa_sel_split_p1_hist12` … `p4_finalize`. Prefill uses `dsa_token_select_prefill12_kernel`.[^f-dsa-sel]

Comment-only: 1lpk comment "zero wave shuffles"; 2D comment "~2.5x vs 1lpk<8>". Those multipliers are not lock facts.

### 1.3 Native F32 `gdp_chunk` scans

Split `gdp_chunk` still launches `r2d_gdp_prep_kernel` `(256)` `waves_per_eu(8, 12)`. Prep LDS is `PrepSmem`, `static_assert(sizeof(PrepSmem) <= 28672)`.[^f-gdp-prep]

Scan dispatch at head, when scratch is large enough:[^f-gdp-scan]

| Gate | Kernel | Bound | LDS bound |
|---|---|---|---|
| `N*H <= 12` and `V % 4 == 0` | `r2d_gdp_scan_f32_v4_256_kernel` | 256 | `ScanSmemF32V4<HN> <= 32768` |
| else `N*H <= 24` and `V % 8 == 0` | `r2d_gdp_scan_f32_v8_256_kernel` | 256 | `ScanSmemF32V8<HN> <= 65536` |
| else | `r2d_gdp_scan_kernel` | 256 | `ScanSmem<HN> <= 65536` |

The v4/v8 bodies are native F32 (`float2` state, f32 LDS tiles). `r2d_gdp_scan_kernel` still includes `r2d_gdp_wmma.h`. The file header still says the split scan applies Tw and Pt on WMMA; that sentence is stale against the v4/v8 launch path.

`r2d_gdp_scan_v16_kernel` `(256)` `R2D_WAVES(4)` and `r2d_gdp_scan_v32_16w_kernel` `(512)` `R2D_WAVES(4)` remain in the file and are not launched at head.[^f-gdp-dead]

*(Historical, `8a2249d1`)* Split scan launched `r2d_gdp_scan_v16_kernel` with `R2D_WAVES(HN >= 3 ? 6 : 4)` and `r2d_gdp_scan_v32_16w_kernel`. Head `scan_v16` is `R2D_WAVES(4)` only, after `ba542804fd`.[^c-gdp-v16]

`r2d_gdp_anchor_v64_kernel` is `(THR)` with `waves_per_eu((THR == 256 && HN == 3) ? 8 : 4, 12)`.[^f-gdp-anchor]

Comment-only: prep rewrite "V=100"; v4 comment "96-WG x 256T". No compile was run.

Detail: [radiance GDP chunk](../../kernels/linear-attn/radiance-gdp-chunk.md).

### 1.4 MXFP4 MoE decode and prefill

Decode and prefill at `8a2249d1` were both `(128)` (`mx_moe_decode_kernel`, `mx_moe_prefill_fdot2_kernel`). Head keeps those names as fallbacks and adds shape-specific kernels.[^f-mx-base]

Decode (`T <= 4 * n_expert && T <= 512 && n_expert <= 512`):

| Gate | Kernel | Bound | DOT |
|---|---|---|---|
| `K==768` | `mx_moe_decode_k768_kernel` | 128 | `mx_fdot2` (`__builtin_amdgcn_fdot2`); LDS `sh_e4m3_h[256]` = 512 B plus small tables[^f-mx-k768] |
| fused relu2 fp8, `K==768`, `N<=1024`, `a_group==32`, `N%64==0` | `mx_moe_decode_k768_ldsa_r2_256_kernel` | 256 | `mx_fdot2`; `sh_a[2][384]` = 3,072 B[^f-mx-ldsa256] |
| same, `N%64 != 0` | `mx_moe_decode_k768_ldsa_kernel` | 128 | `mx_fdot2`; `sh_a[4][384]` = 6,144 B[^f-mx-ldsa] |
| `N<2048`, `K%1024==0`, `K>=2048`, `T>=160` | `mx_moe_decode_n768_k4096_kernel` | 256 | `mx_fdot2`; `sh_a[4][512]` = 8,192 B[^f-mx-n768] |
| `N<2048`, `a_group==32`, `K==1024` | `mx_moe_decode_k1024_kernel<..., 256>` | 256 | `mx_fdot2`[^f-mx-k1024] |
| `N<2048`, `a_group==32`, other K | `mx_moe_decode_kernel<2, 32, true, 256>` | 256 | `mx_fdot2`[^f-mx-dec] |
| `N<2048`, `a_group==128` | `mx_moe_decode_kernel<2, 128, true, 128>` | 128 | `mx_fdot2` |
| `N>=2048` | `mx_moe_decode_kernel<4, AG>` | 128 | `mx_fdot2` |

Prefill (`N >= 128`):

| Gate | Kernel | Bound | DOT / LDS |
|---|---|---|---|
| `N∈[768,1024]`, `K<=1024`, `T>=2048`, scratch fits, `K%64==0` | prequant `(256)` then `mx_moe_prefill_idot4_v9d_...` | 256, `waves_per_eu(4, 8)` | `r2d_sdot4` / `r2d_sdot4_3op_zero` (`v_dot4c` / `v_dot4_i32_i8`). `sh_a` 8,192 B + `sh_w` 16,384 B[^f-mx-v9d] |
| same shape, no scratch | `..._v9b_...` | 256 | `r2d_sdot4`[^f-mx-v9b] |
| `T>=2048` and (`N>=2048` or `N>=768 && K<=1024`) | `v7_bn256_bk32` | 256 | `mx_fdot2`; `sh_a[16*32]` + `sh_w[16*256]` = 18,432 B[^f-mx-v7] |
| `N>=256` and (`T>=4096` or `N>=2048 && T>=2048`) | `v6_bn256` | 256 | `mx_fdot2`[^f-mx-v6] |
| else `N>=128` | `v5` BM=32 BN=128 | 256 | `mx_fdot2`[^f-mx-v5] |
| `N<128` | `v2` | `BM==64 ? 256 : 128` (launch uses 128) | `mx_fdot2`[^f-mx-v2] |

`a_group` remains 32 or 128. `n_expert` may be up to 512.[^f-mx-gate]

Comment-only: v9d "V<=120"; k768 "<=128 VGPRs"; ldsa_r2 "V=80, 12 w/SIMD, LDS=3428B"; v7 "~19.8 KiB LDS → 3 WGs/WGP". Declared v7 A/W tiles are 18,432 B before the E4M3 LUT.

Detail: GEMM/MoE and quant companions.

### 1.5 Other occupancy deltas

| Kernel | Bound | Notes |
|---|---|---|
| `gemm_nt_f32_tiled32_bf16_kernel` | `(512, 2)` | New. Host: bf16 weights, `M>=32`, `N>=32`, `K%8==0`, 16-byte aligned. Double-buffered `sx[2][32][128]` + `sw[2][32][128]` = 32,768 B. Still `fmaf` + `r2d_wave_sum`.[^f-ntf32] |
| `r2d_gemm_i8a8_pf_dot4_64_kernel` | 128 | Host now also takes this 64×128 tile when `g128 < 56 && M >= 256`.[^f-i8a8] |
| `r2d_gemm_i8v_kernel` | 512 | `i8v_sk`: `tiles>=192 && N*K<4500000 && nu%2==0 && nu>=6` → SK 2; large `N*K>=4500000` with `tiles>=256 && nu>=12` → `I8V_WAVES`; `nu>=12` → 384 else 192.[^f-i8v] |
| `router_sigmoid_gemv_scatter_kernel` | 256 | `M<=8`, `K>=256`, `K%256==0`: `grid.y=1`, BM 1 / 4 / 8 for `M==1` / `M<=4` / else.[^f-router] |
| fused 4-rank AR+norm / wres | `r2d_act_threads` or 256/512 | See §4. |

`gemm_nt_f32` decode `(128)` and tiled `(256)` from the previous lock remain. Comment-only on tiled32: "VGPR <= 128, SCR = 0".

### 1.6 Still live from `8a2249d1`

MLA `fdot2` sink `(128)`; zero-LDS `kv_expand` GEMV `(256)`; `attn_kv_sink` F16 dpp8 + LDS union; `qk_norm_rope` `(128)`; IQR 128-row `(4, 6)` and gated-m1 `WPE=8`; i8v NT loads; window scalar `(256)` / WMMA `(512)`; QSA union `(256)` `(4, 8)`; HcWCache 128 MiB headroom.[^f-live]

---

## 2. ISA, DOT builtins, and cross-lane ops

Head packed DOT atoms added or moved in this window:

- Native `__builtin_amdgcn_fdot2` on MXFP4 decode, MXFP4 `fdot2` prefill tiles, MQA h4 QK/PV, and `dsa_token_score` h4.
- `r2d_sdot4` = `__builtin_amdgcn_sdot4` (RDNA2 `v_dot4c_i32_i8`) on MXFP4 INT8 prefill v9b/v9d. v9d also uses `r2d_sdot4_3op_zero` (`v_dot4_i32_i8` with a zero addend).[^f-sdot4]
- DPP16 `r2d_xor_lane` / `r2d_dpp_xor_add` on MXFP4 k768 reduce and GDP `gdp_sum{4,8}_shfl`.[^f-dpp]
- `ds_read_u16_d16_hi` packed LUT loads on `dsa_token_score` 2D and MXFP4 k1024.[^f-d16]

`r2d_sdot4` is the gfx1030 signed INT8 4-dot. The v9d comment names it `v_dot4c`. No ISA dump was taken.

---

## 3. LDS tiles, caches, and KV quant paths

MQA h4 fp8 LDS is the 16,384 B union in §1.1. DSA 2D LDS is 8,904 B of declared arrays. GDP v4 LDS is capped at 32 KiB by `static_assert`. MXFP4 v9d A/W tiles are 24,576 B before scale tables. `gemm_nt_f32_tiled32` LDS is 32,768 B.

KV quant paths from the previous lock stay live: `quant_act_fp8_g32` `(256)`, `kv_store_fp8ds` `(128)`, MXFP4 `a_group` 32 or 128.

---

## 4. Collectives, P2P, and AQL

Detail: [radiance collectives](../interconnect/radiance-collectives.md).

- TP4 fused `ar_rmsnorm_had_quant_i8g_4rank`: threads from `r2d_act_threads(M, n)` (1024 / 512 / 256). Chained launches call `r2d_ar_aql_next_fence(..., kR2dArFenceAgent)`.[^f-arln]
- New `ar_rmsnorm_4rank`: same thread rule; if `M > 64` or the slot is too small, falls back to oneshot exact AR then `rmsnorm` / `add_rmsnorm`.[^f-arrms]
- New `ar_wres_write_read_had_quant_i8g_4rank`: 512 threads when `n >= 3072`, else 256. Dynamic LDS is `ports * n * 2` and is refused above 32,768 B. Decode fuse requires `M <= 64`. Prefill coded fuse requires `M * n >= 65536`. Otherwise the entry writes with `ar_wres_write_4rank` and reads with `wres_read_had_quant_i8g` (or the dual form).[^f-arw]
- `ar_wres_write_4rank`: oneshot / host-mailbox when the message fits; coarse coded two-shot when `M*n >= 65536`; else the older coded path. Coarse `nb_c` is 8 when `overlap==1`, else 16.[^f-arw4]
- Arch fallback: if `ar_rmsnorm_had_quant_i8g` is not declared, Mistral-Large-5 emits a plain all-reduce plus latent norm. Wide-residual fusion is declared only for world 2 or 4 on the exact wire.[^f-fb]
- Host-mailbox `nblocks` cap 1/2/4/8 on the fused wres row was added in `1d9eca735a` and **reverted** in `533c70714b`. Head has no such cap.[^c-rev-mb]
- W12B coded4 prefill fusion (`cd0ef3ba28`, `fdb88c5222`) was **reverted** in `21f36e6807`. A later coded assemble+wres path is live at head; it is not the reverted W12B body.[^c-rev-w12]
- `nb_c=16/32` (`28004ed5a3`) was **reverted** in `c17fa32d89` back to 8/16. Head matches 8/16.[^c-rev-nbc]
- coded4 `sh_wcoef` / `ns==3` unroll (`28004ed5a3`) was **reverted** in `9a047b37e5`.[^c-rev-w19]
- coded4 `ar_wres_write_read` self-B move was **reverted** in `30087a6f77`.[^c-rev-w28]

Still live from `8a2249d1`: junction host mailbox, JuncSplit, opt-in Q4/Q6, chained 8-rank acquire-system fence, TP8 prefetch WGP cap, three-rank lane clamp, gather `kOff = {1, 3, 2}`.

---

## 5. Build and env/config defaults

`libgfx1030/CMakeLists.txt` is unchanged in this range. `RAD_ABI_VERSION` stays **54**. Project version stays `2.14.0`.[^f-abi]

`abi/rad_op_schemas.h` adds optional `overlap` / `u2_rep` on the wres schemas and documents `ar_wres_write_read_had_quant_i8g` plus the local `wres_write_read_had_quant_i8g` row.[^f-schema]

Skipped as tools-only: `b17d6d17cf` (`tools/rad_kbench.cpp`). Merge commits `c352a2603a` and `f8255c35f4` carry no file diff of their own.

---

## 6. Historical notes from the `8a2249d1` lock

Still live at `f8255c35`, cited on the previous lock at `8a2249d1a401a6bc64e847128a8f99cbce9b789b`: MLA fdot2 sink; kv_expand GEMV; attn_kv_sink union; qk_norm_rope; IQR WPE=8; i8v NT loads; junction mailbox; Q4/Q6 opt-in; ABI 54.

Superseded:

| Previous lock claim | Head state |
|---|---|
| MQA sparse h256 is only `mqa_sparse_h256_kernel` `(128)` waves `(6,6)`/`(5,5)` | `heads <= 4` takes the h4 kernels (§1.1). Cite base `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. |
| MXFP4 decode/prefill stay `(128)` | Head decode/prefill dispatch is the table in §1.4. Base still had only `(128)` decode and prefill. |
| GDP scan v16 `(256)` waves `(6,4)` and v32_16w `(512)` are the split-scan launch path | Head launches native F32 v4/v8 or `r2d_gdp_scan_kernel`. v16/v32 remain compiled and unlaunched (§1.3). |
| `gemm_nt_f32` tiled path is `(256)` with `sx[16][64]` + `sw[16][64]` | bf16 `M>=32` `N>=32` aligned takes tiled32 `(512, 2)` with 32 KiB LDS (§1.5). |
| DSA score is the generic `dsa_token_score_kernel` | `h==4 && n==128` takes the 2D / dec2d / 1lpk kernels (§1.2). |

---

## 7. Take / Leave / Import

Targets: **radiance** = main gfx1030 engine (`libgfx1030` at this lock); **hix2** = custom engine.

| Item | Engine | Verdict | Timing | Notes |
|---|---|---|---|---|
| MQA h4 `(128)` with 16 KiB LDS union and native `fdot2` | radiance | **Take** | **Now** | Live at `f8255c35f421ccabff3495c5b07a484db2c124e3`. Occupancy first. |
| DSA h4/n128 2D / dec2d / 1lpk `(128)` | radiance | **Take** | **Now** | §1.2. |
| Native F32 GDP scan v4/v8 `(256)`, LDS ≤ 32/64 KiB | radiance | **Take** | **Now** | §1.3. WMMA scan remains the wide fallback. |
| MXFP4 decode `fdot2` and prefill `fdot2` / INT8 `sdot4` | radiance | **Take** | **Now** | §1.4. |
| `gemm_nt_f32_tiled32` `(512, 2)` 32 KiB LDS | radiance | **Take** | **Now** | §1.5. |
| TP4 fused AR+norm / wres, with coded and unfused fallbacks | radiance | **Take** | **Now** | Collectives page. |
| Same kernels as a hix2 drop-in | hix2 | **Leave** | **Now** | hix2 is Zig + KFD AQL. Ideas only, **Import** / **Later**. |
| Native `fdot2` h4 attention / INT8 `sdot4` MXFP4 prefill / F32 GDP scan | hix2 | **Import** | **Later** | gfx1030 craft. |
| GDP scan v16/v32 as the live split-scan path; MXFP4 `(128)`-only decode | radiance | **Leave** | **Dead** | Superseded at this lock. Base `8a2249d1a401a6bc64e847128a8f99cbce9b789b`. |
| Reverted W12B fusion, `nb_c` 16/32, host-mailbox nblocks cap, W28B LDS shrink | radiance | **Leave** | **Dead** | Reverted in-range. Head does not carry them. |
| Throughput figures from PR bodies, comments, or commit titles | radiance / hix2 | **Leave** | **Dead** | This lock is occupancy / ISA only. |
| Comment-only VGPR / PRIV / spill figures as compiled facts | radiance / hix2 | **Leave** | **Dead** | No device compile on this lock. |

---

## Sources

Primary sources for this page, cited inline as footnotes. Commit URLs use the full 40-character SHA.

[^c-base]: opengfx1030/radiance commit [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b) (2026-12-30T23:30:42Z) — merge of PR #132; previous wiki lock.
[^c-head]: opengfx1030/radiance commit [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3) (2026-12-31T16:07:07Z) — "Merge pull request #136 from opengfx1030/perf/mistral5-nano-tp4".
[^cmp]: Compare [`8a2249d1a401a6bc64e847128a8f99cbce9b789b...f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/compare/8a2249d1a401a6bc64e847128a8f99cbce9b789b...f8255c35f421ccabff3495c5b07a484db2c124e3) (117 commits). `libgfx1030` diff: 21 files, +13680 / −1191.
[^ai]: `git log 8a2249d1a401a6bc64e847128a8f99cbce9b789b..f8255c35f421ccabff3495c5b07a484db2c124e3`: no subject or body contains "AI-generated, not human-verified".
[^f-mqa-gate]: `libgfx1030/r2d_attn_mqa_sparse_h256.hip` L64-L65 and L2415-L2425 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L2415-L2425
[^f-mqa-fp8]: same file L1452-L1453, L1479-L1493, L1699-L1702, L1766. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1479-L1493
[^f-mqa-bf16]: same file L1882-L1889. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1882-L1889
[^f-mqa-wide]: same file L361-L366 and L1284-L1285. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_attn_mqa_sparse_h256.hip#L1284-L1285
[^c-mqa-rev]: revert [`8c6fc6b6649c5364b398ab411fb3dd0e282dc373`](https://github.com/opengfx1030/radiance/commit/8c6fc6b6649c5364b398ab411fb3dd0e282dc373); live union [`85fc9da67c69e1d3ad35da745ffdfc10b4fa89dc`](https://github.com/opengfx1030/radiance/commit/85fc9da67c69e1d3ad35da745ffdfc10b4fa89dc).
[^f-dsa]: `libgfx1030/r2d_nemochonk.hip` L1030-L1031, L1055-L1056, L1073-L1085, L1336-L1346, L1606-L1616, L4855-L4886 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_nemochonk.hip#L4855-L4886
[^f-dsa-sel]: same file L2008, L2440, L3875. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_nemochonk.hip#L2008
[^f-gdp-prep]: `libgfx1030/r2d_gdp.hip` L2281-L2284 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gdp.hip#L2281-L2284
[^f-gdp-scan]: same file L4301-L4307, L4251-L4253, L2945-L2950, L5387-L5411. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gdp.hip#L5387-L5411
[^f-gdp-dead]: `git grep` of `hipLaunchKernelGGL(.*r2d_gdp_scan_v16_kernel|r2d_gdp_scan_v32_16w_kernel)` at `f8255c35f421ccabff3495c5b07a484db2c124e3` finds definitions only; the same launch sites exist at `8a2249d1a401a6bc64e847128a8f99cbce9b789b` L4511-L4521.
[^c-gdp-v16]: [`ba542804fdc6da800fa68436be0bc01192c2044b`](https://github.com/opengfx1030/radiance/commit/ba542804fdc6da800fa68436be0bc01192c2044b). Head `r2d_gdp.hip` L3416 is `R2D_WAVES(4)`.
[^f-gdp-anchor]: `libgfx1030/r2d_gdp.hip` L1437-L1438 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gdp.hip#L1437-L1438
[^f-mx-base]: `libgfx1030/r2d_moe_mxfp4.hip` at `8a2249d1a401a6bc64e847128a8f99cbce9b789b` L186 and L787, both `__launch_bounds__(128)`.
[^f-mx-k768]: `libgfx1030/r2d_moe_mxfp4.hip` L3031-L3038 and L3119-L3126 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L3031-L3038
[^f-mx-ldsa256]: same file L4185-L4195 and L4715-L4721. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L4185-L4195
[^f-mx-ldsa]: same file L3631-L3641 and L4722-L4726. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L3631-L3641
[^f-mx-n768]: same file L3490-L3500 and L4479-L4485. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L3490-L3500
[^f-mx-k1024]: same file L3821-L3828, L3938, L4495-L4500. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L3821-L3828
[^f-mx-dec]: same file L4007-L4014, L4121, L4436-L4528. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L4436-L4445
[^f-mx-v9d]: same file L1448-L1458, L1654-L1680, L4535-L4556. `r2d_sdot4` is `libgfx1030/r2d_common.h` L365-L367. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L1448-L1458
[^f-mx-v9b]: same file L983-L984, L1227, L4557-L4564. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L983-L984
[^f-mx-v7]: same file L1797-L1807, L1993, L4567-L4579. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L1797-L1807
[^f-mx-v6]: same file L599-L600, L4581-L4593. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L599-L600
[^f-mx-v5]: same file L236-L237, L4595-L4607. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L236-L237
[^f-mx-v2]: same file L2078-L2079, L4610-L4622. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L2078-L2079
[^f-mx-gate]: same file L4387-L4391. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_moe_mxfp4.hip#L4387-L4391
[^f-ntf32]: `libgfx1030/r2d_gemm_nt_f32.hip` L129-L136 and L440-L446 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gemm_nt_f32.hip#L129-L136
[^f-i8a8]: `libgfx1030/r2d_gemm_fp8a8.hip` L2612-L2632 at `f8255c35f421ccabff3495c5b07a484db2c124e3`; commit [`63cb788b3792f122845865892a010ded1a412858`](https://github.com/opengfx1030/radiance/commit/63cb788b3792f122845865892a010ded1a412858). https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gemm_fp8a8.hip#L2612-L2632
[^f-i8v]: same file L1166-L1176. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gemm_fp8a8.hip#L1166-L1176
[^f-router]: `libgfx1030/r2d_router_scatter.hip` L218, L723-L744 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_router_scatter.hip#L723-L744
[^f-live]: Previous lock page claims re-checked at `f8255c35f421ccabff3495c5b07a484db2c124e3` against `r2d_mla_sink.hip`, `r2d_mla_kv_bf16.hip`, `r2d_attn_kv_sink_h256.hip`, `r2d_qk_norm_rope.hip`, `r2d_moe_iqr.hip`, `r2d_gemm_fp8a8.hip`, `r2d_hc_read.hip`.
[^f-sdot4]: `libgfx1030/r2d_common.h` L355-L367 and L403-L409 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_common.h#L365-L367
[^f-dpp]: `libgfx1030/r2d_gdp.hip` L4267-L4277; commit [`6270d07139985e7edb35a009e6e374d7e9445f6f`](https://github.com/opengfx1030/radiance/commit/6270d07139985e7edb35a009e6e374d7e9445f6f). https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_gdp.hip#L4267-L4277
[^f-d16]: `libgfx1030/r2d_nemochonk.hip` L1055-L1056 and `r2d_moe_mxfp4.hip` L3816-L3817 at `f8255c35f421ccabff3495c5b07a484db2c124e3`.
[^f-arln]: `libgfx1030/r2d_fused_quant_fp8.hip` L1291, L1485-L1486, L1542-L1543 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_fused_quant_fp8.hip#L1542-L1543
[^f-arrms]: `libgfx1030/r2d_ar_entry.hip` L2235-L2295 and `r2d_fused_quant_fp8.hip` L1843-L1844. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L2269-L2295
[^f-arw]: `libgfx1030/r2d_ar_entry.hip` L3206-L3350 and `r2d_fused_quant_fp8.hip` L2231, L2620-L2635. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3206-L3222
[^f-arw4]: `libgfx1030/r2d_ar_entry.hip` L3048-L3110. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/libgfx1030/r2d_ar_entry.hip#L3048-L3096
[^f-fb]: `arch/mistrallarge5/rad_block_latent_moe.h` L878-L966 and `rad_block_wide_resid.h` L337-L345 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/arch/mistrallarge5/rad_block_latent_moe.h#L955-L966
[^c-rev-mb]: [`533c70714b68de08cfe943166d5b9895e371b60c`](https://github.com/opengfx1030/radiance/commit/533c70714b68de08cfe943166d5b9895e371b60c) reverts [`1d9eca735a43b9f6acee0ade86bc203eea48460e`](https://github.com/opengfx1030/radiance/commit/1d9eca735a43b9f6acee0ade86bc203eea48460e).
[^c-rev-w12]: [`21f36e6807a7eea59df68682a10bfc8f267cb01a`](https://github.com/opengfx1030/radiance/commit/21f36e6807a7eea59df68682a10bfc8f267cb01a).
[^c-rev-nbc]: [`c17fa32d895aa88bc7021e15ed0b91a3919ccba5`](https://github.com/opengfx1030/radiance/commit/c17fa32d895aa88bc7021e15ed0b91a3919ccba5). Head `r2d_ar_entry.hip` L3096 and L3279.
[^c-rev-w19]: [`9a047b37e5ed22ed6a5246fea9f1a2cd32359ab5`](https://github.com/opengfx1030/radiance/commit/9a047b37e5ed22ed6a5246fea9f1a2cd32359ab5).
[^c-rev-w28]: [`30087a6f77972f6b555ff98afb8a4c3b612ff894`](https://github.com/opengfx1030/radiance/commit/30087a6f77972f6b555ff98afb8a4c3b612ff894).
[^f-abi]: `abi/rad_abi.h` L23 and root `CMakeLists.txt` L4 at `f8255c35f421ccabff3495c5b07a484db2c124e3`. `git diff 8a2249d1..f8255c35 -- libgfx1030/CMakeLists.txt abi/rad_abi.h` is empty. https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/abi/rad_abi.h#L23
[^f-schema]: `abi/rad_op_schemas.h` diff `8a2249d1..f8255c35` (+6/−4). https://github.com/opengfx1030/radiance/blob/f8255c35f421ccabff3495c5b07a484db2c124e3/abi/rad_op_schemas.h
