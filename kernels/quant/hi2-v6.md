---
title: "HI2 v6.0 (hi2v6) u24-trellis A8 kernels on gfx1030"
updated: 2026-12-08
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba
  - https://github.com/opengfx1030/vllm-rdna/commit/b3a6cadec6d067b3ecc36d1a29354b252de3fe3a
  - https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/csrc/rocm/hi2_v6_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/vllm/model_executor/layers/quantization/hi2.py
  - https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/vllm/model_executor/layers/quantization/hi2_v6_linear.py
  - https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/vllm/model_executor/layers/quantization/hi2_v6_moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/pull/270
---
# HI2 v6.0 (`hi2v6`) u24-trellis A8 kernels on gfx1030

HI2 v6.0 is the `u24_trellis` revision of the HI2 format. #270 (`c534871d`, committed 2026-12-08 13:49 Paris) adds it as one new file, `csrc/rocm/hi2_v6_rdna2.cu` (+3,505).[^h6-tip] It has 33 normative tile codecs (`cid` 0..32): 30 trellis codecs plus `plain6` / `plain7` / `plain8`. Weights are 16 × 16 tiles, repacked at load into a SoA word layout. The activation path is the same as v5: FWHT, then per-token int8. The inner product is `sdot4` on int8 weight bytes that are rebuilt in registers from the trellis code stream. Predecessor: [hi2-v5.md](hi2-v5.md).

**State at `c534871d`:**
- The range from `e7dce791` is `b3a6cade` (CI only: `.github/workflows/docker-image.yml`, +1) and then #270.[^h6-range]
- `hi2_rdna2.cu` (v4 / v5) and `gemm_w8a8_i8_rdna2.cu` are unchanged. The v5 numbers on [hi2-v5.md](hi2-v5.md) still hold.
- Occupancy rule and harness are as in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md): box clang 17.0.6, device-only. WG/WGP = min(⌊4 · waves/SIMD ÷ waves per WG⌋, ⌊131072 ÷ LDS⌋).[^h6-box]

## Kernels (all new in #270)

The `.cu` has 18 `__global__` definitions: 9 real gfx1030 kernels and, from L2621, 9 empty stubs for non-gfx1030 device passes (`#else` of `__HIP__V6_RDNA2__`). The box build emits 279 instantiations, the same count PR #270 reports. The `__launch_bounds__` second argument comes out in IR as `amdgpu-waves-per-eu`: 4 for `(64, 4)` and 6 for `(RT·K4, 6)`.

| Kernel (`__global__` line), instantiations | `__launch_bounds__` / block | LDS (B) and tile | VGPR / SGPR (box) | Spill V / S; scratch B/lane (box) | WG/WGP | DOT / cross-lane / byte-perm |
|---|---|---|---|---|---|---|
| `hi2v6_decode_soa_kernel<CID, RT_PER_CTA, MOE_DIRECT>` (L1440), 132 = 22 CIDs × RT {1, 2, 4} × 2 | `(64, 4)`; block 64 | 128 (`smem_red[16][2]`, RT = 1 only), else 0. One 16-row tile per RT; K split over 64 / RT threads | 28–77 / 23–65 | 0 / 0; **96** for CID 10, 21 and **176** for CID 30, 31, else 0 | 24–32 (12–16 waves/SIMD) | `sdot4` 4–64; `ds_bpermute` 64–80 (`__shfl_xor` reduction); `v_perm_b32` 0–128 |
| `hi2v6_decode_generic_kernel<MOE_DIRECT>` (L1560), 2 | `(64, 4)`; 64 | 128 | 89 / 94–96 | 0 / 0; **272** | 20 | `sdot4` 120; `ds_bpermute` 80; `v_perm_b32` 8 |
| `hi2v6_prefill_soa_kernel<CID, MOE_ALIGNED>` (L1664), 44 | `(64, 4)`; 64 | BM 32 × BN 64 (4 tiles) × BK 256: `lds_a[32][68]` + `lds_w[64][65]` u32 + 384 B row tables = **25,728** | 106–219 (CID 19 = 219; CID 9 = 129) / 37–49 | 0 / 0; **96** for CID 10, 21 and **176** for CID 30, 31, else 0 | **5** (LDS-bound; compiler reports 3 waves/SIMD) | `sdot4` 160; no `ds_bpermute`; `v_perm_b32` 0–128 |
| `hi2v6_prefill_generic_kernel<MOE_ALIGNED>` (L1852), 2 | `(64, 4)`; 64 | 25,728 (same tile) | 156–158 / 104–107 | 0 / **4** (`<true>`); **272** | 5 | `sdot4` 160; `v_perm_b32` 8 |
| `hi2v6_moe_grouped_decode_kernel` (L2039), 1 | `(64, 4)`; 64 | 128 | **160** / 98 | 0 / 0; **272** | 12 (6 waves/SIMD) | `sdot4` 120; `ds_bpermute` 80 |
| `hi2v6_decode_vec4_soa_kernel<CID, RT, K4, MOE_DIRECT>` (L2152), 48 = 8 KSC-8 CIDs × (RT, K4) ∈ {(8, 8), (4, 16), (2, 32)} × 2 | `(RT·K4, 6)` = 64 | **0** (no LDS, no barrier); one `uint4` = 4 k-tiles per thread | 47–66 / 24–32 | 0 / 0; 0 | 24–32 | `sdot4` 24–32; `ds_bpermute` 6–10; `v_perm_b32` 0–128 |
| `hi2v6_moe_vec4_lds_a_soa_kernel<CID, RT, K4, CTA_INFO>` (L2351), 48 | `(64, 4)`; 64 | `lds_a uint4[8][4][K4]` + `sh_out half[RT][8][16]` + 96 = 6,240 / 9,312 / 16,992 for RT 8 / 4 / 2 | 55–71 / 37–41 | 0 / 0; 0 | 21 / 14 / 7 | `sdot4` 16–32; `ds_bpermute` 3–10 |
| `hi2v6_moe_reduce_vec8_kernel` (L2544) | `(32)` | 0 | 16 / 20 | 0 / 0; 0 | 64 | none |
| `hi2v6_moe_reduce_scalar_kernel` (L2597) | `(32)` | 0 | 6 / 20 | 0 / 0; 0 | 64 | none |

Opcode counts come from the box `.s`, per instantiation.[^h6-box] No kernel has `fdot2`, `sdot8`, `udot4`, DPP, `permlane` or `ds_swizzle`. Cross-lane traffic is only `ds_bpermute`, from `__shfl_xor`. Some of the `v_perm_b32` count can be compiler byte shuffles, but the FAM 3 / 4 decoders call `__builtin_amdgcn_perm` explicitly (below).

## Trellis decode inner loop (`dot_tile_soa<CID>`, L596)

- **u24 window (computed, not a table).** Each k-step uses a 24-bit state `x_win` taken from the code stream.
  - **KSC 8** (CIDs 1, 6, 7, 9, 13, 14, 16, 19, 24, 25, 28–31): the window slides 8 bits per step, `s0 = (prev << 8) | (cw >> 24)`, `s1 = (prev << 16) | (cw >> 16)`, `s2 = cw >> 8`, `s3 = cw`, then `prev = cw`. The KSC-8 branch is L696–L875, mostly `#pragma unroll 4` (one `unroll 2` at L778); FBITS 5 is the exception below. The vec4 kernels run the same shift on four k-tiles at once (`uint4`): `dot_f1_phase` (L2244) in `decode_vec4_soa`, and `decode_f1_u4_row` (L537) / `decode_ksc8_u4_row` (L511) in `moe_vec4_lds_a` (L2499–L2516).
  - **KSC 6 / 7 / 9:** `get_xwin` (L893) computes the bit offset `s = (t + 1) · KSC − 24`, wraps modulo `64 · KSC` (tail-biting) and splices two words of `wc_arr`. That loop is `#pragma unroll 1` (L903).[^h6-src]
- **State to 4 weight bytes (computed).** `a = __umul24(x_win, kU24K0[PHASE])` (L294) is a 24-bit multiplicative hash with one constant per phase (`kU24K0`, `kU24K1`, L128–L131). It becomes `v_mul_u32_u24` in the ISA: 4–33 per instantiation. Each byte of `a` gives two nibbles. The codec family then maps nibbles to int8 with SWAR arithmetic on all four bytes:
  - **FAM 0 (`tri`)** and **FAM 2 (`q2z`):** pure arithmetic: nibble difference, or sum plus offset. FAM 0 CIDs show 0 `v_perm_b32`.
  - **FAM 1 (`ih4s`):** a second hash `__umul24(x_win, kU24K1[PHASE])` and a difference of nibble sums.
  - **FAM 3 (`p3sum`) / FAM 4 (`p4sum`):** a register lookup table. The 8- or 16-entry int8 codebooks are packed into 2 or 4 immediate dwords (`kP3*` / `kP4*`, L133–L155) and indexed with `__builtin_amdgcn_perm` → `v_perm_b32` (L333–L334, L353–L358; FAM 4 adds `swar_mux4` for the 4th index bit). There is no LDS or memory table. `v_perm_b32` counts reach 128 in these CIDs.
  - **Fine bits (FBITS 1–5)** add `fw · 2Δ` (or `fw · Δ` for FBITS ≥ 3) per byte, then `^ 0x80808080` re-signs the result. The packed int8 word goes straight into `__builtin_amdgcn_sdot4` (L276).
- **plain6 / plain7 / plain8 (FAM 5 / 7 / 6):** shift-and-mask bit unpack, then `sdot4`. No trellis.
- **Generic path (`decode_u24_step_generic`, L414).** It handles all 33 codecs, mixed per-tile codecs (`cid < 0`) and custom `cb3_a` / `cb3_b`. Metadata comes from a runtime `switch` (`get_code_meta`, L54). FAM 3 / 4 decode one byte at a time; custom `cb3_*` bytes are read from global memory (a memory LUT) with a clamp to [−127, 127].

**Scratch cause (box).**
- These scratch counts come from runtime-indexed private arrays. None are spills; the VGPR spill count is 0 everywhere.
- **CID 30 / 31** (FBITS 5) keep `uint32_t wf[40]` (L848, 160 B) and read it via `extract_fine_word` at a runtime bit offset in a `#pragma unroll 1` loop (L853). The box `.s` stores 40 dwords to the private segment at entry and makes paired `buffer_load_dword … offen` reads: 176 B/lane.
- **CID 10 / 21** (KSC 9): `wc_arr` / `wf_arr` (L880 / L886) indexed by `get_xwin` at runtime: 96 B/lane.
- **The generic, grouped-decode and generic-prefill kernels:** `wc_arr[24]` + `wf_arr[40]` (L1298–L1299 / L1403–L1404, 256 B): 272 B/lane.
- The same arrays appear in the prefill LDS-decode helpers at L1132 / L1160 / L1166.[^h6-src]

## Host routing (defaults at `c534871d`)

| Path | Selection | Kernel |
|---|---|---|
| Dense, M ≤ 8 | KSC-8 CID, no `cb3`, `n_kt % 4 == 0`, `n_kt ≤ 128`, 16-B aligned (`can_use_stream_ksc8`, L2689) | `decode_vec4_soa`, (RT, K4) = (8, 8) / (4, 16) / (2, 32) for `n_kt` ≤ 32 / 64 / 128 (L2726–L2728) |
| | else a fast-template CID (22 CIDs, `can_use_fast_template` L2803) | `decode_soa`, RT 4 / 2 / 1 for `n_kt` ≤ 16 / ≤ 32 / larger (L3049–L3096) |
| | else (CIDs 0, 2–5, 8, 15, 17, 20, 26, 27, mixed codecs, custom `cb3`) | `decode_generic` (272 B scratch) (L3098–L3108) |
| Dense, M > 8 | fast-template CID, else generic | `prefill_soa` / `prefill_generic`, grid ⌈n_rt / 4⌉ × ⌈M / 32⌉ (L3111–L3131) |
| Dense, all-`plain8` segment | `use_prequant_w8a8` | existing `gemm_w8a8_i8_prequant_rdna2` ([gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md)) |
| MoE direct decode (fused, tokens ≤ `VLLM_HI2_DIRECT_DECODE_MAX_TOKENS` = 24) | same three-way split as dense | `decode_vec4_soa` / `decode_soa` / `decode_generic` `<true>` |
| MoE grouped decode | KSC-8 CID → `moe_vec4_lds_a<false>`, else | `moe_grouped_decode` (160 VGPR, 272 B scratch) |
| MoE prefill (`cta_info` present, L3422) | small P → `moe_vec4_lds_a<true>`; fast-template CID → `prefill_soa<true>`; else `prefill_generic<true>` | |
| MoE reduce | `hidden % 8 == 0` | `reduce_vec8`, else `reduce_scalar` |

- **Activation transforms.** The v6 path keeps the v4 / v5 kernels from `hi2_rdna2.cu`, unchanged:
  - Dense: `hi2v5_transform_i8_rdna2` (`hi2v5_transform_i8_kernel`, 144 B/lane box scratch; see [hi2-v5.md](hi2-v5.md)).
  - MoE: `hi2_moe_transform_i8_rdna2` → `moe_transform_i8_kernel` (`hi2_rdna2.cu` L1396, 256 threads, 52 VGPR, **80 B/lane** box scratch) and `hi2_moe_swiglu_transform_i8_rdna2` → `moe_swiglu_transform_i8_kernel` (L1535, 55–77 VGPR, **80 B/lane**).[^h6-v5box]
- **Gates.**
  - There is no new environment variable. v6 is chosen by the checkpoint: `HI2Config.get_quant_method` sends `format_version == "6.0"` to `_get_v6_quant_method` (`hi2.py` L554–L555), and the default codebook for 6.0 is `u24_trellis` (L195–L196).
  - The HIP path is on whenever `on_gfx10x()` holds and the ops are registered: `hi2v6_kernels_available` (`hi2_v6_linear.py` L29–L40) and `hi2v6_moe_kernels_available` (`hi2_v6_moe.py` L39–L49).
  - v6 routed experts raise `NotImplementedError` without the kernels (`hi2.py` L523–L526).
  - The MoE path reads the v5 knobs: `VLLM_HI2_FUSED_FORWARD` default `"1"` (L346), `VLLM_HI2_PREFILL_MIN_TOKENS` default 32 (L53), `VLLM_HI2_DIRECT_DECODE_MAX_TOKENS` default 24 (L57–L61).[^h6-py]
- **v6 does not replace v5.** v5 checkpoints still take `_get_v5_quant_method`. The only v5-side change is that `ple_offload/worker.py` also accepts `"6.0"` for the int8row PLE payload.[^h6-range]

## Compared with hi2v5 at `e7dce791`

| | hi2v5 (`e7dce791`, [hi2-v5.md](hi2-v5.md)) | hi2v6 (`c534871d`) |
|---|---|---|
| Weight decode | int8 codebook bytes, read directly | u24 trellis: shift window → `__umul24` hash → SWAR / `v_perm_b32` register LUT → int8 |
| Decode GEMV | `hi2v5_dense_gemm_a8_decode_kernel<BM>`, 128 threads, 23–31 VGPR, 0 scratch, **16 WG/WGP** (16 waves/SIMD) | `decode_vec4_soa` / `decode_soa`, 64 threads, 28–77 VGPR, **24–32 WG/WGP** (12–16 waves/SIMD). Scratch is 0 on vec4, 96 / 176 B on CIDs 10 / 21 / 30 / 31 in `decode_soa`, and 272 B on the generic fallback |
| Prefill GEMM | 64 threads, BM 32 × BK 128, 4,224 B LDS, 47 VGPR, **144 B scratch**, 31 WG/WGP | 64 threads, BM 32 × BN 64 × BK 256, 25,728 B LDS, 106–219 VGPR, 0 scratch on 18 of 22 fast CIDs, **5 WG/WGP** (LDS-bound) |
| Transform | `hi2v5_transform_i8_kernel`, 144 B scratch | same kernel, reused unchanged (144 B) |

Measured by waves per SIMD, the decode paths stay at 12–16 waves/SIMD, against 16 for v5. The higher WG count comes from 64-thread groups. Prefill drops from 31 to 5 WG/WGP because the LDS tile grew about 6×.

## PR #270 claims vs box build

PR #270 reports ROCm 7.14 (`torch 2.12.0+rocm7.14.0`, HIP 7.14.60850) and `llvm-readelf --notes` on the unbundled `gfx1030` ELF.[^h6-pr]

| Kernel (CID 9) | PR #270 | Box clang 17 | Agree? |
|---|---|---|---|
| total instantiations | 279 | 279 | yes |
| `decode_vec4_soa<9, …>` | 58–63 VGPR, 22–30 SGPR, 0 LDS / scratch / spill | 57–61 VGPR, 24–32 SGPR, 0 / 0 / 0 | about the same (±2 VGPR) |
| `moe_vec4_lds_a<9, …>` | 58–60 VGPR, 36–37 SGPR, LDS 6,240–16,992, 0 scratch | 55–60 VGPR, 38 SGPR, same LDS, 0 scratch | about the same |
| `prefill_soa<9>` | **112** VGPR (after), 34–42 SGPR, 25,728 LDS, 0 scratch | **129** VGPR, 37–38 SGPR, 25,728, 0 | **VGPR disagrees** (+17). Both builds sit at 5 WG/WGP (LDS-bound) |
| `decode_soa<9, RT = 1, 2, 4>` | 43–48 VGPR, 25–39 SGPR, "baseline `b349b2ae03`", not the merged code | 42 / 77 VGPR, 40–65 SGPR at `c534871d` | not comparable (different revision). The RT = 2 / 4 builds at 77 VGPR are outside the PR range |
| `moe_reduce_{vec8,scalar}` | 16 / 6 VGPR, 20 SGPR | 16 / 6, 20 | yes |
| "0 spills and 0 scratch bytes on all `cid=9` … kernels" | claim | 0 / 0 on every CID-9 instantiation | yes for CID 9. **Not true file-wide on the box build:** CIDs 10 / 21 (96 B), 30 / 31 (176 B) and all generic / grouped kernels (272 B) use scratch, and `prefill_generic<true>` has 4 SGPR spills. The PR only claims CID 9 |

The file header (L10–L11) says "zero LDS lookup tables and zero register spills on the primary codecs". On the box that holds for VGPR spills; the scratch above is private arrays, not spills.

## Build

- `CMakeLists.txt` +2 (#270): `csrc/rocm/hi2_v6_rdna2.cu` was added to the gfx1030 HIP source list after `hi2_rdna2.cu` (L1798), and `${CMAKE_CURRENT_BINARY_DIR}/csrc/rocm/hi2_v6_rdna2.hip` to the per-file `-O3` `set_source_files_properties` list (L1909).[^h6-cmake]
- `ops.h` +39 and `torch_bindings.cpp` +41 register four ops: `hi2v6_dense_gemm_a8_rdna2`, `hi2v6_moe_gemm_a8_rdna2`, `hi2v6_moe_prefill_a8_rdna2` and `hi2v6_moe_forward_a8_rdna2`.

## Red flags

- **Scratch on non-CID-9 codecs:**
  - 176 B/lane on CID 30 / 31 (`wf[40]`, L848) and 96 B/lane on CID 10 / 21, in both `decode_soa` and `prefill_soa`.
  - 272 B/lane on `decode_generic`, `prefill_generic` and `moe_grouped_decode`. These are the fallback for 11 of the 33 codecs, for mixed codecs and for custom `cb3`, and the only grouped MoE decode for non-KSC-8 CIDs.
  - Box build only; the PR reports only CID 9.
- **`moe_grouped_decode` at 160 VGPR** (6 waves/SIMD, 12 WG/WGP) and **`prefill_generic<true>` with 4 SGPR spills.**
- **Prefill VGPR disagrees** with PR #270 for CID 9: 129 on the box vs 112 claimed. Occupancy is the same either way (5 WG/WGP, LDS-bound). The prefill tile is ≥ 3 WG/WGP; no v6 kernel is at or below 2 WG/WGP.
- **Inherited scratch:** the transforms v6 reuses still carry box scratch (`hi2v5_transform_i8` 144 B, `moe_transform_i8` / `moe_swiglu_transform_i8` 80 B).

## Sources

[^h6-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`c534871d9f5023874f28d1007b82b4fbdc04dfba`](https://github.com/opengfx1030/vllm-rdna/commit/c534871d9f5023874f28d1007b82b4fbdc04dfba), "feat(rdna2): add HI2 v6.0 u24-trellis quantization & gfx1030 HIP kernels (#270)", committed 2026-12-08 13:49 Europe/Paris (git `+01:00`); [PR #270](https://github.com/opengfx1030/vllm-rdna/pull/270) merged 2026-12-08 13:49 Paris. `git fetch` on 2026-12-08 ~20:40 Paris still resolves `rdna_extras` to it.
[^h6-range]: `git log e7dce791392f0280da06e3c1f9bb46c7ea4b84f5..c534871d9f5023874f28d1007b82b4fbdc04dfba`: [`b3a6cadec6d067b3ecc36d1a29354b252de3fe3a`](https://github.com/opengfx1030/vllm-rdna/commit/b3a6cadec6d067b3ecc36d1a29354b252de3fe3a) "ci: require the image-build environment for the image build" (2026-12-08 00:34 Paris, workflow only), then `c534871d`. `git diff --stat`: 13 files, +6,979 / −14. Device code: only `hi2_v6_rdna2.cu`; `hi2_rdna2.cu` and `gemm_w8a8_i8_rdna2.cu` have an empty diff. Python: `hi2.py` +171 / −14 (v6 dispatch), new `hi2_v6_linear.py` / `hi2_v6_moe.py` / `utils/hi2_v6_utils.py`, `routed_experts.py` +1 (`"HI2V6MoEMethod": "hi2v6_"`), `ple_offload/worker.py` (`"5.0"` → `("5.0", "6.0")`).
[^h6-box]: Box device-only compile, clang 17.0.6, `--offload-arch=gfx1030 -O3 -std=c++20 -Rpass-analysis=kernel-resource-usage`, of `csrc/rocm/hi2_v6_rdna2.cu` at `c534871d9f5023874f28d1007b82b4fbdc04dfba`, with the same mock-torch prelude as the `e7dce791` review (harness in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources), `e7-box`). Build: 0 errors, 279 kernels. VGPR / SGPR / spill / scratch / LDS come from the remarks; `amdgpu-waves-per-eu` from the `.bc` (`llvm-dis-17`); `sdot4`, `ds_bpermute`, `v_perm_b32`, `v_mul_u32_u24` and private-segment `buffer_*` counts are static opcode counts in the `.s` per function. Not ROCm 7.14.
[^h6-src]: [`hi2_v6_rdna2.cu` @ `c534871d`](https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/csrc/rocm/hi2_v6_rdna2.cu): `get_code_meta` L54–L125 (33-codec table), `kU24K0` / `kU24K1` L128–L131, `kP3*` / `kP4*` L133–L155, `CodeCfg<CID>` L162–L274, `sdot4_acc` L276, `swar_mux4` L282, `decode_u24_step_fast` L291–L374, `decode_u24_step_generic` L414–L493, `dot_tile_soa` L596 (KSC-8 loop L696; FBITS 5 `wf[40]` L848 / `#pragma unroll 1` L853; KSC ≠ 8 `wc_arr` L880, `wf_arr` L886, `get_xwin` L893, `#pragma unroll 1` L903), `dot_tile_generic` L1205 (`wc_arr[24]` / `wf_arr[40]` L1298–L1299), `decode_tile_generic_to_lds` L1327 (L1403–L1404), kernels at L1440 / L1560 / L1664 / L1852 / L2039 / L2152 / L2351 / L2544 / L2597, stubs L2621–L2683, dispatch helpers L2689–L2970, `hi2v6_dense_gemm_a8_rdna2` L2972 (M ≤ 8 branch L3049, prefill L3111), `hi2v6_moe_gemm_a8_rdna2` L3134, `hi2v6_moe_prefill_a8_rdna2` L3297, `hi2v6_moe_forward_a8_rdna2` L3391 (`use_prefill` L3422, reduce L3492–L3500). Prefill LDS strides: `kLdsWStride = 65` (L1677), `kLdsAStride = 68` (L1867).
[^h6-py]: [`hi2.py` @ `c534871d`](https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/vllm/model_executor/layers/quantization/hi2.py) L195–L196, L303–L306, L468–L501, L503–L551, L554–L555; [`hi2_v6_linear.py`](https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/vllm/model_executor/layers/quantization/hi2_v6_linear.py) L29–L54, L109–L112, `apply` L454; [`hi2_v6_moe.py`](https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/vllm/model_executor/layers/quantization/hi2_v6_moe.py) L39–L61, L346–L347.
[^h6-v5box]: Box clang 17 counts for `hi2_rdna2.cu` at `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5` (unchanged at `c534871d`), from the `e7dce791` review build; see [hi2-v5.md](hi2-v5.md#sources).
[^h6-pr]: [PR #270](https://github.com/opengfx1030/vllm-rdna/pull/270) body, section "Kernel Before/After & ISA Audit (`gfx1030`, `llvm-readelf --notes`)" and the environment table (`torch / ROCm (HIP)` `2.12.0+rocm7.14.0` / `7.14.60850`). Read 2026-12-08 ~20:40 Paris.
[^h6-cmake]: [`CMakeLists.txt` @ `c534871d`](https://github.com/opengfx1030/vllm-rdna/blob/c534871d9f5023874f28d1007b82b4fbdc04dfba/CMakeLists.txt) L1798 and L1909; `git diff e7dce791 c534871d -- CMakeLists.txt` is +2 / −0.
