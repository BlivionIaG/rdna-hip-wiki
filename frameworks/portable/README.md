---
title: "Portable kernel / IR frameworks (zoo)"
sources:
  - https://github.com/vllm-project/vllm/blob/49fb2ee3481246ce88224220442c6ef30f88b209/vllm/v1/attention/backends/triton_attn.py
  - https://github.com/tile-ai/tilelang
  - https://iree.dev/guides/deployment-configurations/gpu-rocm/
  - https://docs.jax.dev/en/latest/pallas/gpu/reference.html
  - https://github.com/pytorch/pytorch/blob/7265531410fb689cf388a6fe083f772ec72e869a/torch/_inductor/select_algorithm.py#L950-L952
  - https://github.com/pytorch/pytorch/blob/7265531410fb689cf388a6fe083f772ec72e869a/torch/_inductor/runtime/hints.py#L304-L305
  - https://docs.nvidia.com/cutlass/latest/media/docs/pythonDSL/overview.html
  - https://github.com/triton-lang/triton/releases/tag/v3.9.0
  - https://github.com/triton-lang/triton/pull/12042
  - https://github.com/pytorch/pytorch/blob/v2.15.0/.ci/docker/triton_version.txt
  - https://github.com/jax-ml/jax/releases/tag/jax-v0.12.2
  - https://github.com/pytorch/pytorch/blob/27e20e8715c941909a0fabc8d9efb408936a04b1/.ci/docker/triton_version.txt
  - https://github.com/pytorch/pytorch/pull/204647
  - https://github.com/pytorch/pytorch/pull/211094
  - https://github.com/tile-ai/tilelang/pull/5393
  - https://github.com/triton-lang/triton/pull/12747
---
# Portable kernel / IR frameworks (zoo)

Date: 2026-09-28. gfx1030 dest = HIP harvest; no framework runtime in vllm-rdna unless already contracted (Triton).

## Take / Leave

| Framework | Take | Leave |
|---|---|---|
| OpenAI Triton (ROCm) | Dest-adjacent; stock TRITON_ATTN | Blind CDNA/AITER configs [^f-49fb2ee-triton-attn-py] |
| TileLang | SIMT/schedule/HIP codegen ideas | WMMA/MFMA/MXFP4 (RDNA3+/CDNA) [^tilelang] |
| IREE + StableHLO | HIP compile zoo (`--iree-rocm-target=gfx1030`) | Serving replacement [^iree-rocm] |
| Apache TVM | Autotune / schedule ideas | Dest dependency |
| JAX Pallas | (none since JAX 0.12.2: Triton backend removed) [^jax-0122] | Mosaic GPU (NVIDIA) [^pallas-mgpu] |
| PyTorch Inductor | AMD Triton heuristics (`waves_per_eu`, `kpack`) | Shipping Inductor as engine [^inductor-sel][^inductor-hints] |
| CUTLASS / CuTeDSL | Layout algebra *ideas* | Any CuTe/CUTLASS code (NVIDIA) [^cutedsl] |

## AMD signals (short)

- Triton 3.9.0 (2026-10-27) removed RDNA1/RDNA2 (`gfx101x`, `gfx103x`) from the AMD backend; the release notes say to stay on Triton 3.8 for those GPUs.[^triton-39][^triton-12042] PyTorch 2.15.0 bundles Triton 3.9.0, so a stock 2.15 upgrade carries this change.[^pt215-triton] Any gfx1030 Triton pin or upgrade is a dest decision for VLLM_FORK_Manager.

- PyTorch 2.16.0 (2026-12-17) still pins Triton 3.9.0, so it also lacks gfx103x; torch 2.15+ stays off-limits on gfx1030 per VLLM_FORK_Manager.[^pt216-triton] No successor to the closed gfx10 re-add PR triton#12747 was found as of 2027-01-01.[^triton-12747]
- JAX 0.12.2 (2026-12-21) removed `jax.experimental.pallas.triton` and the `jaxlib.triton` bindings; GPU Pallas now points to Mosaic GPU (NVIDIA), so Pallas has no AMD lowering left to borrow from. ROCm 10 builds target ROCm 10.2.[^jax-0122]
- Open ROCm BLAS routing PRs (not merged, upstream torch only): pytorch#204647 sends `_int_mm` to rocBLAS on archs without hipBLASLt support;[^pt-204647] pytorch#211094 sends fp32 GEMM on gfx1100 to rocBLAS when hipBLASLt is only the default.[^pt-211094]
- TileLang PR #5393 (open) ports the hierarchical cross-wave AllReduce to HIP with native wave32/wave64 support, replacing per-step LDS rounds with `__syncthreads()` pairs.[^tl-5393]
- TileLang: HIP + RDNA3/4/CDNA4 (2026). No gfx1030 WMMA. https://github.com/tile-ai/tilelang [^tilelang]
- IREE: HIP HAL; SKU table CDNA/RDNA3/4; arch string for gfx1030. https://iree.dev/guides/deployment-configurations/gpu-rocm/ [^iree-rocm]
- Pallas Mosaic / CuTeDSL: NVIDIA-first; not AMD dest.[^pallas-mgpu][^cutedsl]

## Related

- [engine/stock-baseline/triton-rocm.md](../../engine/stock-baseline/triton-rocm.md)
- [mojo-max/README.md](../mojo-max/README.md)

## Sources

[^f-49fb2ee-triton-attn-py]: vllm-project/vllm `vllm/v1/attention/backends/triton_attn.py` @ [`49fb2ee`](https://github.com/vllm-project/vllm/blob/49fb2ee3481246ce88224220442c6ef30f88b209/vllm/v1/attention/backends/triton_attn.py).
[^tilelang]: tile-ai/tilelang README (HIP backend, RDNA3/4/CDNA targets). <https://github.com/tile-ai/tilelang>
[^iree-rocm]: IREE deployment guide, GPU – ROCm (`--iree-rocm-target`, SKU table). <https://iree.dev/guides/deployment-configurations/gpu-rocm/>
[^pallas-mgpu]: JAX docs, *Mosaic GPU kernels with Pallas* (NVIDIA SM model, Hopper `wgmma`, Blackwell `tcgen05`). <https://docs.jax.dev/en/latest/pallas/gpu/reference.html>
[^inductor-sel]: pytorch/pytorch @ `72655314`, `torch/_inductor/select_algorithm.py` L950–L952 (`triton_meta["waves_per_eu"]`, `triton_meta["kpack"]`). <https://github.com/pytorch/pytorch/blob/7265531410fb689cf388a6fe083f772ec72e869a/torch/_inductor/select_algorithm.py#L950-L952>
[^inductor-hints]: pytorch/pytorch @ `72655314`, `torch/_inductor/runtime/hints.py` L304–L305 (`waves_per_eu: int`, `kpack: int`). <https://github.com/pytorch/pytorch/blob/7265531410fb689cf388a6fe083f772ec72e869a/torch/_inductor/runtime/hints.py#L304-L305>
[^triton-39]: triton-lang/triton v3.9.0 release notes, Breaking changes ("RDNA1/RDNA2 removed ... Use Triton 3.8 for those GPUs"). <https://github.com/triton-lang/triton/releases/tag/v3.9.0>
[^triton-12042]: triton-lang/triton PR #12042, "[AMD] Remove RDNA1 and RDNA2 target support", merged 2026-09-30 (`4c39833`). <https://github.com/triton-lang/triton/pull/12042>
[^pt215-triton]: pytorch/pytorch @ `v2.15.0`, `.ci/docker/triton_version.txt` = `3.9.0`. <https://github.com/pytorch/pytorch/blob/v2.15.0/.ci/docker/triton_version.txt>
[^cutedsl]: NVIDIA CUTLASS docs, CuTe DSL overview (compiles through the NVIDIA CUDA toolchain to CUDA kernels). <https://docs.nvidia.com/cutlass/latest/media/docs/pythonDSL/overview.html>
[^jax-0122]: jax-ml/jax `jax-v0.12.2` release notes (tag ref `bf35a677e6f51fbe7f7355c20dc35f86859a493c`). <https://github.com/jax-ml/jax/releases/tag/jax-v0.12.2>
[^pt216-triton]: pytorch/pytorch @ `v2.16.0` (`27e20e8715c941909a0fabc8d9efb408936a04b1`), `.ci/docker/triton_version.txt` = `3.9.0`. <https://github.com/pytorch/pytorch/blob/27e20e8715c941909a0fabc8d9efb408936a04b1/.ci/docker/triton_version.txt>
[^triton-12747]: triton-lang/triton PR #12747, "[AMD] Add RDNA1/RDNA2 (gfx10) target support", closed 2026-12-21. <https://github.com/triton-lang/triton/pull/12747>
[^pt-204647]: pytorch/pytorch PR #204647 (open), "[ROCm] Fall back to rocBLAS for _int_mm on archs without hipBLASLt". <https://github.com/pytorch/pytorch/pull/204647>
[^pt-211094]: pytorch/pytorch PR #211094 (open), "[ROCm] Use rocBLAS for fp32 GEMM on gfx1100 when hipBLASLt is only the default". <https://github.com/pytorch/pytorch/pull/211094>
[^tl-5393]: tile-ai/tilelang PR #5393 (open), "[Perf][ROCm] Port hierarchical cross-wave AllReduce from CUDA backend with native wave32/wave64 support". <https://github.com/tile-ai/tilelang/pull/5393>
