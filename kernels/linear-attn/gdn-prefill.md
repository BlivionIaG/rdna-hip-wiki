---
title: "GDN chunked prefill — extras HIP (`aac1fcd6`)"
updated: 2026-12-07
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/7a6d6757ad5916f5ef3fa6648c77da7f885be045
  - https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/docs/rdna2/v0.31.0-port-notes.md
  - https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/tests/kernels/quantization/test_gdn_prefill_kkt_rdna2.py
  - https://github.com/BlivionIaG/vllm/commit/b53a7a2c2bdf0739daa459ffff169c53a9a0f49e
  - https://github.com/BlivionIaG/vllm/commit/e054854f239b139b8bec5991345056b49315735d
  - https://github.com/BlivionIaG/vllm/commit/77d6fdf801f8618a66dee12e6df14d983b530b33
  - https://github.com/BlivionIaG/vllm/commit/5d2cf49f32486b53db4058d9532c82d8668361ae
  - https://github.com/opengfx1030/vllm-rdna/commit/aac1fcd6ce0b3ab66875d05d17c8087003524cda
  - https://github.com/BlivionIaG/vllm/commit/f563820e3874307fb5d7cfe3f019c2557394625a
  - https://github.com/BlivionIaG/vllm/commit/6e20b2399378f35ea988e5a413b9a16512af6b8f
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/BlivionIaG/vllm/commit/69d2efea371e52e4dca4c233e198ef627e181f0b
  - https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/csrc/rocm/gdn_prefill_prep_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/csrc/rocm/gdn_prefill_kkt_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/csrc/rocm/gdn_prefill_solve_wy_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/e054854f239b139b8bec5991345056b49315735d/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/77d6fdf801f8618a66dee12e6df14d983b530b33/csrc/rocm/gdn_prefill_o_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/50120e13b46895fc5d074e88fc493f1eef69da9f
  - https://github.com/opengfx1030/vllm-rdna/commit/cd1231fd6b2d3b19b930ba20ee73dde80a15288c
  - https://github.com/BlivionIaG/vllm/blob/5d2cf49f32486b53db4058d9532c82d8668361ae/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/5ce7d86eaf759c40d83de0973e9318e193ffe28a
  - https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/tests/kernels/test_gdn_prefill_rdna2.py
  - https://github.com/opengfx1030/vllm-rdna/compare/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a...30d6e82dcd6e649d0421c2c20fb6813454efbdb1
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_kkt_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_o_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/tools/rdna/recipes/flashnext.env
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/compare/005db0325d5bfdff3fc7f8a7843893a48158f5bd...8015ea485b7f6c0298d8f98ce6e824ce1c444c45
  - https://github.com/opengfx1030/vllm-rdna/blob/8015ea485b7f6c0298d8f98ce6e824ce1c444c45/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/compare/8015ea485b7f6c0298d8f98ce6e824ce1c444c45...b74028935393d1e21f73f80f65f506c9ea4639af
  - https://github.com/opengfx1030/vllm-rdna/commit/655cde1ce20838cf86f6a2f071db53cac089727b
  - https://github.com/opengfx1030/vllm-rdna/commit/10269034920f6a8c9d87d08a0d30e560d38b3a43
  - https://github.com/opengfx1030/vllm-rdna/commit/e1ebb1f3fa6bebe8822036b12f03da6220b611a6
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/docs/rdna2/tuning.md
  - https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5
  - https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_o_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_solve_wy_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_prep_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py
---
# GDN chunked prefill — extras HIP (`aac1fcd6`)

## Update at dest `rdna_extras` @ `e7dce791` (checked 2026-12-07)

The range `315fcb70 → e7dce791` changes every GDN prefill kernel. #267 (`12e29405`) retunes kkt, solve_wy and o and makes the BV 32 pipe kernel (variant 1) the `delta_h` default. #269 (`e7dce791`) adds a 32-token sub-staged `delta_h` kernel (variant 6, now the default), an `INPLACE` state path, a fused kkt + solve_wy kernel and a fused conv + prep kernel.[^e7g-tip] Counts: box clang 17 (not ROCm 7.14). WG/WGP is arithmetic: 64 wave slots, 1,024 VGPRs per SIMD in granules of 16, 128 KiB LDS per WGP.[^e7g-box]

| Kernel (line @ `e7dce791`) | Threads / `waves_per_eu` | LDS (B) | VGPR `315fcb70` → `e7dce791` | WG/WGP old → new (VGPR, LDS) | DOT / cross-lane | Used by default? |
|---|---|---|---|---|---|---|
| `gdn_prefill_delta_h_pipe32_kernel<ST, 16, 32, false>` (L693, new #269) | 128 / (4, 8) | 18,560 static | — → 126 | — → 7 (8, 7) | `fdot2` 64; DPP 12 (`gdn_ksum_dpp`) | **yes**, `VLLM_RDNA_GDN_DH_PIPE` unset = 6 |
| same, `INPLACE = true` | 128 / (4, 8) | 18,560 | — → 162 (`__half`) / 183 (`float`) | — → 5 (5, 7) | same | yes, in-place state path |
| `pipe32<ST, 32, 32, *>` (variant 5) | 256 / (4, 8) | 20,608 | — → 108 / INPLACE 144–160 | — → 4 / 3 | same | opt-in |
| `gdn_prefill_delta_h_pipe_kernel<ST, 32, KPAIR, *>` (L407, variants 1 / 3) | 256 / (4, 8) | 41,216 | 110–113 → 110–113 / INPLACE 166–169 | 3 → 3 / **2** | `fdot2` 64; DPP 12 | opt-in (was the default at `12e29405`) |
| `pipe_kernel<ST, 64, KPAIR, *>` (variants 2 / 4) | 512 / (4, 8) | 49,408 | 92–95 → 92–95 / INPLACE 148–151 | **2** → **2** / **1** | same | opt-in |
| `gdn_prefill_delta_h_packed_kernel<ST, INPLACE>` (L99, variant 0) | 256 / (4, 8) | 37,120 dynamic (`kSmem`) | 100 → 100 | 3 → 3 (4, 3) | `fdot2` 64; `ds_bpermute` | fallback for unaligned pointers |
| `gdn_prefill_kkt_solve_wy_rdna2_kernel` (solve_wy L492, new #269) | 256 / (4, 8) | 28,416 static | — → 101 | — → 4 (4, 4) | `fdot2` 136 | **yes** whenever the op is built |
| `gdn_prefill_solve_wy_rdna2_kernel` (L151) | 256 / (2, 4) → (4, 8) (#267) | 28,160 | 168 → 83 | **2** → 4 (5, 4) | `fdot2` 1,024 → 8 | fallback only (fused kernel above) |
| `gdn_prefill_kkt_rdna2_kernel` (kkt L81) | 256 → 160 (#267) / (2, 4) | 16,640 → 17,152 | 133 → 95 | 3 → 7 (8, 7) | `fdot2` 128 | fallback only |
| `gdn_prefill_o_rdna2_kernel` (o L271) | 256 / (2, 4) → (4, 8) (#267) | 61,696 → 25,600 dynamic | 118 → 164 (`float`) / 170 (`__half`) | **2** (4, 2) → **2** (2, 5) | `fdot2` 192 → 96 | yes |
| `gdn_prefill_conv_prep_rdna2_kernel` (prep L386, new #269) | 128 / none | 17,168 static | — → 60 | — → 7 (16, 7) | `fdot2` 64; `ds_bpermute` | yes, pure-prefill fp16 batches |
| `gdn_prefill_prep_rdna2_kernel` (prep L137) | 128 / none | 4 | 115–116 → 115–116 | 8 → 8 | `fdot2` 64 | when conv_prep is not taken |

0 VGPR spills, 0 SGPR spills, 0 scratch on every row above.[^e7g-box] No `sdot4`, `sdot8`, `udot` or `permlane`. DPP appears only in the `delta_h` pipe kernels: quad_perm `[1,0,3,2]` (`0xB1`), quad_perm `[2,3,0,1]` (`0x4E`) and `row_xmask:4` (`0x164`) in `gdn_ksum_dpp`.[^e7g-dh]

- **Selection.** `VLLM_RDNA_GDN_DH_PIPE` is a C++ `getenv` read on every call. The default is `6` in both the out-of-place and the in-place launcher (it was `0` at `315fcb70` and `1` at `12e29405`). `5` = pipe32 BV 32; `1`–`4` = the 64-token pipe kernel (BV 32 / 64, plain / `KPAIR`); `0` = packed. Any non-16-byte-aligned k / u / w / v_new pointer forces `0`.[^e7g-sel]
- **Python path.** The HIP chain still needs `VLLM_GDN_HIP_PREFILL` (default `"1"`). Inside it, `gdn_prefill_kkt_solve_wy_rdna2` replaces kkt + solve_wy whenever the op is present. `gdn_prefill_delta_h_inplace_rdna2` runs when `ssm_state` and `state_indices` are passed. `gdn_prefill_conv_prep_rdna2` runs on prefill-only batches (no decodes) with fp16, 16-byte-aligned `mixed_qkv`. The output norm takes `gdn_gated_rms_norm_quant_rdna2` (in `gemm_w8a8_i8_rdna2.cu`, see [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md)) when the norm is fp16, head 128, with a SiLU / sigmoid gate.[^e7g-py]
- **`o` occupancy: compiler disagreement.** The #267 message says "K=64 LDS tiling to 25.6 KiB for 2 WG/CU, 125 VGPR" (2 WG/CU = 4 WG/WGP). Clang 17 gives 144 VGPR at `12e29405` and 164–170 at `e7dce791`, so 5 waves/SIMD and **2 WG/WGP**. The LDS cut (61,696 → 25,600 B) removed the LDS limit, and on this compiler VGPRs now hold it at the same 2.[^e7g-pr267][^e7g-o]
- **Source comment vs arithmetic.** The `delta_h` launcher comment says variants 5–6 use "<=20.1 KiB LDS, up to 3 WGs/WGP". On the box counts, variant 6 is LDS-bound at 7 WG/WGP (VGPR term 8).[^e7g-sel]
- **MonoKernel decode (`mono_gdn_rdna2.cu`).** `gdn_fused_k<0, true, true>` SGPR spills go 68 → 72 and `<0, false, true>` 16 → 17. VGPR stays 73–128 and there are 0 VGPR spills. The spills were already there before this range.[^e7g-box]

Red flags in this range: `o` at 2 WG/WGP (VGPR-bound on clang 17); the opt-in variants 1–4 at 1–3 WG/WGP (INPLACE BV 64: 1); SGPR spills in `gdn_fused_k` (decode, pre-existing).

## Update at dest `rdna_extras` @ `e1ebb1f3` (checked 2026-11-03)

`0fc943cb` adds an opt-in latency-hiding `delta_h` kernel, `gdn_prefill_delta_h_pipe_kernel<ST, BV, KPAIR>`. *(historical @ `e1ebb1f3fa6bebe8822036b12f03da6220b611a6`; at `e7dce791` the default is variant 6, see the `e7dce791` section above)* The default is unchanged: with `VLLM_RDNA_GDN_DH_PIPE` unset or `0`, the shipped `gdn_prefill_delta_h_packed_kernel` (256 threads, `(4, 8)`, 37,120 B LDS, see the `30d6e82d` table) still runs.[^e1eb-gdn-c][^e1eb-gdn-sel][^e1eb-gdn-tune]

| Item | State at `e1ebb1f3` |
|---|---|
| Selection | `VLLM_RDNA_GDN_DH_PIPE` read with `getenv` on every call: `1` = BV 32, `2` = BV 64, `3` / `4` = the same with the pair-interleaved k tile (`KPAIR`). Any other value, or k/u/w/v_new base pointers that are not 16-byte aligned, keeps the shipped kernel.[^e1eb-gdn-sel] |
| Launch / occupancy | `__launch_bounds__(BV * 8)` and `amdgpu_waves_per_eu(4, 8)`; grid `(V / BV, N * H)`, `BV * 8` threads (256 for BV 32, 512 for BV 64), no dynamic LDS.[^e1eb-gdn-k][^e1eb-gdn-sel] |
| LDS (derived from the static arrays, not measured) | `ks`, `ws` `[64 × 128]` half, `us`, `vn` `[64 × BV]` half, `gd[64]` fp32: 41,216 B at BV 32 and 49,408 B at BV 64, against 37,120 B for the shipped kernel. `KPAIR` changes the `ks` layout to `[token pair][column]` half2 words, not its size.[^e1eb-gdn-k] |
| ISA moves | k-slice reduction over the 8 lanes by three `__builtin_amdgcn_update_dpp` steps (quad_perm `0xB1`, `0x4E`, row_xmask `0x164`) instead of `ds_bpermute` shuffles; h update still `fdot2`; chunk staging and `v_new` stores in 16-byte pieces with the next chunk's loads issued before the current recurrence.[^e1eb-gdn-dpp][^e1eb-gdn-k] |
| Status | Off by default. The tuning table says the current build's bitwise check, kernel timing and serve A/B are still to run; an earlier build of variants 1 and 2 was bitwise equal on 110 configurations.[^e1eb-gdn-tune] |

*(historical @ `e1ebb1f3`; box clang 17 counts for these variants are in the `e7dce791` section)* Not checked here: VGPR count and real waves per SIMD of the new variants (the commit gives no ELF figure, and this box has no gfx1030 compiler).

## Update at dest tip `c4a05415` (checked 2026-11-02)

`gdn_dot2` (prep) and `kkt_dot2` (kkt) keep the inline `v_dot2c_f32_f16` on gfx1030 and every other target. Only `__gfx1200__`/`__gfx1201__` take the three-operand `v_dot2_f32_f16` form, so the gfx1030 ISA and the kkt parity rule below are unchanged.[^gdnp-c4a0]

## Recheck at dest `rdna_extras` @ `b7402893` (checked 2026-10-29)

No GDN prefill source changed from `8015ea48` to `b7402893`, so the `8015ea48` rows below still hold. The GDN fix in this range (`655cde1c`, FP32 per-tile norm partials instead of Q32) is in the MonoKernel decode `mono_gdn_rdna2.cu`, not in the prefill chain: see [../persistent/monokernel-gfx1030-dest.md](../persistent/monokernel-gfx1030-dest.md).[^gdnp-b740]

## Update at dest `rdna_extras` @ `8015ea48` (checked 2026-10-26)

| Item | State |
|---|---|
| `delta_h` SSM state dtype | `gdn_prefill_delta_h_packed_kernel` is now templated on the state dtype `ST` (`float` or `__half`). The `h0` (initial state) and `ht` (final state) slots may be fp32 (default cache) or fp16 (`--mamba-ssm-cache-dtype float16`). Only the `h0` load (`__half2float`) and the final-state store (`__float2half_rn`, round-to-nearest-even) convert; the recurrence still runs in fp32 registers (`hreg[16]`). This mirrors `gdn_decode_rdna2.cu`, which the source says already accepted an fp16 state.[^gdnp-8015-st] |
| Host contract | The wrapper accepts fp32 or fp16 for each slot, but when both are passed they must have the same dtype (`TORCH_CHECK`). The launch picks the `__half` instantiation from `initial_state` (else `final_state`, else fp32), and now ends with `C10_CUDA_KERNEL_LAUNCH_CHECK()`.[^gdnp-8015-st] |
| Occupancy / LDS | Unchanged from `30d6e82d`: `__launch_bounds__(GDN_THREADS)` + `amdgpu_waves_per_eu(4, 8)`, same `kSmem` expression (37120 B). The fp16 state only changes the `h0`/`ht` global traffic, not LDS or the VGPR-resident recurrence.[^gdnp-8015-st] |

## State at dest `rdna_extras` @ `30d6e82d` (checked 2026-10-22; still current except the state-dtype rows above)

| Item | State |
|---|---|
| Gate | `VLLM_GDN_HIP_PREFILL` now defaults **on** (`"1"`), and the flashnext recipe sets it to `1`. The HIP chain is the default prefill on RDNA2 when the ops are built.[^gdnp-30d6-gate] |
| `delta_h` occupancy | *(packed kernel; variant 0 only at `e7dce791`)* `amdgpu_waves_per_eu(4, 8)`: 4 waves per SIMD32, 2 workgroups per CU, the most its 37120 B LDS footprint allows. `#pragma unroll 2` keeps it inside the 128-VGPR budget (source comment: 193 -> 113 VGPRs, no spill). 256 threads, `GDN_BV = 32`.[^gdnp-30d6-dh] |
| `delta_h` LDS | Each chunk's k/w `[64,128]`, u `[64,32]` and g `[64]` are staged in LDS (64*128*2*2 + 64*32*2 + 64*4 = 37120 B). v-correction, gating and h-update are fused in one pass over t (source comment: the old `float v_corr[GDN_BT]` form hit 256 VGPRs with spills; the fused form needs 55).[^gdnp-30d6-dh] |
| `kkt` precision | gfx1030 now matches the reference's `_CAST_DOT_TO_K_DTYPE = on_gfx1x() or on_gfx10x()` (True): `beta*k` is rounded to fp16, then an fp16 x fp16 dot with fp32 accumulate via inline `v_dot2c_f32_f16`. The earlier "kkt stays pure fp32 FMA, do NOT use V_DOT2" rule is wrong at this tip.[^gdnp-30d6-kkt] |
| `kkt` LDS | Row stride padded to `KKT_KP = K + 2` (the source says this turns a 16-way column bank conflict into 2-way). Global loads are 16 B; LDS stores stay 16-bit because 16 B stores would bring the conflict back. Still `waves_per_eu(2, 4)`, `#pragma unroll 8`.[^gdnp-30d6-kkt] |
| `o` | *(historical @ `30d6e82dcd6e649d0421c2c20fb6813454efbdb1`; `(4, 8)` and 25,600 B dynamic LDS since `12e29405`)* `GDN_BV = 64`, 256 threads, `waves_per_eu(2, 4)`. LDS rows padded to K+2 / BT+2 halves; `s_bA` (fp16) reuses `s_k`'s slot and must not alias `s_q`. Total LDS = 16640*3 + 8448 + 256 = 58624 B (computed from the constants).[^gdnp-30d6-o] |
| `prep`, `solve_wy`, decode | *(historical @ `30d6e82dcd6e649d0421c2c20fb6813454efbdb1` for `solve_wy`, which is `(4, 8)` since `12e29405`)* `solve_wy` and `gdn_decode` keep `waves_per_eu(2, 4)`; `prep` now has only `__launch_bounds__(PREP_THREADS)`, no `waves_per_eu`.[^gdnp-30d6-dh] |

## Historical: dest `rdna_extras` @ `1dc3bac4` (checked 2026-10-11, superseded at `30d6e82d`)

| Item | State |
|---|---|
| Gate | *(historical @ `1dc3bac4`)* `VLLM_GDN_HIP_PREFILL` is opt-in (default off); the flashnext recipes pin it to `0`. The default prefill is Triton/FLA.[^gdnp-tip-gate] |
| Occupancy | *(historical @ `1dc3bac4`; delta_h is `(4, 8)` at `30d6e82d`)* All GDN kernels: `__launch_bounds__(N)` + `amdgpu_waves_per_eu(2, 4)`.[^gdnp-tip-k] |
| `delta_h` | **256 threads, `GDN_BV = 32`.** That is not the `e054854f`/`5d2cf49f` 128 / BV 16 values in the table below; those are BlivionIaG history.[^gdnp-tip-k] |
| `o` | *(historical @ `1dc3bac4`; BV 64 at `30d6e82d`)* **`GDN_BV = 32`, LDS 45312 B.** That is not the `77d6fdf8` BV 64 / ~56 KB value below, which is historical.[^gdnp-tip-k] |


`b53a7a2` landed the 5 kernels. Two later fixes make multi-chunk **correct**. `e054854f` is spill/LDS on **delta_h only**. `77d6fdf8` is o-kernel BV. `5d2cf49f` is delta_h unroll (not a tok/s close). `aac1fcd6` is the multi-chunk **correctness** close for delta_h indexing:[^c-b53a7a2][^c-e054854f][^c-77d6fdf8][^c-5d2cf49f][^c-aac1fcd6]

| SHA | Bug | Silicon [^c-aac1fcd6][^c-b53a7a2] |
|---|---|---|
| `f563820e` | delta_h only advanced `h`; k/w/u/vnew stayed on chunk 0 | Serial recurrence re-applied chunk-0 `(I − k0ᵀw0)` → state explode. Pointers + `g` must step `BT` [^c-f563820e] |
| `6e20b239` | o-kernel LDS zero-fill wrote only first 2 cols, **no barrier** before copy; varlen used global `i_t` | Sparse clobber under occupancy at NT≥2. Now full-tile zero + `__syncthreads()`. Local `i_t` for q/k/v/o/g; `h` stays global [^c-6e20b239] |
| `e054854f` | delta_h `GDN_BV` 32→16, `GDN_THREADS` 256→128. Same lane layout as decode (`v = lane >> 3`, `ks = lane & 7`). Still `fdot2`, still `(2, 4)` | ELF (commit): `.vgpr_spill_count` 426→94, `.sgpr_spill_count` 78→0, `.private_segment_fixed` 1628→372 B, **`.group_segment_fixed` 65536→0**. Prior wiki “0 for h (VGPR)” was source intent; the 256-thr binary still reserved **64 KB** LDS. 128-thr actually 0. Grid tiles 4→8. Not FA occupancy. Do not copy tok/s [^c-e054854f] |
| `77d6fdf8` | o-kernel `GDN_BV` 32→64. Still 256 thr, `(2, 4)`, `fdot2`. Grid tiles V/BV 4→2 | LDS **45312→57600 B** (~44→~56 KB): `h` 8→16 KB, `v_T` 4→8 KB. Still <64 KB/WG (~8 KB headroom). Same 1-WG class as wy. Source comments still say BV=32 / 8+4 KB — stale. Not FA occupancy. Do not copy kernel/e2e % [^c-77d6fdf8][^isa] |
| `5d2cf49f` | delta_h `#pragma unroll 8` on the 32-iter t-pair loop (full unroll hoists w/k into VGPR) | Source: still 128 thr / BV 16 / `(2, 4)` / LDS 0 / `fdot2`. Full unroll spilled (94 VGPR / 372 B scratch). Partial 8: 182 VGPR, 0 scratch. 182→192 granule; `(2,4)` VGPR cap 512 — fits. Not FA occupancy. Do not copy −14% [^c-5d2cf49f] |
| `aac1fcd6` | delta_h loop used chunk-local `t` on unbaselined `p_k`/`p_w`/`p_u`/`p_vnew` (chunk 0 only; later chunks garbage / unwritten `v_new`) | Rebase those four row pointers by `chunk_start` each chunk. Still 128 thr / BV 16 / `(2, 4)` / LDS 0 / `fdot2`. No tile change. Cousin of `f563820e` (that one advanced `h`/`g`; this one fixes the in-chunk row base). Not FA occupancy. Do not copy tok/s [^c-aac1fcd6][^c-f563820e] |


Five kernels. Replaces Triton `chunk_gated_delta_rule` + `fused_post_conv_prep` on gfx10x. Decode already HIP (`69d2efe`). Occupancy leftover is still **FA prefill `(N, 1)`** — do not close that card. Fat-M / ConfigA unchanged. Do **not** put 16k/c=8 tok/s on coverage.[^c-69d2efe]

All five: `__launch_bounds__(N)` + `amdgpu_waves_per_eu(2, 4)` — not `(1,1)`.[^c-aac1fcd6][^c-b53a7a2]

| Kernel | Threads | Inner | LDS | Note [^c-aac1fcd6][^c-b53a7a2] |
|---|---|---|---|---|
| `gdn_prefill_prep_rdna2` | 128 | scan / half cvt | 1 float carry | fused post-conv + chunk cumsum [^f-aac1fcd6-gdn-prefill-prep-rdna2-cu] |
| `gdn_prefill_kkt_rdna2` | 256 | **scalar fp32 FMA** | 16 KB `k[64,128]` half | `_CAST_DOT_TO_K_DTYPE=False` on gfx1030. **No `fdot2`** [^f-aac1fcd6-gdn-prefill-kkt-rdna2-cu] |
| `gdn_prefill_solve_wy_rdna2` | 256 | Phase1 fp32 FMA Schur; Phase2 **`fdot2`** | **~58 KB** (`A`/`Ai` 16+16, `Aih` 8, rhsT 16.5, pad 2) | 64 KB tight. `expf` not `__expf` [^f-aac1fcd6-gdn-prefill-solve-wy-rdna2-cu] |
| `gdn_prefill_delta_h_rdna2` | **128** (`e054854f`; was 256) *(historical; 256 / BV 32 at `1dc3bac4`)* | **`fdot2`** (rtne half pairs) | **0** (ELF). Was 64 KB group_segment at 256-thr | serial inter-chunk. Same `(2, 4)` [^c-e054854f][^f-e054854f-gdn-prefill-delta-h-rdna2-cu] |
| `gdn_prefill_o_rdna2` | 256 (`77d6fdf8` BV=64) *(historical; BV 32 / 45312 B at `1dc3bac4`)* | **`fdot2`** qk / qh / Av | **~56 KB** (was ~44). q+k reuse slot for `b_A` | causal `>=`. Tiles 4→2 [^c-77d6fdf8][^f-77d6fdf8-gdn-prefill-o-rdna2-cu] |

### Chain at a glance

```mermaid
flowchart LR
  ENV{"VLLM_GDN_HIP_PREFILL=1?<br/>default off since engine cd1231fd"} -- "no (default)" --> TR["Triton / FLA<br/>chunk_gated_delta_rule"]
  ENV -- yes --> P1["gdn_prefill_prep_rdna2<br/>128 thr · scan / half cvt"]
  P1 --> P2["gdn_prefill_kkt_rdna2<br/>256 thr · scalar fp32 FMA · 16 KB"]
  P2 --> P3["gdn_prefill_solve_wy_rdna2<br/>256 thr · Schur FMA + fdot2 · ~58 KB"]
  P3 --> P4["gdn_prefill_delta_h_rdna2<br/>128 thr · fdot2 · LDS 0 · serial over chunks"]
  P4 --> P5["gdn_prefill_o_rdna2<br/>256 thr · fdot2 · ~56 KB (BV 64)"]
```

*Kernel rows from the table above (`b53a7a2` landed the five kernels; thread/LDS values after `e054854f` and `77d6fdf8`). All five use `amdgpu_waves_per_eu(2, 4)`. Chunk `BT = 64`, `K = V = 128`. The env gate is from the `50120e13` / `cd1231fd` lock.*[^c-b53a7a2][^c-e054854f][^c-77d6fdf8][^c-50120e13][^c-cd1231fd]

Chunk `BT=64`, `K=V=128`. hipOccupancy still TBD. JIT hang at 16k/c=8 is the Triton surface they removed — not an FA occupancy flip.[^c-aac1fcd6][^c-b53a7a2]

## extras lock 2026-09-04 (tip `aac1fcd6`)

HIP: `gdn_prefill_delta_h_rdna2.cu` chunk-local pointer rebase (table row above). ISA shape unchanged vs `5d2cf49f`.[^c-5d2cf49f][^f-5d2cf49f-gdn-prefill-delta-h-rdna2-cu]

Engine note (not ISA): `5ce7d86e` defaulted the HIP prefill chain **off** (`VLLM_GDN_HIP_PREFILL=1` opt-in) after multi-chunk corruption; `aac1fcd6` re-enables the chain by default (`VLLM_GDN_HIP_PREFILL=0` rollback). Decode HIP stayed on through both. Until that fix, hybrid chunked-prefill for GDN state layers was Triton/generic for prefill. Regression: `tests/kernels/test_gdn_prefill_rdna2.py`. Occupancy leftover still FA prefill `(N,1)`. Do not invent numbers. Do not copy tok/s.[^c-5ce7d86e][^c-aac1fcd6][^f-aac1fcd6-test-gdn-prefill-rdna2-py]


## extras lock 2026-09-17 (tip `50120e13`, engine `cd1231fd`)

Engine only (no `csrc/rocm` tile change): `VLLM_GDN_HIP_PREFILL` defaults to **off** again. Must set `VLLM_GDN_HIP_PREFILL=1` to use the RDNA2 HIP 5-kernel chain; default path is Triton/FLA. Reverses the `aac1fcd6`-era default-on. Decode HIP path unchanged. Occupancy leftover still FA prefill `(N,1)`. Do not invent numbers. Do not copy tok/s.[^c-aac1fcd6]

## extras lock 2026-10-16 (tip `a01f2637`)

Tests only, no `csrc/rocm` change. `test_gdn_prefill_kkt_rdna2.py` is now skipped at module level and the HIP chain test in `test_gdn_prefill_rdna2.py` is marked skip, both citing a recorded GPU hang: the kkt test fails, then the process aborts in `hsa_signal_wait`.[^c-7a6d6757][^f-a01f-kkt-test][^f-a01f-chain-test]

- The port notes call this pre-existing on 0.28 and v0.31, and list `test_gdn_prefill_delta_h_rdna2` (29/30 fail) and `test_gdn_prefill_o_rdna2` (30/42 fail on v0.31) as failing on both trees too.[^f-a01f-port-notes]
- Serving is not affected by default: the HIP prefill chain is opt-in (`VLLM_GDN_HIP_PREFILL=1`, off by default), so default prefill stays Triton/FLA.[^f-a01f-port-notes][^gdnp-tip-gate]
- **Take:** keep `VLLM_GDN_HIP_PREFILL` off. Treat the HIP kkt / delta_h / o kernels as not correct until those tests pass again.[^f-a01f-port-notes]
- **Leave:** running the kkt test next to other GPU jobs. Run it alone (`ONLY=gdn_prefill_kkt`); the port notes record two unit runs hanging in it while another model was profiling, before a host crash.[^f-a01f-port-notes]

## Sources

[^c-b53a7a2]: BlivionIaG/vllm commit [`b53a7a2`](https://github.com/BlivionIaG/vllm/commit/b53a7a2c2bdf0739daa459ffff169c53a9a0f49e) (2026-08-23) — "feat: hand-port GDN chunked prefill to HIP RDNA2 (5 kernels)".
[^c-e054854f]: BlivionIaG/vllm commit [`e054854f`](https://github.com/BlivionIaG/vllm/commit/e054854f239b139b8bec5991345056b49315735d) (2026-08-24) — "perf(gdn): reduce delta_h register pressure 78% with BV 32→16, neutral bench".
[^c-77d6fdf8]: BlivionIaG/vllm commit [`77d6fdf8`](https://github.com/BlivionIaG/vllm/commit/77d6fdf801f8618a66dee12e6df14d983b530b33) (2026-08-24) — "perf(gdn): o-kernel BV 32->64 halves workgroup count, +8.9% kernel / +0.5% e2e".
[^c-5d2cf49f]: BlivionIaG/vllm commit [`5d2cf49f`](https://github.com/BlivionIaG/vllm/commit/5d2cf49f32486b53db4058d9532c82d8668361ae) (2026-08-24) — "perf(gdn): delta_h t-pair loop unroll 8 -14% kernel, kills 94 VGPR spills".
[^c-aac1fcd6]: opengfx1030/vllm-rdna commit [`aac1fcd6`](https://github.com/opengfx1030/vllm-rdna/commit/aac1fcd6ce0b3ab66875d05d17c8087003524cda) (2026-09-04) — "fix(gdn): chunk-local indexing bug in delta_h prefill kernel".
[^c-f563820e]: BlivionIaG/vllm commit [`f563820e`](https://github.com/BlivionIaG/vllm/commit/f563820e3874307fb5d7cfe3f019c2557394625a) (2026-08-24) — "fix: correct GDN delta_h chunk-offset in serial loop, stabilise parity test".
[^c-6e20b239]: BlivionIaG/vllm commit [`6e20b239`](https://github.com/BlivionIaG/vllm/commit/6e20b2399378f35ea988e5a413b9a16512af6b8f) (2026-08-24) — "fix(gdn): correct LDS race and varlen chunk indexing in o-kernel".
[^isa]: AMD, *"RDNA 2" Instruction Set Architecture Reference Guide* (doc 70648): "Feature Changes in RDNA2 Devices" dot-product list; VOP2 opcodes 2 `V_DOT2C_F32_F16` / 13 `V_DOT4C_I32_I8`; VOP3P opcodes 19–25 `V_DOT2_F32_F16` … `V_DOT8_U32_U4`; LDS "128kB memory per workgroup processor split up into 64 banks of dword-wide RAMs"; "a single workgroup may allocate up to 64kB of LDS". <https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture>
[^c-69d2efe]: BlivionIaG/vllm commit [`69d2efe`](https://github.com/BlivionIaG/vllm/commit/69d2efea371e52e4dca4c233e198ef627e181f0b) (2026-08-23) — "feat: hand-port GDN packed decode to HIP RDNA2".
[^f-aac1fcd6-gdn-prefill-prep-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/gdn_prefill_prep_rdna2.cu` @ [`aac1fcd6`](https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/csrc/rocm/gdn_prefill_prep_rdna2.cu).
[^f-aac1fcd6-gdn-prefill-kkt-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/gdn_prefill_kkt_rdna2.cu` @ [`aac1fcd6`](https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/csrc/rocm/gdn_prefill_kkt_rdna2.cu).
[^f-aac1fcd6-gdn-prefill-solve-wy-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/gdn_prefill_solve_wy_rdna2.cu` @ [`aac1fcd6`](https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/csrc/rocm/gdn_prefill_solve_wy_rdna2.cu).
[^f-e054854f-gdn-prefill-delta-h-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` @ [`e054854f`](https://github.com/BlivionIaG/vllm/blob/e054854f239b139b8bec5991345056b49315735d/csrc/rocm/gdn_prefill_delta_h_rdna2.cu).
[^f-77d6fdf8-gdn-prefill-o-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/gdn_prefill_o_rdna2.cu` @ [`77d6fdf8`](https://github.com/BlivionIaG/vllm/blob/77d6fdf801f8618a66dee12e6df14d983b530b33/csrc/rocm/gdn_prefill_o_rdna2.cu).
[^c-50120e13]: opengfx1030/vllm-rdna commit [`50120e13`](https://github.com/opengfx1030/vllm-rdna/commit/50120e13b46895fc5d074e88fc493f1eef69da9f) (2026-09-17) — "fix(rocm,hc): make the HC HIP dispatcher's _contig() capture-safe".
[^c-cd1231fd]: opengfx1030/vllm-rdna commit [`cd1231fd`](https://github.com/opengfx1030/vllm-rdna/commit/cd1231fd6b2d3b19b930ba20ee73dde80a15288c) (2026-09-17) — "perf(rocm,gdn): default the GDN prefill to Triton/FLA".
[^f-5d2cf49f-gdn-prefill-delta-h-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` @ [`5d2cf49f`](https://github.com/BlivionIaG/vllm/blob/5d2cf49f32486b53db4058d9532c82d8668361ae/csrc/rocm/gdn_prefill_delta_h_rdna2.cu).
[^c-5ce7d86e]: opengfx1030/vllm-rdna commit [`5ce7d86e`](https://github.com/opengfx1030/vllm-rdna/commit/5ce7d86eaf759c40d83de0973e9318e193ffe28a) (2026-09-04) — "fix(gdn): default GDN HIP prefill chain to off (chunk-boundary corruption)".
[^f-aac1fcd6-test-gdn-prefill-rdna2-py]: opengfx1030/vllm-rdna `tests/kernels/test_gdn_prefill_rdna2.py` @ [`aac1fcd6`](https://github.com/opengfx1030/vllm-rdna/blob/aac1fcd6ce0b3ab66875d05d17c8087003524cda/tests/kernels/test_gdn_prefill_rdna2.py).
[^gdnp-tip-k]: `GDN_BV` / `GDN_THREADS` in `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` L46-L47 and `csrc/rocm/gdn_prefill_o_rdna2.cu` L51-L77 (BV 32, LDS 16384+16384+8192+4096+256 B); `amdgpu_waves_per_eu(2, 4)` on all six GDN kernels, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L46-L68 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/gdn_prefill_o_rdna2.cu#L51-L77
[^gdnp-tip-gate]: `_gdn_prefill_dispatch_available()` in `vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py` L168-L175 (opt-in `VLLM_GDN_HIP_PREFILL=1`; comment: HIP chain 8.7% slower than Triton/FLA on a 16k prefill); flashnext recipes set `VLLM_GDN_HIP_PREFILL=0` (`tools/rdna/recipes/flashnext.env` L45), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L168-L175 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/recipes/flashnext.env#L45
[^c-7a6d6757]: opengfx1030/vllm-rdna commit `7a6d6757` "test: drop stale fork tests and skip the recorded GDN GPU hang" (PR #106). https://github.com/opengfx1030/vllm-rdna/commit/7a6d6757ad5916f5ef3fa6648c77da7f885be045
[^f-a01f-kkt-test]: `tests/kernels/quantization/test_gdn_prefill_kkt_rdna2.py` L32-L39 (module-level `pytest.skip`, "Recorded GPU hang ... aborts in hsa_signal_wait"), dest at a01f2637. https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/tests/kernels/quantization/test_gdn_prefill_kkt_rdna2.py#L32-L39
[^f-a01f-chain-test]: `tests/kernels/test_gdn_prefill_rdna2.py` L39-L45 (`@pytest.mark.skip`, chain calls `gdn_prefill_kkt_rdna2`), dest at a01f2637. https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/tests/kernels/test_gdn_prefill_rdna2.py#L39-L45
[^f-a01f-port-notes]: `docs/rdna2/v0.31.0-port-notes.md` L469-L476 (kkt hang pre-existing on 0.28; run in isolation; concurrent hang before host crash) and L540-L553 (failure table; opt-in `VLLM_GDN_HIP_PREFILL=1`, serving uses Triton FLA), dest at a01f2637. https://github.com/opengfx1030/vllm-rdna/blob/a01f26374e4ce6e8b8072c6bd0ef81ebd2387e0a/docs/rdna2/v0.31.0-port-notes.md#L469-L553

[^gdnp-30d6-gate]: `_gdn_prefill_dispatch_available()` reads `VLLM_GDN_HIP_PREFILL` with default `"1"` (`qwen_gdn_linear_attn.py` L300-L308); `tools/rdna/recipes/flashnext.env` L43 sets `VLLM_GDN_HIP_PREFILL=1`; dest at 30d6e82dcd6e649d0421c2c20fb6813454efbdb1. https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L300-L308 ; https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/tools/rdna/recipes/flashnext.env#L43
[^gdnp-30d6-dh]: `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` L46-L47 (BV 32, 256 thr), L67-L74 (`waves_per_eu(4, 8)` + comment), L100-L102 (37120 B LDS stage), L208-L214 (fused loop, VGPR comment), L222-L223 (`unroll 2`); `gdn_prefill_prep_rdna2.cu` L133, `gdn_prefill_solve_wy_rdna2.cu` L151-L152, `gdn_decode_rdna2.cu` L53-L54 and L323-L324; dest at 30d6e82dcd6e649d0421c2c20fb6813454efbdb1. https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L46-L223 ; https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_prep_rdna2.cu#L133 ; https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_solve_wy_rdna2.cu#L151-L152 ; https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_decode_rdna2.cu#L53-L54
[^gdnp-30d6-kkt]: `csrc/rocm/gdn_prefill_kkt_rdna2.cu` L16-L36 (parity rule, 0.07 abs failure of the old fp32 form, `v_dot2c_f32_f16`), L50-L56 (`KKT_KP`), L78 (inline asm), L82-L83 (`waves_per_eu(2, 4)`), L167 (`unroll 8`); introduced by commit 34cc3c21 in the a01f2637...30d6e82d range; dest at 30d6e82dcd6e649d0421c2c20fb6813454efbdb1. https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_kkt_rdna2.cu#L16-L83
[^gdnp-30d6-o]: `csrc/rocm/gdn_prefill_o_rdna2.cu` L53-L56 (BV 64, 256 thr), L69-L95 (padded strides, LDS byte constants, `s_bA` reuse rule), L213-L214 (`waves_per_eu(2, 4)`); dest at 30d6e82dcd6e649d0421c2c20fb6813454efbdb1. https://github.com/opengfx1030/vllm-rdna/blob/30d6e82dcd6e649d0421c2c20fb6813454efbdb1/csrc/rocm/gdn_prefill_o_rdna2.cu#L53-L214
[^gdnp-8015-st]: `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` L61-L77 (state dtype conversions), L95-L97 (`template <typename ST>`, `__launch_bounds__`, `waves_per_eu(4, 8)`), L164 (`h0` load), L328 (final-state store), L396-L423 (dtype checks), L442-L473 (`kSmem`, dtype dispatch, launch check); landed by commit 8303cd26 via PR #140; dest at 8015ea485b7f6c0298d8f98ce6e824ce1c444c45. https://github.com/opengfx1030/vllm-rdna/blob/8015ea485b7f6c0298d8f98ce6e824ce1c444c45/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L61-L473 ; https://github.com/opengfx1030/vllm-rdna/compare/005db0325d5bfdff3fc7f8a7843893a48158f5bd...8015ea485b7f6c0298d8f98ce6e824ce1c444c45
[^gdnp-b740]: Compare [`8015ea48...b7402893`](https://github.com/opengfx1030/vllm-rdna/compare/8015ea485b7f6c0298d8f98ce6e824ce1c444c45...b74028935393d1e21f73f80f65f506c9ea4639af): the `csrc/` files changed are `moe_accum_rdna2.cuh`, `moe_q_gemm_rdna2.cu`, `mono_gdn_rdna2.cu`, `mono_k2_rdna2.cu`, `ops.h`, `q_gemm_rdna2*.{cu,cuh}`, `qsa_rdna2.cu`, `rdna_allreduce.cu`, `torch_bindings.cpp`, `w4a8_sdot4_rdna2.cu` and the new `rdna_expert_cache.cu` / `rdna_hint_flex_rdna2.cu`; commit [`655cde1c`](https://github.com/opengfx1030/vllm-rdna/commit/655cde1ce20838cf86f6a2f071db53cac089727b) touches `mono_gdn_rdna2.cu` only.
[^gdnp-c4a0]: opengfx1030/vllm-rdna commit [`10269034`](https://github.com/opengfx1030/vllm-rdna/commit/10269034920f6a8c9d87d08a0d30e560d38b3a43) "fix(rocm): use supported GDN dot2 encoding on gfx12"; `csrc/rocm/gdn_prefill_kkt_rdna2.cu` L78-L82 and `csrc/rocm/gdn_prefill_prep_rdna2.cu` L75-L79 @ c4a05415cbda030c784bdc91c7d32e55c287a828. https://github.com/opengfx1030/vllm-rdna/blob/c4a05415cbda030c784bdc91c7d32e55c287a828/csrc/rocm/gdn_prefill_kkt_rdna2.cu#L78-L82 ; https://github.com/opengfx1030/vllm-rdna/blob/c4a05415cbda030c784bdc91c7d32e55c287a828/csrc/rocm/gdn_prefill_prep_rdna2.cu#L75-L79

[^e1eb-gdn-c]: opengfx1030/vllm-rdna commit [`0fc943cb`](https://github.com/opengfx1030/vllm-rdna/commit/0fc943cb0faca97e25fc5c20d3496523ca47f114) "feat(rdna2): opt-in latency-hiding GDN prefill delta_h kernel variants"; tip [`e1ebb1f3`](https://github.com/opengfx1030/vllm-rdna/commit/e1ebb1f3fa6bebe8822036b12f03da6220b611a6); compare https://github.com/opengfx1030/vllm-rdna/compare/cec69c12c80d1fdcd3fd9d7938809abf056d9b52...e1ebb1f3fa6bebe8822036b12f03da6220b611a6
[^e1eb-gdn-k]: `gdn_prefill_delta_h_pipe_kernel` (launch bounds, waves_per_eu, static `__shared__` arrays, staging and h update) @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L351-L626 ; constants `GDN_K/V/BT/BV/THREADS`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L49-L53
[^e1eb-gdn-dpp]: `gdn_ksum_dpp` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L335-L349
[^e1eb-gdn-sel]: `VLLM_RDNA_GDN_DH_PIPE` selection and `GDN_PREFILL_PIPE` launch @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L745-L790
[^e1eb-gdn-tune]: `VLLM_RDNA_GDN_DH_PIPE` row in `docs/rdna2/tuning.md` @ `e1ebb1f3`: https://github.com/opengfx1030/vllm-rdna/blob/e1ebb1f3fa6bebe8822036b12f03da6220b611a6/docs/rdna2/tuning.md#L414
[^e7g-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`](https://github.com/opengfx1030/vllm-rdna/commit/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5) (#269), committed 2026-12-07 02:07 Europe/Paris; GDN prefill changes in [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d) (#267) and `e7dce791` (#269); range [`315fcb70...e7dce791`](https://github.com/opengfx1030/vllm-rdna/compare/315fcb7045283f8be0ee1697e64d4ca18f971042...e7dce791392f0280da06e3c1f9bb46c7ea4b84f5).
[^e7g-box]: Box device-only compile, clang 17.0.6, of the five `gdn_prefill_*_rdna2.cu` files and `mono_gdn_rdna2.cu` at `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5` and `315fcb7045283f8be0ee1697e64d4ca18f971042` (plus `gdn_prefill_o_rdna2.cu` at `12e29405`), `-Rpass-analysis=kernel-resource-usage`; full harness in [gemm-moe/w8a8-w8a16-w4a8-gemm.md](../gemm-moe/w8a8-w8a16-w4a8-gemm.md#sources) (`e7-box`). Dynamic LDS is from the host `kSmem` / `GDN_LDS_TOTAL_BYTES` expressions.
[^e7g-dh]: `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [`gdn_ksum_dpp` L365-L375](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L365-L375), [packed L98-L100](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L98-L100), [pipe L406-L408](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L406-L408), [pipe32 L688-L695](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L688-L695), constants [L49-L53](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L49-L53).
[^e7g-sel]: `VLLM_RDNA_GDN_DH_PIPE` read, alignment fallback and variant → template map @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [L1062-L1130](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L1062-L1130) (`int variant = 6` L1075), in-place launcher [L1229-L1290](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L1229-L1290) (`int variant = 6` L1233). At `315fcb70`, `int variant = 0` (L756); at `12e29405`, `int variant = 1` (L757).
[^e7g-o]: `csrc/rocm/gdn_prefill_o_rdna2.cu` @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: [kernel L271-L272](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_o_rdna2.cu#L271-L272), [LDS layout L90-L100](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_o_rdna2.cu#L90-L100), [dynamic launch L643-L660](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_o_rdna2.cu#L643-L660) ("GDN_LDS_TOTAL_BYTES (25600)"); at `315fcb70` the same comment reads "GDN_LDS_TOTAL_BYTES (61696)" ([L630](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/gdn_prefill_o_rdna2.cu#L630)). Other kernels: [solve_wy L151 / fused L492](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_solve_wy_rdna2.cu#L151-L152), [kkt L51, L81-L82](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_kkt_rdna2.cu#L81-L82), [prep L137 / conv_prep L386](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/csrc/rocm/gdn_prefill_prep_rdna2.cu#L386).
[^e7g-pr267]: Commit message of [`12e29405fa256ea4ee0d4d68ae56c86e922ec20d`](https://github.com/opengfx1030/vllm-rdna/commit/12e29405fa256ea4ee0d4d68ae56c86e922ec20d) (#267), W6: "gdn_prefill_o_rdna2 (K=64 LDS tiling to 25.6 KiB for 2 WG/CU, 125 VGPR, lower-tri Dot 3, …)"; "gdn_prefill_solve_wy_rdna2 (96 VGPR, block-lower-tri Phase 2, …)"; kkt "160 threads (5 warps) mapped strictly to the 136 lower-triangular + diagonal 4x4 tiles". The message does not name the compiler.
[^e7g-py]: [vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py) @ `e7dce791392f0280da06e3c1f9bb46c7ea4b84f5`: fused kkt+solve_wy [L417-L420](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L417-L420), in-place delta_h [L432-L439](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L432-L439), `VLLM_GDN_HIP_PREFILL` [L484](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L484), gated norm quant [L2133-L2141](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L2133-L2141), conv_prep [L3119-L3130](https://github.com/opengfx1030/vllm-rdna/blob/e7dce791392f0280da06e3c1f9bb46c7ea4b84f5/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L3119-L3130).
