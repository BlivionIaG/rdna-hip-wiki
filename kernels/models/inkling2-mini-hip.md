---
title: "Inkling-2-Mini HIP kernels on gfx1030 — tip `00f106c5`"
updated: 2026-12-07
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/pull/252
  - https://github.com/opengfx1030/vllm-rdna/commit/00f106c5b035bd6d562267bfee9e4ac020b7055d
  - https://github.com/opengfx1030/vllm-rdna/compare/1e1cac5340a9c9af8c9df3db331978548d709b42...00f106c5b035bd6d562267bfee9e4ac020b7055d
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_linear_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_vit_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_dspark_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_lowp_dot2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_prefill_bm_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/_custom_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/fuse_chain.py
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/glue.py
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-attn-kernels.md
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-moe-prefill-bm.md
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-fuse-attn-chain.md
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-port-spec.md
  - https://github.com/opengfx1030/vllm-rdna/commit/9ceaac464b52dc2198c442935319bcd6f8c6157e
  - https://github.com/opengfx1030/vllm-rdna/commit/7eeb0da81b55e97ed04993096e6554885aa41c07
  - https://github.com/opengfx1030/vllm-rdna/commit/42fffe0e8cb6e1fd3b097992e2ee98ec79036d84
  - https://github.com/opengfx1030/vllm-rdna/commit/45a46d5a960e431deaac07fe20f60ba72c60bf43
  - https://github.com/opengfx1030/vllm-rdna/commit/e505d4d43630dab09412c818a730c93687b180b8
  - https://github.com/opengfx1030/vllm-rdna/commit/d5518d47d05cf5ffb7ed260dfdfe035d74151255
  - https://github.com/opengfx1030/vllm-rdna/commit/eefc5ddba941868cf4d06fc84ac7b42b4e175835
  - https://github.com/opengfx1030/vllm-rdna/commit/0fd3e424dcb4f2921242ebe3f6ff8d1b661f05c8
  - https://github.com/opengfx1030/vllm-rdna/commit/0cd91cb62cf538fe404c4152230bdb7602296546
  - https://github.com/opengfx1030/vllm-rdna/commit/d71bddca6e0f9d9f22390b8dde758cf7baf60481
  - https://github.com/opengfx1030/vllm-rdna/commit/268dd22031c125ecf46d60734a0e30733b0f132e
  - https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/moe_prefill_bm_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/5ba9a09af6257395022a5e86254368b132fa17dd/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/commit/f22c794a00e609fc8c03f35d374c5258f8e5187c
  - https://github.com/opengfx1030/vllm-rdna/commit/c1ce3ec355f946849fee47be9fbae111e9a6fcbc
  - https://github.com/opengfx1030/vllm-rdna/compare/d71bddca6e0f9d9f22390b8dde758cf7baf60481...f22c794a00e609fc8c03f35d374c5258f8e5187c
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/docs/rdna2/inkling2-decode-glue.md
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/tests/kernels/core/test_inkling2_glue_rdna2.py
  - https://github.com/llvm/llvm-project/blob/278221a5b0be60d025312c5e007a4c4dc01eb59a/llvm/lib/Target/AMDGPU/SIDefines.h
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/opengfx1030/vllm-rdna/commit/ba9b43bcd479acc4bddcc98a375a31152279a872
  - https://github.com/opengfx1030/vllm-rdna/commit/08a30fadda13cc691ca22f5aacd7cd25ab2d21ed
  - https://github.com/opengfx1030/vllm-rdna/compare/f22c794a00e609fc8c03f35d374c5258f8e5187c...ba9b43bcd479acc4bddcc98a375a31152279a872
  - https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/vllm/models/inkling2_loop/amd/dspark.py
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/vllm/models/inkling2_loop/amd/dspark.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/docs/rdna2/inkling2-dspark.md
  - https://rocm.docs.amd.com/en/docs-7.2.4/reference/gpu-arch-specs.html
  - https://github.com/opengfx1030/vllm-rdna/commit/ea8aa2418e6373de1537fa56e4ae0911ef6162a6
  - https://github.com/opengfx1030/vllm-rdna/compare/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa...ea8aa2418e6373de1537fa56e4ae0911ef6162a6
  - https://github.com/opengfx1030/vllm-rdna/commit/97e70270d045ecd80e65c18a6de99d603b5a35fb
  - https://github.com/opengfx1030/vllm-rdna/commit/fae1b90d22168965dea32f8c8138e348e553cdf7
  - https://github.com/opengfx1030/vllm-rdna/commit/e31906640fb3d3e5f0403af6868b553d17789d18
  - https://github.com/opengfx1030/vllm-rdna/commit/56587204cc664ecb75957e46ab42368789852029
  - https://github.com/opengfx1030/vllm-rdna/commit/6e0dbd586bdba484b761e65cb6cf4b279b22fe0e
  - https://github.com/opengfx1030/vllm-rdna/commit/3aee7f0a76337e56e460077535cc5336a45ffaea
  - https://github.com/opengfx1030/vllm-rdna/commit/1850737d284c54160487479857d38581900ea29c
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_dspark_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/moe_lowp_dot2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/rdna_expert_cache.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/attention.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/glue.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/model.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/loopcd.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/_custom_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/tools/rdna/recipes/inkling2-mini-tp1-offload.env
  - https://github.com/opengfx1030/vllm-rdna/blob/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa/csrc/rocm/inkling2_attn_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa/csrc/rocm/moe_lowp_dot2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/commit/93c59de2b50ccea1b26f299e2ac5713861ffb2e3
  - https://github.com/opengfx1030/vllm-rdna/compare/f6ed68b40ad880ba428b4b80c13f9e969411055d...93c59de2b50ccea1b26f299e2ac5713861ffb2e3
  - https://github.com/opengfx1030/vllm-rdna/commit/8e9fbefc3debc8e0f1107c666e39dc0e58a8d854
  - https://github.com/opengfx1030/vllm-rdna/commit/ac4bb2b913176d0693454b74561d713a0d82b9ca
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/moe_lowp_dot2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/ops.h
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/torch_bindings.cpp
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/models/inkling2_loop/amd/model.py
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/tools/rdna/recipes/inkling2-mini-tp1-offload.env
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/tests/kernels/core/test_inkling2_glue_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/commit/750bbc8ebe6f4af61cf0aa1a2d0dd2478066bab8
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_dot2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/pull/240
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/hi2.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/loader.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/quantization/hi2.py
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
---

# Inkling-2-Mini HIP kernels on gfx1030 — tip `00f106c5`

## Update @ `e7dce791`: HI2 v5.0 (`hi2v5_*`) kernels added for Qwen4-35B-A3B (#265) (2026-12-07)

`hi2_rdna2.cu` gains the HI2 v5.0 A8 kernels: transform, dense decode / prefill GEMM, int8row lookup, gate sigmoid, and MoE direct split-K. The v4 kernels described on this page keep their counts. The v5 page is [quant/hi2-v5.md](../quant/hi2-v5.md).[^e7h2-tip]

Native HIP serving kernels for Inkling-2-Mini (`inkling2_loop`) on dest `rdna_extras`, read at tip [`00f106c5`](https://github.com/opengfx1030/vllm-rdna/commit/00f106c5b035bd6d562267bfee9e4ac020b7055d) (2026-11-23 03:44 Paris, merge of PR #196). Previous watched tip: `1e1cac53`.[^tip][^cmp] Glue section updated at `f22c794a` (2026-11-24).[^tip3] DSpark draft-attention section updated at `ba9b43bc` (2026-11-24).[^tip4] Attention decode, MoE decode tiles, glue, DSpark GEMM/argmax and env gates updated at `ea8aa241` (2026-11-25), see [Update @ `ea8aa241`](#update--ea8aa241-tp1-gqa-fused-decode-nvfp4-tile-variant-attn_res_sconv-loopcd-2026-11-25).[^e5-tip] Glue and NVFP4 decode tiles updated again at `93c59de2` (2026-11-25), see [Update @ `93c59de2`](#update--93c59de2-fused-msg_gate_down_mix-nvfp4-tail-tiles-offload-prefetch-2026-11-25).[^t9-tip] Back to the [models index](README.md).

Every kernel here is wave32 and uses `V_DOT2_F32_F16` (`__builtin_amdgcn_fdot2`) as its matrix primitive, with fp32 accumulation; the one exception is the opt-in W4A8 prefill expert kernel, which uses `V_DOT4_I32_I8`.[^attn-head][^pbm-head][^pbm-sdot4] No WMMA, no MFMA. Benchmarks and tok/s are left out on purpose; see the fork's `docs/rdna2/inkling2-benchmarks.md`.

## Build

- Eight new translation units join the **gfx1030-only** source list (`if(VLLM_GPU_ARCHES MATCHES "gfx1030")`): `moe_lowp_dot2_rdna2.cu`, `moe_prefill_bm_rdna2.cu`, `inkling2_attn_rdna2.cu`, `inkling2_dspark_rdna2.cu`, `inkling2_vit_rdna2.cu`, `inkling2_linear_rdna2.cu`, `inkling2_glue_rdna2.cu`, `inkling2_fuse_attn_rdna2.cu`.[^cmake-list]
- `inkling2_vit_rdna2` and `inkling2_linear_rdna2` are compiled at `-O3`, joining `rdna_hint_flex_dense_gemm_rdna2` (RelWithDebInfo would otherwise give `-O2`).[^cmake-o3]
- Device code exists only for `__gfx1030__` (`__HIP__RDNA2__`). Other device passes get empty kernel bodies with the same signature, so a multi-arch build still compiles.[^attn-gate][^glue-gate][^fuse-gate] The attention TU also rejects anything but wave32 with `#error`.[^attn-gate]
- None of the Inkling-2 kernels uses `amdgpu_waves_per_eu`; occupancy comes from `__launch_bounds__` plus VGPR and LDS use (checked by grep over all eight files at the tip).[^tip] Still 0 hits for `waves_per_eu` in the attention, glue, DSpark and `moe_lowp_dot2` files at `ea8aa241`.[^e5-tip] Still 0 hits in the glue and `moe_lowp_dot2` files at `93c59de2`.[^t9-tip]

## Occupancy first

Compiler-reported resources are quoted from the fork's committed docs (`-Rpass-analysis=kernel-resource-usage` / build receipts). They are not hardware counters.

| Kernel | Block | VGPR | LDS / CTA | Waves/SIMD (compiler) | Source |
|---|---|---:|---:|---:|---|
| `i2_tile_pipe_kernel<3>` (prefill / verify tile, **default**) | 128 thr | 244 | 32,512 B | 4 | [^doc-tile-res] |
| `i2_tile_kernel<3>` (prior tile kernel, `tile_impl=0`) | 128 thr | 255 | 55,552 B | 2 | [^doc-tile-res] |
| `i2_tile_pipe_kernel<4>` (not a model shape) | 128 thr | 256, 84 VGPRs spilled | 37,376 B | 3 | [^doc-tile-res] |
| *Historical @ `00f106c5`…`1fdcb3a6`:* `i2_decode_fused_kernel<G,16>` (sliding-window decode, default then). Renamed `i2_decode_fused_nh_kernel` and extended to q ≤ 8 at `ea8aa241`; this receipt was not re-issued | 16 waves = 512 thr | 124, 0 spills | 8.4 KB | 8 | [^doc-fused-res][^e5-nh] |
| `i2_decode_fused_gqa_kernel<G,NW>` (new @ `ea8aa241`, default fused decode / verify ≤ 8 q) | `NW*32` thr, NW = 16 or 8 | not reported (source: 34-VGPR half-tiles, "zero spills up to G = 4") | 25,152 B (G = 3, NW = 16); 33,536 B (G = 4, NW = 16); 12,576 B (G = 3, NW = 8), arithmetic from the declarations | not reported | [^e5-gqa-lds][^e5-gqa-head] |
| `attn_res_sconv_kernel<Q,IT,NORM,MODE>` (new @ `ea8aa241`, TP = 1) | ≤ 256 thr (`row_launch_shape`) | source comment: ~104 (vs 164 with all loads overlapped) | `s_red[8][kMaxStates·(Q+1)]` fp32 with `kMaxStates = 64`: 4,096 B at Q = 1 (arithmetic; same array as `attn_res`) | not reported | [^e5-sconv-vgpr][^e5-sconv-lb] |
| `nvfp4_prefill_kernel<32,128,128>` | 128 thr | 231 (SGPR 38) | 16,512 B | 4 | [^doc-pbm-res] |
| `mxfp8_prefill_kernel<32,128,256>` | 128 thr | 243 (SGPR 52) | 16,512 B | 4 | [^doc-pbm-res] |
| `nvfp4_i8_prefill_kernel<32,128,256>` (opt-in W4A8) | 128 thr | 234 (SGPR 49) | 9,344 B | 4 | [^doc-pbm-res] |
| `attn_res_fused_kernel` (FUSE_ATTN_CHAIN) | 192 thr per token | 164 | — | — | [^doc-fuse-res] |
| `i2_sconv_kernel` / `i2_state_write_kernel` / `i2_kv_prep_kernel` | 128 thr | 33–41 / 8–10 / 61–74 | 0 | — | [^doc-conv-res] |

- The pipelined tile kernel computes the same fp32 operations in the same order as `i2_tile_kernel`, so the outputs are bit-identical. The source gives the LDS change at G = 3 as "55.5 KB -> 32.5 KB … four CTAs per WGP instead of two".[^attn-pipe]
- The doc labels the WGP residency as inference: 4 × 32,512 B fits the 128 KB of a WGP.[^doc-tile-res]
- Launch bounds by file: attention `128` (sconv, state write, kv prep, split-K decode, combine, both tile kernels) and `NW*32` for the fused decode. Glue: `256`, `kGateWaves*32`, `2*32`, `8*32`, `kRouteThreads = 256`. Linear: `256` (GEMV, f32w, argmax) and `P::T` (GEMM). ViT: `T = 128` (GEMM) and `256`. DSpark: `256`, `128`, `512`. Prefill expert: `NT = 128` and `kMetaThreads = 256`.[^attn-lb][^glue-lb][^linear-lb][^vit-lb][^dspark-lb][^pbm-lb]
- The decode expert GEMMs (`moe_gemm_{nvfp4,mxfp8}_kernel_rdna2`) have **no** `__launch_bounds__`. They run 256 threads (`THREADS_X`) and stage `block_a[BLOCK_SIZE_M][256 + 8]` in LDS, with `block_size_m` 1/2/4/8.[^lowp-geom]

## Attention (`inkling2_attn_rdna2.cu`)

| Path | Geometry | Notes |
|---|---|---|
| Split-K decode (`i2_decode_kernel`, q_len = 1) | grid `(H_kv, ceil(S_A/4), R)`, 128 thr. One wave per (request, kv head, split), 8 lanes per key | K and V stream straight from the paged cache, with **no LDS**. [^attn-head][^attn-launch] |
| *Historical @ `00f106c5`…`1fdcb3a6`:* Fused decode (`i2_decode_fused_kernel`) | grid `(H_q, 1, R)`, 16 waves (`kI2FusedWaves`). One CTA per (request, q head) | Wave partials merge in LDS (`s_acc[NW][128]` fp32), so there is no workspace and no combine launch. [^attn-fused][^attn-launch] At `ea8aa241` this is `i2_decode_fused_nh_kernel`, grid `(H_q, fused_max_q, R)` (see update). [^e5-nh] |
| GQA fused decode / verify (`i2_decode_fused_gqa_kernel`, `ea8aa241`) | grid `(H_kv, fused_max_q, R)`, `NW*32` thr. One CTA per (kv head, query offset, request) owns all G q heads | Removes the G-way repeated K/V/`proj_t` reads of the nh grid; LDS `s_acc[G][NW][128]`. [^e5-gqa-head][^e5-gqa-lds] |
| Tile (`i2_tile_kernel`) | grid `(ceil(max_q/16), H_kv*S_B, R)`, 128 thr. 16 query tokens × G heads per CTA, 64-key tiles | sQ / sK rows are 136 halves (16 B aligned, bank skew). Separate sV and sP tiles. [^attn-tile] |
| Pipelined tile (`i2_tile_pipe_kernel`) | same grid | One `sKV` buffer holds K during QK and V during PV. P stays in registers and is handed out by DPP `row_share`. Row max uses DPP `row_xmask`, not `ds_bpermute`. The V tile layout is bank-conflict free. The page table is double-buffered by tile parity. [^attn-pipe] |
| Combine (`i2_combine_kernel`) | grid `(tiles, H_kv, R)`, 128 thr | Runs only when split-K partials exist. [^attn-launch] |

- Constants: head dim 128, `kI2BR = 16` query tokens per tile CTA, `kI2BC = 64` keys per tile, `kI2MaxSplits = 256`, `kI2FusedWaves = 16`.[^attn-const]
- KV page layout: `[num_blocks, H_kv, block_size, 2*128]` fp16, with K at [0,128) and V at [128,256). The KV cache is fp16, so this file has **no KV quant path**.[^attn-head]
- DPP helpers: `i2_row_xor<M>` is `update_dpp` control `0x160 + M` (`row_xmask`), and `i2_row_share<N>` is `0x150 + N` (`row_share`). Both are gfx10+ encodings and stay within a row of 16 lanes.[^attn-dpp]
- *Historical @ `00f106c5` (policy text unchanged in `inkling2_attention_splits` at `ea8aa241`, but serving now calls `attention_splits_hip` first, see update):* Split policy (host): fused decode is selected for sliding-window layers when `VLLM_INKLING2_DECODE_FUSED` is on. Otherwise `splits_decode = min(ceil(256/groups), ceil(keys/16)/2, 256)`. `splits_tile` grows only while the tile grid is under 144 CTAs (cap 16).[^ops-splits]

## Short conv and conv-state ring

- `i2_sconv_kernel`: depthwise causal k = 4 conv over the paged conv state, one block per token, 128 threads × 4 channels.[^attn-sconv]
- The conv state is position-addressed: position p lives in `block_table[r, p >> blk_shift]` at ring row `p % ring` of an `[H, ring, W]` fp16 page. Every ring row has exactly one writer, and `ring >= k - 1 + draft length` keeps the accepted prefix intact after a speculative rejection. Introduced in `42fffe0e`.[^attn-ring][^c-42fffe0e]

## Fused decode chain (`inkling2_fuse_attn_rdna2.cu`)

- `attn_res_fused_kernel`, `__launch_bounds__(256)`, grid `(T, layers)`. It fuses the static short conv into the `attn_res` consumer and runs all the message `attn_res` of a loop pass in one launch. The source states the results are bit-identical.[^fuse-head][^fuse-lb]
- Cross-lane butterfly: `permlanex16` for lane^16, then DPP `row_xmask:8` (`0x168`), `row_xmask:4` (`0x164`), and `quad_perm` `0x4E` / `0xB1`. There is no LDS `ds_bpermute` on this path.[^fuse-xor]

## Glue (`inkling2_glue_rdna2.cu`)

- The `gate_mix` R-split kernel is 8 waves (`kMixWaves = 8`, `kMixRpw = 8`, R = 64). It is taken when `VLLM_INKLING2_FUSE_GLUE` is on, the weights are fp32 and **T ≤ 16** (since `56587204`, at `ea8aa241`).[^e5-mix] *Historical @ `f22c794a` … `1fdcb3a6`:* T ≤ 8. *Historical @ `00f106c5` … `d71bddca`:* the limit was T ≤ 4.[^glue-mix][^g2-split][^g2-old-split]
- The C++ host reads `VLLM_INKLING2_FUSE_GLUE` once and treats it as default on. The Python side (`glue.py`) also defaults it to on.[^glue-env][^py-glue]
- The router (`inkling2_glue_moe_route`) is 256 threads (8 waves, one expert row per wave). It produces logits, sigmoid, top-k and the `moe_align_block_size` layout in one launch.[^glue-route] Since `f22c794a` this is the path for T ≥ 5 only (or any T with `FUSE_GLUE=0`); T ≤ 4 takes `moe_route_small_kernel` (below). *Historical @ `d71bddca`:* this one kernel served every T.[^g2-host-route][^g2-old-grid]

### Glue update @ `f22c794a`: DPP reductions, small-T router, `gate_mix_split` to T ≤ 8 (2026-11-24)

Dest moved `d71bddca` → [`f22c794a`](https://github.com/opengfx1030/vllm-rdna/commit/f22c794a00e609fc8c03f35d374c5258f8e5187c) (Merge #206, content commit `c1ce3ec3`). The only kernel file in the delta is `inkling2_glue_rdna2.cu`; the rest is the fork doc (§8), the glue test and the JIT wrapper.[^tip3]

**Gate scope (read from the code, not the doc).** `fuse_glue()` is unchanged: `VLLM_INKLING2_FUSE_GLUE` unset means on, `0` or empty means off, read once.[^g2-env] In the C++ only two call sites test it: the `gate_mix` split choice and the small-T router branch.[^g2-split][^g2-host-route] The DPP helpers and the `attn_res` rewrite are compile-time on `__HIP__RDNA2__` and are **not** behind the env var, so `FUSE_GLUE=0` does not bring back the `__shfl_xor` reductions or the old `attn_res` barriers. The fork doc's "`=0` restores the previous paths" holds for the router and `gate_mix` split only.[^g2-xor][^g2-doc]

**Wave32 cross-lane butterfly (`xor_lane_i32<O>`, `xor_lane<O>`, `wave_sum`, `wave_max`, new `wave_sum_n<N>`).**[^g2-xor]
- Under `#if defined(__HIP__RDNA2__)`: O = 16 is `__builtin_amdgcn_permlanex16(x, x, 0x76543210, 0xfedcba98, false, false)`; O = 8 / 4 / 2 / 1 are `__builtin_amdgcn_update_dpp(x, x, ctrl, 0xF, 0xF, false)` with `ctrl` = `0x168` / `0x164` / `0x4E` / `0xB1`. Other device passes keep `__shfl_xor(x, O)`. The source comment calls the butterfly "bit-identical to shfl_xor".
- Encodings: in LLVM's `DppCtrl` enum `ROW_XMASK0 = 0x160` … `ROW_XMASK_LAST = 0x16F` and `QUAD_PERM` is `0x00`–`0xFF`, so `0x168` / `0x164` are `row_xmask:8` / `row_xmask:4`.[^llvm-dppctrl] `quad_perm` packs four 2-bit source lanes, lane 0 in the low bits: `0x4E` is `[2,3,0,1]` (lane ^ 2) and `0xB1` is `[1,0,3,2]` (lane ^ 1).[^isa70648-g2] With identity selects, `v_permlanex16_b32` has every lane read the same lane index in the other 16-lane row, i.e. lane ^ 16.[^isa70648-g2] Same shape as the fused-chain butterfly above and the full-wave Take row in [dpp-crosslane-occupancy.md](../../silicon/occupancy/dpp-crosslane-occupancy.md).[^fuse-xor]
- `wave_sum_n<N>` runs the five steps across an array of N values one step at a time, so N independent reductions are interleaved.[^g2-xor]
- Users in this file: `block_sum` (so `rms_norm`) calls `wave_sum`; `attn_res`, the gate kernels and the routers call `wave_sum` / `wave_sum_n` / `wave_max`; `route_topk_wave`'s arg-max runs the butterfly on both the value and the expert id (`xor_lane` + `xor_lane_i32`).[^g2-xor][^g2-topk]
- `route_topk_wave` now broadcasts the selected weight with `__shfl(mine, bi & 31)` from the owning lane, not a `wave_sum` over a one-hot vector.[^g2-topk]
- *Historical @ `d71bddca`:* `wave_sum` / `wave_max` were a `for (o = 16; o > 0; o >>= 1) __shfl_xor` loop on all archs (each step a `ds_bpermute` + `lgkmcnt` wait on gfx1030, see the DPP page), and the top-k arg-max used the same `__shfl_xor` loop.[^g2-old-xor][^g2-old-topk]

**`attn_res` (`attn_res_body`, still `__launch_bounds__(256)`).**[^g2-attn][^g2-attn-lb]
- Pass 1 issues `fetch()` for all register-resident states (`kNReg = 6`) before reducing any of them, then reduces with `wave_sum_n<Q+1>`.
- `s_tot[kMaxStates*(Q+1)]` and `s_coef[Q][kMaxStates]` are gone. After the one barrier that publishes `s_red`, **every wave** sums `s_red` across waves itself and computes `rsqrt`, the softmax and the coefficients in registers (two states per lane). Pass 2 reads each coefficient with `__shfl(coef[q][u], j)`. That is `kMaxStates·(2Q+1)·4 B` less static LDS per CTA (`kMaxStates = 64`), and the softmax section drops from three barriers to one.
- RMSNorm epilogue (`NORM`): `wave_sum_n<Q>` replaces the barrier before the `s_nrm` write, and the `norm_w` row(s) are loaded into registers before the single remaining barrier. NORM build: five barriers become two; non-NORM: three become one.
- Occupancy: block size and launch bounds are unchanged and the static LDS only shrinks. The cost moves to VGPRs (`coef[Q][2]`, `tot_q[Q][2]` and `nw[Q][ITER]` held live). The fork did not publish a new VGPR count for this kernel, so none is given here.[^g2-doc]
- *Historical @ `d71bddca`:* threads striped over `s_tot`, wave 0 alone did the softmax into `s_coef`, and pass 2 read `s_coef` from LDS, with three barriers in that section and two in the norm epilogue.[^g2-old-attn]

**`moe_route_small_kernel<WT, TB>` (T ≤ 4, `FUSE_GLUE` on).**[^g2-small][^g2-host-route]
- `__launch_bounds__(kRouteSmallThreads)` with `kRouteSmallThreads = 128` (4 waves); `TB` is 1 / 2 / 4 by T. Launched with **0 B dynamic LDS**; grid = `nzero + E`, i.e. one CTA per expert plus the zero-fill CTAs (`NT = 1`, `NEG = E`).
- Each expert CTA's 128 threads split H for that expert's row: fp32 weights via `fmaf` on fp16 `x`, fp16 weights via four `__builtin_amdgcn_fdot2` per `uint4`. `x` is read straight from global memory (no staging in LDS). The result is `wave_sum_n<TB>`, then a 4-way sum through `s_part[4][TB]`.
- One device-wide "barrier": each CTA writes its logits, `__threadfence()`, then `atomicAdd` on `counters[0]`. The CTA that sees `E - 1` does top-k (`route_topk_wave`, which now also writes ids as bytes into `s_flat_ids[8*16]`) and the align in LDS. Each thread owns experts `tid` and `tid + 128` (so E ≤ 255 is covered), counts with a linear scan, prefix-sums with `__shfl_up`, and writes `expert_ids` / `sorted_ids` / `post_pad`. No histogram, ballot or sort pass. The last arriver resets `counters[0]`.
- Static LDS only: `s_part`, `s_flag`, `s_flat_ids`, `s_ws[8]`, plus `route_topk_wave`'s `s_sel_id` / `s_sel_w` (`[8][16]`, sized for 8 waves even though this kernel has 4).
- The host branch is capped at T ≤ 4. The source says that at T = 5..8 "per-CTA register pressure and the serial align loop make the 16-CTA path faster". The device-side comment still says "T <= 8"; the host gate is the one that applies.
- The large path (T ≥ 5) is unchanged: `kRouteThreads = 256`, `NEG = clamp(ceil(kMinCtas/NT), 1, ceil(E/8))` (16 for E = 128), dynamic LDS `max(tb·H·xsz, kAlignSmemBytes)`.[^g2-host-route]

**`gate_mix_split_kernel` to T ≤ 8.** The split condition is now `fuse_glue() && !w16 && T <= 8 && R == kMixWaves * kMixRpw`, with `tb = gate_tb(T, 4)`. So T = 5..8 runs `ntiles = 2` tiles of TB = 4 instead of falling back to the 1-wave `gate_mix` kernel. Block (`kMixWaves*32` = 256) and launch bounds are unchanged.[^g2-split][^g2-gate-tb]

**Qualification (fork doc, not re-run here).** §8 reports the glue oracle `test_inkling2_glue_rdna2.py` passing with both `FUSE_GLUE=1` and `=0`, 5/5 hand mutants killed, and a 6-arch `archdiff` with no differences outside gfx1030. The test adds an `E = 255, K = 16, T = 2` route case and runs the repeated-launch race test at T = 1, 3, 4, 8, 17.[^g2-doc][^g2-test] Microbench and serving numbers are left in the fork doc on purpose.

## Dense linear, ViT, DSpark

- `inkling2_linear_rdna2.cu`: GEMV for M ≤ 16 (8 waves, 48 KiB LDS activation chunk budget). Above that, a register-tiled dot2 GEMM picked from 6 designs (BM×BN 128×128, 256×128, 128×64, 64×128, 32×128, 64×64), with `kGemmMinM = 17`.[^linear-const]
- `inkling2_vit_rdna2.cu`: the GEMM is the "D1" design of `rdna_hint_flex_dense_gemm_kernel.cuh`: a 128×128 tile, BK 32, 8×16 accumulators per thread, 128 threads, XOR-swizzled LDS, B-fragment dword rotation and buffer-descriptor loads.[^vit-gemm]
- `inkling2_dspark_rdna2.cu`: head 128, 8 block rows, GQA 3 (24 q / 8 kv), 64-key attention tiles, Markov rank 256. The GEMV stages a 512-K activation chunk in LDS per 8-wave block.[^dspark-const]

### DSpark draft attention update @ `ba9b43bc`: LDS-staged K/V, DPP reductions, per-query combine (2026-11-24)

Dest moved `f22c794a` → [`ba9b43bc`](https://github.com/opengfx1030/vllm-rdna/commit/ba9b43bcd479acc4bddcc98a375a31152279a872) (Merge #207, content commit `08a30fad`). The only HIP file in the delta is `inkling2_dspark_rdna2.cu`; the rest is Python (graph capture, TP draft vocab), recipes, tests and the fork doc.[^tip4] Constants are unchanged: `kHead = 128`, `kBlockRows = 8`, `kQPerKv = 3`, `kNumQ = 24`, `kTile = 64`, `kPartStride = 130`.[^d4-const]

**`attn_split_kernel` (still `__launch_bounds__(256)`, grid `(splits, kv_heads, num_reqs)`).**[^d4-split][^d4-launch]
- Static LDS, from the declarations and constants (arithmetic, not a compiler receipt): `qs[24][136]` half = 6,528 B; new `kv_s[64][136]` half = 17,408 B; `ss[24][64]` float = 6,144 B; `koff[64]` long long = 512 B; `m_run` / `l_run` / `alpha_s` `[24]` float = 288 B. Total **30,880 B** per CTA (30.2 KiB). The source comment rounds this to "~30.8 KB".[^d4-lds]
- Residency from LDS alone: 4 × 30,880 = 123,520 B fits the 128 KiB WGP pool, and 5 × 30,880 = 154,400 B does not, so LDS caps the kernel at **4 CTAs/WGP** (32 waves). Rounding each CTA to the ISA 1 KB granule (31,744 B) gives the same 4.[^rocm-gpu-arch-specs-d4][^lds-granule-d4] The source comment says "< 32 KB -> 4 CTAs/WGP". The VGPR count was not published and was not compiled here, so whether VGPRs bind before LDS is **unverified**.
- *Historical @ `f22c794a`:* the LDS was only `qs[24][128]`, `ss`, `koff` and the three run arrays, 13,088 B per CTA. K and V were not staged.[^d4-old-lds]
- `qs` and `kv_s` rows are padded to `kHeadPad = kHead + 8` = 136 halves (272 B). The comment says this is to "avoid LDS bank conflicts while keeping 16B alignment". That is the code's stated reason; bank behaviour was not measured here. This is the same 136-half row as the `i2_tile_kernel` sQ / sK rows above.[^d4-lds]
- **K staging.** Each 64-key tile is loaded from the paged cache once with 16 B loads: 16 threads per key (`ld_c8 = tid & 15`), 16 keys per pass (`tid >> 4`), 4 passes. Keys past `nt` are written as zeros. QK then reads K from `kv_s`, with the same mapping as before: 64 keys × 4 thread groups of 6 queries, `dot8` = four `__builtin_amdgcn_fdot2` (`V_DOT2_F32_F16`).[^d4-kstage][^d4-dot8]
- **V prefetch.** After the QK barrier, each thread loads its 4 V chunks (`uint4 v_reg[4]`, 16 VGPRs) from global memory **before** the online softmax and writes them into the same `kv_s` buffer after it, followed by one barrier. So V reuses the K buffer, and the global V latency overlaps the softmax.[^d4-vstage]
- **PV remap.** 8 waves × 3 queries (`wave*3 .. wave*3+2`) and 32 lanes × 4 dims (`lane*4 .. lane*4+3`). Each key is one 8 B `uint2` LDS read per lane and `fmaf` into `o[3][4]`. The partial store is two `float2` per query, because `kPartStride = 130` floats is 8 B-aligned but not 16 B-aligned for odd `qi` (source comment).[^d4-pv]
- *Historical @ `f22c794a`:* QK read K straight from the cache row (`cache + koff[kk]`), so the 4 `g4` threads of a key each read the same 256 B row. PV read V from the cache as one `__half2` per thread per key, with `o[6][2]`, `dp = tid & 63` and `gq = tid >> 6` (4 groups × 6 queries, 2 dims per thread).[^d4-old-split]
- The host split count is unchanged: `attention_splits(R) = clamp(ceil(1024 / (R·8)), 1, 512)`, so 128 splits at R = 1. The `8` is a literal, not `kv_heads`. The fork doc's "Adaptive `num_splits`" line does not match this delta, since `attention_splits` is identical at `f22c794a` and `ba9b43bc`.[^d4-splits][^d4-old-splits][^d4-doc]

**`attn_combine_kernel` (still `__launch_bounds__(128)`, 128 threads = one per dim).**[^d4-combine][^d4-launch]
- Grid is now `num_reqs · kv_heads · kNumQ`, one CTA per (request, kv head, query): `qi = blockIdx.x % 24`. Each CTA does one max pass and one weighted-sum pass over the active splits for its query. With 8 KV heads in the cache (the file's "24 q heads / 8 kv heads" GQA constant), that is 1 · 8 · 24 = **192 CTAs at R = 1**, which matches the source comment ("192 CTAs at b=1 instead of 8"). `kv_heads` is read from the cache tensor, so a cache with fewer local KV heads gets proportionally fewer CTAs.[^d4-combine][^d4-launch]
- *Historical @ `f22c794a`:* grid `num_reqs · kv_heads` (8 CTAs at R = 1), and each CTA looped over all 24 queries serially.[^d4-old-combine]

**Wave32 reductions (`dspark_xor_lane<O>`, `warp_sum`, `warp_max`).**[^d4-xor]
- Under `#if defined(__HIP__RDNA2__)` the butterfly is the same as in the glue update above: O = 16 → `permlanex16(x, x, 0x76543210, 0xfedcba98, false, false)` (lane ^ 16); O = 8 / 4 → `update_dpp` `0x168` / `0x164` (`row_xmask:8` / `:4`); O = 2 / 1 → `quad_perm` `0x4E` / `0xB1` (lane ^ 2 / ^ 1). All use `row_mask = bank_mask = 0xF` and `bound_ctrl = false`. Other device passes fall back to `__shfl_xor(v, O)`.[^d4-xor][^llvm-dppctrl][^isa70648-g2]
- In this file only `warp_sum` and `warp_max` changed. Callers: the split-kernel online softmax (`warp_max`, `warp_sum`), `qkv_prep_kernel`, `fold_bias_kernel` and `block_sum<NV>` (so `mix_rms`, `embed_block`, `add_rmsnorm`). The other `__shfl_xor` loops (GEMV K-split reduce, Markov step, argmax value/index) are untouched at `ba9b43bc`.[^d4-xor][^d4-shfl-left]
- *Historical @ `f22c794a`:* `warp_sum` / `warp_max` were `for (m = 16; m >= 1; m >>= 1) __shfl_xor` loops on all archs.[^d4-old-xor]

**Qualification (fork doc, not re-run here).** The doc reports 29/29 attention oracle tests, 5/5 hand mutants killed and a clean 6-arch `archdiff` (0 diffs on gfx90a/942/950/1100/1200). Microbench, tok/s and serving numbers are left in the fork doc on purpose.[^d4-doc]

## MoE experts

**Decode (`moe_lowp_dot2_rdna2.cu`, from `7eeb0da8`).**[^c-7eeb0da8]
- NVFP4 (`[E, K/8, N]` u32 + e4m3 scale per 16 K + per-expert global) and MXFP8 (`[E, K/4, N]` + UE8M0 per 32 K) weights dequantise on the fly into `V_DOT2`.
- The kernels keep the MXFP4 skeleton (`block_size_m` 1/2/4/8, packed-fp16 CAS atomic-add epilogue).
- gfx1030 has no fp8 conversion instruction, so e4m3 is decoded with integer ops.[^lowp-head]

**v_perm dequant (`e505d4d4`).** `dequant_e2m1_8_fp16_fast` spreads the sign and 3-bit magnitude of four nibbles into bytes. Four `v_perm_b32` (`__builtin_amdgcn_perm`) then place them in the fp16 high bytes. The source says this takes "19 VALU ops per word instead of ~48" and gives bit-identical results.[^lowp-perm][^c-e505d4d4]

**Prefill (`moe_prefill_bm_rdna2.cu`, from `45a46d5a`).**[^c-45a46d5a]
- A block owns up to `kRows = 32` routed rows of one expert and the whole K range, with `kNt = 128` threads × 4 columns.
- The LDS chunk is `kNvfp4Kc = 128` (double-buffered), `kMxfp8Kc = 256`, or `kI8Kc = 256`.
- NVFP4 activations are K-permuted (0,4,1,5,2,6,3,7) inside each 8-K word with `v_perm`, so one shift and mask decodes two nibbles.[^pbm-head][^pbm-perm]
- **W4A8 (opt-in).** The first dot of a chain is inline asm `v_dot4_i32_i8 %0, %1, %2, 0`, the untied VOP3P form with an inline 0. The source says the tied `v_dot4c` chosen for `sdot4(a,b,0)` would need a `v_mov 0`. e2m1 → int8 uses a three-`v_perm` LUT.[^pbm-sdot4]
- **K-tail gate (update @ `d71bddca`).** The NVFP4 prefill kernel now accepts any `K % 32 == 0`: the host check is `size_k % 32 == 0` (was `size_k % kNvfp4Kc`, i.e. 128), the chunk count rounds up (`nchunks = (size_k + KC - 1) / KC`), activation staging zero-fills K offsets at or past `size_k`, and each chunk runs `ng = min(KC, size_k - ck*KC) >> 4` 16-K scale groups in steps of two (32 K per step). `kNvfp4Kc` stays 128 and `__launch_bounds__(NT)` is unchanged. The initial weight/scale prefetch is now predicated on `active`.[^pbm-ktail]
- **Eligibility (update @ `d71bddca`).** `_prefill_supported()` now requires only `hidden % 32 == 0` and `intermediate % 32 == 0` for both formats, so at TP = 2 (I = 576) and TP = 4 (I = 288) the NVFP4 layers also take the 32-row prefill kernels.[^py-moe-ktail] *Historical @ `5ba9a09a`:* NVFP4 needed K % 128 (MXFP8 K % 32), so at TP = 2 / 4 only the MXFP8 layers used them and NVFP4 kept the decode-shaped kernels.[^py-moe-old]
- The fork's §7.4 resource receipt (source of the occupancy table above) was not re-issued in this change, so VGPR / LDS for the K-tail build are not re-reported and those rows stay pinned to `00f106c5`.[^tip2]
- **Python gates.** `VLLM_INKLING2_PREFILL_BM` defaults to `1`, with `VLLM_INKLING2_PREFILL_BM_MIN_TOKENS` = 128. `VLLM_INKLING2_PREFILL_INT8` defaults to `0`.[^py-moe-prefill]

## Update @ `ea8aa241`: TP=1 GQA fused decode, NVFP4 tile variant, `attn_res_sconv`, LoopCD (2026-11-25)

Dest moved `1fdcb3a6` → [`ea8aa241`](https://github.com/opengfx1030/vllm-rdna/commit/ea8aa2418e6373de1537fa56e4ae0911ef6162a6) (2026-11-25 08:24 Paris, merge of PR #211; the range also merges #209 and #210, 17 commits). The kernel files that changed are `inkling2_attn_rdna2.cu`, `inkling2_dspark_rdna2.cu`, `inkling2_glue_rdna2.cu`, `moe_lowp_dot2_rdna2.cu` and `rdna_expert_cache.cu`. `CMakeLists.txt` and `cmake/` are not in the diff, so the gfx1030 source list and arch list are as above. The range `ba9b43bc` → `1fdcb3a6` (PR #208) touches no `csrc/` file, so the `ba9b43bc` sections still describe `1fdcb3a6`.[^e5-tip][^e5-cmp]

**Occupancy first.**
- New `i2_decode_fused_gqa_kernel<G, NW>` with `__launch_bounds__(NW * 32)`. NW is `kI2FusedWaves = 16` or the new `kI2FusedWavesShort = 8`, and `static_assert(NW >= G)` holds. The LDS is `s_acc[G][NW][128]` fp32 plus `s_ml[G][NW][2]` and `s_w[G][NW]`. That is (12·G·NW + 512·G·NW) B, or 25,152 B at G = 3, NW = 16, and 12,576 B at G = 3, NW = 8 (arithmetic from the declarations, not a compiler receipt).[^e5-gqa-lds]
- The source says each 16-key super-tile is streamed in two 8-key halves (`I2FdHalf`, "34 VGPRs instead of 68") so all G query accumulators stay in registers, with "zero spills up to G = 4". The fork did not commit a resource receipt for this kernel, so VGPR count and waves/SIMD are not recorded here.[^e5-gqa-head]
- The old per-q-head kernel is now `i2_decode_fused_nh_kernel<G, NW>`. It has the same `NW*32` launch bounds and the same `s_acc[NW][128]` LDS (8,384 B at NW = 16), but its grid is now `(H_q, fused_max_q, R)`, and it returns on `q_len > fused_max_q` instead of `q_len != 1`.[^e5-nh]
- New `attn_res_sconv_kernel` is `__launch_bounds__(256)` and launches at the `row_launch_shape` block (≤ 256 threads, 1–4 float4 per thread). The source comment says it computes the conv partial in its own prologue scope "(~104 VGPRs vs 164 VGPRs when all loads overlap)". That is a source comment, not a receipt.[^e5-sconv-vgpr][^e5-sconv-lb]
- New launch bounds: DSpark `indexed_gemm_kernel` `__launch_bounds__(P::T)`; LoopCD `loopcd_{blend,readout,prepare_hidden,logits_stats,logits_apply}_kernel` all `__launch_bounds__(256)`. The tile kernels, split-K decode and combine keep their bounds and LDS (no `__shared__` change outside the two fused-decode kernels).[^e5-indexed][^e5-loopcd]

**Attention host policy (`inkling2_attention`, `fae1b90d` + `97e70270`).**[^e5-policy][^c-fae1b90d][^c-97e70270]
- `splits_decode = splits_tile = 0` (`fused_all`) is now valid for `max_query_len ≤ kI2FusedMaxQ = 8`. That runs one fused launch for every request with no tile or combine launch.[^e5-fusedall]
- `tile_impl` bits: bit 0 picks the pipelined tile; bit 1 skips the `i2_decode_*` launch on uniform multi-query batches (`skip_decode`); bits 2–3 force NW = 8 / 16; bit 4 forces the nh grid.[^e5-tileimpl]
- Default choice: the nh grid when `fused_max_q == 1` and `H_kv · R < 24` (no NW override). Otherwise the GQA grid, with NW = 8 when `H_kv · q · R > 36` and `0 < window ≤ 1024`, else NW = 16. The source comment's reason is that the nh grid fills all 36 WGPs at q = 1 with few CTAs. `VLLM_INKLING2_DECODE_FUSED=nh` and `VLLM_INKLING2_FUSED_WAVES` override it.[^e5-policy]
- Python side (`attention_splits_hip`): it returns `(0, 0, None)` when `1 ≤ max_query_len ≤ 8` and (`0 < window ≤ 1024` or `max_seq_len ≤ 1024`). Uniform multi-query batches on the tile path get `tile_impl = base | 2` (skip decode), with `base` = pipelined tile unless `PREFILL_ATTN_TILE=0` or a sliding layer has ≤ 32 query tokens.[^e5-py-splits]
- `e3190664` moves `kI2BC = 64` and `kI2SubTile = 16` inside the `__HIP__RDNA2__ || !__HIP_DEVICE_COMPILE__` guard, together with the wave32 `#error`. The parameter structs (`I2ConvMeta`, `I2AttnArgs`) moved to global scope so the non-gfx1030 empty stubs share them. Values are unchanged.[^e5-guard][^c-e3190664]

**Conv state written in-op (Python gate, `97e70270`).** `conv_writes_in_op` now lets the conv op write the state when `max_query_len ≤ max(1, ring_rows − (k − 1))` (and not in a piecewise capture). *Historical @ `1fdcb3a6`:* only `max_query_len == 1`. The C++ `write_state` handling did not change.[^e5-convwr]

**MoE decode expert GEMM (`moe_lowp_dot2_rdna2.cu`, `56587204` + `fae1b90d`).**[^c-56587204][^c-fae1b90d]
- `moe_gemm_nvfp4_kernel_rdna2` is now templated on `TX` (threads) and `BK` (K tile), defaulting to `THREADS_X = 256` and `BLOCK_KN_SIZE = 256`, with `static_assert(BK % 32 == 0)`. LDS is `block_a[BLOCK_SIZE_M][BK + 8]` fp16. Activation staging loops `tk = t; tk < BK; tk += TX`. Still no `__launch_bounds__`.[^e5-lowp-kernel]
- Tile variants: `0` (default) = TX 256 × BK 256. `1` = TX 128 × BK 256, only for `block_size_m ≤ 4`. Picked by `VLLM_INKLING2_NVFP4_VARIANT` (read once) or `moe_nvfp4_set_variant_rdna2`, which only the microbench binds. A third variant (TX 256 × BK 384) was removed in `fae1b90d`. The MXFP8 decode kernel has no variant switch and keeps the 256 × 256 tile.[^e5-variant][^e5-bk384]
- Python `block_size_m` (FUSE_GLUE spec table). MXFP8 is now `(1→1, 12→2, 48→4)` (`56587204`); *historical @ `1fdcb3a6`:* `(4→1, 48→2)`. NVFP4 is raised to ≥ 4 when `max_query_len ≥ 6` and `num_tokens ≥ 8` (`fae1b90d`).[^e5-bm][^e5-bm-old]

**Glue (`inkling2_glue_rdna2.cu`, `56587204` + `3aee7f0a`).**[^c-56587204][^c-3aee7f0a]
- `attn_res_sconv_kernel<Q, ITER, NORM, SCONV_MODE>` fuses the 4-tap static short conv (fp32 weight `[H, 1, 4]`, scale `1/√5`) into the `attn_res` prologue. In-chunk taps come from `x`, earlier ones from the paged conv ring (`GlueConvMeta`). Mode 1 is `x0 + sconv(cx)`; mode 2 is `sconv(cx)`. It can write the conv state and a bf16 or fp32 second norm output (Q = 1). The Python gate is TP = 1 and ≤ 64 tokens (`_SCONV_FUSE_MAX_TOKENS`).[^e5-sconv-vgpr][^e5-model-sconv]
- `gate_mix_split_kernel` gate raised to T ≤ 16 (above).[^e5-mix]
- LoopCD kernels (`3aee7f0a`) are fp32 streaming kernels with no DOT and no `fdot2`. `loopcd_logits_*` split the vocab over `S = clamp(72 / B, 1, 32)` CTAs per row (capped at `ceil(V/256)`), with `s_m[8]` / `s_l[8]` LDS and wave reductions.[^e5-loopcd]

**DSpark (`inkling2_dspark_rdna2.cu`, `6e0dbd58`).**[^c-6e0dbd58]
- `gemv_kernel` takes an optional `w_row_ids` (int32/int64) and reads weight rows `w + w_row_ids[r]·ldw` in place, with no subset copy. The row/wave layout (`kGemvWaves = 8`) and the `dot8` = four `fdot2` loop are unchanged.[^e5-gemv]
- New `indexed_gemm_kernel<P>` is the same `rdna_hint_flex` designs D1–D6 (`IdxD1..IdxD6`, DMA = 0), with weight rows gathered through `w_row_ids`. The source says this keeps "exact fp32 accumulation order and single fp16 store rounding". LDS is `P::LDS_BYTES` per design (not re-derived here).[^e5-indexed]
- `argmax_rows_kernel` (`__launch_bounds__(512)`) can remap the winning index through `token_map` and write to a strided column.[^e5-argmax]

**Expert offload (`1850737d`).** `rdna2_expert_cache_copy` accepts 1–8 payload tensors (was exactly 6). It is a host `hipMemcpyBatchAsync` path gated to `gfx103x`, with no device kernel. The new recipe `inkling2-mini-tp1-offload.env` sets only `VLLM_INKLING2_MOE_OFFLOAD_*` and `VLLM_KV_CACHE_MARGIN_FLOOR_MIB`. None of the TP = 1 recipes in the range set a HIP-kernel gate, so the defaults above apply.[^e5-offload][^c-1850737d]

## Update @ `93c59de2`: fused `msg_gate_down_mix`, NVFP4 tail tiles, offload prefetch (2026-11-25)

Dest moved `f6ed68b4` → [`93c59de2`](https://github.com/opengfx1030/vllm-rdna/commit/93c59de2b50ccea1b26f299e2ac5713861ffb2e3) (2026-11-25 21:29 Paris, merge of PR #217; the range merges #213–#217). `ea8aa241` → `f6ed68b4` (#212) is docs only. Only commit `8e9fbef` (#213) touches `csrc/`: `inkling2_glue_rdna2.cu` (+409), `moe_lowp_dot2_rdna2.cu` (+33), `ops.h` and `torch_bindings.cpp`. #214–#217 are Python, recipes and tests. `CMakeLists.txt` and `cmake/` are not in the diff, so the gfx1030 source list and arch list are unchanged.[^t9-tip][^t9-cmp][^t9-c213]

**Occupancy first: `gate_down_mix_fused_kernel<TB, 8, NORM>` (new).**
- `__launch_bounds__(kMixWaves * kWave)` = 8 × 32 = **256 threads** (8 waves). No `amdgpu_waves_per_eu`. VGPR count is not reported in the repo (no receipt), so waves/SIMD is not recorded here.[^t9-fused-lb][^t9-consts]
- Dynamic LDS = `max(TB·2H·2 B, 8·TB·2·32·16 B)` = `max(4·TB·H, 8192·TB)` B, plus 4 B static `s_last`. At H = 2304 (the shape the fork's glue tests use): TB = 1 / 2 / 4 → 9,216 / 18,432 / 36,864 B (the down-phase fp16 staging of `[h | m]` wins over the mix partials). Arithmetic from the launcher, not a compiler receipt.[^t9-fused-lds][^t9-test-h]
- Edge: the host gate allows H ≤ 4096. At H = 4096 and TB = 4 (T ≥ 3) the dynamic LDS is exactly 65,536 B, plus 4 B static, which is over the 64 KB per-workgroup cap in [hip-craft.md](../../silicon/hip-craft/hip-craft.md). Not a model shape at H = 2304; arithmetic only, not run.[^t9-fused-gate][^t9-fused-lds]
- Grid `(C = ceil(H/128), G, ntiles)`, TB = `gate_tb(T, 4)` (1, 2, 4). The host fuses only when `C·G·ntiles ≤` the device's `hipDeviceAttributeMultiprocessorCount`, so the whole grid is meant to be co-resident. At H = 2304 that is C = 18; with G = 3 it gives 54 CTAs for T ≤ 4 and 108 for T = 5–8, so if the device reports 72 (the fork's own NVFP4 comment calls V620 "72-CU") G = 3 fuses only at T ≤ 4. What the attribute returns on V620 in WGP mode is not checked here (unsourced).[^t9-fused-gate][^t9-lowp-k192]
- Phase 1: CTAs `cc < 8` (8 CTAs × 8 waves = 64 rows = R) compute the rank-64 down projection with `__builtin_amdgcn_fdot2` (fp16 `wd` × fp16-staged unit rows, 4 `fdot2` per `uint4`), write `d` and bump a down counter. Phase 2: every CTA prefetches its fp32 `wf`/`wg` rows, then thread 0 spins on the counter with `s_sleep(1)` until all 8 down CTAs land, and does the fp32 `fmaf` mix (not DOT), `tanh` gate and partial RMS sums. The last CTA per tile applies RMSNorm and resets both counters.[^t9-fused-body]
- Progress needs the 8 down CTAs, which never wait, to get dispatched while waiters spin. They are the lowest `blockIdx.x` of each `(y, z)`. HIP does not document a dispatch-order guarantee (unsourced).[^t9-fused-body]
- Fallback, unchanged kernels: `msg_gate_down` then `msg_gate_mix` (2 launches) when `VLLM_INKLING2_FUSE_GLUE=0`, fp16 `wf`, no norm output, T > 16, R ≠ 64, C < 8, H > 4096, H % 8 ≠ 0, missing workspace, or grid > CU count. All four `model.py` call sites now call the fused op. `gate_counters` grows from 3·T to 6·T ints (mix + down).[^t9-fused-gate][^t9-model][^t9-glue-py]
- Op schema: `inkling2_glue_msg_gate_down_mix(h, m, wd, d!, wf, wg, norm_w?, out!, scratch!?, partials!?, counters!?, eps, norm_eps)`.[^t9-ops]

**NVFP4 decode expert GEMM tails (`moe_lowp_dot2_rdna2.cu`, variant 0 only, `BLOCK_SIZE_M ≤ 4`).**
- Still no `__launch_bounds__` and no `waves_per_eu` on `moe_gemm_nvfp4_kernel_rdna2`. Block = TX threads, each owning 4 N columns, so N per CTA = 4·TX. LDS = `block_a[BM][BK + 8]` fp16 = 2·BM·(BK + 8) B. The dequant path is unchanged: e4m3 scale per 16 K × global, `dequant_e2m1_8_fp16_fast`, and `dot22_8_f` (fdot2). No sdot4 or sdot8.[^t9-lowp-kernel]
- **K-split BK = 192** (`<T, 1, 256, 192>`): BM = 1, `num_token_blocks ≤ 8`, K % 192 = 0 and K % 256 ≠ 0. LDS = 2·1·200 = 400 B. The `BK % 32` assert holds (6 × 32). K = 1152: 6 full K-CTAs instead of 5 with the last one half full (128 of 256). K = 576: 3 instead of 3 with the last one ¼ full (64 of 256). The source comment claims "144 CTAs = 2/CU on 72-CU V620, 0 VGPR spill" (comment, not a receipt).[^t9-lowp-k192]
- **N-tile TX = 64** (`<T, BM, 64, 256>`, 256 columns per CTA): only for w13 (`gate_cap == 0`), when `N mod 1024 == 128` (any BM), or `== 256` with BM ≥ 2 or ≥ 24 token blocks. LDS = 528·BM B (528 / 1,056 / 2,112 for BM 1 / 2 / 4). N = 2304: 9 full N-CTAs instead of 3 with the last one 25% used. N = 1152: 5 N-CTAs, the last one half used, instead of 2 with the last one 12.5% used. Activation staging goes from 1 to 4 iterations per thread (`tk += 64` over BK = 256).[^t9-lowp-tx64]
- *Historical @ `f6ed68b4`:* variant 0 always ran TX 256 × BK 256. The `VLLM_INKLING2_NVFP4_VARIANT=1` path (TX 128) is unchanged and is checked before these tails.[^t9-lowp-k192][^e5-variant]

**Expert offload prefetch (#214, Python only).** Layer-ahead prefetch reuses `inkling2_glue_moe_route` on the current MoE input to predict the next layer's experts, reads them back through a pinned host buffer, and queues up to `PREFETCH_MAX` missing experts on a shared non-blocking `copy_stream`. Decode only, at ≤ the fused-SwiGLU token cap. There is no new device kernel. The copies are H2D DMA, so they leave the CUs free only while SDMA is on (`HSA_ENABLE_SDMA` default 1; 0 = blit/compute copy, see [rccl-p2p.md §2.6](../../silicon/interconnect/rccl-p2p.md)).[^t9-moe-pref][^t9-glue-py]

**Unchanged on the HIP side.** #215 (KV margin, amdsmi guard), #216 (LoopCD idle path) and #217 (27b-awq recipe, `rdna_hint_flex_moe.py` ids/`silu_and_mul` cleanup) touch no `csrc/` file.[^t9-cmp]

## Update @ `8d141bdc`: zero-copy hybrid offload expert GEMMs, MXFP8 BK 192 (2026-11-27)

Dest moved `93c59de2` → [`8d141bdc`](https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (merge of #229, 2026-11-27 08:45 Paris). For Inkling-2, the HIP change is `750bbc8e` (#222). It adds the new `moe_lowp_offload_rdna2.cu` (gfx1030-only CMake list) and an MXFP8 K-tail in `moe_lowp_dot2_rdna2.cu`. The same commit's all-reduce work is on [rdna-allreduce.md](../../silicon/interconnect/rdna-allreduce.md).[^t8d-tip][^t8d-c222][^t8d-cmake]

**Occupancy first: `moe_gemm_{nvfp4,mxfp8}_hybrid_kernel_rdna2` (new).**
- The tile is the same as the existing decode/verify expert GEMMs. Block = TX threads (256, or 64 for the NVFP4 TX 64 tail), each owning 4 N columns. There is no `__launch_bounds__` and no `waves_per_eu`. LDS = `block_a[BM][BK + 8]` fp16 = 2·BM·(BK + 8) B: 528 / 1,056 / 2,112 / 4,224 B for BM 1 / 2 / 4 / 8 at BK 256, and 400 B at BK 192 (arithmetic). LDS is not the limiter. No VGPR receipt exists, so waves/SIMD is not recorded.[^t8d-o-nv][^t8d-o-mx][^t8d-o-launch]
- The NVFP4 hybrid launcher repeats the `93c59de2` tail selection (BK 192 when BM = 1, ≤ 8 token blocks, K % 192 = 0 and K % 256 ≠ 0; TX 64 for the w13 N-tails). The MXFP8 hybrid launcher only has the BK 192 tail. `block_size_m` must be 1, 2, 4 or 8.[^t8d-o-launch]
- DOT: `dequant_e2m1_8_fp16_fast` / `deq_e4m3_4` with `__builtin_amdgcn_perm`, then `__builtin_amdgcn_fdot2` (`dot22_8_f`, `dot2_8_regs`). No `sdot4` / `sdot8` / WMMA. Output goes through `atomic_add_pk4_f16` (split-K over grid z, so `c` must be pre-zeroed).[^t8d-o-dot][^t8d-o-nv]
- Residency per CTA: `slot = resident_map[expert]`. If `0 ≤ slot < slot_count`, the CTA reads the VRAM slot; otherwise it reads the expert's weights, scales and (NVFP4) `global` straight from pinned host memory through `hipHostGetDevicePointer`, i.e. zero-copy over PCIe. Host-path 16-B weight loads use `__builtin_nontemporal_load`. The 4-B scale loads and the `global` load are plain loads.[^t8d-o-nv][^t8d-o-pin]
- Silicon caveat (inference from the grid, not measured): the grid is `(token_blocks, N-tiles, K-tiles)`, so every token block routed to a non-resident expert re-reads that expert's weight columns from host memory. The non-temporal hint does not help L2 keep them between blocks. The host path costs PCIe traffic per token block, not per expert.
- Guard: device bodies only under `__gfx1030__` (stubs elsewhere). That is narrower than `gemm_w8a8_i8_rdna2.cu`'s gfx103x guard.[^t8d-o-guard]

**MXFP8 decode K-tail BK 192 (`moe_lowp_dot2_rdna2.cu`).** `moe_gemm_mxfp8_kernel_rdna2` is now templated on TX and BK. The MXFP8 launcher picks `<T, 1, 256, 192>` under the same rule as the NVFP4 BK 192 tail (BM = 1, ≤ 8 token blocks, K % 192 = 0, K % 256 ≠ 0). LDS is `block_a[1][200]` = 400 B. The row stride of 400 B keeps the `uint4` activation reads 16-B aligned. At K = 1152 this gives 6 full K-CTAs instead of 5 with the last one half full (arithmetic). Both NVFP4 and MXFP8 launchers now call `C10_CUDA_KERNEL_LAUNCH_CHECK()`. *Historical @ `93c59de2`:* MXFP8 always ran TX 256 × BK 256.[^t8d-d-mx][^t8d-d-mx-launch]

**Env gates (both default off).** `VLLM_INKLING2_MOE_OFFLOAD_HYBRID=1` uses the hybrid kernels once the slot cache is full (`len(_expert_slots) ≥ slot_count`) and the op exists; while hybrid is ready, the layer-ahead prefetch is skipped. `VLLM_INKLING2_MOE_OFFLOAD_PINGPONG=1` is host-only: during prefill, with ≥ 16 slots and more than one pass, it splits the experts into half-slot banks loaded on the copy stream. It adds no device kernel.[^t8d-envs][^t8d-moe-hyb][^t8d-moe-pp]

## Update @ `b473bbad`: native HI2 v4.0/v4.1 MoE experts (`hi2_rdna2.cu`, #240) (2026-11-30)

Dest moved `53f15741` → `b473bbad`.[^b47-tip] PR #240 adds `csrc/rocm/hi2_rdna2.cu` (3,093 lines): HadamardINT2-FP16 spec v4.0/v4.1 MoE serving kernels for Inkling-2-Mini.
- **Gate.** The kernels run only under `--quantization hi2`. `rdna_hint_flex_v4` is a read alias for it. The v3.2 `rdna_hint_flex` format is separate ([rdna-hint-flex.md](../quant/rdna-hint-flex.md)). The loader tags every layer `'hi2'` only for spec 4.0/4.1.[^b47-names][^b47-loader]
- **Device scope.** Device code builds only under `__gfx1030__`, and the file is on the per-file `-O3` list. No default Inkling path (NVFP4 / MXFP8 experts) changes.[^b47-arch][^b47-cmake][^b47-pr240]

**Modes.**
- `VLLM_RDNA2_HI2_ACT_MODE` defaults to **`a8`**. That path FWHT-rotates the activations, quantizes them per token (symmetric, absmax / 127, ±127), and runs `sdot4` against int8 codebook values.
- `a16` is the fp16 `fdot2` path.
- `VLLM_INKLING2_HI2_PREFILL_MIN_TOKENS` (default 16) is the token count at which prefill kernels take over from the decode kernels.
- Both envs are raw `os.environ` reads in `moe.py`, not `envs.py`.[^b47-env][^b47-xi8]

**Format on the GPU.**
- Rows are bucketed by width (INT3 / INT4 / INT2, `width_off`), so a CTA runs a single width.
- INT3 decodes from per-slice `cb3_pack` with `v_perm_b32` (no LDS).
- INT4 and INT2 read a 256-entry `uint2` LUT (`lds_lut`, 2,048 B).
- The A8 path repacks codes byte-lane-interleaved (`kcodes_i8`, same bit width) and quantizes the per-slice codebooks to int8 at load.
- The activation transform is a 1D FWHT-128 held in Wave32 registers (4 values per lane, no LDS).[^b47-hdr][^b47-fwht][^b47-i8pack]

**Occupancy first.** VGPR / LDS figures are the PR #240 author's ROCm 7.14.0 `.hip_fatbin` counts. The templates are `<BM, SPLIT_K>` with block = `SPLIT_K · 32`; the host maps `block_size_m` 1 / 2 / 4 to `<1,8>` / `<2,4>` / `<4,2>` and anything else to `v6<8>`. Ladder per [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md), WG/WGP = min(VGPR term, 131,072 B / LDS); the last two columns are arithmetic.[^b47-pr240][^b47-host]

| Kernel (mode) | Block | `__launch_bounds__` | LDS | VGPR → aligned → waves/SIMD | WG/WGP |
|---|---|---|---|---|---|
| `moe_gemm_a8_v8_splitk_kernel<1, 8>` (A8 `sdot4`) | 256 (8 waves) | `(SPLIT_K·32)` | `sh_kred` int32 8·1·4·32 = 4,096 B | 51 → 64 → 16 | **8** (VGPR; LDS 32) |
| `…a8_v8_splitk<2, 4>` | 128 (4) | same | 4,096 B | 53 → 64 → 16 | **16** (VGPR; LDS 32) |
| `…a8_v8_splitk<4, 2>` | 64 (2) | same | 4,096 B | 61 → 64 → 16 | **32** (VGPR and LDS) |
| `moe_gemm_a8_v6_kernel<8>` | 64 (2) | `(64)` | 0 | 24 → 32 → 16 | **32** (VGPR) |
| `moe_prefill_a8_v8_kernel` BM 32 × BN 512 × KC 128 | 128 (4) | `(128)` | `lds_a` 4,096 + ids/rows/scales 384 = 4,480 B | 183 → 192 → 5 | **5** (VGPR; LDS 29) |
| `moe_transform_i8_kernel` / `moe_swiglu_transform_i8_kernel` | 256 (8) | `(256)` | `s_am[8]` 32 B | 56 → 64 → 16 / 91 → 96 → 10 | **8 / 5** (VGPR) |
| `moe_gemm_v8_splitk_kernel<1, 8>` (A16 `fdot2`) | 256 (8) | `(SPLIT_K·32)` | `sh_kred` fp32 4,096 + `lds_lut` 2,048 = 6,144 B | 141 → 144 → 7 | **3** (VGPR; LDS 21) |
| `moe_gemm_v8_splitk<2, 4>` (A16) | 128 (4) | same | 6,144 B | 103 → 112 → 9 | **9** (VGPR) |
| `moe_gemm_v8_splitk<4, 2>` (A16) | 64 (2) | same | 6,144 B | 126 → 128 → 8 | **16** (VGPR; LDS 21) |
| `moe_prefill_v9_kernel` BM 32 × BN 256 × KC 64 (A16) | 64 (2) | `(64)` | `lds_a[2][32·64]` half 8,192 + `sh_id` 128 + `lds_lut` 2,048 = 10,368 B | 224 → 224 → 4 | **8** (VGPR; LDS 12) |
| `moe_gemm_v6_kernel<8>`, `moe_transform_v4`, `moe_swiglu_transform_v4`, `moe_reduce_v4` (A16) | 64 / 64 / 64 / 32 | `(64)` / `(64)` / `(64)` / `(32)` | 2,048 B LUT (v6) / 0 | PR gives "0 spill" only, no VGPR | — |

- **A8 decode needs about half the VGPRs of A16 or less at the same `<BM, SPLIT_K>`** (51 / 53 / 61 against 141 / 103 / 126). At `<1,8>` that lifts WG/WGP from 3 to 8. A8 prefill is VGPR-bound at 5 WG/WGP. The PR says an earlier version of that kernel spilled (256 VGPR, 284 B scratch) before the A8 modes were unified.[^b47-pr240]
- **A16 prefill at 224 VGPR** is on the 4-wave rung, 32 VGPR under the 256 addressable ceiling. It can grow to 256 without changing rung; past that it spills (arithmetic).
- **Stale header comment (hazard).** The file header still describes `hi2_moe_prefill_rdna2` as BM 32, BN 64, BK 32, 128 threads, a 12 KiB XOR-swizzled LDS, "VGPR ≤ 70" and "10 w/simd". The shipped `moe_prefill_v9_kernel` uses `kPrefillNT = 64`, BN 256 and KC 64, and the PR counts it at 224 VGPR / 10,368 B. Trust the constants and the PR, not the header.[^b47-hdr][^b47-k]
- **Builtins.** A8 uses `__builtin_amdgcn_sdot4` (`sdot4_acc`). A16 uses `__builtin_amdgcn_fdot2` on decoded half2 (`decode_i3_pair`, LUT pairs). Neither has `sdot8` or WMMA.[^b47-fwht][^b47-k]

## Update @ `8b61c6ae`: HI2 clamped SwiGLU, `vec8` reduce, fused A8 forward, 1,024-expert CTA list (#252, 2026-12-02)

Dest moved `1f74ef02` → `8b61c6ae` (#252 `0b3cc2e3`, #253).[^8b6-tip] `1f74ef02` itself had no HIP change vs `ce6a7fd3` (#248, #249 and #251 are Python / recipe only). `hi2_rdna2.cu` stays on the per-file `-O3` list.[^8b6-cmake] VGPR figures below are the PR #252 author's `llvm-readobj --notes` counts (ROCm 7.14, `7.14.60850`). Waves/SIMD and WG/WGP are arithmetic per [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md).[^8b6-pr252]

**Clamped SwiGLU (`act_mode`).** `moe_swiglu_transform_v4_kernel` (A16) and `moe_swiglu_transform_i8_kernel` (A8) are now templated `<kActMode>`:[^8b6-swiglu]
- `0` is the Inkling softcap `tanh(g/cap)·cap · σ(g) · tanh(u/cap)·cap`, unchanged.
- `1` is plain `g · σ(g) · u`.
- `2` is **clamped**: `g_c = min(g, cap)`, `σ(g_c)` via `__expf`, `u_c = clamp(u, −cap, cap)`, out `g_c · σ(g_c) · u_c`, rounded to fp16. This matches the Python reference `clamped_swiglu` (`silu(clamp(g, max)) · clamp(u, ±)`). The gate is clamped from above only.[^8b6-ref]
- `HI2MoEMethod` chooses `2` when the layer's `swiglu_limit > 0` (Hy4-flash: 10.0) and `1` otherwise. It never picks `0`. Inkling-2 still launches `<0>`.[^8b6-mode]

| Kernel | Block | LDS | VGPR (PR) → aligned → waves/SIMD | WG/WGP |
|---|---|---|---|---|
| `moe_swiglu_transform_i8_kernel<0 / 1 / 2>` | 256 (8 waves) | `s_am[8]` 32 B | 91 / 71 / 75 → 96 / 80 / 80 → 10 / 12 / 12 | 5 / 6 / 6 (VGPR) |
| `moe_swiglu_transform_v4_kernel<0 / 1 / 2>` | 64 (2) | 0 | 40 / 36 / 42 → 48 → 16 | 32 (slots) |
| `moe_reduce_v4_vec8_kernel` (new) | 32 (1) | 0 | 16 → 16 → 16 | 64 (slots) |
| `moe_reduce_v4_kernel` (fallback) | 32 (1) | 0 | 10 → 16 → 16 | 64 |
| `moe_prefill_cta_kernel<0>` | 256 (8), single WG | **5,152 → 20,512 B** | 24 → 32 → 16 | metadata, 1 WG |

**`vec8` reduce, default on where it applies.**
- `launch_reduce_v4` takes the `uint4` (8 × fp16 per lane) kernel whenever `H % 8 == 0` and `rows` / `out` are 16-B aligned; otherwise it falls back to the v4 kernel.
- Each output still sums `top_k` rows in the same sequential fp32 order, so results are bit-identical to v4, which matches the PR's 27/27 greedy hashes on `inkling2-hi2-tp1`.
- Grid `(ceil(H/8/32), T)`: at T = 1 that is only `H/256` single-wave CTAs. The reduce is launch-bound, not occupancy-bound.[^8b6-vec8]

**Fused A8 forward.**
- `hi2_moe_forward_a8_rdna2` is one host op that chains the existing kernels: `moe_transform_i8` → w13 grouped A8 `sdot4` GEMM → fused SwiGLU (mode 0/1/2) + FWHT-128 + per-token int8 → w2 A8 `sdot4` GEMM → `vec8` reduce. No new GEMM kernel is added.
- `HI2MoEMethod` uses it when `VLLM_HI2_FUSED_FORWARD` ≠ `"0"`. That is a raw `os.environ` read, default **`"1"`**, so it is on by default inside the opt-in method.[^8b6-fused][^8b6-envfused]

**Expert-count bound (`moe_prefill_bm_rdna2.cu`).**
- `kCtaMaxExperts` is **1,024** on the gfx1030 device pass and stays `kMetaThreads` (256) elsewhere. The five `s_*` arrays grow to match, and `TORCH_CHECK` accepts `num_experts ≤ 1,024`.
- The kernel's loops were already strided over `kMetaThreads`. The `t == 0` prefix is serial over E, and the partial-block rank is O(E²) / 256 per thread: 4,096 compares each at E = 1,024. That is metadata-sized but no longer trivial.
- The PR overview says "512-expert … bound"; the code bound is 1,024 (Hy4-flash has 512 experts).
- *Historical @ [`1f74ef02`](https://github.com/opengfx1030/vllm-rdna/blob/1f74ef02f3b32ed4675ace360c4a53664e852646/csrc/rocm/moe_prefill_bm_rdna2.cu): `num_experts ≤ 256`, LDS 5,152 B (PR figure).*[^8b6-cta]

**Gates and envs.**
- `HI2Config.get_quant_method` now returns `HI2MoEMethod` for any `RoutedExperts` layer under `--quantization hi2`. Inkling-2 does not use `RoutedExperts`, and the PR reports identical launch plans for `inkling2-hi2-tp1`.[^8b6-gate][^8b6-pr252]
- Activation mode is read in this order: `VLLM_HI2_ACT`, then `VLLM_INKLING2_HI2_ACT`, then `VLLM_RDNA2_HI2_ACT_MODE`, else `a8`.
- Prefill threshold: `VLLM_HI2_PREFILL_MIN_TOKENS`, then `VLLM_INKLING2_HI2_PREFILL_MIN_TOKENS`, else 16. All are raw `os.environ` reads.[^8b6-mode]
- **Receipt note.** PR #252's body says "zero per-step decode/prefill host synchronizations". Its own receipt table lists "31 lines to review (29 in the per-step path)". Read those before calling the fused path sync-free.[^8b6-pr252]

## Env defaults that gate HIP kernels

| Variable | Default | Selects | Read |
|---|---|---|---|
| `VLLM_INKLING2_DECODE_FUSED` | `1` | fused sliding-window decode; `2` also fuses full layers for a single request (opt-in); `0` uses split-K + combine. Since `ea8aa241`: any value other than `""`/`0`/`nh` sends 1 ≤ q ≤ 8 batches with short keys to the one-launch GQA path; `nh` forces the per-q-head grid (C++ host reads it once) | once at import (baked into graphs) [^ops-env][^e5-py-splits][^e5-policy] |
| `VLLM_INKLING2_FUSED_WAVES` (new) | unset | `8` or `16` forces the GQA fused-decode CTA wave count; other values ignored | C++ host, once (static) [^e5-policy] |
| `VLLM_INKLING2_FUSE_SCONV_ATTN_RES` (new) | on | fuses post-attention / post-MLP 4-tap static convs into `attn_res_sconv_kernel` at TP = 1 for steps of ≤ 64 tokens | Python module import [^e5-py-sconv][^e5-model-sconv] |
| `VLLM_INKLING2_NVFP4_VARIANT` | `0` | NVFP4 decode expert tile (since `8d141bdc` the MXFP8 decode tile also takes the BK 192 K-tail, without a knob): `0` = 256 thr × BK 256, plus (since `93c59de2`) automatic BK 192 K-tail and TX 64 N-tail tiles for `block_size_m` ≤ 4; `1` = 128 thr × BK 256 for `block_size_m` ≤ 4. *Historical @ `f6ed68b4`:* `0` had no tail tiles | C++ host, once (static) [^e5-variant][^t9-lowp-k192][^t9-lowp-tx64] |
| `VLLM_INKLING2_SPEC_BM4_MIN` (new) | `0` (off) | forces `block_size_m` ≥ 4 from that token count under FUSE_GLUE (A/B knob) | Python [^e5-bm] |
| `VLLM_INKLING2_MOE_OFFLOAD_SLOTS` / `_COPY` / `_POLICY` / `_DECAY` | `0` / `tensor` / `lfu_lru` / `128` | TP = 1 expert offload (`0` = off). Host copies only, no new device kernel | `vllm/envs.py` + `moe.py` [^e5-envs][^e5-offload]; the `inkling2-mini-tp1-offload` recipe sets `_COPY=native` since `93c59de2` (*historical @ `f6ed68b4`:* `tensor`) [^t9-recipe] |
| `VLLM_INKLING2_MOE_OFFLOAD_PREFETCH` / `_TOPK` / `_MAX` (new @ `93c59de2`) | `1` / `4` / `4` | layer-ahead expert prefetch on a side copy stream (only acts when offload slots > 0); `_TOPK=0` uses all routed top-k | `vllm/envs.py` + `moe.py` [^t9-envs][^t9-moe-pref] |
| `VLLM_INKLING2_MOE_OFFLOAD_HYBRID` / `_PINGPONG` (new @ `8d141bdc`) | `0` / `0` | `HYBRID=1`: zero-copy hybrid NVFP4/MXFP8 expert GEMMs (VRAM slot or mapped pinned host per expert) once the slot cache is full; `PINGPONG=1`: host-only half-slot banked prefill loads | `vllm/envs.py` + `moe.py` [^t8d-envs][^t8d-moe-hyb][^t8d-moe-pp] |
| `VLLM_INKLING2_LOOPCD_*` (new) | `ALPHA` 0.0 (off), `MODE` hidden, `BETA` 0.1 | LoopCD blend / readout / logits kernels (only run when alpha ≠ 0) | Python [^e5-loopcd-env] |
| `VLLM_INKLING2_PREFILL_ATTN_TILE` | `1` | `i2_tile_pipe_kernel`, except sliding layers with ≤ 32 query tokens, which keep `i2_tile_kernel` | once at import [^ops-env][^ops-tile] |
| `VLLM_INKLING2_FUSE_ATTN_CHAIN` | on | `attn_res_fused_kernel` / one-launch messages for batches ≤ 16 tokens | Python module import [^py-fuse] |
| `VLLM_INKLING2_FUSE_GLUE` | on | SwiGLU fused into the w2 expert GEMM (≤ 16 tokens), 8-wave `gate_mix` split (T ≤ 16 since `ea8aa241`; T ≤ 8 @ `f22c794a`…`1fdcb3a6`), `moe_route_small_kernel` (T ≤ 4, since `f22c794a`). Since `93c59de2` also the one-launch `gate_down_mix_fused_kernel` (T ≤ 16, grid ≤ CU count, fp32 `wf`/`wg`) Not the DPP / `attn_res` changes, which are unconditional on gfx1030 | Python + C++ host, once [^py-glue][^glue-env][^py-moe-swiglu][^g2-env] |
| `VLLM_RDNA2_HI2_ACT_MODE` (new @ `b473bbad`) | `a8` | HI2 v4 MoE (`--quantization hi2` only): `a8` = FWHT + per-token int8 + `sdot4`; `a16` = fp16 `fdot2` path; other values raise | Python `moe.py` (raw `os.environ`) [^b47-env] |
| `VLLM_INKLING2_HI2_PREFILL_MIN_TOKENS` (new @ `b473bbad`) | `16` | token count at which HI2 MoE switches from decode split-K/v6 kernels to the prefill kernels | Python `moe.py`, once at import [^b47-env] |
| `VLLM_INKLING2_PREFILL_BM` / `_MIN_TOKENS` / `_INT8` | `1` / `128` / `0` | 32-row prefill expert kernels / W4A8 | Python [^py-moe-prefill] |

## Sources

[^tip]: opengfx1030/vllm-rdna commit [`00f106c5`](https://github.com/opengfx1030/vllm-rdna/commit/00f106c5b035bd6d562267bfee9e4ac020b7055d) (2026-11-23 03:44 Paris): "Inkling-2-Mini: faster prefill attention at depth, DSpark recipes and adaptive K (#196)". The grep for `amdgpu_waves_per_eu` was run over `csrc/rocm/inkling2_*.cu`, `moe_lowp_dot2_rdna2.cu` and `moe_prefill_bm_rdna2.cu` at this SHA, with 0 hits.
[^cmp]: Compare [`1e1cac53...00f106c5`](https://github.com/opengfx1030/vllm-rdna/compare/1e1cac5340a9c9af8c9df3db331978548d709b42...00f106c5b035bd6d562267bfee9e4ac020b7055d).
[^cmake-list]: `CMakeLists.txt` @ `00f106c5` L1780-L1831. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/CMakeLists.txt#L1780-L1831>
[^cmake-o3]: `CMakeLists.txt` @ `00f106c5` L1880-L1890. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/CMakeLists.txt#L1880-L1890>
[^attn-head]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L1-L45 (header: op families, decode/tile split, KV page layout). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L1-L45>
[^attn-gate]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L62-L71 (`__HIP__RDNA2__`, wave32 `#error`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L62-L71>
[^attn-const]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L75-L81. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L75-L81>
[^attn-dpp]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L114-L134. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L114-L134>
[^attn-ring]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L137-L158 (conv state, `I2ConvMeta`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L137-L158>
[^attn-sconv]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L300-L308. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L300-L308>
[^attn-fused]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L948-L953 (`i2_decode_fused_kernel`, `__launch_bounds__(NW * 32)`, LDS arrays). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L948-L953>
[^attn-tile]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L1086-L1114 (`i2_tile_kernel` geometry and LDS). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L1086-L1114>
[^attn-pipe]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L1519-L1569 (`i2_tile_pipe_kernel` comment, `sKV`, double-buffered `s_page`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L1519-L1569>. Introduced in [`0cd91cb6`](https://github.com/opengfx1030/vllm-rdna/commit/0cd91cb62cf538fe404c4152230bdb7602296546) (2026-11-23 02:04 Paris).
[^attn-launch]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L2640-L2665 (grids and launch macro). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L2640-L2665>
[^attn-lb]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5`: `__launch_bounds__(128)` at L300, L336, L354, L508, L2063; `kI2TileThreads` (128) at L1095, L1547; `NW * 32` at L949. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu>
[^doc-tile-res]: `docs/rdna2/inkling2-attn-kernels.md` @ `00f106c5` §12.2 resource table L1007-L1018. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-attn-kernels.md#L1007-L1018>
[^doc-fused-res]: `docs/rdna2/inkling2-attn-kernels.md` @ `00f106c5` §11.2 L726 ("124 VGPRs (8 waves per SIMD), 0 spills, 8.4 KB LDS"). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-attn-kernels.md#L726>. Kernel introduced in [`eefc5ddb`](https://github.com/opengfx1030/vllm-rdna/commit/eefc5ddba941868cf4d06fc84ac7b42b4e175835) (2026-11-22 21:18 Paris).
[^doc-pbm-res]: `docs/rdna2/inkling2-moe-prefill-bm.md` @ `00f106c5` §7.4 L380-L388. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-moe-prefill-bm.md#L380-L388>
[^doc-fuse-res]: `docs/rdna2/inkling2-fuse-attn-chain.md` @ `00f106c5` L117. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-fuse-attn-chain.md#L117>
[^doc-conv-res]: `docs/rdna2/inkling2-port-spec.md` @ `00f106c5` L862 (six-arch compile row). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/inkling2-port-spec.md#L862>
[^ops-splits]: `vllm/_custom_ops.py` @ `00f106c5` L2097-L2135 (`inkling2_attention_splits`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/_custom_ops.py#L2097-L2135>
[^ops-env]: `vllm/_custom_ops.py` @ `00f106c5` L2056-L2077. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/_custom_ops.py#L2056-L2077>
[^ops-tile]: `vllm/_custom_ops.py` @ `00f106c5` L2303-L2313 (`tile_impl` selection, `small_sliding`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/_custom_ops.py#L2303-L2313>
[^c-42fffe0e]: opengfx1030/vllm-rdna commit [`42fffe0e`](https://github.com/opengfx1030/vllm-rdna/commit/42fffe0e8cb6e1fd3b097992e2ee98ec79036d84) (2026-11-22 09:29 Paris): "feat(inkling2): position-addressed fp16 conv-state ring …".
[^fuse-head]: `csrc/rocm/inkling2_fuse_attn_rdna2.cu` @ `00f106c5` L1-L35. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu#L1-L35>. Introduced in [`0fd3e424`](https://github.com/opengfx1030/vllm-rdna/commit/0fd3e424dcb4f2921242ebe3f6ff8d1b661f05c8) (2026-11-22 22:21 Paris).
[^fuse-gate]: `csrc/rocm/inkling2_fuse_attn_rdna2.cu` @ `00f106c5` L34-L36, L51-L53. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu#L34-L53>
[^fuse-xor]: `csrc/rocm/inkling2_fuse_attn_rdna2.cu` @ `00f106c5` L61-L83. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu#L61-L83>
[^fuse-lb]: `csrc/rocm/inkling2_fuse_attn_rdna2.cu` @ `00f106c5` L750 and L823-L830. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu#L750-L830>
[^glue-gate]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `00f106c5` L42-L44, L63-L65. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_glue_rdna2.cu#L42-L65>
[^glue-lb]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `00f106c5` L69-L85 (constants) and launch bounds at L430, L547, L875, L883, L973, L998, L1032, L1069, L1402. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_glue_rdna2.cu#L69-L85>
[^glue-mix]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `00f106c5` L84-L85, L881-L888, L1847-L1848. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_glue_rdna2.cu#L1847-L1848>. Introduced in [`d5518d47`](https://github.com/opengfx1030/vllm-rdna/commit/d5518d47d05cf5ffb7ed260dfdfe035d74151255) (2026-11-22 19:42 Paris).
[^glue-env]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `00f106c5` L1469-L1477 (`fuse_glue()`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_glue_rdna2.cu#L1469-L1477>
[^glue-route]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `00f106c5` L28-L31, L73. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_glue_rdna2.cu#L28-L73>
[^linear-const]: `csrc/rocm/inkling2_linear_rdna2.cu` @ `00f106c5` L1-L24 (header), L44-L46, L870-L874. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_linear_rdna2.cu#L870-L874>
[^linear-lb]: `csrc/rocm/inkling2_linear_rdna2.cu` @ `00f106c5` L198, L418, L665, L769, L810. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_linear_rdna2.cu#L198>
[^vit-gemm]: `csrc/rocm/inkling2_vit_rdna2.cu` @ `00f106c5` L35-L39, L220-L243. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_vit_rdna2.cu#L220-L243>
[^vit-lb]: `csrc/rocm/inkling2_vit_rdna2.cu` @ `00f106c5` L176, L235, L470, L500, L576, L602, L628, L670. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_vit_rdna2.cu#L235>
[^dspark-const]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `00f106c5` L48-L56, L449-L460. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_dspark_rdna2.cu#L48-L56>
[^dspark-lb]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `00f106c5` L453, L552, L647, L789, L844, L884, L946, L968, L1142. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_dspark_rdna2.cu#L453>
[^c-7eeb0da8]: opengfx1030/vllm-rdna commit [`7eeb0da8`](https://github.com/opengfx1030/vllm-rdna/commit/7eeb0da81b55e97ed04993096e6554885aa41c07) (2026-11-21 23:24 Paris): "feat(inkling2): Inkling-2-Mini text model, NVFP4/MXFP8 RDNA2 MoE kernels, tiny harness". Native kernels added in [`9ceaac46`](https://github.com/opengfx1030/vllm-rdna/commit/9ceaac464b52dc2198c442935319bcd6f8c6157e) (2026-11-22 07:32 Paris).
[^lowp-head]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `00f106c5` L1-L25 and L54-L65. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_lowp_dot2_rdna2.cu#L1-L65>
[^lowp-geom]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `00f106c5` L41-L42 (`BLOCK_KN_SIZE`, `THREADS_X` 256), L189, L219 (`block_a`), L331-L335 (grid), L359-L376 (`block_size_m` 1/2/4/8). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_lowp_dot2_rdna2.cu#L189-L219>
[^lowp-perm]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `00f106c5` L67-L98. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_lowp_dot2_rdna2.cu#L67-L98>
[^c-e505d4d4]: opengfx1030/vllm-rdna commit [`e505d4d4`](https://github.com/opengfx1030/vllm-rdna/commit/e505d4d43630dab09412c818a730c93687b180b8) (2026-11-22 19:42 Paris): "inkling2: exact cheaper NVFP4 dequant in the decode expert GEMM (v_perm byte placement, dword scale loads)".
[^c-45a46d5a]: opengfx1030/vllm-rdna commit [`45a46d5a`](https://github.com/opengfx1030/vllm-rdna/commit/45a46d5a960e431deaac07fe20f60ba72c60bf43) (2026-11-22 19:41 Paris): "Add the Inkling-2 prefill expert GEMM kernels".
[^pbm-head]: `csrc/rocm/moe_prefill_bm_rdna2.cu` @ `00f106c5` L1-L33, L52-L57. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_prefill_bm_rdna2.cu#L1-L57>
[^pbm-perm]: `csrc/rocm/moe_prefill_bm_rdna2.cu` @ `00f106c5` L84-L92 (`perm_k8`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_prefill_bm_rdna2.cu#L84-L92>
[^pbm-sdot4]: `csrc/rocm/moe_prefill_bm_rdna2.cu` @ `00f106c5` L115-L144. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_prefill_bm_rdna2.cu#L115-L144>
[^pbm-lb]: `csrc/rocm/moe_prefill_bm_rdna2.cu` @ `00f106c5` L216, L234, L383, L520, L537, L770, L925-L927. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/moe_prefill_bm_rdna2.cu#L216-L235>
[^py-fuse]: `vllm/models/inkling2_loop/amd/fuse_chain.py` @ `00f106c5` L7-L31. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/fuse_chain.py#L7-L31>
[^py-glue]: `vllm/models/inkling2_loop/amd/glue.py` @ `00f106c5` L32-L38. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/glue.py#L32-L38>
[^py-moe-swiglu]: `vllm/models/inkling2_loop/amd/moe.py` @ `00f106c5` L625-L631 (`_FUSE_SWIGLU_MAX_TOKENS = 16`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/moe.py#L625-L631>
[^py-moe-prefill]: `vllm/models/inkling2_loop/amd/moe.py` @ `00f106c5` L633-L651 (`_prefill_switches`). <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/vllm/models/inkling2_loop/amd/moe.py#L633-L651>
[^tip2]: opengfx1030/vllm-rdna commit [`d71bddca`](https://github.com/opengfx1030/vllm-rdna/commit/d71bddca6e0f9d9f22390b8dde758cf7baf60481) (2026-11-24 12:01 Paris): "Merge #205: 32-row NVFP4 prefill K-tails for TP=2/TP=4 and TP=2 MAXBAT=320", from [`268dd220`](https://github.com/opengfx1030/vllm-rdna/commit/268dd22031c125ecf46d60734a0e30733b0f132e). Compare [`5ba9a09a...d71bddca`](https://github.com/opengfx1030/vllm-rdna/compare/5ba9a09af6257395022a5e86254368b132fa17dd...d71bddca6e0f9d9f22390b8dde758cf7baf60481); `docs/rdna2/inkling2-moe-prefill-bm.md` changed only in its L56-L67 hunk.
[^pbm-ktail]: `csrc/rocm/moe_prefill_bm_rdna2.cu` @ `d71bddca` L25, L54, L216, L245, L267, L280, L346, L351-L354, L927. <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/moe_prefill_bm_rdna2.cu#L245-L354>
[^py-moe-ktail]: `vllm/models/inkling2_loop/amd/moe.py` @ `d71bddca` L827-L831. <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/vllm/models/inkling2_loop/amd/moe.py#L827-L831>
[^py-moe-old]: `vllm/models/inkling2_loop/amd/moe.py` @ `5ba9a09a` `_prefill_supported()` (`align = 32 if self.quant_format == "mxfp8" else 128`). <https://github.com/opengfx1030/vllm-rdna/blob/5ba9a09af6257395022a5e86254368b132fa17dd/vllm/models/inkling2_loop/amd/moe.py#L827-L833>
[^tip3]: opengfx1030/vllm-rdna commit [`f22c794a`](https://github.com/opengfx1030/vllm-rdna/commit/f22c794a00e609fc8c03f35d374c5258f8e5187c) (2026-11-24 13:07 Paris): "Merge #206: Inkling-2 glue DPP reductions, small-T moe_route, and T<=8 gate_mix_split", from [`c1ce3ec3`](https://github.com/opengfx1030/vllm-rdna/commit/c1ce3ec355f946849fee47be9fbae111e9a6fcbc) (13:05 Paris). Compare [`d71bddca...f22c794a`](https://github.com/opengfx1030/vllm-rdna/compare/d71bddca6e0f9d9f22390b8dde758cf7baf60481...f22c794a00e609fc8c03f35d374c5258f8e5187c): `csrc/rocm/inkling2_glue_rdna2.cu`, `docs/rdna2/inkling2-decode-glue.md`, `tests/kernels/core/test_inkling2_glue_rdna2.py`, `tools/rdna/inkling2/glue_jit.py`. A grep for `amdgpu_waves_per_eu` in the glue file at this SHA has 0 hits.
[^g2-xor]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L88-L147 (`xor_lane_i32`, `xor_lane`, `wave_sum`, `wave_max`, `wave_sum_n`) and L151-L153 (`block_sum` → `wave_sum`). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L88-L153>
[^g2-topk]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L1171-L1242 (`route_topk_wave`: `step_max` butterfly L1210-L1214, `__shfl(mine, bi & (kWave - 1))` L1225, `flat_ids_out` L1239). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L1171-L1242>
[^g2-attn]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L261-L493 (`attn_res_body`: `s_red` only L273; bulk fetch L326-L331; one barrier L355; per-wave coefficients L357-L398; `__shfl` coefficient reads L411, L423; `wave_sum_n<Q>` L448; `norm_w` prefetch L453-L466; single norm barrier L467). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L261-L493>
[^g2-attn-lb]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L496 (`__launch_bounds__(256) attn_res_kernel`). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L496>
[^g2-small]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L74 (`kRouteSmallThreads = 128`), L1473-L1633 (`moe_route_small_body`), L1645-L1650 (`__launch_bounds__(kRouteSmallThreads) moe_route_small_kernel`), L2401-L2419 (`launch_route_small`, 0 B dynamic LDS). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L1473-L1650>
[^g2-host-route]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L2560-L2611 (small-T branch `fuse_glue() && T <= 4`, `NT = 1`, `NEG = E`, `sgrid = nzero + E`; large path `NEG` clamp and `shmem`). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L2560-L2611>
[^g2-split]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L2091-L2094, L2132-L2140. <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L2091-L2140>
[^g2-gate-tb]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L1878-L1882 (`gate_tb`). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L1878-L1882>
[^g2-env]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L1713-L1721 (`fuse_glue()`, default on); only call sites L2092 and L2568. <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L1713-L1721>
[^g2-doc]: `docs/rdna2/inkling2-decode-glue.md` @ `f22c794a` §8 (L450-L473). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/docs/rdna2/inkling2-decode-glue.md#L450-L473>
[^g2-test]: `tests/kernels/core/test_inkling2_glue_rdna2.py` @ `f22c794a` (`t2_e255_k16_f32w`; `test_moe_route_repeated_launches_do_not_race` parametrised over T). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/tests/kernels/core/test_inkling2_glue_rdna2.py>
[^g2-old-xor]: *Historical* `csrc/rocm/inkling2_glue_rdna2.cu` @ `d71bddca` L88-L100 (`wave_sum` / `wave_max` as `__shfl_xor` loops, "arch independent"). <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu#L88-L100>
[^g2-old-topk]: *Historical* `csrc/rocm/inkling2_glue_rdna2.cu` @ `d71bddca` L1134-L1153 (`__shfl_xor` arg-max loop; `wave_sum(mine)` weight broadcast). <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu#L1134-L1153>
[^g2-old-attn]: *Historical* `csrc/rocm/inkling2_glue_rdna2.cu` @ `d71bddca` L225-L227 (`s_red`, `s_tot`, `s_coef`), L308-L346 (three barriers, wave-0 softmax), L359 / L370 (`s_coef` reads), L395-L400 (two norm barriers). <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu#L225-L400>
[^g2-old-split]: *Historical* `csrc/rocm/inkling2_glue_rdna2.cu` @ `d71bddca` L1848 (`T <= 4`). <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu#L1848>
[^g2-old-grid]: *Historical* `csrc/rocm/inkling2_glue_rdna2.cu` @ `d71bddca` L2316 (single route grid `nzero + NT*NEG` for all T). <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu#L2290-L2322>
[^llvm-dppctrl]: LLVM `llvm/lib/Target/AMDGPU/SIDefines.h` `DppCtrl` enum (`QUAD_PERM_FIRST = 0`, `QUAD_PERM_LAST = 0xFF`, `ROW_XMASK0 = 0x160`, `ROW_XMASK_LAST = 0x16F`) @ llvm-project `278221a5b0be60d025312c5e007a4c4dc01eb59a`. <https://github.com/llvm/llvm-project/blob/278221a5b0be60d025312c5e007a4c4dc01eb59a/llvm/lib/Target/AMDGPU/SIDefines.h#L1207-L1248>
[^isa70648-g2]: AMD "RDNA 2" Instruction Set Architecture Reference Guide, doc 70648: DPP_CTRL `QUAD_PERM` (Table 91) and the `V_PERMLANEX16_B32` opcode entry. <https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture>
[^tip4]: opengfx1030/vllm-rdna merge [`ba9b43bc`](https://github.com/opengfx1030/vllm-rdna/commit/ba9b43bcd479acc4bddcc98a375a31152279a872) (2026-11-24 14:28 Paris): "Merge pull request #207 from opengfx1030/perf/inkling2-dspark-conc-tp", from [`08a30fad`](https://github.com/opengfx1030/vllm-rdna/commit/08a30fadda13cc691ca22f5aacd7cd25ab2d21ed) (14:24 Paris) "perf(rdna2): optimize DSpark draft attention, schedule-aware graph capture, and TP1/2/4 recipes". Compare [`f22c794a...ba9b43bc`](https://github.com/opengfx1030/vllm-rdna/compare/f22c794a00e609fc8c03f35d374c5258f8e5187c...ba9b43bcd479acc4bddcc98a375a31152279a872): 14 files; the only `.cu` is `csrc/rocm/inkling2_dspark_rdna2.cu` (+124 / −51).
[^d4-const]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L48-L55. <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L48-L55>
[^d4-split]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L678-L858 (`attn_split_kernel`). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L678-L858>
[^d4-launch]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L1765 (`kv_heads = kv_cache.size(1)`), L1789-L1803 (split grid `(splits, kv_heads, num_reqs)` × 256; combine grid `num_reqs * kv_heads * kNumQ` × `kHead`). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L1765-L1803>
[^d4-lds]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L685-L693 (padding comment, `kHeadPad`, `qs`, `kv_s`, `ss`, `koff`, run arrays). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L685-L693>
[^rocm-gpu-arch-specs-d4]: ROCm docs 7.2.4, "GPU architecture specifications" (Radeon PRO V620 row: gfx1030, LDS 128 KiB). https://rocm.docs.amd.com/en/docs-7.2.4/reference/gpu-arch-specs.html (checked 2026-10-11; see [lds-occupancy.md](../../silicon/lds-and-tiles/lds-occupancy.md))
[^lds-granule-d4]: AMD "RDNA 2" Instruction Set Architecture Reference Guide, doc 70648, §3.6.6: LDS allocation unit 256 dwords = 1024 B (as tabled in [lds-occupancy.md](../../silicon/lds-and-tiles/lds-occupancy.md) §3). <https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture>
[^d4-kstage]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L718-L724 (staging and QK geometry), L748-L779 (K stage, barrier, QK from `kv_s`). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L718-L779>
[^d4-dot8]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L94-L112 (`dot2u` → `__builtin_amdgcn_fdot2`, `dot8`). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L94-L112>
[^d4-vstage]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L781-L820 (V prefetch to `v_reg[4]`, online softmax, `kv_s` write, barrier). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L781-L820>
[^d4-pv]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L725-L730, L821-L852 (PV geometry, `uint2` LDS reads, `kPartStride` alignment comment, `float2` stores). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L821-L852>
[^d4-combine]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L860-L895 (`attn_combine_kernel`, comment "One CTA per (req, kvh, qi) -> 192 CTAs at b=1 instead of 8"). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L860-L895>
[^d4-xor]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L155-L196 (`dspark_xor_lane<O>`, `warp_sum`, `warp_max`); callers L205 (`block_sum`), L320 / L359 / L373 / L426, L629, L796 / L805, L1030. <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L155-L196>
[^d4-shfl-left]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L550-L556, L997-L1002, L1073-L1090 (remaining `__shfl_xor`). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L550-L556>
[^d4-splits]: `vllm/models/inkling2_loop/amd/dspark.py` @ `ba9b43bc` L81-L83, L123-L126 (`_ATTN_TARGET_BLOCKS = 1024`, `_ATTN_MAX_SPLITS = 512`, `attention_splits`). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/vllm/models/inkling2_loop/amd/dspark.py#L81-L126>
[^d4-old-splits]: *Historical* `vllm/models/inkling2_loop/amd/dspark.py` @ `f22c794a` L81-L83, L123-L126 (same text). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/vllm/models/inkling2_loop/amd/dspark.py#L81-L126>
[^d4-doc]: `docs/rdna2/inkling2-dspark.md` @ `ba9b43bc` L807-L826 (2026-11-24 optimization pass, item 1). <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/docs/rdna2/inkling2-dspark.md#L807-L826>
[^d4-old-lds]: *Historical* `csrc/rocm/inkling2_dspark_rdna2.cu` @ `f22c794a` L654-L657. <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu#L654-L657>
[^d4-old-split]: *Historical* `csrc/rocm/inkling2_dspark_rdna2.cu` @ `f22c794a` L681-L685 (`dp`, `gq`, `o[6][2]`), L711 (K from `cache + koff[kk]`), L753-L770 (PV from cache). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu#L681-L770>
[^d4-old-combine]: *Historical* `csrc/rocm/inkling2_dspark_rdna2.cu` @ `f22c794a` L788-L822 (`attn_combine_kernel` with the `qi` loop), L1726 (grid `num_reqs * kv_heads`). <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu#L788-L822>
[^d4-old-xor]: *Historical* `csrc/rocm/inkling2_dspark_rdna2.cu` @ `f22c794a` L155-L165. <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu#L155-L165>

[^e5-tip]: opengfx1030/vllm-rdna merge [`ea8aa241`](https://github.com/opengfx1030/vllm-rdna/commit/ea8aa2418e6373de1537fa56e4ae0911ef6162a6) (2026-11-25 08:24 Paris): "Merge pull request #211 from opengfx1030/feat/inkling2-tp1-moe-offload". The grep for `waves_per_eu` was run over `inkling2_attn_rdna2.cu`, `inkling2_glue_rdna2.cu`, `inkling2_dspark_rdna2.cu` and `moe_lowp_dot2_rdna2.cu` at this SHA, with 0 hits. `git diff --stat 1fdcb3a6 ea8aa241 -- CMakeLists.txt cmake` is empty, and `git diff --stat ba9b43bc 1fdcb3a6` lists no `csrc/` path.
[^e5-cmp]: Compare [`1fdcb3a6...ea8aa241`](https://github.com/opengfx1030/vllm-rdna/compare/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa...ea8aa2418e6373de1537fa56e4ae0911ef6162a6) (17 commits; merges #209 `d7c44a94`, #210 `41ef6ba1`, #211 `ea8aa241`).
[^e5-gqa-lds]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L72-L78 (`kI2FusedWaves`, `kI2FusedWavesShort = 8`, `kI2FusedMaxQ = 8`), L1197-L1203 (`__launch_bounds__(NW * 32)`, `static_assert(NW >= G)`, LDS arrays). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L1197-L1203>
[^e5-gqa-head]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L1098-L1109 (GQA KV-sharing comment: grid, `I2FdHalf` "34 VGPRs instead of 68", "zero spills up to G = 4"). Kernel added in [`97e70270`](https://github.com/opengfx1030/vllm-rdna/commit/97e70270d045ecd80e65c18a6de99d603b5a35fb). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L1098-L1109>
[^e5-nh]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L774-L800 (nh-grid comment), L959-L973 (`i2_decode_fused_nh_kernel`, LDS, `q_len > a.fused_max_q` return), L3050 (`grid_f_nh(nh, fused_max_q, R)`). *Historical:* `i2_decode_fused_kernel` @ `1fdcb3a6` L948-L960 (`qsl[r+1]-qs != 1` return). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L959-L973> / <https://github.com/opengfx1030/vllm-rdna/blob/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa/csrc/rocm/inkling2_attn_rdna2.cu#L948-L960>
[^e5-sconv-vgpr]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `ea8aa241` L70 (`kMaxStates = 64`), L264-L286 (`GlueConvMeta`, `AttnResSconvArgs`: conv weight `[H, 1, 4]` fp32, `conv_inv` = 1/sqrt(5)), L560-L570 (`SCONV_MODE` 1 / 2, "~104 VGPRs vs 164 VGPRs"); added in [`56587204`](https://github.com/opengfx1030/vllm-rdna/commit/56587204cc664ecb75957e46ab42368789852029). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_glue_rdna2.cu#L560-L570>
[^e5-sconv-lb]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `ea8aa241` L723-L729 (`__launch_bounds__(256) attn_res_sconv_kernel`), L2223-L2232 (`row_launch_shape`: iter 1..4, block rounded to a wave). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_glue_rdna2.cu#L2223-L2232>
[^e5-indexed]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ea8aa241` L607-L626 (indexed GEMM comment, `__launch_bounds__(P::T)`, `lds[P::LDS_BYTES]`), L1894-L1903 (`IdxD1..IdxD6`), L1920-L1935 (`launch_indexed_gemm`, `kBks`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_dspark_rdna2.cu#L607-L626>
[^e5-loopcd]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `ea8aa241` L1913-L2160 (LoopCD kernels, `__launch_bounds__(256)`, `s_m[8]` / `s_l[8]`), L3641-L3643 (`S`). Added in [`3aee7f0a`](https://github.com/opengfx1030/vllm-rdna/commit/3aee7f0a76337e56e460077535cc5336a45ffaea). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_glue_rdna2.cu#L1913-L2160>
[^e5-policy]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L3020-L3044 (`VLLM_INKLING2_DECODE_FUSED` = `nh`, `VLLM_INKLING2_FUSED_WAVES` 8/16, `total_gqa_ctas < 24` nh rule with the "fills all 36 WGPs" comment, NW = 8 when `> 36` and `short_window`), L3049-L3072 (grids, launch macro). The `< 24` rule landed in [`fae1b90d`](https://github.com/opengfx1030/vllm-rdna/commit/fae1b90d22168965dea32f8c8138e348e553cdf7). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L3020-L3072>
[^e5-fusedall]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L2932-L2944 (`fused_all`, `max_query_len <= kI2FusedMaxQ` check). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L2932-L2944>
[^e5-tileimpl]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L2945-L2959 (`tile_impl` bits, `skip_decode`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L2945-L2959>
[^e5-py-splits]: `vllm/models/inkling2_loop/amd/attention.py` @ `ea8aa241` L469-L471 (`_FUSED_MAX_QUERY_LEN = 8`, `_FUSED_MAX_KEYS = 1024`, `_TILE_SKIP_DECODE = 2`), L518-L559 (`attention_splits_hip`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/attention.py#L518-L559>
[^e5-guard]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `ea8aa241` L68-L132 (global constants, shared structs, guarded `kI2BC` / `kI2SubTile` and wave32 `#error`); change is [`e3190664`](https://github.com/opengfx1030/vllm-rdna/commit/e31906640fb3d3e5f0403af6868b553d17789d18). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_attn_rdna2.cu#L66-L132>
[^e5-convwr]: `vllm/models/inkling2_loop/amd/attention.py` @ `ea8aa241` L474-L496 (`conv_writes_in_op`, `max_in_op`). *Historical:* `@ 1fdcb3a6` returned `md.max_query_len == 1 and not _tracing_piecewise_graph()`. <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/attention.py#L474-L496>
[^e5-lowp-kernel]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `ea8aa241` L43-L44 (`BLOCK_KN_SIZE`, `THREADS_X` 256), L159-L187 (`load_activations<T, BM, TX, BK>`), L193-L226 (kernel, `static_assert(BK % 32 == 0)`, `block_a[BM][BK + 8]`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/moe_lowp_dot2_rdna2.cu#L159-L226>
[^e5-variant]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `ea8aa241` L331-L345 (`moe_nvfp4_set_variant_rdna2`, `VLLM_INKLING2_NVFP4_VARIANT`), L368-L392 (`if constexpr (BLOCK_SIZE_M <= 4)`, variant 1 = `<T, BM, 128, 256>`), L394-L406 (dispatch). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/moe_lowp_dot2_rdna2.cu#L331-L406>
[^e5-bk384]: [`fae1b90d`](https://github.com/opengfx1030/vllm-rdna/commit/fae1b90d22168965dea32f8c8138e348e553cdf7) removes `if (variant == 2) launch_moe_nvfp4_cfg<T, BLOCK_SIZE_M, 256, 384>` from `launch_moe_nvfp4`.
[^e5-bm]: `vllm/models/inkling2_loop/amd/moe.py` @ `ea8aa241` L710-L719 (`_BLOCK_M_BY_TOKENS_SPEC`, `VLLM_INKLING2_SPEC_BM4_MIN`), L1088-L1103 (`_default_block_size_m`, NVFP4 `max_query_len >= 6 and num_tokens >= 8`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/moe.py#L1088-L1103>
[^e5-bm-old]: *Historical* `vllm/models/inkling2_loop/amd/moe.py` @ `1fdcb3a6` L620-L623 (`"mxfp8": ((4, 1), (48, 2))` in `_BLOCK_M_BY_TOKENS_SPEC`). <https://github.com/opengfx1030/vllm-rdna/blob/1fdcb3a66e82b1c0b9ebe3ce1da1e0b25fc3c4fa/vllm/models/inkling2_loop/amd/moe.py#L620-L623>
[^e5-mix]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `ea8aa241` L2814-L2817 (`T <= 16`, `tb = gate_tb(T, 4)`); change in [`56587204`](https://github.com/opengfx1030/vllm-rdna/commit/56587204cc664ecb75957e46ab42368789852029). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_glue_rdna2.cu#L2814-L2817>
[^e5-py-sconv]: `vllm/models/inkling2_loop/amd/glue.py` @ `ea8aa241` L41-L48 (`VLLM_INKLING2_FUSE_SCONV_ATTN_RES`, default on). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/glue.py#L41-L48>
[^e5-model-sconv]: `vllm/models/inkling2_loop/amd/model.py` @ `ea8aa241` L106-L110 (`_SCONV_FUSE_MAX_TOKENS = 64`), L424-L431 (`sconv_fuse` needs `tp.size == 1`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/model.py#L106-L110>
[^e5-gemv]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ea8aa241` L507 (`kGemvWaves = 8`), L509-L565 (`gemv_kernel` with `IntVec w_row_ids`, `wr[NR]`, `dot8`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_dspark_rdna2.cu#L507-L565>
[^e5-argmax]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ea8aa241` L1350-L1416 (`argmax_rows_kernel`, `token_map`, `out_stride`). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/inkling2_dspark_rdna2.cu#L1350-L1416>
[^e5-offload]: `csrc/rocm/rdna_expert_cache.cu` @ `ea8aa241` L48-L70 (`kMaxPayloads = 8`, `gfx103` check), L134-L145 (`hipMemcpyBatchAsync`); `tools/rdna/recipes/inkling2-mini-tp1-offload.env` @ `ea8aa241` L38-L44. Added in [`1850737d`](https://github.com/opengfx1030/vllm-rdna/commit/1850737d284c54160487479857d38581900ea29c). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/csrc/rocm/rdna_expert_cache.cu#L48-L70>
[^e5-envs]: `vllm/envs.py` @ `ea8aa241` L204-L207, L1687-L1700 (`VLLM_INKLING2_MOE_OFFLOAD_*` defaults). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/envs.py#L1687-L1700>
[^e5-loopcd-env]: `vllm/models/inkling2_loop/amd/loopcd.py` @ `ea8aa241` L158-L190 (`read_loopcd_env_defaults`: alpha 0.0, mode `hidden`, beta 0.1). <https://github.com/opengfx1030/vllm-rdna/blob/ea8aa2418e6373de1537fa56e4ae0911ef6162a6/vllm/models/inkling2_loop/amd/loopcd.py#L158-L190>
[^c-97e70270]: opengfx1030/vllm-rdna commit [`97e70270`](https://github.com/opengfx1030/vllm-rdna/commit/97e70270d045ecd80e65c18a6de99d603b5a35fb) (2026-11-24 20:49 Paris): "perf(inkling2/rocm): TP=1 GQA KV-sharing, 1-launch SWA verify & in-op conv state".
[^c-fae1b90d]: opengfx1030/vllm-rdna commit [`fae1b90d`](https://github.com/opengfx1030/vllm-rdna/commit/fae1b90d22168965dea32f8c8138e348e553cdf7) (2026-11-24 21:48 Paris): "perf(inkling2/rocm): lock in V620 microbench winners (q=1 nh-grid, spec NVFP4 bm=4, drop BK=384)".
[^c-e3190664]: opengfx1030/vllm-rdna commit [`e3190664`](https://github.com/opengfx1030/vllm-rdna/commit/e31906640fb3d3e5f0403af6868b553d17789d18) (2026-11-25 00:15 Paris): "fix(inkling2/rocm): guard gfx1030-only tile constants on non-RDNA2 device passes".
[^c-56587204]: opengfx1030/vllm-rdna commit [`56587204`](https://github.com/opengfx1030/vllm-rdna/commit/56587204cc664ecb75957e46ab42368789852029) (2026-11-24 21:03 Paris): "perf(inkling2): fuse TP=1 glue sconv/taps, reclaim workspace, fix MoE/gate cliffs".
[^c-6e0dbd58]: opengfx1030/vllm-rdna commit [`6e0dbd58`](https://github.com/opengfx1030/vllm-rdna/commit/6e0dbd586bdba484b761e65cb6cf4b279b22fe0e) (2026-11-24 20:42 Paris): "perf(rdna2/inkling2): reclaim 342 MiB DSpark VRAM, fuse strided argmax & per-batch Markov steps".
[^c-3aee7f0a]: opengfx1030/vllm-rdna commit [`3aee7f0a`](https://github.com/opengfx1030/vllm-rdna/commit/3aee7f0a76337e56e460077535cc5336a45ffaea) (2026-11-25 01:25 Paris): "feat(rdna2): implement LoopCD hidden and logits contrastive decoding for Inkling2Loop".
[^c-1850737d]: opengfx1030/vllm-rdna commit [`1850737d`](https://github.com/opengfx1030/vllm-rdna/commit/1850737d284c54160487479857d38581900ea29c) (2026-11-25 08:13 Paris): "feat(rdna2): add TP=1 MoE expert offloading and unified 16/32 GiB recipe for Inkling-2-Mini".

[^t9-tip]: opengfx1030/vllm-rdna merge [`93c59de2`](https://github.com/opengfx1030/vllm-rdna/commit/93c59de2b50ccea1b26f299e2ac5713861ffb2e3) (2026-11-25 21:29 Paris): "Merge pull request #217 from opengfx1030/perf/rdna2-hi2-defaults-recipes". `git diff --stat f6ed68b4 93c59de2 -- CMakeLists.txt cmake setup.py` and `git diff --stat ea8aa241 f6ed68b4 -- csrc CMakeLists.txt cmake` are empty. A grep for `launch_bounds` / `waves_per_eu` over `moe_lowp_dot2_rdna2.cu` at this SHA has 0 hits, and the glue file has no `waves_per_eu`.
[^t9-cmp]: Compare [`f6ed68b4...93c59de2`](https://github.com/opengfx1030/vllm-rdna/compare/f6ed68b40ad880ba428b4b80c13f9e969411055d...93c59de2b50ccea1b26f299e2ac5713861ffb2e3) (30 files; `csrc/` = 4 files, all in `8e9fbef`).
[^t9-c213]: opengfx1030/vllm-rdna commit [`8e9fbef`](https://github.com/opengfx1030/vllm-rdna/commit/8e9fbefc3debc8e0f1107c666e39dc0e58a8d854) (2026-11-25 19:11 Paris): "feat(rdna2): Inkling-2-Mini follow-up kernels, DSpark K-bucketing & TP=2 KV reclaim" (#213).
[^t9-consts]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `93c59de2` L69 (`kWave = 32`), L85-L86 (`kMixWaves = 8`, `kMixRpw = 8`, "R = 64"). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/inkling2_glue_rdna2.cu#L69-L86>
[^t9-fused-lb]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `93c59de2` L1440-L1446 (`__launch_bounds__(kMixWaves* kWave) gate_down_mix_fused_kernel`). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/inkling2_glue_rdna2.cu#L1440-L1446>
[^t9-fused-body]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `93c59de2` L1188-L1437 (`GateFusedArgs`, `gate_down_mix_fused_body`: `kDownCtas = 8`, `s_last`, phase-1 `fdot2` L1270-L1273, spin `s_sleep(1)` L1307-L1311, fp32 `fmaf` mix, last-CTA RMSNorm and counter reset). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/inkling2_glue_rdna2.cu#L1188-L1437>
[^t9-fused-gate]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `93c59de2` L3142-L3152 (`device_cu_count`, `hipDeviceAttributeMultiprocessorCount`), L3154-L3188 (`can_fuse` and the two-launch fallback). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/inkling2_glue_rdna2.cu#L3142-L3188>
[^t9-fused-lds]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `93c59de2` L3262-L3284 (`smem_down`, `smem_mix`, `shmem = max`, grid `(C, G, ntiles)`, block 256, TB 1/2/4 switch). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/inkling2_glue_rdna2.cu#L3262-L3284>
[^t9-test-h]: `tests/kernels/core/test_inkling2_glue_rdna2.py` @ `93c59de2` L1541 (`T, G, R, H = 5, 3, 64, 2304`). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/tests/kernels/core/test_inkling2_glue_rdna2.py#L1541>
[^t9-model]: `vllm/models/inkling2_loop/amd/model.py` @ `93c59de2` L468, L486, L564, L586 (`ops.inkling2_glue_msg_gate_down_mix` call sites). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/models/inkling2_loop/amd/model.py#L455-L492>
[^t9-glue-py]: `vllm/models/inkling2_loop/amd/glue.py` @ `93c59de2` (`gate_counters = torch.zeros(6 * T)`, `offload_prefetch_scratch`, `offload_copy_stream`). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/models/inkling2_loop/amd/glue.py>
[^t9-ops]: `csrc/rocm/ops.h` @ `93c59de2` L1389-L1395; `csrc/rocm/torch_bindings.cpp` @ `93c59de2` L1207-L1213. <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/torch_bindings.cpp#L1207-L1213>
[^t9-lowp-kernel]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `93c59de2` L43-L44 (`BLOCK_KN_SIZE`, `THREADS_X` = 256), L52 (`dot22_8_f` from `mxfp4_dot2`), L80 (`dequant_e2m1_8_fp16_fast`), L193-L300 (kernel, `block_a[BLOCK_SIZE_M][BK + 8]` L226), L346-L365 (`launch_moe_nvfp4_cfg`: block `TX`, grid `(blocks, ceil(N/4TX), ceil(K/BK))`, 0 dynamic LDS). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/moe_lowp_dot2_rdna2.cu#L193-L365>
[^t9-lowp-k192]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `93c59de2` L386-L400 (BK = 192 branch and its comment). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/moe_lowp_dot2_rdna2.cu#L386-L400>
[^t9-lowp-tx64]: `csrc/rocm/moe_lowp_dot2_rdna2.cu` @ `93c59de2` L401-L417 (TX = 64 branch, `n_rem = size_n & 1023`). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/moe_lowp_dot2_rdna2.cu#L401-L417>
[^t9-envs]: `vllm/envs.py` @ `93c59de2` L1692-L1709 (`_COPY` default `tensor`; `_PREFETCH` `1`, `_PREFETCH_TOPK` `4`, `_PREFETCH_MAX` `4`). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/envs.py#L1692-L1709>
[^t9-recipe]: `tools/rdna/recipes/inkling2-mini-tp1-offload.env` @ `93c59de2` L44 (`_COPY` `native`), L46 (`_PREFETCH` `1`). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/tools/rdna/recipes/inkling2-mini-tp1-offload.env#L44-L46>
[^t9-moe-pref]: `vllm/models/inkling2_loop/amd/moe.py` @ `93c59de2` L121-L141 (`moe_offload_prefetch_config`), `_forward_hip_offload` next-layer route and `copy_stream` queue. Added in [`ac4bb2b`](https://github.com/opengfx1030/vllm-rdna/commit/ac4bb2b913176d0693454b74561d713a0d82b9ca) (#214). <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/vllm/models/inkling2_loop/amd/moe.py#L121-L141>
[^t8d-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`8d141bdc`](https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (merge of #229, committed 2026-11-27 08:45 Europe/Paris); range [`93c59de2...8d141bdc`](https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (read 2026-11-27 ~09:50 Paris).
[^t8d-c222]: commit [`750bbc8e`](https://github.com/opengfx1030/vllm-rdna/commit/750bbc8ebe6f4af61cf0aa1a2d0dd2478066bab8) "perf(rocm,rdna2): Wave-7 BAR1 P2P uint4/2shot AllReduce, MXFP8 BK=192, opt-in MoE offload HIP" (PR #222), in dest @ `8d141bdc`.
[^t8d-cmake]: gfx1030 list @ `8d141bdc`: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/CMakeLists.txt#LL1780-L1815
[^t8d-o-nv]: NVFP4 hybrid kernel (residency select, host pointers, LDS, nontemporal loads, write-out): https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL104-L293
[^t8d-o-mx]: MXFP8 hybrid kernel: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL295-L394
[^t8d-o-launch]: launchers and tail selection: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL437-L507, https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL560-L598, https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL640-L686
[^t8d-o-dot]: decode and fdot2 helpers: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL60-L103
[^t8d-o-pin]: `pinned_host_dev_ptr` (`hipHostGetDevicePointer`): https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL424-L435
[^t8d-o-guard]: `__gfx1030__` guard and stubs: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL29-L36, https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_offload_rdna2.cu#LL398-L422
[^t8d-d-mx]: `moe_gemm_mxfp8_kernel_rdna2<T, BM, TX, BK>`: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_dot2_rdna2.cu#LL606-L645
[^t8d-d-mx-launch]: `launch_moe_mxfp8_cfg` / `launch_moe_mxfp8`: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_lowp_dot2_rdna2.cu#LL719-L767
[^t8d-envs]: `vllm/envs.py` @ `8d141bdc`: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/vllm/envs.py#LL1712-L1717
[^t8d-moe-hyb]: hybrid gate: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/vllm/models/inkling2_loop/amd/moe.py#LL1627-L1639
[^t8d-moe-pp]: ping-pong path: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/vllm/models/inkling2_loop/amd/moe.py#LL1760-L1785
[^b47-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), "fix(rdna2): align MoE routes over the global expert count under EP (#232)", committed 2026-11-30 07:50 Europe/Paris; range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits: #231, #237, #238, #239, #240, #241, #242, #244, #245, #236, #234, #233, #232). Read 2026-11-30 ~10:00 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies, whose authors built with ROCm **7.14.0** (`/opt/rocm/core-7.14`, `llvm-readobj --notes`).
[^b47-pr240]: PR [#240](https://github.com/opengfx1030/vllm-rdna/pull/240) "[ROCm/RDNA2] HI2 v4.0/v4.1 …" (merge `755d1a27` 2026-11-29 18:38 Paris; commits `427ca7a6`, `ee70c47`, `a513b68`, `a823a18`, `b1d2d28`). ISA table (VGPR / SGPR / LDS / spills / scratch) from the PR body; ROCm `7.14.0` (`/opt/rocm/core-7.14`). Change class: gated to `--quantization hi2` on `__gfx1030__`.
[^b47-names]: `HI2_QUANT_METHOD = "hi2"`, alias `rdna_hint_flex_v4` @ `b473bbad`: [vllm/model_executor/layers/quantization/rdna_hint_flex_names.py](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/quantization/rdna_hint_flex_names.py); `HI2Config` [hi2.py:1-40](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/quantization/hi2.py#L1-L40).
[^b47-loader]: `hi2_expert_formats` (spec 4.0/4.1) @ `b473bbad`: [vllm/models/inkling2_loop/amd/loader.py:33-80](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/loader.py#L33-L80).
[^b47-arch]: `__HIP__RDNA2__` only under `__gfx1030__` @ `b473bbad`: [csrc/rocm/hi2_rdna2.cu:40-42](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L40-L42).
[^b47-cmake]: [CMakeLists.txt:1790-1800](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt#L1790-L1800), [L1886-L1899](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt#L1886-L1899) @ `b473bbad`.
[^b47-env]: `_HI2_PREFILL_MIN_TOKENS` and `_hi2_act_mode` @ `b473bbad`: [vllm/models/inkling2_loop/amd/moe.py:780-791](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/moe.py#L780-L791).
[^b47-xi8]: Per-token symmetric int8 after FWHT (`s_am`, `tok_am / 127`, `pack_i8x4_from_f` ±127) @ `b473bbad`: [csrc/rocm/hi2_rdna2.cu:146-158](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L146-L158), [L1328-L1610](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L1328-L1610).
[^b47-hdr]: File header (optimization notes, incl. the stale `hi2_moe_prefill_rdna2` tile line) @ `b473bbad`: [csrc/rocm/hi2_rdna2.cu:1-26](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L1-L26).
[^b47-fwht]: `fwht128_wave32_regs`, `sdot4_acc` @ `b473bbad`: [csrc/rocm/hi2_rdna2.cu:100-145](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L100-L145); A16 `decode_i3_pair` → `fdot2` [L326-L365](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L326-L365).
[^b47-i8pack]: `pack_codebooks_i8`, `repack_kfirst_i8_blane` (`kcodes_i8`) @ `b473bbad`: [vllm/models/inkling2_loop/amd/hi2.py:547-560](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/hi2.py#L547-L560), [L630-L720](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/inkling2_loop/amd/hi2.py#L630-L720).
[^b47-k]: Constants (`kDecodeThreads 64`, `kPrefillNT 64`, `kPrefillA8NT 128`, `kXformI8Threads 256`, `kReduceThreads 32`, BM/BN/KC) @ `b473bbad`: [csrc/rocm/hi2_rdna2.cu:47-65](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L47-L65); A16 v6 [L437-L447](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L437-L447), A16 split-K [L621-L634](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L621-L634), A16 prefill v9 [L1046-L1061](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L1046-L1061), A8 v6 [L1612-L1613](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L1612-L1613), A8 split-K [L1782-L1796](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L1782-L1796), A8 prefill [L2067-L2084](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L2067-L2084).
[^b47-host]: Host `block_size_m` → `<1,8>`/`<2,4>`/`<4,2>`/`v6<8>` @ `b473bbad`: A16 [csrc/rocm/hi2_rdna2.cu:2606-2630](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L2606-L2630), A8 [L2978-L3004](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L2978-L3004); prefill launches [L2713](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L2713), [L3087](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu#L3087).
[^8b6-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2026-12-02 13:57 Paris, #253); [`0b3cc2e3`](https://github.com/opengfx1030/vllm-rdna/commit/0b3cc2e3a501957294b99c2b5697ff8dd3d7c44f) (#252, 13:56); range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a).
[^8b6-cmake]: Per-file `-O3` list @ `8b61c6ae`: [CMakeLists.txt:1892-1908](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/CMakeLists.txt#L1892-L1908).
[^8b6-pr252]: PR [#252](https://github.com/opengfx1030/vllm-rdna/pull/252) body (read 2026-12-02 via `gh`): "Kernel-by-Kernel" ISA table, `torch 2.12.0+rocm7.14.0` / HIP `7.14.60850`, receipt `89fba13abd against 1f74ef02f3` ("added syncs and launches: 31 lines to review (29 in the per-step path)"; "Launch plans of the two trees: identical"). Author-reported.
[^8b6-swiglu]: `swiglu_elem` mode switch @ `8b61c6ae`: A16 [hi2_rdna2.cu:239-290](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L239-L290), A8 [L1521-L1570](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L1521-L1570); thread constants [L52-L56](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L52-L56).
[^8b6-ref]: `clamped_swiglu` @ `8b61c6ae`: [vllm/model_executor/layers/quantization/utils/hi2_v4_utils.py:909-919](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/quantization/utils/hi2_v4_utils.py#L909-L919).
[^8b6-mode]: Env reads and mode choice @ `8b61c6ae`: [vllm/model_executor/layers/quantization/hi2_moe.py:128-147](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/quantization/hi2_moe.py#L128-L147), [L754-L762](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/quantization/hi2_moe.py#L754-L762).
[^8b6-vec8]: `moe_reduce_v4_vec8_kernel` [hi2_rdna2.cu:1290-1332](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L1290-L1332); `launch_reduce_v4` [L2810-L2836](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L2810-L2836).
[^8b6-fused]: `hi2_moe_forward_a8_rdna2` [hi2_rdna2.cu:3370-3559](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L3370-L3559).
[^8b6-envfused]: [vllm/model_executor/layers/quantization/hi2_moe.py:509-513](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/quantization/hi2_moe.py#L509-L513).
[^8b6-cta]: `kCtaMaxExperts` [moe_prefill_bm_rdna2.cu:58-62](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/moe_prefill_bm_rdna2.cu#L58-L62), kernel [L784-L860](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/moe_prefill_bm_rdna2.cu#L784-L860), check [L880-L882](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/moe_prefill_bm_rdna2.cu#L880-L882).
[^8b6-gate]: [vllm/model_executor/layers/quantization/hi2.py:117-139](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/quantization/hi2.py#L117-L139).
[^e7h2-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5); HI2 v5 added by [`ef865a0f71d09d531322634aff742692a9848ccd`](https://github.com/opengfx1030/vllm-rdna/commit/ef865a0f71d09d531322634aff742692a9848ccd) (#265).
