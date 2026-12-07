---
title: "Unsigned u4 dot8 plus offset correction: exact Q4 × Q8 on gfx1030, and why the signed shortcut is lossy"
updated: 2026-12-07
sources:
  - https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/commit/e519de39576d323c3e22961c91e617e666c1078b
  - https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/commit/438a2cd6e0a5a18b86d37fff1a352fa4ad2a466f
  - https://github.com/llvm/llvm-project/tree/b25fedad233c29869ea37097325fc799a85694e1/llvm/lib/Target/AMDGPU
  - https://github.com/llvm/llvm-project/blob/b25fedad233c29869ea37097325fc799a85694e1/clang/include/clang/Basic/BuiltinsAMDGPU.td
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
---

# Unsigned u4 dot8 plus offset correction (gfx1030)

Lock: **Occupancy first: no 4-bit dot variant here moves a wave32 MMVQ-shaped kernel off 16 waves per SIMD.** Each toy Q4_0 × Q8_1 row-dot kernel uses 21 to 33 VGPRs, 15 to 18 SGPRs, 0 B LDS and 0 scratch, and the compiler reports `Occupancy: 16` (the gfx1030 cap). That holds under both Debian hipcc 5.7.1 (clang 17.0.6) and ROCm 7.14.0 clang.[^probe] What does change is **exactness** and **instruction count**:

- `v_dot8_u32_u4` with an XOR-0x80 bias on the activations and one `Σw` correction dot is **bit-exact** for every Q4_0 nibble × int8 pair.
- The signed `v_dot8_i32_i4` can also be made exact, at the same cost: XOR 0x8 on the weights, a `y = 16·a + b + 8` digit split, and one `Σw` dot.
- The rejected single-pass signed form needs every activation in `[−136, 119]`. A Q8_1 block quantized at `d = amax/127` breaks that in about 62 % of random blocks.[^model]

The loss comes from **re-quantizing to 119**, not from the instruction's sign handling.

Trigger: s1mply-parad0x1cal/llama-cpp-navi21-optimizations, initial release `438a2cd6e0a5a18b86d37fff1a352fa4ad2a466f` and tip `e519de39576d323c3e22961c91e617e666c1078b` (2026-12-05 17:58 Paris). These are llama.cpp `ggml-cuda` patches for an RX 6900 XT (gfx1030), built with ROCm 7.2. The repository keeps:

- `v_dot8_u32_u4` for the Q4_0 and Q4_1 flash-attention K·Q inner loop.
- J=32 MMQ tiles on small grids.
- Two rejections: signed `sdot8` FA (a KLD gate failure) and per-iteration `udot8` in MMVQ/MMQ.
- A rejected `__builtin_nontemporal_load` (SLC) weight-load experiment.[^n-readme][^n-dossier][^n-ledger]

Their speed numbers are **theirs** and are not quoted here. The box has no GPU, so nothing below was run on silicon. It all comes from compile-only ISA and a host model of the instruction semantics. Date: **2026-12-07** Europe/Paris.

Companions:

- [w4a4.md](w4a4.md): the signed i4 × i4 `sdot8` card, Explore.
- [w4a8.md](w4a8.md): int4 W → `sdot4`, Live opt-in.
- [../../silicon/arch-and-memory/valu.md](../../silicon/arch-and-memory/valu.md): DOT encodings and sizes.
- [../../silicon/occupancy/dot-issue-occupancy.md](../../silicon/occupancy/dot-issue-occupancy.md): DOT dependency chains, 5-cycle latency, and why `udot8` does not out-issue `sdot4`.
- [../../silicon/arch-and-memory/cache-policy.md](../../silicon/arch-and-memory/cache-policy.md): what SLC does on gfx1030.
- [../../silicon/hip-craft/hip-craft.md](../../silicon/hip-craft/hip-craft.md): the builtin → opcode table.

## Take / Leave

| | |
|---|---|
| **Take** | For 4-bit weights against int8 activations, use the unsigned form. XOR the activation bytes with 0x80 (`y+128 ∈ [0,255]`). Split them into a high and a low u4 plane. Then `Σ q·y = ((uhi << 4) + ulo) − 128·Σq`, with `Σq = udot8(q, 0x11111111)`. This is exact for all 16 × 256 `(q, y)` pairs and for 200,000 random blocks. The u32 accumulators stay below 2¹⁷ per 32-element block.[^model][^n-0007] |
| **Take** | Pack the activations **once**, where they are reused across many weight rows (FA's Q across KV tokens), and pay only `Σq` per weight block. With pre-packed planes, the toy kernel is *smaller* than the `sdot4` baseline: 22 vs 24 VGPRs and 157 vs 163 instructions (clang 17); 21 vs 23 and 103 vs 110 (ROCm 7.14).[^probe] |
| **Take** | Treat `v_dot8_u32_u4` as the portable 4-bit dot. LLVM has the same VOP3P opcode 0x19 on gfx10, gfx11, gfx12 and gfx13. `v_dot8_i32_i4` has a gfx10-only real encoding (0x18). On gfx11+, `sdot8` maps to IU4 hardware with `neg_lo` set.[^llvm-vop3p] |
| **Take** | To use signed `sdot8` on Q4_0 exactly: `q ^ 0x8` read as i4 equals `q − 8`. Split each activation into `a = y >> 4` (its raw high nibble) and `b = (y & 15) − 8`. Then add `8·Σ(q−8)`. This has the same three dots per word and the same VGPR count as the u4 form (29 / 29, clang 17).[^model][^probe] |
| **Take** | Before you trust an SLC experiment, grep the ISA for ` slc`. With ggml's `get_int_b2` shape (two 16-bit nontemporal loads OR-ed into a 32-bit word), both compilers emit a combined `global_load_dwordx4` **without** `slc`. Four aligned 32-bit nontemporal loads keep it.[^probe-nt] |
| **Leave** | Do not read raw Q4_0 or Q4_K nibbles as i4. Every nibble ≥ 8 becomes `q − 16`: 2,040 of 4,096 single-element cases are wrong, and 199,677 of 200,000 random blocks are wrong.[^model] |
| **Leave** | Do not use the single-pass balanced split `y = 16·a + b`, `a, b ∈ [−8, 7]`. It covers `[−136, 119]` only. Q8_1 puts the block max at ±127, so the scheme forces a re-quantization at `amax/119`. That is the author's rejected `GGML_RDNA2_FA_DOT8=2` (`[−119, +119]`, Mean KLD 0.001653 > their 0.001 gate).[^model][^n-ledger] In the toy, it is not even cheaper: 33 VGPRs and 208 instructions vs 29 and 176, because of the carry-less per-byte `+8`.[^probe] |
| **Leave** | Do not move `udot8` into short-K MMVQ/MMQ loops where the activation packing is redone per block. In the toy, this costs +5 VGPRs (+7 on ROCm 7.14) and +13 instructions over `sdot4` (+14 on 7.14).[^probe] The author measured the same shape in real kernels: MMVQ Q4_K B=8 went from 104 to 114 VGPRs, and MMQ `s_waitcnt` went from 37–38 to 84–85.[^n-ledger] |
| **Leave** | Do not count `udot8` as twice the rate of `sdot4`. Both are one DOT per clock per SIMD32 with the same `Write32Bit` latency class in the LLVM GFX10 model ([dot-issue-occupancy.md](../../silicon/occupancy/dot-issue-occupancy.md)). For 8-bit activations, the u4 form needs **two** plane dots plus `Σq` where `sdot4` needs two dots on unpacked nibbles. The gain comes only from skipping the weight-nibble unpack.[^n-ledger] |

## 1. What gfx1030 actually has (LLVM at a full SHA)

`FeatureISAVersion10_3_0` (gfx1030/1031/…) at llvm-project `b25fedad233c29869ea37097325fc799a85694e1` lists `FeatureDot1Insts`, `Dot2`, `Dot5`, `Dot6`, `Dot7`, `Dot10` and `FeatureMaxWavesPerEU16`.[^llvm-gfx1030] The feature strings are:[^llvm-feat]

| Feature | gfx1030 | Instructions (LLVM description) | Clang builtin[^clang-b] |
|---|---|---|---|
| `dot1-insts` | **yes** | `v_dot4_i32_i8`, `v_dot8_i32_i4` | `sdot4`, `sdot8` |
| `dot2-insts` | **yes** | `v_dot2_i32_i16`, `v_dot2_u32_u16` | `sdot2`, `udot2` |
| `dot3-insts` | **no** | `v_dot8c_i32_i4` (VOP2 C-form) | `sdot8` would select it with no clamp; gfx1030 cannot |
| `dot5-insts` | **yes** | `v_dot2c_f32_f16` | `fdot2` with no modifiers |
| `dot6-insts` | **yes** | `v_dot4c_i32_i8` | `sdot4` with no clamp |
| `dot7-insts` | **yes** | `v_dot4_u32_u8`, `v_dot8_u32_u4` | `udot4`, `udot8` |
| `dot8-insts` | **no** | `v_dot4_i32_iu8`, `v_dot8_i32_iu4` (mixed sign) | `sudot4`, `sudot8` |
| `dot10-insts` | **yes** | `v_dot2_f32_f16` | `fdot2` |

So both 4-bit dots are **VOP3P (2 dwords)** on gfx1030. There is no 1-dword C-form for dot8, because the `V_DOT8C_I32_I4` pattern needs `HasDot3Insts`. `sdot4` with no clamp *does* get the 1-dword `v_dot4c_i32_i8_e32`.[^llvm-vop2] The probe ISA confirms this: the baseline emits `v_dot4c_i32_i8_e32`, and both dot8 forms emit 8-byte VOP3P with the `0x11111111` literal inline.[^probe]

Portability (same files): `V_DOT8_U32_U4` sits under `HasDot7Insts` with real encodings `VOP3P_Real_gfx10_gfx11_gfx12_gfx13<0x19>`. `V_DOT8_I32_I4` sits under `HasSignedDotInsts = hasDot1Insts() || hasDot8Insts()`. It has `VOP3P_Real_gfx10<0x18>` plus a gfx11 signed-dot real (`0x18`), with the source comment "On GFX11+, these map to IU8/IU4 hardware with neg_lo bits set". gfx11 and gfx12 carry `Dot7` and `Dot8` but not `Dot1`.[^llvm-vop3p][^llvm-gfx1030] A `udot8` kernel therefore keeps the same instruction from gfx1030 through RDNA4. The llama.cpp patch gates `GGML_HIP_DOT8_AVAILABLE` on RDNA2/3/4 for the same reason.[^n-0007]

Semantics (ISA 70648, VOP3P DOT8): `D = C + Σ_{i<8} A.nib[i] · B.nib[i]`. `_U4` zero-extends each nibble and `_I4` sign-extends it. Without clamp, the 32-bit add wraps.[^isa]

## 2. The arithmetic: why u4 plus offset is exact and the signed shortcut is not

ggml Q4_0 stores nibble `q ∈ [0,15]` with value `d·(q − 8)`, and `qs[k]` holds element `k` (low) and `k+16` (high). Q8_1 stores `y ∈ [−127, 127]` with `d_y = amax/127` and `s = d_y·Σy`. The kernel needs the integer `Σ q·y` (ggml subtracts `8·s` in float) or `Σ (q−8)·y`.

| Form | Weight operand | Activation operand | Correction | Range condition | Exact? |
|---|---|---|---|---|---|
| **u4 planes** (navi21 FA, kept) | raw `q` (u4) | `y^0x80` → hi / lo u4 planes | `− (Σq) << 7` | none: `y+128 ∈ [0,255]` always splits | **yes**, 0 / 4,096 and 0 / 200,000 mismatches[^model] |
| **i4 exact** (this page) | `q ^ 0x8` = `q−8` as i4 | `a = y>>4` (raw hi nibble), `b = (y&15)^8` | `+ 8·Σ(q−8)` | none: `y = 16a + b + 8` covers `[−128,127]` | **yes**, 0 / 4,096 and 0 / 200,000[^model] |
| **i4 balanced** (navi21 `FA_DOT8=2`, rejected) | `q ^ 0x8` | `t = y+8`; `a = t>>4`, `b = (t&15)^8` | none | `y ≤ 119` (`t` must stay int8) | only after a re-quantization to `amax/119`; fails exactly at `y ∈ [120,127]` (120 / 4,096)[^model] |
| **i4 naive** | raw `q` read as i4 | exact split | as for i4 exact | n/a | **no**: `q ≥ 8` reads as `q−16`; 2,040 / 4,096 and 199,677 / 200,000 wrong[^model] |

Worst-case u4 accumulators for one 32-element block with all `q = 15` and `y = 127`: `Σq = 480` (`<< 7` = 61,440), `uhi = ulo = 7,200`, and `(uhi << 4) + ulo = 122,400`. That is far below 2³¹, so a block-level `int` cast is safe.[^model]

Why the balanced form loses quality: Q8_1 quantizes each block at `d = amax/127`, so the block's largest element always lands on ±127. In the host model, 61.9 % of random blocks hold some `y > 119`. The single-pass form must therefore re-quantize to `amax/119`, which coarsens the step by 127/119. In the host model, the per-block dot error grows by a mean 0.067 percentage points of relative error over the `/127` path.[^model] That matches the author's finding (Mean KLD 0.001653, 99th-percentile 0.011082, same-top-p 98.301 %) for a change they describe as *"Quantizing `Q` to `[-119, +119]` … allowed single-pass signed `v_dot8_i32_i4`"*.[^n-ledger] The extra term the exact forms pay is a single `Σq` dot against `0x11111111`. In FA, that is per KV block and independent of the Q columns.[^n-0007]

The same holds for **Q4_K** / Q4_1. Their nibbles are unsigned `q ∈ [0,15]` with a separate min term (`d·sc·q − dmin·m`), so the u4 form takes `q` raw and the min stays in the float epilogue. A signed read of raw `q` hits the same `q ≥ 8 → q−16` failure as the naive row. (This is the same nibble arithmetic; the host model exercises the Q4_0 layout.)[^model]

Asymmetric zero points (AWQ-style) follow the same pattern: keep `q` as u4 and fold `zp·Σy` into the epilogue. The u4 form is the natural home for that, and the [w4a4.md](w4a4.md) card's "AWQ-asymmetric W keeps its ZP" fits it without a signed rebias.

## 3. Occupancy and ISA of the toy kernels

Source: [`probes/u4-dot8-offset-2026-12-07/dot8_probe.hip`](../../probes/u4-dot8-offset-2026-12-07/dot8_probe.hip). One wave32 per output row (`__launch_bounds__(32)`). Lanes stride over 32-element blocks; each block is 4 qs words × 2 activation words; the finish is a `__shfl_xor` tree. This is MMVQ-shaped, not llama.cpp code.[^probe]

| Kernel | VGPR (h5.7 / 7.14) | SGPR | LDS | Scratch | Waves/SIMD | Insts (h5.7 / 7.14) | 4-bit/8-bit dots |
|---|---|---|---|---|---|---|---|
| `<0>` `sdot4` baseline (unpack nibbles) | 24 / 23 | 18 / 15 | 0 | 0 | 16 | 163 / 110 | 8 `v_dot4c_i32_i8` |
| `<1>` `udot8`, pack Y per block (MMVQ-like) | 29 / 30 | 18 / 15 | 0 | 0 | 16 | 176 / 124 | 12 `v_dot8_u32_u4` |
| `<2>` `udot8`, Y pre-packed (FA-like) | **22 / 21** | 15 / 15 | 0 | 0 | 16 | **157 / 103** | 12 `v_dot8_u32_u4` |
| `<3>` `sdot8` exact | 29 / 29 | 18 / 15 | 0 | 0 | 16 | 176 / 124 | 12 `v_dot8_i32_i4` |
| `<4>` `sdot8` balanced (lossy) | 33 / 33 | 18 / 15 | 0 | 0 | 16 | 208 / 157 | 8 `v_dot8_i32_i4` |

h5.7 = Debian hipcc 5.7.1 / clang 17.0.6 `--offload-arch=gfx1030 -O3`. 7.14 = Compiler Explorer `clang-rocm-71400`, header-free `-DNOHIP` build. "Waves/SIMD" is the compiler's `; Occupancy:` line. With 33 VGPRs allocated in 8-register granules (40), the VGPR limit is above 16, so the `FeatureMaxWavesPerEU16` cap decides.[^probe][^llvm-gfx1030] Nothing here is VGPR- or LDS-bound. The difference between variants is VALU instruction count and dependency chains, which [dot-issue-occupancy.md](../../silicon/occupancy/dot-issue-occupancy.md) covers.

For real kernels, the author's ledger reports the kept FA `udot8` change at 88 to 156 VGPRs and 0 spills, the same VGPR as before, with 192 or 448 `v_dot8_u32_u4` and 0 `v_dot4` (`fattn-vec` Q4_0, `cpw` 1 / 3). MMQ Q4_K J=64 sits at 253 VGPRs in their baseline, which is why their MMQ `udot8` spilled.[^n-ledger]

## 4. The SLC negative and what the compiler actually emitted

The author rejected `GGML_RDNA2_MALL_SLC` (default 0 in the combined patch). It wraps MMVQ weight reads as `nt_int_b2` (two `uint16_t` nontemporal loads OR-ed), `nt_int_b4` (one `int`), and nontemporal scale loads. They report a decode regression and attribute it to "bypassing L2/MALL reuse".[^n-slc][^n-dossier]

Two corrections from this wiki's side:

1. **SLC is not a bypass on gfx1030.** On GFX10, LLVM lowers nontemporal loads to SLC=1 without DLC. In the ISA's L2 policy table, that means L2 **Stream**: a hit does not refresh age, and the line still goes through MALL. See [cache-policy.md §2.2](../../silicon/arch-and-memory/cache-policy.md). A weight set that is re-read across warps or tokens (and fits L2 or IC) is exactly what Stream hurts, which is consistent with their result. "Bypass" is the wrong word.
2. **The hint may not reach the 16-bit-pair loads at all.** In the probe's `nt_width<0>` kernel, four `nt_int_b2` words (8 × i16 nontemporal) compile to one `global_load_dwordx4` with **no** `slc` on both clang 17 and ROCm 7.14. `nt_width<1>` (4 × aligned i32 nontemporal) gets `global_load_dwordx4 … slc` on both.[^probe-nt] In the ROCm 7.14 IR, the eight `!nontemporal` i16 loads of the row-dot kernel become a single `load <4 x i32>` with no `!nontemporal` metadata. In the clang 17 row-dot kernel, the combined qs/scale `dwordx4` carries SLC only when the adjacent block-scale load is also nontemporal (`row_dot<1,2>`). With qs-only nontemporal (`row_dot<1,1>`), only the leftover `global_load_ushort` keeps it.[^probe-nt] Only the 32-bit (`nt_int_b4`, Q4_K) and scale loads in their experiment are guaranteed to carry SLC. Any "SLC on Q4_0/Q8_0 qs" conclusion needs an ISA check first.

This keeps the existing cache-policy rule: nontemporal only the stream you will not re-read. It adds an ISA check: wide, aligned nontemporal loads keep the bit, and narrow pieces that the compiler stitches together can lose it.

## 5. Extras relevance

At `rdna_extras` tip `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`, extras `csrc/` has no `__builtin_amdgcn_udot8` or `sdot8` calls. Its nontemporal loads are 128-bit vectors (`k16` / `gemv_u32x4` / `i32x4`) or scalar `float` / `int` loads, never the 2 × 16-bit stitched shape.[^extras] So nothing here changes a live extras kernel. The u4 form is the input to the W4A4 / asymmetric-4-bit card ([w4a4.md](w4a4.md)) if that card is ever opened. It is not a new card.

## Sources

- s1mply-parad0x1cal/llama-cpp-navi21-optimizations @ `e519de39576d323c3e22961c91e617e666c1078b` (initial release `438a2cd6e0a5a18b86d37fff1a352fa4ad2a466f`): `patches/0007…`, `docs/TECHNICAL_DOSSIER.md`, `benchmarks/RESULTS_LEDGER.md`, `README.md`, `patches/combined-gfx1030-ee46715-to-4e7c7f2.patch`.
- llvm-project @ `b25fedad233c29869ea37097325fc799a85694e1`: `GCNFeatures.td`, `AMDGPU.td`, `VOP3PInstructions.td`, `VOP2Instructions.td`, `clang/include/clang/Basic/BuiltinsAMDGPU.td`.
- AMD "RDNA 2" ISA reference, doc 70648.
- opengfx1030/vllm-rdna `rdna_extras` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5` (read-only grep).
- Probe sources, results and the host model in `probes/u4-dot8-offset-2026-12-07/`.

[^n-readme]: s1mply-parad0x1cal/llama-cpp-navi21-optimizations `README.md` @ [`e519de39576d323c3e22961c91e617e666c1078b`](https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/blob/e519de39576d323c3e22961c91e617e666c1078b/README.md#L73-L81): Phase 4 summary and "Key Negative Findings" (no SLC on MMVQ weights; no signed `sdot8` or per-loop `udot8` in MMVQ/MMQ).
[^n-dossier]: same repo, `docs/TECHNICAL_DOSSIER.md` @ [`e519de39576d323c3e22961c91e617e666c1078b`](https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/blob/e519de39576d323c3e22961c91e617e666c1078b/docs/TECHNICAL_DOSSIER.md#L62-L69): toolchain "Linux ROCm `7.2` HIP" (L4), negative experiments 1, 3 and 4.
[^n-ledger]: same repo, `benchmarks/RESULTS_LEDGER.md` @ [`e519de39576d323c3e22961c91e617e666c1078b`](https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/blob/e519de39576d323c3e22961c91e617e666c1078b/benchmarks/RESULTS_LEDGER.md#L709-L737): Phase 4 `v_dot8` section: XOR-`0x80808080` nibble-plane packer "bit-exact across all `16 x 256`", FA `udot8` ISA counts and VGPRs, `p4a_fa_sdot8` `[-119, +119]` Mean KLD 0.001653 / 99 % 0.011082 / same-top-p 98.301 %, `p4b` MMVQ VGPR 104 → 114, `p4c` MMQ `s_waitcnt` 37–38 → 84–85 and J=64 at 253 VGPR; `v_dot8_u32_u4` "same 1-op/cycle SIMD32 rate as `v_dot4_i32_i8`".
[^n-0007]: same repo, `patches/0007-ggml-cuda-use-gfx1030-v_dot8_u32_u4-in-RDNA2-Q4_0-Q4.patch` @ [`e519de39576d323c3e22961c91e617e666c1078b`](https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/blob/e519de39576d323c3e22961c91e617e666c1078b/patches/0007-ggml-cuda-use-gfx1030-v_dot8_u32_u4-in-RDNA2-Q4_0-Q4.patch): `GGML_HIP_DOT8_AVAILABLE` for RDNA2/3/4, `ggml_hip_pack_u8_pair_to_u4`, `sw = udot8(q, 0x11111111)`, `sumi = ((uhi << 4) + ulo) − (sw << 7)` (patch header: upstream-branch commit `5c7deff98875bd1793473f127ee916e10b31c643`, 2026-12-04).
[^n-slc]: same repo, `patches/combined-gfx1030-ee46715-to-4e7c7f2.patch` @ [`e519de39576d323c3e22961c91e617e666c1078b`](https://github.com/s1mply-parad0x1cal/llama-cpp-navi21-optimizations/blob/e519de39576d323c3e22961c91e617e666c1078b/patches/combined-gfx1030-ee46715-to-4e7c7f2.patch#L4168-L4229): `mmvq.cu` `GGML_RDNA2_MALL_SLC 0`, `nt_int_b2` / `nt_int_b4` / `nt_half_to_float`, Q4_K nontemporal scale loads.
[^llvm-gfx1030]: llvm-project `llvm/lib/Target/AMDGPU/GCNFeatures.td` @ [`b25fedad233c29869ea37097325fc799a85694e1`](https://github.com/llvm/llvm-project/blob/b25fedad233c29869ea37097325fc799a85694e1/llvm/lib/Target/AMDGPU/GCNFeatures.td#L2331-L2345) L2331–L2345 `FeatureISAVersion10_3_0`: Dot1/2/5/6/7/10, `FeatureMaxWavesPerEU16`; L2351–L2360 `FeatureISAVersion11_Common` and L2467–L2481 `FeatureISAVersion12`: Dot7/8/9/10(/11/12), no Dot1. gfx1030 → `FeatureISAVersion10_3_0` in `GCNProcessors.td` L192.
[^llvm-feat]: same file @ [`b25fedad233c29869ea37097325fc799a85694e1`](https://github.com/llvm/llvm-project/blob/b25fedad233c29869ea37097325fc799a85694e1/llvm/lib/Target/AMDGPU/GCNFeatures.td#L903-L941) L903–L941: feature descriptions for `dot1` … `dot10-insts`.
[^clang-b]: `clang/include/clang/Basic/BuiltinsAMDGPU.td` @ [`b25fedad233c29869ea37097325fc799a85694e1`](https://github.com/llvm/llvm-project/blob/b25fedad233c29869ea37097325fc799a85694e1/clang/include/clang/Basic/BuiltinsAMDGPU.td#L505-L516) L505–L516: `sdot4`/`sdot8` = `dot1-insts`, `udot4`/`udot8` = `dot7-insts`, `sudot4`/`sudot8` = `dot8-insts`, `fdot2` = `dot10-insts`, `sdot2`/`udot2` = `dot2-insts`.
[^llvm-vop3p]: `llvm/lib/Target/AMDGPU/VOP3PInstructions.td` @ [`b25fedad233c29869ea37097325fc799a85694e1`](https://github.com/llvm/llvm-project/blob/b25fedad233c29869ea37097325fc799a85694e1/llvm/lib/Target/AMDGPU/VOP3PInstructions.td#L822-L835) L822–L835 (`V_DOT8_U32_U4` under `HasDot7Insts`; `V_DOT8_I32_I4` under `HasSignedDotInsts`, "On GFX11+, these map to IU8/IU4 hardware with neg_lo bits set"), L3056–L3057 (gfx11 signed-dot reals 0x16/0x18), L3477–L3482 (`V_DOT8_U32_U4` `gfx10_gfx11_gfx12_gfx13<0x19>`, `V_DOT8_I32_I4` `gfx10<0x18>`); `HasSignedDotInsts` = `hasDot1Insts() || hasDot8Insts()` in `AMDGPU.td` L538.
[^llvm-vop2]: `llvm/lib/Target/AMDGPU/VOP2Instructions.td` @ [`b25fedad233c29869ea37097325fc799a85694e1`](https://github.com/llvm/llvm-project/blob/b25fedad233c29869ea37097325fc799a85694e1/llvm/lib/Target/AMDGPU/VOP2Instructions.td#L1344-L1390) L1344–L1352 (`V_DOT2C_F32_F16` Dot5, `V_DOT4C_I32_I8` Dot6, `V_DOT8C_I32_I4` Dot3), L1373–L1390 (no-clamp `sdot4` → `V_DOT4C_I32_I8_e32` under Dot6; `sdot8` → `V_DOT8C_I32_I4_e32` under Dot3).
[^isa]: AMD, *"RDNA 2" Instruction Set Architecture Reference Guide* (doc 70648): "Feature Changes in RDNA2 Devices" dot-product list; VOP3P opcodes 19–25 `V_DOT2_F32_F16` … `V_DOT8_U32_U4`. <https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture>
[^model]: Host model `probes/u4-dot8-offset-2026-12-07/nibble_model.c` → `nibble_model.out` (2026-12-07). It emulates `v_dot8_u32_u4` / `v_dot8_i32_i4` with clamp=0 per the ISA semantics above. Exhaustive 16 × 256 single-element cases; 200,000 random blocks (`x = u+v`, `u, v ~ U(−1,1)`; Q8_1-style `y = rint(x/(amax/127))`; Q4_0 nibbles uniform). This is a model of the instruction semantics, not a silicon run.
[^probe]: Compile-only probe `probes/u4-dot8-offset-2026-12-07/` (`build.sh`, `parse.py`, `results_hipcc571.txt`, `results_rocm714.txt`, `ce_clang-rocm-71400.s`), 2026-12-07. Box: Debian hipcc 5.7.1 (HIP 5.7.31921, clang 17.0.6) `--offload-arch=gfx1030 -O3 --save-temps`. Compiler Explorer API `clang-rocm-71400` with `-x hip --offload-arch=gfx1030 -O3 --offload-device-only -nogpulib -nogpuinc -fms-extensions -DNOHIP -g0 -S`. VGPR/SGPR/LDS/scratch/Occupancy are taken from the compiler's kernel-info comments. ROCm 10.0.0 on Compiler Explorer crashed in `SIOptimizeExecMasking` with Compiler Explorer's default `-g`, so it is not reported.
[^probe-nt]: Same probe: `nt_width<0>` / `nt_width<1>` and `row_dot<1, 1>` / `row_dot<1, 2>` `global_load*` lines in `dot8_probe-hip-amdgcn-amd-amdhsa-gfx1030.s` (clang 17, regenerated by `build.sh`) and `ce_clang-rocm-71400.s`; ROCm 7.14 IR in `ce_clang-rocm-71400.ll` (`row_dot<1,2>`: `load <4 x i32>, ptr addrspace(1) %qs, align 2` with no `!nontemporal`).
[^extras]: opengfx1030/vllm-rdna `rdna_extras` @ [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/tree/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc): `git grep` for `udot8|sdot8|nontemporal_load` in `csrc/`. NT loads are in `mono_qsa_decode_rdna2.cu` (`k16` = 4 × u32), `skinny_gemms_rdna2.cu` (`gemv_u32x4`), `moe_lowp_offload_rdna2.cu` (`i32x4`), `fused_kda_decode_kernel_rocm.cu` (`f32x4`), `hc_prefill_rdna2.cu` / `mono_gdn_rdna2.cu` (scalar `float`), and quickreduce (≥ 32-bit). No dot8 builtins.
