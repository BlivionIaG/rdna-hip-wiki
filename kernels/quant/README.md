---
title: "Quant formats"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/commit/e131562936f9c6f27c26449b00aaaeeb34159b4c
  - https://github.com/opengfx1030/vllm-rdna/commit/3a0786eaa70f37890b729ff4943e5cc9a0cb68c0
  - https://github.com/opengfx1030/vllm-rdna/commit/30b0bd4e3604a6ea678244a0df74e452ac05fee6
  - https://github.com/BlivionIaG/vllm/commit/83de31cf8c55ac2e63f538c2d08dd8f1668a52bb
  - https://www.opencompute.org/documents/ocp-microscaling-formats-mx-v1-0-spec-final-pdf
  - https://github.com/opengfx1030/vllm-rdna/blob/30b0bd4e3604a6ea678244a0df74e452ac05fee6/csrc/rocm/exl3_dot2_dense.cu
  - https://arxiv.org/abs/2406.11235
  - https://github.com/opengfx1030/vllm-rdna/commit/c2cbf004772c2fa10f71e9858f98080e102107af
  - https://github.com/opengfx1030/vllm-rdna/commit/0835e3cbf57de062b09fbf6a4a804abaf6db71cb
  - https://github.com/opengfx1030/vllm-rdna/commit/f419d8d6c037003cc21c64e9a105f3fe9d06abe2
  - https://github.com/opengfx1030/vllm-rdna/commit/b74028935393d1e21f73f80f65f506c9ea4639af
  - https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
updated: 2027-01-01
---
# Quant formats

Weight/activation format contracts: pack, dequant, which DOT. Back to the [kernels index](../README.md).

| Page | Inner loop | Completeness |
|---|---|---|
| [w4a16.md](w4a16.md) | nibble dequant → `fdot2` | **Most complete** (dense). MoE GPTQ in-tree + resident skinny opt-in @ `e1315629`; MoE AWQ Not done. Modes: [engine/overview/coverage.md](../../engine/overview/coverage.md) (W4A16 row; no separate engine W4A16 page exists). K_STEP split repair @ `3a0786ea` [^c-e1315629][^c-3a0786ea] MoE group scale applied in fp32 after `fdot2` @ `53f15741`. [^c-53f15741] Dense W4A16 group scale in fp32 (**default path**, #231), prefill 128 → 124 / 102 → 98 VGPR (7.14, PR), no rung moves @ `b473bbad`; `moe_q_gemm_rdna2` unchanged, still no 7.14 count. [^c-b473bbad] |
| [w4a8.md](w4a8.md) | int4 W × int8 A → `sdot4` | **Live / opt-in** @ `3a0786ea`; MoE epilogue CAS default / fp32 scratch opt-in @ `30b0bd4e`. Default = W4A16 [^c-3a0786ea][^c-30b0bd4e] fp32 caller accumulator (host only, 44/44 device functions identical) + cached-expert prefill ≥ 512 tok (opt-in) @ `ce6a7fd3`. [^c-ce6a7fd3] |
| [w8a16.md](w8a16.md) | i8 → fp16 → `fdot2` | Incomplete. MoE in-tree; *historical @ `1dc3bac4`:* dense `.cu` absent at tip. Dense small-M (M ≤ 40) in `hc_prefill_rdna2.cu` @ `e7dce791` [^c-e7dce791] |
| [w8a16-fp8.md](w8a16-fp8.md) | E4M3 bit-trick → `fdot2` (LUT historical) | Dense built; MoE `.cu` excluded from build at `1dc3bac4` |
| [w8a8-fp8.md](w8a8-fp8.md) | both sides E4M3 → fp16 → `fdot2` | Incomplete. **Not** `sdot4` |
| [fitq.md](fitq.md) | trellis-coded tile decode (t2..t6) → int8 in regs, A8 FWHT → `sdot4` | **New @ `b71ef50a`** (#261): gfx1030-only device code, 11 kernels / 21 variants, all ≤ 67 VGPR, 0 spills (author ROCm 7.14); transforms 7 WG/WGP (LDS), rest wave-bound; opt-in by `.fitq` checkpoint; Python gate `on_gfx10x()` is wider than the gfx1030 device code [^c-b71ef50a] |
| [hi2-v5.md](hi2-v5.md) | FWHT + per-token int8 A, int8 codebook W → `sdot4` (dense decode / prefill, MoE direct split-K) | **New @ `ef865a0f`** (#265), unchanged at `e7dce791`: 7 kernels, ≥ 6 WG/WGP, 0 spills; clang 17 shows 144 B/lane scratch on transform + prefill (ROCm PR: 0) [^c-e7dce791] |
| [hi2-v6.md](hi2-v6.md) | FWHT + per-token int8 A; u24 trellis W (shift window → `__umul24` hash → SWAR / `v_perm_b32` register LUT) → `sdot4` | **New @ `c534871d`** (#270): 9 kernels, 0 VGPR spills, ≥ 5 WG/WGP. Box scratch 96 / 176 B on CIDs 10 / 21 / 30 / 31 and 272 B on the generic / grouped fallbacks [^c-c534871d] |
| [w8a8.md](w8a8.md) | extras vs contract; dest native INT8 `sdot4` dense + HC prefill (D1/D4/D6/D7, act quant, `hc_up_mix`) | **On dest, opt-in** @ `8d141bdc` (env default 0) [^c-8d141bdc]; *historical:* spec / not on branch @ `83de31cf` [^c-83de31cf] Asym per-token activations default **inside** the opt-in paths (`VLLM_RDNA_W8A8_ASYM=1`, #237), AWQ → W8A8 opt-in (#231), INT8-ONLY HIP dequant (#236) @ `b473bbad`; no rung moves. [^c-b473bbad] HC-up sign-flip `H64` + cross-block Householder in `hc_silu_quant_k` (28 VGPR, 4,128 B LDS, 16 WG/WGP unchanged; weight copy rotated offline), calibrated shift, `lm_head` exempt, all inside the opt-in paths @ `ce6a7fd3`; **hazard:** `up_key` not passed, so rotation may not engage (static read). [^c-ce6a7fd3] At `8b61c6ae`: dense INT8 shadow skips `kv_b_proj` **by default** (code default; PR text says opt-in), flat per-device dequant scratch; `MIN_ROWS` 33/64 hazard unchanged [^c-8b61c6ae]. At `01ff11c8`: that flat scratch aliased live weights (wrong outputs with `DENSE_INT8=1`+`_ONLY=1` for any step with M > 16 rows: prefill, batched decode or MTP verify; window `0b3cc2e3`→`212539e4`, corrected @ `b71ef50a` [^c-b71ef50a]); fixed by #259 with `(device, stream, slot)` keys; no ISA change [^c-01ff11c8]. |
| [mxfp4.md](mxfp4.md) | E2M1 + E8M0 → `fdot2` | Incomplete [^ocp-mx] |
| [int2.md](int2.md) | i2 unpack → `fdot2` (later `sdot4`) | Spec. Mixed INT2/INT4 MoE = two unpackers, one DOT |
| [w4a4.md](w4a4.md) | i4×i4 `sdot8` | Explore. After W8A8. Not E2M1 |
| [sdot4-explore.md](sdot4-explore.md) | when `sdot4` is legal | Explore: W8A8 INT8, Sage QK; W4A8 → [w4a8.md](w4a8.md) Live opt-in |
| [w8a8-mxfp4.md](w8a8-mxfp4.md) | W8A8 INT8 = `sdot4` | **Spec / not added** |
| [nvfp4.md](nvfp4.md) | E2M1 + E4M3 mul → `fdot2` | Spec (no RDNA NVFP4 kernel at `1dc3bac4`) |
| [rocmfpx.md](rocmfpx.md) | codebook10 `perm` → i8 → `sdot4` | Later. llama.cpp GGUF, not a vLLM port |
| [rdna-hint-flex.md](rdna-hint-flex.md) | per-row INT2/4/8 + block (lo, step) → `fdot2` (F16) or `sdot4` (I8) | **Live, opt-in format** @ `b7402893`: F16 GEMV decode, dequant + rocBLAS prefill default, fused GEMM and I8 prefill opt-in / op-only, routed experts [^c-b740-hf] Five TP = 1 27B dense prefill slots (#231); v4 split out as `--quantization hi2` (`hi2_rdna2.cu`, #240) @ `b473bbad`. [^c-b473bbad] At `8b61c6ae`: v3.2 untouched; `hi2` gains clamped SwiGLU mode and generic `HI2MoEMethod` (Hy4) [^c-8b61c6ae]. |
| [exl3.md](exl3.md) | trellis state → 3-inst → `fdot2` | Later. mul1 + K=1..8 + `exl3_project_rdna2` @ `30b0bd4e`; cb 0/1/2 all dispatch at `1dc3bac4`; decode-once v3 GEMM (`__launch_bounds__(128)`, gfx103x, bits 3/4/6, M ≤ 64) @ `c2cbf004` / `0835e3cb` / `f419d8d6`, unchanged at `64d59b89`. Occupancy + W4 first [^c-30b0bd4e][^f-30b0bd4e-exl3-dot2-dense-cu][^qtip][^c-c2cbf004] |
| [radiance-w4a8-w8a8-act.md](radiance-w4a8-w8a8-act.md) | radiance MXFP4 INT8 prequant + `sdot4` prefill; fused 4-rank AR+had+i8g; FP8 `g32` still live | **Lock @ radiance `581a9c1c`**: prequant `(256)`, fused i8g, g32; HIP files unchanged vs `f8255c35` [^c-rad-quant] |

Do not conflate W8A16 / W8A16-FP8 / W8A8-FP8 (`fdot2`) with spec W8A8 INT8 (`sdot4`).

## Sources

Index rows summarise the linked pages; each page carries its own footnoted primary sources. Footnotes below back the diagram and any claim made on this index itself.

[^c-e1315629]: opengfx1030/vllm-rdna commit [`e1315629`](https://github.com/opengfx1030/vllm-rdna/commit/e131562936f9c6f27c26449b00aaaeeb34159b4c) (2026-09-23) — "Merge pull request #17 from GeorgeMA-Strong/codex/v620-baseline-port-20260922".
[^c-3a0786ea]: opengfx1030/vllm-rdna commit [`3a0786ea`](https://github.com/opengfx1030/vllm-rdna/commit/3a0786eaa70f37890b729ff4943e5cc9a0cb68c0) (2026-09-30) — "merge(rdna2): land w4a8-wiring onto rdna_extras (W4A8 opt-in; W4A16 default unchanged)".
[^c-30b0bd4e]: opengfx1030/vllm-rdna commit [`30b0bd4e`](https://github.com/opengfx1030/vllm-rdna/commit/30b0bd4e3604a6ea678244a0df74e452ac05fee6) (2026-10-01) — "test(exl3): backport loader unit tests + mul1 tile reformat".
[^c-83de31cf]: BlivionIaG/vllm commit [`83de31cf`](https://github.com/BlivionIaG/vllm/commit/83de31cf8c55ac2e63f538c2d08dd8f1668a52bb) (2026-09-01) — "fix(rocm/layernorm): close namespace braces before global-scope public entries".
[^ocp-mx]: Open Compute Project, *OCP Microscaling Formats (MX) v1.0 Specification* — MXFP4 = E2M1 elements with one shared E8M0 scale per 32-element block. <https://www.opencompute.org/documents/ocp-microscaling-formats-mx-v1-0-spec-final-pdf>
[^f-30b0bd4e-exl3-dot2-dense-cu]: opengfx1030/vllm-rdna `csrc/rocm/exl3_dot2_dense.cu` @ [`30b0bd4e`](https://github.com/opengfx1030/vllm-rdna/blob/30b0bd4e3604a6ea678244a0df74e452ac05fee6/csrc/rocm/exl3_dot2_dense.cu).
[^qtip]: Tseng, Chee, Sun, Kuleshov, De Sa, *QTIP: Quantization with Trellises and Incoherence Processing*, arXiv:2406.11235 (CC BY 4.0) — bitshift trellis, computed codes 1MAD / 3INST, incoherence processing. <https://arxiv.org/abs/2406.11235>
[^c-c2cbf004]: opengfx1030/vllm-rdna commit [`c2cbf004`](https://github.com/opengfx1030/vllm-rdna/commit/c2cbf004772c2fa10f71e9858f98080e102107af) (2026-10-09) — "perf(rdna2): EXL3 decode-once GEMM for decode and MTP verify batches"; bits 6 added in [`0835e3cb`](https://github.com/opengfx1030/vllm-rdna/commit/0835e3cbf57de062b09fbf6a4a804abaf6db71cb), tile-word prefetch in [`f419d8d6`](https://github.com/opengfx1030/vllm-rdna/commit/f419d8d6c037003cc21c64e9a105f3fe9d06abe2).
[^c-b740-hf]: dest tip [`b7402893`](https://github.com/opengfx1030/vllm-rdna/commit/b74028935393d1e21f73f80f65f506c9ea4639af); new file `csrc/rocm/rdna_hint_flex_rdna2.cu` in [`8015ea48...b7402893`](https://github.com/opengfx1030/vllm-rdna/compare/8015ea485b7f6c0298d8f98ce6e824ce1c444c45...b74028935393d1e21f73f80f65f506c9ea4639af).
[^c-8d141bdc]: opengfx1030/vllm-rdna merge [`8d141bdc`](https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (2026-11-27 08:45 Paris), merge of #229; range [`93c59de2...8d141bdc`](https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e) merges #221, #222, #224, #225, #228, #229. HIP changes are in `9a706f6a` + `cda6ef6e` (#221) and `750bbc8e` (#222). Launch bounds, LDS arithmetic and per-line permalinks are on the linked pages.
[^c-53f15741]: opengfx1030/vllm-rdna merge [`53f15741`](https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf) (2026-11-27 16:59 Paris), merge of #227; range [`71299d56...53f15741`](https://github.com/opengfx1030/vllm-rdna/compare/71299d56b2526dc4df8c74d261d0c57c39865dd2...53f157410b1ef2768ec59d74ac83a0ff4456b9cf).
[^c-b473bbad]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d) (2026-11-30 07:50 Paris, #232); range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits). Launch bounds, LDS arithmetic, PR-quoted ROCm 7.14.0 VGPR counts and per-line permalinks are on the linked pages.
[^c-ce6a7fd3]: opengfx1030/vllm-rdna `rdna_extras` head [`ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5) (2026-11-30 13:08 Paris, #247; #243 merged as `abd24788` at 12:45); range [`b473bbad...ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/compare/b473bbad84b8a6658a2884828ca1b1cb5738c00d...ce6a7fd312265a3b9a513c1645390ff60d02e9f5) (2 commits). Launch bounds, LDS arithmetic, PR-quoted ROCm 7.14.0 VGPR counts and per-line permalinks are on the linked pages.
[^c-8b61c6ae]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2026-12-02 13:57 Paris, #253; #252 = `0b3cc2e3`, 13:56 Paris); range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a).
[^c-01ff11c8]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50).
[^c-b71ef50a]: opengfx1030/vllm-rdna `rdna_extras` head [`b71ef50a`](https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af) (squash of #261, 2026-12-03 12:09 Paris); range [`01ff11c8...b71ef50a`](https://github.com/opengfx1030/vllm-rdna/compare/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0...b71ef50a066e479418fb64b106e26174e2f067af).
[^c-e7dce791]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), "perf(rdna2): MixedStepController, prefill fusions, W8A16 small-M, and adaptive MTP concurrency (rebased #262 onto rdna_extras) (#269)", committed 2026-12-07 02:07 Europe/Paris; range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) = #264, #265, #266, #268, #267, #269. Box clang 17 occupancy counts are on the linked pages.
[^c-c534871d]: opengfx1030/vllm-rdna `rdna_extras` head [`c534871d9f5023874f28d1007b82b4fbdc04dfba`](https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba), "feat(rdna2): add HI2 v6.0 u24-trellis quantization & gfx1030 HIP kernels (#270)", committed 2026-12-08 13:49 Europe/Paris; range [`e7dce791...c534871d`](https://github.com/opengfx1030/vllm-rdna/compare/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5...c534871d9f5023874f28d1007b82b4fbdc04dfba) = `b3a6cade` (CI only) + #270. Box clang 17 counts on [kernels/quant/hi2-v6.md](hi2-v6.md).
[^c-rad-quant]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) vs [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3). Launch bounds on the linked page.
