---
title: "Replaying a rocBLAS reduction order inside a fused kernel: gemvt_warp_reduce at 2-8 tokens (gfx1030)"
updated: 2026-12-04
sources:
  - https://github.com/sixvolts/llama-navi21-furnace/commit/0d502dbfb640fd1fc00cb13a4342661e4861bb95
  - https://github.com/sixvolts/llama-navi21-furnace/commit/4b69b090cb64e2804b58819740a056d6960d5f91
  - https://github.com/ROCm/rocm-libraries/tree/f322e9ab6100cc638959e2caf636043faec9124e/projects/rocblas/library/src
  - https://github.com/ROCm/rocm-libraries/tree/e671a5b035fc3ee5b208d664d327f3c7181dca85/projects/rocblas/library/src
---

# Replaying a rocBLAS reduction order inside a fused kernel (gfx1030)

Lock: **Occupancy first: no change for the kernel that does the replay. The launch it replaces is the occupancy story.** The fused `mix_attn_f32` keeps 22 to 24 VGPR, 8,480 B static LDS, 0 scratch and compiler `Occupancy: 16` whichever output order it compiles in. The in-thread replay of the rocBLAS shuffle tree adds 0 VGPR, 0 `ds_*` ops and +8 (S = 3) / +11 (S = 5) instructions over the sequential-fma order (Debian hipcc 5.7.1, clang 17.0.6).[^probe] The rocBLAS kernel it stands in for, `rocblas_gemvt_warp_reduce_kernel<NB=256>`, runs one 256-thread block per output column and per token, and only `m` = S = 3 or 5 lanes of the 256 do any work.[^rb-dispatch][^rb-calc] The useful rule is about bits, not waves. For ≤ 8 non-zero lanes, a `__shfl_down` tree and a `__shfl_xor` butterfly give the **same** lane-0 sum. Whether the result is bitwise equal to hipBLAS depends on the **leaf**: one `fma(a, x, +0)` per lane, two elements per lane, or a sequential chain.[^model]

Trigger: sixvolts/llama-navi21-furnace `0d502dbfb640fd1fc00cb13a4342661e4861bb95` (2026-11-26 10:29 Paris): "mix attn replays rocBLAS gemvt for the odd-state output at 2-8 tokens". Review follow-up `4b69b090cb64e2804b58819740a056d6960d5f91` (10:36 Paris) gates it to ROCm 7.1 and F32 cuBLAS compute.[^c1][^c2] The commit reports a DSpark-verify rate change on a V620. That is **their** number and is not quoted or re-measured here.

No tok/s or ms of our own. No silicon run: the box has no GPU. "Bitwise" below rests on the author's hipBLAS check on gfx1030 plus a host model of the order. Date: **2026-12-04** Europe/Paris.

Companions: [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md) (cross-lane op costs), [exec-divergence-occupancy.md](exec-divergence-occupancy.md) (lane-idle inside a held slot), [spi-ace-occupancy.md](spi-ace-occupancy.md) (V620 fill 2,304 wave slots), [../lds-and-tiles/lds-occupancy.md](../lds-and-tiles/lds-occupancy.md) (128 KB WGP pool / 64 KB per WG), [../../kernels/models/inkling2-mini-hip.md](../../kernels/models/inkling2-mini-hip.md) (the extras native Inkling-2 glue). The summation-order page for DPP `warp_sum` is on branch [`idle/dpp-bitwise-reduce-order-2026-12-03`](https://github.com/BlivionIaG/rdna-hip-wiki/blob/idle/dpp-bitwise-reduce-order-2026-12-03/silicon/occupancy/dpp-bitwise-reduce-order.md) (not merged at time of writing).

## Take / Leave

| | |
|---|---|
| **Take** | To fuse a library GEMV whose reduction has ≤ 8 non-zero lanes, replay its tree in one thread per output in VGPRs. It needs no cross-lane ops or barriers and costs no VGPR at these shapes.[^probe] |
| **Take** | Match the **leaf** first. rocBLAS gemvt gives each lane `res = 0; res += A*x`, which contracts to `fma(A, x, +0)`, so use one product per lane. A sequential fma chain differs from it in 23–48 % of random trials (S = 2…8). Swapping shuffle-down for xor changes nothing at lane 0.[^rb-calc][^model] |
| **Take** | Keep the literal `+ 0.0f` steps. LLVM keeps one `v_add_f32 v, 0, v` per live lane, because `x + 0.0` turns −0 into +0 and is not an identity. It folds only the second one. Cost: S VALU ops per output.[^probe] |
| **Take** | Gate the replay on the library build, as furnace does: ROCm 7.1, RDNA2, T ≤ 8, one query, F32 BLAS compute, S ∈ {3, 5}. rocBLAS chooses the kernel at run time by arch major (10/11/12), type and an `m < 4000 \|\| n < 4000` threshold.[^c2-gate][^rb-dispatch] |
| **Leave** | Do not count this as an occupancy win for the fused kernel: `Occupancy: 16` is the same for orders 0, 1 and 2. The fused grid is `ntok` workgroups.[^probe][^c-launch] |
| **Leave** | Do not assume `__shfl_down` vs `__shfl_xor` changes the bits of a ≤ 8-lane sum. It does not at lane 0, because IEEE `a + b == b + a` and the pairings coincide.[^model] |

## 1. What gets replayed

The fused kernel serves Inkling-2's `mix()`: norms, score GEMV, softmax over states, then the output `out[e, j] = Σ_s norm[s, e]·p[j, s]`. It is one 1024-thread workgroup per token, `__launch_bounds__(1024, 1)`.[^c-kernel] For even S, the output is replayed as ggml `mul_mat_vec_f` with one warp: two elements per lane, then the xor butterfly (`out_order` 0). For odd S, ggml routes the output through hipBLAS.[^c1]

| `out_order` | Library path being matched | Leaf per lane | Tree |
|---|---|---|---|
| 0 | ggml `mul_mat_vec_f`, 1 warp (even S) | `mad(mad(0, x₂ₗ, y₂ₗ), x₂ₗ₊₁, y₂ₗ₊₁)`, S/2 lanes | xor 16, 8 (+0), then 4, 2, 1 |
| 1 | `cublasSgemm`, T = 1 (odd S) | sequential `fma` over s | none |
| 2 | `cublasGemmStridedBatchedEx` → rocBLAS `gemvt_warp_reduce`, T = 2…8, nq = 1 (odd S) | `fma(A[s], x[s], 0)`, S lanes | shuffle-down 16, 8 (+0), then 4, 2, 1 |

Rows 1 and 2 follow the commit text and code comments.[^c1][^c-kernel] The rocBLAS source matches row 2: `res` starts at 0, does one `res += A*x` for `tx < m` when m < 256, then `rocblas_dot_block_reduce<WARP_32, 256>`. That is `__shfl_down` over 32 lanes, then the 8 wave sums through LDS `psums[32]` and a second `__shfl_down` over 8.[^rb-calc][^rb-reduce] The second stage only adds zero wave sums, so it cannot change a non-(−0) lane-0 value. The replay skips it.

Host model (`order_model.c`, 200,000 trials per S over normal, wide-exponent, underflowing and signed-zero inputs): furnace replay vs the rocBLAS two-stage tree gives **0** mismatches for every S = 2…8. A 32-lane xor butterfly with the same leaf also gives **0**. A sequential fma chain gives 46,486 (S = 2) to 95,747 (S = 8) mismatches.[^model] This models order only. Denormal flush and NaN payloads are not modelled. The bitwise-on-gfx1030 claim is the author's, from a hipBLAS harness.[^c1][^c2]

## 2. Occupancy and cost: fused kernel

`mix_attn_f32` body copied verbatim. A template int forces `out_order` at compile time; `-1` is the shipped runtime branch. `-O3 --offload-arch=gfx1030`, Debian hipcc 5.7.1 (clang 17.0.6), compile-only.[^probe]

| Instance `<score_block, S, nq, order>` | VGPR | SGPR | static LDS B | Scratch | Occ | Insts | `ds_*` | `v_add_f32` |
|---|---|---|---|---|---|---|---|---|
| 256, 3, 1, 0 | 22 | 18 | 8,480 | 0 | 16 | 533 | 62 | 37 |
| 256, 3, 1, 1 | 22 | 18 | 8,480 | 0 | 16 | 539 | 64 | 37 |
| 256, 3, 1, **2** | 22 | 18 | 8,480 | 0 | 16 | 547 | 64 | 42 |
| 256, 3, 1, runtime (shipped) | 22 | 18 | 8,480 | 0 | 16 | 574 | 64 | 42 |
| 256, 5, 1, 1 | 23 | 20 | 8,480 | 0 | 16 | 717 | 91 | 52 |
| 256, 5, 1, **2** | 23 | 20 | 8,480 | 0 | 16 | 728 | 91 | 61 |
| 256, 5, 1, runtime (shipped) | 24 | 20 | 8,480 | 0 | 16 | 759 | 91 | 62 |
| 256, 0, 0, runtime (generic S, nq) | 53 | 34 | 8,480 | 0 | 16 | 2,419 | 221 | 155 |

- The S = 3 order-2 tail is 3 `v_mul_f32` (RMS scale), 3 `v_fma_f32 …, 0`, 3 `v_add_f32 0, x`, then 2 `v_add_f32`, then `global_store_dword`. It has no `ds_bpermute`, DPP or `s_waitcnt lgkmcnt`.[^probe]
- The static 8,480 B is `s_scale[8]` + `s_red[64][32]` + `s_p[8][8]` floats. The compiler `Occupancy` ignores the dynamic `s_x[S·E]`.[^c-kernel] With the extras glue tests' H = 2304 as E (shape assumption, not read from a checkpoint),[^h2304] dynamic LDS is 27,648 B (S = 3) or 46,080 B (S = 5), and the WG totals are 36,128 B or 54,560 B. Furnace caps dynamic LDS at 48 KB on HIP.[^c-launch] Against the 128 KB WGP pool that allows 3 or 2 WGs per WGP by LDS. A 1024-thread WG is 32 wave32, which is 8 per SIMD32 in WGP mode, so 2 WGs per WGP by waves. Arithmetic only.
- None of that binds. The grid is `dim3(ntok)`: T = 2…8 workgroups, so at most 8 of the V620's 36 WGPs hold a WG.[^c-launch] The output loop `for (e = tid; e < E; e += 1024)` runs 3 passes at E = 2304, and the last pass has 256 of 1024 threads live.[^c-kernel] This is a grid-bound latency kernel. Compile-time S lowers instruction count (574 vs 2,419) but not occupancy, since 53 VGPR still gives 16 waves.

## 3. Occupancy and cost: the rocBLAS launch it replaces

rocBLAS at ROCm 7.1.1: for arch major 10/11/12 and `float` with `m < 4000 || n < 4000`, the gemvt path launches `gemvt_grid(n, 1, batches)` × 256 threads of `rocblas_gemvt_warp_reduce_kernel`.[^rb-dispatch] Current rocm-libraries HEAD (`e671a5b0`) keeps the arch/threshold test and adds an x-stride variant when `grid.x` is clamped below `n`.[^rb-head]

| | Replica `gemvt_wr_replica` (not rocBLAS's binary) |
|---|---|
| VGPR / SGPR / LDS / scratch / Occ | 11 / 18 / 128 B / 0 / 16 [^probe] |
| Cross-lane + LDS ops | 8 `ds_bpermute`/`ds_swizzle`, 11 `ds_*` total, 2 `__syncthreads` [^probe] |
| Blocks per launch at E = 2304 | 2304 · T = 4,608 (T = 2) … 18,432 (T = 8), i.e. 36,864 … 147,456 wave32 (arithmetic) |
| Live lanes per block | S of 256: 1.2 % (S = 3), 2.0 % (S = 5). Waves 1–7 of every block only reduce zeros. |

Against V620's 2,304 wave slots ([spi-ace-occupancy.md](spi-ace-occupancy.md)), that is 16 to 64 machine-fulls of waves that are almost all lane-idle ([exec-divergence-occupancy.md](exec-divergence-occupancy.md)). The fused replay does the same sum with S fmas and 2S − 1 adds (S of them the `+0` steps) in one thread per column. That is where the saving comes from. Waves/SIMD does not change. The replica is a hand port of the calc + block-reduce source, not rocBLAS's shipped code object.

## 4. Recipe

1. Find the kernel the library really runs at your shape and version: rocBLAS dispatch is runtime (`getArchMajor`, type, `m`/`n` threshold, batch) and version-specific.[^rb-dispatch][^rb-head]
2. Copy its leaf exactly. Here that is `res = 0; res += A*x`, which is `fma(A, x, +0)`. Write the fma explicitly so clang cannot contract a plain product into the tree; this is furnace's own comment at `4b69b090`.[^c2]
3. For ≤ 8 live lanes, use any power-of-two tree pairing lane l with l + off (down) or l ^ off (xor). Lane 0 is the same. Keep the `+ 0.0f` steps for the zero partners.
4. Gate on the library version and arch, and keep an env kill switch (`GGML_CUDA_NO_MIX_ATTN_ODD`).[^c2-gate]

## Would this change extras HIP or a UNC card?

No. Extras' Inkling-2 glue (`csrc/rocm/inkling2_glue_rdna2.cu`) is a native kernel family that does not route `mix()` through hipBLAS and does not promise bitwise parity with it ([inkling2-mini-hip.md](../../kernels/models/inkling2-mini-hip.md)). The order rule matters only where a fused kernel must match an unfused BLAS output byte for byte, such as a parity test. Keep it for that case.

## Sources

[^c1]: sixvolts/llama-navi21-furnace commit [`0d502dbfb640fd1fc00cb13a4342661e4861bb95`](https://github.com/sixvolts/llama-navi21-furnace/commit/0d502dbfb640fd1fc00cb13a4342661e4861bb95) (2026-11-26 09:29 UTC = 10:29 Paris): message (rocBLAS `gemvt_warp_reduce` for 2..8 tokens and one query, "a product fma(a, x, 0) per lane and the 32-lane shuffle-down sum", checked bit for bit against hipBLAS on gfx1030 for 3 and 5 states); `ggml/src/ggml-cuda/mixprep.cu`, `mixprep.cuh` (`out_order`), `ggml-cuda.cu` match logic.
[^c2]: sixvolts/llama-navi21-furnace commit [`4b69b090cb64e2804b58819740a056d6960d5f91`](https://github.com/sixvolts/llama-navi21-furnace/commit/4b69b090cb64e2804b58819740a056d6960d5f91) (2026-11-26 09:36 UTC = 10:36 Paris): "the 2..8 token (gemvt) order only with ROCm 7.1"; F32 cuBLAS compute helper; comment "The fma keeps each product rounded on its own (a plain product could be contracted into the tree)".
[^c2-gate]: `ggml/src/ggml-cuda/ggml-cuda.cu` @ `4b69b090cb64e2804b58819740a056d6960d5f91` L5268-L5279 (`GGML_CUDA_NO_MIX_ATTN_ODD`, `S != 3 && S != 5`, `ggml_cuda_cublas_f32()`, `HIP_VERSION_MAJOR == 7 && HIP_VERSION_MINOR == 1`, `T > 8 || nq != 1 || !GGML_CUDA_CC_IS_RDNA2(cc)`). <https://github.com/sixvolts/llama-navi21-furnace/blob/4b69b090cb64e2804b58819740a056d6960d5f91/ggml/src/ggml-cuda/ggml-cuda.cu#L5268-L5279>
[^c-kernel]: `ggml/src/ggml-cuda/mixprep.cu` @ `4b69b090cb64e2804b58819740a056d6960d5f91` L94 (`__launch_bounds__(1024, 1) mix_attn_f32`), L107-L110 (static `s_scale`, `s_red`, `s_p`; dynamic `s_x`), L241 (`for (int e = tid; e < E; e += 1024)`), L255-L325 (`out_order` 1 / 2 / 0 bodies). <https://github.com/sixvolts/llama-navi21-furnace/blob/4b69b090cb64e2804b58819740a056d6960d5f91/ggml/src/ggml-cuda/mixprep.cu#L94-L325>
[^c-launch]: `mixprep.cu` @ `4b69b090cb64e2804b58819740a056d6960d5f91` L330-L331 (`grid(a.ntok, 1, 1)`, `smem = nstates*ncols*sizeof(float)`); `mixprep.cuh` same SHA L5 (`MAX_STATES 8`), L92 (`MAX_Q 8`), L95 (`GGML_CUDA_MIX_ATTN_MAX_SMEM (48*1024)` on HIP). <https://github.com/sixvolts/llama-navi21-furnace/blob/4b69b090cb64e2804b58819740a056d6960d5f91/ggml/src/ggml-cuda/mixprep.cuh#L90-L96>
[^rb-dispatch]: ROCm/rocm-libraries tag `rocm-7.1.1` = [`f322e9ab6100cc638959e2caf636043faec9124e`](https://github.com/ROCm/rocm-libraries/tree/f322e9ab6100cc638959e2caf636043faec9124e): `projects/rocblas/library/src/blas2/rocblas_gemv_kernels.cpp` L200-L201 (`is_arch_10_or_11_or_12` from `getArchMajor()`), L745-L755 ("warp reduction for gfx1030": `is_float && (m < … || n < sgemvt_gfx_arch_10_11_12_threshold)`, `NB = 256`, `gemvt_grid(n, 1, batches)`); `rocblas_level2_threshold.hpp` L37 (`= 4000`). <https://github.com/ROCm/rocm-libraries/blob/f322e9ab6100cc638959e2caf636043faec9124e/projects/rocblas/library/src/blas2/rocblas_gemv_kernels.cpp#L745-L755>
[^rb-calc]: same tree, `projects/rocblas/library/src/blas2/gemv_device.hpp` L1251-L1310 (`rocblas_gemvt_reduce_kernel_calc`: `Tex res = 0`, `res += A[m_full] * x[…]` for `tx + m_full < m`, `rocblas_dot_block_reduce<WARP_32, NB_X>`), L1759 (`rocblas_gemvt_warp_reduce_kernel`). <https://github.com/ROCm/rocm-libraries/blob/f322e9ab6100cc638959e2caf636043faec9124e/projects/rocblas/library/src/blas2/gemv_device.hpp#L1251-L1310>
[^rb-reduce]: same tree, `projects/rocblas/library/src/blas1/rocblas_reduction.hpp` L41-L52 (`rocblas_wavefront_reduce`: `val += __shfl_down(val, offset)`, offset N/2 → 1), L127-L155 (`rocblas_dot_block_reduce`: `__shared__ T psums[WARP]`, two `__syncthreads`, second `wavefront_reduce<NB/WARP>`). <https://github.com/ROCm/rocm-libraries/blob/f322e9ab6100cc638959e2caf636043faec9124e/projects/rocblas/library/src/blas1/rocblas_reduction.hpp#L127-L155>
[^rb-head]: ROCm/rocm-libraries `develop` at [`e671a5b035fc3ee5b208d664d327f3c7181dca85`](https://github.com/ROCm/rocm-libraries/tree/e671a5b035fc3ee5b208d664d327f3c7181dca85) (2026-12-04): `rocblas_gemv_kernels.cpp` L951-L998 (same arch/threshold test; `rocblas_limit_grid_x`, `rocblas_gemvt_xs_warp_reduce_kernel` when `x_stride`); `gemv_device.hpp` L1319 (`rocblas_gemvt_reduce_kernel_calc`), L2038 (kernel). <https://github.com/ROCm/rocm-libraries/blob/e671a5b035fc3ee5b208d664d327f3c7181dca85/projects/rocblas/library/src/blas2/rocblas_gemv_kernels.cpp#L951-L998>
[^h2304]: opengfx1030/vllm-rdna `tests/kernels/core/test_inkling2_glue_rdna2.py` @ `93c59de2b50ccea1b26f299e2ac5713861ffb2e3` L1541 (`T, G, R, H = 5, 3, 64, 2304`), as cited in [inkling2-mini-hip.md](../../kernels/models/inkling2-mini-hip.md). Used only as a plausible E. <https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/tests/kernels/core/test_inkling2_glue_rdna2.py#L1541>
[^probe]: [probes/blas-order-replay-2026-12-04/](../../probes/blas-order-replay-2026-12-04/README.md) `results.txt`, `out_order2_S3_tail.s`. Run 2026-12-04 on the box with Debian hipcc 5.7.1 (HIP 5.7.31921, Debian clang 17.0.6), `-O3 --offload-arch=gfx1030 --save-temps`. Kernel body verbatim from `4b69b090cb64e2804b58819740a056d6960d5f91` `mixprep.cu` L93-L327 plus compile-time `out_order`. `gemvt_wr_replica` is a hand replica of [^rb-calc] + [^rb-reduce]. Compile-only; no GPU.
[^model]: [probes/blas-order-replay-2026-12-04/order_model.c](../../probes/blas-order-replay-2026-12-04/order_model.c) → `order_model.out` (200,000 trials per S = 2…8, host binary32 RNE, `-ffp-contract=off`, explicit `fmaf`). Models lane pairing and leaf only; not silicon; denormal mode and NaN payloads not modelled.
