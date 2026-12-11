---
title: "QSA prefill kernels (dense causal, MQA indexer, compress) at e7dce791"
updated: 2026-12-07
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d
  - https://github.com/opengfx1030/vllm-rdna/commit/b13917f1a126af74fcaefe76ea6145154374cb4d
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mono_qsa_decode_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/models/qwen4_exp/amd/qsa.py
---
# QSA prefill kernels on gfx1030 (`e7dce791`)

QSA is the Qwen4-exp (Flash-Next) sparse attention: an MQA indexer scores keys, and a top-k sparse or dense causal attention follows. This page covers the prefill-side HIP kernels that #264 (`b13917f1`) and #267 (`12e29405`) add or change. They are unchanged at tip `e7dce791`.[^q-tip] Decode-side MonoKernel notes stay in [persistent/monokernel-gfx1030-dest.md](../persistent/monokernel-gfx1030-dest.md); the model page is [models/qwen4exp-flash-next-hip.md](../models/qwen4exp-flash-next-hip.md). Back to the [attention index](README.md).

Counts are from the box clang 17 build, not ROCm 7.14.[^q-box] WG/WGP is arithmetic: 64 wave slots and 1,024 VGPRs per SIMD in granules of 16, 128 KiB LDS per WGP.

| Kernel (line @ `e7dce791`) | Commit | Block / bounds | Tile / LDS (B) | VGPR / SGPR spill / scratch | WG/WGP (VGPR, LDS) | DOT / cross-lane |
|---|---|---|---|---|---|---|
| `qsa_dense_causal_gqa_kernel<NWARPS>` (qsa_rdna2.cu L1834), NWARPS = GQA group 4 / 6 / 8 | #267 | `NWARPS × 32` = 128 / 192 / 256 | BQ 4 × BN 16, D 256; 25,472 / 29,824 / 34,176 static | 127 / 127 / 132; 0 / 0 | 5 / 4 / 3 (8 / 5 / 3, 5 / 4 / 3) | `fdot2` 128; `ds_bpermute` |
| `mqa_prefill_k` (mono_qsa_decode_rdna2.cu L984) | #267 | 256, `waves_per_eu(4, 8)` | BM 64 × BN 64, KH 64, K row pad 132 halves; 26,176 static | 87; 0 / 0 | 5 (5, 5) | `fdot2` 64 |
| `qsa_compress_groups_kernel<128, CR>` (qsa_rdna2.cu L169-L170) | #264 | no bounds (1,024 default); host launches 128 | 0 | 42–65; **SGPR spill `<128, 8>` 35 → 40, `<128, 16>` 157 → 181** / 0 | VGPR 16 waves/SIMD at 128 threads | none |
| `epi_k` (mono_qsa_decode_rdna2.cu L1397) | #264 | `kThreads` = 192 | 2,560 | 28; SGPR spill 7 → 10 / 0 | — | `ds_bpermute` |
| `build_qsa_metadata_kernel<0..2>` (qsa_metadata_rdna2.cu) | #269 (host) | 1,024 | 0 | 13–21; 0 / 0 (unchanged) | — | none |

0 VGPR spills and 0 scratch on all rows. No `sdot4`, `sdot8`, `udot`, DPP or `permlane` in these kernels.[^q-box][^q-src]

- **Dense causal: source comment vs box.** The kernel comment says "~110 VGPRs, 29 KiB LDS (2 WG/WGP)". The #267 message says "113 VGPR, 29.7 KiB LDS, 0 spills". On the box, group 6 (29,824 B) takes 127 VGPR. That is 8 waves/SIMD, so 5 WG/WGP by VGPR and 4 by LDS. So the box gives 4 WG/WGP for group 6, not the comment's 2.[^q-src][^q-pr267]
- **`mqa_prefill_k`.** The #267 message gives "BM=64, BN=64, 128 VGPR, 0 spills, 2 WGs/CU, 4.0 v_dot2/ds_read_b64". The box gives 87 VGPR, which is 10 waves/SIMD; LDS limits it to 5 WG/WGP.[^q-pr267]
- **Missing kernel.** The #267 message also adds "`qsa_sparse_paged_gqa_bq4_kernel` (D=256, BQ=4, BN=16 …; VLLM_RDNA_QSA_SPARSE_BQ4=0 opts out)", and a comment above `qsa_dense_causal_gqa_kernel` still describes it. No `bq4` symbol exists in `csrc/rocm` at `12e29405` or at `e7dce791`, so it did not survive the rebase.[^q-pr267][^q-src]
- **Pre-existing decode spills (unchanged).** In the MonoKernel MQA decode template `mqa_k<…>` (mono_qsa_decode_rdna2.cu, 83 instantiations), many `LANES_PER_KEY` = 2 / 4 variants sit at the 256-VGPR cap with spills, up to 445 VGPR spills and 1,256 B/lane scratch (`<2, 2, 8, false>`). The same instantiations spill the same way at `315fcb70`. `mqa_k` also uses DPP. This range does not touch it.[^q-box]

## Gates (defaults at `e7dce791`)

| Gate | Default | Picks |
|---|---|---|
| `VLLM_RDNA_QSA_DENSE_CAUSAL` (Python `os.environ`) | `"1"` | dense causal kernel when tokens ≥ 64, head_dim 256, max_seq_len ≤ indexer top-k, not a draft layer, fp16 KV[^q-gate] |
| `VLLM_RDNA_QSA_MQA_PREFILL` (C++ `getenv`) | unset = on | `mqa_prefill_k` when rows ≥ 64; `0` keeps `mqa_k`[^q-mqa] |

## Red flags

- `qsa_compress_groups_kernel<128, 16>`: 181 SGPR spills on clang 17 (157 at `315fcb70`). PR #264 reports ROCm scratch on `<128, 8>` that the box does not reproduce.[^q-pr264]
- Pre-existing `mqa_k` VGPR spills and scratch (decode).

## Sources

[^q-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) (#269), committed 2026-12-07 02:07 Europe/Paris. `qsa_rdna2.cu` and `mono_qsa_decode_rdna2.cu` change in [`b13917f1a126af74fcaefe76ea6145154374cb4d`](https://github.com/opengfx1030/vllm-rdna/commit/b13917f1a126af74fcaefe76ea6145154374cb4d) (#264) and [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d) (#267); `qsa_metadata_rdna2.cu` changes in #269.
[^q-box]: Box device-only compile, clang 17.0.6, of `qsa_rdna2.cu`, `mono_qsa_decode_rdna2.cu` and `qsa_metadata_rdna2.cu` at `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5` and `315fcb7045283f8be0ee1697e64d4ca18f971042`, `-Rpass-analysis=kernel-resource-usage`; harness in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources) (`e7-box`).
[^q-src]: `csrc/rocm/qsa_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [dense causal comment + kernel L1823-L1845](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qsa_rdna2.cu#L1823-L1845), [group dispatch L2632-L2654](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qsa_rdna2.cu#L2632-L2654), [compress launch, 128 threads, L386](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qsa_rdna2.cu#L386), [compress kernel L169-L170](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qsa_rdna2.cu#L169-L170); `csrc/rocm/mono_qsa_decode_rdna2.cu` [`mqa_prefill_k` L978-L990](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mono_qsa_decode_rdna2.cu#L978-L990).
[^q-mqa]: `VLLM_RDNA_QSA_MQA_PREFILL` read @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [csrc/rocm/mono_qsa_decode_rdna2.cu:1221-1229](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mono_qsa_decode_rdna2.cu#L1221-L1229).
[^q-gate]: [vllm/models/qwen4_exp/amd/qsa.py:806-815](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/models/qwen4_exp/amd/qsa.py#L806-L815) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^q-pr267]: Commit message of [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d) (#267): W1-A "qsa_dense_causal_paged_attention_rdna2, 113 VGPR, 29.7 KiB LDS, 0 spills"; W1-B "Add qsa_sparse_paged_gqa_bq4_kernel (D=256, BQ=4, BN=16, …; VLLM_RDNA_QSA_SPARSE_BQ4=0 opts out)"; H3 "2D register-tiled mqa_prefill_k (BM=64, BN=64, 128 VGPR, 0 spills, 2 WGs/CU, 4.0 v_dot2/ds_read_b64) for rows >= 64". The message does not name the compiler.
[^q-pr264]: PR #264 body, <https://github.com/opengfx1030/vllm-rdna/pull/264> (read 2026-12-07 via `gh pr view`), ISA table: `qsa_compress_groups_kernel` "40-45 VGPR, 73-107 SGPR, 0 LDS; `<128,8>`: SGPR spills 34 -> 24 but **20 B scratch (new)**; `<128,16>` 146 SGPR spills (unchanged)"; `qsa_epi::epi_k` "unchanged: 29 VGPR, 107 SGPR, 2.5 KiB LDS, 0 spills, 0 scratch". The box counts go the other way (`<128, 8>` 35 → 40 SGPR spills, 0 scratch; `epi_k` 7 → 10), so the two compilers disagree.
