---
title: "Attention"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/vllm-project/vllm/commit/49fb2ee3481246ce88224220442c6ef30f88b209
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
updated: 2027-01-01
---
# Attention

Attention-side kernels: stock Triton baseline, KV INT8, Sage QK, sparse MLA, indexer. Back to the [kernels index](../README.md).

| Page | Inner loop | Completeness |
|---|---|---|
| [mla-sparse.md](mla-sparse.md) | scalar fp32 FMA | Decode + prefill HIP in `rdna/dsv4/sparse_mla_decode.cu` at `1dc3bac4`; DSv4 selects it when the ops are built At `8b61c6ae`: DSv4 kernel unchanged; separate Hy4 fp16 kernel `rdna/hy4/sparse_mla_fp16_rdna2.cu` (scalar FMA, 2,304 B LDS) [^c-8b61c6ae]. At `01ff11c8`: Hy4 fp16 decode QK/PV move to `fdot2` + `exp2f` (default on); new SWA prefill (18,516 B LDS, 3 WG/WGP) and `dsa_prefill<4/8>` [^c-01ff11c8]. |
| [lightning-indexer.md](lightning-indexer.md) | `fdot2` at `1dc3bac4` (scalar half FMA at `9a344444`) | `rdna/dsv4/indexer_mqa_logits.cu` decode + prefill at `1dc3bac4` At `8b61c6ae`: decode adds H = 16 (13,568 B LDS, 6 WG/WGP from author VGPRs); Hy4 IndexPool int64-key `torch.topk` + bitonic expand [^c-8b61c6ae]. At `01ff11c8`: new H = 16 prefill `prefill_h16_q64` (`fdot2`, 35,096 B LDS, 159 VGPR per author → 3 WG/WGP, conflict-free K tile) [^c-01ff11c8]. |
| [sage-qk.md](sage-qk.md) | QK `sdot4`, PV `fdot2` | Spec |
| [kv-int4-fp16-block.md](kv-int4-fp16-block.md) | INT4+FP16 scale → FP32 unpack → FP16 LDS → QK `fdot2`, PV FP32 FMA (prefill PV `fdot2` from `32d4cd85`; `Int4BlockTraits` in `fa_rdna2_int4.cu` from `315fcb70`, same hot loop)[^c-315fcb70] | Opt-in at `2d461709` (#138); FA + non-mono QSA readers Update @ `b473bbad`: **v2 replaces v1 with no flag** for `int4_fp16_block` users (half2(scale, min), 80/160 B records, Wave32 RHT on K default on via `VLLM_RDNA_INT4_KV_RHT`); `vector8` decode now the 128-thr register kernel (10/9 WG/WGP, VGPR-bound; was LDS-bound 3). [^c-b473bbad] |
| [kv-int8.md](kv-int8.md) | i8 load + cvt → `fdot2` | Update @ `315fcb70` (#257): INT8 prefill unchanged (same VGPR, LDS, `sdot4` counts), shared combine, `M_partial` in natural-log units.[^c-315fcb70] *Historical:* kernels built, not wired at `1dc3bac4` (RDNA_ATTN accepted auto/float16 KV only). Update @ `b473bbad`: new opt-in `int8_fp16_block` cache (#238): RDNA_ATTN decode/prefill QK via `sdot4` (PV fp32 FMA), 128-thr decode 5,544/5,704 B LDS, 10/8 WG/WGP; QSA `auto` int8 path dequantizes to half → `fdot2`. [^c-b473bbad] Update @ `32d4cd85` (#256): prefill PV is now `sdot4` on 7-bit requantized P (31,232 / 41,472 B LDS, 4 / 3 WG/WGP). [^c-32d4cd85] |
| [qsa-prefill-rdna2.md](qsa-prefill-rdna2.md) | QK / PV `fdot2` (dense causal GQA BQ 4 × BN 16; MQA indexer 64 × 64) | **New @ `e7dce791`**: dense causal (default on, 3–5 WG/WGP), `mqa_prefill_k` (5 WG/WGP), compress SGPR spills 181 [^c-e7dce791] |
| [triton-attention-gfx1030.md](triton-attention-gfx1030.md) | stock Triton attention baseline + ISA map | Baseline evidence @ vLLM `49fb2ee`, not tuning. FP16 only [^c-49fb2ee] |
| [radiance-window-rel-qsa.md](radiance-window-rel-qsa.md) | radiance `libgfx1030`: fused QSA indexer `(128)`, MQA h4 `fdot2`, DSA in `r2d_sdsa.hip` | **Lock @ radiance `581a9c1c`**: occupancy delta vs `f8255c35` [^c-rad-attn] |

## Sources

Index rows summarise the linked pages; each page carries its own footnoted primary sources. Footnotes below back the diagram and any claim made on this index itself.

[^c-49fb2ee]: vllm-project/vllm commit [`49fb2ee`](https://github.com/vllm-project/vllm/commit/49fb2ee3481246ce88224220442c6ef30f88b209) (2026-08-17) — "\[ROCm\]\[CI\] add Aiter ops tests (#52208)".
[^c-b473bbad]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d) (2026-11-30 07:50 Paris, #232); range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits). Launch bounds, LDS arithmetic, PR-quoted ROCm 7.14.0 VGPR counts and per-line permalinks are on the linked pages.
[^c-8b61c6ae]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2026-12-02 13:57 Paris, #253; #252 = `0b3cc2e3`, 13:56 Paris); range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a).
[^c-01ff11c8]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50).
[^c-32d4cd85]: opengfx1030/vllm-rdna `rdna_extras` head [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123) (2026-12-04 07:21 Paris, #256); range [`f860168a...32d4cd85`](https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123).
[^c-315fcb70]: opengfx1030/vllm-rdna `rdna_extras` head [`315fcb7045283f8be0ee1697e64d4ca18f971042`](https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042) (2026-12-04 12:39 Paris, #257); range [`32d4cd85...315fcb70`](https://github.com/opengfx1030/vllm-rdna/compare/32d4cd8589dc655794d33ea8959e54f16069f123...315fcb7045283f8be0ee1697e64d4ca18f971042).
[^c-e7dce791]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), "perf(rdna2): MixedStepController, prefill fusions, W8A16 small-M, and adaptive MTP concurrency (rebased #262 onto rdna_extras) (#269)", committed 2026-12-07 02:07 Europe/Paris; range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) = #264, #265, #266, #268, #267, #269. Box clang 17 occupancy counts are on the linked pages.
[^c-rad-attn]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) vs [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3). Launch bounds on the linked page.
