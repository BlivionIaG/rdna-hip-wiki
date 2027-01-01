---
title: "Interconnect"
updated: 2027-01-01
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/radiance/commit/eff4f5a8254144088b8dc09e7aa5e664c522762d
  - https://github.com/opengfx1030/radiance/commit/8a2249d1a401a6bc64e847128a8f99cbce9b789b
  - https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3
  - https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4
---
# Interconnect

4x V620 over PCIe 4.0: RCCL, P2P, PLX switch and MMIO, the custom one-shot all-reduce, DeepEP mapping and the hetero MoE layout.

Up: [silicon/](../README.md)

| Page | Contents |
|---|---|
| [rccl-p2p.md](rccl-p2p.md) | 4× V620 PCIe 4.0, RCCL, P2P attested, GB/s unmeasured |
| [rdna-allreduce.md](rdna-allreduce.md) | T44 push AR: one-shot (`uint4` push), hier, and the opt-in two-shot mesh back @ `8d141bdc` [^c-8d141bdc]; Uncached staging + flags; opt-in VLLM_RDNA_AR=1. At `01ff11c8`: AR code unchanged, but the Hy4 recipe (`MAX_KB` 6144 / `ONESHOT_KB` 128 / `CHUNK_ALL`) is the first to run the two-shot (48 MiB staging/rank); `__gfx1030__` body vs `gfx10` gate now reached [^c-01ff11c8] |
| [plx-p2p-mmio.md](plx-p2p-mmio.md) | PEX88096/8749 lane budget, ACS `+0x6`, BAR0/MMIO, Linux dump |
| [deepep-v620.md](deepep-v620.md) | DeepEP insight → mapped-peer PCIe scatter, not IBGDA |
| [hetero-moe-w7800-v620.md](hetero-moe-w7800-v620.md) | Spark×2 (GB10 CUDA) + 8×V620: activations-only hop, KV on Spark; W7800 row dead |
| [engram-uva-pcie.md](engram-uva-pcie.md) | Hy4-flash INT8 Engram tables in pinned host memory read by `engram_lookup_uva_int8_rdna2` over PCIe (UVA); 96 B row = 3 byte loads per lane (32 contiguous B per wave load), no cache-policy bits; fine vs coarse grain not attested [^c-8b61c6ae]. At `01ff11c8`: QSA KV host mirror added (`hipHostMalloc(Mapped)` = fine-grained default, or memfd + `hipHostRegister` shared by `SCM_RIGHTS`; 16-B coalesced copies, no cache bits, side-stream events) [^c-01ff11c8] |
| [radiance-collectives.md](radiance-collectives.md) | radiance `libgfx1030` TP4 fused AR+norm/wres, unified AQL spare pool, Fleet `queue-reserve=0`. Lock `581a9c1c` vs `f8255c35` [^c-rad-ar] |

## Sources

This is an index page; it makes no technical claims of its own. Primary sources are cited with footnotes and a `## Sources` section on each linked page.

[^c-8d141bdc]: opengfx1030/vllm-rdna merge [`8d141bdc`](https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (2026-11-27 08:45 Paris), merge of #229; range [`93c59de2...8d141bdc`](https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e) merges #221, #222, #224, #225, #228, #229. HIP changes are in `9a706f6a` + `cda6ef6e` (#221) and `750bbc8e` (#222). Launch bounds, LDS arithmetic and per-line permalinks are on the linked pages.
[^c-8b61c6ae]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2026-12-02 13:57 Paris, #253; #252 = `0b3cc2e3`, 13:56 Paris); range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a).
[^c-01ff11c8]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50).
[^c-rad-ar]: opengfx1030/radiance [`581a9c1c0f8c48ea599f845569581f79a0c7dbf4`](https://github.com/opengfx1030/radiance/commit/581a9c1c0f8c48ea599f845569581f79a0c7dbf4) vs [`f8255c35f421ccabff3495c5b07a484db2c124e3`](https://github.com/opengfx1030/radiance/commit/f8255c35f421ccabff3495c5b07a484db2c124e3).
