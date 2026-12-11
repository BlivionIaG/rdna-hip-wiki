---
title: "Qwen3.8-Flash-Next / Qwen4Exp HIP — dest `01ff11c8`"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af
  - https://github.com/opengfx1030/vllm-rdna/commit/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c
  - https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/ddb69e64f4941085dc2fb76bacd86096511c8fdf
  - https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/csrc/rocm/hc_prefill_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/50120e13b46895fc5d074e88fc493f1eef69da9f
  - https://github.com/opengfx1030/vllm-rdna/commit/8960a3bcbb175e8e74efd2f6c6b37b597972debc
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/hc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/ple_short_conv_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/mrope_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/hc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/d0d577f1907c45df4243c210a34d254fba626ef4
  - https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/csrc/rocm/hc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/moe_q_gemm_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/vllm/_custom_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/csrc/rocm/torch_bindings.cpp
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/hc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/commit/60ee765f3848730fc08dc929575af85fbde8515d
  - https://github.com/opengfx1030/vllm-rdna/commit/121af1b4786feb60748afe2fd73c2a49d459dc8b
  - https://github.com/opengfx1030/vllm-rdna/blob/60ee765f3848730fc08dc929575af85fbde8515d/csrc/rocm/hc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/60ee765f3848730fc08dc929575af85fbde8515d/csrc/rocm/skinny_gemms.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/commit/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af
  - https://github.com/opengfx1030/vllm-rdna/commit/e3bf3d338fb5cf51322a1d659808bf6c9f649cf3
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/d19b87ea6c43dbb254d089a64affaf5e465de6fa
  - https://github.com/opengfx1030/vllm-rdna/commit/c5fd67ef63b1d25f14c2acdf469bd25bd66aed2a
  - https://github.com/opengfx1030/vllm-rdna/commit/a6ab43cf9661935e05f2a601b8fc1336d6c42491
  - https://github.com/opengfx1030/vllm-rdna/blob/d19b87ea6c43dbb254d089a64affaf5e465de6fa/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/ab5ccf3d9f3445679169f2a9e6152bd777d20413
  - https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/csrc/rocm/skinny_gemms.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/vllm/v1/core/sched/dynamic_prefill.py
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/ple_short_conv_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/ple_short_conv_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/mrope_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/layernorm.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/models/qwen4_exp/amd/ops/qsa.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/models/qwen4_exp/amd/ops/qsa_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/commit/b30757c257c25c737d671179025bbc5c2ec1ee50
  - https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/vllm/model_executor/layers/rdna_ops.py
  - https://github.com/opengfx1030/vllm-rdna/commit/cec69c12c80d1fdcd3fd9d7938809abf056d9b52
  - https://github.com/opengfx1030/vllm-rdna/commit/27e5fa40da6338dd2344927c97b3dad63990bf1f
  - https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/csrc/rocm/hc_prefill_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/vllm/model_executor/layers/rdna_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/docs/rdna2/tuning.md
  - https://github.com/opengfx1030/vllm-rdna/commit/5bda4c245024508f8e9ce59c43c5387c98b61228
  - https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/vllm/model_executor/layers/utils.py
  - https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/tools/rdna/recipes/flashnext-mtp2.env
  - https://github.com/opengfx1030/vllm-rdna/commit/e1ebb1f3fa6bebe8822036b12f03da6220b611a6
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/vllm/model_executor/layers/rdna_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/docs/rdna2/tuning.md
  - https://github.com/opengfx1030/vllm-rdna/compare/e1ebb1f3fa6bebe8822036b12f03da6220b611a6...3c2708585cf78dca851867d38140a4a28faa7a4c
  - https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/docs/rdna2/tuning.md
  - https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/tools/rdna/recipes/flashnext-mtp2.env
  - https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e
  - https://github.com/opengfx1030/vllm-rdna/commit/9a706f6a48120f00a3a80df731834fb900c0ca64
  - https://github.com/opengfx1030/vllm-rdna/pull/221
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/gemm_w8a8_i8_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/moe_unquantized_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/tools/rdna/recipes/flashnext-w8a8-mtp2.env
  - https://github.com/opengfx1030/vllm-rdna/commit/33ae1ac8b2cb7134f152285bc056a9a930e734b7
  - https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf
  - https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/vllm/model_executor/layers/rdna_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/docs/rdna2/tuning.md
  - https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/pull/232
  - https://github.com/opengfx1030/vllm-rdna/pull/234
  - https://github.com/opengfx1030/vllm-rdna/pull/236
  - https://github.com/opengfx1030/vllm-rdna/pull/237
  - https://github.com/opengfx1030/vllm-rdna/pull/238
  - https://github.com/opengfx1030/vllm-rdna/pull/239
  - https://github.com/opengfx1030/vllm-rdna/pull/233
  - https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5
  - https://github.com/opengfx1030/vllm-rdna/compare/b473bbad84b8a6658a2884828ca1b1cb5738c00d...ce6a7fd312265a3b9a513c1645390ff60d02e9f5
  - https://github.com/opengfx1030/vllm-rdna/pull/243
  - https://github.com/opengfx1030/vllm-rdna/pull/247
  - https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/models/qwen4_exp/amd/hyperconnection.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/model_executor/layers/rdna_ops.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/tools/rdna/recipes/flashnext-tp2-w8a8-offload-rust.env
  - https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/tools/rdna/recipes/flashnext-w8a8-mtp4.env
  - https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
  - https://github.com/opengfx1030/vllm-rdna/pull/254
  - https://github.com/opengfx1030/vllm-rdna/pull/259
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/models/qwen4_exp/amd/qsa_kvstream.py
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/model_executor/layers/rdna_dense_int8.py
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
updated: 2026-12-07
---
# Qwen3.8-Flash-Next / Qwen4Exp HIP — tip `8960a3bc`

## Update @ `e7dce791`: Flash-Next prefill fusions, QSA prefill, GDN pipe32, PLE kernels (#267, #269) (2026-12-07)

The range `315fcb70 → e7dce791` adds QSA dense causal prefill and the MQA prefill indexer ([attention/qsa-prefill-rdna2.md](../attention/qsa-prefill-rdna2.md)). It also adds the GDN `pipe32` / in-place / fused kkt + solve_wy / conv + prep kernels ([linear-attn/gdn-prefill.md](../linear-attn/gdn-prefill.md)), the HC / SE / GDN / QSA int8 quant epilogues and W8A16 small-M ([gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md)), and PLE + fused QK-norm-RoPE-gate ([models/qwen4-35b-a3b-hip.md](qwen4-35b-a3b-hip.md)). The `VLLM_RDNA_PLE_CONV_HIP` default disagrees between `ple.py` (`"1"`) and `envs.py` (`"0"`).[^e7fn-tip]

## Update at dest `rdna_extras` @ `01ff11c8` (checked 2026-12-03)

Two PRs in `8b61c6ae...01ff11c8` touch Qwen4Exp: #254 adds opt-in QSA KV host streaming, and #259 fixes a dense INT8 scratch bug that could give wrong outputs. #258 (Hy4) and #260 (tools) do not touch this model.[^c-01ff11c8]

**QSA KV streaming (#254): opt-in, default off.** It activates only when `--additional-config '{"qsa_kv_resident_tokens": N}'` has N > 0. If that key is absent, it falls back to a raw `os.environ` read of `VLLM_RDNA_QSA_KV_RESIDENT_TOKENS` (default `"0"`). It then also needs `on_gfx10x()` and the compiled `qsa_kv_resolve_indices_rdna2` op. No recipe at `01ff11c8` sets either one.[^01f-q-cfg] The new file is in the gfx1030 HIP source list and **not** in the `-O3` list.[^01f-q-cmake] The kernels have no `__gfx1030__` guard, so the `"gfx10"` substring gate is the only arch check.

Occupancy, using the PR author's ROCm 7.14 ISA (PR #254 body, not recompiled here; 0 spills, 0 scratch on all eight) plus wiki arithmetic (16-VGPR granule, 16 waves/SIMD cap, 64 wave slots and 128 KB LDS per WGP). The [launch-bounds floor](https://github.com/BlivionIaG/rdna-hip-wiki/blob/idle/launch-bounds-min-waves-floor-2026-12-02/silicon/occupancy/launch-bounds-min-waves-floor.md) `ceil(N/32/4)` is 1 / 2 / 8 waves per SIMD for 128 / 256 / 1024 threads; every count below clears it.[^01f-q-pr]

| Kernel | Block / grid | VGPR (PR) | LDS | Waves/SIMD → WG/WGP | Notes |
|---|---|---|---|---|---|
| `write_streamed_int4_decode_kernel` | 128 | 24 → 32 | 0 | 16 → 16 (slot-bound) | Dual-write: host mirror + ring.[^01f-q-k] |
| `write_streamed_int4_prefill_kernel<256,128>` | 128, grid = tokens | 43 → 48 | 160 B (`s_rec[40]` dwords) | 16 → 16 | Record = 128 B nibbles + 32 B half2 (scale, min). Only `rec_vec16` = 10 threads store one 16-B `uint4` each, so each 160-B record goes out as one contiguous run, with a byte fallback when misaligned.[^01f-q-pf] |
| `write_streamed_int4_prefill_kernel<128,128>` | 128 | 28 → 32 | 80 B | 16 → 16 | |
| `write_streamed_fp16_kernel` | 256, grid = tokens | 21 → 32 | 0 | 16 → 8 | `uint4` K and V copies.[^01f-q-k] |
| `kv_resolve_raw_meta_kernel` / `kv_resolve_indices_meta_kernel` | **1024, grid 1** | 31 / 32 → 32 | 4,272 B static + dynamic (up to `sharedMemPerBlock`) | n/a: one WG = 32 waves on one WGP of 36 | Serial CLOCK made parallel. Host `TORCH_CHECK(warpSize == 32)`. Latency-bound by design.[^01f-q-res] |
| `kv_copy_misses_multicu_kernel` | 256, grid = `multiProcessorCount` (**36 WGPs** on V620) | 31 → 32 | 0 | 8 waves per WG, about 1 WG per WGP | One wave per miss block, 4 × 16-B loads in flight per lane, stride 32 lanes: coalesced 512-B wave transactions over PCIe.[^01f-q-copy] |
| `kv_stage_copy_compact_kernel` | 256, **grid 16** | 15 → 16 | 0 | 16 WGs = 16 of 36 WGPs at most | Flat 16-B grid-stride copy. The comment "16 CUs ... leaving 20 CUs" counts WGPs (36 = 16 + 20), not CUs.[^01f-q-stage] |

- **DOT / WMMA.** None: these are copy and metadata kernels. The RHT int4 quant reuses the #238 Wave32 path.
- **Host memory and sync** are covered on [engram-uva-pcie.md](../../silicon/interconnect/engram-uva-pcie.md#qsa-kv-host-mirror-dest-01ff11c8): `hipHostMalloc(Mapped)` or memfd + `hipHostRegister(Mapped)`, plain loads and stores, one side stream with per-layer events.
- **Shared-path change.** `AttentionSpec.host_streamed` (VRAM page cost 0) is new. `hisparse_host_num_blocks is None` now returns `num_blocks` for host-resident tensors.[^01f-q-kvi]

**Dense INT8 scratch aliasing fixed (#259, `212539e4`): a wrong-output bug.** `_SCRATCH` (introduced in #252 `0b3cc2e3`, so present at tips `8b61c6ae`, `3a9a20c9` and `7222352d`) was one flat buffer per device. Two live dequantized weights could alias it. The PR (author's analysis) lists four ways this went wrong:
- `_rdna_shared_expert` w1 overwritten by w2
- `_rdna_hc_mix` w_down overwritten by w_up at 17 ≤ M ≤ 63
- a cudagraph captured at small M keeping a pointer that the eager `lm_head` grow then freed
- the SharedExpertsRunner aux stream racing the main stream at 33 ≤ M ≤ 256

It only matters with `VLLM_RDNA_DENSE_INT8=1` and `_ONLY=1` on gfx10x. Only steps with M ≤ 16 rows take the GEMV path and are unaffected. Batched decode and MTP spec-verify steps with M > 16 (for example 8 requests × 3 verify tokens = 24 on an MTP2 recipe) use the scratch and are suspect too, from #252 `0b3cc2e3` up to #259 `212539e4`. *Historical @ `01ff11c860a1442790c6206ca9e6b0d7cdacb3a0`: this said decode was unaffected.*[^c-b71ef50a-259] On Flash-Next the shared expert's W8A8 is skipped (`inter_tp` 160 % 64 ≠ 0), so the `hc_mix` and stream cases are the ones that apply. The fix keys `_SCRATCH` by `(device, stream_id, slot)`, keeps graph-captured buffers alive in `_PINNED_SCRATCH` when an eager resize replaces them, never caches capture-pool tensors, pre-sizes with `_MAX_NEED`, and passes `slot=0/1` at the two-weight call sites. Details are on [w8a8.md](../quant/w8a8.md).[^01f-q-259]

## Update at dest `rdna_extras` @ `ce6a7fd3` (checked 2026-11-30)

`b473bbad` → `ce6a7fd3` (#243, #247).[^ce6q-tip] Flash-Next touch points:

- **HC-up W8A8 prefill (opt-in `VLLM_RDNA_HC_W8A8_UP=1`).** `hc_silu_quant_k` gains the in-kernel sign-flip + `H64` + cross-block Householder rotation and per-channel shift. 28 VGPR, 4,128 B LDS (ROCm 7.14, PR #243), still 16 WG/WGP by arithmetic. `hc_up_mix_prefill_i8_k` stays 127 VGPR / 16,768 B with an optional fp32 `z·Wᵀ` bias. Details are in [w8a8.md](../quant/w8a8.md).[^ce6q-pr243]
- **Hazard (static read).** The two AMD `rdna_hc_mix` call sites in `hyperconnection.py` pass no `up_key`, and `rdna_hc_mix` does not resolve `up_key` from the weight pointer. So `ROT=full` may build the rotated HC-up copy (+3.2 MB/layer, PR figure) while the kernel runs `rot_mode 0`, and HC-up shift/calibration are skipped. This has not been checked at runtime.[^ce6q-hc][^ce6q-ops]
- **Recipes.** `flashnext-w8a8-mtp2` now sets `VLLM_RDNA_W8A8_ROT=full` and `VLLM_RDNA_W8A8_EXCLUDE=lm_head`. The new `flashnext-w8a8-mtp4` sources it with `MTP=4` and `KV=4294967296`. `flashnext-tp2-w8a8-offload-rust` flips to `W4A8=1` (→ `VLLM_RDNA2_W4A8_SDOT4=1`) for cached-expert prefill at ≥ 512 tokens. `MAXBAT=4096` was already set at `b473bbad`, so only its comment changed. See [rdna2-moe-offload-q32.md](../gemm-moe/rdna2-moe-offload-q32.md).[^ce6q-recipes]
- **EP (#232).** Neither commit touches #232's global-expert align. The new cached W4A8 path uses the same `cache.local_ids(topk_ids, expert_map)` and `ignore_invalid_experts=True`.[^ce6q-wna]

*Historical:* the `b473bbad` statement that `flashnext-tp2-w8a8-offload-rust` runs `VLLM_RDNA2_W4A8_SDOT4=0` because the expert cache refuses W4A8 applies at `b473bbad84b8a6658a2884828ca1b1cb5738c00d` only.

## Update at dest `rdna_extras` @ `b473bbad` (checked 2026-11-30)

Dest moved `53f15741` → `b473bbad` (29 commits).[^b47-tip] What reaches Qwen3.8-Flash-Next / Qwen4Exp:
- **Default-on, no flag**
  - **int4 KV v2 (#238).** It applies only to runs that already use `--kv-cache-dtype int4_fp16_block`: the record goes from 72 to 80 B at D = 128, K is RHT-rotated (`VLLM_RDNA_INT4_KV_RHT=1`), and the QSA and FA readers rotate Q to match. Occupancy is on [kv-int4-fp16-block.md](../attention/kv-int4-fp16-block.md).[^b47-kv]
  - **EP route alignment (#232, Python only).** `rdna2_w4a16_moe` and `rdna2_mxfp4_moe` now pass the **global** expert count to `moe_align_block_size`. Before this, under EP, a route whose global expert ID was ≥ the local count was dropped. Treat EP receipts on these two expert paths from before `b473bbad` as suspect for routing.[^b47-ep]
  - **sqrtsoftplus router fallback (#234, Python only).** An expert count that the HIP `topk_softplus_sqrt` kernel's switch does not cover now runs a torch fallback instead of raising.[^b47-sq]
- **Opt-in**
  - **`int8_fp16_block` KV (#238).** The QSA layers read it through QSA `auto`, which dequantizes int8 → half and runs `fdot2`, **not** `sdot4`. Only the RDNA_ATTN kernels in `int8_fp16_kv_cache.cu` use `sdot4` (for QK). The `flashnext-tp4-w8a8-rust` recipe (#239) passes `--kv-cache-dtype int8_fp16_block`. Details are on [kv-int8.md](../attention/kv-int8.md).[^b47-kv][^b47-recipe]
  - **W8A8 prefill.** Asymmetric per-token activations are now the default *inside* the opt-in W8A8 dense / HC paths (`VLLM_RDNA_W8A8_ASYM=1`, #237). #236 adds a HIP int8 → fp16 dequant for `VLLM_RDNA_DENSE_INT8_ONLY=1`, and inside that mode it is the default (`…_DEQUANT_HIP=1`). See [w8a8.md](../quant/w8a8.md).[^b47-w8]
  - **`VLLM_RDNA2_ROUTER_GEMV` (#233, default off).** Runs fp32 router logits for M ≤ 8 through `gemv_f32acc_rdna2`. See [skinny-gemm.md](../gemm-moe/skinny-gemm.md).[^b47-sk]
- **Unchanged.** `moe_q_gemm_rdna2.cu` has no commits in this window. Its fp32 group scale (`f6ef3eee`, below) is still default-on, and there is still no ROCm 7.14 VGPR count for it.[^b47-tip]

## Update at dest `rdna_extras` @ `53f15741` (checked 2026-11-27)

Range `71299d56` → `53f15741` (PR #227). The int8-shadow decode kernels in `rdna_fused_glue.cu` and `gemv_i8_rdna2` now take M up to 32, `qsa_expand_indices_kernel` sorts in registers, and Flash-Next's W4A16 MoE GEMM and GDN spec-verify changed too (see the linked pages). No new DOT builtin: everything here is still `__builtin_amdgcn_fdot2`; no `sdot4`/`sdot8`, no WMMA.[^t53-tip]

| Surface | State at `53f15741` |
|---|---|
| int8 shadow M range (`RowI8`) | `static_assert(!GUARD)` is gone, so `RowI8::dot` takes the guarded path: rows `m >= M` are skipped with a wave-uniform `continue`. `dispatch_guarded` now takes `i8` and picks MT capacity 12 / 16 / 24 / 32 for 8 < M ≤ 32, for both fp16 and int8 weights. `rdna_gemv_act`, `rdna_hc_up_gate_mix`, `rdna_se_gate_up_silu` and `rdna_se_down_gated` all check `M <= kMaxSeM` (32). `kMaxM = 8` is now only the exact-MT ceiling (its source comment still says "HC, int8 shadows").[^t53-glue-guard][^t53-glue-disp][^t53-glue-chk] *Historical @ `71299d56`:* int8 shadows were exact MT ≤ 8 only (`static_assert(!GUARD, "int8 weights: exact MT <= 8 only")`).[^t53-glue-old] |
| Shared-expert `dot_pair` (M ≤ 8) | `RowI8::dot_pair` now loads each x `uint4` pair once and runs gate and up `fdot2` chains side by side (K loop unrolled ×2, `q0[2]`/`q1[2]` = 16 VGPRs of weight words). For MT > 8 it still calls `dot()` twice. *Historical @ `71299d56`:* `dot_pair` was two `dot()` calls, so x was read twice.[^t53-glue-pair][^t53-glue-old] |
| HC up-mix sigmoid | In `hc_up_gate_mix_k` the sigmoid and the `xn` load run on `lane == 0` only.[^t53-glue-hc] |
| Launch shape | Unchanged: `__launch_bounds__(WAVES * 32)`, `pick_waves(N)` = 8/4/2/1 waves at N ≥ 1152/576/288/below, no LDS, no `waves_per_eu`.[^t53-glue-hc][^t53-glue-pick] |
| VGPRs (hipcc **5.7.1**, 8-wave, int8 rows) | `hc_up_gate_mix_k` MT 8: **195 → 129** (the lane-0 change); MT 12/16/24/32: 76/84/98/116. `se_gate_up_silu_k` MT 8: **120 → 143** (the shared-x `dot_pair` crosses 128); MT 12/16/24/32: 80/92/116/150. `gemv_act_k`: 113 at MT 8, 53/57/65/81 at MT 12–32. `se_down_gated_k`: 111 at MT 8, 53/57/65/79. No scratch in any instance. Not the dest 7.14 compiler.[^t53-cc] |
| Python dispatch (`rdna_ops.py`) | New `VLLM_RDNA_DECODE_I8_MAX` (default **32**) caps `_rdna_dense_gemm` → `gemv_i8_rdna2` and the int8 shared expert. New `VLLM_RDNA_HC_I8_MAX` (default **16**) caps HC decode when an int8 down shadow exists; fp16 HC stays at `_DECODE_MAX = 8`, fp16 shared expert stays on `VLLM_RDNA_SE_DECODE_MAX` (32). All of this needs `VLLM_RDNA_DENSE_INT8=1` shadows, which tuning.md says are off in all recipes (the unpromoted `flashnext-w8a8-mtp2.env` from #228 does set `VLLM_RDNA_DENSE_INT8=1` / `_ONLY=1`, see [quant/w8a8.md](../quant/w8a8.md)).[^t53-ops][^t53-tune] Dense int8: M 1..32 → `gemv_i8_rdna2`; M ≥ 64 with `VLLM_RDNA_DENSE_W8A8_PREFILL=1` → W8A8 `sdot4` GEMM; anything else (incl. 33..63) → released int8 linear / `F.linear`.[^t53-ops] *Historical @ `71299d56`:* every int8 decode path stopped at `_DECODE_MAX = 8`.[^t53-ops-old] |
| `qsa_expand_indices_kernel` sort | Canonical order now sorts 512 IDs with 256 threads = 8 waves × 64 elements: widths 2..64 run in registers with `__shfl_xor(v, d, 32)` (explicit width 32 since `8f36c75d`), and only the cross-wave distances ≥ 64 of widths 128/256/512 touch LDS. That is 10 `__syncthreads()` instead of 45. LDS is still `__shared__ int ordered[512]` (2,048 B). With `canonical_order` the grid is one block per row (`grid.y = 1`) and each thread strides the whole `output_width`; without it, the old tiling stays.[^t53-qsa-sort][^t53-qsa-grid] *Historical @ `71299d56`:* LDS bitonic over `width` 2..512 with a barrier per pass, repeated in every `grid.y` tile.[^t53-qsa-old] |

## Update at dest `rdna_extras` @ `8d141bdc` (checked 2026-11-27)

Range `93c59de2` → `8d141bdc` (14 commits, merges #221, #222, #224, #225, #228, #229). For Flash-Next, the HIP changes are all in PR #221 (`9a706f6a` + `cda6ef6e`). #225 (`33ae1ac8`, PP = 3 MTP fix) touches only `mtp.py` and the eagle utils (Python). #228 adds a recipe and eval tools, and #224/#229 are CI and docs.[^t8d-tip][^t8d-c221][^t8d-c225]

| Surface | State at `8d141bdc` |
|---|---|
| QSA pipelined kernel `qsa_sparse_paged_gqa_pipe_kernel` | `s_off[i]` (LDS `int32_t s_off[QSA_PIPE_MAX_KEYS]`, unchanged size) now stores the KV element offset `>> 3`, i.e. in 16-B `uint4` units. The loads rebuild a 64-bit base, `((int64_t)off << 3) + 8·j`. `pipe_ok` adds `k_cache.stride(0/1/2) % 8 == 0` and `(max_elem >> 3) < INT_MAX`. *Historical @ `93c59de2`:* `pipe_ok` needed `max_elem < INT_MAX` (fp16 elements), so pools past that fell back to the non-pipelined kernel.[^t8d-q-soff][^t8d-q-load][^t8d-q-gate][^t8d-q-gate-old] |
| QSA address reach (arithmetic) | Old: 2³¹ fp16 elements × 2 B ≈ 4.29 GB (4 GiB). New: 2³¹ × 16 B ≈ 34.36 GB (= **32 GiB**). The source comment and PR say "34.36 GiB"; the figure is GB. |
| QSA occupancy | `__launch_bounds__(QSA_MAX_THREADS)` = 8 × 32 = 256 and the LDS arrays are unchanged. No DOT, tile or KV-quant format change. The PR's ISA line reports the pipe kernel at group = 4 with spills "reduced 35v → 32v", so that instantiation still spills on the author's ROCm 10.0 build. Not re-checked on 7.14.[^t8d-q-lb][^t8d-pr221] |
| Dense / HC prefill W8A8 (new, opt-in) | `gemm_w8a8_i8_rdna2` (D1/D4/D6/D7 `sdot4`) and `rdna_hc_up_gate_mix_prefill_i8`. Occupancy table and guards are in [quant/w8a8.md § Update @ `8d141bdc`](../quant/w8a8.md). Env `VLLM_RDNA_DENSE_W8A8_PREFILL`, `VLLM_RDNA_HC_W8A8_DOWN`, `VLLM_RDNA_HC_W8A8_UP` all default `0`; recipe `flashnext-w8a8-mtp2.env` (#228) sets them to 1 and says not to promote before quality and exactness gating.[^t8d-c221][^t8d-recipe] |
| MTP unquantized MoE prefill (new, **default on**) | `moe_gemm_unquantized_prefill_kernel` (64 thr, 11,648 B LDS, fdot2) for `num_tokens ≥ 64`, with no env gate. Details are in [gemm-moe/fp16-moe.md § Dest kernel @ `8d141bdc`](../gemm-moe/fp16-moe.md). Not bit-identical to the GEMV path (PR relL2 0.000618).[^t8d-c221][^t8d-pr221] |
| CMake | `gemm_w8a8_i8_rdna2.cu` and `moe_lowp_offload_rdna2.cu` join the gfx1030-only list. `gemm_w8a8_i8_rdna2.hip` and `moe_unquantized_rdna2.hip` join the per-file `-O3` list. No `HIP_SUPPORTED_ARCHS` change.[^t8d-cmake] |

## Update at dest `rdna_extras` @ `34e2ebc5` (checked 2026-11-16)

PR #176 (opt-in lean-EPLB load counters) adds a counter CTA to the MoE route kernel. It is off by default: with `VLLM_RDNA_EPLB_STATS_DIR` unset, `_rdna2_fused_moe` calls `ops.rdna_moe_route_zero`, as before.[^3e2e-docs][^3e2e-py]

| Surface | State at `34e2ebc5` |
|---|---|
| Route kernel | `moe_route_zero_k` is now `template <bool kStats>`, still `__launch_bounds__(kRouteThreads)` = 256. `kStats=false` keeps the exact `RouteArgs` signature and grid `1 + zero_ctas`, so the `e1ebb1f3` row below still holds for the default path.[^3e2e-tmpl][^3e2e-launch] |
| Stats instantiation (`rdna_moe_route_zero_stats`) | Grid `2 + zero_ctas`. The last CTA (`blockIdx.x == gridDim.x - 1`) runs `eplb_stats_cta` while CTA 0 routes. The zeroing stride becomes `(gridDim.x - 1 - 1) * 256`.[^3e2e-tmpl][^3e2e-launch] |
| Counter CTA memory model | Per-call expert histogram in LDS `s_h[kRouteMaxExperts]` (1024 int) with LDS `atomicAdd`. Per-rank `T`/`P` arrays hold `kEplbMaxRanks` = 8 entries. Global `state` words are updated with plain read-modify-write and no global atomics: each word has one writer, which is valid on a single stream only (source comment). Timestamps come from `wall_clock64()`. Ring records are `kEplbWords` = 32 int32.[^3e2e-cta][^3e2e-const] |
| LDS (derived from source, not compiled) | `eplb_stats_cta` declares about 4.2 KB of static `__shared__` (`s_h` 4,096 B plus 2×8 int, 2×4 B, 2×8 B). It is in the `kStats=true` kernel only. I did not measure the kernel's total LDS or occupancy. |
| Standalone `eplb_stats_k` (`rdna_eplb_stats`) | 1 CTA × 256 threads, `__launch_bounds__(kRouteThreads)`. Used for calls the route CTA skips: more than 1024 routed entries, the deterministic accumulator path, and the resident skinny kernel.[^3e2e-k][^3e2e-docs] |
| Env gates | `VLLM_RDNA_EPLB_STATS_DIR` (unset = off), plus `_RING`, `_HIST`, `_EVERY` (power of two; sample mask), `_DECODE_MAX`, `_KERNEL` (`auto`/`hip`/`torch`) and `_INTERVAL_S`. While on, the Flash-Next `--monokernel` K2 stands down.[^3e2e-docs] |

No change to DOT builtins, the GEMM/LDS tiles, KV quant or the CMake gfx1030 list in this delta.[^3e2e-cmp]

## Update at dest `rdna_extras` @ `3c270858` (checked 2026-11-03)

Five commits since `e1ebb1f3`. The only HIP source change is the default of the pipelined QSA gate in `b80f0dde`; the kernel body, launch bounds, LDS and split cost model are unchanged. `b8863048` turns on W4A8 sdot4 MoE prefill in the `flashnext-mtp2` recipe. `e777550e` adds 31 rocBLAS TunableOp rows (no HIP code); the two docs commits fix bench receipts. No CMake or gfx-list change.[^3c27-cmp][^3c27-b80f][^3c27-b886]

| Surface | State at `3c270858` |
|---|---|
| QSA pipelined kernel gate | `pipe_ok` now reads `qsa_env_int("VLLM_RDNA_QSA_PIPE", 1)`: the pipelined `qsa_sparse_paged_gqa_pipe_kernel<NWARPS>` is the **default** for the shapes it covers (non-int4 fp16 cache, `vec8`, head_dim 256, BLOCK_N 32, group size 4 / 6 / 8, K and V sharing strides). `VLLM_RDNA_QSA_PIPE=0` restores the legacy kernel; any explicit BLOCK_N override and every other shape still take the legacy kernel. Register and LDS budget as recorded at `e1ebb1f3` below (source comment 245 VGPRs, 42 KB LDS, two blocks per WGP).[^3c27-qsa-gate][^3c27-tune-qsa] |
| `flashnext-mtp2` recipe | Now sets `VLLM_RDNA2_W4A8_SDOT4=1`, so Flash-Next MoE GEMMs with at least 512 tokens run the int8-activation sdot4 kernel; decode stays W4A16. See [w4a8.md](../quant/w4a8.md).[^3c27-recipe][^3c27-tune-w4a8] |

The commit messages carry the serve A/B for both flips; timings are not copied here. The same A/B kept `VLLM_RDNA_GDN_DH_PIPE` off.[^3c27-b80f]

*Historical:* at `e1ebb1f3` the pipelined QSA kernel ran only with `VLLM_RDNA_QSA_PIPE=1` (default 0), and the `flashnext-mtp2` recipe did not set `VLLM_RDNA2_W4A8_SDOT4`.[^e1eb-qsa-host][^e1eb-tune-qsa]

## Update at dest `rdna_extras` @ `e1ebb1f3` (checked 2026-11-03)

Twenty commits since `cec69c12`. HIP changes for this page are in `815b1602` (one-launch MoE routing, shared-expert down tile) and `e1dfda66` (HC prefill knobs, opt-in pipelined QSA). The rest is docs, bench receipts, tests, Python MoE placement tooling, `0fc943cb` (GDN prefill, see [gdn-prefill.md](../linear-attn/gdn-prefill.md)) and `a359ddb4` (all-reduce, see [rdna-allreduce.md](../../silicon/interconnect/rdna-allreduce.md)). No CMake or gfx-list change.[^e1eb-cmp][^e1eb-815b][^e1eb-e1df]

| Surface | State at `e1ebb1f3` |
|---|---|
| New op `rdna_se_down_tile(act, w, gate)` | Shared-expert down for M ≤ 32 on `gemm_tn_splitk_k` with tile `<TY 8, TM 4, NC 3>`, target 54 blocks and **one** K slice (`max_splits = 1`). New `SeArgs::row_scale` epilogue multiplies each output row by the fp32 expert gate; `down_gemm` rejects `row_scale` with more than one slice. Checks: M ≤ 32, `I % 32 == 0`, `H % 4 == 0`, 16-byte aligned fp16 operands. Same 128 threads and 5,440 B derived LDS as the `5bda4c24` `<8, 4, 3>` tile; no `waves_per_eu`.[^e1eb-sedn][^e1eb-rowscale][^e1eb-bind] |
| Shared-expert routing (env gate) | After `rdna_se_gate_up_tile`, `_rdna_shared_expert` now returns `rdna_se_down_tile` when `VLLM_RDNA_SE_DOWN_TILE` (default **1**) is on, the down weight is fp16 (no int8 shadow), `w2.shape[1] % 32 == 0` and `w2.shape[0] % 4 == 0`. `0` keeps `rdna_se_down_gated` (wave per output row).[^e1eb-seroute][^e1eb-tune-se] |
| New op `rdna_moe_route_zero` | `moe_route_zero_k`, `__launch_bounds__(256)`, grid `1 + zero_ctas` (at most 64 zeroing CTAs). CTA 0 does `moe_align_block_size` + count-and-sort for ≤ 1024 routed entries and ≤ 1024 experts (block_size 1..64), stable flat-index order inside an expert; the other CTAs zero the two fp16 atomic accumulators with 16-byte stores when aligned. Static LDS (derived): `s_e[1024]` + `s_cnt[1024]` + `s_off[1024]` int + `s_wsum[9]` = 12,324 B, reserved by every CTA of the launch.[^e1eb-route-k][^e1eb-route-host][^e1eb-bind] |
| MoE routing gate | `_rdna2_fused_moe` uses it when `VLLM_RDNA_MOE_ROUTE_HIP` (default **1**) is on, `total_tokens ≤ 1024` and `global_num_experts ≤ 1024`; `0` restores align + sort + two `zero_()` fills.[^e1eb-route-py][^e1eb-tune-route] |
| HC prefill down plan (M ≥ 256) | Still `<16, 8, 7>`, target 72. `VLLM_RDNA_HC_DOWN_TARGET` and `VLLM_RDNA_HC_DOWN_SPLITS` (read on every call, 0..4096) override the target and force the slice count; unset keeps the shipped plan.[^e1eb-hcenv] |
| QSA pipelined kernel (opt-in; *historical @ `e1ebb1f3`*, default on since `3c270858`) | `qsa_sparse_paged_gqa_pipe_kernel<NWARPS>` for head_dim 256, fp16 cache, group size 4 / 6 / 8, BLOCK_N 32, launched with `NWARPS * 32` threads under `__launch_bounds__(QSA_MAX_THREADS)` (256). Resolves up to 2048 key offsets per block into LDS up front, double-buffers the next K/V tile in registers, QK and P·V both `__builtin_amdgcn_fdot2` (V staged as key-pair half2). The source comment gives 245 VGPRs and 42 KB LDS, two blocks per WGP; the static arrays sum to 41,728 / 41,856 / 41,984 B for 4 / 6 / 8 warps (derived). Split count from a cost model with `2 × multiProcessorCount` concurrent blocks. Selected only with `VLLM_RDNA_QSA_PIPE=1` (default **0**); `VLLM_RDNA_QSA_BLOCK_N` / `_SPLITS` overrides are new sweep knobs and any BLOCK_N override keeps the legacy kernel.[^e1eb-qsa-k][^e1eb-qsa-host][^e1eb-tune-qsa] |

Timings for these ops are in the commit messages and `docs/rdna2/tuning.md`; they are not copied here.

*Historical:* at `cec69c12` the fp16 shared-expert down projection for 9 ≤ M ≤ 32 always ran `rdna_se_down_gated` (wave per output row), and `_rdna2_fused_moe` always ran `moe_align_block_size` plus two zero fills.

## Update at dest `rdna_extras` @ `cec69c12` (checked 2026-11-02)

Four commits since `5bda4c24`. One touches HIP: `27e5fa40` ("shared-expert gate_up tile and one-kernel Gemma norm (batch 4)"). `7992f0eb` and `cec69c12` are docs, `a69d6dde` is profiler tooling under `tools/rdna/prof/`.[^cec6-cmp][^cec6-c]

| Surface | State at `cec69c12` |
|---|---|
| `gemm_tn_splitk_k` shared-expert mode | New `bool kSE = false` template parameter and an `SeArgs` argument (`wg`, `act`, `gate`, `I`). With `kSE` the B tile (BN = 32, enforced by `static_assert`) loads 16 gate rows `tn*16+j` and the 16 matching up rows `I+tn*16+j`; one extra tile column loads the expert-gate row `wg` in row 0 and zeros elsewhere. `__launch_bounds__(TY * 16)` unchanged, still no `waves_per_eu`.[^cec6-kern] |
| kSE reduce / epilogue | kSE always takes the ticket path, even with one K slice (`if (!kSE && gridDim.z == 1)`). The last-arriving block sums slices in ascending z (same `slice_sum` as the plain path, now a lambda) and writes `act = silu(g) * u` as fp16 `[M, I]` (one thread per row and 4 columns) and `gate = sigmoid(wg . x)` as fp32 `[M]` for the gate tile. Fence and ticket reset are unchanged.[^cec6-epi] |
| New op `rdna_se_gate_up_tile(x, w, w_gate)` | Tile `<TY 8, TM 4, NC 2>` (BM 32, BN 32), target `kSeTarget = 154` blocks (source comment: about 14 K slices at TP4), at most 16 slices. Checks: M ≤ 32, `K % 32 == 0`, `2I % 32 == 0`, `I/16 + 1 <= kHcTickets` (128), contiguous fp16, 16-byte aligned operands. Bound in `torch_bindings.cpp`.[^cec6-op][^cec6-bind] |
| Python routing (env gate) | `_rdna_shared_expert` uses the tile op when weights are fp16 (no int8 shadow), `VLLM_RDNA_SE_TILE_MIN` (default **9**, 0 = off) ≤ M, `w1.shape[0] % 32 == 0`, `w1.shape[0] <= 4064`, `K % 32 == 0`. Below 9 rows, and for int8, `rdna_se_gate_up_silu` (wave per output pair) stays. M is still capped by `VLLM_RDNA_SE_DECODE_MAX` (32).[^cec6-route][^cec6-tune] |

Derived from the template constants (not measured): with `SA = BM + 4` and `SB = BN + ((2 - BN % 8) + 8) % 8`, the `<8, 4, 2>` kSE tile is 128 threads (4 wave32) with `As[16][36]` + `Bs[16][34]` half2 = 4,480 B of LDS plus `s_last`, smaller than the 5,440 B `<8, 4, 3>` HC down tile. The commit gives no VGPR, occupancy, or ISA figure, and its µs timings are in the commit message and `docs/rdna2/tuning.md`; they are not copied here.[^cec6-kern][^cec6-c] The one-kernel Gemma RMSNorm from the same commit is in [kernels/aot-glue/layernorm.md](../aot-glue/layernorm.md).

*Historical:* at `5bda4c24` and before, `gemm_tn_splitk_k` had no shared-expert mode and every fp16 shared-expert gate_up for M ≤ 32 ran `rdna_se_gate_up_silu` (see the `b30757c2` rows below).

## Update at dest `rdna_extras` @ `5bda4c24` (checked 2026-11-02)

Three commits since `13fbe2f9`. One touches HIP: `5bda4c24` ("MTP verify glue batch 3"). The other two (`bbe36aab`, `7860e9b4`) change the `flashnext-mtp2` recipe and docs only.[^5bda-cmp][^5bda-c]

| Surface | State at `5bda4c24` |
|---|---|
| `gemm_tn_splitk_k` output type | Now templated on `OutT` (`float` or `half`). The final stores go through `store_out` / `store4`; the fp16 path packs two `half2` into one `uint2` store. Kernel body, ticket reduce, and `__launch_bounds__(TY * 16)` are unchanged. No `waves_per_eu` on this kernel.[^5bda-kern] |
| HC down tile for M ≤ 32 | New third bucket: `M <= 32` launches `<TY 8, TM 4, NC 3>` with a 288-block target and up to 32 K slices. `32 < M < 256` keeps `<8, 8, 3>` (target 144, 16 slices); `M >= 256` keeps `<16, 8, 7>` (target 72, 16 slices). `plan_down` takes `max_splits` instead of a hard-coded 16. The source comment says decode-sized M is latency-bound and gets "about 220" blocks on 72 CUs.[^5bda-plan][^5bda-hdr] |
| Workspace / tickets | Moved into one `down_gemm<OutT,...>()` helper shared by both ops. Same rule as before: workspace `[splits, M, N]` fp32 and a ticket slot only when `splits > 1`; more than `kHcTickets` (128) output tiles is a `TORCH_CHECK` error.[^5bda-down] |
| New op `rdna_gemm_smallm(x, w)` | Dense fp16 `y = x @ w^T` for M ≤ 32 on the same split-K kernel with fp16 output, tile `<8, 4, 3>`, target 144 blocks, 16 slices max. Checks: contiguous fp16, `K % 32 == 0`, `K >= 32`, `N % 4 == 0`, `N <= 128 * 48` (6144), 16-byte aligned operands. Bound in `torch_bindings.cpp`.[^5bda-smallm][^5bda-bind] |
| Python routing (env gate) | `rocm_unquantized_gemm_impl` sends fp16, bias-free GEMMs with 9 to 32 rows to `rdna_gemm_smallm` on gfx10x when the weight fits in `VLLM_RDNA_SMALLM_GEMM_MAX_BYTES`. Default is **0 (off)**; the `flashnext-mtp2` recipe sets 4194304 (4 MiB). Otherwise rocBLAS is used as before.[^5bda-route][^5bda-env] |
| `flashnext-mtp2` HW queues | Recipe `GPU_MAX_HW_QUEUES` 4 -> 2 (the launcher default). The recipe comment says `--monokernel` raises the workers back to 4. This is a launch setting, not a kernel change; see [toolchain/runtime](../../toolchain/runtime/README.md) for how clr maps streams to queues.[^5bda-env][^5bda-hwq] |

Derived from the template constants (not measured): with `SA = BM + 4` and `SB = BN + ((2 - BN % 8) + 8) % 8`, the `<8, 4, 3>` tile is 128 threads (4 wave32) with `As[16][36]` + `Bs[16][50]` half2 = 5,440 B of LDS plus `s_last`. The `<8, 8, 3>` tile it replaces for M ≤ 32 is 128 threads with `As[16][68]` + `Bs[16][50]` = 7,552 B. The commit gives no VGPR, occupancy, or ISA figure. The commit's own µs timings are in the commit message and the port notes; they are not copied here.[^5bda-kern][^5bda-c]

*Historical:* the `b30757c2` row below that says the HC prefill tile select and split rule are "Unchanged (target 144 narrow / 72 wide, 1..16 slices)" no longer holds for M ≤ 32 at `5bda4c24`.

## Update at dest `rdna_extras` @ `b30757c2` (checked 2026-11-02)

Commit `b30757c2` ("MTP verify glue batch 1") changes two HIP files. Tip was `59b0f5eb`, which had no HIP delta since `c4a05415`.[^b307-cmp][^b307-c]

| Surface | State at `b30757c2` |
|---|---|
| `gemm_tn_splitk_k` reduction (HC prefill down GEMM) | The fp32 `atomicAdd` epilogue into an `at::zeros` accumulator is gone. With one K slice the block stores C directly. With several, each slice stores its fp32 partial tile to a per-call workspace `ws[z][M][N]`, then `__threadfence()` + `__syncthreads()`, and thread 0 takes an arrival ticket (`atomicAdd` on a per-tile int). The last slice re-fences (acquire), sums the slices in ascending z order with 16-byte `__builtin_nontemporal_load` (8 slices unrolled), stores C, and re-arms the ticket to 0. The early `if (kb >= ke) return` is removed so every block reaches the ticket. Result is run-to-run deterministic, and the per-call zero fill disappears.[^b307-splitk] |
| Split-K ticket pool | `hc_tickets()`: one pool per device of `(kHcSlots 8 + kHcCaptureSlots 8) * kHcTickets 128` int32, zeroed once with `at::zeros` + `cudaStreamSynchronize`. A stream keeps its slot; a capturing stream takes a slot from the capture range (graphs captured on one stream share it). No slot available falls back to a per-call `at::zeros({128})`. More than 128 output tiles is a `TORCH_CHECK` error. Same scheme as `wvSplitKrc`, per the source comment.[^b307-tickets] |
| HC prefill launch shape | *(historical at `b30757c2`; M ≤ 32 retuned at `5bda4c24`, see above)* Unchanged: `__launch_bounds__(TY * 16)` on both kernels, same tile select and split rule (target 144 blocks narrow / 72 wide, 1..16 slices), v_dot2_f32_f16 with LDS K slab KT = 32. `acc` is now `at::empty`.[^b307-splitk][^b307-plan] |
| HC injection logits | `rdna_hc_mix_prefill` and decode `rdna_gemv_act` now return a separate contiguous fp16 injection tensor `[M, min(HC, N - R)]` (columns R.. of the down projection) instead of the whole fp16 `dai`. Decode `rdna_gemv_act` only computes the first `act_cols + inj_cols` weight rows. Op schemas changed to return `(Tensor, Tensor)`.[^b307-inj][^b307-glue-api][^b307-ops] |
| Shared expert fused pair (`rdna_fused_glue.cu`) | `rdna_se_gate_up_silu` takes `w_gate` and launches one extra block that computes `gate[m] = sigmoid(w_gate . x[m])` in fp32 once; `rdna_se_down_gated` reads that gate instead of recomputing the K-long dot in every block. The `__shared__ float s_gate[kMaxM]` and its `__syncthreads()` are removed. Gate and up rows now share every x load (`dot_pair`, still `__builtin_amdgcn_fdot2`). `__launch_bounds__(WAVES * 32)` unchanged.[^b307-glue-se][^b307-glue-pair] |
| Shared expert M range | *(historical at `b30757c2`: from `cec69c12` fp16 gate_up with 9 ≤ M ≤ 32 runs `rdna_se_gate_up_tile` by default, see above)* fp16 weights now take M up to `kMaxSeM = 32` through `dispatch_guarded` (MT capacity 16 / 24 / 32, rows `m >= M` skipped wave-uniformly). int8 shadows stay exact MT ≤ 8 (`static_assert(!GUARD)`) *(historical: at `53f15741` int8 shadows also take the guarded path up to M = 32, see the `53f15741` update above)*. Python gate `VLLM_RDNA_SE_DECODE_MAX`, default 32, 0 = off. HC glue stays at `kMaxM = 8` *(historical: at `53f15741` HC with an int8 down shadow goes to M = 16 by default)*.[^b307-glue-se][^b307-sedecode] |
| RDNA2 WNA16 MoE align | With `expert_map` set, `moe_align_block_size` now gets `ignore_invalid_experts=True`, so the align kernel drops other ranks' experts itself instead of a later gather remap. Python call-site change, no kernel source change.[^b307-moealign] |

Occupancy note (hunch, not measured): the split-K workspace adds `splits * M * N * 4` bytes of fp32 traffic per call, and `ascending-z` reduction runs on one block per tile. No VGPR or occupancy figure is given in the commit.

## Update at dest `rdna_extras` @ `b7402893` (checked 2026-10-29)

| Item | State at `b7402893` |
|---|---|
| `qsa_expand_indices_kernel` canonical order | New `canonical_order` argument. When set, the kernel loads the row's selected block IDs (padding = `INT_MAX`) into a static `__shared__ int ordered[512]` (2048 B) and bitonic-sorts them (`width` 2..512, `__syncthreads()` per pass) before expanding; the radix top-k returns an unordered set from atomic append positions, so sorting only the ≤ 512 selected IDs makes identical inputs reach attention in identical reduction order. Invalid blocks now expand to token −1.[^qsa-b740-k] |
| Launch / occupancy | Still 256 threads per block (`kColumnBlock`), grid (rows, column blocks), no `__launch_bounds__`. The 2 KiB `ordered` array is declared at kernel scope, so it is static LDS on every launch of this kernel, sorted or not.[^qsa-b740-k][^qsa-b740-host] |
| Gate | The host requires `1 ≤ block_topk ≤ 512` when `canonical_order` is set; the Python caller sets it when `qsa_use_rdna2()` (the fp16 HIP QSA decode path) is on and `0 < block_topk ≤ 512`.[^qsa-b740-host][^qsa-b740-py] |
| MonoKernel | K2 offload stages and the GDN FP32 norm fix: [../persistent/monokernel-gfx1030-dest.md](../persistent/monokernel-gfx1030-dest.md).[^qsa-b740-cmp] |

## Current state at dest `rdna_extras` @ `1dc3bac4` (checked 2026-10-11)

| Gate | Default at `1dc3bac4` | What it selects |
|---|---|---|
| `VLLM_RDNA_FUSED_HC` | **on** (`"1"`) | `rdna_fused_glue.cu` decode HC mix (M ≤ 8), `__launch_bounds__(WAVES * 32)`.[^q4-tip-envs][^q4-tip-hcpy] |
| `VLLM_RDNA_HC_PREFILL_FUSED` | **2** | New `csrc/rocm/hc_prefill_rdna2.cu` (`rdna_hc_mix_prefill`): split-K HIP down-GEMM + fused silu/up-GEMM/sigmoid/mix for prefill (M > 8). 1 = rocBLAS down + fused kernel; 0 = torch/Triton. Falls back to 0 when the op is not built (gfx1030 only).[^q4-tip-rdnaops][^q4-tip-hcprefill] |
| *(dest `a01f2637`)* HC prefill tile / split | not overridable | The undocumented `VLLM_RDNA_HC_PREFILL_TILE` / `_SPLIT` getenv overrides in `hc_prefill_rdna2.cu` are deleted. Tile is M-based (`M ≤ 64` → 0, `M ≤ 384` → 1, else 2) and the down-GEMM split is the block-count rule clamped to 1..16.[^f-a01f-hcprefill][^c-ddb69e64] |
| `VLLM_RDNA_HC_PREFILL_HIP` | off | Older `hc_rdna2.cu` elementwise prefill kernels (sections below).[^q4-tip-envs] |
| `VLLM_RDNA_QSA_HIP` | off | `qsa_rdna2.cu`.[^q4-tip-envs] |
| `VLLM_RDNA_PLE_CONV_HIP` | off | `ple_short_conv_rdna2.cu`.[^q4-tip-envs] |

`VLLM_ROCM_NO_MIXED_BATCH` is absent at `1dc3bac4` (consistent with the `e3bf3d33` note below). Sections tagged with older tips are history.

Dest: `opengfx1030/vllm-rdna` `rdna_extras` @ **`50120e13`** (2026-09-17; HC capture-safe `_contig` on top of `8960a3bc`). Flash-Next / Qwen4Exp gfx1030 HIP opt-in paths. No tok/s. Occupancy still first.[^c-50120e13][^c-8960a3bc]

CMake gfx1030 `EXT_SRC` includes: `rdna_fused_glue.cu`, `hc_rdna2.cu`, `qsa_rdna2.cu`, `ple_short_conv_rdna2.cu`, `mrope_rdna2.cu` (plus prior list). Unchanged by this tip.[^f-8960a3bc-rdna-fused-glue-cu][^f-8960a3bc-hc-rdna2-cu][^f-8960a3bc-qsa-rdna2-cu][^f-8960a3bc-ple-short-conv-rdna2-cu][^f-8960a3bc-mrope-rdna2-cu]

## Take (silicon)

### T46 `rdna_fused_glue.cu` — fused decode glue (M ≤ 8; shared expert fp16 M ≤ 32 since `b30757c2`)

- Explicit `__builtin_amdgcn_fdot2` on fp16 and int8→half2 weight rows (wave32 lanes stride K).[^f-c6d99ca3-rdna-fused-glue-cu][^f-50120e13-rdna-fused-glue-cu]
- `__launch_bounds__(WAVES * 32)`; *(historical at `59b0f5eb`: tiny `__shared__ float s_gate[kMaxM]` on one kernel; removed at `b30757c2`, the gate is now computed once by an extra block of `rdna_se_gate_up_silu`[^b307-glue-se])*.[^f-c6d99ca3-rdna-fused-glue-cu][^f-50120e13-rdna-fused-glue-cu]
- Gate: `VLLM_RDNA_FUSED_HC` (+ ROCm, fp16 input). **Default on** (`"1"`), already at `c6d99ca3` and still at `1dc3bac4`; the earlier "opt-in, default off" wording here was wrong.[^f-c6d99ca3-envs-py][^q4-tip-envs][^q4-tip-hcpy]
- No WMMA. Real DOT path for Flash-Next decode glue.[^f-c6d99ca3-rdna-fused-glue-cu][^f-50120e13-rdna-fused-glue-cu]

### T47 `hc_rdna2.cu` — HyperConnection prefill glue

- Five elementwise/affine kernels (grouped Gemma RMSNorm, silu scaler, gate mix, combine, combine+norm).[^f-c6d99ca3-hc-rdna2-cu][^f-8960a3bc-hc-rdna2-cu]
- vec8 fp16 (uint4) loads; scalar/half2 FMA only — **no fdot2**.[^f-c6d99ca3-hc-rdna2-cu][^f-8960a3bc-hc-rdna2-cu]
- Opt-in: `VLLM_RDNA_HC_PREFILL_HIP=1` + `on_gfx10x()`. Default off (Triton).[^f-c6d99ca3-envs-py]

#### extras lock 2026-09-16 (tip `8960a3bc`, was `d0d577f1`)

HC HIP chain compute-correct for Flash-Next production shape. Six defects cleared in `csrc/rocm/hc_rdna2.cu` + `vllm/models/qwen4_exp/amd/ops/hc_rdna2.py`. Prior tip `d0d577f1` only added the missing `_custom_ops` wrappers (Python); this tip is the first real HIP fix.[^c-d0d577f1][^f-d0d577f1-hc-rdna2-cu][^f-d0d577f1-hc-rdna2-py]

| Surface | Delta |
|---|---|
| `grouped_gemma_rmsnorm` | Loops bound by runtime `GROUP_DIM`, not `BLOCK` template. Flash-Next needs `GROUP_DIM=2560` (hidden 2560, `hc_count` 4). Host no longer `TORCH_CHECK` rejects `GROUP_DIM > 512`; launches `<512>` as unroll hint only. [^f-8960a3bc-hc-rdna2-cu] |
| `hc_silu` | Same pattern: loop over runtime `DIM`; `DIM > 2048` works. [^f-8960a3bc-hc-rdna2-cu] |
| `hc_combine_norm` | Drop `float local[BLOCK]` sized to group width. Walk `HC_DIM` in `BLOCK`-wide chunks; pass 2 re-reads rounded values from `out` (avoids spill at width 2560). [^f-8960a3bc-hc-rdna2-cu] |
| Weight index (3 sites) | `w_base` is already group-offset. Unshared path must use `w_base[b]`, not `w_base[(W_SHARED ? b : off)]` (was `w[2*base+b]` OOB; fault landed downstream in MoE). Fixed in `combine_norm` + `grouped_gemma_rmsnorm` ×2. [^f-8960a3bc-hc-rdna2-cu] |
| `hc_rdna2.py` | `_contig()` on all five call sites (HIP needs contiguous fp16; callers pass strided `split()` views). Outs: `new_empty` → `new_zeros` (gfx1030 page-commit; EXL3 / GDN / hc_combine freeze class). [^f-8960a3bc-hc-rdna2-py][^f-8960a3bc-hc-rdna2-cu] |

Author parity vs Triton at `N=4, DIM=10240, hc_count=4, HC_DIM=2560, W_SHARED=0`: grouped_gemma_rmsnorm / combine_norm / silu / gate_mix / combine all at fp16 noise. That is the commit author's claim — not a measurement of ours. Do not invent numbers.[^f-8960a3bc-hc-rdna2-cu]

**Leave gate default-off.** With `VLLM_RDNA_HC_PREFILL_HIP=1`, server still faults during PIECEWISE capture in the MoE path (`moe_gemm_q4_kernel_rdna2` or `moe_align_block_size_kernel`, order varies). HC ops correct in isolation; not proven capture-safe in context. See [silicon/hip-craft/graph-capture.md](../../silicon/hip-craft/graph-capture.md).[^f-8960a3bc-moe-q-gemm-rdna2-cu][^f-8960a3bc-envs-py]

Wrappers from `d0d577f1` remain: `hc_{grouped_gemma_rmsnorm,silu,gate_mix,combine,combine_norm}_rdna2` in `_custom_ops.py` matching `torch_bindings.cpp`. Without them the path was inert (`AttributeError`).[^c-d0d577f1][^f-d0d577f1--custom-ops-py][^f-d0d577f1-torch-bindings-cpp][^f-d0d577f1-hc-rdna2-cu]

#### extras lock 2026-09-17 (tip `50120e13`, was `8960a3bc`)

`hc_rdna2.py` `_contig()`: per-call `.contiguous()` allocated a temp whose address was recorded under cudagraph capture and freed before replay (stale reads). Now caches one `torch.empty` buffer per `(shape, dtype, device)` and `copy_` into it. Gate `VLLM_RDNA_HC_PREFILL_HIP` still default-off (path inert in validated serve). Caveat: same-shape live values in one step can clobber; prefer per-call-site persistent buffers later (EXL3 CG-PATH style). No `csrc/rocm/hc_rdna2.cu` / launch_bounds / DOT / CMake change.[^f-50120e13-hc-rdna2-py][^f-50120e13-hc-rdna2-cu][^f-50120e13-envs-py]

#### extras lock 2026-10-06 (tip `c6d99ca3`, was `121af1b4`)

First HIP-side HC fix since `8960a3bc`. Root cause of `VLLM_RDNA_HC_PREFILL_HIP=1` emitting garbage on gfx1030 (author: server reported success while output was a run of `!`). Two independent defects; no math, tile, DOT or LDS change.[^c-8960a3bc][^f-8960a3bc-envs-py]

| Surface | Delta |
|---|---|
| `csrc/rocm/hc_rdna2.cu` launch sites | Every `grouped_gemma_rmsnorm` / `hc_silu` / `hc_gate_mix` / `hc_combine` / `hc_combine_norm` launch was bare `<<<grid, block>>>` = legacy null stream on ROCm, so it did not order against torch's current stream and raced tensors the forward was still writing. Now `<<<grid, block, 0, at::cuda::getCurrentCUDAStream()>>>` + `C10_CUDA_KERNEL_LAUNCH_CHECK()` in all five wrappers. Same class as the QSA stream fix (`60ee765f`, locked at `121af1b4` above) and T44b / wvSplitK. Block sizes unchanged (128; `hc_silu<2048>` 256). [^c-60ee765f][^c-121af1b4][^f-60ee765f-hc-rdna2-cu][^f-60ee765f-skinny-gemms-cu] |
| `hc_rdna2.py` `_contig()` | Cache key is now `(shape, dtype, device, data_ptr)`. Keying on shape alone aliased two distinct same-shaped strided views onto one buffer, so a kernel reading two inputs saw the second tensor twice. This closes the 2026-09-17 caveat above. Each source still gets a stable buffer address across cudagraph capture and replay. [^f-c6d99ca3-hc-rdna2-py] |

Take (Now): no bare `<<<>>>` launch in any extras HIP op; stream + launch check is the contract. Contiguity scratch caches must be keyed per source pointer, not per shape.[^c-c6d99ca3][^c-121af1b4]

Watch / Later (hunch, not measured): none of the five HC kernels carries `__launch_bounds__` (launches are 128 / 256 threads), same note as QSA. Check VGPR in the ISA before any default-on flip.[^c-c6d99ca3][^c-121af1b4]

Leave: author tok/s and the HIP-vs-Triton gap. Gate stays **default-off**: author reports HC HIP now correct but much slower than the Triton baseline. The same tip's scheduler change (`e3bf3d33`, upstream mixed decode+prefill batching restored, `VLLM_ROCM_NO_MIXED_BATCH` removed from `serve_rdna.sh` / `full.env`) is engine-side Python, not silicon — see `engine/`.[^c-e3bf3d33]


### T48 `qsa_rdna2.cu` — QSA decode glue

- `qsa_store_cache_rows` / `qsa_compress_groups` scalar; MQA host wrapper reuses existing `paged_mqa_logits_decode_rdna2` when layout matches.[^f-c6d99ca3-qsa-rdna2-cu]
- Opt-in: `VLLM_RDNA_QSA_HIP=1` + `on_gfx10x()`. Default off.[^f-c6d99ca3-envs-py]

#### extras lock 2026-10-05 (tip `121af1b4`, was `ab5ccf3d`)

QSA HIP path landed on dest (`d19b87ea` v0.30 port, `c5fd67ef` stride fix, merge `a6ab43cf`). Still opt-in, **default off** (author reports it slower than the Triton QSA reference; Triton stays source of truth). Correctness and launch-hygiene lock only — no `__launch_bounds__`, DOT, LDS-tile or CMake gfx1030 change (`qsa_rdna2.cu` was already in `EXT_SRC`).[^c-d19b87ea][^c-c5fd67ef][^c-a6ab43cf][^f-d19b87ea-qsa-rdna2-cu]

| Surface | Delta |
|---|---|
| `qsa_store_cache_rows_kernel` (QSA KV store) | Vectorised `uint4` copy now gated on **both** `stride_rows_dim == elem_bytes` and `stride_cache_dim == elem_bytes`; otherwise stride-aware scalar loop. Root bug: server passes the transposed `canonical_qsa_rope_positions` view (last-dim stride = tokens), and the dense-16 B read walked off the row → page-not-present fault under chunked prefill + MTP + prefix caching. Invalid slot now early-returns the whole CTA. [^f-121af1b4-qsa-rdna2-cu] |
| dtypes | Slots, logical/raw positions, compressed slots, rope ring and `first_positions` are **int64** end to end (were int32). Store kernel handles 2/4/8-byte elems (fp16 rows and int64 rope rows share one kernel). Strides carried as int64 bytes. [^c-121af1b4][^c-ab5ccf3d] |
| Cache rank | Cache/compressor-state/rope are 4-D `[blocks, PAGE, 1, W]`; host reads `stride(3)` for the width dim (was `stride(2)`). `raw_keys`/`pooled` keep the head=1 dim (`stride(2)`), no `squeeze().contiguous()` copy in the dispatcher. [^c-121af1b4][^c-ab5ccf3d] |
| Launch hygiene | Both kernels launch on `getCurrentCUDAStream()` (were on the legacy default stream) + `C10_CUDA_KERNEL_LAUNCH_CHECK()`. Same class as the T44b / wvSplitK stream fixes: a HIP op off the torch stream is a capture/order bug, not a perf knob. [^f-121af1b4-skinny-gemms-cu] |
| `qsa_compress_groups` | Row count clamped to the shortest metadata buffer (warns once per call via host `printf`). Fallback "neither raw nor ring" first-position now writes 0 (matches Triton) instead of `first_position`. [^f-121af1b4-qsa-rdna2-cu] |
| Op schema | Scalar ints (`page_size`, `width`, `compress_ratio`, `compressor_state_size`, `head_dim`, `max_model_len`) now passed as CPU int64 Tensors and read with `.item()` host-side. CPU tensor ⇒ no D2H sync, but a per-call host alloc. [^c-121af1b4][^c-ab5ccf3d] |
| Debug | `VLLM_QSA_RDNA2_DEBUG` adds host prints and an in-kernel `printf` branch in `qsa_compress_groups_kernel` (runtime `DEBUG` int). Python debug path calls `torch.cuda.synchronize()` — never on in serve or under capture. [^f-121af1b4-qsa-rdna2-cu] |

Take (Now): stride-dense gate before any `uint4` vector copy on a view we do not own; int64 slot/position contract for QSA; current-stream launch + launch check on every new HIP op.[^c-121af1b4][^c-ab5ccf3d]

Watch / Later (hunches, not measured): neither QSA kernel has `__launch_bounds__` (launches are 256 and 128 threads), so the compiler budgets registers for 1024-thread blocks; and the device `printf` compiled into `qsa_compress_groups_kernel` costs code size / registers even when `DEBUG=0`. Check VGPR/scratch in the ISA before any default-on flip. Not an occupancy-first item — FA prefill leftover still leads.[^f-121af1b4-qsa-rdna2-cu]

Leave: author tok/s and the HIP-vs-Triton gap figures. The same tip's adaptive prefill scheduler (`vllm/v1/core/sched/dynamic_prefill.py`, opt-in `VLLM_RDNA_DYNAMIC_PREFILL=1`) is engine-side Python, not silicon — see `engine/`.[^f-121af1b4-dynamic-prefill-py]

### T49 `ple_short_conv_rdna2.cu` — dilated PLE short-conv

- Depthwise dilated conv1d decode+prefill; per-channel threads; `history_buf[64]` in regs; scalar FMA + silu.[^f-c6d99ca3-ple-short-conv-rdna2-cu][^f-50120e13-ple-short-conv-rdna2-cu]
- Opt-in: `VLLM_RDNA_PLE_CONV_HIP=1` + `on_gfx10x()`. Default off (F.conv1d).[^f-121af1b4-envs-py]

### `mrope_forward_rdna2` build fixes

- Already room-locked Take (Qwen M-RoPE bind). Tip adds CUDAGuard include + host wrapper at global scope so `torch_bindings` resolves. Still one CTA/token, scalar, no fdot2.[^f-50120e13-mrope-rdna2-cu]

## Leave

- Defaults at `1dc3bac4`: `VLLM_RDNA_FUSED_HC` is **on** (fused decode glue). `VLLM_RDNA_HC_PREFILL_HIP`, `VLLM_RDNA_QSA_HIP`, `VLLM_RDNA_PLE_CONV_HIP` are opt-in (default off). Do not treat the last three as on.[^q4-tip-envs]
- Do not flip `VLLM_RDNA_HC_PREFILL_HIP=1` on serve until MoE PIECEWISE capture fault is resolved (HC alone is not enough).[^f-c6d99ca3-envs-py]
- No transplant of HC/PLE onto GLM KDA / norm-after-gate (same split as gated_rms_norm / causal_conv).[^f-c6d99ca3-layernorm-cu]
- No WMMA/FP8 objects; gfx1030 stays fdot2 / EXL3.[^c-50120e13][^f-50120e13-CMakeLists-txt]
- No `__launch_bounds__` / DOT / LDS-tile / KV-quant / CMake gfx1030 list change in `8960a3bc` or `50120e13` (HC lock is Python dispatcher only).[^c-8960a3bc][^c-50120e13]
- Do not flip `VLLM_RDNA_HC_PREFILL_HIP=1` on serve on perf grounds even after `c6d99ca3` fixed its stream race + `_contig` aliasing (correct, still slower than Triton). No `__launch_bounds__` / DOT / LDS-tile / KV-quant / CMake change in `c6d99ca3`.[^c-c6d99ca3][^f-c6d99ca3-envs-py]
- Do not flip `VLLM_RDNA_QSA_HIP=1` on serve: `121af1b4` fixes the store fault but the path is still default-off (Triton QSA is the reference). No `__launch_bounds__` / DOT / LDS-tile / CMake change in `121af1b4`.[^c-121af1b4][^f-121af1b4-envs-py]

## Occupancy

FA prefill leftover still first (`__launch_bounds__(*, 1)`). ticket-26 EXL3 `-cb 3inst` unchanged at this tip (production since moved to `mul1` (Blivion decision 2026-10-12, unsourced upstream)).[^c-50120e13][^f-50120e13-CMakeLists-txt]

## Sources

[^3c27-cmp]: compare `e1ebb1f3...3c270858`: https://github.com/opengfx1030/vllm-rdna/compare/e1ebb1f3fa6bebe8822036b12f03da6220b611a6...3c2708585cf78dca851867d38140a4a28faa7a4c
[^3c27-b80f]: commit [`b80f0dde`](https://github.com/opengfx1030/vllm-rdna/commit/b80f0dde0c2d60ff7443585bb7ce23b1c52c45be) "qsa: default the pipelined kernel on; prefill lever table", in dest `rdna_extras` @ `3c2708585cf78dca851867d38140a4a28faa7a4c`
[^3c27-b886]: commit [`b8863048`](https://github.com/opengfx1030/vllm-rdna/commit/b88630488c7aa07ee21945f098d52d0ca6672692) "flashnext-mtp2: set W4A8 MoE on", in dest `rdna_extras` @ `3c2708585cf78dca851867d38140a4a28faa7a4c`
[^3c27-qsa-gate]: the `pipe_ok` gate @ `3c270858`: https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/csrc/rocm/qsa_rdna2.cu#L1907-L1925
[^3c27-tune-qsa]: `VLLM_RDNA_QSA_PIPE` row (default 1) in `docs/rdna2/tuning.md` @ `3c270858`: https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/docs/rdna2/tuning.md#L413
[^3c27-recipe]: `VLLM_RDNA2_W4A8_SDOT4=1` in `tools/rdna/recipes/flashnext-mtp2.env` @ `3c270858`: https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/tools/rdna/recipes/flashnext-mtp2.env#L44-L49
[^3c27-tune-w4a8]: `VLLM_RDNA2_W4A8_SDOT4` row in `docs/rdna2/tuning.md` @ `3c270858`: https://github.com/opengfx1030/vllm-rdna/blob/3c2708585cf78dca851867d38140a4a28faa7a4c/docs/rdna2/tuning.md#L370
[^c-50120e13]: opengfx1030/vllm-rdna commit [`50120e13`](https://github.com/opengfx1030/vllm-rdna/commit/50120e13b46895fc5d074e88fc493f1eef69da9f) (2026-09-17) — "fix(rocm,hc): make the HC HIP dispatcher's _contig() capture-safe".
[^c-8960a3bc]: opengfx1030/vllm-rdna commit [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/commit/8960a3bcbb175e8e74efd2f6c6b37b597972debc) (2026-09-16) — "fix(rocm): make the Qwen4Exp HC HIP chain compute correctly".
[^f-8960a3bc-rdna-fused-glue-cu]: opengfx1030/vllm-rdna `csrc/rocm/rdna_fused_glue.cu` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/rdna_fused_glue.cu).
[^f-8960a3bc-hc-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/hc_rdna2.cu` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/hc_rdna2.cu).
[^f-8960a3bc-qsa-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/qsa_rdna2.cu` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/qsa_rdna2.cu).
[^f-8960a3bc-ple-short-conv-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/ple_short_conv_rdna2.cu` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/ple_short_conv_rdna2.cu).
[^f-8960a3bc-mrope-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/mrope_rdna2.cu` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/mrope_rdna2.cu).
[^f-c6d99ca3-rdna-fused-glue-cu]: opengfx1030/vllm-rdna `csrc/rocm/rdna_fused_glue.cu` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/rdna_fused_glue.cu).
[^f-50120e13-rdna-fused-glue-cu]: opengfx1030/vllm-rdna `csrc/rocm/rdna_fused_glue.cu` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/rdna_fused_glue.cu).
[^f-c6d99ca3-envs-py]: opengfx1030/vllm-rdna `vllm/envs.py` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/vllm/envs.py).
[^f-c6d99ca3-hc-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/hc_rdna2.cu` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/hc_rdna2.cu).
[^c-d0d577f1]: opengfx1030/vllm-rdna commit [`d0d577f1`](https://github.com/opengfx1030/vllm-rdna/commit/d0d577f1907c45df4243c210a34d254fba626ef4) (2026-09-16) — "fix(rocm): add the 10 missing Qwen4Exp _custom_ops wrappers".
[^f-d0d577f1-hc-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/hc_rdna2.cu` @ [`d0d577f1`](https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/csrc/rocm/hc_rdna2.cu).
[^f-d0d577f1-hc-rdna2-py]: opengfx1030/vllm-rdna `vllm/models/qwen4_exp/amd/ops/hc_rdna2.py` @ [`d0d577f1`](https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py).
[^f-8960a3bc-hc-rdna2-py]: opengfx1030/vllm-rdna `vllm/models/qwen4_exp/amd/ops/hc_rdna2.py` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py).
[^f-8960a3bc-moe-q-gemm-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/moe_q_gemm_rdna2.cu` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/csrc/rocm/moe_q_gemm_rdna2.cu).
[^f-8960a3bc-envs-py]: opengfx1030/vllm-rdna `vllm/envs.py` @ [`8960a3bc`](https://github.com/opengfx1030/vllm-rdna/blob/8960a3bcbb175e8e74efd2f6c6b37b597972debc/vllm/envs.py).
[^f-d0d577f1--custom-ops-py]: opengfx1030/vllm-rdna `vllm/_custom_ops.py` @ [`d0d577f1`](https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/vllm/_custom_ops.py).
[^f-d0d577f1-torch-bindings-cpp]: opengfx1030/vllm-rdna `csrc/rocm/torch_bindings.cpp` @ [`d0d577f1`](https://github.com/opengfx1030/vllm-rdna/blob/d0d577f1907c45df4243c210a34d254fba626ef4/csrc/rocm/torch_bindings.cpp).
[^f-50120e13-hc-rdna2-py]: opengfx1030/vllm-rdna `vllm/models/qwen4_exp/amd/ops/hc_rdna2.py` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py).
[^f-50120e13-hc-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/hc_rdna2.cu` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/hc_rdna2.cu).
[^f-50120e13-envs-py]: opengfx1030/vllm-rdna `vllm/envs.py` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/vllm/envs.py).
[^c-60ee765f]: opengfx1030/vllm-rdna commit [`60ee765f`](https://github.com/opengfx1030/vllm-rdna/commit/60ee765f3848730fc08dc929575af85fbde8515d) (2026-09-21) — "fix(rdna2): launch QSA kernels on the current stream — prefix-cache prefill faults".
[^c-121af1b4]: opengfx1030/vllm-rdna commit [`121af1b4`](https://github.com/opengfx1030/vllm-rdna/commit/121af1b4786feb60748afe2fd73c2a49d459dc8b) (2026-10-04) — "Merge remote-tracking branch 'pr/36-head' into rdna_extras".
[^f-60ee765f-hc-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/hc_rdna2.cu` @ [`60ee765f`](https://github.com/opengfx1030/vllm-rdna/blob/60ee765f3848730fc08dc929575af85fbde8515d/csrc/rocm/hc_rdna2.cu).
[^f-60ee765f-skinny-gemms-cu]: opengfx1030/vllm-rdna `csrc/rocm/skinny_gemms.cu` @ [`60ee765f`](https://github.com/opengfx1030/vllm-rdna/blob/60ee765f3848730fc08dc929575af85fbde8515d/csrc/rocm/skinny_gemms.cu).
[^f-c6d99ca3-hc-rdna2-py]: opengfx1030/vllm-rdna `vllm/models/qwen4_exp/amd/ops/hc_rdna2.py` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/vllm/models/qwen4_exp/amd/ops/hc_rdna2.py).
[^c-c6d99ca3]: opengfx1030/vllm-rdna commit [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/commit/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af) (2026-10-06) — "fix(rdna2): HC HIP stream correctness + MoE prefill tile".
[^c-e3bf3d33]: opengfx1030/vllm-rdna commit [`e3bf3d33`](https://github.com/opengfx1030/vllm-rdna/commit/e3bf3d338fb5cf51322a1d659808bf6c9f649cf3) (2026-10-05) — "feat(sched): restore upstream mixed decode+prefill batching".
[^f-c6d99ca3-qsa-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/qsa_rdna2.cu` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/qsa_rdna2.cu).
[^c-d19b87ea]: opengfx1030/vllm-rdna commit [`d19b87ea`](https://github.com/opengfx1030/vllm-rdna/commit/d19b87ea6c43dbb254d089a64affaf5e465de6fa) (2026-10-02) — "port: QSA RDNA2 HIP decode path (v0.30 fix files onto rdna_extras)".
[^c-c5fd67ef]: opengfx1030/vllm-rdna commit [`c5fd67ef`](https://github.com/opengfx1030/vllm-rdna/commit/c5fd67ef63b1d25f14c2acdf469bd25bd66aed2a) (2026-10-02) — "fix(rdna2): respect row/cache width strides in qsa_store_cache_rows_kernel".
[^c-a6ab43cf]: opengfx1030/vllm-rdna commit [`a6ab43cf`](https://github.com/opengfx1030/vllm-rdna/commit/a6ab43cf9661935e05f2a601b8fc1336d6c42491) (2026-10-02) — "merge(rdna2): land opt-in QSA RDNA2 HIP path (v0.30 port + stride fix; default off)".
[^f-d19b87ea-qsa-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/qsa_rdna2.cu` @ [`d19b87ea`](https://github.com/opengfx1030/vllm-rdna/blob/d19b87ea6c43dbb254d089a64affaf5e465de6fa/csrc/rocm/qsa_rdna2.cu).
[^f-121af1b4-qsa-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/qsa_rdna2.cu` @ [`121af1b4`](https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/csrc/rocm/qsa_rdna2.cu).
[^c-ab5ccf3d]: opengfx1030/vllm-rdna commit [`ab5ccf3d`](https://github.com/opengfx1030/vllm-rdna/commit/ab5ccf3d9f3445679169f2a9e6152bd777d20413) (2026-10-02) — "docs(rdna): sweep not-FA/not-HIP gaps — verdicts + PR#33 recovery".
[^f-121af1b4-skinny-gemms-cu]: opengfx1030/vllm-rdna `csrc/rocm/skinny_gemms.cu` @ [`121af1b4`](https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/csrc/rocm/skinny_gemms.cu).
[^f-121af1b4-dynamic-prefill-py]: opengfx1030/vllm-rdna `vllm/v1/core/sched/dynamic_prefill.py` @ [`121af1b4`](https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/vllm/v1/core/sched/dynamic_prefill.py).
[^f-c6d99ca3-ple-short-conv-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/ple_short_conv_rdna2.cu` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/ple_short_conv_rdna2.cu).
[^f-50120e13-ple-short-conv-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/ple_short_conv_rdna2.cu` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/ple_short_conv_rdna2.cu).
[^f-121af1b4-envs-py]: opengfx1030/vllm-rdna `vllm/envs.py` @ [`121af1b4`](https://github.com/opengfx1030/vllm-rdna/blob/121af1b4786feb60748afe2fd73c2a49d459dc8b/vllm/envs.py).
[^f-50120e13-mrope-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/mrope_rdna2.cu` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/csrc/rocm/mrope_rdna2.cu).
[^f-c6d99ca3-layernorm-cu]: opengfx1030/vllm-rdna `csrc/rocm/layernorm.cu` @ [`c6d99ca3`](https://github.com/opengfx1030/vllm-rdna/blob/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af/csrc/rocm/layernorm.cu).
[^f-50120e13-CMakeLists-txt]: opengfx1030/vllm-rdna `CMakeLists.txt` @ [`50120e13`](https://github.com/opengfx1030/vllm-rdna/blob/50120e13b46895fc5d074e88fc493f1eef69da9f/CMakeLists.txt).
[^q4-tip-envs]: `vllm/envs.py` L2191-L2197 (`VLLM_RDNA_FUSED_HC` default "1", `HC_PREFILL_HIP` / `QSA_HIP` / `PLE_CONV_HIP` default "0"), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/envs.py#L2191-L2197
[^q4-tip-hcpy]: `_rdna_fused_ok()` in `vllm/models/qwen4_exp/amd/hyperconnection.py` L66-L72, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/models/qwen4_exp/amd/hyperconnection.py#L66-L72
[^q4-tip-rdnaops]: `_HC_PREFILL_FUSED` modes in `vllm/model_executor/layers/rdna_ops.py` L118-L125, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/model_executor/layers/rdna_ops.py#L118-L125
[^q4-tip-hcprefill]: `csrc/rocm/hc_prefill_rdna2.cu` (header L1-L20; kernels L66, L250 `__launch_bounds__(TY * 16)`) and binding `rdna_hc_mix_prefill` at `csrc/rocm/torch_bindings.cpp` L85-L87, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/hc_prefill_rdna2.cu ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/torch_bindings.cpp#L85-L87
[^c-ddb69e64]: opengfx1030/vllm-rdna commit `ddb69e64` "cleanup(rocm): drop W4A16 prefill experiment hooks" (PR #104). https://github.com/opengfx1030/vllm-rdna/commit/ddb69e64f4941085dc2fb76bacd86096511c8fdf
[^f-a01f-hcprefill]: `csrc/rocm/hc_prefill_rdna2.cu` `dispatch_up_mix` tile select L380 and `launch_down` split L402-L403, dest at a01f2637. https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/csrc/rocm/hc_prefill_rdna2.cu#L376-L404
[^qsa-b740-k]: [qsa_rdna2.cu:703–750, 783–790](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/qsa_rdna2.cu#L703-L750) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^qsa-b740-host]: [qsa_rdna2.cu:860–884](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/qsa_rdna2.cu#L860-L884) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^qsa-b740-py]: [ops/qsa.py:930–940](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/models/qwen4_exp/amd/ops/qsa.py#L930-L940) and [ops/qsa_rdna2.py:52–66](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/models/qwen4_exp/amd/ops/qsa_rdna2.py#L52-L66) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^qsa-b740-cmp]: Compare [`8015ea48...b7402893`](https://github.com/opengfx1030/vllm-rdna/compare/8015ea485b7f6c0298d8f98ce6e824ce1c444c45...b74028935393d1e21f73f80f65f506c9ea4639af); `qsa_rdna2.cu` +45/−6 lines, from commit [`2436df23`](https://github.com/opengfx1030/vllm-rdna/commit/2436df23358ef8b9397076c0663707ec3dce69bf).

[^cec6-cmp]: opengfx1030/vllm-rdna compare `5bda4c24...cec69c12`: https://github.com/opengfx1030/vllm-rdna/compare/5bda4c245024508f8e9ce59c43c5387c98b61228...cec69c12c80d1fdcd3fd9d7938809abf056d9b52
[^cec6-c]: opengfx1030/vllm-rdna commit [`27e5fa40`](https://github.com/opengfx1030/vllm-rdna/commit/27e5fa40da6338dd2344927c97b3dad63990bf1f) "rdna: shared-expert gate_up tile and one-kernel Gemma norm (batch 4)"; tip [`cec69c12`](https://github.com/opengfx1030/vllm-rdna/commit/cec69c12c80d1fdcd3fd9d7938809abf056d9b52).
[^cec6-kern]: `SeArgs` and `gemm_tn_splitk_k<OutT, TY, TM, NC, kSE>` with the kSE B-row mapping @ `cec69c12`: https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/csrc/rocm/hc_prefill_rdna2.cu#L289-L363
[^cec6-epi]: one-slice bypass, slice sum and kSE epilogue @ `cec69c12`: https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/csrc/rocm/hc_prefill_rdna2.cu#L421-L512
[^cec6-op]: `kSeTarget`, `se_gate_up_gemm` and `rdna_se_gate_up_tile` @ `cec69c12`: https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/csrc/rocm/hc_prefill_rdna2.cu#L673-L691 ; https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/csrc/rocm/hc_prefill_rdna2.cu#L821-L856
[^cec6-bind]: op schema @ `cec69c12`: https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/csrc/rocm/torch_bindings.cpp#L114-L119
[^cec6-route]: `_SE_TILE_MIN` and the routing branch in `_rdna_shared_expert` @ `cec69c12`: https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/vllm/model_executor/layers/rdna_ops.py#L32-L35 ; https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/vllm/model_executor/layers/rdna_ops.py#L238-L247
[^cec6-tune]: `VLLM_RDNA_SE_TILE_MIN` row in `docs/rdna2/tuning.md` @ `cec69c12`: https://github.com/opengfx1030/vllm-rdna/blob/cec69c12c80d1fdcd3fd9d7938809abf056d9b52/docs/rdna2/tuning.md#L386
[^5bda-cmp]: opengfx1030/vllm-rdna compare `13fbe2f9...5bda4c24`: https://github.com/opengfx1030/vllm-rdna/compare/13fbe2f9160027e71ab6c915ecbcb95d42373a2e...5bda4c245024508f8e9ce59c43c5387c98b61228
[^5bda-c]: opengfx1030/vllm-rdna commit [`5bda4c24`](https://github.com/opengfx1030/vllm-rdna/commit/5bda4c245024508f8e9ce59c43c5387c98b61228) "rdna: MTP verify glue batch 3 - HC decode tile retune, rdna_gemm_smallm".
[^5bda-hdr]: `csrc/rocm/hc_prefill_rdna2.cu` header @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu#L21-L42
[^5bda-kern]: `store_out` / `store4` and `gemm_tn_splitk_k` @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu#L264-L302
[^5bda-plan]: `DownPlan` / `plan_down` and the M-bucket dispatch in `rdna_hc_mix_prefill` @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu#L491-L515 ; https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu#L684-L698
[^5bda-down]: `down_gemm` @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu#L590-L610
[^5bda-smallm]: `rdna_gemm_smallm` @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/hc_prefill_rdna2.cu#L706-L737
[^5bda-bind]: op schema @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/csrc/rocm/torch_bindings.cpp#L112-L113
[^5bda-route]: `_RDNA_SMALLM_MAX_BYTES` and the routing branch in `rocm_unquantized_gemm_impl` @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/vllm/model_executor/layers/utils.py#L26-L31 ; https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/vllm/model_executor/layers/utils.py#L379-L400
[^5bda-env]: `flashnext-mtp2` recipe @ `5bda4c24`: https://github.com/opengfx1030/vllm-rdna/blob/5bda4c245024508f8e9ce59c43c5387c98b61228/tools/rdna/recipes/flashnext-mtp2.env#L38-L59
[^5bda-hwq]: opengfx1030/vllm-rdna commit [`bbe36aab`](https://github.com/opengfx1030/vllm-rdna/commit/bbe36aab973a41b56b9e70ab45a5d647c0bcee86) "perf(rdna2): flashnext-mtp2 GPU_MAX_HW_QUEUES 4 -> 2".
[^b307-cmp]: opengfx1030/vllm-rdna compare `59b0f5eb...b30757c2`: https://github.com/opengfx1030/vllm-rdna/compare/59b0f5eb227998194c5ac8ca7bebf555f1e8ae32...b30757c257c25c737d671179025bbc5c2ec1ee50
[^b307-c]: opengfx1030/vllm-rdna commit [`b30757c2`](https://github.com/opengfx1030/vllm-rdna/commit/b30757c257c25c737d671179025bbc5c2ec1ee50) "rdna: MTP verify glue batch 1 - HC split-K without fill, injection from the op, shared expert fused to M<=32, MoE align without gather".
[^b307-splitk]: `csrc/rocm/hc_prefill_rdna2.cu` header and `gemm_tn_splitk_k` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu#L21-L42 ; https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu#L248-L434
[^b307-tickets]: `hc_tickets()` and pool constants @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu#L492-L564
[^b307-plan]: `plan_down` / `rdna_hc_mix_prefill` launch @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu#L467-L490 ; https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu#L611-L673
[^b307-inj]: `n_inj` / injection output in `rdna_hc_mix_prefill` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/hc_prefill_rdna2.cu#L611-L673 ; `_hc_inj_cols` in `vllm/model_executor/layers/rdna_ops.py`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/vllm/model_executor/layers/rdna_ops.py#L65-L122
[^b307-glue-api]: `rdna_gemv_act` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L216-L245 ; https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L553-L585
[^b307-ops]: op schemas in `csrc/rocm/torch_bindings.cpp` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/torch_bindings.cpp
[^b307-glue-se]: shared-expert kernels and hosts in `csrc/rocm/rdna_fused_glue.cu` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L283-L364 ; https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L616-L685
[^b307-glue-pair]: `RowF16::dot_pair` (`__builtin_amdgcn_fdot2`) and `kMaxSeM` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L37-L38 ; https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L83-L130
[^b307-sedecode]: `dispatch_guarded` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/csrc/rocm/rdna_fused_glue.cu#L439-L466 ; `_SE_DECODE_MAX` in `rdna_ops.py`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/vllm/model_executor/layers/rdna_ops.py#L31 ; https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/vllm/model_executor/layers/rdna_ops.py#L225
[^b307-moealign]: `_rdna2_fused_moe` routing in `compressed_tensors_moe_wna16_rdna2.py` @ `b30757c2`: https://github.com/opengfx1030/vllm-rdna/blob/b30757c257c25c737d671179025bbc5c2ec1ee50/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py#L353-L365

[^e1eb-cmp]: opengfx1030/vllm-rdna compare `cec69c12...e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/compare/cec69c12c80d1fdcd3fd9d7938809abf056d9b52...e1ebb1f3fa6bebe8822036b12f03da6220b611a6 ; tip [`e1ebb1f3`](https://github.com/opengfx1030/vllm-rdna/commit/e1ebb1f3fa6bebe8822036b12f03da6220b611a6)
[^e1eb-815b]: commit [`815b1602`](https://github.com/opengfx1030/vllm-rdna/commit/815b16022c38d4a73bd7a891be43d6d2a41b2814) "rdna: one-launch MoE routing, shared-expert down tile, GDN row slices"
[^e1eb-e1df]: commit [`e1dfda66`](https://github.com/opengfx1030/vllm-rdna/commit/e1dfda667370f4532498ff13f9158d57eb7f0547) "feat(rdna2): prefill knobs, opt-in pipelined QSA and MoE routing capture"
[^e1eb-sedn]: `rdna_se_down_tile` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu#L886-L924
[^e1eb-rowscale]: `SeArgs::row_scale`, the epilogue multiply and the single-slice check @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu#L294-L300 ; https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu#L430-L436 ; https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu#L676-L686
[^e1eb-bind]: op schemas @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/torch_bindings.cpp#L120-L132
[^e1eb-seroute]: `_SE_DOWN_TILE` and the routing branch in `_rdna_shared_expert` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/vllm/model_executor/layers/rdna_ops.py#L36-L38 ; https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/vllm/model_executor/layers/rdna_ops.py#L244-L256
[^e1eb-tune-se]: `VLLM_RDNA_SE_DOWN_TILE` row in `docs/rdna2/tuning.md` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/docs/rdna2/tuning.md#L408
[^e1eb-route-k]: `RouteArgs` and `moe_route_zero_k` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/rdna_fused_glue.cu#L556-L681
[^e1eb-route-host]: `rdna_moe_route_zero` host checks and launch @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/rdna_fused_glue.cu#L823-L896
[^e1eb-route-py]: `_ROUTE_ZERO` gate and call in `compressed_tensors_moe_wna16_rdna2.py` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py#L53-L56 ; https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py#L390-L416
[^e1eb-tune-route]: `VLLM_RDNA_MOE_ROUTE_HIP` row in `docs/rdna2/tuning.md` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/docs/rdna2/tuning.md#L407
[^e1eb-hcenv]: `hc_env_int` and the M ≥ 256 down plan @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu#L552-L562 ; https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/hc_prefill_rdna2.cu#L798-L807
[^e1eb-qsa-k]: `QSA_PIPE_*` constants and `qsa_sparse_paged_gqa_pipe_kernel` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/qsa_rdna2.cu#L1362-L1669 ; `QSA_MAX_GROUP`, `QSA_LDS_DIM_256`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/qsa_rdna2.cu#L940-L948
[^e1eb-qsa-host]: `qsa_env_int`, `qsa_pipe_pick_splits`, the `pipe_ok` gate and `QSA_PIPE_LAUNCH` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/qsa_rdna2.cu#L1748-L1790 ; https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/qsa_rdna2.cu#L1876-L2020
[^e1eb-tune-qsa]: `VLLM_RDNA_QSA_BLOCK_N` / `VLLM_RDNA_QSA_PIPE` rows in `docs/rdna2/tuning.md` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/docs/rdna2/tuning.md#L412-L413
[^3e2e-tmpl]: `RouteArgsStats`, `template <bool kStats> moe_route_zero_k`, zero stride @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu#L769-L790
[^3e2e-launch]: `moe_route_zero_k<true>` / `<false>` launches @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu#L1094-L1104
[^3e2e-cta]: `eplb_stats_cta` @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu#L641-L759
[^3e2e-const]: `kEplbWords` / `kEplbMaxRanks` / `kEplbMaxBands` and `StatsArgs` @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu#L615-L628
[^3e2e-k]: `eplb_stats_k` and `rdna_eplb_stats` host launch @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu#L761-L767 and https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/csrc/rocm/rdna_fused_glue.cu#L1212-L1228
[^3e2e-docs]: `VLLM_RDNA_EPLB_STATS_DIR` row, `docs/rdna2/tuning.md` @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/docs/rdna2/tuning.md#L418
[^3e2e-py]: `_rdna2_fused_moe` route selection @ `34e2ebc5`: https://github.com/opengfx1030/vllm-rdna/blob/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py
[^3e2e-cmp]: compare `7f939b76`...`34e2ebc5` (PR #176, merge commit [`34e2ebc5`](https://github.com/opengfx1030/vllm-rdna/commit/34e2ebc52ade9dd314aa77f65fdcc792f133cb8c)): https://github.com/opengfx1030/vllm-rdna/compare/7f939b76d9acd0741122a642798cb488bfb64c09...34e2ebc52ade9dd314aa77f65fdcc792f133cb8c
[^t8d-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`8d141bdc`](https://github.com/opengfx1030/vllm-rdna/commit/8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (merge of #229, committed 2026-11-27 08:45 Europe/Paris); range [`93c59de2...8d141bdc`](https://github.com/opengfx1030/vllm-rdna/compare/93c59de2b50ccea1b26f299e2ac5713861ffb2e3...8d141bdc80b3124315a4a1e52ab4485cb6974f5e) (read 2026-11-27 ~09:50 Paris).
[^t8d-c221]: commits [`9a706f6a`](https://github.com/opengfx1030/vllm-rdna/commit/9a706f6a48120f00a3a80df731834fb900c0ca64) and [`cda6ef6e`](https://github.com/opengfx1030/vllm-rdna/commit/cda6ef6e5ec8fc38424ef512dd288a0565af8414) (PR #221).
[^t8d-c225]: commit [`33ae1ac8`](https://github.com/opengfx1030/vllm-rdna/commit/33ae1ac8b2cb7134f152285bc056a9a930e734b7) "fix(rdna2): restore PP=3 Qwen4Exp MTP serving after v0.34 rebase" (files: `vllm/models/qwen4_exp/amd/mtp.py`, `vllm/v1/worker/gpu/spec_decode/eagle/utils.py`, one test).
[^t8d-pr221]: PR #221 body, <https://github.com/opengfx1030/vllm-rdna/pull/221> (read 2026-11-27): ISA line from `llvm-readobj --notes` on a `cda6ef6e5e` build, ROCm 10.0 (`/opt/rocm/core-10.0`): "`qsa_sparse_paged_gqa_pipe_kernel<4/6/8>` (group=4 spills reduced `35v -> 32v`, group=6/8 `-3 VGPR`)"; MoE prefill "relL2 = 0.000618". Author-reported.
[^t8d-q-soff]: `s_off` LDS and the `>> 3` store: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu#LL1445, https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu#LL1484-L1491
[^t8d-q-load]: 64-bit base on load: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu#LL1505-L1520
[^t8d-q-gate]: `pipe_ok` @ `8d141bdc`: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu#LL1917-L1930
[^t8d-q-gate-old]: `pipe_ok` @ `93c59de2` (historical): https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/csrc/rocm/qsa_rdna2.cu#L1917-L1923
[^t8d-q-lb]: `QSA_MAX_GROUP` / `QSA_MAX_THREADS` and the pipe kernel's launch bounds: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu#LL940-L941, https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/csrc/rocm/qsa_rdna2.cu#LL1398-L1400
[^t8d-recipe]: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/tools/rdna/recipes/flashnext-w8a8-mtp2.env
[^t8d-cmake]: `CMakeLists.txt` @ `8d141bdc`: https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/CMakeLists.txt#LL1780-L1815, https://github.com/opengfx1030/vllm-rdna/blob/8d141bdc80b3124315a4a1e52ab4485cb6974f5e/CMakeLists.txt#LL1883-L1894
[^t53-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`53f15741`](https://github.com/opengfx1030/vllm-rdna/commit/53f157410b1ef2768ec59d74ac83a0ff4456b9cf), "Merge pull request #227 from wsantos/perf/rdna2-hip-decode", committed 2026-11-27 16:59 Europe/Paris; range [`71299d56...53f15741`](https://github.com/opengfx1030/vllm-rdna/compare/71299d56b2526dc4df8c74d261d0c57c39865dd2...53f157410b1ef2768ec59d74ac83a0ff4456b9cf) (7 commits: `bbdf2415`, `dc0b4d03`, `bb7adb0e`, `f6ef3eee`, `1155c85e`, `8f36c75d`, merge). Read 2026-11-27 ~17:50 Paris.
[^t53-cc]: VGPR counts compiled on the box with **Debian hipcc 5.7.1 (clang 17.0.6)**, `--offload-arch=gfx1030 -O3`, `-Rpass-analysis=kernel-resource-usage`, kernels extracted standalone from the files at `53f15741` (and `71299d56` for the before column), 8-wave instances. This is **not** the dest ROCm 7.14 compiler; 7.14 was not available on the box. Treat the counts as indicative and re-check on 7.14.
[^t53-glue-guard]: `RowI8::dot` guarded row skip @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L148-L198
[^t53-glue-pair]: `RowI8::dot_pair` shared-x path @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L199-L271
[^t53-glue-hc]: `hc_up_gate_mix_k` (lane-0 sigmoid / `xn`) and `gemv_act_k` @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L291-L364
[^t53-glue-pick]: `pick_waves` and the launch helpers @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L450-L481
[^t53-glue-disp]: `kMaxM` / `kMaxSeM` and `dispatch_guarded(M, wv, i8, f)` @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L46-L47 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L523-L556
[^t53-glue-chk]: host checks `M <= kMaxSeM` @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L972 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L1011 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L1046 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/rdna_fused_glue.cu#L1080
[^t53-glue-old]: `static_assert(!GUARD, "int8 weights: exact MT <= 8 only")` and the two-`dot()` `dot_pair` @ `71299d56`: https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/csrc/rocm/rdna_fused_glue.cu#L152 ; https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/csrc/rocm/rdna_fused_glue.cu#L199-L206
[^t53-ops]: `_DECODE_I8_MAX` / `_HC_I8_MAX` and their use in `_rdna_dense_gemm`, `_rdna_hc_mix`, `_rdna_shared_expert` @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/vllm/model_executor/layers/rdna_ops.py#L28-L32 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/vllm/model_executor/layers/rdna_ops.py#L87-L111 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/vllm/model_executor/layers/rdna_ops.py#L144 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/vllm/model_executor/layers/rdna_ops.py#L337
[^t53-ops-old]: `n <= _DECODE_MAX` gates @ `71299d56`: https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/vllm/model_executor/layers/rdna_ops.py#L91 ; https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/vllm/model_executor/layers/rdna_ops.py#L140
[^t53-tune]: `VLLM_RDNA_DECODE_I8_MAX`, `VLLM_RDNA_HC_I8_MAX` row and the `VLLM_RDNA_DENSE_INT8` row in `docs/rdna2/tuning.md` @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/docs/rdna2/tuning.md#L377-L378
[^t53-qsa-sort]: `warp_bitonic_merge32` and the canonical-order sort @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/qsa_rdna2.cu#L702-L711 ; https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/qsa_rdna2.cu#L734-L812
[^t53-qsa-grid]: `grid_y = 1` under `canonical_order`, `kColumnBlock = 256`, `block_topk <= 512` check @ `53f15741`: https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/qsa_rdna2.cu#L922-L941
[^t53-qsa-old]: LDS bitonic loop @ `71299d56`: https://github.com/opengfx1030/vllm-rdna/blob/71299d56b2526dc4df8c74d261d0c57c39865dd2/csrc/rocm/qsa_rdna2.cu#L725-L755
[^b47-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), "fix(rdna2): align MoE routes over the global expert count under EP (#232)", committed 2026-11-30 07:50 Europe/Paris; range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits: #231, #237, #238, #239, #240, #241, #242, #244, #245, #236, #234, #233, #232). Read 2026-11-30 ~10:00 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies, whose authors built with ROCm **7.14.0** (`/opt/rocm/core-7.14`, `llvm-readobj --notes`).
[^b47-kv]: PR [#238](https://github.com/opengfx1030/vllm-rdna/pull/238); [csrc/rocm/int4_kv_layout_common.cuh](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_kv_layout_common.cuh), [csrc/rocm/int8_fp16_kv_cache.cu](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu), QSA `IS_INT8` staging [qsa_rdna2.cu:1260-1305](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L1260-L1305) @ `b473bbad`.
[^b47-ep]: PR [#232](https://github.com/opengfx1030/vllm-rdna/pull/232) (squash `b473bbad`): `global_num_experts` passed to the align op in [rdna2_w4a16_moe.py](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/fused_moe/experts/rdna2_w4a16_moe.py) and [rdna2_mxfp4_moe.py](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/fused_moe/experts/rdna2_mxfp4_moe.py).
[^b47-sq]: PR [#234](https://github.com/opengfx1030/vllm-rdna/pull/234) (squash `d088dc6e`): `_topk_softplus_sqrt_torch` in [fused_topk_bias_router.py](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/fused_moe/router/fused_topk_bias_router.py).
[^b47-recipe]: [tools/rdna/recipes/flashnext-tp4-w8a8-rust.env](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/tools/rdna/recipes/flashnext-tp4-w8a8-rust.env) @ `b473bbad` (sources `flashnext-w8a8-mtp2.env`).
[^b47-w8]: PRs [#237](https://github.com/opengfx1030/vllm-rdna/pull/237), [#236](https://github.com/opengfx1030/vllm-rdna/pull/236); [rdna_ops.py:28-46](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/rdna_ops.py#L28-L46), [rdna_dense_int8.py:84-90](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/rdna_dense_int8.py#L84-L90) @ `b473bbad`.
[^b47-sk]: PR [#233](https://github.com/opengfx1030/vllm-rdna/pull/233); [gate_linear.py:546-556](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/fused_moe/router/gate_linear.py#L546-L556) @ `b473bbad`.
[^ce6q-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/commit/ce6a7fd312265a3b9a513c1645390ff60d02e9f5), "perf(rdna2): accelerate TP=2 offloaded MoE prefill with W4A8 ping-pong and MAXBAT=4096 (#247)", committed 2026-11-30 13:08 Europe/Paris; range [`b473bbad...ce6a7fd3`](https://github.com/opengfx1030/vllm-rdna/compare/b473bbad84b8a6658a2884828ca1b1cb5738c00d...ce6a7fd312265a3b9a513c1645390ff60d02e9f5) (2 commits: [`abd24788`](https://github.com/opengfx1030/vllm-rdna/commit/abd24788838f051f482f78431a98d097fe2bb607) #243, 12:45 Paris; `ce6a7fd3` #247). Read 2026-11-30 ~13:50 Paris (`git fetch`). No compile on the box: VGPR/SGPR/LDS counts are quoted from the PR bodies (authors' ROCm **7.14.0** ELF notes); occupancy lines are arithmetic.
[^ce6q-pr243]: PR [#243](https://github.com/opengfx1030/vllm-rdna/pull/243) kernel table (ROCm 7.14.0, author-quoted); kernel @ `ce6a7fd3`: [csrc/rocm/gemm_w8a8_i8_rdna2.cu:656-730](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/csrc/rocm/gemm_w8a8_i8_rdna2.cu#L656-L730).
[^ce6q-hc]: [vllm/models/qwen4_exp/amd/hyperconnection.py:176-188](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/models/qwen4_exp/amd/hyperconnection.py#L176-L188), [vllm/models/qwen4_exp/amd/hyperconnection.py:262-274](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/models/qwen4_exp/amd/hyperconnection.py#L262-L274) @ `ce6a7fd3`.
[^ce6q-ops]: [vllm/model_executor/layers/rdna_ops.py:178-190](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/model_executor/layers/rdna_ops.py#L178-L190), [vllm/model_executor/layers/rdna_ops.py:242-263](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/model_executor/layers/rdna_ops.py#L242-L263); `select` [vllm/model_executor/layers/rdna_w8a8_rot.py:83-98](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/model_executor/layers/rdna_w8a8_rot.py#L83-L98) @ `ce6a7fd3`.
[^ce6q-recipes]: [tools/rdna/recipes/flashnext-w8a8-mtp2.env:22-25](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/tools/rdna/recipes/flashnext-w8a8-mtp2.env#L22-L25), [tools/rdna/recipes/flashnext-w8a8-mtp4.env:16-21](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/tools/rdna/recipes/flashnext-w8a8-mtp4.env#L16-L21), [tools/rdna/recipes/flashnext-tp2-w8a8-offload-rust.env:8-35](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/tools/rdna/recipes/flashnext-tp2-w8a8-offload-rust.env#L8-L35), [tools/rdna/serve_rdna.sh:298-299](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/tools/rdna/serve_rdna.sh#L298-L299) @ `ce6a7fd3`; base `MAXBAT=4096` at [`b473bbad` offload env L25](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/tools/rdna/recipes/flashnext-tp2-w8a8-offload-rust.env#L25).
[^ce6q-wna]: `_apply_cached_moe` / `_apply_cached_moe_w4a8` @ `ce6a7fd3`: [vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py:388-520](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py#L388-L520), [vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py:530-620](https://github.com/opengfx1030/vllm-rdna/blob/ce6a7fd312265a3b9a513c1645390ff60d02e9f5/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16_rdna2.py#L530-L620).
[^c-01ff11c8]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50).
[^01f-q-cfg]: [qsa_kvstream.py:79-113](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/models/qwen4_exp/amd/qsa_kvstream.py#L79-L113); doc row [tuning.md](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/docs/rdna2/tuning.md).
[^01f-q-cmake]: source list [CMakeLists.txt:1823](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/CMakeLists.txt#L1823); `-O3` list [CMakeLists.txt:1899-1908](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/CMakeLists.txt#L1899-L1908).
[^01f-q-pr]: PR [#254](https://github.com/opengfx1030/vllm-rdna/pull/254) body, "Final ISA (VGPR / SGPR / LDS / spills / scratch)" column, ROCm `7.14.60850` (author). Not recompiled; no hipcc 5.7.1 build was done for this note.
[^01f-q-k]: [qsa_kvstream_rdna2.cu:45-49](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L45-L49); decode [qsa_kvstream_rdna2.cu:162](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L162); fp16 [qsa_kvstream_rdna2.cu:296-340](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L296-L340); launches [qsa_kvstream_rdna2.cu:1263](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1263), [qsa_kvstream_rdna2.cu:1284](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1284), [qsa_kvstream_rdna2.cu:1343](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1343).
[^01f-q-pf]: [qsa_kvstream_rdna2.cu:217-231](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L217-L231), store [qsa_kvstream_rdna2.cu:270-282](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L270-L282).
[^01f-q-res]: [qsa_kvstream_rdna2.cu:645](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L645), [qsa_kvstream_rdna2.cu:834-835](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L834-L835); launch and LDS cap [qsa_kvstream_rdna2.cu:1405-1420](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1405-L1420); `calc_resolve_lds_cap` [qsa_kvstream_rdna2.cu:1103-1115](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1103-L1115).
[^01f-q-copy]: [qsa_kvstream_rdna2.cu:1031-1069](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1031-L1069); grid [qsa_kvstream_rdna2.cu:1427-1429](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1427-L1429).
[^01f-q-stage]: [qsa_kvstream_rdna2.cu:1076-1095](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1076-L1095); launch [qsa_kvstream_rdna2.cu:1547-1551](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/qsa_kvstream_rdna2.cu#L1547-L1551).
[^01f-q-kvi]: [kv_cache_interface.py:1704-1709](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/v1/kv_cache_interface.py#L1704-L1709); [`3a9a20c9` diff](https://github.com/opengfx1030/vllm-rdna/commit/3a9a20c981ffd9ea5b6dea779d11e532434f4b71).
[^01f-q-259]: [`212539e4`](https://github.com/opengfx1030/vllm-rdna/commit/212539e42d6f6937038249c7f010341e769d68e4) / PR [#259](https://github.com/opengfx1030/vllm-rdna/pull/259) body (author's failure analysis and PPL figures, not reproduced); [rdna_dense_int8.py:79-191](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/vllm/model_executor/layers/rdna_dense_int8.py#L79-L191).
[^c-b71ef50a-259]: Rows-per-step correction, written at dest head [`b71ef50a`](https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af): PR [#259](https://github.com/opengfx1030/vllm-rdna/pull/259) (author's analysis) keys the failure modes on M, the rows in a step (`_rdna_hc_mix` overwrite 17 ≤ M ≤ 63, SharedExpertsRunner stream race 33 ≤ M ≤ 256; its M=24 repro also uses graph capture), not on prefill vs decode. The fix [`212539e4`](https://github.com/opengfx1030/vllm-rdna/commit/212539e42d6f6937038249c7f010341e769d68e4) is an ancestor of `b71ef50a`; the bug entered with #252 [`0b3cc2e3`](https://github.com/opengfx1030/vllm-rdna/commit/0b3cc2e3a501957294b99c2b5697ff8dd3d7c44f).
[^e7fn-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) (#269, committed 2026-12-07 02:07 Europe/Paris), with [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d) (#267).
