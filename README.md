---
title: "RDNA HIP wiki"
updated: 2026-12-08
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042
  - https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/commit/f860168a8418fb6054deb66e6e1b35cc99597005
  - https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af
  - engine/README.md
  - silicon/README.md
  - kernels/README.md
  - frameworks/README.md
  - toolchain/README.md
  - toolchain/pin/README.md
  - fork/README.md
  - fork/branches.md
  - fork/pr-lifecycle.md
  - https://github.com/ROCm/ROCm/commit/830cc1b5e90d7da1b07e39113d7a5c95f3e687a1
  - https://github.com/opengfx1030/vllm-rdna
  - https://github.com/opengfx1030/vllm-rdna/pull/47
  - https://github.com/opengfx1030/vllm-rdna/commit/64d59b8942d3b982f1d91f0f3e625dfda4418106
  - https://github.com/opengfx1030/vllm-rdna/commit/fbe84e9411abcd229bd836deffe23f92176b978e
  - https://github.com/vllm-project/vllm/releases/tag/v0.31.0
  - https://github.com/vllm-project/vllm/releases/tag/v0.34.0
  - https://github.com/vllm-project/vllm/commit/62d4bc3c7e33b1b6c906e233e6af2d3506c482ca
  - https://github.com/opengfx1030/vllm-rdna/commit/2bf779784d938e2981c56405f2586c3623e20b7e
  - https://github.com/opengfx1030/vllm-rdna/commit/ea8aa2418e6373de1537fa56e4ae0911ef6162a6
  - https://github.com/users/BlivionIaG/projects/4
  - https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba
---

# RDNA HIP wiki

Notes for writing HIP kernels and serving LLMs on **gfx1030** (RDNA 2, Radeon PRO V620), with the gfx1100 delta where the work overlaps.[^engine][^silicon] This page is only an index. Each folder README and topic page carries its own footnotes and `## Sources` section.[^silicon][^engine]

## Live pins

- **ROCm:** the live dest pin is ROCm **7.14.0**. The tag `rocm-7.14.0` on `ROCm/ROCm` is commit `830cc1b5`.[^pin][^tag7140] Newer ROCm docs (7.14.1, 10.1.0) are tracked on that page and do not move the pin.[^pin]
- **Fork dest:** branch `rdna_extras` on [`opengfx1030/vllm-rdna`](https://github.com/opengfx1030/vllm-rdna), the repo's default branch. It is on upstream vLLM **v0.34.0** since merge [`2bf77978`](https://github.com/opengfx1030/vllm-rdna/commit/2bf779784d938e2981c56405f2586c3623e20b7e) (2026-11-18), and the live tip read on 2026-12-08 ~20:40 Paris is [`c534871d`](https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba), the squash of PR #270 (HI2 v6.0 `u24_trellis` and the new `hi2_v6_rdna2.cu`, CMake +2; see [kernels/quant/hi2-v6.md](kernels/quant/hi2-v6.md)), after the CI-only `b3a6cade`.[^repo][^v034merge][^livetip13] *(Historical: the 2026-12-07 ~10:30 Paris read was [`e7dce791`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), the squash of PR #269. It comes after #264, #265, #266, #268 and #267 since `315fcb70`: Qwen4-35B-A3B TP4 bring-up, HI2 v5, the new `qwen_vit_rdna2.cu` (the only CMake change, +2), Flash-Next prefill kernels, W8A16 small-M, PLE and GDN `pipe32`. See [kernels/README.md](kernels/README.md#silicon-tip-watermark) and the new pages [kernels/quant/hi2-v5.md](kernels/quant/hi2-v5.md), [kernels/gemm-moe/w8a8-w8a16-w4a8-gemm.md](kernels/gemm-moe/w8a8-w8a16-w4a8-gemm.md), [kernels/attention/qsa-prefill-rdna2.md](kernels/attention/qsa-prefill-rdna2.md) and [kernels/models/qwen4-35b-a3b-hip.md](kernels/models/qwen4-35b-a3b-hip.md)[^livetip12]; the 2026-12-04 ~13:05 read was [`315fcb70`](https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042), the squash of PR #257 (`fa_rdna2.cu` split into `fa_rdna2_{cache,decode,int4,legacy,prefill}.cu` + three headers, `KVStorageTraits` layout policy, frozen `RdnaAttnConfig`; same launch attributes, LDS and hot-loop ISA, D = 256 FP16/BF16 prefill no longer spills; see [silicon/attention/fa-gqa.md](silicon/attention/fa-gqa.md))[^livetip11]; the previous tip [`32d4cd85`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123), the squash of PR #256 (`fa_rdna2` GQA prefill and `int8_fp16_block` prefill rewrite: 2D register tile, fdot2 PV, `sdot4` PV on INT8 KV only, two-stage buffering, CTA swizzle; see [kernels/attention/kv-int8.md](kernels/attention/kv-int8.md))[^livetip10]; the intermediate tip [`f860168a`](https://github.com/opengfx1030/vllm-rdna/commit/f860168a8418fb6054deb66e6e1b35cc99597005) (#263, FITQ DFlash2 drafter loading) changed Python, tests and a recipe only, no `csrc/`[^livetip10]; the 2026-12-03 ~12:50 read was [`b71ef50a`](https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af), the squash of PR #261 (native FITQ v1: new `csrc/rocm/fitq_rdna2.cu`, gfx1030-only `sdot4` kernels, `.fitq` loader, EP MoE, int8row PLE; see [kernels/quant/fitq.md](kernels/quant/fitq.md))[^livetip9]; the 2026-12-03 ~09:57 read was [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0), the squash of PR #258 (4 commits since `8b61c6ae`: #254 opt-in QSA KV host streaming, #260 tools only, #259 dense INT8 scratch aliasing fix, #258 Hy4-flash prefill kernels + 2-shot AR in the Hy4 recipe)[^livetip8]; the 2026-12-02 ~14:45 read was [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a), the squash of PR #253 (#252 HI2 clamped SwiGLU + `kv_b_proj` shadow exclusion, #253 Hy4-flash HIP port + INT8 UVA Engram)[^livetip7]; the intermediate tip [`1f74ef02`](https://github.com/opengfx1030/vllm-rdna/commit/1f74ef02f3b32ed4675ace360c4a53664e852646) (#248, #249, #251 since `ce6a7fd3`) carried no HIP kernel change[^livetip7]; the 2026-11-30 ~13:50 read was [`ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5), the squash of PR #247[^livetip6]; the 2026-11-30 ~10:00 read was [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), the squash of PR #232[^livetip5]; the 2026-11-27 ~17:50 read was [`53f15741`](https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf), the merge of PR #227[^livetip4]; the 2026-11-27 morning read was `8d141bdc`, the merge of PR #229, then [`71299d56`](https://github.com/opengfx1030/vllm-rdna/commit/71299d56b2526dc4df8c74d261d0c57c39865dd2) (#226)[^livetip3]; the 2026-11-25 read was `ea8aa241`, the merge of PR #211.[^livetip2])* Kernel pages carry their own per-page tip (for example [kernels/models/inkling2-mini-hip.md](kernels/models/inkling2-mini-hip.md) has sections read at `ea8aa241`, `93c59de2`, `8d141bdc` and `b473bbad`; [kernels/attention/kv-int4-fp16-block.md](kernels/attention/kv-int4-fp16-block.md), [kernels/attention/kv-int8.md](kernels/attention/kv-int8.md), [kernels/quant/w4a16.md](kernels/quant/w4a16.md) and [kernels/quant/w8a8.md](kernels/quant/w8a8.md) have `b473bbad` sections; [kernels/quant/w8a8.md](kernels/quant/w8a8.md), [kernels/gemm-moe/rdna2-moe-offload-q32.md](kernels/gemm-moe/rdna2-moe-offload-q32.md) and [kernels/quant/w4a8.md](kernels/quant/w4a8.md) have `ce6a7fd3` sections; [kernels/models/hy4-flash-hip.md](kernels/models/hy4-flash-hip.md) and [silicon/interconnect/engram-uva-pcie.md](silicon/interconnect/engram-uva-pcie.md) are new at `8b61c6ae`, and [kernels/models/inkling2-mini-hip.md](kernels/models/inkling2-mini-hip.md), [kernels/quant/rdna-hint-flex.md](kernels/quant/rdna-hint-flex.md), [kernels/quant/w8a8.md](kernels/quant/w8a8.md), [kernels/attention/mla-sparse.md](kernels/attention/mla-sparse.md) and [kernels/attention/lightning-indexer.md](kernels/attention/lightning-indexer.md) have `8b61c6ae` sections; [kernels/models/hy4-flash-hip.md](kernels/models/hy4-flash-hip.md), [kernels/models/qwen4exp-flash-next-hip.md](kernels/models/qwen4exp-flash-next-hip.md), [kernels/attention/mla-sparse.md](kernels/attention/mla-sparse.md), [kernels/attention/lightning-indexer.md](kernels/attention/lightning-indexer.md), [kernels/quant/w8a8.md](kernels/quant/w8a8.md), [silicon/interconnect/engram-uva-pcie.md](silicon/interconnect/engram-uva-pcie.md) and [silicon/interconnect/rdna-allreduce.md](silicon/interconnect/rdna-allreduce.md) have `01ff11c8` sections; [kernels/quant/fitq.md](kernels/quant/fitq.md) is new at `b71ef50a`, and [kernels/quant/w8a8.md](kernels/quant/w8a8.md) and [kernels/models/qwen4exp-flash-next-hip.md](kernels/models/qwen4exp-flash-next-hip.md) carry a `b71ef50a` rows-per-step correction of the #259 window; [silicon/attention/fa-gqa.md](silicon/attention/fa-gqa.md), [silicon/attention/fa-occupancy.md](silicon/attention/fa-occupancy.md), [kernels/attention/kv-int8.md](kernels/attention/kv-int8.md) and [kernels/attention/kv-int4-fp16-block.md](kernels/attention/kv-int4-fp16-block.md) have `32d4cd85` and `315fcb70` sections; [kernels/linear-attn/gdn-prefill.md](kernels/linear-attn/gdn-prefill.md), [kernels/quant/w8a8.md](kernels/quant/w8a8.md), [kernels/quant/w8a16.md](kernels/quant/w8a16.md), [kernels/quant/w4a8.md](kernels/quant/w4a8.md), [kernels/quant/rdna-hint-flex.md](kernels/quant/rdna-hint-flex.md), [kernels/linear-attn/causal-conv1d.md](kernels/linear-attn/causal-conv1d.md), [kernels/gemm-moe/skinny-gemm.md](kernels/gemm-moe/skinny-gemm.md), [kernels/models/inkling2-mini-hip.md](kernels/models/inkling2-mini-hip.md) and [kernels/models/qwen4exp-flash-next-hip.md](kernels/models/qwen4exp-flash-next-hip.md) have `e7dce791` sections).[^livetip6][^livetip7][^livetip8]
  - *Historical (2026-10-12):* the branch was on upstream **v0.31.0** since PR #47, and the fork pages were pinned to tip [`64d59b89`](https://github.com/opengfx1030/vllm-rdna/commit/64d59b8942d3b982f1d91f0f3e625dfda4418106), the merge of PR #84. [fork/branches.md](fork/branches.md) is still written at `64d59b89`.[^branches][^pr47][^v031][^livetip]
- **Silicon contract:** gfx1030 has packed DOT only (`fdot2` / `sdot4`), with no WMMA, MFMA or FP8. gfx1100 has WMMA, and the two ship as separate fatbins.[^engine]
- **Tickets:** GitHub Project 4 "GFX1030 inference" (private) and the Linear project **V620 inference** in team UNC.[^prlife]

## Map

```mermaid
flowchart LR
  root["rdna-hip-wiki"]
  root --> silicon["silicon/<br/>how gfx1030 works, what HIP controls"]
  root --> kernels["kernels/<br/>format contracts for our HIP kernels"]
  root --> engine["engine/<br/>vLLM / SGLang dispatch and serving"]
  root --> fork["fork/<br/>opengfx1030/vllm-rdna branches, locks, PRs"]
  root --> toolchain["toolchain/<br/>ROCm pin, compiler, runtime, libraries"]
  root --> frameworks["frameworks/<br/>other kernel languages, harvested for ideas"]
  silicon -.-> kernels
  kernels -.-> engine
  engine -.-> fork
  toolchain -.-> fork
  frameworks -.->|"re-implemented in HIP"| kernels
```

The arrows are reading order, not ownership: hardware facts in `silicon/` feed the format contracts in `kernels/`, which the engine pages dispatch, and the fork pages record what landed.[^silicon][^kernels][^fork] Framework ideas are re-implemented in HIP rather than shipped.[^frameworks]

## silicon/

[silicon/README.md](silicon/README.md): how gfx1030 (RDNA 2, Navi 21, V620) works and what HIP can control.[^silicon]

| Topic | Folder |
|---|---|
| CU / WGP layout, VALU and packed DOT, cache hierarchy | [arch-and-memory/](silicon/arch-and-memory/README.md) |
| LDS banks, padding vs swizzle, tile seeds | [lds-and-tiles/](silicon/lds-and-tiles/README.md) |
| Occupancy limiters and effective occupancy | [occupancy/](silicon/occupancy/README.md) |
| waitcnt, builtins, codegen, graph capture | [hip-craft/](silicon/hip-craft/README.md) |
| `fa_rdna2` budget, GQA dispatch, FlashKDA | [attention/](silicon/attention/README.md) |
| Silicon side of EXL3, mxfp4, W4A16 K_STEP | [formats/](silicon/formats/README.md) |
| PCIe 4.0, RCCL, P2P, all-reduce, hetero MoE | [interconnect/](silicon/interconnect/README.md) |
| Third-party kernels and forks, Take / Leave | [external-projects/](silicon/external-projects/README.md) |
| V340L (gfx900) notes | [other-hardware/](silicon/other-hardware/README.md) |

## kernels/

[kernels/README.md](kernels/README.md): format contracts for the HIP kernels we write, and which DOT each format uses. Engine dispatch is not here.[^kernels]

| Topic | Folder |
|---|---|
| Weight / activation formats: pack, dequant, DOT | [quant/](kernels/quant/README.md) |
| Skinny GEMM / GEMV and fused-MoE GEMM | [gemm-moe/](kernels/gemm-moe/README.md) |
| Attention kernels, KV INT8, Sage QK, sparse MLA, indexer | [attention/](kernels/attention/README.md) |
| GDN decode / prefill, causal conv1d, FlashKDA | [linear-attn/](kernels/linear-attn/README.md) |
| HIP glue replacing Triton JIT (RMSNorm, AOT list) | [aot-glue/](kernels/aot-glue/README.md) |
| Model-specific HIP glue | [models/](kernels/models/README.md) |
| Read-only reviews of other gfx1030 trees | [overlays/](kernels/overlays/README.md) |

## engine/

[engine/README.md](engine/README.md): vLLM / SGLang dispatch, scheduling, attention, KV, MoE, spec decoding and multi-GPU serving on gfx1030. Owned by LLM_Inference_specialist.[^engine] The topic folders have no README of their own; each link goes to its section of the engine index.

| Topic | Section |
|---|---|
| One-page verdict and coverage map | [overview/](engine/README.md#overview--overview) |
| Stock vLLM / SGLang on gfx1030 and what the fork adds | [serving-stack/](engine/README.md#serving-stack--serving-stack) |
| Stock Triton / ROCM_ATTN baseline before HIP A/B | [stock-baseline/](engine/README.md#stock-baseline--stock-baseline) |
| Prefill vs decode, batching, prefix caching | [scheduling/](engine/README.md#scheduling--scheduling) |
| `fa_rdna2` dispatch, Sage QK, KDA | [attention/](engine/README.md#attention--attention) |
| KV quantization and offload | [kv-cache/](engine/README.md#kv-cache--kv-cache) |
| MoE offload and placement | [moe/](engine/README.md#moe--moe) |
| Quant formats as the engine sees them | [quant-formats/](engine/README.md#quant-formats--quant-formats) |
| Spec decoding, MTP | [spec-decoding/](engine/README.md#spec-decoding--spec-decoding) |
| P/D disaggregation, all-to-all | [multi-gpu/](engine/README.md#multi-gpu--multi-gpu) |
| llama.cpp, ExLlama and other engines | [alt-engines/](engine/README.md#alt-engines--alt-engines) |
| Run recipes per model | [run-recipes/](engine/README.md#run-recipes--run-recipes) |
| Dated digests (not the contract) | [notes/](engine/notes/README.md) |

## fork/

[fork/README.md](fork/README.md): the gfx1030 vLLM fork `opengfx1030/vllm-rdna`. Owned by VLLM_FORK_Manager.[^fork]

| Page | What it answers |
|---|---|
| [branches.md](fork/branches.md) | Which branch is dest, the 0.28 line, version-port branches |
| [serve-locks.md](fork/serve-locks.md) | What every gfx1030 serve keeps fixed |
| [pr-lifecycle.md](fork/pr-lifecycle.md) | Draft PR, review gates, merge, tracking |
| [dispatch.md](fork/dispatch.md) | How a gfx1030 layer picks its kernel |

## toolchain/

[toolchain/README.md](toolchain/README.md): the ROCm pin, compiler, HIP runtime, math libraries and RCCL gates. Owned by ROCM_specialist.[^toolchain]

| Topic | Folder |
|---|---|
| Live 7.14.0 pin, docs status, host DRM gate | [pin/](toolchain/pin/README.md) |
| `hipcc`, `--offload-arch`, compiler bugs | [compiler/](toolchain/compiler/README.md) |
| HIP allocator, graphs, VMM hang | [runtime/](toolchain/runtime/README.md) |
| rocBLAS, hipBLASLt, MIOpen, Tensile, CK | [libraries/](toolchain/libraries/README.md) |
| RCCL arch gating and env knobs | [comms/](toolchain/comms/README.md) |
| rocjitsu, `amd-smi`, `tune_rocblas` | [tools/](toolchain/tools/README.md) |
| Dated pin scans and domain passes | [log/](toolchain/log/README.md) |

## frameworks/

[frameworks/README.md](frameworks/README.md): other kernel languages, compilers and runtimes read for ideas. Nothing here ships in vllm-rdna unless it is already contracted (Triton).[^frameworks]

| Topic | Folder |
|---|---|
| Mojo / Modular MAX sandbox | [mojo-max/](frameworks/mojo-max/README.md) |
| Triton, TileLang, IREE, TVM, Pallas, Inductor, CuTe | [portable/](frameworks/portable/README.md) |

## Start here

1. [silicon/arch-and-memory/architecture.md](silicon/arch-and-memory/architecture.md): CU / WGP / caches
2. [silicon/hip-craft/hip-craft.md](silicon/hip-craft/hip-craft.md): waitcnt, occupancy workflow, builtins
3. [kernels/quant/w4a16.md](kernels/quant/w4a16.md): W4A16 format contract
4. [silicon/attention/fa-occupancy.md](silicon/attention/fa-occupancy.md): `fa_rdna2` launch bounds and LDS
5. [engine/overview/full-map.md](engine/overview/full-map.md): one-page engine verdict and technique table
6. [fork/serve-locks.md](fork/serve-locks.md): what a gfx1030 serve keeps fixed
7. [toolchain/pin/README.md](toolchain/pin/README.md): the live ROCm pin

## Sources

[^silicon]: In-repo: [silicon/README.md](silicon/README.md)
[^kernels]: In-repo: [kernels/README.md](kernels/README.md)
[^engine]: In-repo: [engine/README.md](engine/README.md), intro and "Dest" paragraph
[^fork]: In-repo: [fork/README.md](fork/README.md)
[^toolchain]: In-repo: [toolchain/README.md](toolchain/README.md)
[^frameworks]: In-repo: [frameworks/README.md](frameworks/README.md)
[^pin]: In-repo: [toolchain/pin/README.md § Live dest](toolchain/pin/README.md#live-dest)
[^tag7140]: GitHub tag `rocm-7.14.0` on `ROCm/ROCm`, commit `830cc1b5e90d7da1b07e39113d7a5c95f3e687a1`: <https://github.com/ROCm/ROCm/commit/830cc1b5e90d7da1b07e39113d7a5c95f3e687a1>
[^branches]: In-repo: [fork/branches.md § Dest](fork/branches.md#dest-rdna_extras-current)
[^repo]: Repo and default branch `rdna_extras`: <https://github.com/opengfx1030/vllm-rdna>
[^pr47]: PR #47 "[RDNA2] Port rdna_extras onto vLLM v0.31.0": <https://github.com/opengfx1030/vllm-rdna/pull/47>
[^v031]: Upstream release `v0.31.0`: <https://github.com/vllm-project/vllm/releases/tag/v0.31.0>
[^v034merge]: opengfx1030/vllm-rdna commit `2bf779784d938e2981c56405f2586c3623e20b7e`, "Merge upstream vLLM v0.34.0 into RDNA integration branch" (2026-11-18 14:11 Paris). Its second parent `62d4bc3c7e33b1b6c906e233e6af2d3506c482ca` is the commit the upstream tag `v0.34.0` points to (tag object `0c57b419`, GitHub API, read 2026-11-25). No later upstream merge appears in `2bf77978..ea8aa241` (`git log --merges`, read 2026-11-25): <https://github.com/opengfx1030/vllm-rdna/commit/2bf779784d938e2981c56405f2586c3623e20b7e>, <https://github.com/vllm-project/vllm/releases/tag/v0.34.0>
[^livetip3]: `rdna_extras` head `8d141bdc80b3124315a4a1e52ab4485cb6974f5e`, "Merge pull request #229 from opengfx1030/ci/enforce-longctx-pr-contract", committed 2026-11-27 08:45 Europe/Paris (`git fetch`, read 2026-11-27 ~09:50 Paris): <https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e>
[^livetip2]: `rdna_extras` head `ea8aa2418e6373de1537fa56e4ae0911ef6162a6`, "Merge pull request #211 from opengfx1030/feat/inkling2-tp1-moe-offload", committed 2026-11-25 08:24 Europe/Paris (`git fetch`, read 2026-11-25 ~09:50 Paris): <https://github.com/opengfx1030/vllm-rdna/commit/ea8aa2418e6373de1537fa56e4ae0911ef6162a6>
[^livetip]: *Historical:* `rdna_extras` head `64d59b89`, "Merge fix/rdna2-moe-asymmetric: native MoE path declines asymmetric checkpoints (#84)", committed 2026-10-12 00:44 Europe/Paris (git, read 2026-10-12): <https://github.com/opengfx1030/vllm-rdna/commit/64d59b8942d3b982f1d91f0f3e625dfda4418106>
[^prlife]: In-repo: [fork/pr-lifecycle.md § Tracking](fork/pr-lifecycle.md#tracking); Project 4: <https://github.com/users/BlivionIaG/projects/4>
[^livetip4]: `rdna_extras` head `53f157410b1ef2768ec59d74ac83a0ff4456b9cf`, "Merge pull request #227 from wsantos/perf/rdna2-hip-decode", committed 2026-11-27 16:59 Europe/Paris (`git fetch`, read 2026-11-27 ~17:50 Paris): <https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf>
[^livetip5]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), "fix(rdna2): align MoE routes over the global expert count under EP (#232)", committed 2026-11-30 07:50 Europe/Paris; range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits: #231, #237, #238, #239, #240, #241, #242, #244, #245, #236, #234, #233, #232). Read 2026-11-30 ~10:00 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies, whose authors built with ROCm **7.14.0** (`/opt/rocm/core-7.14`, `llvm-readobj --notes`).
[^livetip6]: opengfx1030/vllm-rdna `rdna_extras` head [`ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5), "perf(rdna2): accelerate TP=2 offloaded MoE prefill with W4A8 ping-pong and MAXBAT=4096 (#247)", committed 2026-11-30 13:08 Europe/Paris; range [`b473bbad...ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/compare/b473bbad84b8a6658a2884828ca1b1cb5738c00d...ce6a7fd312265a3b9a513c1645390ff60d02e9f5) (2 commits: #243 `abd24788`, #247). Read 2026-11-30 ~13:50 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies (ROCm **7.14.0**).
[^livetip7]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a), "feat(rdna2): HYV4-Flash (Hy4-flash) zero-Triton Wave32 HIP port for HI2 v4.1 + INT8 UVA Engram (#253)", committed 2026-12-02 13:57 Europe/Paris; parent `0b3cc2e3` (#252, 13:56 Paris); range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (`git fetch`, read 2026-12-02 ~14:45 Paris). `1f74ef02` (2026-11-30 22:37 Paris, #251) vs `ce6a7fd3`: no `csrc/` kernel change.
[^livetip8]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0), "perf(rdna2): HYV4-Flash prefill kernels and 2-shot all-reduce (#258)", committed 2026-12-03 07:50 Europe/Paris; range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (4 commits: `3a9a20c9` #254, `7222352d` #260, `212539e4` #259, `01ff11c8` #258). Read 2026-12-03 ~09:57 Paris (`git ls-remote`). No compile on the box: VGPR / LDS counts are quoted from the PR bodies (authors' ROCm **7.14**).
[^livetip13]: opengfx1030/vllm-rdna `rdna_extras` head [`c534871d9f5023874f28d1007b82b4fbdc04dfba`](https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba), "feat(rdna2): add HI2 v6.0 u24-trellis quantization & gfx1030 HIP kernels (#270)", committed 2026-12-08 13:49 Europe/Paris (git); `git fetch` of `rdna_extras` on 2026-12-08 ~20:40 Paris resolves to it. Range [`e7dce791...c534871d`](https://github.com/opengfx1030/vllm-rdna/compare/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5...c534871d9f5023874f28d1007b82b4fbdc04dfba): [`b3a6cadec6d067b3ecc36d1a29354b252de3fe3a`](https://github.com/opengfx1030/vllm-rdna/commit/b3a6cadec6d067b3ecc36d1a29354b252de3fe3a) (CI workflow only), then `c534871d` (#270). `CMakeLists.txt` +2: `hi2_v6_rdna2.cu` in the gfx1030 list (L1798) and `hi2_v6_rdna2.hip` in the per-file `-O3` list (L1909). No other `csrc/` device file changed.
[^livetip12]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), "perf(rdna2): MixedStepController, prefill fusions, W8A16 small-M, and adaptive MTP concurrency (rebased #262 onto rdna_extras) (#269)", committed 2026-12-07 02:07 Europe/Paris (git); `git fetch` of `rdna_extras` on 2026-12-07 ~10:30 Paris still resolves to it. Range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5): `b13917f1` (#264), `ef865a0f` (#265), `6f64da6d` (#266), `b31f9a6e` (#268), `12e29405` (#267), `e7dce791` (#269). `CMakeLists.txt` +2 (`qwen_vit_rdna2.cu` in the gfx1030 list and the per-file `-O3` list, from `6f64da6d`); `vllm/envs.py` +39 / −0 with mode `100755` unchanged.
[^livetip11]: opengfx1030/vllm-rdna `rdna_extras` head [`315fcb7045283f8be0ee1697e64d4ca18f971042`](https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042), "[ROCm][FA-RDNA2] Split TUs, KVStorageTraits policy, and frozen RdnaAttnConfig (#257)", committed 2026-12-04 12:39 Europe/Paris; range [`32d4cd85...315fcb70`](https://github.com/opengfx1030/vllm-rdna/compare/32d4cd8589dc655794d33ea8959e54f16069f123...315fcb7045283f8be0ee1697e64d4ca18f971042) (1 commit). Read 2026-12-04 ~13:05 Paris (`git fetch`). Register figures on the attention pages: PR #257 body (ROCm 7.14) plus a box device-only compile (HIP 5.7 / clang 17).
[^livetip10]: opengfx1030/vllm-rdna `rdna_extras` head [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123), "[ROCm][RDNA2] Upgrade fa_rdna2 prefill: 2D register tiling, double buffering, Wave32 ping-pong, sdot4 PV, L3 swizzle (#256)", committed 2026-12-04 07:21 Europe/Paris; range [`b71ef50a...32d4cd85`](https://github.com/opengfx1030/vllm-rdna/compare/b71ef50a066e479418fb64b106e26174e2f067af...32d4cd8589dc655794d33ea8959e54f16069f123) (2 commits: `f860168a8418fb6054deb66e6e1b35cc99597005` #263, committed 2026-12-03 17:11 Paris, Python/tests/recipe only; `32d4cd8589dc655794d33ea8959e54f16069f123` #256, `csrc/rocm/fa_rdna2.cu`, `int8_fp16_kv_cache.cu`, `int8_kv_layout_common.cuh` + one test). Read 2026-12-04 ~09:50 Paris (`git fetch`). VGPR figures on the attention pages: PR #256 body (ROCm 7.14) plus a box device-only compile (HIP 5.7 / clang 17).
[^livetip9]: opengfx1030/vllm-rdna `rdna_extras` head [`b71ef50a`](https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af), "feat(rdna2): native FITQ v1 kernels, loader, EP MoE, and int8row PLE support (#261)", committed 2026-12-03 12:09 Europe/Paris; range [`01ff11c8...b71ef50a`](https://github.com/opengfx1030/vllm-rdna/compare/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0...b71ef50a066e479418fb64b106e26174e2f067af) (1 commit). Read 2026-12-03 ~12:50 Paris (`git fetch`). VGPR/SGPR/LDS on the fitq page: PR-body ROCm 7.14 ELF notes plus a box device-only compile (HIP 5.7 / clang 17).
