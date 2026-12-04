---
title: "INT8 KV cache on gfx1030 — silicon / HIP contract"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/8f2583d2c6e49664c59c490d9843f6265f79b90a
  - https://github.com/opengfx1030/vllm-rdna/commit/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a
  - https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/vllm/v1/attention/backends/rdna_attn.py
  - https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/vllm/envs.py
  - https://github.com/BlivionIaG/vllm/commit/83de31cf8c55ac2e63f538c2d08dd8f1668a52bb
  - https://github.com/BlivionIaG/vllm/blob/83de31cf8c55ac2e63f538c2d08dd8f1668a52bb/csrc/rocm/layernorm.cu
  - https://github.com/BlivionIaG/vllm/commit/3baecdb516cb969a9ae5a24eadf345dde7b54724
  - https://github.com/BlivionIaG/vllm/blob/4cc1fe59710171585d63ba76522891305ff22423/csrc/rocm/fa_rdna2.cu
  - https://github.com/BlivionIaG/vllm/commit/4cc1fe59710171585d63ba76522891305ff22423
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/vllm-project/vllm/pull/36893
  - https://github.com/vllm-project/vllm/pull/41954
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/pull/238
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_kv_layout_common.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/envs.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/tools/rdna/recipes/flashnext-tp4-w8a8-rust.env
  - https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/pull/256
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_kv_layout_common.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/f860168a8418fb6054deb66e6e1b35cc99597005/csrc/rocm/int8_fp16_kv_cache.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/rdna2_scratch.cuh
  - https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042
  - https://github.com/opengfx1030/vllm-rdna/compare/32d4cd8589dc655794d33ea8959e54f16069f123...315fcb7045283f8be0ee1697e64d4ca18f971042
  - https://github.com/opengfx1030/vllm-rdna/pull/257
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/int8_fp16_kv_cache.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_common.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_legacy.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/torch_bindings.cpp
---
# INT8 KV cache on gfx1030 — silicon / HIP contract

## Update at dest `rdna_extras` @ `315fcb70`: INT8-KV prefill unchanged, helpers and combine moved, #257 (checked 2026-12-04)

Dest moved `32d4cd85` → `315fcb70`.[^t57-tip] **No silicon change in `int8_prefill_paged_varlen_gqa_kernel`.** `int8_fp16_kv_cache.cu` is +13 / −106: its private mask, KV-walk-clip and decode-token helpers and its own combine kernel are replaced by the shared `fa_masked`, `fa_clip_kv_walk`, `fa_decode_token_seq`, `MAX_SPLITS` and `fa_rdna2_launch_decode_combine`.[^t57-i8]

**Occupancy first.** Same attributes (`__launch_bounds__(256)`, `amdgpu_waves_per_eu(1, 6)`), same static LDS, same box register state as at `32d4cd85`:[^t57-i8][^t57-box]

| Instantiation | Static LDS | VGPR / spills / scratch (box clang 17, now = at `32d4cd85`) | waves/SIMD | WG/WGP |
|---|---|---|---|---|
| `<128, 4/2/1, 16/32/64>` | 31,232 B | 139, 0 spills, 144 B | 7 | **3** (VGPR ⌊4·7/8⌋ = 3, LDS ⌊131,072 / 31,232⌋ = 4) |
| `<256, 4/2/1, 8/16/32>` | 41,472 B | 110, 0 spills, 144 B | 9 (alignTo 112; clang's `Occupancy` remark prints 6) | **3** (VGPR ⌊4·9/8⌋ = 4, LDS ⌊131,072 / 41,472⌋ = 3) |

WG/WGP = min(⌊4 · waves/SIMD / 8⌋, ⌊131,072 / LDS⌋), arithmetic. Static ISA counts are identical to `32d4cd85`: `v_dot4_i32_i8` 192 (D = 128) / 96 (D = 256) per instantiation, `row_xmask` 80 / 40, `quad_perm` 32 / 16, `ds_bpermute` 10, `ds_read_b128` 28 / 18, 0 `v_dot2`; so QK and PV are still `sdot4`, and the "`sdot4` PV is real" verdict below stands.[^t57-box] New line numbers: kernel header L566-L571, QK `sdot4` L896-L913, PV `sdot4` strips L1027-L1095, launcher L1097-L1111 (all about 89 lines earlier than at `32d4cd85`).[^t57-i8]

- **Decode side.** INT8 split-K decode now stores `M_partial` as `m_i · ln 2` (with a `-INFINITY` guard), so the shared natural-log `fa_decode_combine_kernel` serves INT8 as well; decode box state (first recorded now): D = 128 133 VGPR / LDS 5,544 B, D = 256 155 VGPR / 5,704 B, 0 spills, 0 scratch.[^t57-i8-m][^t57-box]
- **Gates.** No INT8-specific env or dispatch change: the packed INT4 / INT8 paths still pass `max_split_decode_rows=None` to the shared decode/prefill splitter; INT4 gets a `use_rht` kwarg from `RdnaAttnConfig`.[^t57-py]
- **Paths.** Line references in the `32d4cd85` section below are at `32d4cd85` (SHA-pinned). The legacy per-token INT8 reader (`IS_INT8` decode template) no longer exists in the dest tree; the per-token INT8 writer lives in `fa_rdna2_legacy.cu` and is described there as test-only.[^t57-leg][^t57-reg]

## Update at dest `rdna_extras` @ `32d4cd85`: INT8-KV prefill rewrite, `sdot4` PV, #256 (checked 2026-12-04)

Dest moved `f860168a` → `32d4cd85`.[^t32-tip] **Silicon changed** in `int8_prefill_paged_varlen_gqa_kernel` (RDNA_ATTN, `--kv-cache-dtype int8_fp16_block`, still opt-in). The record format and `make_layout` are unchanged.[^t32-i8-k][^t32-h8]

**Occupancy first.** Attributes moved from `__launch_bounds__(256, 1)` to `__launch_bounds__(256)` + `amdgpu_waves_per_eu(1, 6)`. Static LDS is itemized from the `__shared__` arrays and matches both compilers. Waves/SIMD from the [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md) ladder; WG/WGP = min(VGPR term, ⌊131,072 / LDS⌋); arithmetic.[^t32-i8-k]

| Instantiation (host pick) | Rows / CTA, BC | Static LDS | VGPR: PR (ROCm 7.14) · box (clang 17) | waves/SIMD | WG/WGP |
|---|---|---|---|---|---|
| `<128, 4/2/1, 16/32/64>` | 64, 32 | **31,232 B** = `sQ_i8` 8,192 + `sQ_scale`/`sQ_fsum` 2×1,024 + `sK_i8` 32×144 = 4,608 + `sV_pack` 8×128×4 = 4,096 + K/V scale/zero 4×512 + `sW_pack` 16×4×4×8×4 = 8,192 + `sW_scale`/`sW_bias` 2×1,024 | 126, 0 spills, **144 B scratch** · 139, 0 spills, 144 B scratch | 8 · 7 | **4** (VGPR 4, LDS 4) · **3** (VGPR) |
| `<256, 4/2/1, 8/16/32>` | 32, 32 | **41,472 B** = 8,192 + 2×1,024 + `sK_i8` 32×272 = 8,704 + `sV_pack` 8×256×4 = 8,192 + 4×1,024 + `sW_pack` 16×2×8×8×4 = 8,192 + 2×1,024 | 133, 0 spills, 0 scratch · 110, 0 spills, 144 B scratch | 7 · 9 | **3** (LDS 3; VGPR 3 · 4) |

Sources: PR body[^t32-pr] and the box compile.[^t32-box] The source comment says "~31.2 KB (2 CTAs/WGP)" and "~41.5 KB (1 CTA/WGP)"; the bytes are right, the CTA counts are not what WGP-mode LDS allows (4 and 3).[^t32-i8-k]

- **Scratch without spills.** 144 B/lane of private memory with 0 register spills shows up on both compilers at D = 128 (box: 96 `buffer_store`/112 `buffer_load` on the private segment). The likely cause is the `#pragma nounroll` j4 strip loop indexing `o_acc[ri][j4 + …]` with a runtime index, which forces `o_acc` to memory. That is a reading of the source, not confirmed in the dest ISA. **Now:** check the 7.14 `.s` for `buffer_*` with the private-segment SGPRs in the PV loop.[^t32-i8-pv][^t32-pr][^t32-box]
- **Before, historical at `f860168a`:** `(256, 1)`, BC = 16, 16 rows, 9,728 B / 17,408 B static LDS (the `b473bbad` row below), box compile 128 / 175–176 VGPR, 0 spills. PR #256's "before" column says 26,368 / 29,440 B LDS and 209 / 256 VGPR; the LDS figures do not match the arrays at that SHA.[^t32-i8-old][^t32-pr][^t32-box]

**DOT builtins: `sdot4` PV is real here.** QK: per 32-channel group, 8 `sdot4` per key against 16-B K loads, two keys per lane (`kg`, `kg + 16`) reused across RPT rows.[^t32-i8-qk] PV: the softmax weights never become FP16. For each row and V group the kernel forms `w = p · v_scale`, takes the row-group max with DPP `row_xmask`, requantizes w to **unsigned 7-bit [0, 127]** with scale `w_max / 127`, folds the V zero point into a separate `b_sum`, packs four lanes' bytes into one int8×4 word with DPP `quad_perm` (`pack_u8x4_from_lanes`), and writes it to `sW_pack` in LDS. PV is then `sdot4(w_packed, V_packed)` over `sV_pack`, a 4×4-byte transpose of V (4 keys per dword), in 4-channel strips.[^t32-i8-p][^t32-i8-pv][^t32-i8-load][^t32-h8] Worst-case accumulator is 32 keys × 127 × 127, inside int32 (arithmetic). Box ISA, static: 192 (D = 128) / 96 (D = 256) `v_dot4_i32_i8`, 0 `v_dot2_f32_f16`, 32 / 16 `quad_perm`, 0 `s_setprio`.[^t32-box]
- So "no `sP` LDS" in the header is true only by name: P goes through LDS as packed bytes in `sW_pack` (8,192 B), not as fp32.
- P is now 7-bit per (row, group). That is a numerics change from the fp32 `fmaf` PV at `f860168a`; the PR reports unit tests passing but no INT8-KV end-to-end quality row.[^t32-pr][^t32-i8-old]
- *Correction to the `b473bbad` section below:* "PV is fp32 FMA … `sdot4` is used for QK only" is **historical at `f860168a`**.

**Tile and pipeline.** BC = 32, 256 threads as 16 row groups of 16 lanes (RPT = 4 / 2 rows × RDS = 8 / 16 channels per lane), K rows padded to D + 16 B. Single-buffered: one tile of K, V and metadata per iteration with 3 barriers per tile, no double buffering, no ping-pong, no `s_setprio`. Same RAST_Q = 4 CTA swizzle and reverse-causal order as the FP16 kernel ([fa-gqa.md](../../silicon/attention/fa-gqa.md)); the launcher still hard-codes `causal = 1`.[^t32-i8-k][^t32-i8-load][^t32-i8-host]

**LDS banks** (64 × 4 B; arithmetic). K rows of 36 / 68 dwords make the 16-lane `ds_read_b128` of rows `kg` conflict-free. `sV_pack[KV4][D]` is unpadded and lane `kg` reads at dword `kg · RDS`: a stride of 8 dwords (D = 128) gives a **2-way** conflict and 16 dwords (D = 256) a **4-way** conflict on the PV `ds_read_b128`. Padding `sV_pack` rows or XOR-swizzling the column is a **Later** Take.[^t32-i8-pv]

**Layout helper delta** (`int8_kv_layout_common.cuh`, +33 lines). New `int8_row_xor<M>` (DPP `row_xmask`, ctrl `0x160 + M`), `int8_row_share_i32<N>` (`row_share`, `0x150 + N`; imported but not called, 0 `row_share` in the box ISA) and `pack_u8x4_from_lanes` (four DPP `quad_perm` broadcasts, `0x00/0x55/0xAA/0xFF`, masked to bytes). `sdot4` itself is unchanged: `__builtin_amdgcn_sdot4(a, b, c, false)` on gfx1030/1031/1032, a scalar fallback elsewhere.[^t32-h8]

**Decode side.** INT8 split-K decode now scores in base 2 (`scale · log2 e`, `exp2f`), and the combine uses `exp2f`, so the partial M values are in log2 units inside this file. Decode O/M/L partials moved from `torch::empty` per call to grow-only `Rdna2PersistBuf` statics.[^t32-i8-dec] Grid, threads and LDS of the decode kernels are unchanged.

**Gates.** No env change. The kernel runs only for an `int8_fp16_block` KV cache with causal attention, prefill rows (`decode=False`); host picks HEADS_PER_CTA = 4 / 2 / 1 on G % 4 / G % 2.[^t32-py][^t32-i8-host]

## Update at dest `rdna_extras` @ `b473bbad`: new `int8_fp16_block` cache, `sdot4` QK, #238 (checked 2026-11-30)

Dest moved `53f15741` → `b473bbad`.[^b47-tip] PR #238 adds a new KV cache dtype, `int8_fp16_block`, alongside the older `reshape_and_cache_int8_rdna2` / fused `fa_rdna2` int8 path described below, which is still in `fa_rdna2.cu`. It is **opt-in**: only `--kv-cache-dtype int8_fp16_block` selects it. The `flashnext-tp4-w8a8-rust` recipe (#239) passes that flag.[^b47-pr238][^b47-cfg][^b47-recipe]

**Record.** `[D int8 | D/32 uint32 half2(scale, zero)]` = 144 B (D = 128) or 288 B (D = 256). Each 32-channel group is quantized asymmetrically: `zero = (min + max) / 2`, `scale = max((max − min) / 254, 1e-6)`, `q = clamp(rint((x − zero) / scale), −127, 127)`. The writer takes the group min/max with Wave32 `__shfl_xor` and stores packed u32 from lanes 0–7, plus one meta word from lane 0.[^b47-hdr8][^b47-wq]

**Two readers, two ISAs.**
- **RDNA_ATTN (`int8_fp16_kv_cache.cu`).** Q is quantized per 32 channels (symmetric, absmax / 127) and keeps an fp32 group sum. QK per group is `q_scale · k_scale · sdot4(q, k) + k_zero · ΣQ_g`, using four `__builtin_amdgcn_sdot4` per 16-byte K load. PV is fp32 FMA on int8 → float, scaled by the V scale, with the V zero folded into a separate bias accumulator. So `sdot4` is used for QK only *(historical at `f860168a`: PV is `sdot4` from `32d4cd85`, see above)*.[^b47-hdr8][^b47-qq][^b47-dec-qk][^b47-dec-pv]
- **Qwen4Exp QSA (`qsa_rdna2.cu`, `IS_INT8`).** `VLLM_RDNA_QSA_DECODE_MODE=auto` (default) picks the packed-int8 QSA decode only for an `int8_fp16_block` cache, and only with `VLLM_RDNA_QSA_HIP` (default 1) on gfx10x. That kernel dequantizes int8 → half (`int8_eight_from_rows` / `int8_half_from_rows`) into the same FP16 tile and uses **`fdot2`, not `sdot4`**. *Correction to the 2026-11-30 room note, which said "#238's int8 KV decode uses sdot4": that holds for the RDNA_ATTN kernels, not for the QSA layers.*[^b47-envqsa][^b47-qsa8][^b47-qsa-dot]

**Occupancy first.** VGPR counts are the PR #238 author's ROCm 7.14.0 figures; the LDS bytes are itemized from the `__shared__` arrays, and they match the PR. The ladder is the one in [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md), with WG/WGP = min(VGPR term, 131,072 B / LDS). The last two columns are arithmetic.[^b47-pr238]

| Kernel | Block | `__launch_bounds__` / `waves_per_eu` | Static LDS | VGPR → waves/SIMD | WG/WGP |
|---|---|---|---|---|---|
| `int8_decode_paged_splitk_kernel<128>` | 128 (4 waves) | `(128)` / `(4, 8)` | 5,544 B: `sQ_i8` 128 + `sQ_scale` 16 + `sQ_fsum` 16 + `sScore` 128 + `sP` 128 + `s_data` 512 + `s_scales` 512 + `sReduce` 8 × 128 × 4 = 4,096 + 8 | 94 → 96 → 10 | **10** (VGPR; LDS 23) |
| `int8_decode_paged_splitk_kernel<256>` | 128 | `(128)` / `(4, 8)` | 5,704 B (`sQ_i8` 256, 8 groups, `sReduce` 4 × 256 × 4) | 116 → 128 → 8 | **8** (VGPR; LDS 22) |
| `int8_decode_combine_kernel` | D (128 / 256) | `(256)` | 196 B declared (`sM`, `sL`, `sWg[17]`); PR reports 208 B | 13 → 16 → 16 (cap) | not bound |
| `int8_prefill_paged_varlen_gqa_kernel<128, {2,1}, {8,16}>` | 256 (8) | `(256, 1)` | 9,728 B: `sQ_i8` 2,048 + Q scale/fsum 512 + `sK_i8`/`sV_i8` 2 × 16 × 144 + K/V scale/zero 4 × 256 + `sP` 1,024 + `s_data`/`s_scales` 512 | PR range 122–165 (not split per instantiation) | 4 at 122 (128 → 8) … 2 at 165 (176 → 5); LDS 13 |
| `…_gqa_kernel<256, …>` | 256 | `(256, 1)` | 17,408 B (`sK_i8`/`sV_i8` 2 × 16 × 272) | same range | 2–4 (VGPR); LDS 7 |
| `write_int8_fp16_block_kernel` | 128 | `(128)` | 0 | 27 → 32 → 16 | not bound |
| `write_int8_fp16_prefill_kernel<128/256, 128>` | 128 | `(Threads)` | 0 | 43 / 36 → 48 → 16 (cap) | not bound |

- **Decode tile.** BC = 32 keys per step. QK uses D/16 lanes per key (8 or 16), so 16 or 8 keys go per pass. PV uses D/8 lanes per key, giving 8 or 4 key groups, with a 4-key batch and an `sReduce` fold. `s_data` / `s_scales` are double-buffered per-key record offsets. The grid is (tokens, Hq, splits ≤ 16), and a combine kernel follows.[^b47-dec][^b47-host]
- **Prefill tile** *(historical at `f860168a`; see the `32d4cd85` section)*. ROWS = HEADS × BR = 16 query rows × BC = 16 keys = 256 threads. K/V rows are padded to D + 16 B. Each thread holds RDS = D/16 = 8 or 16 channels of one group in PV. The host picks `<D, 2, 8>` when the GQA group count is even, else `<D, 1, 16>`.[^b47-pre][^b47-host]
- **`waves_per_eu(4, 8)`.** The minimum of 4 waves only bounds VGPR at 256. The maximum of 8 tells the compiler it need not squeeze below the 8-wave budget (128). The two decode instantiations land at 94 and 116, and D = 256 sits 12 VGPR under the 128 → 7-wave cliff (arithmetic, [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md)).
- **Build.** `int8_fp16_kv_cache.cu` is on the gfx1030 list and the per-file `-O3` list.[^b47-cmake8]
- **Missing count.** PR #238's ISA table has no row for the QSA `IS_INT8` instantiation, which is the one QSA `auto` picks for this cache. It has no 7.14 VGPR or spill count.[^b47-pr238]

*Historical:* the `1dc3bac4` "Current state" section below (RDNA_ATTN accepts auto / float16 KV only) and the README's "kernels built, not wired" row describe the older int8 path. They do not cover `int8_fp16_block`.

## Current state at dest `rdna_extras` @ `1dc3bac4` (checked 2026-10-11)

| Item | State |
|---|---|
| Kernels | Built: the decode template `<KV_T, IS_FP8, IS_INT8>` (128 and 256), `fa_prefill_paged_varlen_splitk_kernel_int8_{128,256}` (`__launch_bounds__(N, 1)`) and the writer `reshape_and_cache_int8_rdna2`.[^kv-tip-fa][^kv-tip-bind] |
| Wiring | **Not wired.** The binding comment says: "Not wired up yet: RDNA_ATTN still rejects quantized KV caches, and fa_rdna2_decode_paged_int8 is not registered." No Python caller of `reshape_and_cache_int8_rdna2` was found.[^kv-tip-bind] |
| Accepted KV dtypes | `RdnaAttentionBackend.supported_kv_cache_dtypes = ["auto", "float16"]`. The FA fast path returns False for any quantized KV mode.[^kv-tip-backend] |

## extras lock 2026-09-03 — `opengfx1030/vllm-rdna` `rdna_extras` @ `ea78104d`

Dest tip moved `8f2583d2` → `ea78104d` (23 commits). HIP silicon that landed for KV-INT8 / FA:[^c-8f2583d2][^c-ea78104d]

| Piece | What shipped | Silicon note |
|---|---|---|
| Decode `fa_decode_paged_splitk_kernel{,_256}` | Template `<KV_T, IS_FP8, IS_INT8>`. INT8 path loads i8, `cvt * k_scale_per_tok[n,h]` / `v_scale_per_tok` into the **same** fp16 LDS tile, then existing `fdot2` QK. | Occupancy attr stays `__launch_bounds__(128\|256)` + `amdgpu_waves_per_eu(4, 8)`. **Not** the old scalar `__hmul` pth stub. [^f-ea78104d-fa-rdna2-cu] |
| Prefill INT8 | New `fa_prefill_paged_varlen_splitk_kernel_int8_{128,256}`. Tile dequant into LDS (~32.7 KB vs ~48 KB fp16); still `__launch_bounds__(N, 1)`. | Prefill occupancy leftover **unchanged**. Do not retip FA pin closed. [^f-ea78104d-fa-rdna2-cu] |
| Writer | `reshape_and_cache_int8_rdna2` — `__launch_bounds__(HEAD_DIM, 4)`. Cache layout `[2, blocks, H_kv, D+4, block_size]` with scale as 4 LE bytes at offset D per slot. | One CTA/(token,head). Absmax → `scale = max(absmax/127, 1e-6)`. [^f-ea78104d-fa-rdna2-cu] |
| Wiring *(historical claim at `ea78104d`; at `1dc3bac4`, INT8 KV is **not** wired, see the current-state table)* | `torch_bindings` + `vllm/v1/attention/backends/rdna_attn.py` (`VLLM_USE_RDNA2_FA=1`). Platform gate: head_size ∈ {128,256}, `block_size >= 1`. | Python dispatch only; ISA is `fa_rdna2.cu`. [^f-ea78104d-rdna-attn-py][^f-ea78104d-fa-rdna2-cu][^f-ea78104d-envs-py] |

Leave this hour: EXL3 Python mul1-fold / debug fprintf, GDN ssm zeroing, `VLLM_FORCE_CUSTOM_ALL_REDUCE` (AR fabric, already Leave / ticket-27). Do not copy tok/s. Occupancy still first (FA prefill `(N,1)` / LDS 1 WG per 64 KB).[^f-ea78104d-envs-py]

CMake gfx1030 list: unchanged for FA/INT8 objects. Only add was `layernorm.cu` on the EXL3-unconditional list (AOT RMSNorm already locked @ `83de31cf` on the old overlay).[^c-83de31cf][^f-83de31cf-layernorm-cu]

---

Engine dispatch and quant mode: [engine/kv-cache/kv-int8.md](../../engine/kv-cache/kv-int8.md). This page is the ISA and the `fa_rdna2` load path. curvedinf/int8-vllm (gfx908 AITER): [silicon/external-projects/curvedinf-int8-vllm.md](../../silicon/external-projects/curvedinf-int8-vllm.md) — Take the PTH mode, Leave their UA kernel.[^f-ea78104d-fa-rdna2-cu]

**Win is bandwidth, not FLOPS.** Decode gather is GDDR6-bound. INT8 KV is ½ the bytes vs fp16. An unfused “dequant the whole cache to fp16, then attend” kernel throws that away.[^c-ea78104d]

Q stays **fp16**. QK/PV stay **`fdot2`**. This is not Sage (`sdot4` on INT8 Q).[^c-ea78104d]

## Live on `rdna2_extras` @ `4cc1fe59` (2026-08-21)

Cherry-port of `3baecdb516`. **Not the contract.** Occupancy still first.[^c-3baecdb5]

| Path | What shipped | Silicon |
|---|---|---|
| INT8 decode `fa_decode_paged_splitk_kernel_int8_pth` | Scalar `__hmul` QK/PV, `q_reg[D]` + `o_acc[D]` in VGPR, **smem 0**, launch 64/128 threads that **all run the full D loop** (`t` unused except empty/write). `blockIdx.z` unused — `kv_splits=8` repeats the whole sweep. Scale is `k_scale[token_idx, h_kv]` (query token), not per cached slot. | No `fdot2`. Comment “no native int8 dot” is **wrong** (`sdot4` exists; we still do not want it on KV). Spill / 64× redundant. [^f-4cc1fe59-fa-rdna2-cu] |
| INT8 prefill | Python: whole cache `.to(fp32)*scale.to(fp16)` then fp16 prefill | Unfused. Throws the bandwidth win. [^c-4cc1fe59][^f-4cc1fe59-fa-rdna2-cu] |
| FP8 decode/prefill | Template on existing tiles: software `e4m3→half`, LDS stays fp16, **`fdot2`**, still `__launch_bounds__(128/256, 1)` | Closest to the contract. No FP8 unit — software unpack is fine. Occupancy trap **inherited**. [^c-4cc1fe59][^f-4cc1fe59-fa-rdna2-cu] |

Do **not** retip occupancy closed. Next INT8 work is: delete the pth stub, fuse i8 load into the occupancy-fixed fp16 tiles (same as FP8 template), per-(block,slot,head) scale. Prefill: tile dequant in LDS, not a Python materialize.[^c-4cc1fe59][^f-4cc1fe59-fa-rdna2-cu]

## Native ops

| Step | Instruction | HIP [^f-ea78104d-fa-rdna2-cu][^isa] |
|---|---|---|
| Load packed K/V | `global_load` / `buffer_load` as `int` / `char4` | dword loads, `D % 4 == 0` (128/256) [^f-ea78104d-fa-rdna2-cu][^isa] |
| i8 → f32 | `v_cvt_f32_i32` after sext | or `v_cvt_f16_i16` then promote [^f-ea78104d-fa-rdna2-cu][^isa] |
| × scale | `v_mul_f32` | one fp32 scale per **cached** (token, head), K and V separate [^f-ea78104d-fa-rdna2-cu][^isa] |
| QK / PV | `V_DOT2_F32_F16` | `__builtin_amdgcn_fdot2` — same as today’s `fa_rdna2` [^f-ea78104d-fa-rdna2-cu][^isa] |

Do **not**: `sdot4` on KV (Q is fp16), a K$ scale LUT, scalar `__hmul` over D, Python dequant of the whole cache.[^f-ea78104d-fa-rdna2-cu][^isa]

## Writer — `reshape_and_cache_int8_rdna2`

Per new token / head, in HIP (not Triton):[^f-ea78104d-fa-rdna2-cu][^f-ea78104d-fa-rdna2-cu][^isa]

```
absmax = max(|x|) over D
scale  = max(absmax / 127, 1e-6)          // fp32 → k_scale_cache[block, slot, head]
q      = rint(clamp(x / scale, -127, 127)) // store int8 in the paged slot
```

Symmetric signed i8. No AZP. Same block table as fp16. Scales are auxiliary buffers.[^f-ea78104d-fa-rdna2-cu][^f-ea78104d-fa-rdna2-cu][^isa]

Pack store as `int` (4×i8) so the reader can `ds`/`global` dword. Sequential `int` along D, wave32, 64 banks: conflict-free.[^isa]

## Reader — fused into `fa_rdna2`

Same Br/Bc/D tiles as fp16 `fa_rdna2`. Only the **load + cvt** changes. The live FP8 template is the shape to copy (not the INT8 pth stub).[^f-ea78104d-fa-rdna2-cu]

```
// per K/V element in the current tile
i8  = load packed
f   = cvt_f32_i8(i8) * scale[kv_token, head]   // VGPR, on the fly
// then existing fdot2 against Q (fp16) or P
```

- Decode: do **not** materialize a full-seq fp16 KV workspace.[^f-ea78104d-fa-rdna2-cu][^f-ea78104d-fa-rdna2-cu][^isa]
- Prefill: may stage a **tile** of dequanted K in LDS (the working set), not the sequence.[^f-ea78104d-fa-rdna2-cu][^f-ea78104d-fa-rdna2-cu][^isa]
- Scale load is one fp32 per head per **cached** token — tiny vs KV. No LDS scale table.[^f-ea78104d-fa-rdna2-cu][^f-ea78104d-fa-rdna2-cu][^isa]

Occupancy flip **blocks this**. Do not land INT8 gather on `__launch_bounds__(*, 1)` / `waves_per_eu(1,1)`.[^f-ea78104d-fa-rdna2-cu][^f-ea78104d-fa-rdna2-cu][^isa]

## Tiles (unchanged)

| Kernel | WG | Notes |
|---|---|---|
| decode D=128 | 128 | Br=1, split-K. Extra: 1× fp32 scale / head / token [^f-ea78104d-fa-rdna2-cu][^isa] |
| decode D=256 | 256 | same [^f-ea78104d-fa-rdna2-cu][^isa] |
| prefill 128/256 | 128/256 | dequant into the existing K LDS tile [^f-ea78104d-fa-rdna2-cu][^isa] |
| Occupancy | — | `amdgpu_waves_per_eu(4, 8)` after the FA ticket [^f-ea78104d-fa-rdna2-cu][^isa] |

Head-64 stays Triton until that FA2 tile exists.[^f-ea78104d-fa-rdna2-cu][^isa]

## Why not sdot4 here

Sage is **prefill Q and K both INT8**. KV-cache INT8 is **storage**. Q at decode is one row of fp16. Quantizing that Q every step to win `sdot4` is a different kernel (Sage) and does not help decode bandwidth. Keep QK on `fdot2`. The extras comment “RDNA2 has no native int8 matrix dot” is false (`v_dot4_i32_i8`); it is still the wrong op here.[^isa]

## Not their `fd_rdna2` slice

leapdragon `fd_rdna2` (GPL Triton plugin) is **not** the HIP path. It keeps packed i8 as `(TILE,64)` and fires four `tl.dot` so Triton never writes a 256-wide LDS unpack. That is a compiler dodge. HIP already has `fdot2` on `half2` — load packed, cvt+scale in **VGPR**, existing tiles. See [silicon/external-projects/leapdragon.md](../../silicon/external-projects/leapdragon.md) §4.[^f-ea78104d-fa-rdna2-cu]

Do **not**: vendor the plugin; copy the 4-way Q permute / `PAD=8` / `GQA=6` hardcode (**hits 27B 24/4; misses GQA-4 and 7B 28/4**); unpack-then-reshape to `(TILE,256)` LDS (their v0, dead).[^f-ea78104d-fa-rdna2-cu]

## Done-when (ISA dump)

- [ ] KV load is i8 / packed `int`, not fp16 and not a Python materialize[^f-ea78104d-fa-rdna2-cu][^isa]
- [ ] cvt + `v_mul_f32` by per-**slot** `k_scale` / `v_scale`, then `v_dot2_f32_f16`[^isa]
- [ ] No `v_dot4c_i32_i8` on the KV path[^isa]
- [ ] No scalar `__hmul` over D; no `q_reg[D]` / `o_acc[D]` per thread[^f-ea78104d-fa-rdna2-cu][^isa]
- [ ] Writer and reader agree on slot + scale layout
- [ ] `waves_per_eu(4, 8)` on the decode reader[^f-ea78104d-fa-rdna2-cu][^isa]
- [ ] Smoke vs fp16 KV (not bit-exact). No tok/s from this page[^f-ea78104d-fa-rdna2-cu][^isa]

## Sources

- Engine: [engine/kv-cache/kv-int8.md](../../engine/kv-cache/kv-int8.md), [engine/kv-cache/kv-quant-offload.md](../../engine/kv-cache/kv-quant-offload.md), [engine/run-recipes/leapdragon.md](../../engine/run-recipes/leapdragon.md)
- Live FA: `csrc/rocm/fa_rdna2.cu` on **`rdna2_extras`** @ `4cc1fe59` — [silicon/attention/fa-occupancy.md](../../silicon/attention/fa-occupancy.md)
- vLLM INT8 KV: `KVQuantMode`, PRs [#36893](https://github.com/vllm-project/vllm/pull/36893), [#41954](https://github.com/vllm-project/vllm/pull/41954)
- RDNA 2 ISA 70648: `V_DOT2_F32_F16`; i8 cvt; `V_DOT4_I32_I8` exists but not for this path; no FP8 unit

[^c-8f2583d2]: opengfx1030/vllm-rdna commit [`8f2583d2`](https://github.com/opengfx1030/vllm-rdna/commit/8f2583d2c6e49664c59c490d9843f6265f79b90a) (2026-09-02) — "Revert "rdna: disable dynamo on Exl3LinearMethod.apply"".
[^c-ea78104d]: opengfx1030/vllm-rdna commit [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/commit/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a) (2026-09-03) — "fix(rocm): platform gates + MoE W8A16 parity (completes fb1687bde)".
[^f-ea78104d-fa-rdna2-cu]: opengfx1030/vllm-rdna `csrc/rocm/fa_rdna2.cu` @ [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/csrc/rocm/fa_rdna2.cu).
[^f-ea78104d-rdna-attn-py]: opengfx1030/vllm-rdna `vllm/v1/attention/backends/rdna_attn.py` @ [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/vllm/v1/attention/backends/rdna_attn.py).
[^f-ea78104d-envs-py]: opengfx1030/vllm-rdna `vllm/envs.py` @ [`ea78104d`](https://github.com/opengfx1030/vllm-rdna/blob/ea78104d5fc8cb5d8ee7a5d7e2d35d89ee90229a/vllm/envs.py).
[^c-83de31cf]: BlivionIaG/vllm commit [`83de31cf`](https://github.com/BlivionIaG/vllm/commit/83de31cf8c55ac2e63f538c2d08dd8f1668a52bb) (2026-09-01) — "fix(rocm/layernorm): close namespace braces before global-scope public entries".
[^f-83de31cf-layernorm-cu]: BlivionIaG/vllm `csrc/rocm/layernorm.cu` @ [`83de31cf`](https://github.com/BlivionIaG/vllm/blob/83de31cf8c55ac2e63f538c2d08dd8f1668a52bb/csrc/rocm/layernorm.cu).
[^c-3baecdb5]: BlivionIaG/vllm commit [`3baecdb5`](https://github.com/BlivionIaG/vllm/commit/3baecdb516cb969a9ae5a24eadf345dde7b54724) (2026-08-21) — "feat(rocm): fp8 + int8 KV cache decode and prefill for fa_rdna2".
[^f-4cc1fe59-fa-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/fa_rdna2.cu` @ [`4cc1fe59`](https://github.com/BlivionIaG/vllm/blob/4cc1fe59710171585d63ba76522891305ff22423/csrc/rocm/fa_rdna2.cu).
[^c-4cc1fe59]: BlivionIaG/vllm commit [`4cc1fe59`](https://github.com/BlivionIaG/vllm/commit/4cc1fe59710171585d63ba76522891305ff22423) (2026-08-21) — "feat(rocm): port fp8 + int8 KV cache decode and prefill from perf/rdna2_w4a16".
[^isa]: AMD, *"RDNA 2" Instruction Set Architecture Reference Guide* (doc 70648): "Feature Changes in RDNA2 Devices" dot-product list; VOP2 opcodes 2 `V_DOT2C_F32_F16` / 13 `V_DOT4C_I32_I8`; VOP3P opcodes 19–25 `V_DOT2_F32_F16` … `V_DOT8_U32_U4`; LDS "128kB memory per workgroup processor split up into 64 banks of dword-wide RAMs"; "a single workgroup may allocate up to 64kB of LDS". <https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture>
[^kv-tip-fa]: `csrc/rocm/fa_rdna2.cu` L268-L284 (template comment and `fa_decode_paged_splitk_kernel`), L534 (`_256`), L2447 / L2695 (INT8 prefill, `__launch_bounds__(128|256, 1)`), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L268-L284 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L2447 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L2695
[^kv-tip-bind]: `csrc/rocm/torch_bindings.cpp` L430-L440 (INT8 writer binding and its "Not wired up yet" comment), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/torch_bindings.cpp#L430-L440
[^kv-tip-backend]: `vllm/v1/attention/backends/rdna_attn.py` L281-L282 (`get_kv_quant_mode(...) != KVQuantMode.NONE` → False) and L583 (`supported_kv_cache_dtypes`), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/v1/attention/backends/rdna_attn.py#L281-L282 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/v1/attention/backends/rdna_attn.py#L583
[^b47-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), "fix(rdna2): align MoE routes over the global expert count under EP (#232)", committed 2026-11-30 07:50 Europe/Paris; range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits: #231, #237, #238, #239, #240, #241, #242, #244, #245, #236, #234, #233, #232). Read 2026-11-30 ~10:00 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies, whose authors built with ROCm **7.14.0** (`/opt/rocm/core-7.14`, `llvm-readobj --notes`).
[^b47-pr238]: PR [#238](https://github.com/opengfx1030/vllm-rdna/pull/238) (head `d295dd7e`, merged `32358dda` 2026-11-29 09:25 Paris); ISA table from the PR body, ROCm 7.14.0.
[^b47-cfg]: `int8_fp16_block` in the cache dtype list @ `b473bbad`: [vllm/config/cache.py:65](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/config/cache.py#L65); `KVQuantMode.INT8_FP16_BLOCK` [kv_cache_interface.py:119-120](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/v1/kv_cache_interface.py#L119-L120).
[^b47-recipe]: `EXTRA_ARGS="--kv-cache-dtype int8_fp16_block"` @ `b473bbad`: [tools/rdna/recipes/flashnext-tp4-w8a8-rust.env](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/tools/rdna/recipes/flashnext-tp4-w8a8-rust.env).
[^b47-hdr8]: Record and QK identity @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:4-15](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L4-L15); [int8_kv_layout_common.cuh:7-19](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_kv_layout_common.cuh#L7-L19); `sdot4` wrapper (`__builtin_amdgcn_sdot4` under `__gfx1030__/1031/1032`) [L51-L68](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_kv_layout_common.cuh#L51-L68).
[^b47-wq]: `quantize_int8_group` / `store_int8_group_record` @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:46-100](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L46-L100).
[^b47-qq]: `quantize_q_group` (symmetric, fp32 group sum) @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:102-117](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L102-L117).
[^b47-dec-qk]: Decode QK `sdot4` chain @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:430-445](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L430-L445); prefill [L840-L851](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L840-L851).
[^b47-dec-pv]: Decode PV fp32 FMA + zero bias @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:494-560](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L494-L560).
[^b47-envqsa]: `VLLM_RDNA_QSA_DECODE_MODE` auto/int4/int8/off @ `b473bbad`: [vllm/envs.py:397-407](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/envs.py#L397-L407); `VLLM_RDNA_QSA_HIP` default 1 [L2515](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/envs.py#L2515); `qsa_use_rdna2_int8` [qsa_rdna2.py:86-94](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/models/qwen4_exp/amd/ops/qsa_rdna2.py#L86-L94).
[^b47-qsa8]: QSA `IS_INT8` template and int8 dequant staging @ `b473bbad`: [qsa_rdna2.cu:1018-1066](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L1018-L1066), [L1260-L1305](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L1260-L1305); host op [L2300-L2328](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L2300-L2328).
[^b47-qsa-dot]: QSA QK `fdot2` on the staged FP16 tile @ `b473bbad`: [qsa_rdna2.cu:1355-1385](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L1355-L1385).
[^b47-dec]: `int8_decode_paged_splitk_kernel` (launch bounds, tile constants, `__shared__` arrays) @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:249-309](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L249-L309); combine [L582-L593](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L582-L593).
[^b47-pre]: `int8_prefill_paged_varlen_gqa_kernel` (constants, static asserts, `__shared__` arrays) @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:632-695](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L632-L695); launch [L948-L959](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L948-L959).
[^b47-host]: Host decode (grid `(nt, hq, splits)`, 128 threads) and prefill `even_group` pick @ `b473bbad`: [csrc/rocm/int8_fp16_kv_cache.cu:1178-1222](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L1178-L1222); writer launches [L1026-L1075](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int8_fp16_kv_cache.cu#L1026-L1075).
[^b47-cmake8]: [CMakeLists.txt:1790-1800](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt#L1790-L1800), [L1886-L1899](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt#L1886-L1899) @ `b473bbad`.
[^t32-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123), "[ROCm][RDNA2] Upgrade fa_rdna2 prefill: 2D register tiling, double buffering, Wave32 ping-pong, sdot4 PV, L3 swizzle (#256)", committed 2026-12-04 07:21 Europe/Paris; range [`f860168a...32d4cd85`](https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123) (1 commit: `csrc/rocm/fa_rdna2.cu` +996/−302, `csrc/rocm/int8_fp16_kv_cache.cu` +443/−189, `csrc/rocm/int8_kv_layout_common.cuh` +33, `tests/kernels/attention/test_fa_rdna2_writer_layout.py`; nothing under `vllm/`). Read 2026-12-04 ~09:50 Paris (`git fetch`, `git show` / `git diff` only).
[^t32-pr]: PR [#256](https://github.com/opengfx1030/vllm-rdna/pull/256) body (head `7e2c981993` vs base `1f74ef02f3`; `csrc/rocm/fa_rdna2.cu`, `int8_fp16_kv_cache.cu` and `int8_kv_layout_common.cuh` are identical at `1f74ef02` and `f860168a8418fb6054deb66e6e1b35cc99597005`), "Kernel-by-Kernel Before vs After" table (ROCm 7.14.0 `clang++ -Rpass-analysis=kernel-resource-usage`) and "Claims" 1–5; squash-merged as `32d4cd8589dc655794d33ea8959e54f16069f123`.
[^t32-box]: Box device-only compile, 2026-12-04 Paris: Debian `hipcc` 5.7.1 / clang 17.0.6, `hipcc --offload-arch=gfx1030 -O3 --cuda-device-only -std=c++20 -save-temps -Rpass-analysis=kernel-resource-usage`. The harness is the device part of `csrc/rocm/fa_rdna2.cu` / `csrc/rocm/int8_fp16_kv_cache.cu` at `32d4cd8589dc655794d33ea8959e54f16069f123` (and at `f860168a8418fb6054deb66e6e1b35cc99597005` for the before column) with the torch includes stubbed and explicit instantiations of every host-dispatched template; the only source edit is moving `alignas(16)` before `__shared__`, which clang 17 rejects in the original order. Not the dest compiler (ROCm 7.14.0, see toolchain/pin/README.md), so VGPR counts differ from the PR's; ISA counts are static instruction counts in the `.s`, not executed counts. Output kept on the box under `/home/box/wikiclones/work-32d4cd85/harness/`.
[^t32-i8-k]: `int8_prefill_paged_varlen_gqa_kernel` header comment, attributes, constants, swizzle, `__shared__` arrays @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:632-757](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L632-L757)
[^t32-i8-load]: K/V tile load + 4×4 int8 transpose into `sV_pack` @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:840-950](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L840-L950)
[^t32-i8-qk]: QK `sdot4` 2D tile @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:952-1012](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L952-L1012)
[^t32-i8-p]: Softmax + per-group P requantization (`w_max/127`, `pack_u8x4_from_lanes`, `sW_pack`) @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:1014-1114](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L1014-L1114)
[^t32-i8-pv]: PV via `sdot4` in 4-channel strips (`#pragma nounroll` j4 loop) and epilogue @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:1116-1187](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L1116-L1187)
[^t32-i8-host]: `int8_prefill_launch` (static LDS, causal hard-coded 1) and `fa_rdna2_paged_int8_fp16_block` dispatch @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:1189-1203](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L1189-L1203) and [1420-1480](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L1420-L1480)
[^t32-i8-dec]: INT8 split-K decode `exp2f` (`scale_log2`) and combine `exp2f(sM[s] - m_global)` @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:346](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L346), [458-493](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L458-L493), [614](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L614); decode partials via `Rdna2PersistBuf` [1424-1428](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L1424-L1428); [csrc/rocm/rdna2_scratch.cuh](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/rdna2_scratch.cuh)
[^t32-i8-old]: INT8 prefill at `f860168a8418fb6054deb66e6e1b35cc99597005`: [csrc/rocm/int8_fp16_kv_cache.cu:630-960](https://github.com/opengfx1030/vllm-rdna/blob/f860168a8418fb6054deb66e6e1b35cc99597005/csrc/rocm/int8_fp16_kv_cache.cu#L630-L960) (`__launch_bounds__(256, 1)`, BC=16, `sP[ROWS*BC]`, PV `fmaf(pv_sc, float(vq), o_acc[j] + pv_zp)`).
[^t32-h8]: `sdot4`, `int8_row_xor`, `int8_row_share_i32`, `pack_u8x4_from_lanes` @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_kv_layout_common.cuh:51-101](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_kv_layout_common.cuh#L51-L101)
[^t32-py]: `vllm/v1/attention/backends/rdna_attn.py` @ `32d4cd8589dc655794d33ea8959e54f16069f123` (unchanged in this window): `VLLM_USE_RDNA2_FA` default `"1"` [L96](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L96), `VLLM_FA_RDNA2_GQA_MODE` default `subgroup` [L99-100](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L99-L100), quantized-KV prefill/decode call [L590-640](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L590-L640), `_forward_prefill_kernels` GQA gate and comment [L849-886](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L849-L886), unfused opt-in [L79-82](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L79-L82)
[^t57-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`315fcb7045283f8be0ee1697e64d4ca18f971042`](https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042), "[ROCm][FA-RDNA2] Split TUs, KVStorageTraits policy, and frozen RdnaAttnConfig (#257)", committed 2026-12-04 12:39 Europe/Paris (git); one commit on top of [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/CMakeLists.txt); range [`32d4cd85...315fcb70`](https://github.com/opengfx1030/vllm-rdna/compare/32d4cd8589dc655794d33ea8959e54f16069f123...315fcb7045283f8be0ee1697e64d4ca18f971042). Read 2026-12-04 ~13:05 Paris (`git fetch`). 18 files: `csrc/rocm/fa_rdna2.cu` removed (−6,298), `fa_rdna2_{cache,decode,int4,legacy,prefill}.cu`, `fa_rdna2_{common,kv_traits,prefill_gqa}.cuh` added, `int8_fp16_kv_cache.cu`, `ops.h`, `CMakeLists.txt`, `vllm/envs.py`, `rdna_attn.py`, two tests, two benchmark files.
[^t57-box]: Box device-only compile, 2026-12-04 Paris: Debian `hipcc` 5.7.1 / clang 17.0.6, `hipcc --offload-arch=gfx1030 -O3 --cuda-device-only -c -std=c++20 -D__HIP_PLATFORM_AMD__ -save-temps -Rpass-analysis=kernel-resource-usage`; the GQA prefill set was repeated at `-O2` (the default `RelWithDebInfo` build does not put `fa_rdna2_*.cu` on the per-file `-O3` list) with the same spill state (0) and VGPR within 1 of the `-O3` figures. The harness is the device part of each translation unit at `315fcb7045283f8be0ee1697e64d4ca18f971042` (host launchers stripped, torch stubbed, `hip/hip_bfloat16.h` shimmed to `hip/hip_bf16.h` for hipcc 5.7) with explicit instantiations of: `fa_prefill_paged_varlen_gqa_kernel` for all 7 traits × 6 geometries (42), `fa_decode_paged_splitk_kernel` for 4 traits × D = 128 / 256, `fa_decode_paged_splitk_int4_reg_kernel` D = 128 / 256, the non-template legacy kernels, and `int8_prefill_paged_varlen_gqa_kernel` / `int8_decode_paged_splitk_kernel`. The before column for the GQA prefill and INT8 prefill is the same harness at `32d4cd8589dc655794d33ea8959e54f16069f123` (recorded 2026-12-04 at `32d4cd85`); the before column for decode and legacy kernels was compiled now from `csrc/rocm/fa_rdna2.cu` at `32d4cd8589dc655794d33ea8959e54f16069f123` with the same flags. Not the dest compiler (ROCm 7.14.0, see toolchain/pin/README.md), so VGPR counts differ from the PR's; ISA counts are static instruction counts in the `.s` (`v_dot2c_f32_f16` counted as `fdot2`), not executed counts. Output kept on the box under `/home/box/wikiclones/work-315fcb70/harness/`.
[^t57-i8]: `int8_prefill_paged_varlen_gqa_kernel` `__launch_bounds__(256)` + `waves_per_eu(1, 6)` [csrc/rocm/int8_fp16_kv_cache.cu:566-571](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/int8_fp16_kv_cache.cu#L566-L571) @ `315fcb7045283f8be0ee1697e64d4ca18f971042` (was L657-L661 at `32d4cd8589dc655794d33ea8959e54f16069f123`); `sdot4` QK L896-L913; PV `sdot4` strips with `#pragma nounroll` [csrc/rocm/int8_fp16_kv_cache.cu:1027-1095](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/int8_fp16_kv_cache.cu#L1027-L1095) (was L1116-L1187 at `32d4cd8589dc655794d33ea8959e54f16069f123`); `int8_prefill_launch` [csrc/rocm/int8_fp16_kv_cache.cu:1097-1111](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/int8_fp16_kv_cache.cu#L1097-L1111); `fa_rdna2_paged_int8_fp16_block` L1230 and the shared-combine call. Diff vs `32d4cd8589dc655794d33ea8959e54f16069f123` (+13/−106): the INT8 file's private `int8_fa_masked`, `int8_fa_clip_kv_walk`, `int8_fa_decode_token_seq`, `kMaxSplits` and `int8_decode_combine_kernel` are deleted in favour of `fa_masked`, `fa_clip_kv_walk`, `fa_decode_token_seq`, `MAX_SPLITS` and `fa_rdna2_launch_decode_combine` from the common header and decode TU.
[^t57-i8-m]: INT8 split-K decode `M_partial` now written as `(m_i == -INFINITY) ? -INFINITY : m_i · 0.6931471805599453f` [csrc/rocm/int8_fp16_kv_cache.cu:535-540](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/int8_fp16_kv_cache.cu#L535-L540) @ `315fcb7045283f8be0ee1697e64d4ca18f971042` (was `M_partial[partial_base] = m_i` at `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/int8_fp16_kv_cache.cu:578](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/int8_fp16_kv_cache.cu#L578)); the combine is the shared `fa_decode_combine_kernel` [csrc/rocm/fa_rdna2_decode.cu:367-416](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu#L367-L416).
[^t57-leg]: Legacy TU @ `315fcb7045283f8be0ee1697e64d4ca18f971042`: header ("Quarantined non-default prefill fallbacks (GQA_MODE != \"subgroup\") and test-only legacy INT8 per-(token, head) ops") [csrc/rocm/fa_rdna2_legacy.cu:1-5](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_legacy.cu#L1-L5); FP16-only `fa_prefill_paged_varlen_kernel_128` L19 (`__launch_bounds__(128, 1)`) and `_256` L491 (`(256, 1)`); entries `fa_rdna2_prefill_paged_varlen` L1998, `_short` L2119, `_splitk` L2201; INT8 per-token writer `reshape_and_cache_int8_rdna2` L2537. Cache TU: `reshape_and_cache_flash_rdna2_kernel` `__launch_bounds__(128, 4)` [csrc/rocm/fa_rdna2_cache.cu:14-45](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_cache.cu#L14-L45) (body differs from `32d4cd8589dc655794d33ea8959e54f16069f123` only by brace style).
[^t57-reg]: Registration: `csrc/rocm/torch_bindings.cpp` @ `315fcb7045283f8be0ee1697e64d4ca18f971042` L1010 ("…and fa_rdna2_decode_paged_int8 is not registered") [csrc/rocm/torch_bindings.cpp:1010](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/torch_bindings.cpp#L1010); the host entries `fa_rdna2_decode_paged_fp8`, `fa_rdna2_decode_paged_int8`, `fa_rdna2_prefill_paged_varlen_fp8` defined in `fa_rdna2.cu` at `32d4cd8589dc655794d33ea8959e54f16069f123` appear in `torch_bindings.cpp`, `ops.h`, `vllm/v1/attention`, `vllm/_custom_ops.py` or `tests/kernels` at either commit only as comments (`ops.h` L555 and `torch_bindings.cpp` L1010 name `fa_rdna2_decode_paged_int8`), never as a declaration or registration (`git grep` on those paths) and are absent from the five new TUs.
[^t57-py]: `vllm/v1/attention/backends/rdna_attn.py` @ `315fcb7045283f8be0ee1697e64d4ca18f971042`: `is_available` now accepts any value not in `0/false/no/off` (default `"1"`) [L98-L104](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L98-L104); `_env_flag` and frozen `RdnaAttnConfig` (`gqa_mode`, `split_decode`, `verify_full_graph`, `unfused_prefill`, `int4_kv_rht`; `from_env()`) [L106-L135](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L106-L135); `get_cudagraph_support` [L262-L270](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L262-L270); `_dispatch_decode_prefill_split` [L438-L500](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L438-L500); FP16 decode/prefill closures and call [L590-L650](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L590-L650); packed-cache `use_rht` kwarg and the split call [L703-L748](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L703-L748); `_forward_prefill_legacy` (short → split-K → plain) and `_forward_prefill_kernels` (GQA gate) [L905-L1013](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/vllm/v1/attention/backends/rdna_attn.py#L905-L1013). Previous version [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py).
