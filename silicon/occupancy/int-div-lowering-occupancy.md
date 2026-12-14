---
title: "32/64-bit integer divide and modulo lowering vs effective occupancy (gfx1030, index-math lens)"
updated: 2026-12-14
sources:
  - https://github.com/llvm/llvm-project/blob/363d1a465d28a8889468a0b85dafa560f876c1f4/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp
  - https://github.com/llvm/llvm-project/commit/4fdb108b8e203e7fc7ff3ea73b7fc5d009a36954
  - https://github.com/llvm/llvm-project/commit/077ec06128e27e3dce2b97563dab703f89024ddf
  - https://github.com/ggml-org/llama.cpp/blob/6b6061a6876bc77410e07e9ed2fc81c77f2458c1/ggml/src/ggml-cuda/common.cuh
  - https://github.com/ROCm/llvm-project/blob/99e304c6f9f6b170391dee2bbf51ce6aa0cbe68d/amd/device-libs/ockl/src/workitem.cl
  - https://github.com/opengfx1030/vllm-rdna/tree/5cc78d52028d5561ef203f7051df33dcb434eb7f
---

# 32/64-bit integer divide and modulo lowering vs effective occupancy (gfx1030, index-math lens)

Lock: **gfx1030 has no integer divide instruction. Every `/` or `%` by a runtime u32 is expanded in IR by `AMDGPUCodeGenPrepare::expandDivRem32` into a float-reciprocal estimate plus one integer Newton step plus two correction steps.** In ISA that is `v_cvt_f32_u32`, `v_rcp_iflag_f32` (TRANS), a multiply by `0x4f7ffffe`, `v_cvt_u32_f32`, two `v_mul_hi_u32`, two `v_mul_lo_u32`, two `v_cmp` and three `v_cndmask`.[^llvm-div32][^probe] The divisor is in an SGPR, but the reciprocal setup still runs on the VALU. Only a divide whose two operands are both uniform goes to SALU, through a `v_readfirstlane`.[^probe] No row changes occupancy. Every probe row is **16 waves/SIMD**, with 4–13 VGPR and 0 LDS. The cost is VALU issue slots, about 4× the instruction count of a precomputed magic divide.

Correctness side lock: **ROCm 7.14 LLVM (`ROCm/llvm-project 46fcb339`) still takes the 24-bit float path (`expandDivRem24`) when both operands are known to fit in 24 bits. Upstream disabled this path for unsigned 24-bit operands on 2026-06-05 and limited it to 22-bit unsigned / 23-bit signed on 2026-06-10, because the 1-ulp `v_rcp_f32` error gives off-by-one quotients.**[^rocm-24][^up-4fdb][^up-077e] The probe shows the float path on CE `clang-rocm-71400` **and** `clang-rocm-100000` for `(x & 0xffffff) / (d & 0xffffff)`. It shows the integer path on `clang_trunk` and on Debian clang 17 (hipcc 5.7.1).[^probe] This comes from compiler source plus ISA. **It has not been reproduced on V620 silicon.** The repro kernel is in the probe folder.

This does **not** change extras HIP or any UNC card. §5 has Later notes only. No tok/s. Do not restate the FA pin.

Date: **2026-12-14** Europe/Paris.

Companions: [trans-occupancy.md](trans-occupancy.md) (`v_rcp_iflag_f32` is a ¼-rate TRANS op), [salu-occupancy.md](salu-occupancy.md), [constant-bus-occupancy.md](constant-bus-occupancy.md) (`0x4f7ffffe` takes the literal slot), [vgpr-occupancy.md](vgpr-occupancy.md). The sibling FP lowering pages are on idle branches `idle/fdiv-lowering-2026-12-08`, `idle/exp-log-lowering-2026-12-10` and `idle/trig-rsqrt-lowering-2026-12-11`. They are not on `main` yet.

## 1. Who decides the lowering

| Operand facts (IR) | Path in `AMDGPUCodeGenPrepare` | gfx1030 ISA shape |
|---|---|---|
| Divisor is a constant ≤ 32 bit | `divHasSpecialOptimization` → kept for DAG magic-number expansion[^llvm-special] | `v_mul_hi_u32` + shifts (9 VALU in `k_udiv_const`, /96) |
| Divisor is `shl` of a power-of-two constant | same → shift[^llvm-special] | `v_lshrrev` |
| Both operands known ≤ 22 bit unsigned / 23 bit signed (upstream main) | `expandDivRemToFloat`[^llvm-float] | `v_cvt_f32` ×2, `v_rcp`, `v_mul`, `v_trunc`, `v_fma`, `v_cmp_ge` \|r\|, `v_addc` |
| Both operands known ≤ **24** bit (ROCm 7.14 / 10.0 fork) | `getDivNumBits(...,24)`, `DivBits > 24` → float[^rocm-24] | same float shape (the off-by-one risk) |
| Anything else, i32 | `expandDivRem32` (Rodeheffer)[^llvm-div32] | ~16 VALU per div, +4 for a paired `%` |
| i64 with a non-constant divisor | 64-bit expansion with a 32-bit fast-path branch | 143–146 instructions, 2 branches, 12–13 VGPR |

The 24-bit test uses known bits only. A `& 0xffffff` mask or a `uint16_t` cast qualifies. A range that the compiler cannot see (for example a host-side guarantee or `__builtin_assume`) does not.

## 2. Probe table (VGPR / occupancy / instructions)

All kernels have one divide site per lane. Columns: CE `clang-rocm-71400` (`-x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3`). hipcc 5.7.1 gives the same VALU counts within ±1.[^probe]

| Kernel | What | VGPR | waves/SIMD | insts | VALU | TRANS |
|---|---|---:|---:|---:|---:|---:|
| `k_udiv_rt` | `a[i] / d` (u32, d is a kernarg) | 6 | 16 | 36 | 25 | 1 |
| `k_urem_rt` | `a[i] % d` | 5 | 16 | 34 | 23 | 1 |
| `k_udivrem_rt` | both `/` and `%` | 7 | 16 | 40 | 29 | 1 (shared) |
| `k_sdiv_rt` | signed `int / int` | 7 | 16 | 43 | 31 | 1 |
| `k_udiv_vv` | per-lane divisor | 7 | 16 | 40 | 28 | 1 |
| `k_udiv_const` | `a[i] / 96u` | 4 | 16 | 18 | 9 | 0 |
| `k_fastdiv` | ggml `fast_div_modulo` (q and r) | 5 | 16 | 23 | 14 | 0 |
| `k_udiv64_rt` | u64 / u64 kernarg | 12 | 16 | 146 | 83 (+55 SALU) | 1 + 1 |
| `k_decode_rt` | `i → (t,h,d)`, runtime H, D: 2 divmods | 7 | 16 | 63 | 52 | 2 |
| `k_decode_fast` | same with 2 fastdivs | 6 | 16 | 33 | 22 | 0 |
| `k_decode_tpl<128>` | D = 128 template, H runtime | 6 | 16 | 44 | 34 | 1 |
| `k_decode_grid` | (t,h) from `blockIdx`, d from `threadIdx` | 5 | 16 | 22 | 10 | 0 |

Loop form (`k_loop_*`: `for (k = tid; k < n; k += blockDim) { r = k / D; c = k - r*D; ... }`). LICM runs before CodeGenPrepare, but the reciprocal setup is still hoisted out of the loop on both compilers. Loop body: **19 VALU** runtime / **11** fastdiv / **13** carry-propagated `(r, c)` (add the stride's own `(sr, sc)` each trip, then one compare-subtract).[^probe]

### gridDim is a hidden divide only on code object v4

HIP `gridDim.x` = `__ockl_get_num_groups(0)`. With `OLD_ABI` (COV4) this is `grid_size / workgroup_size` rounded up from the dispatch packet. With COV5+ it is `block_count + (remainder > 0)` from implicit kernargs.[^ockl] hipcc 5.7.1 defaults to COV4, and `k_decode_grid` then carries a full scalar divide (50 instructions, 26 SALU, with `v_rcp_iflag` + `v_readfirstlane`). With `-mcode-object-version=5` this drops to 22 instructions and no divide. ROCm 7.14 emits `.amdhsa_code_object_version 6`, so dest builds pay nothing.[^probe]

## 3. Exactness of the alternatives (host-checked)

- **ggml fastdiv** `q = (__umulhi(n, mp) + n) >> L`, with `L = ceil(log2 d)` and `mp = floor(2^32·(2^L − d)/d) + 1`.[^ggml] Python check (d = 1…4999 plus 2^16, 2^20, 2^31−1 and 2^31; edge and random n): **exact for every n < 2^31**. It fails for n ≥ 2^31 because the 32-bit `hi + n` add wraps (76 408 misses in the sample, the first is d = 3, n = 2^32−1). ggml aborts at host init when L would reach 32 (d > 2^31). Index math must therefore stay below 2^31 elements, or use a 33-bit add.
- **Float reciprocal trick** `(uint)((float)n * (1.f/d))` is **not** exact even for n < 2^24. 5 of the 9 sampled divisors missed (for example d = 4095, n = 13 202 279). Leave.
- **Compiler float path** (`expandDivRem24`): see the lock. Upstream's counterexamples include `0x7FF6D3 / 0x000FE7` → 2060 instead of 2059 and `0x7FF8F5 / 0x007EFB` → 258 instead of 257. The failure family is `Y = (0x7FFFFF/X)·X − 1` (36 values of X) plus unsigned |Y| > 0x800000.[^llvm-float][^up-077e]

## 4. Rules (Take)

1. Never pay for a divide on the occupancy budget. These rules are about VALU slots. A divide never moves VGPR rungs (+1–2 VGPR at most).
2. Prefer **grid mapping** (`blockIdx.{x,y,z}` + `threadIdx`) over flat-index decode. It costs 0 divides on COV5/6.
3. If a decode is needed: use a constexpr extent (template or `if constexpr` variants, see [runtime-branch-vgpr-variants](../hip-craft/runtime-branch-vgpr-variants.md) on its branch) → magic multiply. Otherwise pass a host-computed `(mp, L, d)` triple → 3 VALU per div, 4 with the modulo.
4. Strided loops: carry `(r, c)` instead of dividing each trip.
5. Use `uint32_t` in index math. Signed `int /` adds sign fix-up (43 vs 36 instructions). A device-side `int64_t` divide is ~4× the u32 cost and adds a branch.
6. On ROCm 7.14, **don't** mask or cast operands to ≤ 24 bits to "speed up" a divide when the numerator can exceed 2^22. That triggers the unfixed float path. Masking to ≤ 16 bits stays inside the safe range (trunk keeps the float path for `k_udiv_16`: 14 VALU).

## 5. Extras / dest (Later, grep only)

opengfx1030/vllm-rdna `rdna_extras` tip `5cc78d52` (read 2026-12-14) has no `fastdiv` helper under `csrc/rocm`.[^extras] These grep hits are candidate device-side runtime divides. They are **not** verified as hot, or even as device code:
- `rdna/hy4/sparse_mla_fp16_rdna2.cu` L403/407, L435/439, L744/747, L902/905, L963/966: signed `tok_pos / block_size` and `% block_size` pairs. block_size is a runtime int. If it is always a power of two, a host-side `log2` shift or fastdiv is a VALU-only Later.
- `qsa_rdna2.cu` L1242 / L1290 / L1331: `i / head_dim` (int).
- `qsa_kvstream_rdna2.cu` L151 / L326 / L344 / L1087 and `hi2_rdna2.cu` L172–173 / L249–250: `int64_t` divides. If these are on the device, they are the 146-instruction path.

None of these is an occupancy limiter, and none changes an extras tip or UNC card.

## Sources

1. LLVM `AMDGPUCodeGenPrepare.cpp` at llvm-project `363d1a465d28a8889468a0b85dafa560f876c1f4` (main, read 2026-12-14).
2. ROCm/llvm-project `AMDGPUCodeGenPrepare.cpp` at `46fcb339fb61119b337f973c7ca9e710a319fdd0` (the ROCm 7.14 compiler, per the 2026-12-09 cvt page).
3. LLVM commits `4fdb108b8e203e7fc7ff3ea73b7fc5d009a36954` (#201186) and `077ec06128e27e3dce2b97563dab703f89024ddf` (#202753).
4. ggml `common.cuh` at llama.cpp `6b6061a6876bc77410e07e9ed2fc81c77f2458c1`.
5. ROCm device-libs `ockl/src/workitem.cl` at ROCm/llvm-project amd-staging `99e304c6f9f6b170391dee2bbf51ce6aa0cbe68d`.
6. Probe [`probes/int-div-lowering-2026-12-14/`](../../probes/int-div-lowering-2026-12-14/README.md): sources, `.s` for hipcc 5.7.1 (COV4 and COV5) and CE 7.14 / 10.0 / trunk, parser, host exactness check, silicon repro kernel (not run).
7. opengfx1030/vllm-rdna `rdna_extras` tip `5cc78d52028d5561ef203f7051df33dcb434eb7f` (grep only).

[^llvm-div32]: llvm/llvm-project [`363d1a46` `AMDGPUCodeGenPrepare.cpp` L1171–L1269](https://github.com/llvm/llvm-project/blob/363d1a465d28a8889468a0b85dafa560f876c1f4/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp#L1171-L1269) `expandDivRem32`: `amdgcn_rcp` of `uitofp(Y)`, scale `0x4F7FFFFE`, one UNR step, quotient estimate, and two refinements (Rodeheffer 2008).
[^llvm-special]: [`363d1a46` L1128–L1159](https://github.com/llvm/llvm-project/blob/363d1a465d28a8889468a0b85dafa560f876c1f4/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp#L1128-L1159) `divHasSpecialOptimization`: constants ≤ 32 bit and `shl`-of-power-of-two divisors are left for later expansion.
[^llvm-float]: [`363d1a46` L1032–L1061](https://github.com/llvm/llvm-project/blob/363d1a465d28a8889468a0b85dafa560f876c1f4/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp#L1032-L1061) `expandDivRemToFloat`: `getDivNumBits(..., 23, ...)`, limit 22 bit unsigned / 23 bit signed, with the `0x7FF6D3/0x000FE7` and `0x7FF8F5/0x007EFB` counterexamples in the comment.
[^rocm-24]: ROCm/llvm-project [`46fcb339` `AMDGPUCodeGenPrepare.cpp` L1067–L1068](https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/AMDGPUCodeGenPrepare.cpp#L1067-L1068) `getDivNumBits(I, Num, Den, 24, IsSigned)` / `if (DivBits > 24)`.
[^up-4fdb]: [llvm/llvm-project `4fdb108b8e203e7fc7ff3ea73b7fc5d009a36954`](https://github.com/llvm/llvm-project/commit/4fdb108b8e203e7fc7ff3ea73b7fc5d009a36954) "[AMDGPU] Be more careful about using expandDivRem24 (#201186)", 2026-06-05.
[^up-077e]: [llvm/llvm-project `077ec06128e27e3dce2b97563dab703f89024ddf`](https://github.com/llvm/llvm-project/commit/077ec06128e27e3dce2b97563dab703f89024ddf) "[AMDGPU] Avoid errors with 23-bit division and remainder. (#202753)", 2026-06-10.
[^ggml]: ggml-org/llama.cpp [`6b6061a6` `common.cuh` L1111–L1152](https://github.com/ggml-org/llama.cpp/blob/6b6061a6876bc77410e07e9ed2fc81c77f2458c1/ggml/src/ggml-cuda/common.cuh#L1111-L1152) `init_fastdiv_values`, `fastdiv`, `fastmodulo`, `fast_div_modulo`.
[^ockl]: ROCm/llvm-project [`99e304c6` `ockl/src/workitem.cl` L222](https://github.com/ROCm/llvm-project/blob/99e304c6f9f6b170391dee2bbf51ce6aa0cbe68d/amd/device-libs/ockl/src/workitem.cl#L222) `get_num_groups_x`: the `OLD_ABI` branch divides `grid_size_x / workgroup_size_x`, and the v5 branch uses `block_count[0] + (remainder[0] > 0)`.
[^probe]: [`probes/int-div-lowering-2026-12-14/`](../../probes/int-div-lowering-2026-12-14/README.md), `count.py` output reproduced in §2.
[^extras]: opengfx1030/vllm-rdna [`5cc78d52`](https://github.com/opengfx1030/vllm-rdna/tree/5cc78d52028d5561ef203f7051df33dcb434eb7f) `grep -rn 'fastdiv|__umulhi' csrc`: the only hits are in non-ROCm `csrc/hisparse_kernels.cu` and `csrc/fused_muse_spark_qknorm_rope_kv_insert_kernel.cuh`.
