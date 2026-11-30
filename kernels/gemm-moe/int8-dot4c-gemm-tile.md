---
title: "External: exact INT8 v_dot4c GEMM tile (unixyo/rdna2-diffusion-sage-hip) — shape and occupancy on gfx1030"
sources:
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/commit/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/commit/377321e268d1f7366f028689cd1f3d71b66590c6
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/commit/079c5475b83ec17a1e3f8bfcb432a1f84a42628b
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_v4.inc
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_wide_v4.inc
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_lds_only_v4.inc
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/README.md
  - https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/LICENSE
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/vgpr-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/arch-and-memory/architecture.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/dot-issue-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/fence-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/kernels/quant/w8a8.md
---
# External: exact INT8 `v_dot4c` GEMM tile (unixyo/rdna2-diffusion-sage-hip)

Idle HIP/ISA research, 2026-11-30. Back to the [GEMM and MoE index](README.md). Companions: [sdot4-explore.md](../quant/sdot4-explore.md), [w8a8.md](../quant/w8a8.md) (the dest W8A8 `sdot4` kernel), [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md), [dot-issue-occupancy.md](../../silicon/occupancy/dot-issue-occupancy.md).

**Subject.** `unixyo/rdna2-diffusion-sage-hip` (MIT) is a diffusion-model HIP library for gfx1030.[^lic] Pins used here:

- **v4** `6d18f864` (2026-11-28 14:41 Paris), "exact v4 INT8 GEMMs".[^c-v4]
- **v3.0** `377321e2` (2026-11-27 10:15 Paris).[^c-v3]
- **main** `079c5475` (2026-11-28 21:37 Paris). `git diff 6d18f864 079c5475 -- src/ README.md` is empty, so every `src/` line cited at v4 is also the main-head line.[^c-main]

**Scope.** This page covers shape and occupancy only. The repo README reports TOPS figures for its GEMM: "61.0–66.0 TOPS", "~67.7 TOPS" for ID 10, and "70.1 TOPS" in the v3.0 commit title. Those are the author's numbers on their card, not ours, and we have not re-run them. No tok/s appears on this page.[^readme-gemm][^c-v3]

## Take / Leave

| | |
|---|---|
| **Take Later (idea only)** | A 128×128×64 INT8 tile run by **256 threads with an 8×8 i32 micro-tile per lane** compiles to 113–116 VGPR with 0 spills (hipcc 5.7.1). That puts it on the **8 waves/SIMD** rung. With the XOR swizzle, LDS is exactly 32,768 B, so **4 WG/WGP**. The dest `D1_I8` uses the same block tile and LDS with 128 threads and 8×16 per lane, and sits at 4 waves/SIMD (PR-reported 229 VGPR). The cost of the extra waves is 33 % more LDS dwords per `sdot4` (arithmetic, §5). This is an A/B candidate for a later W8A8 prefill design. It is not a change to anything on dest. |
| **Take Later (idea only)** | `row ^ ((kk >> 2) * 8)` is a quarter-grouped XOR swizzle on a K-major `[BK/4][BM]` dword layout. It removes the +4 pad, and the pad is the difference between 33,792 B (3 WG/WGP) and 32,768 B (4 WG/WGP). Arithmetic says it is conflict-free for the transposed stores under both the 64-bank and the 32-bank-half view, where the +4 pad is 2-way under the 32-bank view (§4). |
| **Leave** | Their shape-keyed dispatch tables (exact `(M, N, K)` triples from diffusion models), the diffusion shim, and all speed claims.[^f-dispatch] |
| **Leave** | The "LDS-only barrier" (ID 10, no `buffer_gl0_inv`) as a general trick. It relies on global operands being read-only inside the kernel. The proof README the source cites, `experiments/v4_gemm/README.md`, is **not present** in the tree at `6d18f864` or `079c5475` (`git ls-tree`). Treat it as (unsourced) beyond the source comment.[^f-ldsonly] |

## 1. Kernel family and dispatch

All variants share one body: `acc[8][8]` i32 per lane, 2-stage LDS, and an fp32 epilogue.[^f-prod][^f-v4-prefetch][^f-wide][^f-ldsonly]

| ID / route | Kernel | BM×BN×BK | Threads (waves) | Bounds / `waves_per_eu` |
|---|---|---|---|---|
| P2 default (`K % 64 == 0`) | `rdna2_sdot4_128x128_prod<…, 64, …, KK_UNROLL, LDS_SWIZZLE>` | 128×128×64 | 256 (8) | `__launch_bounds__(256)`, `amdgpu_waves_per_eu(6, 8)` [^f-prod] |
| P2 (`K % 32 == 0` only) | same, `BK = 32` | 128×128×32 | 256 (8) | same [^f-dispatch] |
| v4 ID 1–4 | `rdna2_sdot4_128x128_prefetch_v4<…, PIPELINE, LDS_SWIZZLE>` (in-K-loop LDS register prefetch) | 128×128×64 | 256 (8) | `(256)`, `(4, 8)` [^f-v4-prefetch] |
| v4 ID 5/6, 7/8, 9 | `rdna2_sdot4_wide_v4<…, TM, TN, …>` | 256×128 / 128×256 / 256×256 ×64 | `TM·TN/64` = 512 (16) / 512 / 1024 (32) | `((TM·TN)/64)`, `(4, 8)`; `static_assert` LDS ≤ 65,536 [^f-wide] |
| v4 ID 10 | `rdna2_sdot4_128x128_lds_only_v4` (P2 body with LDS-only barrier) | 128×128×64 | 256 (8) | `(256)`, `(6, 8)` [^f-ldsonly] |

The v4 launcher sends `candidate_id == 0` to the full P2 route. So does anything with `K % 64 != 0`, non-fp32 output, a residual, or `split_k > 1`.[^f-v4-launch] Split-K (`rdna2_sdot4_128x128x64_splitk_prod`) exists but is not covered here.[^f-splitk]

## 2. Thread → output mapping (per-wave micro-tile)

- `ty = tid >> 4`, `tx = tid & 15` (a 16×16 thread grid). Lane rows are `ty·4 + {0..3}` and `ty·4 + 64 + {0..3}`. Lane columns are `tx·4 + {0..3}` and `tx·4 + 64 + {0..3}`. So each lane owns a split **8×8** block of `C`: 64 i32 accumulators.[^f-prod-map]
- **Per wave (arithmetic):** wave `w` holds `ty ∈ {2w, 2w+1}`. It covers M rows `8w..8w+7` and `64+8w..64+8w+7`, which is 16 rows × all 128 N columns = 2,048 outputs, 64 per lane.
- **Inner step.** Each `kk` (4 i8 of K) reads 2 × `int4` of A and 2 × `int4` of B from LDS (4 `ds_read_b128`, 16 dwords). It then issues 8 × 8 = 64 `sdot4` (`mma_8x8_sdot4`). BK = 64 gives 16 `kk` steps per K tile, so 1,024 `sdot4` per lane per tile (arithmetic).[^f-mma][^f-prod-loop]
- **Block order.** A `GROUP_M = 8` grouped pid → (bm, bn) mapping, the usual grouped tile order for L2 reuse.[^f-prod-tile]

## 3. Occupancy (occupancy first)

**Probe.** The source was the unmodified `src/rdna2_diffusion.hip` @ `6d18f864`, which `#include`s all three v4 `.inc` files. It was compiled with `hipcc --offload-arch=gfx1030 -O3 -c -save-temps` and read from the `.s` `amdhsa.kernels` metadata. Toolchain: **Debian hipcc / HIP 5.7.31921, clang 17.0.6**. This is **not** the ROCm 7.14.0 dest pin, so re-check the VGPR numbers there. Exact commands and raw tables are in [`probes/int8-dot4c-gemm-tile-2026-11-30/`](../../probes/int8-dot4c-gemm-tile-2026-11-30/README.md). All 229 kernels in the object have `amdhsa_workgroup_processor_mode 1` (WGP mode), wave32, 0 VGPR/SGPR spills and 0 private segment.[^probe]

**Ladder.** Waves/SIMD = `min(16, floor(1024 / alignTo(vgpr, 16)))`. In WGP mode a WG's waves spread over the 4 SIMD32s. LDS is 128 KiB/WGP, and one WG can use at most 64 KiB. WG/WGP = min(VGPR term, LDS term). SGPRs never bind on GFX10+.[^wiki-vgpr][^wiki-arch-lds][^wiki-w8a8-count]

Rows below are the `<SCALAR_B=false, HAS_BIAS=false, HAS_RESIDUAL=false, SEPARATE_FMA=false>`, fp32-out instantiations. The other epilogue flavours range from 100 to 116 VGPR for P2 and up to 131 for the v4 prefetch variants. See `meta-all-summary.txt`.[^probe]

| Kernel (template tail) | VGPR → aligned → waves/SIMD | SGPR | LDS (B) | WG/WGP: VGPR term, LDS term → **result** | Waves/SIMD resident |
|---|---|---|---|---|---|
| P2 `prod<64,0,1,false>` (pad, unroll 1) | 113 → 128 → 8 | 31 | 33,792 | 4, 3 → **3** (LDS) | 6 |
| P2 `prod<64,0,2,false>` (pad, u2) | 115 → 128 → 8 | 31 | 33,792 | 4, 3 → **3** (LDS) | 6 |
| P2 `prod<64,0,4,true>` (XOR, u4) | 116 → 128 → 8 | 31 | 32,768 | 4, 4 → **4** | **8** |
| P2 `prod<32,…>` (BK 32, pad) | 100–105 → 112 → 9 | 29 | 16,896 | 4 (9/2), 7 → **4** | 8 |
| v4 prefetch `PIPELINE 0` (ID 1 swz / 3 pad) | 129 / 131 → 144 → 7 | 31 | 32,768 / 33,792 | 3 (7/2), 4 / 3 → **3** (VGPR) | 6 |
| v4 prefetch `PIPELINE 1` (ID 2 swz / 4 pad) | 116 → 128 → 8 | 31 | 32,768 / 33,792 | 4, 4 / 3 → **4 / 3** | 8 / 6 |
| v4 wide 256×128 or 128×256, XOR u4 (ID 5/7) | 110 → 112 → 9 | 30 | 49,152 | 2 (9/4), 2 → **2** | 8 |
| v4 wide 256×128 or 128×256, pad u2 (ID 6/8) | 107–108 → 112 → 9 | 30 | 50,176 | 2, 2 → **2** | 8 |
| v4 wide 256×256 XOR u4 (ID 9) | 103 → 112 → 9 | 29 | 65,536 | 1 (9/8), 2 → **1** (VGPR) | 8 |
| v4 LDS-only (ID 10), same template as P2 | 113 / 115 / 116 (pad u1 / pad u2 / XOR u4) | 31 | as P2 | as P2 | 6 / 6 / 8 |

How to read it (arithmetic from the table):

- The **XOR swizzle buys the 4th WG**. 2 stages × (16 × 128 + 16 × 128) dwords × 4 B = 32,768 B, and 4 × 32,768 = 131,072 B fits the WGP exactly. With the +4 pad it is 2 × 16 × (132 + 132) × 4 = 33,792 B, and `floor(131072 / 33792) = 3`. The source header says the same thing ("32 KiB -> 4 WGs/WGP").[^f-header][^f-prod-tile]
- `amdgpu_waves_per_eu(6, 8)` on P2 is satisfied with margin. 113–116 VGPR is 12–15 below the 128 → 7-wave cliff.[^f-prod][^wiki-vgpr]
- v4 `PIPELINE 0` keeps two full A/B fragment sets live (16 → 32 dwords). That costs about 15 VGPR (116 → 131), drops it to the 7-wave rung, and makes it **VGPR-bound at 3 WG/WGP even with the swizzle**. `PIPELINE 1` "reuses dead operand slots" and stays at 116. The source comment states that intent.[^f-v4-prefetch-loop]
- The wide tiles reach the same 8 waves/SIMD with fewer, larger WGs. 256×256 is one WG per WGP, with 32 waves = 8 per SIMD.
- **What 8 waves does *not* buy.** Each lane already has 64 independent `sdot4` accumulators per `kk`. That is far above the ~5 independent chains the wiki's DOT-issue page says one wave needs to issue a `v_dot4c` every cycle. So the extra waves hide LDS and global latency; they do not hide DOT latency.[^wiki-dot-issue]

## 4. LDS layout and bank handling

**Layout.** `__shared__ int32_t As[2][BK/4][STRIDE_A]` and `Bs[2][BK/4][STRIDE_B]`. Each dword packs 4 consecutive K bytes of one row, so the layout is **K-major in dword rows, M (or N) along the bank axis**. `STRIDE = 128 + (LDS_SWIZZLE ? 0 : LDS_PAD)` with `LDS_PAD = 4`. The swizzle is `lds_column(row, kk) = row ^ ((kk >> 2) * (32 / K_CHUNKS))`, where `K_CHUNKS = BK/16`, giving `row ^ (8·(kk>>2))` at BK = 64. The XOR term is a multiple of 8, so the 4-dword `int4` fragment at `ty·4` / `tx·4` stays contiguous and 16-B aligned.[^f-prod-tile][^f-pad]

**Store side (global → LDS, transposed scalar stores).** Lane `l` of wave `w` has `kc = l % 4` and `r = 8w + l/4` (rows; +64 for the second load). It stores component `c` of its `int4` to `[(4·kc + c)][col(r)]`. The banks below are arithmetic with the wiki's `bank = dword mod 64` and the 32-bank-half caveat:[^wiki-arch-lds]

| Layout | Bank of (kc, r) for one store instruction | 64-bank view | 32-bank-half view |
|---|---|---|---|
| No pad, no swizzle (not shipped) | `r mod 64` (4 kc lanes share each r) | 4-way | 4-way |
| +4 pad (stride 132) | `(16·kc + 4·c + r) mod 64` → offsets {0–7, 16–23, 32–39, 48–55} | conflict-free | 2-way (kc 0/2 and 1/3 alias) |
| XOR (stride 128) | `(r ^ 8·kc) mod 64` → 32 distinct dwords inside one 32-aligned window | conflict-free | conflict-free |

The compiler pairs these stores as `ds_write2st64_b32`: 16 per lane on the swizzled path. On the padded path it uses 13 `ds_write2st64_b32` + 3 `ds_write2_b32`.[^probe]

**Read side (LDS → VGPR, `ds_read_b128`).** A fragments are indexed by `ty`, which has only 2 values per wave, so each A read is a 2-address broadcast. B fragments are indexed by `tx`: 16 distinct 4-dword chunks covering 64 consecutive dwords, with lanes `l` and `l+16` reading the same address. Neither the pad nor the XOR (≤ 24, a multiple of 8) breaks that contiguity within the 64-dword window. Arithmetic only; there is no silicon counter run.[^f-prod-loop]

## 5. Staging and pipeline

- **Register-staged double buffering.** `load_gmem(ks+1)` puts the next K tile into registers: `LOADS_PER_THR = 2` `int4` each of A and B, i.e. 64 B per row covered by 4 consecutive lanes. It issues *before* the compute on `buf`. After compute, `store_lds(next_buf)` is followed by **one `__syncthreads()` per K tile**. There are 2 LDS stages and no `ds` DMA / LDS-direct loads.[^f-prod-stage][^f-prod-loop]
- **ISA census** (one instantiation each; full list in the probe):

  | Variant | `v_dot4c_i32_i8_e32` | `ds_read_b128` | `global_load_dwordx4` | `s_barrier` | `buffer_gl0_inv` |
  |---|---|---|---|---|---|
  | P2 u1 pad | 64 | 4 | 8 | 2 | 2 |
  | P2 u4 XOR | 256 | 16 | 8 | 2 | 2 |
  | ID 10 u4 XOR | 256 | 16 | 8 | 2 | **0** |
  | wide 256×256 | 256 | 16 | 4 | 2 | 2 |

  The 64 → 256 `v_dot4c` count is `KK_UNROLL` 1 → 4 (64 per `kk`). Each kernel has two barriers: prologue and loop. In WGP mode, `__syncthreads` (workgroup-scope acquire) brings a `buffer_gl0_inv`, and ID 10's hand-rolled `s_waitcnt lgkmcnt(0); s_barrier` drops it.[^probe][^f-ldsonly][^wiki-fence]
- **LDS traffic per DOT (arithmetic).** This tile reads 16 LDS dwords per 64 `sdot4` per lane (0.25 dword/`sdot4`). The dest `D1_I8` reads 8 A + 16 B `ds_read_b64` = 48 dwords per 256 `sdot4` (0.1875). That is the price of the smaller 8×8 micro-tile.[^wiki-w8a8-tile]

## 6. ISA confirmation: it really is `v_dot4c_i32_i8`

`sdot4_i8(a, b, c)` is `__builtin_amdgcn_sdot4(a, b, c, false)`: signed i8, no clamp.[^f-sdot4] In the probe `.s`, the whole object has **32,256 `v_dot4c_i32_i8_e32`** (4-byte VOP2, accumulator tied to `vdst`) and **0** VOP3P `v_dot4_i32_i8`. That matches the wiki's LLVM lowering rule: no-clamp `sdot4` selects the `C` form.[^probe][^wiki-dot-issue-c] The README's "`v_dot4c`" wording is consistent with this.[^readme-gemm]

## 7. What "exact" means

- **Integer core.** All accumulation is i32 in strictly increasing-K order per accumulator. The source states that the XOR "only permutes each LDS K row; the original row/value pairing and increasing-K int32 accumulation order remain unchanged".[^f-prod-tile]
- **Epilogue.** `float(acc) * (scale_a[row] * scale_b[col])`, then `+ bias`, then optionally `fmaf(val, rs, residual)`. A `SEPARATE_FMA` variant compiles under `#pragma clang fp contract(off)`. `scale_a` is per-row (per token), and `scale_b` is per-column (per output channel) or a scalar. Output is fp32, fp16, or bf16 (RNE helper).[^f-epi][^f-prod-epi]
- **Overflow guard (arithmetic).** The launcher caps `K ≤ 131071`. Max |a·b| for i8 is 128·128 = 16,384, and 131,071 × 16,384 = 2,147,467,264 ≤ 2³¹ − 1 = 2,147,483,647, while 131,072 × 16,384 = 2³¹ overflows. So the cap is exactly the i32 no-overflow bound.[^f-v4-launch]
- **"Exact" is a reproducibility claim, not a numerics claim.** The README's "0-ULP vs P2" / `bitwise_eq=True, max_abs=0.0` compares the v4 candidates against their own P2/reference INT8 path. The INT8 quantization of activations and weights is still lossy versus fp16, and `float(acc)` rounds once |acc| > 2²⁴ (arithmetic).[^readme-gemm]

## 8. Mapping to our use (W8A8 `sdot4` dense prefill on gfx1030)

- **Layout fits.** A is `[M][K]` i8 and B is `[N][K]` i8, both K-contiguous with 16-B aligned rows. That matches a `Linear` weight `[N, K]` and per-token activation rows. Their per-row × per-column fp32 scales are the same epilogue shape as the dest `D1`, which uses `acc · a_scale[row] · w_scale[col] + bias`.[^f-v4-launch][^wiki-w8a8-tile]
- **Versus dest `gemm_w8a8_i8_kernel<D1_I8>`** (128×128×64, 128 threads, 8×16 per lane, 32 KiB LDS, 229 VGPR per PR #221 on ROCm 10.0 → 4 waves/SIMD, 4 WG/WGP): this tile has the same block tile and LDS, twice the threads, and half the per-lane tile. That gives 8 waves/SIMD at 4 WG/WGP but 33 % more LDS read dwords per `sdot4`. The VGPR figures come from different compilers (5.7.1 here, ROCm 10.0 for the dest), so the comparison is indicative only.[^wiki-w8a8-tile]
- **Verdict.** Take Later as a geometry A/B idea for the W8A8 prefill design space, gated on a 7.14 compile and silicon A/B. Nothing here is a bug in, or a required change to, the extras HIP kernels. No UNC card changes.

## Sources

1. unixyo/rdna2-diffusion-sage-hip commits `6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8` (v4), `377321e268d1f7366f028689cd1f3d71b66590c6` (v3.0), `079c5475b83ec17a1e3f8bfcb432a1f84a42628b` (main head, 2026-11-30); MIT `LICENSE`.
2. `src/rdna2_diffusion.hip`, `src/rdna2_gemm_v4.inc`, `src/rdna2_gemm_wide_v4.inc`, `src/rdna2_gemm_lds_only_v4.inc`, `README.md` @ `6d18f864` (line permalinks in footnotes).
3. Box probe 2026-11-30: `probes/int8-dot4c-gemm-tile-2026-11-30/` (Debian hipcc 5.7.1 / clang 17.0.6, `--offload-arch=gfx1030 -O3`).
4. This wiki @ `21b7ac68e161e2bab13a088d8263831cc9aecffd`: `silicon/occupancy/vgpr-occupancy.md`, `silicon/arch-and-memory/architecture.md`, `silicon/occupancy/dot-issue-occupancy.md`, `silicon/occupancy/fence-occupancy.md`, `kernels/quant/w8a8.md` (each carries its own primary sources).

[^lic]: `LICENSE` (MIT) @ `6d18f864`. <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/LICENSE>
[^c-v4]: Commit `6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8`, 2026-11-28 22:41:52 +0900, "feat(v4): integrate P2 strided attention, exact v4 INT8 GEMMs, and unit-temporal Conv2d VAE". <https://github.com/unixyo/rdna2-diffusion-sage-hip/commit/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8>
[^c-v3]: Commit `377321e268d1f7366f028689cd1f3d71b66590c6`, 2026-11-27 18:15:18 +0900, "v3.0: RDNA2 gfx1030 Direct HIP D128/D64 Flash & Sage Attention, INT8 GEMM (70.1 TOPS) + C++ shim, and MOSS SITU fusion". The `rdna2_sdot4_128x128_prod` signature, bounds and LDS layout are already present there (L74-L98). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/377321e268d1f7366f028689cd1f3d71b66590c6/src/rdna2_diffusion.hip#L74-L98>
[^c-main]: Commit `079c5475b83ec17a1e3f8bfcb432a1f84a42628b`, 2026-11-29 05:37:50 +0900, "chore: remove internal handoff note and ignore HANDOFF_*.md". <https://github.com/unixyo/rdna2-diffusion-sage-hip/commit/079c5475b83ec17a1e3f8bfcb432a1f84a42628b>
[^readme-gemm]: `README.md` @ `6d18f864` L15-L17 (v4 "Exact INT8 `v_dot4c` GEMM … 0-ULP vs P2", IDs 9/10), L32, L111 ("`bitwise_eq=True`, `max_abs=0.0`"). Author-reported, not re-run. <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/README.md#L15-L17> ; <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/README.md#L111>
[^f-header]: `src/rdna2_diffusion.hip` L14-L24 (header: "quarter-grouped XOR LDS swizzle (32 KiB -> 4 WGs/WGP), 100% bit-exact int32 accumulation"). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L14-L24>
[^f-pad]: `src/rdna2_diffusion.hip` L26 `#define LDS_PAD 4`. <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L26>
[^f-sdot4]: `src/rdna2_diffusion.hip` L28-L34 (`__builtin_amdgcn_sdot4(a, b, c, false)`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L28-L34>
[^f-epi]: `src/rdna2_diffusion.hip` L36-L62 (`apply_epi_nofma` under `fp contract(off)`, `apply_epi`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L36-L62>
[^f-mma]: `src/rdna2_diffusion.hip` L64-L72 (`mma_8x8_sdot4`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L64-L72>
[^f-prod]: `src/rdna2_diffusion.hip` L74-L92 (`amdgpu_waves_per_eu(6, 8)`, `__launch_bounds__(256)`, `rdna2_sdot4_128x128_prod`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L74-L92>
[^f-prod-tile]: `src/rdna2_diffusion.hip` L93-L130 (BM/BN 128, `BK4`, `K_CHUNKS`, `STRIDE_*`, `lds_column` XOR and accumulation-order comment, `GROUP_M = 8`, `As`/`Bs[2][BK4][STRIDE]`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L93-L130>
[^f-prod-map]: `src/rdna2_diffusion.hip` L121-L123 (`ty`, `tx`) and L181-L182 (`a_off0/1`, `b_off0/1`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L121-L123> ; <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L181-L182>
[^f-prod-stage]: `src/rdna2_diffusion.hip` L139-L172 (`LOADS_PER_THR`, `load_gmem`, `store_lds`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L139-L172>
[^f-prod-loop]: `src/rdna2_diffusion.hip` L174-L209 (prologue load/store/sync, K loop with next-tile `load_gmem`, `int4` LDS reads, `mma_8x8_sdot4`, `store_lds(next_buf)` + `__syncthreads`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L174-L209>
[^f-prod-epi]: `src/rdna2_diffusion.hip` L211-L267 (per-row `scale_a`, per-col or scalar `scale_b`, bias, residual, fp32/fp16/bf16 stores). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L211-L267>
[^f-splitk]: `src/rdna2_diffusion.hip` L270-L275 (`rdna2_sdot4_128x128x64_splitk_prod`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L270-L275>
[^f-dispatch]: `src/rdna2_diffusion.hip` L826-L888 (P2 dispatch: schedule IDs, shape-keyed `use_swizzle4` / `use_pad_u2` tables, BK 64 vs 32 fallback). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_diffusion.hip#L826-L888>
[^f-v4-prefetch]: `src/rdna2_gemm_v4.inc` L1-L21 (`rdna2_mma4_v4`, `amdgpu_waves_per_eu(4, 8)`, `__launch_bounds__(256)`, `rdna2_sdot4_128x128_prefetch_v4`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_v4.inc#L1-L21>
[^f-v4-prefetch-loop]: `src/rdna2_gemm_v4.inc` L126-L180 (PIPELINE 0 vs 1; "the rolling variant reuses dead operand slots instead of keeping two complete 16-register fragments live"). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_v4.inc#L126-L180>
[^f-v4-launch]: `src/rdna2_gemm_v4.inc` L245-L266 (`rdna2_int8_gemm_v4_tuned_launch`: candidate list, `K ≤ 131071`, `K % 32`, 16-B alignment, P2 fallback rule). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_v4.inc#L245-L266>
[^f-wide]: `src/rdna2_gemm_wide_v4.inc` L1-L32 (`__launch_bounds__((TM * TN) / 64)`, `waves_per_eu(4, 8)`, LDS `static_assert ≤ 65536`) and L205-L231 (`rdna2_dispatch_wide_v4`, IDs 5–9). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_wide_v4.inc#L1-L32> ; <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_wide_v4.inc#L205-L231>
[^f-ldsonly]: `src/rdna2_gemm_lds_only_v4.inc` L1-L18 (`s_waitcnt lgkmcnt(0)` + `__builtin_amdgcn_s_barrier`; comment citing `experiments/v4_gemm/README.md`, which is absent from the tree at `6d18f864` and `079c5475`). <https://github.com/unixyo/rdna2-diffusion-sage-hip/blob/6d18f864afd52a72611ae4b0d6bc5c983ac2cfa8/src/rdna2_gemm_lds_only_v4.inc#L1-L18>
[^probe]: Box probe 2026-11-30, [`probes/int8-dot4c-gemm-tile-2026-11-30/`](../../probes/int8-dot4c-gemm-tile-2026-11-30/README.md): `meta-base.txt`, `meta-all-summary.txt`, `isa-census.txt`, `wgp-mode-count.txt`, `toolchain.txt`. Compiler: HIP 5.7.31921 / Debian clang 17.0.6, not the ROCm 7.14.0 pin. Codegen only, not a V620 run.
[^wiki-vgpr]: This wiki, `silicon/occupancy/vgpr-occupancy.md` L16 (ladder, SGPRs never bind) and L56 (alloc granule 16). <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/vgpr-occupancy.md#L16>
[^wiki-arch-lds]: This wiki, `silicon/arch-and-memory/architecture.md` L60 (LDS 128 kB/WGP, 64 banks, one WG ≤ 64 kB) and L337 (64 banks = two sets of 32, one per CU). <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/arch-and-memory/architecture.md#L60> ; <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/arch-and-memory/architecture.md#L337>
[^wiki-w8a8-count]: This wiki, `kernels/quant/w8a8.md` L37 and L49 (WG/WGP = min(VGPR, LDS); WGP-mode wave spread over 4 SIMD32s). <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/kernels/quant/w8a8.md#L37-L49>
[^wiki-w8a8-tile]: This wiki, `kernels/quant/w8a8.md` L41 (`D1_I8` row) and L52 (GEMM tile, b64 fragments, 256 `sdot4` vs 8 A + 16 B reads per K step); dest epilogue in the "Tail and epilogue" bullet. <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/kernels/quant/w8a8.md#L41-L55>
[^wiki-dot-issue]: This wiki, `silicon/occupancy/dot-issue-occupancy.md` L22 (~5 ready waves or ~5 independent accumulators saturate DOT issue). <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/dot-issue-occupancy.md#L22>
[^wiki-dot-issue-c]: This wiki, `silicon/occupancy/dot-issue-occupancy.md` L48 and L98 (no-clamp `sdot4` → VOP2 `V_DOT4C_I32_I8_e32`, `$vdst = $src2`). <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/dot-issue-occupancy.md#L98>
[^wiki-fence]: This wiki, `silicon/occupancy/fence-occupancy.md` L28-L29 (workgroup scope emits at most `buffer_gl0_inv`, none in CU mode). <https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/fence-occupancy.md#L28-L29>
