---
title: "rdna_hint_flex (HadamardINT2-FP16 v3.2) on gfx1030 — kernel contract"
updated: 2026-12-07
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a
  - https://github.com/opengfx1030/vllm-rdna/compare/8015ea485b7f6c0298d8f98ce6e824ce1c444c45...b74028935393d1e21f73f80f65f506c9ea4639af
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/torch_bindings.cpp
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/ops.h
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/model_executor/layers/quantization/rdna_hint_flex.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/model_executor/layers/quantization/rdna_hint_flex_moe.py
  - https://github.com/opengfx1030/vllm-rdna/commit/c7bf3c962fe3ea8e4b4396ab3229336afdc57c8c
  - https://github.com/opengfx1030/vllm-rdna/commit/f2ac9370201fd6c095e684287bf357fbaed408dd
  - https://github.com/opengfx1030/vllm-rdna/commit/64b22aeb11c0b32571e4cd0da9bbaceb72e3c48a
  - https://github.com/opengfx1030/vllm-rdna/commit/326af898e270a8359915cf6ed054a57baa2d0a39
  - https://github.com/opengfx1030/vllm-rdna/commit/4dbfd4c8e56dd176a4ea3f97dcdd3f51b534ee22
  - https://github.com/opengfx1030/vllm-rdna/commit/10cf5bbe5293ffe301877bbbd1d8061fca9e5662
  - https://github.com/opengfx1030/vllm-rdna/commit/491b7d50707718f338fd0b5dd07f2f81d343c3cf
  - https://github.com/opengfx1030/vllm-rdna/compare/3e2743351c97bd3f4367a23248b0e88495a249dd...2c6d5d450d0c74893ae8c10daee8352dac234e11
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_kernel.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_table.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/vllm/model_executor/layers/quantization/rdna_hint_flex.py
  - https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/tools/rdna/recipes/27b-hi2-tp2.env
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/pull/231
  - https://github.com/opengfx1030/vllm-rdna/pull/240
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/rdna_hint_flex_dense_gemm_table.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/quantization/rdna_hint_flex_names.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
---
# rdna_hint_flex (HadamardINT2-FP16 v3.2) on gfx1030 — kernel contract

## Update @ dest `rdna_extras` `e7dce791`: small-tile dense designs D7–D12 (#264) (2026-12-07)

#264 adds six small-tile dense designs, D7–D12: 16×16, 16×32, 32×32, 32×64, 64×64 and 16×64, all with BK 64. On box clang 17 they take 40–190 VGPR and 8,192–32,768 B LDS, with 0 spills and 0 scratch. The 64×64 design is LDS-bound at 4 WG/WGP. The PR quotes "38-203 VGPR, 27-28 SGPR, 8-32 KiB LDS, 0 spills, 0 scratch". The designs run only under `VLLM_RDNA_HIP_PREFILL_GEMM=1`, which defaults to `"0"`.[^e7hf-tip]

New at dest `rdna_extras` tip `b7402893` (`b74028935393d1e21f73f80f65f506c9ea4639af`, read 2026-10-29). The format first landed as "HI2" (`c7bf3c96`) and was renamed `rdna_hint_flex` in `f2ac9370`; the source file is `csrc/rocm/rdna_hint_flex_rdna2.cu`.[^cmp][^hdr] It is built only in the gfx1030 HIP list (`VLLM_GPU_ARCHES MATCHES "gfx1030"`).[^cmake] The kernel itself needs fp16 activations ("RDNA2 has no bf16 dot") with K a positive multiple of 64.[^checkact] No tok/s here.

## Storage format (one tensor W[R, K], ragged per row)

| Buffer | Type / shape | Meaning |
|---|---|---|
| `codes` | int32 [sum_r K·nbits_r/32] | codes LSB-first, word aligned: 16 INT2, 8 INT4 or 4 INT8 per word |
| `code_off` / `param_off` | int32 [R+1] | first word / first block of each row |
| `blk_params` | uint8 [2·sum_r K/B_r] | (`lo_u8`, `step_u8`) per block |
| `row_consts` | fp16 [R, 3] | `lo_min`, `lo_scale`, `step_scale` |
| `row_nbits` / `row_block` | uint8 [R] | 2, 4 or 8 bits; block 16, 32 or 64 |
| `had` | uint8 [K/16] | order-16 Walsh–Hadamard flag per 16-column group |
| `col_scale` | fp16 [K] | optional smoothing vector (numel 0 = none) |

So the bit width and block size are chosen **per output row**, not per tensor.[^hdr] Decode is `lo = fp16(fma_f32(lo_u8, lo_scale, lo_min))`, `step = fp16(step_u8 · step_scale)`, `w = fp16(lo + code · step)` with one rounding (`v_fma_f16`). The stored basis is H(W·s); the activation is rotated at run time, x' = H(x / s) on flagged groups, so y = x' · W_stored^T.[^hdr]

Code → fp16 uses the `0x6400` magic: `half(0x6400 | c) = 1024 + c`, minus 1024, valid for codes < 1024.[^magic]

## Kernels (occupancy first)

All kernels below use `kThreads = 256` (8 waves × wave32) where they carry `__launch_bounds__`; none sets `amdgpu_waves_per_eu`.[^const][^lbgrep] LDS numbers are computed from the `__shared__` declarations (before alignment padding); VGPR counts are not in the source and are not given here.

| Kernel | Launch | `__launch_bounds__` | Static LDS | Inner DOT | Notes |
|---|---|---|---|---|---|
| `act_transform_kernel` | 256 threads, one thread per (row, 16-col group) | none | 0 | none (fp32 butterflies) | x' = H16(x/s), one fp16 rounding[^xform][^launchx] |
| `gemv_kernel<MT, SPLIT>` (F16 decode) | 256 threads; RPB = 8/SPLIT rows per WG; grid (R/RPB, M/MT) | 256 | 0 for SPLIT = 1; `float red[8][MT]` (32·MT B) for SPLIT > 1 | `__builtin_amdgcn_fdot2` (v_dot2_f32_f16) | one wave per row (or SPLIT waves per row), lanes stride words, two loads in flight per lane, wave shuffle reduce[^gemv][^worddot] |
| `dequant_kernel` | 256 threads, grid.x = R | 256 | 0 | none (`__hfma2`) | one 16-col group per thread, two 16-B stores[^dequant] |
| `act_quant_kernel` (I8) | 256 threads, one thread per (token, 16-col group) | none | 0 | none | sx_g = fp16(absmax/127), xq ∈ [-127, 127], sumq_g[^i8doc] |
| `gemv_i8_kernel<MT>` (I8 decode) | 256 threads, 8 rows per WG | 256 | 0 | 4 × `__builtin_amdgcn_sdot4` per 16-col group | INT8 codes enter as code − 128, S gets 128·sumq back exactly[^i8doc][^i8dot][^gemvi8] |
| `moe_act_transform_kernel` / `moe_gemv_kernel<REDUCE>` (F16 routed) | 256 threads, 8 rows per WG, grid.y = pair or token | gemv: 256 | 0 | `fdot2` | experts stacked row-wise, per-expert `col_scale` and `had`; REDUCE sums top-k into the token row[^moe][^moegemv] |
| `moe_act_quant_kernel` / `moe_gemv_i8_kernel<REDUCE>` (I8 routed) | as above | gemv: 256 | 0 | `sdot4` | same pair layout as F16 routed[^moegemvi8] |
| `gemm2_kernel<GM, GN, MOE>` (fused decode-in-GEMM prefill) | 256 threads (16 × 16), GM × GN tile, BK = 64 | 256 | `xs[GM·72]` + `ws[GN·72]` halves (pad 8) + `RowHdrS hdr[GN]` (28 B each): 40448 B for 128 × 128, 31232 B for the MoE 64 × 128 | `fdot2` on 16-byte LDS reads | next K step's words are prefetched into registers while the current step is computed from LDS; decode happens on the LDS write[^gemm2doc][^gemm2lds][^gemm2dot] |
| `act_quant64_kernel` (I8 prefill) | 128 threads, one thread per (token, 64-col group) | none | 0 | none | sx per 64 columns (float), sq16 per 16 columns[^q64][^launchq64] |
| `i8gemm_kernel<GM, GN>` (I8 prefill) | 256 threads (16 × 16), BK = 64 | 256 | `xs[GM·80]` + `ws[GN·80]` int8 (16-B pad) + `wu`, `wl` [GN][4] + `sxs[GM]` + `sqs[GM][4]` + `hdr[GN]`: 30720 B for 128 × 128, 24320 B for 64 × 128 | 4 × `sdot4` per 16-col chunk | integer S1 per chunk, float lo and scale terms[^i8gemm][^i8gemmdot] |

## Dispatch gates (as stated in source)

- **Composite linear op** `rdna_hint_flex_linear_rdna2(…, decode_max_m, mode)`: mode 0 (F16) runs the F16 GEMV for M ≤ `decode_max_m`, else dequant + rocBLAS GEMM; mode 1 (I8) runs the I8 path for M ≤ `decode_max_m`, larger M as mode 0; mode 2 runs the I8 path for every M. The choice is made at execution time from M.[^linear][^hdr]
- **Python defaults:** `COMPUTE_MODES = {"f16": 0, "i8": 1, "i8_all": 2}`, default `"f16"`, overridable by `VLLM_RDNA_HINT_FLEX_COMPUTE_MODE`; `DECODE_MAX_M = 48`. The config only engages on ROCm with `on_gfx10x()` and the op present.[^pymode][^pyenv]
- **GEMV split (v1):** `RDNA_HINT_FLEX_GEMV_SPLIT` (1, 2, 4, 8) forces waves per row; otherwise 1 for R ≥ 8192, 2 for R ≥ 4096, else 4. MT is 1, 2, 4 or 8 from M.[^split][^mt] *(Historical @ `b7402893` as the only decode GEMV: @ `2c6d5d45` `RDNA_HINT_FLEX_GEMV` can select GEMV v2, see below.)*
- **Fused prefill GEMM is opt-in:** `RDNA_HINT_FLEX_PREFILL` > 0 selects `gemm2_kernel<128, 128>`; the default (0) is dequant + `at::mm_out` (rocBLAS).[^prefill][^linear] *(Historical @ `b7402893` for the post-dequant GEMM: @ `2c6d5d45` the dequant + GEMM branch can also run the dense HIP prefill GEMM via `RDNA_HINT_FLEX_PREFILL_GEMM`, see below; `RDNA_HINT_FLEX_PREFILL` / `gemm2` is unchanged.)*[^n-composite]
- **I8 prefill is op-only:** `act_quant64` / `i8gemm` (tile 1 → 64 × 128, else 128 × 128) are registered ops, but `rdna_hint_flex_linear_rdna2` does not call them; its I8 branch uses the per-16-column `act_quant` + `gemv_i8`.[^i8tile][^linear] The commit that added them calls them opt-in.[^c4dbf]
- **Routed experts:** `rdna_hint_flex_moe_rdna2` uses I8 when mode 2, or mode 1 with T ≤ `decode_max_m`; otherwise the F16 transform + GEMV pair.[^moehost] In Python, batches with more than `GROUPED_MIN_TOKENS` tokens in F16 mode take the grouped path (`moe_align_block_size` block 64 → `gemm2_kernel<64, 128, true>`); the default is 16 and `RDNA_HINT_FLEX_MOE_GROUPED_MIN` overrides it.[^grouped][^moeblock]

## Dest @ `2c6d5d45` — dense fp16 prefill GEMM, GEMV v2, SiLU fold (read 2026-11-16)

Tip moved `3e274335` → `2c6d5d45` (PRs #170–#172 plus the HI2 27B TP2 branches).[^n-cmp] Occupancy first; no tok/s here.

### Dense fp16 prefill GEMM (`rdna_hint_flex_dense_gemm_rdna2.cu`, new)

- **What:** C[M,N] = A[M,K]·W[N,K]^T, fp16 in/out, fp32 accumulation with `__builtin_amdgcn_fdot2` (v_dot2_f32_f16) on 8-byte LDS fragments; it runs on the dequantized fp16 weight inside the composite op's dequant + GEMM branch.[^n-khdr][^n-dot2][^n-composite]
- **gfx1030 only:** device code is under `__gfx1030__`; host `launch()` returns false (nothing launched) unless `gcnArchName` starts with `gfx1030`, K is a multiple of the design's BK, and pointers and row strides are 16-byte aligned.[^n-khdr][^n-launch]
- **Build:** added to the HIP `_rocm_C` source list; with `VLLM_ROCM_HAS_GFX1030` the generated `.hip` gets `-O3` so the shipped code matches the swept register allocation (RelWithDebInfo would give `-O2`).[^n-cmake]
- **Occupancy:** `__launch_bounds__(P::T)` (threads = (BN/TN)·(BM/TM)); no `amdgpu_waves_per_eu`. One static `__shared__` buffer of `NBUF·(BM+BN)·(BK+PAD)·2` bytes, `static_assert` ≤ 64 KiB per block.[^n-design][^n-klb]

| Design | Tile BM×BN, BK | Acc/thread | Threads (computed) | Stages, LDS layout | LDS bytes (computed) | Knobs |
|---|---|---|---|---|---|---|
| D1 | 128×128, 32 | 8×16 | 128 | 2, XOR-swizzled 16-B chunks | 32768 | RAST 8, BROT, SKIP, BUF |
| D2 | 128×128, 32 | 8×16 | 128 | 2, swizzled | 32768 | RAST 4, BROT, SKIP, BUF |
| D3 | 128×64, 64 | 8×8 | 128 | 1, pad 8 halves | 27648 | RAST 4, SKIP, BUF |
| D4 | 256×128, 32 | 8×16 | 256 | 2, swizzled | 49152 | RAST 4, BROT, SKIP, BUF |
| D5 (tail ≤32 rows) | 32×128, 64 | 4×8 | 128 | 2, swizzled | 40960 | SKIP, BUF |
| D6 (tail ≤64 rows) | 64×128, 64 | 8×8 | 128 | 2, swizzled | 49152 | SKIP, BUF |

Tile parameters are the `Design<…>` template arguments; thread and LDS columns are computed from the header's formulas.[^n-designs][^n-design] The source states D1 at **232 VGPR, 4 waves/SIMD, 4 blocks per WGP** (the swizzled 128×128 BK32 two-stage tile "fits four blocks in a WGP's 128 KiB").[^n-designs][^n-khdr]

LDS / ISA locks stated in the header:[^n-khdr]
- **SWZ:** XOR swizzle of 16-byte chunks per LDS row, conflict-free like PAD 8 but without the pad bytes.
- **BROT 1:** B-fragment dwords stored rotated by one in LDS so the two sources of each v_dot2 sit in different VGPR banks; the header says same-bank dot2 sources issue 13–15 % slower. Result bit-identical.
- **BUF 1:** `buffer_load_dwordx4` through a buffer descriptor (K advance in scalar soffset) instead of `global_load_dwordx4` with 64-bit VGPR addresses.
- **SKIP 1:** waves whose rows/columns are all past M/N skip their dot2 work.
- **DMA 1** (`buffer_load_dword … lds`, global→LDS without staging VGPRs) and **PRIO** (`s_setprio`) exist as knobs, but every shipped design has DMA 0 and PRIO 0.[^n-designs]

Dispatch:[^n-table][^n-cuh][^n-composite]
- A generated (N, K) slot table of measured M anchors picks a design or rocBLAS (−1); an M is served by its nearest anchor inside [0.75×first, 2.0×last anchor], rocBLAS outside; min gain over rocBLAS 1.01.
- Tail M % 128: `kTileRows = 128`, `kTailMaxRows = 64`, `kHybridGemvMaxRows = 16`, `kDenseTailMinM = 1024`. Mode 4 (hybrid) sends r ≤ 16 tail rows to the decode GEMV, and from M ≥ 1024 larger tails (≤ 64) to D5/D6; otherwise the tail is padded into one more tile row.
- Env `RDNA_HINT_FLEX_PREFILL_GEMM`: unset/`0`/`off`/`rocblas` → 0 (default, rocBLAS); `hip` → 4; `hip-notail` → 1. Falls back to 0 with a warning when the op is missing from the build.[^n-pyenv]
- The `27b-hi2-tp2` recipe sets `RDNA_HINT_FLEX_PREFILL_GEMM=hip`; the code default stays rocBLAS.[^n-recipe]

### GEMV v2 (decode, `rdna_hint_flex_rdna2.cu`)

- RPW rows per wave share one activation load: lane l owns 16-column group g of each of the wave's rows, so a weight word costs its load, ~4 decode instructions per column pair and MT v_dot2 per pair. Pairing is column i with i + 8 so codes land in the two 16-bit halves of a dword (INT2 mask, INT4 nibble, INT8 one `v_perm_b32`), then the `0x6400` magic and `v_pk_fma_f16` (one rounding, same as v1).[^n-g2doc]
- Wave reduction: four DPP row steps + `v_permlanex16` instead of v1's `__shfl_xor` tree (which goes through `ds_bpermute`).[^n-g2red]
- `__launch_bounds__(WPB·32)`; the auto config uses WPB = 4 (128 threads), RPW 4 when R ≥ 2048 else 2, MT ∈ (1, 2, 3, 4, 6, 8). No `amdgpu_waves_per_eu`.[^n-g2lb][^n-g2auto]
- Gate: `RDNA_HINT_FLEX_GEMV` unset/`v1` = v1 (default); `v2` = v2 for every eligible call; `auto` = v2 from M = 2, v1 at M = 1. Only tensors with R ≥ 1024 (`kGemv2MinRows`); smaller tensors keep v1's K split.[^n-g2env]
- The `27b-hi2-tp2` recipe sets `RDNA_HINT_FLEX_GEMV=auto`.[^n-recipe]

### SiLU fold

`act_transform_kernel<PI, SILU>` can take the [M, 2K] gate|up output and compute silu(gate)·up inside the input transform of the down projection; needs the transform, F16 mode and K % 64 == 0. Gate `RDNA_HINT_FLEX_FUSE_SILU=1` (default off; recipe sets 1).[^n-silu][^n-pysilu][^n-recipe]

## Dest @ `b473bbad`: five TP = 1 27B dense prefill slots (#231), v4 split out as `hi2` (#240) (read 2026-11-30)

Dest moved `53f15741` → `b473bbad`.[^b47-tip]
- **Dense prefill GEMM table.** PR #231 adds five `Slot`s to `kSlots` for the TP = 1 Qwen3.8-27B shapes `(n, k)` = (5120, 6144), (5120, 17408), (14336, 5120), (16384, 5120) and (34816, 5120). Each covers M 288–4096 with `count` = 6 anchors at M 384…2048, and picks design ids 0–3. The designs themselves are unchanged. PR #231 calls the ISA bit-identical and lists the six designs at 119–232 VGPR, 27–30 SGPR, 27,648–49,152 B LDS, 0 spills, 0 scratch (ROCm 7.14.0). For the per-design occupancy, see the `2c6d5d45` table below. The source comments next to each anchor carry timings, which are not copied here.[^b47-tab][^b47-pr231]
- **Gate unchanged.** The table only acts when the hint-flex dense prefill GEMM is selected (`RDNA_HINT_FLEX_PREFILL_GEMM`; the code default is still rocBLAS, see below).[^b47-env]
- **`hi2` v4.0/v4.1 is a separate quant method** (`--quantization hi2`, read alias `rdna_hint_flex_v4`). Its kernels are in `hi2_rdna2.cu`, not in `rdna_hint_flex_rdna2.cu`: a 1D FWHT-128 activation transform, INT2/3/4 width buckets, and A8 `sdot4` / A16 `fdot2` MoE kernels. Occupancy is on [inkling2-mini-hip.md](../models/inkling2-mini-hip.md) (`b473bbad` update). `rdna_hint_flex_names.py` now calls `rdna_hint_flex` "the legacy v3.2 name".[^b47-names]

## Dest @ `8b61c6ae`: `hi2` v4.1 clamped SwiGLU + generic `HI2MoEMethod` (#252, #253) (read 2026-12-02)

Dest moved `1f74ef02` → `8b61c6ae`.[^8b6-hf-tip]
- **v3.2 untouched.** `rdna_hint_flex_rdna2.cu`, `rdna_hint_flex_dense_gemm_rdna2.cu` and their Python methods are not in the diff.[^8b6-hf-tip]
- **`hi2` (v4.x) changes.** Three things move in `hi2_rdna2.cu`:
  - The SwiGLU transforms gain `act_mode` 1 (plain) and 2 (clamped `silu(min(g, cap)) · clamp(u, ±cap)`), alongside the Inkling softcap mode 0.
  - A `uint4` `vec8` reduce is added. It is bit-identical to v4 and is picked automatically when aligned.
  - A one-call fused A8 forward is added (`VLLM_HI2_FUSED_FORWARD`, default `"1"`).
  - `HI2Config` now hands any `RoutedExperts` layer to the new generic `HI2MoEMethod` (Hy4-flash). Inkling-2 keeps its own expert path. Occupancy and numerics are on [inkling2-mini-hip.md](../models/inkling2-mini-hip.md) (`8b61c6ae` update); the Hy4-flash consumer is [hy4-flash-hip.md](../models/hy4-flash-hip.md).[^8b6-hf-gate]
- **Not hint-flex.** The `kv_b_proj` exclusion in the same PR is in the dense INT8 shadow ([w8a8.md](w8a8.md)), not in this format.

## Take / Leave

- **Take:** per-row mixed 2/4/8-bit codes with per-block (lo, step) bytes feed both packed DOTs: `fdot2` after an exact fp16 decode, or `sdot4` directly on spread codes with a `sumq` correction. This is a third pattern next to W4A16 (`fdot2`) and W4A8 (`sdot4`): [w4a16.md](w4a16.md), [w4a8.md](w4a8.md).[^worddot][^i8dot]
- **Leave (for now):** the fused `gemm2` prefill and the I8 prefill GEMM are not the default prefill path.[^prefill][^linear] (Still true @ `2c6d5d45`; the new dense prefill GEMM below is also off by default.)
- **Open:** none of the kernels pins `amdgpu_waves_per_eu`, and the source gives no VGPR or scratch numbers, so occupancy for `gemm2_kernel<128,128>` (~40 KiB static LDS, one WG per CU by LDS on a 64 KiB CU budget) is (unsourced) until someone reads the code object.

## Sources

[^cmp]: Compare [`8015ea48...b7402893`](https://github.com/opengfx1030/vllm-rdna/compare/8015ea485b7f6c0298d8f98ce6e824ce1c444c45...b74028935393d1e21f73f80f65f506c9ea4639af) (59 commits); commits [`c7bf3c96`](https://github.com/opengfx1030/vllm-rdna/commit/c7bf3c962fe3ea8e4b4396ab3229336afdc57c8c) "feat(rdna2): HI2 (HadamardINT2-FP16 v3.2) weight kernels for gfx1030" and [`f2ac9370`](https://github.com/opengfx1030/vllm-rdna/commit/f2ac9370201fd6c095e684287bf357fbaed408dd) "refactor(quant): rename the format to rdna_hint_flex".
[^hdr]: [rdna_hint_flex_rdna2.cu:4–40](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L4-L40) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^cmake]: [CMakeLists.txt:1520, 1532](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/CMakeLists.txt#L1520-L1532) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^checkact]: [rdna_hint_flex_rdna2.cu:1464–1471](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1464-L1471) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^magic]: [rdna_hint_flex_rdna2.cu:85–102](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L85-L102) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^const]: [rdna_hint_flex_rdna2.cu:61–64](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L61-L64) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^lbgrep]: `__launch_bounds__(kThreads)` at [rdna_hint_flex_rdna2.cu:230](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L230), [346](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L346), [527](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L527), [680](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L680), [740](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L740), [1024](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1024), [1141](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1141); no `amdgpu_waves_per_eu` in the file @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^xform]: [rdna_hint_flex_rdna2.cu:108–152](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L108-L152) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^launchx]: [rdna_hint_flex_rdna2.cu:1485–1493](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1485-L1493) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^gemv]: [rdna_hint_flex_rdna2.cu:226–308](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L226-L308) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^worddot]: [rdna_hint_flex_rdna2.cu:157–214](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L157-L214) (`__builtin_amdgcn_fdot2` at L187) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^dequant]: [rdna_hint_flex_rdna2.cu:310–383](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L310-L383) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^i8doc]: [rdna_hint_flex_rdna2.cu:385–396](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L385-L396) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^i8dot]: [rdna_hint_flex_rdna2.cu:455–524](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L455-L524) (`__builtin_amdgcn_sdot4` at L513–L516) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^gemvi8]: [rdna_hint_flex_rdna2.cu:526–577](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L526-L577) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^moe]: [rdna_hint_flex_rdna2.cu:579–641](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L579-L641) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^moegemv]: [rdna_hint_flex_rdna2.cu:677–720](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L677-L720) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^moegemvi8]: [rdna_hint_flex_rdna2.cu:1023–1063](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1023-L1063) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^gemm2doc]: [rdna_hint_flex_rdna2.cu:722–738](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L722-L738) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^gemm2lds]: [rdna_hint_flex_rdna2.cu:66–71, 739–762](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L739-L762) (`RowHdrS` = 3 float + 4 int32; `kGemmPad = 8`, `kGemm2BK = 64`) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^gemm2dot]: [rdna_hint_flex_rdna2.cu:919](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L919) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^q64]: [rdna_hint_flex_rdna2.cu:1065–1134](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1065-L1134) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^launchq64]: [rdna_hint_flex_rdna2.cu:1772–1779](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1772-L1779) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^i8gemm]: [rdna_hint_flex_rdna2.cu:1136–1164](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1136-L1164) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^i8gemmdot]: [rdna_hint_flex_rdna2.cu:1319–1322](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1319-L1322) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^linear]: [rdna_hint_flex_rdna2.cu:2120–2169](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L2120-L2169) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^pymode]: [rdna_hint_flex.py:55–80](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/model_executor/layers/quantization/rdna_hint_flex.py#L55-L80) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^pyenv]: [rdna_hint_flex.py:124](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/model_executor/layers/quantization/rdna_hint_flex.py#L124) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^split]: [rdna_hint_flex_rdna2.cu:1514–1524](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1514-L1524) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^mt]: [rdna_hint_flex_rdna2.cu:1545–1559](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1545-L1559) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^prefill]: [rdna_hint_flex_rdna2.cu:1696–1712](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1696-L1712) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^i8tile]: [rdna_hint_flex_rdna2.cu:1800–1808](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1800-L1808) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^c4dbf]: Commit [`4dbfd4c8`](https://github.com/opengfx1030/vllm-rdna/commit/4dbfd4c8e56dd176a4ea3f97dcdd3f51b534ee22) "feat(rdna2): opt-in I8 prefill ops with per-64-column activation scales"; followed by [`14a4de27`](https://github.com/opengfx1030/vllm-rdna/commit/14a4de270867664136fbacf9de1b956435a8203f) "docs(rdna2): park I8 prefill with the activation-group measurements".
[^moehost]: [rdna_hint_flex_rdna2.cu:1887–1960](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1887-L1960) @ b74028935393d1e21f73f80f65f506c9ea4639af.
[^grouped]: [rdna_hint_flex_moe.py:48–52, 270–272](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/vllm/model_executor/layers/quantization/rdna_hint_flex_moe.py#L48-L52) @ b74028935393d1e21f73f80f65f506c9ea4639af; env override added in [`491b7d50`](https://github.com/opengfx1030/vllm-rdna/commit/491b7d50707718f338fd0b5dd07f2f81d343c3cf).
[^moeblock]: [rdna_hint_flex_rdna2.cu:1810–1832](https://github.com/opengfx1030/vllm-rdna/blob/b74028935393d1e21f73f80f65f506c9ea4639af/csrc/rocm/rdna_hint_flex_rdna2.cu#L1810-L1832) @ b74028935393d1e21f73f80f65f506c9ea4639af.

[^n-cmp]: Compare [`3e274335...2c6d5d45`](https://github.com/opengfx1030/vllm-rdna/compare/3e2743351c97bd3f4367a23248b0e88495a249dd...2c6d5d450d0c74893ae8c10daee8352dac234e11); tip merge [`2c6d5d45`](https://github.com/opengfx1030/vllm-rdna/commit/2c6d5d450d0c74893ae8c10daee8352dac234e11) (PR #172).
[^n-khdr]: [rdna_hint_flex_dense_gemm_kernel.cuh:4–66](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_kernel.cuh#L4-L66) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-dot2]: [rdna_hint_flex_dense_gemm_kernel.cuh:77–84](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_kernel.cuh#L77-L84) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-design]: [rdna_hint_flex_dense_gemm_kernel.cuh:102–136](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_kernel.cuh#L102-L136) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-klb]: [rdna_hint_flex_dense_gemm_kernel.cuh:181–192](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_kernel.cuh#L181-L192) and L512 @ 2c6d5d450d0c74893ae8c10daee8352dac234e11; no `amdgpu_waves_per_eu` in the file.
[^n-designs]: [rdna_hint_flex_dense_gemm_rdna2.cu:50–86](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cu#L50-L86) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-launch]: [rdna_hint_flex_dense_gemm_rdna2.cu:88–90, 138–150](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cu#L138-L150) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-cuh]: [rdna_hint_flex_dense_gemm_rdna2.cuh:22–76](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cuh#L22-L76) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-table]: [rdna_hint_flex_dense_gemm_table.cuh:1–25](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_dense_gemm_table.cuh#L1-L25) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-cmake]: [CMakeLists.txt:1666, 1739–1747](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/CMakeLists.txt#L1739-L1747) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-composite]: [rdna_hint_flex_rdna2.cu:2768–2875](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L2768-L2875) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-pyenv]: [rdna_hint_flex.py:66–93, 295–303](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/vllm/model_executor/layers/quantization/rdna_hint_flex.py#L66-L93) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-pysilu]: [rdna_hint_flex.py:461–473](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/vllm/model_executor/layers/quantization/rdna_hint_flex.py#L461-L473) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-recipe]: [27b-hi2-tp2.env:93, 107, 114, 127](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/tools/rdna/recipes/27b-hi2-tp2.env#L93-L127) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-g2doc]: [rdna_hint_flex_rdna2.cu:335–367](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L335-L367) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-g2red]: [rdna_hint_flex_rdna2.cu:390–408](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L390-L408) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-g2lb]: [rdna_hint_flex_rdna2.cu:649](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L649) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11; no `amdgpu_waves_per_eu` in the file.
[^n-g2auto]: [rdna_hint_flex_rdna2.cu:2091–2098](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L2091-L2098) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-g2env]: [rdna_hint_flex_rdna2.cu:2041–2072](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L2041-L2072) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^n-silu]: [rdna_hint_flex_rdna2.cu:120–141, 2451–2466, 2784–2788](https://github.com/opengfx1030/vllm-rdna/blob/2c6d5d450d0c74893ae8c10daee8352dac234e11/csrc/rocm/rdna_hint_flex_rdna2.cu#L2784-L2788) @ 2c6d5d450d0c74893ae8c10daee8352dac234e11.
[^b47-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), "fix(rdna2): align MoE routes over the global expert count under EP (#232)", committed 2026-11-30 07:50 Europe/Paris; range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits: #231, #237, #238, #239, #240, #241, #242, #244, #245, #236, #234, #233, #232). Read 2026-11-30 ~10:00 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies, whose authors built with ROCm **7.14.0** (`/opt/rocm/core-7.14`, `llvm-readobj --notes`).
[^b47-tab]: `struct Slot { n, k, m_lo, m_hi, count, anchors }` and the five new `kAnchors_*` / `kSlots` rows @ `b473bbad`: [csrc/rocm/rdna_hint_flex_dense_gemm_table.cuh:22-25](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/rdna_hint_flex_dense_gemm_table.cuh#L22-L25), [L227-L285](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/rdna_hint_flex_dense_gemm_table.cuh#L227-L285).
[^b47-pr231]: PR [#231](https://github.com/opengfx1030/vllm-rdna/pull/231) (merged `506b3469` 2026-11-28 23:29 Paris), ISA row `vllm::rdna_hint_flex::gemm::gemm_kernel<...>` (×6 designs), ROCm 7.14.0.
[^b47-env]: `_prefill_gemm_from_env` (`RDNA_HINT_FLEX_PREFILL_GEMM`) @ `b473bbad`: [vllm/model_executor/layers/quantization/rdna_hint_flex.py:86-93](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/quantization/rdna_hint_flex.py#L86-L93).
[^b47-names]: `HI2_QUANT_METHOD`, `HI2_QUANT_METHOD_ALIASES` @ `b473bbad`: [rdna_hint_flex_names.py](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/model_executor/layers/quantization/rdna_hint_flex_names.py); kernels [csrc/rocm/hi2_rdna2.cu](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/hi2_rdna2.cu).
[^8b6-hf-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/commit/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (2026-12-02 13:57 Paris); range [`1f74ef02...8b61c6ae`](https://github.com/opengfx1030/vllm-rdna/compare/1f74ef02f3b32ed4675ace360c4a53664e852646...8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a) (`git diff --stat`: no `rdna_hint_flex*` file).
[^8b6-hf-gate]: [vllm/model_executor/layers/quantization/hi2.py:117-139](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/vllm/model_executor/layers/quantization/hi2.py#L117-L139); [csrc/rocm/hi2_rdna2.cu:239-290](https://github.com/opengfx1030/vllm-rdna/blob/8b61c6ae7a45d92923f5b7b37588fa3f0e6bc41a/csrc/rocm/hi2_rdna2.cu#L239-L290); PR [#252](https://github.com/opengfx1030/vllm-rdna/pull/252).
[^e7hf-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5); designs at [csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cu:74-79](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/rdna_hint_flex_dense_gemm_rdna2.cu#L74-L79) (added by [`b13917f1a126af74fcaefe76ea6145154374cb4d`](https://github.com/opengfx1030/vllm-rdna/commit/b13917f1a126af74fcaefe76ea6145154374cb4d), #264); gate [vllm/model_executor/layers/utils.py:57](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/utils.py#L57); PR #264 body <https://github.com/opengfx1030/vllm-rdna/pull/264> (read 2026-12-07). Box counts: clang 17.0.6 device-only build (harness in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources)).
