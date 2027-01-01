---
title: "Linear attention"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/7779514b449c358c14cb58c739cc33cd7efca3b4
  - https://github.com/BlivionIaG/vllm/commit/69d2efea371e52e4dca4c233e198ef627e181f0b
  - https://github.com/BlivionIaG/vllm/commit/77d6fdf801f8618a66dee12e6df14d983b530b33
  - https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/3e2743351c97bd3f4367a23248b0e88495a249dd
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
updated: 2027-01-01
---
# Linear attention

Linear-attention / recurrent kernels: GDN decode + prefill, opt-in LeapQuant INT8 GDN state, causal conv1d, FlashKDA. Back to the [kernels index](../README.md).

| Page | Inner loop | Completeness |
|---|---|---|
| [flashkda.md](flashkda.md) | 128×128 `S` → `fdot2` | Later. Not extras; no CUTLASS/SM90 |
| [causal-conv1d.md](causal-conv1d.md) | scalar fp32 FMA (depthwise FIR) | Live HIP (still default on at `1dc3bac4`). UPDATE wire order fixed at `1dc3bac4` (HIP before Triton) [^c-7779514b] At `e7dce791`: fwd stages 18,432 B LDS [^c-e7dce791] |
| [gdn-decode.md](gdn-decode.md) | fp32 FMA + shfl K-reduce | Decode HIP Live (`69d2efe`); default on at `1dc3bac4` [^c-69d2efe] Spec-verify 16-B vector loads with alignment guard @ `53f15741`. [^c-53f15741] |
| [gdn-prefill.md](gdn-prefill.md) | kkt scalar FMA; wy/delta_h/o `fdot2` | Prefill HIP opt-in at `1dc3bac4` (`VLLM_GDN_HIP_PREFILL=1`). o BV 32 / 45312 B and delta_h 256 thr at the tip (`77d6fdf8` BV 64 is historical). All `(2,4)` [^gdn-tip-readme] [^c-77d6fdf8] At `e7dce791`: `delta_h` default = variant 6 (`pipe32`, 7 WG/WGP), fused kkt + solve_wy, conv + prep; `o` 2 WG/WGP on clang 17 [^c-e7dce791] |
| [gdn-leapquant.md](gdn-leapquant.md) | scalar FP32 FMA after INT8 dequant (no packed DOT) | *Historical @ `3e274335`:* opt-in via `VLLM_RDNA_GDN_LEAPQUANT=1` (default off); at `e7dce791` selected by `--replayssm-state-dtype leapquant`. gfx1030 HIP only. [^c-3e274335-idx] |
| [radiance-gdp-chunk.md](radiance-gdp-chunk.md) | radiance GDP native F32 scan; wide fallback still WMMA | **Lock @ radiance `581a9c1c`**: v4/v8 `(256)`, prep `(8, 12)`; `r2d_gdp.hip` unchanged vs `f8255c35` [^c-rad-gdp] |

## Sources

Index rows summarise the linked pages; each page carries its own footnoted primary sources. Footnotes below back the diagram and any claim made on this index itself.

[^c-7779514b]: opengfx1030/vllm-rdna commit [`7779514b`](https://github.com/opengfx1030/vllm-rdna/commit/7779514b449c358c14cb58c739cc33cd7efca3b4) (2026-09-08) — "fix(rocm,fa-rdna2): torch::zeros for O_partial/M_partial on RDNA2 cudagraph replay".
[^c-69d2efe]: BlivionIaG/vllm commit [`69d2efe`](https://github.com/BlivionIaG/vllm/commit/69d2efea371e52e4dca4c233e198ef627e181f0b) (2026-08-23) — "feat: hand-port GDN packed decode to HIP RDNA2".
[^c-77d6fdf8]: BlivionIaG/vllm commit [`77d6fdf8`](https://github.com/BlivionIaG/vllm/commit/77d6fdf801f8618a66dee12e6df14d983b530b33) (2026-08-24) — "perf(gdn): o-kernel BV 32->64 halves workgroup count, +8.9% kernel / +0.5% e2e".
[^gdn-tip-readme]: See [gdn-prefill.md](gdn-prefill.md) current-state table; `csrc/rocm/gdn_prefill_o_rdna2.cu` L51-L77 and `vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py` L168-L175, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/gdn_prefill_o_rdna2.cu#L51-L77 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L168-L175
[^c-53f15741]: opengfx1030/vllm-rdna merge [`53f15741`](https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf) (2026-11-27 16:59 Paris), merge of #227; range [`71299d56...53f15741`](https://github.com/opengfx1030/vllm-rdna/compare/71299d56b2526dc4df8c74d261d0c57c39865dd2...53f157410b1ef2768ec59d74ac83a0ff4456b9cf).
[^c-e7dce791]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5), "perf(rdna2): MixedStepController, prefill fusions, W8A16 small-M, and adaptive MTP concurrency (rebased #262 onto rdna_extras) (#269)", committed 2026-12-07 02:07 Europe/Paris; range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) = #264, #265, #266, #268, #267, #269. Box clang 17 occupancy counts are on the linked pages.
[^c-3e274335-idx]: opengfx1030/vllm-rdna merge [`3e274335`](https://github.com/opengfx1030/vllm-rdna/commit/3e2743351c97bd3f4367a23248b0e88495a249dd) (2026-11-14 23:12 Paris), PR #168. Silicon detail and per-line permalinks: [gdn-leapquant.md](gdn-leapquant.md).
[^c-rad-gdp]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) vs [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3). Launch bounds on the linked page.
