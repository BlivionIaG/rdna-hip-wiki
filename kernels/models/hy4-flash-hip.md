---
title: "HYV4-Flash (Hy4-flash) HIP kernels on gfx1030 — dest `8b61c6ae`"
updated: 2026-12-02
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
---
# HYV4-Flash (Hy4-flash) HIP kernels on gfx1030

Model-specific HIP for `HYV4FlashForCausalLM` on gfx1030, added by PR #253 (`8b61c6ae`) on top of PR #252 (`0b3cc2e3`).[^c-8b61][^c-0b3c] The HI2 v4.1 routed-expert kernels it uses (clamped SwiGLU, fused A8 forward) are on [inkling2-mini-hip.md](inkling2-mini-hip.md) (`8b61c6ae` update). Engram host reads are on [silicon/interconnect/engram-uva-pcie.md](../../silicon/interconnect/engram-uva-pcie.md). Back to the [models index](README.md).

Read on 2026-12-02 ~14:45 Paris from `git fetch` of `rdna_extras`. Nothing was compiled on the box. VGPR / SGPR / LDS figures in the table are the PR #253 author's counts (ROCm 7.14, `llvm-objdump` / object metadata) and are labelled as such. Waves/SIMD and WG/WGP are arithmetic from [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md) (1024 VGPR/SIMD32, granule 16, max 16 waves/SIMD) and [barrier-occupancy.md](../../silicon/occupancy/barrier-occupancy.md) (64 wave slots/WGP), with 131,072 B LDS per WGP and 64 KB per WG.[^pr253]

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
