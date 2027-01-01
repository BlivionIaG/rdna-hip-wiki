---
title: "HIP craft and codegen"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/3e9ca702a10da840d29cbbc0f20872980e99c4a8
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
---
# HIP craft and codegen

waitcnt, scopes, kernarg, builtins, the codegen stack we use (HIP + DOT) and graph-capture rules.

Up: [silicon/](../README.md)

| Page | Contents |
|---|---|
| [hip-craft.md](hip-craft.md) | waitcnt, scopes, kernarg, builtins, occupancy workflow; §5.5 dest `rdna/common` arch traits + conversions (`3e9ca702`) [^c-3e9ca702] |
| [codegen-stack.md](codegen-stack.md) | Use HIP+DOT; ignore CK XDL, hipBLASLt, rocWMMA, AITER |
| [graph-capture.md](graph-capture.md) | Capture vs page-commit guard: no D2H on the captured path; `Tensor!` on every HIP out arg |
| [radiance-libgfx1030.md](radiance-libgfx1030.md) | radiance `libgfx1030` HIP/ISA lock at tip `581a9c1c0f8c48ea599f845569581f79a0c7dbf4` (PR #146) vs previous lock `f8255c35f421ccabff3495c5b07a484db2c124e3` (PR #136). Occupancy first. Companions: attention, GEMM/MoE, quant, GDP, collectives [^c-581a9c1c] |

## Sources

Index rows summarise the linked pages; the footnotes below back the §5.5 row and the radiance lock row. Primary sources are cited with footnotes and a `## Sources` section on each linked page.

[^c-3e9ca702]: opengfx1030/vllm-rdna commit [`3e9ca702`](https://github.com/opengfx1030/vllm-rdna/commit/3e9ca702a10da840d29cbbc0f20872980e99c4a8) (2026-10-08) — "refactor(rdna): csrc/rocm/rdna layout skeleton, move DSV4 kernels to rdna/dsv4" (adds `rdna/common/arch.cuh` and `convert.cuh`).
[^c-6b7e23ab]: *Historical:* opengfx1030/radiance commit [`6b7e23ab`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5) (2026-12-25T14:33:33Z) — merge of PR #73; previous HIP/ISA lock vs base [`178168645452ddf1f09da9a0c6b11f3301d04005`](https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005).
[^c-eff4f5a8]: *Historical:* opengfx1030/radiance commit [`eff4f5a8`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d) (2026-12-28T01:49:12Z) — merge of PR #117; previous HIP/ISA lock vs base [`6b7e23aba1f1060acafeb0b2e405a270679629d5`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5).
[^c-8a2249d1]: *Historical:* opengfx1030/radiance commit [`8a2249d1`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b) (2026-12-30T23:30:42Z) — merge of PR #132; previous HIP/ISA lock vs base [`eff4f5a8254144088b8dc09e7aa5e664c522762d`](https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d).
[^c-f8255c35]: *Historical:* opengfx1030/radiance commit [`f8255c35`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3) (2026-12-31T16:07:07Z) — merge of PR #136; previous HIP/ISA lock vs base [`8a2249d1a401a6bc64e847128a8f99cbce9b789b`](https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b).
[^c-581a9c1c]: opengfx1030/radiance commit [`581a9c1c`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) (2027-01-01T07:30:33Z) — merge of PR #146; HIP/ISA and AQL-queue delta vs previous lock [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3).
