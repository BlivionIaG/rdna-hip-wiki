---
title: "HIP sparse MLA — silicon / HIP contract"
sources:
  - https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/sparse_mla_rdna2.cu
  - https://www.opencompute.org/documents/ocp-microscaling-formats-mx-v1-0-spec-final-pdf
  - https://github.com/opengfx1030/vllm-rdna/commit/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a
  - https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/torch_bindings.cpp
  - https://github.com/BlivionIaG/vllm/commit/9a344444645f34b3fb7306fde78d68df2c716078
  - https://github.com/BlivionIaG/vllm/blob/9a344444645f34b3fb7306fde78d68df2c716078/csrc/rocm/sparse_mla_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna/dsv4/sparse_mla_decode.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/pull/258
  - https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0
updated: 2026-12-03
---
# HIP sparse MLA — silicon / HIP contract

## Update at dest `rdna_extras` @ `01ff11c8` (checked 2026-12-03)

DSv4 `rdna/dsv4/sparse_mla_decode.cu` is still unchanged. PR #258 changes the Hy4 fp16 file. Full table and layout notes: [hy4-flash-hip.md](../models/hy4-flash-hip.md) (`01ff11c8` section).[^01f-m-tip]

| Item | `sparse_mla_fp16_rdna2.cu` at `01ff11c8` |
|---|---|
| QK / PV (fp16) | **`fdot2`** via `mla_fdot2_pair_f16` (2 KV rows per step, then one online-softmax update), and `exp2f(x·log2 e)`. bf16 keeps scalar FMA. This supersedes the "scalar fp32 FMA, no `fdot2`" row below for fp16, so the "later: `fdot2` the pairs" note is done for fp16.[^01f-m-fdot2] |
| Decode VGPR | 105–112 (PR #258, ROCm 7.14) → 112 → 9 waves/SIMD → 36 WG/WGP (unchanged bucket). Combine 39 → 16 waves/SIMD.[^01f-m-pr] |
| New: SWA prefill | 256 threads = 4 tokens × 4 heads; union-window tile, 8 rows × 2 buffers, **18,516 B** LDS; 129 VGPR → 7 waves/SIMD → **3 WG/WGP**.[^01f-m-k][^01f-m-pr] |
| New: DSA prefill `<4\|8>` | 128 / 256 threads = 8 / 16 heads of one token sharing a 4 / 8-row double-buffered tile, **9,224 / 18,448 B**; 130 VGPR → 7 / 3 WG/WGP (VGPR-bound). At TP 4 Hy4 takes `<4>`.[^01f-m-k][^01f-m-pr] |
| Selection | fp16 and `num_splits == 1` only; no env gate. Default on for Hy4.[^01f-m-host] |

## Update at dest `rdna_extras` @ `8b61c6ae` (checked 2026-12-02)

DSv4 `rdna/dsv4/sparse_mla_decode.cu` is **unchanged** in `1f74ef02...8b61c6ae`. PR #253 adds a **second, separate** sparse MLA kernel for Hy4-flash.[^8b6-m-tip] Full occupancy table is on [hy4-flash-hip.md](../models/hy4-flash-hip.md).

| Item | `sparse_mla_fp16_rdna2.cu` (Hy4-flash) |
|---|---|
| KV | Plain fp16/bf16 latent rows `[blocks, block_size, 576]` (512 NoPE + 64 RoPE). No FP8 / E8M0, unlike the DSv4 decode cache.[^8b6-m-host] |
| Block / heads | `__launch_bounds__(32)`, 1 wave, **2 heads/CTA** (DSv4 decode: 4). Grid `(T, ceil(H/2), splits)`.[^8b6-m-k] |
| LDS | Double-buffered `uint4 s_kv[2][72]` = 2,304 B.[^8b6-m-k] |
| VGPR | 101–107 (PR #253, ROCm 7.14) → 112 → 9 waves/SIMD → 36 WG/WGP. The source comment's "56 VGPRs" is stale.[^8b6-m-pr] |
| QK / PV | *(Historical @ `8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a` for fp16; see the `01ff11c8` section.)* **Scalar fp32 FMA**, no `fdot2`, same as DSv4. 16 NoPE + 2 RoPE dims per lane in registers; `__shfl_xor` QK reduce; PV reuses the NoPE K values.[^8b6-m-k] |
| Modes | Top-k index list with inline `block_table` lookup, or inline causal sliding window. Learnable sink folded into the online softmax.[^8b6-m-k] |
| Split-KV | `num_actual_tokens ≤ 64`: chunk 128, ≤ 32 splits, persistent workspace; combine kernel 32 thr, 41 VGPR.[^8b6-m-host] |
| Selection | Hy4 `RDNA2FlashSparseBackend` calls it directly; there is no env gate. The recipe also sets `VLLM_USE_RDNA2_MLA=1`, which still only gates the older `rocm_rdna2_mla_sparse.py` wrapper.[^8b6-m-sel] |

The "later: stop promoting, `fdot2` the pairs" note below applies to the fp16 path of this kernel too. bf16 has no `fdot2.bf16` on gfx1030.

## Current state at dest `rdna_extras` @ `1dc3bac4` (checked 2026-10-11)

| Item | State at `1dc3bac4` |
|---|---|
| File | `sparse_mla_rdna2.cu` is **not** in dest. Decode **and** prefill live in `csrc/rocm/rdna/dsv4/sparse_mla_decode.cu` (gfx1030 CMake list).[^mla-tip-file][^mla-tip-cmake] |
| Decode | `sparse_mla_decode_kernel`, `__launch_bounds__(32)` (1 wave32), grid (query, H/4[, KV split]); `HEADS_PER_CTA = 4`; register-resident Q and accumulators (V2 head-split); optional split-KV with `sparse_mla_decode_combine_kernel` (`kTargetDecodeCtas = 288`, `kMaxDecodeSplits = 32`).[^mla-tip-file][^c-9adea888] |
| Prefill | `sparse_mla_prefill_kernel`, `__launch_bounds__(32)`; plain fp16/bf16 KV rows, no fp8 slots.[^mla-tip-file][^mla-tip-bind] |
| KV | K_nope FP8 e4m3 (OCP) with per-64-channel E8M0 scales, K_rope bf16 (decode cache).[^mla-tip-file] |
| Selection | DeepSeek-V4 on RDNA uses `DeepseekV4RDNAAttention` when both `sparse_mla_decode_rdna2` and `sparse_mla_prefill_rdna2` are registered; that path has no env gate. `VLLM_USE_RDNA2_MLA=1` still gates the older `rocm_rdna2_mla_sparse.py` decode wrapper.[^mla-tip-sel][^mla-tip-env] |

The sections below are dated history (dest `ea78104d`, BlivionIaG `9a344444`).


## extras lock 2026-09-03 — `rdna_extras` @ `ea78104d`

HIP **prefill** landed in `csrc/rocm/sparse_mla_rdna2.cu` at `ea78104d` (was Triton-only on earlier tips). *(Historical: that file is gone at `1dc3bac4`; see the current-state table.)*[^f-ea78104d-sparse-mla-rdna2-cu]

| Piece | Value |
|---|---|
| Kernel | `sparse_mla_prefill_kernel` — `__launch_bounds__(32)` (1 wave32), grid `(T, H/HEADS_PER_CTA)` [^f-ea78104d-sparse-mla-rdna2-cu] |
| KV | Plain `half` / `__hip_bfloat16` rows `[skv, COMB_DIM]` — **no** FP8 slots / E8M0 (fp8_ds_mla is decode-cache only) [^ocp-mx] |
| LDS | Double-buffered `__shared__ scalar_t s_kv[2][COMB_DIM]` [^c-ea78104d] |
| QK / PV | Still **scalar fp32 FMA** (same as decode). Not `fdot2` yet [^c-ea78104d] |
| Bindings | `sparse_mla_prefill_rdna2` + decode already registered in `torch_bindings.cpp` [^f-ea78104d-torch-bindings-cpp][^f-ea78104d-sparse-mla-rdna2-cu] |

Decode contract unchanged. Prefill is no longer “still Triton” on this dest tip. Occupancy leftover remains FA prefill, not MLA’s 32-thread WG.[^c-ea78104d]

---

Historical (BlivionIaG `9a344444`): `sparse_mla_rdna2.cu`. Engine: [engine/serving-stack/fork-delta.md](../../engine/serving-stack/fork-delta.md). **Incomplete.** Env `VLLM_USE_RDNA2_MLA=1`. Prefill still Triton.[^c-9a344444][^f-9a344444-sparse-mla-rdna2-cu]

## ISA (confirmed)

| Piece | What it is |
|---|---|
| q / out | templated `half` on gfx1030. No fp16→bf16 cast. [^c-9a344444][^f-9a344444-sparse-mla-rdna2-cu] |
| K_nope | E4M3 + E8M0 / 64-ch. `__hip_cvt_fp8_to_halfraw` then `* exp2f(sc-127)` [^ocp-mx] |
| K_rope | **bf16 in the slot** (cache contract). `__bfloat162float` [^c-9a344444][^f-9a344444-sparse-mla-rdna2-cu] |
| QK / PV | **scalar fp32 FMA**, not `fdot2` [^c-9a344444][^f-9a344444-sparse-mla-rdna2-cu] |
| Occupancy | `__launch_bounds__(32)` only — no `(1,1)` trap [^c-9a344444][^f-9a344444-sparse-mla-rdna2-cu] |
| Grid | `(B, H/4)`, H multiple of 4 (K128=16, K256=64) [^c-9a344444][^f-9a344444-sparse-mla-rdna2-cu] |

Unpack already lands in `half`; 14+2 dims/thread are even. Later upgrade: stop promoting, `fdot2` the pairs. Not a new ticket. Occupancy still first for `fa_rdna2`.[^f-ea78104d-fa-rdna2-cu]

## Sources

[^f-ea78104d-sparse-mla-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/sparse_mla_rdna2.cu` @ [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/sparse_mla_rdna2.cu).
[^ocp-mx]: Open Compute Project, *OCP Microscaling Formats (MX) v1.0 Specification* — MXFP4 = E2M1 elements with one shared E8M0 scale per 32-element block. <https://www.opencompute.org/documents/ocp-microscaling-formats-mx-v1-0-spec-final-pdf>
[^c-ea78104d]: opengfx1030/vllm-rdna commit [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/commit/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a) (2026-09-03) — "fix(rocm): platform gates + MoE W8A16 parity (completes fb1687bde)".
[^f-ea78104d-torch-bindings-cpp]: opengfx1030/vllm-rdna `csrc/rocm/torch_bindings.cpp` @ [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/torch_bindings.cpp).
[^c-9a344444]: BlivionIaG/vllm commit [`9a344444`](https://github.com/BlivionIaG/vllm/commit/9a344444645f34b3fb7306fde78d68df2c716078) (2026-08-17) — "feat(rocm): dtype-templated + H-generic HIP sparse MLA decode".
[^f-9a344444-sparse-mla-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/sparse_mla_rdna2.cu` @ [`9a344444`](https://github.com/BlivionIaG/vllm/blob/9a344444645f34b3fb7306fde78d68df2c716078/csrc/rocm/sparse_mla_rdna2.cu).
[^f-ea78104d-fa-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/fa_rdna2.cu` @ [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/fa_rdna2.cu).
[^mla-tip-file]: `csrc/rocm/rdna/dsv4/sparse_mla_decode.cu` (design comment L1-L33, constants L42-L55, decode kernel L251, combine L405, prefill kernel L581), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna/dsv4/sparse_mla_decode.cu
[^mla-tip-cmake]: gfx1030 append list in `CMakeLists.txt`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/CMakeLists.txt#L1546-L1550
[^mla-tip-bind]: `sparse_mla_decode_rdna2` / `sparse_mla_prefill_rdna2` schemas and comments in `csrc/rocm/torch_bindings.cpp`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/torch_bindings.cpp#L375-L403
[^mla-tip-sel]: `_attention_cls()` in `vllm/models/deepseek_v4/amd/model.py`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/models/deepseek_v4/amd/model.py#L226-L239
[^mla-tip-env]: `is_available()` in `vllm/v1/attention/ops/rocm_rdna2_mla_sparse.py`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/v1/attention/ops/rocm_rdna2_mla_sparse.py#L42-L46
[^c-9adea888]: opengfx1030/vllm-rdna commit `9adea88807ed5610c83713a0c1a6ad8275bfc236` (2026-10-09), "perf(rdna): split-KV sparse_mla_decode_rdna2 + branch-free fp8 decode"; ancestor of 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/commit/9adea88807ed5610c83713a0c1a6ad8275bfc236
[^8b6-m-tip]: Range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (`git diff --stat`: `rdna/dsv4/sparse_mla_decode.cu` not listed); head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2026-12-02 13:57 Paris).
[^8b6-m-k]: [csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu:44-51](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L44-L51), kernel [L72-L316](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L72-L316).
[^8b6-m-host]: Host checks, split rule, workspace [sparse_mla_fp16_rdna2.cu:392-471](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L392-L471).
[^8b6-m-pr]: PR [#253](https://github.com/opengfx1030/vllm-rdna/pull/253) kernel table (author, ROCm 7.14); comment [sparse_mla_fp16_rdna2.cu:49](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L49).
[^8b6-m-sel]: [vllm/models/hy_v4_flash/amd/mla_backend.py:106-135](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/models/hy_v4_flash/amd/mla_backend.py#L106-L135); [vllm/v1/attention/ops/rocm_rdna2_mla_sparse.py:44](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/v1/attention/ops/rocm_rdna2_mla_sparse.py#L44).
[^01f-m-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`01ff11c8`](https://github.com/opengfx1030/vllm-rdna/commit/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) (2026-12-03 07:50 Paris, #258); range [`8b61c6ae...01ff11c8`](https://github.com/opengfx1030/vllm-rdna/compare/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a...01ff11c860a1442790c6206ca9e6b0d7cdacb3a0) = `3a9a20c9` #254 (2026-12-02 21:23 Paris), `7222352d` #260 (2026-12-03 00:42), `212539e4` #259 (00:46), `01ff11c8` #258 (07:50). `git diff --stat` lists `rdna/hy4/sparse_mla_fp16_rdna2.cu` (+778/−73) and not `rdna/dsv4/sparse_mla_decode.cu`.
[^01f-m-fdot2]: [sparse_mla_fp16_rdna2.cu:95-250](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L95-L250); fp16 decode branch [sparse_mla_fp16_rdna2.cu:335-429](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L335-L429).
[^01f-m-k]: DSA prefill [sparse_mla_fp16_rdna2.cu:651-786](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L651-L786); SWA prefill [sparse_mla_fp16_rdna2.cu:790-1012](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L790-L1012).
[^01f-m-host]: [sparse_mla_fp16_rdna2.cu:1075-1163](https://github.com/opengfx1030/vllm-rdna/blob/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0/csrc/rocm/rdna/hy4/sparse_mla_fp16_rdna2.cu#L1075-L1163).
[^01f-m-pr]: PR [#258](https://github.com/opengfx1030/vllm-rdna/pull/258) kernel table (author, ROCm 7.14, `llvm-readobj --notes`). Not reproduced.
