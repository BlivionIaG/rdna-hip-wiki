---
title: "FP32 divide / reciprocal lowering vs effective occupancy (gfx1030)"
updated: 2026-12-08
sources:
  - https://github.com/llvm/llvm-project/blob/d5f6842f3e0cdd475fbe05081b245c897f5b4705/clang/lib/Headers/__clang_hip_math.h
  - https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/clang/include/clang/Basic/CodeGenOptions.def
  - https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/clang/lib/CodeGen/CGExpr.cpp
  - https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp
  - https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/llvm/lib/Target/AMDGPU/SIISelLowering.cpp
  - https://github.com/opengfx1030/vllm-rdna/tree/c534871d9f5023874f28d1007b82b4fbdc04dfba
---

# FP32 divide / reciprocal lowering vs effective occupancy (gfx1030)

Lock: **In HIP device code, a plain FP32 `a / b` is correctly rounded by default, and `__fdividef(a, b)` is the same `a / b`.** It is not the fast approximate divide that CUDA's `__fdividef` gives. On gfx1030 each such divide lowers to the full sequence: `v_div_scale_f32` ×2, `v_rcp_f32`, 5 FMAs, `v_div_fmas_f32` and `v_div_fixup_f32` (28 instructions for a one-divide kernel, against 20 for `a * __builtin_amdgcn_rcpf(b)`). Under `-fgpu-flush-denormals-to-zero` it also gets an `s_denorm_mode 15` / `s_denorm_mode 12` pair around the Newton steps.[^hdr][^cgo][^cgexpr][^probe] Divide lowering is not a PIX / `llvm-calc-occupancy` MaxWaves input. The costs are VALU issue slots inside a held slot and, when many divides are unrolled, live VGPRs: in the probe, 8 divides by one row sum took **51 VGPRs**, against **16** for one hoisted `1/l` and 8 multiplies.[^probe]

Does **not** change extras HIP or any UNC card. The extras tip's own `rdna2` kernels already use `__builtin_amdgcn_rcpf` / `__builtin_amdgcn_rsqf` / `__frsqrt_rn` on their hot reciprocal paths, and the GQA prefill epilogue hoists `1/l`.[^extras] No tok/s. Do not restate the FA pin.

Date: **2026-12-08** Europe/Paris.

Companions: [trans-occupancy.md](trans-occupancy.md) (`v_rcp` / `v_rsq` are ¼-rate TRANS ops), [constant-bus-occupancy.md](constant-bus-occupancy.md) (`v_div_fmas` reads VCC implicitly), [vgpr-occupancy.md](vgpr-occupancy.md) (granule-16 ladder), [dot-issue-occupancy.md](dot-issue-occupancy.md), [../hip-craft/hip-craft.md](../hip-craft/hip-craft.md).

## 1. Who decides the lowering

| Layer | Rule | Source |
|---|---|---|
| HIP header | `__fdividef(x, y)` returns `__x / __y`. `fdividef` does too. `__frcp_rn(x)` is `1.0f / __x` on the non-OCML path (`__ocml_div_rte_f32(1.0f, x)` on the other). `__frsqrt_rn(x)` is `__builtin_amdgcn_rsqf(x)`, so it is the raw `v_rsq_f32`. | [^hdr] |
| clang option | `HIPCorrectlyRoundedDivSqrt` defaults to **1**. `-fno-hip-fp32-correctly-rounded-divide-sqrt` clears it. | [^cgo] |
| clang codegen | Only with the option cleared, `SetDivFPAccuracy` attaches `!fpmath 2.5` (ulp) to f32 `fdiv`, and `SetSqrtFPAccuracy` attaches `!fpmath 3.0` to `sqrt`. With the default, there is no `!fpmath`, so the divide must be correctly rounded. | [^cgexpr] |
| `AMDGPUCodeGenPrepare` | `1/x` → `rcp(x)` when f32 denormals are flushed or `afn` is set. `a/b` → `a*rcp(b)` with `arcp`/`afn`. `a/b` → `fdiv.fast` only when `!fpmath >= 2.5` **and** denormals are flushed. Otherwise a 2-ulp `frexp` + `rcp` + `ldexp` expansion handles denormals. | [^cgp] |
| `SITargetLowering::LowerFDIV32` | The correctly rounded path is `div_scale`/`rcp`/FMA/`div_fmas`/`div_fixup`. If the function's f32 denormal mode is flush, it switches denormals on (`S_DENORM_MODE`) around the FMA chain and back off afterwards. | [^sisel] |

## 2. Probe (2026-12-08)

Compile-only, `--offload-arch=gfx1030 -O3`, 256-thread kernels, one element per lane, 0 LDS. Two compilers: box hipcc 5.7.1 (clang 17, real HIP headers) and Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0, header-free path). Both gave **identical** VGPR, LDS and instruction counts for every kernel and flag set except `k4` (see below). SGPR 9 everywhere (14 for `k6` under `ftz`). LDS 0, scratch 0, **Occupancy 16 waves/SIMD in every row**.[^probe]

Default flags (ROCm 7.14.0 = hipcc 5.7.1):

| Kernel | VGPR | Insts | `div_scale` / `div_fmas` / `div_fixup` | `rcp` | `rsq` |
|---|---|---|---|---|---|
| k0 `a/b` | 9 | 28 | 2 / 1 / 1 | 1 | 0 |
| k1 `__fdividef(a,b)` | 9 | 28 | 2 / 1 / 1 | 1 | 0 |
| k2 `a*__builtin_amdgcn_rcpf(b)` | 5 | 20 | 0 | 1 | 0 |
| k3 `1.0f/x` | 8 | 24 | 2 / 1 / 1 | 1 | 0 |
| k4 `1.0f/sqrtf(x)` | 8 | 40 | 2 / 1 / 1 | 1 | 0 (+1 `v_sqrt`) |
| k5 `__builtin_amdgcn_rsqf(x)` | 4 | 14 | 0 | 0 | 1 |
| k6 8× `acc[j]/l` | **51** | 118 | 16 / 8 / 8 | 8 | 0 |
| k7 `r=1/l`, 8× `acc[j]*r` | 16 | 43 | 2 / 1 / 1 | 1 | 0 |

Flag sweep (instructions / VGPR, ROCm 7.14.0):

| Kernel | default | `-fno-hip-fp32-correctly-rounded-divide-sqrt` | + `-fgpu-flush-denormals-to-zero` | `-fgpu-flush-denormals-to-zero` only | `-ffast-math` |
|---|---|---|---|---|---|
| k0 `a/b` | 28 / 9 | 26 / 6 (`frexp`×4 + `rcp` + `ldexp`) | 24 / 5 (`fdiv.fast`: `rcp` + range-check `v_mul`) | **30** / 9 (+2 `s_denorm_mode`) | 20 / 5 (`rcp` + mul) |
| k3 `1/x` | 24 / 8 | 18 / 4 | 14 / 4 (bare `v_rcp`) | 26 / 8 | 14 / 4 |
| k4 `1/sqrtf` | 40 / 8 | 19 / 4 (`v_rsq` + 2 `ldexp` on 7.14; `v_sqrt` + `v_rcp` on 5.7.1) | 14 / 4 (bare `v_rsq`) | 41 / 8 | 14 / 4 on 7.14 (30 / 8 on 5.7.1) |
| k6 8× `/l` | 118 / **51** | 67 / 20 (one `rcp`, 18 `frexp`, 8 `ldexp`) | 44 / 12 | 128 / 16 (16 `s_denorm_mode`) | 33 / 11 |
| k7 hoisted `1/l` | 43 / 16 | 37 / 12 | 33 / 11 | 45 / 16 | 33 / 11 |

Read:

- **`__fdividef` gives no speedup in HIP.** k0 and k1 are byte-identical in every flag set. A CUDA port that relies on `__fdividef` for a fast divide gets the full IEEE sequence on gfx1030.[^hdr][^probe]
- **FTZ alone makes divides cost more, not less.** With denormals flushed but the default correctly rounded divide kept, each divide gets an extra `s_denorm_mode` pair (k6: 16 extra SALU ops). The probe also shows k6 dropping from 51 to 16 VGPRs in that mode. Our reading is that the mode writes serialize the unrolled divides, so fewer are in flight at once; that is inferred from the ISA, not documented.[^sisel][^probe]
- **Only arithmetic flags or explicit builtins reach `v_rcp` / `v_rsq`.** The paths are `-fno-hip-fp32-correctly-rounded-divide-sqrt` together with FTZ, `-ffast-math`, or the builtins `__builtin_amdgcn_rcpf` / `__builtin_amdgcn_rsqf` / `__frsqrt_rn`. The builtins are per call site and leave the rest of the translation unit IEEE.[^cgp][^probe]
- **Occupancy did not move in this toy.** 51 VGPRs still round to 64, which is 16 waves/SIMD on the granule-16 ladder ([vgpr-occupancy.md](vgpr-occupancy.md)). In a kernel already near a rung (64→65 halves waves from 16 to 8), unrolled per-element divides are exactly the kind of live-range spike that buys the next granule.

## 3. Take / Leave / Import

| Verdict | What |
|---|---|
| **Take (Now)** | Grep check for new gfx1030 HIP: there should be no `/` or `__fdividef` with a runtime denominator inside a K or N loop or an unrolled epilogue. Hoist `r = 1/l` once, or use `__builtin_amdgcn_rcpf` where ~1 ulp is acceptable (the input must not be denormal; `v_rcp_f32` flushes denormal inputs).[^cgp][^probe] |
| **Take (Now)** | `rsqrt` for norms: use `__builtin_amdgcn_rsqf` / `__frsqrt_rn` (raw `v_rsq_f32`). `1.0f/sqrtf(x)` is 40 instructions under default flags.[^hdr][^probe] |
| **Leave (Now)** | Do not flip `-fgpu-flush-denormals-to-zero` on a TU on its own to "speed up math". Without `-fno-hip-fp32-correctly-rounded-divide-sqrt` it **adds** `s_denorm_mode` pairs to every divide.[^sisel][^probe] |
| **Leave (Now)** | No global `-ffast-math` / `-fno-hip-fp32-correctly-rounded-divide-sqrt` on extras. They change every divide and sqrt in the TU, including host-side-visible reference paths and the scale math (`amax/127` style) where exact rounding matters for requant. Per-site builtins give the same ISA. |
| **Later** | Device-side sigmoids written `1.f / (1.f + expf(-x))` in some extras `rdna2` files (e.g. `mono_k2_rdna2.cu`, `gdn_prefill_prep_rdna2.cu`) take the full divide. Sibling files (`gemm_w8a8_i8_rdna2.cu`, `hc_prefill_rdna2.cu`) already use `__builtin_amdgcn_rcpf(1.f + __expf(-x))`. The difference is a few VALU ops per element on epilogue / elementwise paths, not on a DOT loop, so this is not a card. It could ride along if one of those files is edited for another reason.[^extras] |
| **Dead** | Treating `__fdividef` as a fast-divide knob on ROCm. |

## Sources

1. LLVM HIP math header `__clang_hip_math.h` at llvm-project `d5f6842f3e0cdd475fbe05081b245c897f5b4705`, lines 193–204 (`__fdiv_rn`, `__fdividef`), 248–272 (`__frcp_rn`, `__frsqrt_rn`, `__fsqrt_rn`), 413 (`fdividef`).
2. clang `CodeGenOptions.def` line 206 and `CGExpr.cpp` lines 7420–7461 (`SetSqrtFPAccuracy` / `SetDivFPAccuracy`) at llvm-project `d894eac40963c3bb698bf28b0505fe305c50e24f`.
3. `AMDGPUCodeGenPrepare.cpp` lines 494–560 and 738–875 (`optimizeWithRcp`, `optimizeWithFDivFast`), and `SIISelLowering.cpp` lines 13984–14115 (`LowerFDIV32`, `getSPDenormModeValue`), at llvm-project `d894eac40963c3bb698bf28b0505fe305c50e24f`.
4. Probe [`probes/fdiv-lowering-2026-12-08/`](../../probes/fdiv-lowering-2026-12-08/README.md): hipcc 5.7.1 (box) and Compiler Explorer `clang-rocm-71400`, saved `.s` / `.ll` and parser output.
5. opengfx1030/vllm-rdna `rdna_extras` tip `c534871d9f5023874f28d1007b82b4fbdc04dfba` (read 2026-12-08), grep only.

[^hdr]: llvm/llvm-project [`d5f6842f3e0cdd475fbe05081b245c897f5b4705`](https://github.com/llvm/llvm-project/blob/d5f6842f3e0cdd475fbe05081b245c897f5b4705/clang/lib/Headers/__clang_hip_math.h#L193-L272): `__fdividef(float __x, float __y) { return __x / __y; }` (L204); `__frcp_rn` = `1.0f / __x` on the non-OCML path (L255); `__frsqrt_rn` = `__builtin_amdgcn_rsqf(__x)` (L259); `fdividef` = `__x / __y` (L413). The box hipcc 5.7.1 header (`/usr/lib/llvm-17/lib/clang/17/include/__clang_hip_math.h` L594) has the same `__fdividef` body.
[^cgo]: llvm/llvm-project [`d894eac40963c3bb698bf28b0505fe305c50e24f`](https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/clang/include/clang/Basic/CodeGenOptions.def#L206): `CODEGENOPT(HIPCorrectlyRoundedDivSqrt, 1, 1, Benign) ///< -fno-hip-fp32-correctly-rounded-divide-sqrt`.
[^cgexpr]: llvm/llvm-project [`d894eac40963c3bb698bf28b0505fe305c50e24f`](https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/clang/lib/CodeGen/CGExpr.cpp#L7442-L7461): `SetDivFPAccuracy` sets 2.5 ulp for f32 only when `HIP && CUDAIsDevice && !HIPCorrectlyRoundedDivSqrt`; sqrt gets 3.0 ulp (L7425–7438). The probe IR `ce_clang-rocm-71400_nocr.ll` has `fdiv ... !fpmath !10` with `!10 = !{float 2.500000e+00}`; the default `.ll` has no `!fpmath`.
[^cgp]: llvm/llvm-project [`d894eac40963c3bb698bf28b0505fe305c50e24f`](https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp#L738-L830): "rcp_f32 is accurate for !fpmath >= 1.0ulp and denormals are flushed"; `1/x -> rcp(x)` when `HasFP32DenormalFlush || FMF.approxFunc()`; `fdiv.fast` requires `ReqdAccuracy >= 2.5` and (`HasFP32DenormalFlush` or numerator ±1); the 2-ulp `frexp` expansions are at L494–543.
[^sisel]: llvm/llvm-project [`d894eac40963c3bb698bf28b0505fe305c50e24f`](https://github.com/llvm/llvm-project/blob/d894eac40963c3bb698bf28b0505fe305c50e24f/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L13994-L14115): `LowerFDIV32` builds `DIV_SCALE` / `RCP` / FMA chain / `DIV_FMAS` / `DIV_FIXUP` and, when the f32 mode is not "flush none", wraps the FMA chain in `DENORM_MODE` (enable, then restore) on subtargets with `hasDenormModeInst()`. The probe `ce_clang-rocm-71400_ftz.s` `k0_div` shows `s_denorm_mode 15` … `s_denorm_mode 12`.
[^probe]: This repo, [`probes/fdiv-lowering-2026-12-08/`](../../probes/fdiv-lowering-2026-12-08/README.md): `results_rocm714.txt`, `results_hipcc571.txt`, `ce_clang-rocm-71400_*.s`, `h571_*.s`. Compile-only on 2026-12-08; occupancy is the compiler's `; Occupancy:` comment (16 in every row).
[^extras]: opengfx1030/vllm-rdna [`c534871d9f5023874f28d1007b82b4fbdc04dfba`](https://github.com/opengfx1030/vllm-rdna/tree/c534871d9f5023874f28d1007b82b4fbdc04dfba) (`rdna_extras` tip read 2026-12-08): `csrc/rocm/int4_fp16_kv_cache.cu:45` and `csrc/rocm/qsa_kvstream_rdna2.cu:93` `__builtin_amdgcn_rcpf(s)`; `csrc/rocm/gdn_decode_rdna2.cu:469-470` `__frsqrt_rn`; `csrc/rocm/gemm_w8a8_i8_rdna2.cu:103` and `csrc/rocm/hc_prefill_rdna2.cu:73` `__builtin_amdgcn_rcpf(1.f + __expf(-x))`; `csrc/rocm/fa_rdna2_prefill_gqa.cuh:728` hoisted `inv_l = 1.0f / l`; `csrc/rocm/mono_k2_rdna2.cu:219` and `csrc/rocm/gdn_prefill_prep_rdna2.cu:336` `1.f / (1.f + expf(...))`. No `-ffast-math` / `-fgpu-flush-denormals-to-zero` / `-fno-hip-fp32-correctly-rounded-divide-sqrt` in `CMakeLists.txt`, `cmake/*.cmake` or `setup.py`.
