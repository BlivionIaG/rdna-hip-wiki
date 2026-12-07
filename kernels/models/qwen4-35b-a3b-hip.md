---
title: "Qwen4-35B-A3B and Qwen4 vision HIP kernels at e7dce791"
updated: 2026-12-07
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/b13917f1a126af74fcaefe76ea6145154374cb4d
  - https://github.com/opengfx1030/vllm-rdna/commit/6f64da6d9979c1840f4d45e78a1f5ff831642b5c
  - https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qwen_vit_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/ple_short_conv_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mrope_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hc_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/rdna_fused_glue.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/skinny_gemms_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/envs.py
---
# Qwen4-35B-A3B and Qwen4 vision HIP kernels at `e7dce791`

Model-side kernels from the `315fcb70 → e7dce791` range. #264 (`b13917f1`, 2026-12-05 08:31 Paris) brings up Qwen4-35B-A3B on TP4 with MTP0 / MTP2. #266 (`6f64da6d`, 2026-12-05 21:55 Paris) adds native HIP Qwen4 vision. #267 and #269 add Flash-Next prefill fusions that the Qwen4-exp models share.[^m-range] The quant, GEMM, GDN and QSA kernels from the same range have their own pages: [quant/hi2-v5.md](../quant/hi2-v5.md), [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md), [linear-attn/gdn-prefill.md](../linear-attn/gdn-prefill.md#update-at-dest-rdna_extras--e7dce791-checked-2026-12-07) and [attention/qsa-prefill-rdna2.md](../attention/qsa-prefill-rdna2.md). The Flash-Next history is in [qwen4exp-flash-next-hip.md](qwen4exp-flash-next-hip.md). Back to the [models index](README.md).

Counts are from the box clang 17 build, not ROCm 7.14.[^m-box] A kernel with no `__launch_bounds__` compiles for a 1,024-thread maximum. Its VGPR budget is therefore fixed at that size, but its occupancy follows the host block size given below. WG/WGP is arithmetic: 64 wave slots and 1,024 VGPRs per SIMD in granules of 16, 128 KiB LDS per WGP.

## Qwen4 vision (`qwen_vit_rdna2.cu`, new in #266)

| Kernel (line) | Bounds / host block | Tile / LDS (B) | VGPR / spill / scratch | WG/WGP (VGPR, LDS) | DOT / cross-lane |
|---|---|---|---|---|---|
| `attention_kernel<64>` (L110) | `(THREADS)` = 128 | BQ 64 × BKV 64, D 64; 28,672 static | 203 / 0 / 0 | 4 (4, 4) | `fdot2` 256; `ds_bpermute` |
| `attention_kernel<72>` (L110) | 128 | D 72; 29,696 static | 233 / 0 / 0 | 4 (4, 4) | `fdot2` 288; `ds_bpermute` |
| `rope_qk_kernel<T>` (L75) | none / 256 | 0 | 15 / 0 / 0 | 8 | none |

- **Build.** CMake +2 lines (#266): `csrc/rocm/qwen_vit_rdna2.cu` joins the gfx1030 `VLLM_ROCM_EXT_SRC` list (L1839), and `qwen_vit_rdna2.hip` joins the per-file `-O3` `COMPILE_OPTIONS` list (L1913). These are the only CMake changes in the range.[^m-cmake]
- **Gate.** `VLLM_RDNA_VIT_HIP` is a raw `os.environ` read with default `"1"`, so the HIP ViT path is on by default when head_dim is 64 or 72.[^m-vitgate]
- **Occupancy.** 203 / 233 VGPR allocate 208 / 240 registers, which gives 4 waves/SIMD. With 4-wave (128-thread) workgroups that is 4 WG/WGP, the same as the LDS limit (28,672 / 29,696 B). 0 spills, 0 scratch.

## PLE short conv (`ple_short_conv_rdna2.cu`, #269)

The file existed at `315fcb70` (331 lines, `ple_short_conv_decode_kernel` / `_prefill_kernel`). #269 adds +1,183 lines of new kernels.[^m-ple]

| Kernel (line) | Bounds / host block | LDS (B) | VGPR / spill / scratch | Notes |
|---|---|---|---|---|
| `ple_ngram_ids_kernel` (L420) | none / 256 | 0 | 29 / 0 / 0 | n-gram id hash |
| `ple_gate_vec8_kernel<T>` (L493), `ple_gate_kernel<T>` (L631) | none / 32–256 (`threads <<= 1` up to H or H/8) | 128 | 49–62, 22–23 / 0 / 0 | `ds_bpermute` row reduce |
| `ple_conv_fwd_kernel<T, 0..2>` (L699), `_vec8` (L897) | none / 256 | 0 | 10–12, 33–49 / 0 / 0 | `v_fma_mix`, no DOT |
| `ple_conv_writeback_kernel<T, 1..2>` (L822), `_vec8` (L1042) | none / 256 | 0 | 8–9, 12 / 0 / 0 | |
| `ple_short_conv_decode_kernel` / `_prefill_kernel` (L61 / L188, unchanged) | none | 0 | 13 / 11; scratch **144 / 528 B** (same at `315fcb70`) | older path |

No DOT, DPP or `permlane`. Every new kernel is ≥ 8 WG/WGP at its host block size.

- **Gate mismatch (red flag).** `vllm/models/qwen4_exp/common/ops/ple.py` reads `VLLM_RDNA_PLE_CONV_HIP` raw, with default `"1"`, at L131, L289 and L652, so the new `ple_ngram_ids`, `ple_gate` and `ple_conv` ops run by default. `envs.py` L2572 still defines the same variable with default `"0"`. The older `amd/ops/ple_conv_rdna2.py` path reads it through `envs` and is therefore off by default. `docs/rdna2/tuning.md` L439 also lists it as `0`, "Opt-in … not end-to-end verified". So one name has two defaults.[^m-plegate]

## Fused norm / RoPE / HC kernels

| Kernel (line) | Commit | Bounds / host block | LDS (B) | VGPR / spill | WG/WGP | DOT / cross-lane |
|---|---|---|---|---|---|---|
| `fused_qk_rmsnorm_rope_gate_kernel<T, idx>` (mrope_rdna2.cu L246) | #269 | none / 32–256 (up to head_dim) | 1,152 | 27–28 / 0 | ≥ 8 | `ds_bpermute` |
| `mrope_forward_rdna2_kernel` (mrope_rdna2.cu L59) | #267 (strided cos/sin), #269 (block) | none / `min(128, round32(rotary_dim / 2))`, override `VLLM_RDNA_MROPE_BLOCK` | 0 | 61 / 0 (unchanged) | — | none |
| `hc_combine_norm_quant_4x2560_kernel` (hc_rdna2.cu L717) | #267 | `(256)` | 96 | 111 / 0 | 4 (4, —) | `ds_bpermute` |
| `hc_up_mix_prefill_k` / `gemm_tn_splitk_k` (hc_prefill_rdna2.cu L84 / L338) | #269 (new geometries) | 128–256 / 64–256 | 10,624–16,768 / 4,484–15,748 | 77–144 / 0; 65–135 / 0 | ≥ 3 | `fdot2` |

`VLLM_RDNA_HC_COMBINE_QUANT` (default `"1"`) turns on the HC combine + per-token int8 quant fusion that feeds `gemv_w8a8_i8_prequant_kernel`.[^m-hcq] `VLLM_RDNA_MROPE_BLOCK` is a C++ `getenv`; `1` restores the old launch shape.[^m-mrope]

## Decode GEMV / glue (#264, #269)

| Kernel family (file, line) | Change | VGPR `315fcb70` → `e7dce791` | Spills | DOT |
|---|---|---|---|---|
| `gemv_act_k`, `hc_up_gate_mix_k`, `se_gate_up_silu_k`, `se_down_gated_k` with `RowF16` (rdna_fused_glue.cu L315 / L348 / L392 / L442, `__launch_bounds__(WAVES * 32)`) | #264 staggered K walk | min 30 → 36, 39 → 44, 51 → 61, 30 → 36; max unchanged (113 / 129 / 150 / 111) | 0 VGPR; SGPR max 131 → **138** (`hc_up_gate_mix_k`), 18 → **26** (`se_gate_up_silu_k`) | static `fdot2` per instantiation doubles in the staggered paths |
| `gemv_f16_rdna2_` (skinny_gemms_rdna2.cu L235) | #264 nontemporal-load variants | 30–73 (35 → 70 instantiations) | 0 VGPR | `fdot2` |
| `gemv_i8_rdna2_` (skinny_gemms_rdna2.cu L424) | #269 unroll change | max 110 → 101 | 0 VGPR | `fdot2` |
| `causal_conv1d_fwd_kernel` (causal_conv1d_rdna2.cu L234, no bounds) | #269 LDS staging | 25 → 29, LDS 0 → 18,432 | 0 | none |

`gemv_f32acc_rdna2_` still has 144 B/lane scratch on clang 17, as it did at `315fcb70`.[^m-box] `causal_conv1d_update_spec_kernel` is unchanged at 22,528 B LDS.

## MTP / sampler / Mamba utility kernels (#264, #269)

`v1_mamba_rdna2.cu` adds `gather_initial_states_bytes_kernel`, `scatter_states_bytes_kernel`, `scatter_states_cast_kernel` and `mamba_align_block_table_kernel`. `v1_sample_rdna2.cu` adds `build_shard_plan_kernel`, `pack_logprobs_kernel`, `pack_sampler_output_kernel`, `unpack_gathered_output_kernel` and `unpack_logprobs_kernel`. `v1_spec_decode_rdna2.cu` and `v1_topk_topp_rdna2.cu` change only in line numbers. All of these have no `__launch_bounds__`, 3–37 VGPR, ≤ 96 B LDS, 0 spills and no DOT.[^m-box] `moe_unquantized_rdna2.cu` adds a −1 expert-id skip and keeps the same counts.

## Gates that pick HIP kernels (defaults at `e7dce791`)

| Gate | Read | Default | Picks |
|---|---|---|---|
| `VLLM_RDNA_VIT_HIP` | raw `os.environ` | `"1"` | Qwen2.5 / 3 / 4 ViT HIP RoPE + attention (head_dim 64 / 72)[^m-vitgate] |
| `VLLM_RDNA_PLE_CONV_HIP` | raw in `ple.py` / `envs` in `ple_conv_rdna2.py` | **`"1"` / `"0"`** | new PLE kernels / older short-conv path[^m-plegate] |
| `VLLM_RDNA_HC_COMBINE_QUANT` | raw | `"1"` | fused HC combine + int8 quant[^m-hcq] |
| `VLLM_RDNA_MOE_ROUTE_HIP` | raw (`rdna2_unquantized_moe.py` L405) | `"1"` | `rdna_moe_route_zero` (HIP sort + zero of the W4A16 MTP MoE buffer, ≤ 1,024 entries / experts) instead of the generic route[^m-route] |
| `VLLM_RDNA_MTP_PREFILL_PRUNE` | raw (`speculator.py` L28) | `"1"` | MTP layer 0 runs only the rows needed for the draft head (host side)[^m-prune] |
| `VLLM_CAUSAL_CONV1D_RDNA2_FWD` | raw (`causal_conv1d.py` L681) | `"1"` (already at `315fcb70`) | HIP causal conv1d forward[^m-conv] |
| `VLLM_RDNA_MROPE_BLOCK` | C++ `getenv` | unset = auto | M-RoPE block size[^m-mrope] |

`envs.py` is **not** a mode-only change: `git diff 315fcb70 e7dce791 -- vllm/envs.py` is +39 / −0, and the mode is `100755` on both sides. The new entries are scheduling and MoE-threshold knobs (`VLLM_RDNA_DECODE_STALL_MS`, `VLLM_RDNA_DECODE_SHARE`, `VLLM_DECODE_STALL_MAX_OVERHEAD`, `VLLM_DECODE_STALL_FIT_ALL`, `VLLM_RDNA2_W4A8_MOE_MIN_TOKENS` = 384, `VLLM_RDNA_MTP_MOE_QUANT` = `w4a16`), not kernel selectors; see [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#gates-that-pick-these-kernels-defaults-at-e7dce791).[^m-envs]

## Red flags

- `VLLM_RDNA_PLE_CONV_HIP` has two defaults (`ple.py` `"1"` vs `envs.py` / tuning doc `"0"`).
- SGPR spills grow in the `RowF16` glue kernels (`hc_up_gate_mix_k` up to 138, `se_gate_up_silu_k` up to 26). They were already there before this range.
- Pre-existing scratch: `ple_short_conv_*` (144 / 528 B) and `gemv_f32acc_rdna2_` (144 B), unchanged.
- Vision attention is VGPR- and LDS-bound at 4 WG/WGP, with no spills. That is acceptable.

## Sources

[^m-range]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) (#269, committed 2026-12-07 02:07 Europe/Paris); [`b13917f1a126af74fcaefe76ea6145154374cb4d`](https://github.com/opengfx1030/vllm-rdna/commit/b13917f1a126af74fcaefe76ea6145154374cb4d) (#264), [`6f64da6d9979c1840f4d45e78a1f5ff831642b5c`](https://github.com/opengfx1030/vllm-rdna/commit/6f64da6d9979c1840f4d45e78a1f5ff831642b5c) (#266), [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d) (#267); range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5).
[^m-box]: Box device-only compile, clang 17.0.6, of each changed `csrc/rocm` translation unit at `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5` and `315fcb7045283f8be0ee1697e64d4ca18f971042` (1,243 and 903 kernel instantiations), `-Rpass-analysis=kernel-resource-usage`; harness in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources) (`e7-box`). Host block sizes come from the launch sites.
[^m-cmake]: [CMakeLists.txt:1839](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/CMakeLists.txt#L1839) and [L1913](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/CMakeLists.txt#L1913) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`; added by `6f64da6d` (`git show 6f64da6d -- CMakeLists.txt`: two `+` lines, no `-`).
[^m-vitgate]: [vllm/model_executor/models/qwen2_5_vl.py:405-418](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/models/qwen2_5_vl.py#L405-L418) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`; kernels [csrc/rocm/qwen_vit_rdna2.cu:36-125](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qwen_vit_rdna2.cu#L36-L125), launches [L455-L525](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/qwen_vit_rdna2.cu#L455-L525).
[^m-ple]: `csrc/rocm/ple_short_conv_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [kernels L420-L1100](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/ple_short_conv_rdna2.cu#L420-L1100), [host `kThreads = 256` L1170 / L1387](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/ple_short_conv_rdna2.cu#L1387), [gate block sizing L1222-L1226](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/ple_short_conv_rdna2.cu#L1222-L1226).
[^m-plegate]: [vllm/models/qwen4_exp/common/ops/ple.py:129-140](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/models/qwen4_exp/common/ops/ple.py#L129-L140) (also L289, L652); [vllm/envs.py:2572](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/envs.py#L2572); [vllm/models/qwen4_exp/amd/ops/ple_conv_rdna2.py:14-27](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/models/qwen4_exp/amd/ops/ple_conv_rdna2.py#L14-L27); [docs/rdna2/tuning.md:439](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/docs/rdna2/tuning.md#L439); all @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^m-hcq]: [vllm/model_executor/layers/rdna_ops.py:1026](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/rdna_ops.py#L1026); kernel [csrc/rocm/hc_rdna2.cu:717](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/hc_rdna2.cu#L717) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^m-mrope]: [csrc/rocm/mrope_rdna2.cu:153-164](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mrope_rdna2.cu#L153-L164) and fused kernel [L246](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mrope_rdna2.cu#L246), block sizing [L433-L436](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/mrope_rdna2.cu#L433-L436) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^m-route]: [vllm/model_executor/layers/fused_moe/experts/rdna2_unquantized_moe.py:398-407](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/fused_moe/experts/rdna2_unquantized_moe.py#L398-L407) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^m-prune]: [vllm/v1/worker/gpu/spec_decode/target_dependent_ar/speculator.py:28](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/v1/worker/gpu/spec_decode/target_dependent_ar/speculator.py#L28) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^m-conv]: [vllm/model_executor/layers/mamba/ops/causal_conv1d.py:681](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/ops/causal_conv1d.py#L681) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
[^m-envs]: [vllm/envs.py:2577-2602](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/envs.py#L2577-L2602) and [L2909-L2916](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/envs.py#L2909-L2916) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`.
