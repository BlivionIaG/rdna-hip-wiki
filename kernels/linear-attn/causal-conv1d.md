---
title: "Causal conv1d HIP — extras (`7779514b`)"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/7779514b449c358c14cb58c739cc33cd7efca3b4
  - https://github.com/opengfx1030/vllm-rdna/commit/feb7b457e3a0e471d3231e58226603ebde3a053d
  - https://github.com/opengfx1030/vllm-rdna/blob/7779514b449c358c14cb58c739cc33cd7efca3b4/csrc/rocm/causal_conv1d_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/7779514b449c358c14cb58c739cc33cd7efca3b4/vllm/model_executor/layers/mamba/ops/causal_conv1d.py
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
updated: 2026-12-07
---
# Causal conv1d HIP — extras (`7779514b`)

## Update @ dest `rdna_extras` `e7dce791` (2026-12-07)

#269 changes `causal_conv1d_fwd_kernel` to stage through 18,432 B of static LDS (0 B before) at 29 VGPR (25 before), with 0 spills on box clang 17. `causal_conv1d_update_spec_kernel` keeps its 22,528 B. In #264, `causal_conv1d_update_kernel` gets a null-block fix with unchanged counts. The gate `VLLM_CAUSAL_CONV1D_RDNA2_FWD` still defaults to `"1"`.[^e7cc-tip]

## Current state at dest `rdna_extras` @ `1dc3bac4` (checked 2026-10-11)

Both env gates still default to `"1"`. The decode (UPDATE) HIP path now runs **before** the Triton launch and returns early, so the double-fire described below is historical. Neither kernel carries `__launch_bounds__`.[^conv-tip]


Dest: `opengfx1030/vllm-rdna` `rdna_extras` tip **`7779514b`** (was `feb7b457`). New file `csrc/rocm/causal_conv1d_rdna2.cu` (+434), CMake gfx1030 list, `_rocm_C` bindings. Replaces Triton `_causal_conv1d_fwd_kernel` / `_update_kernel` for the Qwen GDN path (same JIT / cudagraph class as RMSNorm — [triton-jit-aot.md](../aot-glue/triton-jit-aot.md)).[^c-7779514b][^c-feb7b457][^f-7779514b-causal-conv1d-rdna2-cu]

Not the FA occupancy leftover. No `fdot2` / DOT — depthwise FIR is scalar fp32 FMA. Do not invent tok/s.[^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu]

## Tile (sourced)

| Path | File / op | WG | Scratch | Notes |
|---|---|---|---|---|
| Decode update | `causal_conv1d_update_rdna2` | 32 thr = 1 warp / dim_block of 32 channels; grid `(batch, dim/32)` | Registers only (0 LDS) | `dim % 32 == 0`; `width == state_len + 1`; fp16 in/out, fp32 accum; optional SiLU [^f-7779514b-causal-conv1d-rdna2-cu] |
| Varlen prefill | `causal_conv1d_fwd_rdna2` | Same 32-thr warp grid | `__shared__` = `32 * state_len * sizeof(half)` | `2 <= width <= 5` (`CONV1D_FWD_MAX_WIDTH`); channel-last `stride(dim)==1`; initial-state load + writeback [^f-7779514b-causal-conv1d-rdna2-cu] |

No `__launch_bounds__` / `waves_per_eu` on either kernel. Bias gated on `bias.defined() && bias.numel() > 0` (empty tensor ≠ nullptr).[^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu]

## Python gates (tip wiring)

Env defaults are **`"1"`** (dispatch ON) despite stale “GATED OFF” comments:[^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu][^f-7779514b-causal-conv1d-py]

| Env | Default | Path |
|---|---|---|
| `VLLM_CAUSAL_CONV1D_RDNA2_FWD` | `"1"` | Prefill: HIP **before** Triton, early `return` — correct [^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu][^f-7779514b-causal-conv1d-py] |
| `VLLM_CAUSAL_CONV1D_RDNA2_UPDATE` | `"1"` | *(Historical, `7779514b`; fixed by `1dc3bac4`)* Decode: HIP sits **after** the `_causal_conv1d_update_kernel[grid]` launch — Triton already launched; HIP may overwrite `out` / `conv_state` [^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu][^f-7779514b-causal-conv1d-py] |

**Leave / fix later** *(historical; done at `1dc3bac4`, where the UPDATE HIP block runs before the Triton launch and returns early[^conv-tip])*: move the UPDATE HIP block above the Triton launch (mirror FWD), or the decode path double-fires. Author notes production faults at GDN `dim=5120` / `block_size=784` page alignment — do not claim soak-clean.[^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu][^f-7779514b-causal-conv1d-py]

## Capture class

Same family as [silicon/hip-craft/graph-capture.md](../../silicon/hip-craft/graph-capture.md): Triton JIT scratch pointers go stale under cudagraph replay; HIP keeps scratch in registers (update) or LDS (fwd). FA / GDN host scratch in this tip also moves `torch.empty` → `torch.zeros` for page commit.[^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu]

## Occupancy

Still first subject = FA prefill `(N,1)` / 1 WG @ 64 KiB. This kernel is tiny LDS or none — not a new first subject. No new ticket opened from this tip alone (UPDATE wire order is a dest bug, not a new card unless the room wants one).[^c-7779514b][^f-7779514b-causal-conv1d-rdna2-cu]

## Sources

[^c-7779514b]: opengfx1030/vllm-rdna commit [`7779514b`](https://github.com/opengfx1030/vllm-rdna/commit/7779514b449c358c14cb58c739cc33cd7efca3b4) (2026-09-08) — "fix(rocm,fa-rdna2): torch::zeros for O_partial/M_partial on RDNA2 cudagraph replay".
[^c-feb7b457]: opengfx1030/vllm-rdna commit [`feb7b457`](https://github.com/opengfx1030/vllm-rdna/commit/feb7b457e3a0e471d3231e58226603ebde3a053d) (2026-09-06) — "feat: add exllama-clone AWQ prefill kernel for high-M (gfx1030)".
[^f-7779514b-causal-conv1d-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/causal_conv1d_rdna2.cu` @ [`7779514b`](https://github.com/opengfx1030/vllm-rdna/blob/7779514b449c358c14cb58c739cc33cd7efca3b4/csrc/rocm/causal_conv1d_rdna2.cu).
[^f-7779514b-causal-conv1d-py]: opengfx1030/vllm-rdna `vllm/model_executor/layers/mamba/ops/causal_conv1d.py` @ [`7779514b`](https://github.com/opengfx1030/vllm-rdna/blob/7779514b449c358c14cb58c739cc33cd7efca3b4/vllm/model_executor/layers/mamba/ops/causal_conv1d.py).
[^conv-tip]: `vllm/model_executor/layers/mamba/ops/causal_conv1d.py` L724-L732 (FWD gate, default "1") and L1281-L1322 (UPDATE gate, default "1"; comment "HIP decode conv1d MUST run instead of Triton, not after it"; early `return` before `_causal_conv1d_update_kernel[grid]`); kernels at `csrc/rocm/causal_conv1d_rdna2.cu` L51/L220 with no `__launch_bounds__`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/model_executor/layers/mamba/ops/causal_conv1d.py#L724-L732 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/model_executor/layers/mamba/ops/causal_conv1d.py#L1281-L1322 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/causal_conv1d_rdna2.cu
[^e7cc-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5); [csrc/rocm/causal_conv1d_rdna2.cu:234](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/causal_conv1d_rdna2.cu#L234), [vllm/model_executor/layers/mamba/ops/causal_conv1d.py:681](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/ops/causal_conv1d.py#L681). Box clang 17.0.6 counts (harness in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources)).
