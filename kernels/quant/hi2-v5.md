---
title: "HI2 v5.0 (hi2v5) A8 kernels on gfx1030"
updated: 2026-12-08
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/ef865a0f71d09d531322634aff742692a9848ccd
  - https://github.com/opengfx1030/vllm-rdna/commit/b31f9a6e3fa2512e4c2f641e034f57255665c4b1
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/quantization/hi2_v5_moe.py
  - https://github.com/opengfx1030/vllm-rdna/pull/265
  - https://github.com/opengfx1030/vllm-rdna/pull/268
  - https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba
---
# HI2 v5.0 (`hi2v5`) A8 kernels on gfx1030

HI2 v5.0 is the HadamardINT2 format revision that #265 (`ef865a0f`, 2026-12-05 Paris) brings up for Qwen4-35B-A3B. It adds dense and MoE A8 paths to `csrc/rocm/hi2_rdna2.cu`: FWHT-rotate the activation, quantize it to int8 per token, then run `sdot4` against int8 codebook values.[^h5-ef86] The HI2 v4 history (Inkling-2 / Hy4-flash) stays in [models/inkling2-mini-hip.md](../models/inkling2-mini-hip.md). #268 (`b31f9a6e`, `gauss_lm_i8` codebook) touches only `hi2_v5_utils.py` and a test, so it adds no device code.[^h5-b31f] Back to [quant formats](README.md).

**Successor:** HI2 v6.0 (`u24_trellis`, #270 @ `c534871d`) is on [hi2-v6.md](hi2-v6.md). It is a separate file (`hi2_v6_rdna2.cu`), chosen only for `format_version == "6.0"` checkpoints. v5 checkpoints still route here, and v6 reuses this page's `hi2v5_transform_i8` kernel and the v4 MoE transforms unchanged.[^h5-c53]

**State at `e7dce791`:** `hi2_rdna2.cu` has no device change after `ef865a0f`.[^h5-tip] Occupancy rule and harness: as in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md) (box clang 17, WG/WGP arithmetic: 64 wave slots and 128 KiB LDS per WGP).[^h5-box]

## Kernels (new or changed in #265)

| Kernel (`__global__` line) | `__launch_bounds__` / `waves_per_eu` | Tile / LDS (B) | VGPR (box) | Spill / scratch (box) | WG/WGP | DOT / cross-lane |
|---|---|---|---|---|---|---|
| `hi2v5_transform_i8_kernel<TILE, BATCHED>` (L2671) | `kXformI8Threads` = 256 / none | TILE 128 / 256 / 512 FWHT; `s_am[8]` = 32 | 33 / 42 / 52 | 0 / **144 B/lane** | 8 | none; `ds_bpermute` 70 / 130 / 250 (`__shfl_xor` butterflies) |
| `hi2v5_dense_gemm_a8_decode_kernel<BM>` (L2801), BM 1 / 2 / 4 / 8 | `(128)` / none | 0 | 23 / 25 / 27 / 31 | 0 / 0 | 16 | `sdot4` 19–152; `ds_bpermute` |
| `hi2v5_dense_gemm_a8_prefill_kernel` (L2947) | `(64)` / none | BM 32 × BK 128: `lds_a[32·128]` + `sh_xsc[32]` = 4,224 | 47 | 0 / **144 B/lane** | 31 | `sdot4` 36 |
| `hi2v5_int8row_lookup_kernel<idx_t>` (L3125) | `(64)` / none | 0 | 27 | 0 / 0 | 32 | none |
| `hi2v5_gate_sigmoid_mul_kernel` (L3194) | `(64)` / none | 12 | 16 | 0 / 0 | 32 | `fdot2` 4; `ds_bpermute` |
| `moe_gemm_a8_direct_splitk_kernel<SPLIT_K>` (L2147), 4 / 8 | `SPLIT_K × 32` = 128 / 256 | 2,048 / 4,096 | 66 | 0 / 0 | 12 / 6 | `sdot4` 56 |
| `moe_reduce_v4_kernel` / `_vec8` (L1245 / L1297) | `kReduceThreads` = 32 | 0 | 10 / 16 | 0 / 0 | 64 | none (adds `expert_ids_flat < 0` EP skip) |

Lines are at `e7dce791`; the decode / prefill / transform kernels are new in #265 (none of the `hi2v5_*` names exist at `315fcb70`).[^h5-src][^h5-box] No `sdot8`, `udot`, DPP or `permlane` in any of them.

**Scratch, clang 17 vs ROCm 7.14.** The box build gives 144 B/lane of scratch on every transform instantiation and on the prefill GEMM. Both kernels keep a private array in registers: `float r_cache[kMaxWaveElems]` with `kMaxWaveElems = 32` in the transform (L2731-L2732) and `int32_t acc[BM]` with BM = 32 in the prefill GEMM (L2997). PR #265 reports "0 SGPR spills, 0 VGPR spills, and 0 scratch bytes" for all of `hi2_rdna2.hip.o` on its ROCm build, with 64–85 VGPR for the transform and 23–109 for decode/prefill.[^h5-pr265] So ROCm promotes these arrays to registers and clang 17 does not. Do not quote the box scratch as a ROCm fact.

## Host routing (defaults at `e7dce791`)

| Gate | Default | Effect |
|---|---|---|
| `VLLM_HI2_FUSED_FORWARD` | `"1"` (raw `os.environ`) | fused A8 MoE forward in `HI2V5MoEMethod`[^h5-fused] |
| `VLLM_HI2_DIRECT_DECODE_MAX_TOKENS` | 24 | with fused on and tokens ≤ 24, use `moe_gemm_a8_direct_splitk_kernel` (no sort / grouping)[^h5-thr][^h5-fused] |
| `VLLM_HI2_PREFILL_MIN_TOKENS` (then `VLLM_INKLING2_HI2_PREFILL_MIN_TOKENS`) | 32 for v5 | decode → prefill kernel switch[^h5-thr] |

These run only under the HI2 v5 quant method (Qwen4-35B-A3B checkpoints). Nothing is selected by `envs.py`.

## Red flags

- **144 B/lane scratch** on the transform and the prefill GEMM (clang 17 only; ROCm reports 0).
- Everything else is ≥ 6 WG/WGP, with 0 spills.

## Sources

[^h5-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) (#269), committed 2026-12-07 02:07 Europe/Paris. `git diff ef865a0f e7dce791 -- csrc/rocm/hi2_rdna2.cu` is empty; `git diff b13917f1 ef865a0f` on the file is +1,274 / −39.
[^h5-ef86]: Commit [`ef865a0f71d09d531322634aff742692a9848ccd`](https://github.com/opengfx1030/vllm-rdna/commit/ef865a0f71d09d531322634aff742692a9848ccd), "feat(rdna2): HI2 v5.0 runtime for Qwen4-35B-A3B (#265)", authored 2026-12-05 17:35 Europe/Paris.
[^h5-b31f]: Commit [`b31f9a6e`](https://github.com/opengfx1030/vllm-rdna/commit/b31f9a6e3fa2512e4c2f641e034f57255665c4b1) (#268, 2026-12-06 15:35 Europe/Paris): `tests/kernels/quantization/test_hi2_v5_rdna2.py` +100, `vllm/model_executor/layers/quantization/utils/hi2_v5_utils.py` +14 / −14; no `csrc` file.
[^h5-src]: `csrc/rocm/hi2_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [transform L2670-L2798](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L2670-L2798), [decode L2801-L2945](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L2801-L2945), [prefill L2947-L3122](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L2947-L3122), [int8row lookup L3125](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L3125), [gate sigmoid mul L3194](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L3194), [direct split-K L2147](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L2147), [reduce L1245-L1297](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L1245-L1297), thread constants [L49-L64](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hi2_rdna2.cu#L49-L64).
[^h5-box]: Box device-only compile, clang 17.0.6, of `hi2_rdna2.cu` at `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5` and `315fcb7045283f8be0ee1697e64d4ca18f971042`, with `-Rpass-analysis=kernel-resource-usage`; full harness description in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources) (`e7-box`). DOT and cross-lane counts are static opcode counts in the `.s`.
[^h5-pr265]: PR #265 body, <https://github.com/opengfx1030/vllm-rdna/pull/265> (read 2026-12-07 via `gh pr view`), ISA table: transform "`64..85` VGPR / `28..36` SGPR / `0..32` B LDS / `0` / `0`"; decode/prefill "`23..109` VGPR"; direct split-K "`67` VGPR / `53` SGPR / `32..2048` B LDS"; "`llvm-readobj --notes` on unbundled `gfx1030` fatbin".
[^h5-fused]: [vllm/model_executor/layers/quantization/hi2_v5_moe.py:359-360](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/quantization/hi2_v5_moe.py#L359-L360) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^h5-thr]: [vllm/model_executor/layers/quantization/hi2_v5_moe.py:52-65](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/quantization/hi2_v5_moe.py#L52-L65) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^h5-c53]: opengfx1030/vllm-rdna `rdna_extras` head [`c534871d9f5023874f28d1007b82b4fbdc04dfba`](https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba) (#270), committed 2026-12-08 13:49 Europe/Paris. `git diff e7dce791392f0280da06e3c1f9bb46c7ea4b84f5 c534871d9f5023874f28d1007b82b4fbdc04dfba -- csrc/rocm/hi2_rdna2.cu` is empty, so the counts on this page still hold at `c534871d`. Routing: `hi2.py` L554–L557 at `c534871d`.
