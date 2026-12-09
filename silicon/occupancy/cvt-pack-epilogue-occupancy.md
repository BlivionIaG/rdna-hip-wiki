---
title: "Epilogue conversion lowering (f32 → f16 / bf16 / int8) vs effective occupancy (gfx1030)"
updated: 2026-12-09
sources:
  - https://github.com/llvm/llvm-project/blob/18d06f9f110d5b642c08af4f89feca8161076fc5/llvm/lib/Target/AMDGPU/VOP3PInstructions.td
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/VOP3PInstructions.td
  - https://github.com/llvm/llvm-project/commit/a43296488ed34006f3201a258e712ae01fe63214
---

# Epilogue conversion lowering (f32 → f16 / bf16 / int8) vs effective occupancy (gfx1030)

Lock: **On gfx1030, write the f16 store epilogue as a plain RNE cast of `x * s` (`(_Float16)(x*s)`), not as `__builtin_amdgcn_cvt_pkrtz`.** ROCm 7.14.0 clang folds `fptrunc(fmul f32)` into `v_fma_mixlo_f16` / `v_fma_mixhi_f16`, so scaling, converting and packing 8 floats into one `dwordx4` takes **8 VALU** instead of **12** (8 `v_mul_f32` + 4 `v_cvt_pkrtz_f16_f32`). The cast is also round-to-nearest-even, while `pkrtz` rounds toward zero.[^probe][^up] Conversion lowering is not a PIX / `llvm-calc-occupancy` MaxWaves input: every probe kernel is **16 waves/SIMD** (4–14 VGPR, 0 LDS). The cost is VALU issue slots inside a held slot.[^probe]

One known difference on ROCm 7.14.0: its fold uses a `+0` addend, so an f32 product of `-0.0` is stored as f16 `+0` (`0x0000`, not `0x8000`). Upstream LLVM fixed this on 2026-08-07 (addend `-0`). ROCm 7.14.0's `ROCm/llvm-project 46fcb339` does not have the fix.[^ro][^fix][^up] This changes no value in attention or GEMM math. It can break a **bitwise** parity test of a KV-store or output kernel against a torch `.half()` reference.

Does **not** change extras HIP or any UNC card. This run did not audit which extras kernels use `pkrtz` (GitHub code search returned no hits on `opengfx1030/vllm-rdna`, which proves nothing for a non-default branch). No tok/s. Do not restate the FA pin.

Date: **2026-12-09** Europe/Paris.

Companions: [fdiv-lowering-occupancy.md](fdiv-lowering-occupancy.md), `ieee-mode-occupancy.md` on branch `idle/ieee-mode-occupancy-2026-11-12` (same `-mno-amdgpu-ieee` flag; here it changed nothing), [dot-issue-occupancy.md](dot-issue-occupancy.md), [vgpr-occupancy.md](vgpr-occupancy.md), [../../kernels/quant/w8a8.md](../../kernels/quant/w8a8.md) (int8 activation quant).

## 1. Who decides the lowering

| Layer | Rule | Source |
|---|---|---|
| ISA availability | `V_FMA_MIX_F32`, `V_FMA_MIXLO_F16` and `V_FMA_MIXHI_F16` have GFX10 real encodings (`0x20`–`0x22`) under `HasFmaMixInsts`. gfx1030 emits them (probe). | [^up][^probe] |
| ISel patterns | `MadFmaMixFP16Pats<fma, …>` match `fpround(fmul f32, f32)` → `mixlo` with a zero addend, and `build_vector(elt0, fpround(fmul))` → `mixhi` into the high half. LLVM's comment: the mix instructions round the f32 result again when they write f16, "so these folds match a separate convert exactly". | [^up] |
| No contraction gate | The fold is not an FMA contraction. It fires with `-ffp-contract=off` too: the IR then has a plain `fmul` without `contract`, and the asm is the same 8 `v_fma_mix*`. | [^probe] |
| Sign of zero | ROCm 7.14.0 (`46fcb339`): addend `(SRCMODS.NONE, 0)` = `+0`. Upstream main: `(SRCMODS.NEG, 0)` = `-0`, from "[AMDGPU] Fix sign of zero in fpround(fmul) -> V_{MAD,FMA}_MIX{LO,HI}" (#214544). | [^ro][^fix][^up] |
| Later upstream folds | `fpround(fadd)` and `fpround(fsub)` to `mixlo`/`mixhi` (#224913, 2026-09-29) postdate ROCm 7.14.0's compiler. Don't count on them on the live pin. | [^up] |

## 2. Probe (2026-12-09)

Compile-only, `--offload-arch=gfx1030 -O3`, 256-thread kernels, 0 LDS. Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0, clang 23.0.0git, `ROCm/llvm-project 46fcb339`), header-free. There was no local hipcc on the box this run. Five flag sets: default, `-ffast-math`, `-mno-amdgpu-ieee -fno-honor-nans`, `-ffp-contract=off`, `-fgpu-flush-denormals-to-zero`. **All five gave identical counts.** SGPR 9, scratch 0, Occupancy 16 in every row.[^probe]

| Kernel | What | VGPR | Insts | Key VALU |
|---|---|---|---|---|
| k0 | 2 f32 → half2, RNE casts | 4 | 17 | 2 `v_cvt_f16_f32` + `v_pack_b32_f16` |
| k1 | 2 f32 → half2, `cvt_pkrtz` | 4 | 15 | 1 `v_cvt_pkrtz_f16_f32` |
| k2 | 8 f32 × s → 4 half2, RNE casts | 14 | 28 | 4 `v_fma_mixlo_f16` + 4 `v_fma_mixhi_f16` (no `v_mul`) |
| k3 | 8 f32 × s → 4 half2, `cvt_pkrtz` | 12 | 32 | 8 `v_mul_f32` + 4 `v_cvt_pkrtz` |
| k4 | int8 quant: `fminf(fmaxf(x*inv,-127),127)`, `rintf`, shift/or pack ×4 | 7 | 37 | 4 `v_med3_f32` + 4 `v_rndne_f32` + 4 `v_cvt_i32_f32` (one SDWA) + `v_perm_b32` + `v_or3_b32` |
| k5 | k4 with `__builtin_amdgcn_fmed3f` | 7 | 37 | same as k4 |
| k6 | k4 with the clamp on the int after `rintf` | 7 | 38 | 4 `v_med3_i32` |
| k7 | 2 f32 → bf16x2, RNE by hand (`u + 0x7fff + lsb >> 16`) | 6 | 20 | 2 `v_bfe_u32` + 2 `v_add3_u32` + `v_lshrrev` + `v_and_or_b32` |
| k8 | 2 f32 → bf16x2, truncate | 4 | 16 | `v_lshrrev` + `v_and_or_b32` |

Read-outs:

- **f16 store (KV write, output epilogue).** Write `(_Float16)(x * s)` (or the HIP `__float2half` family, which is RNE). k2 uses 4 fewer VALU than k3 for the same 8 values, and it rounds RNE. k2 uses 2 more VGPRs (14 vs 12). At 16 waves/SIMD the granule-16 budget allows 64, so this costs no occupancy.[^probe]
- **Don't reach for `pkrtz` to save instructions.** It saves VALU only when there is no multiply to fuse (k1 vs k0: 1 vs 3 VALU). It rounds toward zero, so it is not bit-equal to a torch `.half()` reference, and it biases values toward zero.[^probe]
- **int8 clamp.** `fminf(fmaxf(·))` against constants already becomes `v_med3_f32` with the default IEEE mode on. `__builtin_amdgcn_fmed3f` gives the same code, and an integer-domain clamp becomes `v_med3_i32`. The cost per element is 4 VALU (`mul`, `med3`, `rndne`, `cvt_i32`). `rintf` is needed because `v_cvt_i32_f32` truncates.[^probe]
- **bf16 on gfx1030.** There is no bf16 convert instruction (`fdot2.bf16` and the bf16 mix ops are not on gfx1030; `V_FMA_MIX*_BF16` is `HasFmaMixBF16Insts`, real-encoded for gfx1250/gfx13 only). Hand RNE is 2 VALU per value + 1 pack. Truncation is 1 + 1. The hand RNE above does not keep NaN: a NaN with low mantissa bits only can round to Inf. Guard with `v_cmp_class` if NaN must survive.[^up][^probe]

## 3. Take / Leave

- **Take (Later):** f16 epilogues as scaled RNE casts, so the mix fold fires. Clamp with plain `fminf`/`fmaxf` (no builtin needed). Expect `-0 → +0` on ROCm 7.14.0 in any bitwise test that hits a signed zero.
- **Leave:** `cvt_pkrtz` in new store paths unless the kernel has no multiply and RTZ rounding is acceptable.
- No **Import**: no extras kernel was changed or audited.

## Sources

[^probe]: Probe `probes/cvt-pack-epilogue-2026-12-09` in this repository (`cvt_probe.hip`, `build_ce.sh`, `results_rocm714.txt`, asm and IR), compiled with Compiler Explorer `clang-rocm-71400` = ROCm/llvm-project `46fcb339fb61119b337f973c7ca9e710a319fdd0`, 2026-12-09.
[^up]: llvm/llvm-project `18d06f9f110d5b642c08af4f89feca8161076fc5`, `llvm/lib/Target/AMDGPU/VOP3PInstructions.td`: `MadFmaMixFP16Pats` and the comment on lines 307–308, the `fpround(fmul)` patterns on lines 337–355, `HasFmaMixInsts` on lines 590–618, `HasFmaMixBF16Insts` on lines 620–643, GFX10 reals on lines 3470–3472. https://github.com/llvm/llvm-project/blob/18d06f9f110d5b642c08af4f89feca8161076fc5/llvm/lib/Target/AMDGPU/VOP3PInstructions.td
[^ro]: ROCm/llvm-project `46fcb339fb61119b337f973c7ca9e710a319fdd0` (the ROCm 7.14.0 compiler reported in the probe IR), `llvm/lib/Target/AMDGPU/VOP3PInstructions.td`: the `fpround(fmul)` → `mixlo` pattern uses `(i32 SRCMODS.NONE), (i32 0)`. https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/VOP3PInstructions.td
[^fix]: llvm/llvm-project `a43296488ed34006f3201a258e712ae01fe63214`, "[AMDGPU] Fix sign of zero in fpround(fmul) -> V_{MAD,FMA}_MIX{LO,HI} (#214544)", 2026-08-07. https://github.com/llvm/llvm-project/commit/a43296488ed34006f3201a258e712ae01fe63214
