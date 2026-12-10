---
title: "FP32 exp / exp2 / log lowering vs effective occupancy (gfx1030)"
updated: 2026-12-10
sources:
  - https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Headers/__clang_hip_math.h
  - https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Driver/ToolChains/Clang.cpp
  - https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Frontend/InitPreprocessor.cpp
  - https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp
  - https://github.com/opengfx1030/vllm-rdna/tree/151e579b25d04ac15afa8f1063869836005d8baf
---

# FP32 exp / exp2 / log lowering vs effective occupancy (gfx1030)

Lock: **In HIP device code on gfx1030, only `__expf(x)` and `__builtin_amdgcn_exp2f(x)` are a bare `v_exp_f32` (plus one multiply for `__expf`).** Plain `expf` is always the accurate path: a two-constant `log2e` split, `v_rndne`, `v_cvt_i32`, `v_exp_f32`, `v_ldexp_f32`, and two compare/select pairs for underflow and overflow (26 instructions for a one-exp kernel against 14 for the raw builtin). Plain `exp2f` adds a denormal-output scaling (`x < -126` → `+64`, then `ldexp −64`: 19 instructions) unless denormals are flushed. `-fgpu-flush-denormals-to-zero` makes `exp2f`/`log2f` bare but does **not** make `expf` cheaper.[^hdr][^isel][^probe] Exp/log lowering is not a PIX / `llvm-calc-occupancy` MaxWaves input. The cost is VALU slots inside a held slot and, when unrolled across a softmax row, live VGPRs: a 16-score row per lane took **60 VGPRs** with `expf` against **20–21** with `__expf` / `__builtin_amdgcn_exp2f` (35 with default `exp2f`).[^probe]

Does **not** change extras HIP or any UNC card (flagged as a Later candidate in §4). No tok/s. Do not restate the FA pin.

Date: **2026-12-10** Europe/Paris.

Companions: [trans-occupancy.md](trans-occupancy.md) (`v_exp_f32` / `v_log_f32` are ¼-rate TRANS ops), [vgpr-occupancy.md](vgpr-occupancy.md) (granule ladder), [constant-bus-occupancy.md](constant-bus-occupancy.md) (the literal constants `0x3fb8aa3b`, `0xc2ce8ed0`, `0x42b17218` each take the one-literal slot), [../hip-craft/hip-craft.md](../hip-craft/hip-craft.md). Sibling lowering page on idle branch `idle/fdiv-lowering-2026-12-08` (`silicon/occupancy/fdiv-lowering-occupancy.md`).

## 1. Who decides the lowering

| Layer | Rule | Source |
|---|---|---|
| HIP header | `expf(x)` = `__builtin_expf(x)` and `exp2f(x)` = `__builtin_exp2f(x)` unconditionally. `__expf(x)` = `__builtin_amdgcn_exp2f(0x1.715476p+0f * x)` (raw `v_exp_f32`). `__log2f(x)` = `__builtin_amdgcn_logf(x)` (raw `v_log_f32`), but **`__logf(x)` = `__builtin_logf(x)`**, the same accurate path as `logf`. `logf` / `log2f` switch to `__logf` / `__log2f` only under `__CLANG_GPU_APPROX_TRANSCENDENTALS__`. | [^hdr] |
| clang driver | `-fgpu-approx-transcendentals` defaults to the `-ffast-math` setting, so the macro above is defined only with `-ffast-math` or the explicit flag. | [^drv] |
| `lowerFEXP` (`llvm.exp.f32`) | With `afn`: `exp2(x * log2e)`, plus a `x < -0x1.5d58a0p+6` input-scale select pair when f32 denormals are not flushed. Without `afn`: the accurate range-reduced path. Denormal mode does not select between the two. | [^isel] |
| `lowerFEXP2` (`llvm.exp2.f32`) | Bare `AMDGPUISD::EXP` when the f32 denormal input mode is preserve-sign (FTZ) or the input is known non-denormal; otherwise `x < -0x1.f8p+6` selects `+64` on the input and `2^-64` on the output. | [^isel] |
| `LowerFLOG2` / `LowerFLOGCommon` | Same pattern for log: an input `ldexp +32` scaling for denormal inputs unless flushed; `logf` adds the `ln2` hi/lo split and an `|x| < inf` select. | [^isel] |

## 2. Probe (2026-12-10)

Compile-only, Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0), `-x hip --offload-arch=gfx1030 --cuda-device-only -O3 -S`, header-free path whose bodies copy the upstream header. 256-thread kernels, 0 LDS, 0 scratch, **Occupancy 16 waves/SIMD in every row** (compiler `; Occupancy:` comment). SGPR 9 except where noted.[^probe]

Single op, default flags:

| Kernel | VGPR | Insts | Sequence |
|---|---|---|---|
| e0 `expf` | 6 | 26 | `v_mul`, `v_fma`, `v_rndne`, `v_fmamk`, `v_sub`, `v_add`, `v_cvt_i32`, `v_exp`, `v_ldexp`, 2× (`v_cmp` + `v_cndmask`) |
| e1 `__expf` | 4 | 15 | `v_mul 0x3fb8aa3b`, `v_exp` |
| e2 `exp2f` | 4 | 19 | `v_cmp < -126`, 2× `v_cndmask`, `v_add`, `v_exp`, `v_ldexp` |
| e3 `__builtin_amdgcn_exp2f` | 4 | 14 | `v_exp` |
| l0 `logf` / l1 `__logf` | 5 | 25 | identical: scale-in `ldexp`, `v_log`, `ln2` hi/lo FMA, 3 selects |
| l2 `log2f` | 4 | 19 | scale-in `ldexp`, `v_log`, `v_sub` |
| l3 `__builtin_amdgcn_logf` | 4 | 14 | `v_log` |

Softmax row, 16 scores per lane (max → exp → sum → `rcpf` → 16 stores), VGPR / instructions:

| Kernel | default | `-fgpu-flush-denormals-to-zero` | `-fapprox-func` | `-ffast-math` |
|---|---|---|---|---|
| s0 `expf(t*scale)` | **60** / 329 | **60** / 329 | 34 / 234 (SGPR 22) | 34 / 210 (SGPR 22) |
| s1 `__expf(t*scale)` | 20 / 153 | 20 / 153 | 20 / 153 | 21 / 114 |
| s2 `exp2f(t*scale_log2e)` | 35 / 219 (SGPR 22) | 21 / 138 | 35 / 219 | 35 / 195 |
| s3 `__builtin_amdgcn_exp2f(t*scale_log2e)` | 21 / 138 | 21 / 138 | 21 / 138 | 21 / 114 |

Read:

- **`expf` is the expensive spelling, and FTZ does not help it.** The accurate `lowerFEXP` path is chosen on `afn`, not on denormal mode; s0 is byte-for-byte the same 60 VGPR / 329 instructions with and without `-fgpu-flush-denormals-to-zero`.[^isel][^probe]
- **`exp2f` is cheap only under FTZ.** Under default (IEEE denormal) mode each `exp2f` carries a compare, two selects, an add and an `ldexp`; across a 16-wide row that is +14 VGPRs and +81 instructions over the raw builtin. With FTZ it is the raw builtin.[^isel][^probe]
- **`__logf` is not a fast log.** Unlike `__expf`, it is the same 25-instruction accurate path as `logf` (upstream header body). The fast log is `__log2f` / `__builtin_amdgcn_logf` (× `ln2` if natural log is needed).[^hdr][^probe]
- **`-ffast-math` also drops the max's NaN handling** (s1/s3 lose all 15 `v_cmp`+`v_cndmask` of the `v > m` scan: 114 instructions). That is the max loop, not exp, and is a TU-wide semantic change.[^probe]
- **Occupancy did not move in this toy.** 60 VGPRs still round inside the 64-VGPR rung, so 16 waves/SIMD on the granule ladder ([vgpr-occupancy.md](vgpr-occupancy.md)). In a kernel already near a rung, the ~40-VGPR spread between `expf` and `__expf` on an unrolled row is exactly what buys the next granule.

## 3. Take / Leave / Import

| Verdict | What |
|---|---|
| **Take (Now)** | For softmax / online-softmax probabilities in new gfx1030 HIP, prescale scores by `scale·log2e` once and call `__builtin_amdgcn_exp2f(s - m)` (or `__expf`). Outputs below 2^-126 become 0 instead of a denormal; for probabilities relative to the running max that is harmless. Keep the existing `== -INFINITY ? 0 :` guards: they cover a fully masked row where `s - m` is `-inf - (-inf)` = NaN, which no exp spelling fixes (unsourced for `v_exp_f32` special-value behaviour; not probed on silicon).[^isel][^probe] |
| **Take (Now)** | Natural log in fast paths: `__builtin_amdgcn_logf(x) * 0x1.62e430p-1f`, **not** `__logf` (which is the accurate path in HIP). Keep `logf` where the result is exported (LSE written for a combine kernel or a reference check).[^hdr][^probe] |
| **Leave (Now)** | No TU-wide `-ffast-math` / `-fapprox-func` / `-fgpu-flush-denormals-to-zero` on extras to "speed up exp". FTZ alone does nothing for `expf`; fast-math changes NaN/inf handling of every compare in the TU (the max scan above). Per-site builtins give the same ISA. |
| **Leave (Now)** | Do not read CUDA's `__expf` / `__logf` semantics into HIP by symmetry: in HIP `__expf` is fast, `__logf` is not.[^hdr] |
| **Dead** | Expecting `exp2f` to be a bare `v_exp_f32` under default HIP flags. |

## 4. Extras check (grep only, `rdna_extras` tip `151e579b`)

No change made. Flagged as **Later**, not a card:

- `fa_rdna2_prefill_gqa.cuh` (GQA prefill, `__launch_bounds__(256, 1)`) and `int8_fp16_kv_cache.cu` (INT8 prefill + split-K decode) and `fa_rdna2_int4.cu` already score in base 2 but call **`exp2f`**, so under the default denormal mode each call carries the 5-op scaling seen in e2/s2. Two to three exps per row per KV step, so the VGPR effect is bounded; swapping to `__builtin_amdgcn_exp2f` is a mechanical candidate if one of those files is edited for another reason.[^extras]
- `fa_rdna2_decode.cu` (legacy decode + `fa_decode_paged_splitk_gqa_kernel_256`) and `rdna/dsv4/sparse_mla_decode.cu` call plain **`expf`** in the online-softmax update and the split-K combine: the full accurate path (e0/s0). The INT4/INT8 decode siblings already moved to base-2 scoring.[^extras]
- `inkling2_attn_rdna2.cu` uses **`__expf`** throughout (35 sites): already the raw `v_exp` path.[^extras]
- No `-ffast-math`, `-fgpu-flush-denormals-to-zero`, `-fapprox-func` or `-fgpu-approx-transcendentals` in `CMakeLists.txt`, `cmake/`, `setup.py` or `csrc/rocm`, so the default-flag columns above are the ones that apply.[^extras]

No UNC card changes: nothing here alters an LDS/VGPR lock, `__launch_bounds__`, or a numerics contract on the extras tip.

## Sources

1. LLVM HIP math header `__clang_hip_math.h` at llvm-project `bb8b6e5dd1f6bc9f04611dad29e1d15475713a91`.
2. clang driver `Clang.cpp` and `InitPreprocessor.cpp` at the same SHA (`-fgpu-approx-transcendentals` default and macro).
3. `AMDGPUISelLowering.cpp` at the same SHA (`needsDenormHandlingF32`, `LowerFLOG2`, `LowerFLOGCommon`, `lowerFEXP2`, `lowerFEXPUnsafe`, `lowerFEXP`).
4. Probe [`probes/exp-log-lowering-2026-12-10/`](../../probes/exp-log-lowering-2026-12-10/README.md): Compiler Explorer `clang-rocm-71400`, saved `.s` / `.ll` and parser output.
5. opengfx1030/vllm-rdna `rdna_extras` tip `151e579b25d04ac15afa8f1063869836005d8baf` (read 2026-12-10), grep only.

[^hdr]: llvm/llvm-project [`bb8b6e5dd1f6bc9f04611dad29e1d15475713a91`](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Headers/__clang_hip_math.h#L43-L48) `__FAST_OR_SLOW` keyed on `__CLANG_GPU_APPROX_TRANSCENDENTALS__`; [L170–173](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Headers/__clang_hip_math.h#L170-L173) `__expf` = `__builtin_amdgcn_exp2f(__log2_e * __x)`; [L293–296](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Headers/__clang_hip_math.h#L293-L296) `__log2f` = `__builtin_amdgcn_logf`, `__logf` = `__builtin_logf`; [L398–401](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Headers/__clang_hip_math.h#L398-L401) `exp2f` / `expf` = `__builtin_exp2f` / `__builtin_expf`; [L498–504](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Headers/__clang_hip_math.h#L498-L504) `log2f` / `logf` via `__FAST_OR_SLOW`. ROCm 7.14.0's shipped header was not inspected (CE has no ROCm runtime for this compiler); the probe copies these upstream bodies.
[^drv]: llvm/llvm-project [`bb8b6e5dd1f6bc9f04611dad29e1d15475713a91`](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Driver/ToolChains/Clang.cpp#L8494-L8500): `UseApproxTranscendentals = Args.hasFlag(OPT_ffast_math, OPT_fno_fast_math, false)`, overridable by `-f[no-]gpu-approx-transcendentals`; [`InitPreprocessor.cpp` L1508–1509](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/clang/lib/Frontend/InitPreprocessor.cpp#L1508-L1509) defines `__CLANG_GPU_APPROX_TRANSCENDENTALS__`.
[^isel]: llvm/llvm-project [`bb8b6e5dd1f6bc9f04611dad29e1d15475713a91`](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L2638-L2650) `allowApproxFunc` = `Flags.hasApproximateFuncs()`, `needsDenormHandlingF32` = not known-non-denormal and f32 input mode ≠ PreserveSign; [L2692](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L2692) `LowerFLOG2`, [L2733](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L2733) `LowerFLOGCommon`; [L2988–3040](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L2988-L3040) `lowerFEXP2` ("v_exp_f32 is good enough for OpenCL, except it doesn't handle denormals"; `x < -0x1.f80000p+6f` → `+64` / `×2^-64`); [L3042–3070](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L3042-L3070) `lowerFEXPUnsafe` (`exp2(x*log2e)`, `-0x1.5d58a0p+6f` threshold); [L3146–3161](https://github.com/llvm/llvm-project/blob/bb8b6e5dd1f6bc9f04611dad29e1d15475713a91/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L3146-L3161) `lowerFEXP` takes the unsafe path only on `allowApproxFunc`. This is upstream main; the ROCm 7.14.0 asm in the probe matches these shapes instruction for instruction (e.g. `0xc2fc0000` = −126, `0x42800000` = 64, `0xffffffc0` = −64 in e2).
[^probe]: This repo, [`probes/exp-log-lowering-2026-12-10/`](../../probes/exp-log-lowering-2026-12-10/README.md): `results_rocm714.txt`, `ce_clang-rocm-71400_{default,ftz,afn,fastmath}.s`, `.ll` for `default` / `ftz` / `fastmath` (default IR: `@llvm.exp.f32` and `@llvm.exp2.f32` with `contract` only; fast-math IR: `call fast`). Compile-only on 2026-12-10; occupancy is the compiler's `; Occupancy:` comment (16 in every row).
[^extras]: opengfx1030/vllm-rdna [`151e579b25d04ac15afa8f1063869836005d8baf`](https://github.com/opengfx1030/vllm-rdna/tree/151e579b25d04ac15afa8f1063869836005d8baf) (`rdna_extras` tip read 2026-12-10): `csrc/rocm/fa_rdna2_prefill_gqa.cuh:281-284,315-318` `exp2f`; `csrc/rocm/int8_fp16_kv_cache.cu:432,450,950-953,976-979` `exp2f`; `csrc/rocm/fa_rdna2_int4.cu:218,235` `exp2f`; `csrc/rocm/fa_rdna2_decode.cu:137,140,319,337,396` `expf`; `csrc/rocm/rdna/dsv4/sparse_mla_decode.cu` 11× `expf`; `csrc/rocm/inkling2_attn_rdna2.cu` 35× `__expf`. `rg` for `ffast-math|fgpu-flush|approx-func|fgpu-approx` over `CMakeLists.txt cmake setup.py csrc/rocm`: no hits.
