---
title: "Mojo / Modular MAX (sandbox)"
sources:
  - https://docs.modular.com/packages/
  - https://mojolang.org/docs/requirements/
  - https://forum.modular.com/t/programming-the-steam-decks-gpu-with-mojo-and-max/3282
  - https://github.com/modular/modular/blob/135c332fec9b326cab8e2f3951a0b2f31d017a5d/max/kernels/src/layout/tensor_core.mojo#L1961-L1966
  - https://max.modular.com/releases/v26.5/
  - https://max.modular.com/releases/v26.6/
  - https://max.modular.com/releases/v26.7/
  - https://github.com/modular/modular/blob/527d069ee11a41ac5320af1f9402db0a66b2b868/max/kernels/src/layout/tensor_core.mojo#L2086-L2089
  - https://max.modular.com/releases/v26.8/
  - https://mojolang.org/releases/v1.3.0/
  - https://github.com/modular/modular/blob/10bc34d0f7556a865a901890a862fc7d1e4fe06b/max/kernels/src/layout/tensor_core.mojo#L1311-L1316
---
# Mojo / Modular MAX (sandbox)

Date: 2026-09-28. Priority target: gfx1030 (V620).[^modular-packages]  
**Dest produce = HIP / MojoNotProduce.** Do not ship Mojo/MAX into vllm-rdna.[^modular-packages]

## Take / Leave

**Take (sandbox/zoo):** Mojo GPU programming on gfx1030 via HIP; open MAX kernel *ideas* → hand HIP later.[^modular-packages]  
**Leave:** MAX serve/runtime as a product path; Mojo in the fork; Instinct MXFP/MFMA/WMMA; any “drop-in MAX instead of vLLM” plan.[^modular-packages]

## AMD / gfx1030 facts

- Docs: AMD HIP backend; serving CI = MI355/MI300/MI325. Known-compatible **dev**: RX 6900 → **gfx1030**, Van Gogh → gfx1033.[^modular-packages][^mojo-req]  
  https://docs.modular.com/packages/ · https://mojolang.org/docs/requirements/ [^modular-packages][^mojo-req]
- 2026-06-27 Modular: Deck RDNA2 Mojo examples OK; MAX graphs zeros; **no RDNA2 model kernel paths yet**.[^modular-deck]  
  https://forum.modular.com/t/programming-the-steam-decks-gpu-with-mojo-and-max/3282 [^modular-packages]
- Code: RDNA1/2 tensor-core path is a compile-time failure — `comptime assert False, "RDNA1/RDNA2 tensor core support requires fallback paths (not yet implemented)"` (earlier spelled `constrained[False, …]`).[^modular-tc]
- MAX 26.5 (2026-08-11) / 26.6 (2026-09-17): `max.gpu` rehome; AMD work = CDNA4/MI355 + RDNA3+ WMMA.[^modular-packages][^mojo-req][^max-265][^max-266]  
  https://max.modular.com/releases/v26.5/ · https://max.modular.com/releases/v26.6/ [^max-265][^max-266]
- MAX 26.7 / Mojo 1.2.0 (2026-10-22): AMD items are MI355 performance and serving recipes, plus device-graph-capture and multi-GPU HIP fixes; nothing for RDNA2.[^max-267] The RDNA1/RDNA2 tensor-core `comptime assert` is still present at the `max/v26.7.0` tag.[^modular-tc-267]
- MAX 26.7 caveat: on AMD GPUs, `max generate` and `AutoModel` now turn off the vendor BLAS matmul fallback (as `max serve` already did with device-graph capture), so they compile MAX's own matmul kernels.[^max-267] Effect on gfx1030 sandbox runs is untested here (unsourced).
- Mojo 1.2: 20+ `std.math` functions (e.g. `atan`, `cbrt`, `erfc`, `lgamma`, Bessel) now share one CPU/GPU implementation; `MutStringSpan` / `MutStringSlice` removed.[^max-267]

- MAX 26.8 / Mojo 1.3.0 (2026-12-17): the RDNA1/RDNA2 tensor-core `comptime assert` is still present at the `max/v26.8.0` / `mojo/v1.3.0` tag, now at L1311–L1316.[^modular-tc-268] AMD release items are MI355/CDNA4 work (MXFP4 fused activation) and opt-in prefill collective quantization flags (`--tp-reduce-scatter-quant`, `--ep-combine-quant`); nothing for RDNA2.[^max-268]
- MAX 26.8 API breaks for sandbox code: removed `max.gpu` `load_matrix_a_amd_rdna16x16x16()` and `load_matrix_b_amd_rdna16x16x16()` (RDNA WMMA load helpers); added `Device.architecture_version` (AMD reports processor version, e.g. `gfx950` → 9.5.0); closure launches renamed to `compile_closure()` / `enqueue_closure()`; `dump_asm` / `dump_llvm` parameters replaced by `dump_kernel[kernel, asm=True]()` or `DUMP_GPU_ASM`.[^max-268]
- Mojo 1.3.0: AMD intrinsics `readfirstlane()`, `sendmsg()` and `implicitarg_ptr()` moved from `std.sys.intrinsics` to `max.gpu.intrinsics`; `std.sys.intrinsics.ballot()` removed in favour of `max.gpu.primitives.warp.vote()`; `tanh()` now correctly rounded for bf16/fp16 on AMD GPUs.[^mojo-130]

## Harvest rules

- Ideas only: layout/tile, fused RMSNorm/RoPE, EP/dispatch structure.[^modular-packages]
- Re-implement in HIP for gfx1030 (`fdot2` / `sdot4`). No Mojo runtime on dest.[^modular-packages]

## Related

- Dest Triton baseline: [engine/stock-baseline/triton-rocm.md](../../engine/stock-baseline/triton-rocm.md)
- Portable zoo: [../portable/README.md](../portable/README.md)[^modular-packages]

## Sources

[^modular-packages]: Modular docs, packages / GPU support. <https://docs.modular.com/packages/>
[^mojo-req]: Mojo system requirements (known-compatible GPUs). <https://mojolang.org/docs/requirements/>
[^modular-deck]: Modular forum, *Programming the Steam Deck's GPU with Mojo and MAX* (2026-06-27). <https://forum.modular.com/t/programming-the-steam-decks-gpu-with-mojo-and-max/3282>
[^modular-tc]: modular/modular @ `135c332f`, `max/kernels/src/layout/tensor_core.mojo` L1961–L1966 (`comptime assert False` for RDNA1/RDNA2 tensor cores). <https://github.com/modular/modular/blob/135c332fec9b326cab8e2f3951a0b2f31d017a5d/max/kernels/src/layout/tensor_core.mojo#L1961-L1966>
[^max-265]: MAX 26.5 release notes (2026-08-11). <https://max.modular.com/releases/v26.5/>
[^max-266]: MAX 26.6 release notes (2026-09-17). <https://max.modular.com/releases/v26.6/>
[^max-267]: MAX 26.7 / Mojo 1.2.0 release notes (2026-10-22). <https://max.modular.com/releases/v26.7/>
[^modular-tc-267]: modular/modular @ `max/v26.7.0` (`527d069e`), `max/kernels/src/layout/tensor_core.mojo` L2086–L2089. <https://github.com/modular/modular/blob/527d069ee11a41ac5320af1f9402db0a66b2b868/max/kernels/src/layout/tensor_core.mojo#L2086-L2089>
[^max-268]: MAX 26.8 release notes (2026-12-17). <https://max.modular.com/releases/v26.8/>
[^mojo-130]: Mojo 1.3.0 release notes (2026-12-17). <https://mojolang.org/releases/v1.3.0/>
[^modular-tc-268]: modular/modular @ `max/v26.8.0` = `mojo/v1.3.0` (`10bc34d0f7556a865a901890a862fc7d1e4fe06b`), `max/kernels/src/layout/tensor_core.mojo` L1311–L1316. <https://github.com/modular/modular/blob/10bc34d0f7556a865a901890a862fc7d1e4fe06b/max/kernels/src/layout/tensor_core.mojo#L1311-L1316>
