---
title: "HYV4-Flash (Hy4-flash) HIP kernels on gfx1030 — dest `01ff11c8`"
updated: 2026-12-03
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/commit/0b3cc2e3a501957294b99c2b5697ff8dd3d7c44f
  - https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/pull/252
  - https://github.com/opengfx1030/vllm-rdna/pull/253
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/ihc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/dfly_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/fused_moe/router/grouped_topk_router.py
  - https://huggingface.co/BlivionIaG/Hy4-flash-HI2-3.5bpw
  - https://github.com/Dictor/project-maya-gfx1030-docker/commit/fa3cc909e4
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/pull/258
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/ihc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/model_executor/layers/attention/mla_attention.py
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/kernels/vllm_c.py
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/CMakeLists.txt
---
# HYV4-Flash (Hy4-flash) HIP kernels on gfx1030

Model-specific HIP for `HYV4FlashForCausalLM` on gfx1030, added by PR #253 (`8b61c6ae`) on top of PR #252 (`0b3cc2e3`).[^c-8b61][^c-0b3c] The HI2 v4.1 routed-expert kernels it uses (clamped SwiGLU, fused A8 forward) are on [inkling2-mini-hip.md](inkling2-mini-hip.md) (`8b61c6ae` update). Engram host reads are on [silicon/interconnect/engram-uva-pcie.md](../../silicon/interconnect/engram-uva-pcie.md). Back to the [models index](README.md).

Read on 2026-12-02 ~14:45 Paris from `git fetch` of `rdna_extras`. Nothing was compiled on the box. VGPR / SGPR / LDS figures in the table are the PR #253 author's counts (ROCm 7.14, `llvm-objdump` / object metadata) and are labelled as such. Waves/SIMD and WG/WGP are arithmetic from [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md) (1024 VGPR/SIMD32, granule 16, max 16 waves/SIMD) and [barrier-occupancy.md](../../silicon/occupancy/barrier-occupancy.md) (64 wave slots/WGP), with 131,072 B LDS per WGP and 64 KB per WG.[^pr253]

## Update at dest `01ff11c8` (PR #258, checked 2026-12-03)

Read on 2026-12-03 ~09:50 Paris from `git fetch` of `rdna_extras`, range `8b61c6ae...01ff11c8`. Nothing was compiled on the box. VGPR / SGPR / LDS figures are the PR #258 author's counts (ROCm 7.14, `llvm-readobj --notes` on the unbundled gfx1030 objects) and are labelled as such. Waves/SIMD and WG/WGP are arithmetic with the same rules as the `8b61c6ae` table below.[^01f-tip][^01f-pr258]

**This section supersedes "DOT builtins: none" in [Build](#build).** That line is historical @ `8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a`. At `01ff11c8` the fp16 sparse MLA decode, both new prefill kernels, the new MLA BMM and the H = 16 indexer prefill all use `__builtin_amdgcn_fdot2` (`v_dot2_f32_f16`, fp32 accumulate). There is still no `sdot4`, WMMA or MFMA in any changed file. The fp32 glue linear, iHC, Engram, IndexPool and DFly stay fp32 FMA.[^01f-sml-fdot2][^01f-bmm][^01f-idx]

- **Build.** The CMake diff is one line (`qsa_kvstream_rdna2.cu`, for Qwen4Exp). The `-O3` list is unchanged, so the `rdna/hy4/*.cu` files, `indexer_mqa_logits.cu` and the new QSA file still build at the build type's default.[^01f-cmake] The device guard is unchanged (`__HIP__RDNA2__` = `__gfx1030__`). The PR's `archdiff.sh` reports 0 diff on gfx1100 / gfx1200.[^01f-pr258]

### Occupancy first (new or changed kernels)

| Kernel | Block | `__launch_bounds__` | LDS (source arithmetic) | VGPR (PR #258, 7.14) → aligned → waves/SIMD | WG/WGP (binding limit) |
|---|---|---|---|---|---|
| `sparse_mla_fp16_swa_prefill_kernel` | 256 (8 waves = 4 tokens × 2 head pairs) | `(256)` | `s_kv[2][8][72]` uint4 = 18,432 + `s_valid` 16 + `sh_*` 68 = **18,516 B** (= PR) | 129 → 144 → **7** | **3** (VGPR: 2 waves/SIMD per WG; LDS 7; slots 8) |
| `sparse_mla_fp16_dsa_prefill_kernel<4>` | 128 (4 waves = 8 heads) | `(128)` | `s_kv[2][4][72]` = 9,216 + 8 = **9,224 B** | 130 → 144 → 7 | **7** (VGPR; LDS 14; slots 16) |
| `sparse_mla_fp16_dsa_prefill_kernel<8>` | 256 (16 heads) | `(256)` | 18,448 B | 130 → 144 → 7 | 3 (VGPR; LDS 7). Not reached at TP 4: 8 sparse heads/rank fail `H % 16` |
| `sparse_mla_fp16_kernel<Fp16,·,·>` (decode) | 32 | `(32)` | fp16 path `s_kv_blk[2][72]` = 2,304 B | 105–112 → 112 → 9 | 36 (VGPR), same bucket as `8b61c6ae` |
| `sparse_mla_combine_kernel` | 32 | `(32)` | 0 | 39 → 48 → 16 | 64 (slots) |
| `hy4_mla_bmm_f16_smallm_kernel` (M ≤ 16) | 128 | `(128)` | `sA[16][17]` + `sB[32][17]` u32 = **3,264 B** | 60–62 → 64 → 16 | 16 (slots; LDS 40) |
| `hy4_mla_bmm_f16_tiled_kernel` (M > 16) | 128 | `(128)` | 2 × (64 + 64) × 17 × 4 = **17,408 B** | 110–111 → 112 → 9 | **7** (LDS; VGPR alone 9) |
| `ihc_pre_partial_vec8_kernel<·, 4\|8>` | 128 | `(128)` | `s_w[2][4][1 + N_MIX]` = 160 / 288 B (PR range 36–288 B) | 27–54 → ≤ 64 → 16 | 16 (slots) |
| `ihc_boundary_reduce_vec8_kernel` / `ihc_head_reduce_vec8_kernel` | 256 | `(256)` | a few scalars + `s_mix` / `s_pre` (inside the PR range) | inside 27–54 → 16 | 8 (slots) |
| `paged_mqa_logits_prefill_h16_q64_kernel` | 256 | `(256)` | k 64·65·4 = 16,640 + q 16,640 + 256 + 256 + `red_fb` 1,024 + `s_seq_lens` 256 + 24 = **35,096 B** (= PR) | 159 → 160 → 6 | **3** (VGPR and LDS both: 131,072 / 35,096 = 3.7) |

Sources: launch bounds and `__shared__` lines per file; VGPR ranges from the PR #258 kernel table.[^01f-pr258][^01f-sml-k][^01f-bmm][^01f-ihc][^01f-idx]

- **Launch-bounds floor.** None of these kernels passes a min-waves argument. The min-waves floor for a block of N threads is ceil(N / 32 / 4) (see `silicon/occupancy/launch-bounds-min-waves-floor.md` on the open branch [`idle/launch-bounds-min-waves-floor-2026-12-02`](https://github.com/BlivionIaG/rdna-hip-wiki/blob/idle/launch-bounds-min-waves-floor-2026-12-02/silicon/occupancy/launch-bounds-min-waves-floor.md), not merged). That is 2 for 256 threads and 1 for 128, so the compiler's VGPR budget stays at the 256 file maximum and the bound puts no pressure on these counts.
- **One step from the next bucket (arithmetic).** SWA prefill (129) and DSA prefill (130) sit just above the 128 step. At ≤ 128 VGPR they would get 8 waves/SIMD: SWA 4 WG/WGP (LDS would allow 7) and DSA<4> 8 WG/WGP. `__launch_bounds__(256, 8)` or `(128, 8)` is above the floor, so the compiler would honour it and cap VGPRs at 128. Whether that spills is not checked. For the indexer prefill, cutting VGPRs alone gains nothing: LDS also caps it at 3 WG/WGP, so a fourth WG needs both LDS ≤ 32,768 B and VGPR ≤ 128.
- **Grid fill (arithmetic, TP 4).** SWA prefill grid `(ceil(T/4), H_swa/4)` = `(T/4, 4)`, which is 4,096 CTAs at T = 4,096 against 36 WGP × 3 = 108 resident. DSA<4> grid `(T, 1)`. The indexer prefill grid is `(ceil(max_model_len/64), ceil(B/64))`. Its x dimension spans `max_model_len`, not the live length; tiles at or past the longest row write `-inf` and exit.[^01f-sml-host][^01f-idx]

### Sparse MLA: prefill layout vs the `8b61c6ae` decode kernel

- **Shared.** Same KV row (`[blocks, block_size, 576]` fp16) and the same lane map (lane `l` holds NoPE dims `16l…16l+15` and RoPE `2l, 2l+1`), 2 heads per wave, and the same `mla_fdot2_pair_f16` step (2 KV rows, then one online-softmax update).[^01f-sml-fdot2]
- **Decode** keeps 1 wave per CTA. Each CTA loads every selected row itself, so at TP 4 (8 sparse heads/rank) each top-k row is read 4 times per token.
- **DSA prefill<4>.** 4 waves share one LDS tile of 4 rows (each wave loads one row per step, double-buffered), so each top-k row is loaded **once per token for 8 heads**.[^01f-sml-k]
- **SWA prefill.** One CTA = 4 consecutive query tokens × 4 heads. The tile walks the union of the 4 windows (`union_lo` = window start of token 0, `union_hi` = position of token 3), 8 rows per step, double-buffered, so one row load serves 16 (token, head) pairs. If the 4 tokens are not one request, a fallback loops per query: all 8 waves load, but only the 2 waves of that query compute.[^01f-sml-k]
- **Selection (no env gate).** fp16 and `num_splits == 1` (more than 64 tokens, or KV ≤ 128) → SWA prefill if `H % 4 == 0` and T ≥ 32, else DSA<8> if `H % 16 == 0`, else DSA<4> if `H % 8 == 0`, else the decode kernel. bf16 always takes the decode kernel.[^01f-sml-host]
- **Bank note (code reading, not ISA).** Both prefill kernels read LDS through the same `smem_u32[lane·8 + j]` pattern as decode: a lane stride of 8 dwords. That is conflict-free only if the compiler emits `ds_read_b128`; it is unverified without an ISA dump.
- **Prefill vs decode bits (code reading).** SWA prefill pairs rows from `union_lo & ~1`; decode pairs from `kv_lo`. Since the softmax updates once per pair, the same token need not give bit-identical output on the two paths. The PR reports max diff against FP32 only (0.000488 SWA, 0.000244 DSA).[^01f-pr258]

### Decode change (default on, no env)

The fp16 decode now loads 2 rows into `s_kv_blk[2][72]`, syncs, runs `mla_fdot2_pair_f16` and syncs again: single-buffered, with 2 barriers per 2 rows. The old scalar double-buffered loop stays for bf16. `exp` became `exp2f(x · log2 e)` for fp16 and in the combine kernel for every dtype. So **Hy4 decode numerics changed** versus `8b61c6ae`, and the old 9 waves/SIMD bucket holds.[^01f-sml-fdot2][^01f-sml-k]

### MLA BMM (`hy4_mla_bmm_f16_rdna2`)

- Replaces `_bmm_out` (W_UK_T, W_UV) when `VLLM_RDNA_MLA_BMM_HIP=1`. The flag is a raw `os.environ` read at import in the **shared** `mla_attention.py`, with code default 0 (the Hy4 recipe sets 1). The hook checks fp16 dtypes and `hasattr(_rocm_C, "hy4_mla_bmm_f16_rdna2")` only, with **no arch check**, while the device kernels exist for gfx1030 only.[^01f-mla-hook][^01f-rec]
- Sequential-K `fdot2` (BK 32, `k2` ascending), with no split-K, so the result is batch- and row-shift-invariant. `smallm` for M ≤ 16, `tiled` 64 × 64 above. Non-unit-stride inputs fall back to `torch::bmm_out`.[^01f-bmm]
- **Banks (64 banks, arithmetic).** `tiled` reads `sA` (row stride 17) at 4 distinct `tm` values (banks 4·tm) and `sB` at 8 `tn` values (8·tn mod 64): conflict-free, as in the glue linear. `sA` stores hit `17r + 4q` mod 64, so r = 4, q = 0 meets r = 0, q = 1: 2-way on stores, once per K step against 16 read steps. The non-K-contiguous `B` transpose writes 16-bit values: 32 lanes land on 16 distinct dwords, two halves each. The cost of that is not verified.[^01f-bmm]

### iHC vec8

New default path when `H % 8 == 0` and `residual`, `res_active`, `norm_out`, `prev_x`, `rms_w` and `fn` are all 16-byte aligned. It runs 2 tokens × 1 stream per CTA (grid `((T+1)/2, 4)`, 128 threads), then a 256-thread reduce. Otherwise it takes the old fixed 16-split scalar path. Each path is batch-invariant on its own, but the **fp32 sum order differs between them, and the choice depends on run-time pointer alignment** (code reading).[^01f-ihc]

### Default-on vs opt-in at `01ff11c8`

| Item | State |
|---|---|
| SWA / DSA prefill, fp16 decode `fdot2` + `exp2f`, iHC vec8, indexer H = 16 prefill | **Default on**, no env, whenever Hy4-flash runs on gfx1030 (subject to the shape and alignment gates above) |
| `VLLM_RDNA_MLA_BMM_HIP` | Code default 0 (raw `os.environ` at import, shared MLA layer, no arch gate); recipe `1`[^01f-mla-hook][^01f-rec] |
| `VLLM_RDNA_ROCM_RMS_NORM` | Code default 0 (raw `os.environ` at import; gated on `IS_ROCM`, not on RDNA); recipe `1`. It routes FP16 RMSNorm to the existing fixed-block-dim `_rocm_C.rms_norm`.[^01f-rms][^01f-rec] |
| `VLLM_HI2_MAX_TOKENS_PER_CALL` | Was a constant 1024; now raw `os.environ`, default 1024, floor 64; recipe 4096[^01f-hi2][^01f-rec] |
| Recipe all-reduce | `VLLM_RDNA_AR=1`, `MAX_KB` 3072 → **6144**, `ONESHOT_KB` 3072 → **128**, `CHUNK_ALL=1`, so the recipe now **arms the two-shot mesh**. See [rdna-allreduce.md](../../silicon/interconnect/rdna-allreduce.md) (`01ff11c8` section).[^01f-rec] |

### Hazards at `01ff11c8` (static read)

1. **Not on `-O3`.** Still true for `rdna/hy4/*.cu`. Now also true for `indexer_mqa_logits.cu` (new prefill kernel) and `qsa_kvstream_rdna2.cu`. The PR VGPR counts are whatever the author's build type gave.[^01f-cmake]
2. **Env hooks without an arch gate.** `VLLM_RDNA_MLA_BMM_HIP=1` on a non-gfx1030 build or device would launch a kernel with no device body (the same failure mode as hazard 5 below). `VLLM_RDNA_ROCM_RMS_NORM=1` is accepted on any ROCm. Both default off, recipe-only.
3. **Alignment-dependent iHC path.** See above.
4. **Two-shot now reached.** The Hy4 recipe is the only recipe at `01ff11c8` with `MAX_KB > ONESHOT_KB`. The two-shot body is gfx1030-only and the Python gate is `on_gfx10x()` (latent, as recorded at `8d141bdc`).
5. Hazards 1–5 of the `8b61c6ae` list below still stand (router default flip, recipe-local `AR=1`, head-vs-head receipt for #253, recipe Engram comment, gfx1100 launches).

## Model facts used below

From the published `config.json` of `BlivionIaG/Hy4-flash-HI2-3.5bpw`: 42 layers, hidden 3072, 32 sparse-attention heads and 64 SWA heads, `kv_lora_rank` 512 + rope 64 (576-wide latent KV), `index_topk` 2048, `sliding_window` 512, 512 routed experts top-16 with `n_group` = `topk_group` = 1, routed hidden 1536, `swiglu_limit` 10.0, `hc_mult` 4, Engram on layers 2/12/22/32, indexer 16 heads × 128.[^hfcfg] Attention heads are split by TP (`num_heads // tp`), so TP = 4 gives 8 sparse / 16 SWA heads per rank.[^attn-tp]

## Build

- The six `rdna/hy4/*.cu` files are appended to the gfx1030 source list.[^cmake-list]
- They are **not** on the per-file `-O3` list (that list still names `hi2_rdna2`, dense GEMM, KV and Inkling-2 ViT/linear only), so they build at the CMake build type's default.[^cmake-o3]
- Device code is under `#if defined(__HIP__RDNA2__) || !defined(__HIP_DEVICE_COMPILE__)` with `__HIP__RDNA2__` = `__gfx1030__`. The PR's `archdiff.sh` reports no code change on gfx1100 / gfx1200.[^sml-guard][^pr253]
- **DOT builtins: none.** No `__builtin_amdgcn_*dot*`, WMMA or MFMA appears in any `rdna/hy4/` file. Every inner product is fp32 FMA after an fp16/bf16/int8/fp8 → fp32 convert.[^sml-qk][^glue-tiled]

## Occupancy first

| Kernel | Block | `__launch_bounds__` | LDS (source) | VGPR (PR, 7.14) → aligned → waves/SIMD | WG/WGP |
|---|---|---|---|---|---|
| `sparse_mla_fp16_kernel<T, SWA, SPLIT>` | 32 (1 wave) | `(32)` | `s_kv[2][72]` uint4 = **2,304 B** | 101–107 → 112 → **9** | **36** (VGPR; LDS alone 56; 1-wave WG, no barrier term) |
| `sparse_mla_combine_kernel` | 32 | `(32)` | 0 | 41 → 48 → 16 (cap) | 64 (slots) |
| `engram_uva_lookup_dequant_norm_kernel` | 32 | `(32)` | 0 | ≤ 34 → ≤ 48 → 16 | 64 (slots) |
| `engram_gated_update_kernel` | 256 (8 waves) | `(256)` | `s_red[3][8]` + `s_scalars[4]` = 112 B (PR metadata range tops at 368 B) | ≤ 34 → 16 | 8 (slots) |
| `engram_hash_ids_kernel` | 128 | none | 0 | ≤ 34 → 16 | 16 (slots) |
| `hy4_linear_f32_smallm_kernel` (M ≤ 16) | 128 (4) | `(128)` | `sA[16][33]` + `sB[8][33]` fp32 = **3,168 B** | 30 → 32 → 16 | 16 (slots; LDS 41) |
| `hy4_linear_f32_tiled_kernel` (M > 16) | 128 (4) | `(128)` | `sA[64][17]` + `sB[64][17]` fp32 = **8,704 B** | 139 → 144 → **7** | **7** (VGPR; LDS 15) |
| `ihc_pre_partial` / `ihc_boundary_reduce` / `ihc_head_reduce` | 256 (8) | `(256)` | ≤ `s_red[256]` + 32 + 16 = 1,072 B | 10–33 → ≤ 48 → 16 | 8 (slots) |
| `expand_groups_kernel<P2>` (P2 = 32…1024) | P2 | `(P2)` | `s_idx` + `s_scan` = 2·P2·4 = 256…**8,192 B** | in 2–130 range | P2 = 1024: **2** (32-wave WG; slots and barriers `min(64/32, 32)`) |
| other IndexPool (`gather_groups` 128, `write_tails` 256, `quantize_query` 32, `pool_quantize_write` 32, `mask_and_pack_keys` 256, `query_metadata` 256, `group_prefix` **1 thread**) | as listed | mixed | 0 | 2–130 (PR range, no per-kernel split) → worst 144 → 7 | — |
| DFly `prepare_dfly_inputs` / `dfly_query_slots` / `build_dfly_reuse_indices` | 256 / 32 / 256 | same | 0 | 6–20 → 16 | 8 / 64 / 8 |
| `paged_mqa_logits_decode_kernel<128, 16, 256, 32>` (new H = 16) | 256 (8) | `(256)` | q 4,096 + k 32·65·4 = 8,320 + 128 + red 8·32·4 = 1,024 → **13,568 B** | 72 → 80 → **12** | **6** (VGPR; slots 8, LDS 9) |

Sources for the table: launch bounds and `__shared__` lines are footnoted per file; VGPR ranges are the PR #253 kernel table.[^pr253][^sml-lds][^eng-lb][^glue-lds][^ihc-lds][^ip-lds][^dfly-lb][^idx-h16]

**Grid fill beats the occupancy cap at decode.** At T = 1 per rank, the sparse layer launches `ceil(8/2)` head blocks × up to `ceil(2048/128) = 16` KV splits = 64 single-wave CTAs, and the SWA layer `8 × ceil(512/128) = 4` = 32 (assuming the top-k buffer is `index_topk` wide). V620 has 36 WGP × 4 SIMD = 144 SIMDs, so at T = 1 the grid gives less than one wave per SIMD. The 9 waves/SIMD VGPR cap does not bind there. DFly verify (N = 5, 6 query tokens) multiplies the grid by 6.[^sml-host][^hfcfg]

## Sparse / SWA MLA decode (`sparse_mla_fp16_rdna2.cu`)

- **Layout.** KV cache `[blocks, block_size, 576]` fp16/bf16 (512 NoPE + 64 RoPE), contiguous last dim. Q comes as `q_nope [T, H, 512]` + `q_pe [T, H, 64]`. Output `[T, H, 512]`.[^sml-host]
- **Lanes.** One wave per CTA, 2 heads per CTA (`kHeadsPerCta = 2`). Lane `l` holds NoPE dims `16l…16l+15` and RoPE dims `2l, 2l+1` of Q in registers, plus a 16-wide fp32 V accumulator per head. QK is a 32-lane `__shfl_xor` tree, then online softmax. PV reuses the K NoPE values (MLA latent = V), so V needs no LDS reduction.[^sml-qk]
- **Modes.** Mode A: top-k token indices `[T, K]` with inline page lookup through `block_table`. Mode B (`sliding_window > 0`): an inline causal window, with no index buffer. A learnable per-head sink is folded in at the end.[^sml-qk]
- **LDS.** One 576-half row per step, double-buffered: 72 `uint4` stores per row, 32 lanes → 3 passes (the last one 8 lanes wide). The global read is coalesced 16 B per lane.[^sml-lds]
- **Bank note (code reading, not ISA).** Each lane then reads 16 consecutive halves starting at `lane·32 B`. With 64 banks that is conflict-free if the compiler emits `ds_read_b128` pairs. Scalar `ds_read_u16` would give lane stride 8 dwords → 8 distinct banks across 32 lanes → 4-way conflicts. Not verified without an ISA dump.[^sml-qk]
- **Overlap (code reading).** The next row's global load and LDS store sit before the current row's compute, and one `__syncthreads` ends each step. The `ds_write` needs the loaded data (`vmcnt`), so real overlap depends on the compiler sinking that store past the compute. Treat "double-buffered" as unproven until an ISA dump.[^sml-qk]
- **Split-KV.** Only when `num_actual_tokens ≤ 64` (the header comment says ≤ 32). Chunk 128, ≤ 32 splits; the chunk grows past 4,096 KV. A persistent per-process workspace is used, with ≥ 16,384 slots × 512 fp32 (32 MiB) for `partial_acc`.[^sml-host]
- **Stale comment.** `kHeadsPerCta = 2  // … -> 56 VGPRs` disagrees with the PR's 101–107 VGPR for the same kernel. Size occupancy from the PR's number.[^sml-lds][^pr253]
- **Selection.** `RDNA2FlashSparseBackend.forward_mqa` calls `ops.sparse_mla_fp16_rdna2` unconditionally for this model. There is no env gate: it is the only path for Hy4-flash on gfx1030.[^mla-backend]

**vs Dictor/project-maya v1.1.84.3.** Their Hy4 64-head `attn_fdot2` decode moves to `__launch_bounds__(512,2)` (2 blocks/CU).[^maya] Ours is a 32-thread, 2-head, fp32-FMA kernel with no `fdot2`. Block shape, DOT path and the per-rank head count (16 SWA heads at TP 4) all differ, so it is **not directly comparable**. Only the general lesson carries over: at decode the grid, not VGPRs, sets fill.

## Glue linear (`hy4_glue_rdna2.cu`)

- `hy4_linear_f32_rdna2` is an fp32-weight GEMM. It does a sequential-K FMA per output (no split-K, no atomics), so results do not depend on batch or row shift. It is used for `HYV4FlashMoE.gate`, the compressed indexer's `key_value_projection` / `key_gate_projection` and `head_weight_projection`.[^glue-host][^pr253]
- Kernel choice: `smallm` (BM 16 × BN 8 × BK 32, one output per thread) for M ≤ 16, else `tiled` (64 × 64 × 16, 4 × 8 outputs per thread).[^glue-host]
- **Banks (64-bank formula, arithmetic).** `tiled` reads `sA[tm·4+rm][kk]` with row stride 4·17 = 68 dwords → banks `4·tm`. `sB[tn·8+rn][kk]` has row stride 8·17 = 136 → banks `8·tn mod 64`. Both are distinct across a wave's 4 `tm` / 8 `tn` values, so the reads are conflict-free. `smallm` +1 padding (33) is also conflict-free.[^glue-lds]
- `sigmoid_gate_mul` (`uint4` vec8 when aligned) and `gather_lookback` replace Triton elementwise.[^glue-host]

## iHC (`ihc_rdna2.cu`)

Four HC streams (`kHc = 4`, 8 mix values). The pre-mix reduction is a fixed `kPreSplits = 16` partial plus a boundary reduce. The split count does not depend on T, so the fp32 sum order is batch-invariant. Boundary RMSNorm is fused. All 256-thread, ≤ 1,072 B LDS.[^ihc-lds]

## IndexPool / compressed indexer (`indexpool_rdna2.cu` + `indexer_mqa_logits.cu` H = 16)

- **Pool write.** One wave per pooled slot: softmax-weighted pooling of `RATIO` rows, RoPE, a 128-point FWHT in registers (`__shfl_xor` strides 1–16), then FP8 power-of-two quant into a 132-byte page record. `quantize_query` does the same per (token, head).[^ip-lds]
- **Logits.** These run in the existing DSv4 `paged_mqa_logits_decode_kernel` with a new `<128, 16, 256, 32>` instantiation (`fdot2` inner product, unchanged).[^idx-h16] See [lightning-indexer.md](../attention/lightning-indexer.md).
- **Top-k.** `mask_and_pack_keys` packs `(ordered fp32 logit, 0x7FFFFFFF − col)` into an int64, so ties break toward the lower column. Then **`torch.topk` on int64** (unsorted) picks `count ≤ 1024` groups. `expand_groups<P2>` bitonic-sorts the group ids in LDS, prefix-scans the valid flags (Hillis–Steele, 2 barriers per step) and expands each group to `ratio` token ids plus the uncommitted tail.[^ip-topk]
- **Not ours.** The top-k itself is a torch (rocPRIM / ATen) kernel, not HIP in this tree, so "zero Triton" ≠ "all our HIP". `group_prefix_kernel` launches `<<<1, 1>>>`, a single thread, which is metadata-sized but serial.[^ip-topk][^ip-lds]
- **Memory.** `_compute_logits_budget` charges 20 B per logits entry. The recipe caps it at `VLLM_SPARSE_INDEXER_MAX_LOGITS_MB=128`; the global default stays 512.[^pr253][^recipe]

## Engram (`engram_rdna2.cu`)

Three kernels: rolling n-gram hash ids (one thread per token × layer), a UVA lookup + dequant + RMSNorm (one wave per token × local head column, `dim ≤ 256` kept in 8 registers so the host row is read once), and the gated update (one 256-thread CTA per token × HC stream, three block reductions). The PCIe access pattern is on [engram-uva-pcie.md](../../silicon/interconnect/engram-uva-pcie.md).[^eng-lb]

## Default-on vs opt-in

| Item | State at `8b61c6ae` |
|---|---|
| All `rdna/hy4` kernels | Used whenever `HYV4FlashForCausalLM` runs on gfx1030; there is no env gate. This is a new model, so no existing recipe changes.[^mla-backend] |
| **`grouped_topk` on RDNA** (shared router) | **Default on, no env.** On every RDNA-family ROCm device (`on_rdna_family()` covers gfx10x **and** gfx11/12), grouped top-k now runs `_rdna_tie_stable_topk` (int64 key pack + `torch.topk`, sorted) instead of `torch.topk(sorted=VLLM_BATCH_INVARIANT)`. Single-group routers with a correction bias (`n_group = topk_group = 1`, as in Hy4-flash) go to `fused_topk_bias`. This changes tie-breaking and launch count for every `GroupedTopKRouter` model on RDNA (DSv4, GLM, Kimi, MiniMax class), not just Hy4. Qwen4-exp Flash-Next and Inkling-2 do not use the grouped router.[^router] |
| `VLLM_RDNA_GEMV_F16_MAX_M` | Default 8 (unchanged behaviour); recipe 80, chunked in 32-row slices above 32.[^utils] |
| `VLLM_RDNA_MLA_BMM_CHUNK` | Default 0 (raw `os.environ` at import); recipe 64.[^mla-chunk] |
| `VLLM_RDNA_AR_CHUNK_ALL` | Default 0; recipe 1. When on, `should_use` also accepts tensors above the one-shot gate and `all_reduce` loops one-shot chunks in Python (`copy_` per chunk).[^ar-chunk] |
| `VLLM_SPARSE_INDEXER_MAX_LOGITS_MB` | `envs.py` default 512; recipe 128.[^recipe] |
| Recipe `hy4-flash-hi2-tp4-rust.env` | Sets **`VLLM_RDNA_AR=1`** (recipe-local custom AR, 3,072 KiB one-shot), `HSA_FORCE_FINE_GRAIN_PCIE=1`, `VLLM_USE_RDNA2_MLA=1`, `VLLM_RDNA_DENSE_INT8=1` / `_ONLY=1` / `_W8A8_PREFILL=1`, `DECODE_I8_MAX=80`, `W8A8_MIN_ROWS=81`, `DENSE_INT8_EXCLUDE=kv_b_proj,lm_head,dfly`, `VLLM_HI2_ACT=a8`.[^recipe] |

## Hazards (static read)

1. **Shared router default flip.** See the table above. The PR's `archdiff.sh` only checks device code; this is a Python change on all RDNA (gfx1100 included). PR #253 says it is "gated behind `_ON_RDNA`", which is true, but that gate is the whole RDNA family. Route the question to VLLM_FORK_Manager.[^router][^pr253]
2. **Recipe-local `VLLM_RDNA_AR=1`.** The live serve lock is PYNCCL (`VLLM_RDNA_AR=0`) unless [fork/serve-locks.md](../../fork/serve-locks.md) says otherwise. The recipe opts in for itself only.[^recipe]
3. **Receipt is head-vs-head.** PR #253's `pr_receipt.sh` has base = head = `2c04cca2ed`, so it says nothing against `1f74ef02`. `archdiff.sh` ran on `ff34b2d3`, and the merged squash is `8b61c6ae`.[^pr253]
4. **Recipe comment vs code.** The recipe header says the Engram tables sit "in shared host page cache (UVA mmap)". `FlashEmbedding` actually allocates private `pin_memory=True` tables, and Hy4 Engram **raises** if `dp_shared_memory is True`.[^recipe][^eng-py]
5. **gfx1100 launches.** The H = 16 indexer branch and the hy4 host wrappers compile on the host pass for every arch, but device kernels exist only for gfx1030. A gfx1100 call would fail at launch, not at a `TORCH_CHECK`. Hy4 is not a gfx1100 target, so this is awareness only.[^idx-h16][^sml-guard]

## Take / Leave

| Verdict | What |
|---|---|
| **Take** (Later) | `fdot2` on the fp16 QK in `sparse_mla_fp16_kernel`: q and k are both fp16 on the fp16 path, and 16 NoPE + 2 RoPE dims per lane are even. bf16 has no `fdot2.bf16` on gfx1030, so keep FMA there. The same upgrade is already noted for DSv4 MLA in [mla-sparse.md](../attention/mla-sparse.md). |
| **Take** (Later) | Dump ISA for `sparse_mla_fp16_kernel` to settle `ds_read_b128` vs `u16`, and whether the next-row store really overlaps compute. |
| **Take** (Now, idea) | The int64 `(ordered logit, inverted index)` key pack for tie-stable top-k is a cheap batch-invariance tool; it shows up in the router and IndexPool alike. |
| **Leave** | The PR's tok/s, acceptance and needle numbers (not wiki contract). |

## Sources

[^c-8b61]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a), "feat(rdna2): HYV4-Flash (Hy4-flash) zero-Triton Wave32 HIP port for HI2 v4.1 + INT8 UVA Engram (#253)", committed 2026-12-02 13:57 Europe/Paris; range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2 commits).
[^c-0b3c]: [`0b3cc2e3`](https://github.com/opengfx1030/vllm-rdna/commit/0b3cc2e3a501957294b99c2b5697ff8dd3d7c44f), "feat(rdna2/hi2): add clamped SwiGLU act_mode and exclude MLA kv_b_proj from dense int8 shadow (#252)", 2026-12-02 13:56 Europe/Paris.
[^pr253]: PR [#253](https://github.com/opengfx1030/vllm-rdna/pull/253) body (read via `gh pr view`, 2026-12-02): kernel table with VGPR/SGPR/LDS ranges ("0 spills, 0 scratch"), environment `torch 2.12.0+rocm7.14.0` / HIP `7.14.60850`, archdiff on `ff34b2d33f`, receipt `2c04cca2ed against 2c04cca2ed`. Author-reported; not reproduced on the box.
[^hfcfg]: `config.json` of [BlivionIaG/Hy4-flash-HI2-3.5bpw](https://huggingface.co/BlivionIaG/Hy4-flash-HI2-3.5bpw) (fetched 2026-12-02).
[^attn-tp]: `num_local_heads = num_heads // tp` @ `8b61c6ae`: [vllm/models/hy_v4_flash/amd/attention.py:107-112](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/attention.py#L107-L112).
[^cmake-list]: [CMakeLists.txt:1842-1848](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/CMakeLists.txt#L1842-L1848).
[^cmake-o3]: Per-file `-O3` list [CMakeLists.txt:1892-1908](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/CMakeLists.txt#L1892-L1908).
[^sml-guard]: `__HIP__RDNA2__` define and device guard: [sparse_mla_fp16_rdna2.cu:34-42](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L34-L42).
[^sml-lds]: Constants and `__launch_bounds__(32)`: [sparse_mla_fp16_rdna2.cu:44-51](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L44-L51), [L72-L73](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L72-L73); `s_kv[2][kCombDim/8]` and load loop [L179-L216](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L179-L216); combine [L318-L319](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L318-L319).
[^sml-qk]: Step loop, LDS reads, QK shuffle, online softmax, PV: [sparse_mla_fp16_rdna2.cu:217-271](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L217-L271); sink fold [L286-L315](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L286-L315).
[^sml-host]: Host checks, split rule, workspace, grid: [sparse_mla_fp16_rdna2.cu:392-471](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L392-L471).
[^mla-backend]: [vllm/models/hy_v4_flash/amd/mla_backend.py:106-135](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/mla_backend.py#L106-L135).
[^maya]: Dictor/project-maya-gfx1030-docker v1.1.84.3 commit [`fa3cc909e4`](https://github.com/Dictor/project-maya-gfx1030-docker/commit/fa3cc909e4) (as summarised in the 2026-12-01 RDNA2 sweep).
[^glue-host]: Host dispatch `M <= 16` → smallm else tiled: [hy4_glue_rdna2.cu:467-522](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L467-L522); elementwise launches [L367-L450](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L367-L450).
[^glue-lds]: `smallm` [hy4_glue_rdna2.cu:152-168](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L152-L168); `tiled` [L235-L249](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L235-L249).
[^glue-tiled]: `tiled` FMA step [hy4_glue_rdna2.cu:306-335](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L306-L335).
[^ihc-lds]: [ihc_rdna2.cu:35-41](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L35-L41), shared arrays [L115](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L115), [L154-L156](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L154-L156), [L258-L260](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L258-L260); fixed split [L404](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L404).
[^ip-lds]: Kernels and launch bounds [indexpool_rdna2.cu:152-172](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L152-L172), [L297](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L297), [L347-L400](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L347-L400); `group_prefix_kernel<<<1, 1>>>` [L666](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L666).
[^ip-topk]: Key pack and `expand_groups` [indexpool_rdna2.cu:504-621](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L504-L621); host `keys.topk` and P2 dispatch [L946-L994](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L946-L994).
[^dfly-lb]: [dfly_rdna2.cu:44](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/dfly_rdna2.cu#L44), [L156](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/dfly_rdna2.cu#L156), [L195](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/dfly_rdna2.cu#L195).
[^idx-h16]: Shared arrays [indexer_mqa_logits.cu:97-100](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu#L97-L100); H = 16 branch [L276-L294](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu#L276-L294).
[^eng-lb]: [engram_rdna2.cu:154](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L154), [L275](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L275), [L330-L339](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L330-L339), launches [L403-L404](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L403-L404), [L546-L548](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L546-L548), [L666-L667](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/engram_rdna2.cu#L666-L667).
[^eng-py]: [vllm/models/hy_v4_flash/amd/engram.py:199-232](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py#L199-L232), [L339-L348](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/engram.py#L339-L348).
[^router]: [grouped_topk_router.py:29-45](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/fused_moe/router/grouped_topk_router.py#L29-L45), [L164-L198](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/fused_moe/router/grouped_topk_router.py#L164-L198), [L340-L366](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/fused_moe/router/grouped_topk_router.py#L340-L366); `on_rdna_family` [vllm/platforms/rdna.py:13-25](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/platforms/rdna.py#L13-L25).
[^utils]: [vllm/model_executor/layers/utils.py:45-58](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/utils.py#L45-L58), [L508-L515](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/utils.py#L508-L515).
[^mla-chunk]: [vllm/model_executor/layers/attention/mla_attention.py:322-335](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/attention/mla_attention.py#L322-L335).
[^ar-chunk]: [vllm/distributed/device_communicators/rdna_all_reduce.py:476](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/distributed/device_communicators/rdna_all_reduce.py#L476), [L864-L891](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/distributed/device_communicators/rdna_all_reduce.py#L864-L891).
[^recipe]: [tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env:1-102](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env#L1-L102) (Engram comment L8, `VLLM_RDNA_AR=1` L81, `HSA_FORCE_FINE_GRAIN_PCIE=1` L90); `VLLM_SPARSE_INDEXER_MAX_LOGITS_MB` default [vllm/envs.py:1260-1261](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/envs.py#L1260-L1261).

[^01f-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50).
[^01f-pr258]: PR [#258](https://github.com/opengfx1030/vllm-rdna/pull/258) body (author): kernel table "Final ISA (gfx1030: VGPR / SGPR / LDS / spills / scratch)", ROCm 7.14.0, `archdiff.sh` gfx1030 5 CHANGED + 16 new / gfx1100 and gfx1200 0 diff, max diff vs FP32 per kernel. Not reproduced.
[^01f-sml-fdot2]: `mla_expf` / `mla_fdot2_single_f16` / `mla_fdot2_pair_f16` [sparse_mla_fp16_rdna2.cu:95-250](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L95-L250); fp16 decode path `kUseFdot2` [sparse_mla_fp16_rdna2.cu:335-429](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L335-L429); combine `mla_expf<true>` [sparse_mla_fp16_rdna2.cu:557-649](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L557-L649).
[^01f-sml-k]: DSA prefill [sparse_mla_fp16_rdna2.cu:651-786](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L651-L786); SWA prefill [sparse_mla_fp16_rdna2.cu:790-1012](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L790-L1012) (LDS [sparse_mla_fp16_rdna2.cu:815-819](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L815-L819), [sparse_mla_fp16_rdna2.cu:881-882](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L881-L882)).
[^01f-sml-host]: Split rule and prefill dispatch [sparse_mla_fp16_rdna2.cu:1075-1163](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L1075-L1163).
[^01f-bmm]: `hy4_mla_bmm_f16_smallm_kernel` [hy4_glue_rdna2.cu:356-481](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L356-L481), `hy4_mla_bmm_f16_tiled_kernel` [hy4_glue_rdna2.cu:484-645](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L484-L645), host [hy4_glue_rdna2.cu:840-903](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/hy4_glue_rdna2.cu#L840-L903).
[^01f-ihc]: `ihc_pre_partial_vec8_kernel` [ihc_rdna2.cu:331-444](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L331-L444), `ihc_boundary_reduce_vec8_kernel` [ihc_rdna2.cu:449-592](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L449-L592), `ihc_head_reduce_vec8_kernel` [ihc_rdna2.cu:595-646](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L595-L646), `vec8_ok` dispatch [ihc_rdna2.cu:741-770](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/ihc_rdna2.cu#L741-L770).
[^01f-idx]: `paged_mqa_logits_prefill_h16_q64_kernel` [indexer_mqa_logits.cu:193-552](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu#L193-L552); H = 16 dispatch (`next_n == 1 && B >= 16`) [indexer_mqa_logits.cu:643-690](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu#L643-L690).
[^01f-cmake]: gfx1030 list [CMakeLists.txt:1820-1849](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/CMakeLists.txt#L1820-L1849), `-O3` list [CMakeLists.txt:1892-1909](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/CMakeLists.txt#L1892-L1909).
[^01f-mla-hook]: [mla_attention.py:326-339](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/model_executor/layers/attention/mla_attention.py#L326-L339).
[^01f-rms]: [vllm_c.py:19-43](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/kernels/vllm_c.py#L19-L43).
[^01f-hi2]: [hi2_moe.py:38-40](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/model_executor/layers/quantization/hi2_moe.py#L38-L40).
[^01f-rec]: [hy4-flash-hi2-tp4-rust.env:46-99](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/tools/rdna/recipes/hy4-flash-hi2-tp4-rust.env#L46-L99) (`VLLM_RDNA_ROCM_RMS_NORM` L48, `VLLM_HI2_MAX_TOKENS_PER_CALL` L61, `VLLM_RDNA_MLA_BMM_HIP` L75, AR L89-L94, `HSA_FORCE_FINE_GRAIN_PCIE` / `HSA_ENABLE_SDMA` L98-L99).
