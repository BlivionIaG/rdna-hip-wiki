---
title: "GEMM and MoE"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af
  - https://github.com/opengfx1030/vllm-rdna/blob/269314ac56eeb10dd03c0418cf1c8cbf8bbdd7fe/csrc/rocm/moe_w4a8_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/skinny_gemms.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/3b59ee16e553168b1e3809c9a141088662171448
  - https://github.com/opengfx1030/vllm-rdna/commit/5c3c0c6f53a3bffc20319de5621f1e560ffa4ab4
  - https://github.com/opengfx1030/vllm-rdna/commit/e131562936f9c6f27c26449b00aaaeeb34159b4c
  - https://github.com/opengfx1030/vllm-rdna/commit/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af
  - https://github.com/opengfx1030/vllm-rdna/commit/3a0786eaa70f37890b729ff4943e5cc9a0cb68c0
  - https://github.com/opengfx1030/vllm-rdna/commit/30b0bd4e3604a6ea678244a0df74e452ac05fee6
  - https://github.com/opengfx1030/vllm-rdna/commit/8bb8ff36cdb2e885553a151a824706d2d920fe3a
  - https://github.com/opengfx1030/vllm-rdna/commit/b74028935393d1e21f73f80f65f506c9ea4639af
  - https://github.com/opengfx1030/vllm-rdna/commit/2436df23358ef8b9397076c0663707ec3dce69bf
  - https://github.com/opengfx1030/vllm-rdna/commit/b56907c4339779d2076f0886532833689aec93ec
  - https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/blob/a63a6b0010fd4e761fb14393e32d3491f4a1460b/csrc/rocm/skinny_gemms.cu
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
updated: 2027-01-01
---
# GEMM and MoE

Dense skinny GEMM / GEMV and fused-MoE GEMM contracts, stock and extras. Back to the [kernels index](../README.md).

| Page | Inner loop | Completeness |
|---|---|---|
| [fp16-moe.md](fp16-moe.md) | native fp16 `fdot2`, fp32 accum | Spec: tiny-M GEMM + grouped prefill; dest grouped prefill kernel (BM 16 × BN 64 × BK 32, 64 thr, 11,648 B LDS) **default on** at ≥ 64 tokens @ `8d141bdc` [^c-8d141bdc] |
| [int8-moe.md](int8-moe.md) | W8A16 `fdot2` / W8A8 `sdot4` | Spec: dual route by expert rows/shape/scales |
| [triton-skinny-gemm.md](triton-skinny-gemm.md) | stock dispatch baseline | Stock gfx1030 = BLAS; LLMM1/wvSplitK gate excludes gfx10 [^f-c6d99ca3-skinny-gemms-cu] |
| [skinny-gemm.md](skinny-gemm.md) | no MFMA; gemv_f16 decode @ `3b59ee16`; MoE int4 `fdot2` @ `5c3c0c6f`; resident MoE @ `e1315629` | gfx1030 dense decode = gemv; resident MoE opt-in M=1..4; `(1,1)` leftover open [^c-3b59ee16][^c-5c3c0c6f][^c-e1315629] `gemv_i8_rdna2` M ≤ 32 (guarded MT 12–32, unroll 1 above MT 8) @ `53f15741`. [^c-53f15741] `gemv_f32acc_rdna2` fixed-order fp32 GEMV (256 thr, 0 LDS, no DOT; 91/102/122 VGPR → 5/4/4 WG/WGP), opt-in `VLLM_RDNA2_GEMV_BF16` / `VLLM_RDNA2_ROUTER_GEMV` @ `b473bbad`. [^c-b473bbad] |
| [w8a8-w8a16-w4a8-gemm.md](w8a8-w8a16-w4a8-gemm.md) | `sdot4` (W8A8 tiles D1–D10, prequant GEMV, W4A8 MoE v2); `fdot2` (W8A16 small-M) | **New @ `e7dce791`**: occupancy table for #265 / #267 / #269 int8-weight GEMMs; clang 17 spills on D1 / D4 / D10 (256 VGPR), D4 and W8A16 large-N tiles ≤ 2 WG/WGP [^c-e7dce791] |
| [rdna2-moe-offload-q32.md](rdna2-moe-offload-q32.md) | unchanged `fdot2`; new Q32 int64 epilogue | MoE expert offload (graph-safe passes, one rounding), deterministic dense W4A16 opt-in, native expert-cache copy opt-in @ `b7402893` [^c-b740-moe] W4A8 cached-expert prefill (opt-in, ≥ 512 tok, fp32 caller accumulator) and **default-on** ping-pong H2D (`VLLM_RDNA_EXPERT_CACHE_PINGPONG=1`, W4A16 Q32 path too); no device-code change @ `ce6a7fd3`. [^c-ce6a7fd3] |
| [gguf-plugin-moe.md](gguf-plugin-moe.md) | out-of-tree GGUF MMQ `moe_q*` (plugin fork, ROCm tile 64×128, 8 warps) | `qwen4exp_gguf` load format; image builds plugin fork for gfx1030 only; 3 kernel defects fixed/worked around @ `b56907c4` [^c-b569-gguf] |
| [../quant/fitq.md](../quant/fitq.md) | FITQ EP MoE: own `sdot4` A8 GEMMs (split-K decode M ≤ 24, `gemm_a8<BM>`, BM32×BN128×BK128 prefill M ≥ 896), **not** `moe_q_gemm`; reuses `moe_align_block_size` + HI2 `moe_prefill_cta_rdna2` | New @ `b71ef50a` (#261), selected only by a `.fitq` checkpoint [^c-b71ef50a] |
| [skinny-gemm.md](skinny-gemm.md) | no MFMA; gemv_f16 decode @ `3b59ee16`; MoE int4 `fdot2` @ `5c3c0c6f`; resident MoE @ `e1315629` | gfx1030 dense decode = gemv; resident MoE opt-in M=1..4; `wvSplitKrc_` `(1,1)` n/a on gfx1030 [^c-3b59ee16][^c-5c3c0c6f][^c-e1315629][^wvsplitkrc-na] |
| [rdna2-moe-offload-q32.md](rdna2-moe-offload-q32.md) | unchanged `fdot2`; new Q32 int64 epilogue | MoE expert offload (graph-safe passes, one rounding), deterministic dense W4A16 opt-in, native expert-cache copy opt-in @ `b7402893` [^c-b740-moe] |
| [radiance-iqr-w2a8.md](radiance-iqr-w2a8.md) | radiance MXFP4 decode `fdot2` / prefill `fdot2` and INT8 `sdot4` / `gemm_nt_f32` tiled32 | **Lock @ radiance `581a9c1c`**: MXFP4 shape kernels, tiled32 `(512, 2)`, i8a8 64×128; HIP files unchanged vs `f8255c35` [^c-rad-gemm] |

## MoE dispatch on gfx1030 (W4A16 / W4A8)

```mermaid
flowchart TD
  R["routed tokens"] --> RES{"VLLM_RDNA_MOE_RESIDENT=1 and<br/>VLLM_RDNA_MOE_RESIDENT_SKINNY=1?<br/>(default off)"}
  RES -- "yes, M host-gated 1..4" --> SK["moe_resident_int4_decode<br/>WG 128, LDS = 4-wave K-reduce only<br/>fdot2"]
  RES -- "no" --> W8{"VLLM_RDNA2_W4A8_SDOT4=1?<br/>resolve_w4a8_moe() is hard-off under resident"}
  W8 -- yes --> MW8["moe_w4a8_gemm_rdna2 · sdot4<br/>BLOCK_M ∈ {1,2,4,8}, 2 KiB LDS A stage<br/>v2 (7773dc62; runtime N tile 128-1024 and flashnext-mtp2 recipe tile 8 / whole K @ 269314ac): BLOCK_M 4/8/16, A window ≤ 32 KiB dynamic LDS<br/>internal Fallback → moe_gptq_gemm_rdna2"]
  W8 -- no --> BSM["_resolve_block_size_m (c6d99ca3)<br/>≤ 4 tokens → 1<br/>≥ VLLM_RDNA2_MOE_BSM_MIN_TOKENS (512) → min(VLLM_RDNA2_MOE_BSM_LARGE, 8)<br/>else 4"]
  BSM --> AL["moe_align_block_size<br/>pads to block_size_m"]
  AL --> MQ["moe_gptq_gemm_rdna2<br/>nibble → (zp + zero_offset) → signed INT4 → × group scale → fdot2<br/>zero_offset 1 GPTQv1 synth · 0 asym 4-bit ckpt zeros (8bb8ff36)"]
  MQ --> ACC{"VLLM_RDNA2_MOE_FP32_ACCUM?"}
  MW8 --> ACC
  ACC -- "off (default)" --> CAS["packed-fp16 CAS-64 into pre-zeroed c"]
  ACC -- "=1 or fp32_accum=True" --> F32["atomicAdd fp32 into persistent scratch + one fp32→fp16 cast<br/>gfx1030: CAS-32 loops, not a native fp32 atomic"]
```

*Built only from the pages: resident decode and dequant order from [quant/w4a16.md](../quant/w4a16.md) (`e1315629`), `block_size_m` resolve from the `c6d99ca3` lock, W4A8 MoE from [quant/w4a8.md](../quant/w4a8.md) (`3a0786ea`), and the accum switch from the "MoE epilogue accum" section of w4a8 (`30b0bd4e`); the runtime `zero_offset` from the `8bb8ff36` lock in quant/w4a16.md. Diagram does not imply a tile size beyond what those pages state.*[^c-e1315629][^c-c6d99ca3][^c-3a0786ea][^c-30b0bd4e][^c-8bb8ff36]

*Update @ `b7402893`:* the accum switch in the diagram now has a third, Q32 integer branch (int64 `[rows, N+1]` + status column, one finalize cast), used by the expert-offload path and the deterministic dense opt-in; the default is still packed-fp16 CAS. See [rdna2-moe-offload-q32.md](rdna2-moe-offload-q32.md).[^c-b740-moe]

*Update @ `7773dc62`:* `VLLM_RDNA_W4A8_KBLOCK` (or tile 16 via `VLLM_RDNA2_W4A8_BLOCK_M`) selects an opt-in v2 W4A8 MoE kernel with a runtime K block and plain-store or batched-CAS epilogue; defaults keep the shipped kernel. See [quant/w4a8.md](../quant/w4a8.md).[^c-7773-moe]

*Update @ `269314ac`:* v2 now takes a runtime N tile (`VLLM_RDNA_W4A8_NTILE`, 128-1024 columns, block = N/4 threads, launch bounds still 256), and the `flashnext-mtp2` recipe turns v2 on with tile 8 and whole K; C++ defaults still keep the shipped kernel. See [quant/w4a8.md](../quant/w4a8.md).[^c-2693-moe]

## Sources

Index rows summarise the linked pages; each page carries its own footnoted primary sources. Footnotes below back the diagram and any claim made on this index itself.

[^f-c6d99ca3-skinny-gemms-cu]: opengfx1030/vllm-rdna `csrc/rocm/skinny_gemms.cu` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/skinny_gemms.cu).
[^c-3b59ee16]: opengfx1030/vllm-rdna commit [`3b59ee16`](https://github.com/opengfx1030/vllm-rdna/commit/3b59ee16e553168b1e3809c9a141088662171448) (2026-09-18) — "feat(rocm): opt-in leap T44b rdna_ar (VRAM flags + wedge check) (#13)".
[^c-5c3c0c6f]: opengfx1030/vllm-rdna commit [`5c3c0c6f`](https://github.com/opengfx1030/vllm-rdna/commit/5c3c0c6f53a3bffc20319de5621f1e560ffa4ab4) (2026-09-14) — "docs(rdna2): 27B AWQ bench matrix (1k/512 + 16k/1k at c=1/4/8)".
[^c-e1315629]: opengfx1030/vllm-rdna commit [`e1315629`](https://github.com/opengfx1030/vllm-rdna/commit/e131562936f9c6f27c26449b00aaaeeb34159b4c) (2026-09-23) — "Merge pull request #17 from GeorgeMA-Strong/codex/v620-baseline-port-20260922".
[^c-c6d99ca3]: opengfx1030/vllm-rdna commit [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/commit/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af) (2026-10-06) — "fix(rdna2): HC HIP stream correctness + MoE prefill tile".
[^c-3a0786ea]: opengfx1030/vllm-rdna commit [`3a0786ea`](https://github.com/opengfx1030/vllm-rdna/commit/3a0786eaa70f37890b729ff4943e5cc9a0cb68c0) (2026-09-30) — "merge(rdna2): land w4a8-wiring onto rdna_extras (W4A8 opt-in; W4A16 default unchanged)".
[^c-30b0bd4e]: opengfx1030/vllm-rdna commit [`30b0bd4e`](https://github.com/opengfx1030/vllm-rdna/commit/30b0bd4e3604a6ea678244a0df74e452ac05fee6) (2026-10-01) — "test(exl3): backport loader unit tests + mul1 tile reformat".
[^c-8bb8ff36]: opengfx1030/vllm-rdna commit [`8bb8ff36`](https://github.com/opengfx1030/vllm-rdna/commit/8bb8ff36cdb2e885553a151a824706d2d920fe3a) (2026-10-14 11:45 Europe/Paris) — "Merge pull request #98 from opengfx1030/feat/rdna2-moe-asym-zp", merging [`6f5edc41`](https://github.com/opengfx1030/vllm-rdna/commit/6f5edc41a1d7eef6451d3a7b758284bbe7e2c23f) "feat(rdna2): native W4A16 MoE for asymmetric compressed-tensors checkpoints". `compare 15e9e7ad...8bb8ff36` touches `csrc/rocm/moe_q_gemm_rdna2.cu` (+18/−14), `moe_w4a8_rdna2.cu` (+1/−1), `ops.h`, `torch_bindings.cpp`, two compressed-tensors MoE Python files, `_custom_ops.py` and one test; no `CMakeLists.txt` change.
[^c-b740-moe]: dest tip [`b7402893`](https://github.com/opengfx1030/vllm-rdna/commit/b74028935393d1e21f73f80f65f506c9ea4639af); PR #146 [`2436df23`](https://github.com/opengfx1030/vllm-rdna/commit/2436df23358ef8b9397076c0663707ec3dce69bf) and PR #147.
[^c-2693-moe]: `csrc/rocm/moe_w4a8_rdna2.cu` @ `269314ac56eeb10dd03c0418cf1c8cbf8bbdd7fe` L671-L813 and `tools/rdna/recipes/flashnext-mtp2.env` L50-L58. https://github.com/opengfx1030/vllm-rdna/blob/269314ac56eeb10dd03c0418cf1c8cbf8bbdd7fe/csrc/rocm/moe_w4a8_rdna2.cu#L671-L813 ; https://github.com/opengfx1030/vllm-rdna/blob/269314ac56eeb10dd03c0418cf1c8cbf8bbdd7fe/tools/rdna/recipes/flashnext-mtp2.env#L50-L58
[^c-7773-moe]: `csrc/rocm/moe_w4a8_rdna2.cu` @ `7773dc6230f91fae56c50d69bb9c1e4ebdacdf83` L641-L792. https://github.com/opengfx1030/vllm-rdna/blob/7773dc6230f91fae56c50d69bb9c1e4ebdacdf83/csrc/rocm/moe_w4a8_rdna2.cu#L641-L792
[^c-b569-gguf]: opengfx1030/vllm-rdna commit [`b56907c4`](https://github.com/opengfx1030/vllm-rdna/commit/b56907c4339779d2076f0886532833689aec93ec) (2026-11-16) — "Merge pull request #189: Image: build the GGUF plugin fork; flashnext-gguf-mtp0 recipe; README and serving docs".
[^c-8d141bdc]: opengfx1030/vllm-rdna merge [`8d141bdc`](https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (2026-11-27 08:45 Paris), merge of #229; range [`93c59de2...8d141bdc`](https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e) merges #221, #222, #224, #225, #228, #229. HIP changes are in `9a706f6a` + `cda6ef6e` (#221) and `750bbc8e` (#222). Launch bounds, LDS arithmetic and per-line permalinks are on the linked pages.
[^c-53f15741]: opengfx1030/vllm-rdna merge [`53f15741`](https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf) (2026-11-27 16:59 Paris), merge of #227; range [`71299d56...53f15741`](https://github.com/opengfx1030/vllm-rdna/compare/71299d56b2526dc4df8c74d261d0c57c39865dd2...53f157410b1ef2768ec59d74ac83a0ff4456b9cf).
[^c-b473bbad]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d) (2026-11-30 07:50 Paris, #232); range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits). Launch bounds, LDS arithmetic, PR-quoted ROCm 7.14.0 VGPR counts and per-line permalinks are on the linked pages.
[^c-ce6a7fd3]: opengfx1030/vllm-rdna `rdna_extras` head [`ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5) (2026-11-30 13:08 Paris, #247; #243 merged as `abd24788` at 12:45); range [`b473bbad...ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/compare/b473bbad84b8a6658a2884828ca1b1cb5738c00d...ce6a7fd312265a3b9a513c1645390ff60d02e9f5) (2 commits). Launch bounds, LDS arithmetic, PR-quoted ROCm 7.14.0 VGPR counts and per-line permalinks are on the linked pages.
[^c-b71ef50a]: opengfx1030/vllm-rdna `rdna_extras` head [`b71ef50a`](https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af) (squash of #261, 2026-12-03 12:09 Paris); range [`01ff11c8...b71ef50a`](https://github.com/opengfx1030/vllm-rdna/compare/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0...b71ef50a066e479418fb64b106e26174e2f067af).
[^c-e7dce791]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), "perf(rdna2): MixedStepController, prefill fusions, W8A16 small-M, and adaptive MTP concurrency (rebased #262 onto rdna_extras) (#269)", committed 2026-12-07 02:07 Europe/Paris; range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) = #264, #265, #266, #268, #267, #269. Box clang 17 occupancy counts are on the linked pages.
[^wvsplitkrc-na]: dest `csrc/rocm/skinny_gemms.cu` @ `a63a6b0010fd4e761fb14393e32d3491f4a1460b`: L1364 `#if defined(__gfx950__)`, L1368-L1369 `amdgpu_waves_per_eu(1, 1)` on `wvSplitKrc_`; L1840-L1848 `#else` `UNREACHABLE_CODE` stub with no attribute and no `launch_bounds`; L1849 stale `#endif  // defined(__HIP__GFX9__)` comment. https://github.com/opengfx1030/vllm-rdna/blob/a63a6b0010fd4e761fb14393e32d3491f4a1460b/csrc/rocm/skinny_gemms.cu#L1364-L1369 ; https://github.com/opengfx1030/vllm-rdna/blob/a63a6b0010fd4e761fb14393e32d3491f4a1460b/csrc/rocm/skinny_gemms.cu#L1840-L1849
[^c-rad-gemm]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) vs [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3). Launch bounds on the linked page.
