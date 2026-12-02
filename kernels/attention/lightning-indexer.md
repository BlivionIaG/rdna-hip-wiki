---
title: "Lightning Indexer HIP — silicon / HIP contract"
sources:
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu
  - https://github.com/BlivionIaG/vllm/blob/9a344444645f34b3fb7306fde78d68df2c716078/csrc/rocm/indexer_paged_mqa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu
---
# Lightning Indexer HIP — silicon / HIP contract

## Update at dest `rdna_extras` @ `8b61c6ae` (checked 2026-12-02)

| Item | State at `8b61c6ae` |
|---|---|
| Decode heads | `paged_mqa_logits_decode_rdna2` now dispatches **H = 16** (D = 128) as well as H = 64, using the same kernel template `<128, 16, 256, 32>`. The H = 16 branch is under `#if defined(__gfx1030__) \|\| !defined(__HIP_DEVICE_COMPILE__)`. Consumer: the Hy4-flash compressed indexer (16 heads × 128).[^8b6-i-h16] *Historical @ `1f74ef02f3b32ed4675ace360c4a53664e852646`: H = 64 only (`TORCH_CHECK` "only supports H=64, D=128").* |
| H = 16 occupancy | 256 thr (8 waves). LDS = q 16·64·4 = 4,096 + k 32·65·4 = 8,320 + scale 128 + red 8·32·4 = 1,024 → **13,568 B**. 72 VGPR (PR #253, ROCm 7.14) → 80 → 12 waves/SIMD → **6 WG/WGP** (VGPR; slots 8, LDS 9). `HEADS_PER` = 16 / 8 = 2 per group.[^8b6-i-lds][^8b6-i-pr] |
| Inner product | Unchanged: `fdot2` (decode and prefill). Apart from the H = 16 branch, the hunks in this range are clang-format, plus a `C10_CUDA_KERNEL_LAUNCH_CHECK()` after the H = 64 launch.[^8b6-i-h16] |
| Top-k (Hy4 IndexPool) | Logits → `mask_and_pack_keys` (int64 `(ordered logit, 0x7FFFFFFF − col)`, ties → lower col) → **`torch.topk` int64**, unsorted, `count ≤ 1024` → `expand_groups<P2>` (LDS bitonic sort of group ids, Hillis–Steele scan, group → `ratio` token ids + tail). P2 = 1024 uses 8,192 B LDS in a 32-wave WG → 2 WG/WGP. Details: [hy4-flash-hip.md](../models/hy4-flash-hip.md).[^8b6-i-topk] |
| DSv4 top-k | Still not re-traced *(unsourced)*. |

## Current state at dest `rdna_extras` @ `1dc3bac4` (checked 2026-10-11)

| Item | State at `1dc3bac4` |
|---|---|
| File | `indexer_paged_mqa_rdna2.cu` is **not** in dest. The indexer kernels are `csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu`, built in the gfx1030 CMake list.[^idx-tip-file][^idx-tip-cmake] |
| Ops | `paged_mqa_logits_decode_rdna2` (decode, paged) and `mqa_logits_prefill_rdna2` (ragged prefill, fused and tiled).[^idx-tip-bind] |
| Inner product | `__builtin_amdgcn_fdot2` in both the decode and the prefill kernel, not the scalar `half2float` FMA described below.[^idx-tip-file] |
| Selection | Used when the op is registered (`rdna_ops.has_paged_mqa_logits()` / `has_mqa_logits_prefill()`); no env gate found.[^idx-tip-sel] |
| Top-k | Not re-traced at this tip *(unsourced)*. |

Everything below describes the BlivionIaG archive file at `9a344444` and is historical.


Historical (BlivionIaG `9a344444`): `indexer_paged_mqa_rdna2.cu`. **Incomplete.** H/D specialization open; topk is still `torch.topk`.[^f-9a344444-indexer-paged-mqa-rdna2-cu]

Decode MQA logits over the paged indexer cache. Inner product in the dump is scalar `__half2float(q)*__half2float(k)` — same “unpack then FMA” shape as MLA, not `fdot2` / `sdot4`. No MFMA.[^f-9a344444-indexer-paged-mqa-rdna2-cu]

Not the DSv4 sparse MLA kernel. Not FA. Occupancy still first.[^f-9a344444-indexer-paged-mqa-rdna2-cu]

## Sources

[^f-9a344444-indexer-paged-mqa-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/indexer_paged_mqa_rdna2.cu` @ [`9a344444`](https://github.com/BlivionIaG/vllm/blob/9a344444645f34b3fb7306fde78d68df2c716078/csrc/rocm/indexer_paged_mqa_rdna2.cu).
[^idx-tip-file]: `csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu` (`paged_mqa_logits_decode_kernel` L65 with `fdot2` at L179; `mqa_logits_prefill_kernel` L307 with `fdot2` at L415), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu
[^idx-tip-cmake]: gfx1030 append list in `CMakeLists.txt` (DeepSeek-V4 RDNA kernels), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/CMakeLists.txt#L1546-L1550
[^idx-tip-bind]: `paged_mqa_logits_decode_rdna2` / `mqa_logits_prefill_rdna2` in `csrc/rocm/torch_bindings.cpp`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/torch_bindings.cpp#L349-L362
[^idx-tip-sel]: `has_paged_mqa_logits` / `has_mqa_logits_prefill` in `vllm/models/deepseek_v4/amd/rdna/ops.py` and their use in `vllm/v1/attention/ops/rocm_aiter_mla_sparse.py`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/models/deepseek_v4/amd/rdna/ops.py#L28-L41 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/v1/attention/ops/rocm_aiter_mla_sparse.py#L780-L800
[^8b6-i-h16]: [csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu:261-301](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu#L261-L301) @ `8b61c6ae`; range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a).
[^8b6-i-lds]: Shared arrays [indexer_mqa_logits.cu:76-100](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/dsv4/indexer_mqa_logits.cu#L76-L100).
[^8b6-i-pr]: PR [#253](https://github.com/opengfx1030/vllm-rdna/pull/253) kernel table: "`72` VGPR (`H=16`), `52` SGPR, `13568B` LDS, `0` spills" (author, ROCm 7.14).
[^8b6-i-topk]: [csrc/rocm/rdna/hy4/indexpool_rdna2.cu:520-624](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L520-L624), host [L942-L995](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/indexpool_rdna2.cu#L942-L995).
