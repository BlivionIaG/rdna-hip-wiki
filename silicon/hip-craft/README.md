---
title: "HIP craft and codegen"
updated: 2026-12-25
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/3e9ca702a10da840d29cbbc0f20872980e99c4a8
  - https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5
  - https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005
---
# HIP craft and codegen

waitcnt, scopes, kernarg, builtins, the codegen stack we use (HIP + DOT) and graph-capture rules.

Up: [silicon/](../README.md)

| Page | Contents |
|---|---|
| [hip-craft.md](hip-craft.md) | waitcnt, scopes, kernarg, builtins, occupancy workflow; §5.5 dest `rdna/common` arch traits + conversions (`3e9ca702`) [^c-3e9ca702] |
| [codegen-stack.md](codegen-stack.md) | Use HIP+DOT; ignore CK XDL, hipBLASLt, rocWMMA, AITER |
| [graph-capture.md](graph-capture.md) | Capture vs page-commit guard: no D2H on the captured path; `Tensor!` on every HIP out arg |
| [radiance-libgfx1030.md](radiance-libgfx1030.md) | radiance `libgfx1030` HIP/ISA lock for PR #73: occupancy first at head `6b7e23aba1f1060acafeb0b2e405a270679629d5` vs base `178168645452ddf1f09da9a0c6b11f3301d04005` [^c-6b7e23ab] |

## Sources

Index rows summarise the linked pages; the footnotes below back the §5.5 row and the radiance lock row. Primary sources are cited with footnotes and a `## Sources` section on each linked page.

[^c-3e9ca702]: opengfx1030/vllm-rdna commit [`3e9ca702`](https://github.com/opengfx1030/vllm-rdna/commit/3e9ca702a10da840d29cbbc0f20872980e99c4a8) (2026-10-08) — "refactor(rdna): csrc/rocm/rdna layout skeleton, move DSV4 kernels to rdna/dsv4" (adds `rdna/common/arch.cuh` and `convert.cuh`).
[^c-6b7e23ab]: opengfx1030/radiance commit [`6b7e23ab`](https://github.com/opengfx1030/radiance/commit/6b7e23aba1f1060acafeb0b2e405a270679629d5) (2026-12-25T14:33:33Z) — merge of PR #73; HIP/ISA delta vs base [`178168645452ddf1f09da9a0c6b11f3301d04005`](https://github.com/opengfx1030/radiance/commit/178168645452ddf1f09da9a0c6b11f3301d04005).
