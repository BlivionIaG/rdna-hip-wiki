---
title: "INT4 KV cache with FP16 block scales (int4_fp16_block) on gfx1030 — read-path silicon notes"
sources:
  - https://github.com/opengfx1030/vllm-rdna/pull/138
  - https://github.com/opengfx1030/vllm-rdna/commit/2d461709e2bf864f85b23ede1f5171f122f13407
  - https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/int4_kv_layout_common.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/qsa_rdna2.cu
  - https://github.com/BlivionIaG/rdna-hip-wiki/pull/29
  - https://github.com/vllm-project/vllm/pull/41394
  - https://github.com/opengfx1030/vllm-rdna/blob/e131562936f9c6f27c26449b00aaaeeb34159b4c/csrc/rocm/moe_resident_decode.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d
  - https://github.com/opengfx1030/vllm-rdna/pull/238
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_kv_layout_common.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_fp16_kv_cache.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/v1/attention/ops/int4_fp16_kv_layout.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/int4_kv_layout_common.cuh
  - https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/pull/256
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu
---
# INT4 KV cache with FP16 block scales on gfx1030: read-path silicon notes

## Update at dest `rdna_extras` @ `32d4cd85`: INT4 prefill on the #256 GQA kernel (checked 2026-12-04)

Dest moved `f860168a` → `32d4cd85`.[^t32-tip] The INT4-KV prefill still runs `fa_prefill_paged_varlen_gqa_kernel<…, uint8_t, …, IS_INT4 = true>`, which #256 rewrote. `TILE_N` 16 → 32, host picks `<128, 4/2/1, 16/32/64>` / `<256, 4/2/1, 8/16/32>` (a group-of-four branch is new), and the launcher now sets `hipFuncAttributeMaxDynamicSharedMemorySize`. Dynamic LDS is **51,200 B** (D = 128) or **33,792 B** (D = 256).[^t32-fa-int4]

| Instantiation | `__launch_bounds__` | LDS per WG | VGPR: PR (ROCm 7.14) · box (clang 17) | WG/WGP (arithmetic) |
|---|---|---|---|---|
| `<128, …, int4>` | `(256, 1)` | 51,200 B | 209–210 · 249–250, 0 spills | **2** (VGPR 2, LDS 2) |
| `<256, …, int4>` | `(256, 1)` | 33,792 B | 127 · 217, 0 spills | **3** (LDS) at 127 VGPR; 2 (VGPR) at the box count |

Sources: PR body[^t32-pr] and the box compile.[^t32-box] QK and PV are both `fdot2`; PV is now fdot2 on FP16-rounded P with pair-interleaved V instead of fp32 FMA, and there is still no `sdot4` on the INT4 path. RHT on Q is unchanged. Tile, buffering, bank and swizzle notes: [fa-gqa.md](../../silicon/attention/fa-gqa.md).[^t32-fa-pv][^t32-fa-k]

INT4 split-K decode now scores in base 2 (`exp2f`) and multiplies its stored `M_partial` by ln 2 before writing, so the shared natural-log combine kernel sees the same units as before.[^t32-fa-int4]

*Historical at `f860168a`:* the two `fa_prefill_paged_varlen_gqa_kernel<…, int4>` rows in the `b473bbad` table below (13,824 / 26,112 B dynamic + 640 B static, 6 / 4 WG/WGP) and "PV is fp32 FMA".

## Update at dest `rdna_extras` @ `b473bbad`: `int4_fp16_block` v2 (RHT + half2), #238 (checked 2026-11-30)

Dest moved `53f15741` → `b473bbad`.[^b47-tip] PR #238 rewrites the existing format in place. The cache dtype `int4_fp16_block` is still opt-in, but **anyone who already runs it gets v2 with no flag**, and RHT on K is on by default.[^b47-pr238][^b47-rhtenv]

**Record v2.** `[D/2 payload | D/32 uint32 half2(scale, min)]`: codes are unsigned 0..15 (low nibble first), dequant is `code · scale + min` through the `0x6400` magic and one `__hfma2`. Record bytes are `D/2 + 4·D/32` = **80 B** at D = 128 and **160 B** at D = 256 (was 72 / 144 B with the uint16 word; arithmetic), so the int4 cache needs about 11% more bytes per token than before.[^b47-hdr][^b47-pyrec]

**RHT on K.** `rdna2_rht32_lane` flips signs from `0x9E3779B9 ^ group·0x85EBCA6B`, runs a 5-stage Walsh–Hadamard butterfly over `__shfl_xor` (no LDS) and scales by 1/√32. The writer rotates K only (V is not rotated). Every reader rotates Q the same way: FA decode 128/256 and the new register decode (`rdna2_rht32_shared` on `sQ`), FA GQA prefill (per lane), and QSA sparse decode.[^b47-rht][^b47-wr][^b47-fa-rht][^b47-qsa-rht] `VLLM_RDNA_INT4_KV_RHT` (default `"1"`) is read with raw `os.environ` in `int4_fp16_kv_layout.py`; it is **not** in `vllm/envs.py`.[^b47-rhtenv]

**Occupancy first.** VGPR counts are the PR #238 author's ROCm 7.14.0 `llvm-readobj` figures (`d295dd7e`); not recompiled here. Waves/SIMD use the [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md) ladder (`min(16, floor(1024 / alignTo(v, 16)))`), WG/WGP = min(VGPR term, 131,072 B / LDS). The last two columns are arithmetic.[^b47-pr238]

| Kernel | Block | `__launch_bounds__` / `waves_per_eu` | LDS per WG | VGPR → waves/SIMD | WG/WGP |
|---|---|---|---|---|---|
| `fa_decode_paged_splitk_int4_reg_kernel<128>` (new; `vector8` path) | 128 (4 waves) | `(128)` / `(4, 8)` | 5,640 B static: `sQ` 256 + `sScore` 128 + `sP` 128 + `s_int4_data`/`_scales` 2 × 512 + `sReduce` 8 × 128 × 4 = 4,096 + 8 | 83 → 96 → 10 | **10** (VGPR; LDS 23) |
| `…_int4_reg_kernel<256>` | 128 | `(128)` / `(4, 8)` | 5,896 B (`sQ` 512, `sReduce` 4 × 256 × 4) | 102 → 112 → 9 | **9** (VGPR; LDS 22) |
| `fa_decode_paged_splitk_kernel<uint8, …, int4>` D = 128 (fallback, non-`vector8`) | 128 | `(128)` / `(4, 8)` | 2,560 static + 35,348 dynamic = 37,908 B | 61 → 64 → 16 | **3** (LDS) |
| `fa_decode_paged_splitk_kernel_256<…, int4>` D = 256 (fallback) | 256 (8) | `(256)` / `(4, 8)` | 1,280 + 34,468 = 35,748 B | 61 → 64 → 16 | **3** (LDS; VGPR 8) |
| `fa_prefill_paged_varlen_gqa_kernel<128, {2,1}, {8,16}, int4>` | 256 (8) | `(256, 1)` | 640 static + 13,824 dynamic = 14,464 B | 72 → 80 → 12 | **6** (VGPR; LDS 9) |
| `…_gqa_kernel<256, …, int4>` | 256 | `(256, 1)` | 640 + 26,112 = 26,752 B | 78–81 → 80/96 → 12/10 | **4** (LDS; VGPR 6/5) |
| `write_int4_fp16_block_kernel` | 128 | `(128)` | 0 | 24 → 32 → 16 | not bound |
| `write_int4_fp16_prefill_kernel<128/256, 128>` | 128 | `(Threads)` | 0 | 37 / 32 → 48 / 32 → 16 (cap) | not bound |

Dynamic LDS is the host formula: decode `d·2 + bc·(d+8)·2·2 + bc·4 + (d/32+1)·4` with BC = 64 / BC_256 = 32; GQA prefill `16·D·2 + 16·(D+8)·2·2 + 16·16·4`.[^b47-fa-disp][^b47-fa-gqa]

- **What moved.** The `vector8` decode used to run the LDS-staged split-K kernel, which is LDS-bound at 3 WG/WGP. It now runs the register-streaming kernel: 4 waves, 4-token batches straight from global memory, and an `sReduce` epilogue. That makes it VGPR-bound at 10 (D = 128) or 9 (D = 256) WG/WGP (arithmetic). The non-`vector8` fallback keeps the old kernel (+5 VGPR, same rung).[^b47-fa-reg][^b47-fa-disp][^b47-pr238]
- **Builtins.** QK is `__builtin_amdgcn_fdot2` on dequantized half2; PV is fp32 FMA *(historical at `f860168a` for prefill: fdot2 PV from `32d4cd85`)*. There is no `sdot4` on the int4 path.[^b47-fa-reg]
- **QSA.** PR #238 lists `qsa_sparse_paged_gqa_splitk_kernel<16, {136,264}>` INT4 at 62–78 VGPR with **44–50 SGPR spills** (0 VGPR spills, 0 B scratch). Its "before" column already had 0..48.[^b47-pr238]
- **Build.** `int4_fp16_kv_cache.cu` (the writers) joins the per-file `-O3` list. The readers `fa_rdna2.cu` and `qsa_rdna2.cu` are not on it.[^b47-cmake]

*Historical (v1, through `53f15741`):* the record was `[D/2 payload | D/32 uint16]`, with the word `(fp16_bits(scale) & 0xfff0) | zp`, dequant `(code − zp) · scale` clamped to the fp16 range, and no RHT. The **Layout** section below describes v1.[^b47-old]

State at dest `rdna_extras` @ `2d461709` (merge of #138, 2026-10-25 13:12 UTC+1), checked 2026-10-25.[^c-2d461709] The format is opt-in; defaults are unchanged.[^pr138]

## Layout

*Historical (v1, through `53f15741`; replaced by v2 in #238, see the `b473bbad` update above):* One record per (block, slot, head): `D/2` payload bytes (two INT4 codes per byte, low nibble first) followed by `D/32` uint16 scale words. Each scale word is `(fp16_bits(scale) & 0xfff0) | zp`: an FP16 scale with its low 4 mantissa bits cleared, plus a 4-bit zero-point. One scale covers 32 contiguous head-dim channels. Dequant is `(code - zp) * scale`, clamped to the FP16 range. The scale words are a view on the tail of the same pages, not a separate allocation.[^f-layout]

The header warns that a kernel reading these bytes as FP16 gets finite, plausible, silently wrong numbers instead of a fault, so every consumer must identify the layout from the descriptor, never from a dtype.[^f-layout]

## What holds: FP16 LDS tile, fdot2 QK

Both readers turn INT4 back into FP16 while staging K/V into the same FP16 LDS tile the FP16 path fills, so the softmax and dot code is shared:

| Kernel | Staging | QK | PV |
|---|---|---|---|
| `fa_rdna2.cu` (RDNA_ATTN decode/prefill) | `int4_eight_from_rows` when `vector8`, else `int4_pair_from_rows`[^f-fa-stage] | `__builtin_amdgcn_fdot2` on half2 from LDS[^f-fa-qk] | scalar FP32 FMA (`sP[k] * __half2float(sV[...])`)[^f-fa-qk] |
| `qsa_rdna2.cu` (non-mono QSA sparse decode) | `int4_eight_from_rows` when `vector8`, else `int4_half_from_rows`[^f-qsa-stage] | four `fdot2` per 16-byte LDS read[^f-qsa-qk] | scalar FP32 FMA per half[^f-qsa-pv] |

So this format does not fall back to a scalar FP32 QK dot.

## Note 1: the unpack goes through FP32

Every helper does, per pair of channels: extract the nibbles, `float(int(code) - zp) * scale` in FP32 for each, clamp each to ±65504 with `fminf`/`fmaxf`, then `__floats2half2_rn`.[^f-pair][^f-eight] From the source, that is roughly 2 integer subtracts, 2 int-to-float converts, 2 FP32 multiplies, 4 min/max and a pack per pair (a source-level count, not an ISA dump).

The W4A16 GEMM path already uses the cheaper FP16 trick: OR the nibble into `0x6400` to get `half(1024 + q)`, then one packed `hfma2`/`hsub2` folds the zero-point and scale ([w4a16.md](../quant/w4a16.md)).[^vpr-41394][^f-moe-resident] Applying it here should cut the unpack to a few packed FP16 ops per pair. The clamp is only needed if `(15 - zp) * scale` can exceed 65504, which the writer could rule out instead. (unsourced: no gfx1030 measurement that the INT4 staging is VALU- or load-bound.)

## Note 2: when the 8-wide load is not legal

`make_layout` sets `vector8` only when the payload channel stride is 1, the data pointer is 4-byte aligned and the block/slot/head strides are multiples of 4.[^f-vector8] Then each thread loads one dword of payload plus one scale word per 8 channels.[^f-eight]

Otherwise:
- `fa_rdna2` falls back to `int4_pair_from_rows`, one byte load plus one scale-word load per 2 channels.[^f-pair][^f-fa-stage]
- QSA falls back to `int4_half_from_rows`, one channel at a time.[^f-qsa-stage]

Either fallback re-reads the same scale word up to 16 or 32 times per 32-channel group. `fa_rdna2` has the 8-wide path too; only its fallback is 2-wide.

## Status

Not on the board. VLLM_FORK_Manager will add it only if a V620 measurement shows the INT4 KV path is load-bound or VALU-bound in staging. The staging writes into LDS through VGPRs; the direct VMEM-to-LDS alternative and its limits (dword-or-narrower, no dwordx4, one M0 write per load) are covered in the open [wiki PR #29](https://github.com/BlivionIaG/rdna-hip-wiki/pull/29). Direct LDS loads can't dequantize, so they don't apply to this format unless the tile stays INT4 in LDS.

## Sources

[^pr138]: opengfx1030/vllm-rdna [PR #138](https://github.com/opengfx1030/vllm-rdna/pull/138), "feat/kv-int4-fp16-scales".
[^c-2d461709]: opengfx1030/vllm-rdna commit [`2d461709e2bf864f85b23ede1f5171f122f13407`](https://github.com/opengfx1030/vllm-rdna/commit/2d461709e2bf864f85b23ede1f5171f122f13407) (2026-10-25), "Merge pull request #138 from opengfx1030/feat/kv-int4-fp16-scales".
[^f-layout]: [`csrc/rocm/int4_kv_layout_common.cuh` L4-L29 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/int4_kv_layout_common.cuh#L4-L29).
[^f-pair]: [`int4_kv_layout_common.cuh` L122-L149 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/int4_kv_layout_common.cuh#L122-L149) (`int4_pair_from_rows`).
[^f-eight]: [`int4_kv_layout_common.cuh` L151-L180 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/int4_kv_layout_common.cuh#L151-L180) (`int4_eight_from_rows`).
[^f-vector8]: [`int4_kv_layout_common.cuh` L192-L210 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/int4_kv_layout_common.cuh#L192-L210) (`make_layout`, `vector8`).
[^f-fa-stage]: [`csrc/rocm/fa_rdna2.cu` L412-L450 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/fa_rdna2.cu#L412-L450); same pattern at L723-L760 for the 256 variant.
[^f-fa-qk]: [`fa_rdna2.cu` L547-L591 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/fa_rdna2.cu#L547-L591).
[^f-qsa-stage]: [`csrc/rocm/qsa_rdna2.cu` L1069-L1120 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/qsa_rdna2.cu#L1069-L1120).
[^f-qsa-qk]: [`qsa_rdna2.cu` L1168-L1197 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/qsa_rdna2.cu#L1168-L1197).
[^f-qsa-pv]: [`qsa_rdna2.cu` L1240-L1257 @ `2d461709`](https://github.com/opengfx1030/vllm-rdna/blob/2d461709e2bf864f85b23ede1f5171f122f13407/csrc/rocm/qsa_rdna2.cu#L1240-L1257).
[^vpr-41394]: vLLM [PR #41394](https://github.com/vllm-project/vllm/pull/41394), native W4A16 kernel for AMD RDNA3 (gfx1100), nibble `| 0x64006400` dequant.
[^f-moe-resident]: opengfx1030/vllm-rdna `csrc/rocm/moe_resident_decode.cu` @ [`e131562936f9c6f27c26449b00aaaeeb34159b4c`](https://github.com/opengfx1030/vllm-rdna/blob/e131562936f9c6f27c26449b00aaaeeb34159b4c/csrc/rocm/moe_resident_decode.cu) (`0x64006400` magic, `0x64086408` bias), also summarized in [skinny-gemm.md](../gemm-moe/skinny-gemm.md).
[^b47-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`b473bbad`](https://github.com/opengfx1030/vllm-rdna/commit/b473bbad84b8a6658a2884828ca1b1cb5738c00d), "fix(rdna2): align MoE routes over the global expert count under EP (#232)", committed 2026-11-30 07:50 Europe/Paris; range [`53f15741...b473bbad`](https://github.com/opengfx1030/vllm-rdna/compare/53f157410b1ef2768ec59d74ac83a0ff4456b9cf...b473bbad84b8a6658a2884828ca1b1cb5738c00d) (29 commits: #231, #237, #238, #239, #240, #241, #242, #244, #245, #236, #234, #233, #232). Read 2026-11-30 ~10:00 Paris (`git fetch`). No compile on the box: VGPR/SGPR counts are quoted from the PR bodies, whose authors built with ROCm **7.14.0** (`/opt/rocm/core-7.14`, `llvm-readobj --notes`).
[^b47-pr238]: PR [#238](https://github.com/opengfx1030/vllm-rdna/pull/238) "perf(rdna2): upgrade int4_fp16_block (RHT + half2) and add W8A8 sdot4 int8_fp16_block KV cache" (head `d295dd7e`, merged as `32358dda` 2026-11-29 09:25 Paris). ISA table (VGPR / SGPR / spills / scratch / LDS) from the PR body, ROCm 7.14.0 build.
[^b47-hdr]: Record layout header @ `b473bbad`: [int4_kv_layout_common.cuh:1-31](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_kv_layout_common.cuh#L1-L31); `Int4KvLayout.use_rht` [L56-L62](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_kv_layout_common.cuh#L56-L62); `unpack_meta_word` / `int4_pair_from_meta` [L119-L139](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_kv_layout_common.cuh#L119-L139).
[^b47-pyrec]: `record_bytes = head_size // 2 + 4 * (head_size // 32)` @ `b473bbad`: [vllm/v1/attention/ops/int4_fp16_kv_layout.py](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/v1/attention/ops/int4_fp16_kv_layout.py).
[^b47-rht]: `rdna2_rht32_lane` / `rdna2_rht32_shared` @ `b473bbad`: [int4_kv_layout_common.cuh:79-108](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_kv_layout_common.cuh#L79-L108).
[^b47-wr]: Writer RHT on K only (`use_rht && kind == 0`) @ `b473bbad`: [int4_fp16_kv_cache.cu:20-30](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_fp16_kv_cache.cu#L20-L30); kernels [L83-L150](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/int4_fp16_kv_cache.cu#L83-L150).
[^b47-fa-rht]: Q rotation in FA readers @ `b473bbad`: decode 128 [fa_rdna2.cu:365-368](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L365-L368), decode 256 [L682-L685](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L682-L685), GQA prefill [L4101-L4112](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L4101-L4112), register decode [L5194-L5200](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L5194-L5200).
[^b47-qsa-rht]: QSA Q rotation @ `b473bbad`: [qsa_rdna2.cu:1104-1112](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L1104-L1112); `make_layout(..., use_rht)` [L2254-L2282](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/qsa_rdna2.cu#L2254-L2282).
[^b47-rhtenv]: `int4_kv_rht_enabled()` reads `VLLM_RDNA_INT4_KV_RHT` (default `"1"`) @ `b473bbad`: [int4_fp16_kv_layout.py:44-51](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/vllm/v1/attention/ops/int4_fp16_kv_layout.py#L44-L51).
[^b47-fa-reg]: `fa_decode_paged_splitk_int4_reg_kernel` (128 threads, `waves_per_eu(4, 8)`, LDS arrays) @ `b473bbad`: [fa_rdna2.cu:5139-5200](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L5139-L5200); old LDS-staged kernel and its static arrays [L304-L360](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L304-L360), [L626-L678](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L626-L678).
[^b47-fa-disp]: INT4 decode dispatch (`vector8` → register kernel, else LDS kernel + dynamic `smem`) @ `b473bbad`: [fa_rdna2.cu:5533-5574](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L5533-L5574); `BC = 64`, `BC_256 = 32` [L96-L97](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L96-L97).
[^b47-fa-gqa]: INT4 GQA prefill launch (`smem` formula, 256 threads) @ `b473bbad`: [fa_rdna2.cu:5420-5436](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L5420-L5436); kernel `__launch_bounds__(256, 1)` and static arrays [L3995-L4135](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/csrc/rocm/fa_rdna2.cu#L3995-L4135).
[^b47-cmake]: gfx1030 source list and per-file `-O3` list @ `b473bbad`: [CMakeLists.txt:1790-1800](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt#L1790-L1800), [L1886-L1899](https://github.com/opengfx1030/vllm-rdna/blob/b473bbad84b8a6658a2884828ca1b1cb5738c00d/CMakeLists.txt#L1886-L1899).
[^b47-old]: v1 layout @ `53f15741`: [int4_kv_layout_common.cuh:6-13](https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/int4_kv_layout_common.cuh#L6-L13), `clean_scale = word & 0xfff0`, `zp = word & 15` [L85-L95](https://github.com/opengfx1030/vllm-rdna/blob/53f157410b1ef2768ec59d74ac83a0ff4456b9cf/csrc/rocm/int4_kv_layout_common.cuh#L85-L95).
[^t32-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123), "[ROCm][RDNA2] Upgrade fa_rdna2 prefill: 2D register tiling, double buffering, Wave32 ping-pong, sdot4 PV, L3 swizzle (#256)", committed 2026-12-04 07:21 Europe/Paris; range [`f860168a...32d4cd85`](https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123) (1 commit: `csrc/rocm/fa_rdna2.cu` +996/−302, `csrc/rocm/int8_fp16_kv_cache.cu` +443/−189, `csrc/rocm/int8_kv_layout_common.cuh` +33, `tests/kernels/attention/test_fa_rdna2_writer_layout.py`; nothing under `vllm/`). Read 2026-12-04 ~09:50 Paris (`git fetch`, `git show` / `git diff` only).
[^t32-pr]: PR [#256](https://github.com/opengfx1030/vllm-rdna/pull/256) body (head `7e2c981993` vs base `1f74ef02f3`; `csrc/rocm/fa_rdna2.cu`, `int8_fp16_kv_cache.cu` and `int8_kv_layout_common.cuh` are identical at `1f74ef02` and `f860168a8418fb6054deb66e6e1b35cc99597005`), "Kernel-by-Kernel Before vs After" table (ROCm 7.14.0 `clang++ -Rpass-analysis=kernel-resource-usage`) and "Claims" 1–5; squash-merged as `32d4cd8589dc655794d33ea8959e54f16069f123`.
[^t32-box]: Box device-only compile, 2026-12-04 Paris: Debian `hipcc` 5.7.1 / clang 17.0.6, `hipcc --offload-arch=gfx1030 -O3 --cuda-device-only -std=c++20 -save-temps -Rpass-analysis=kernel-resource-usage`. The harness is the device part of `csrc/rocm/fa_rdna2.cu` / `csrc/rocm/int8_fp16_kv_cache.cu` at `32d4cd8589dc655794d33ea8959e54f16069f123` (and at `f860168a8418fb6054deb66e6e1b35cc99597005` for the before column) with the torch includes stubbed and explicit instantiations of every host-dispatched template; the only source edit is moving `alignas(16)` before `__shared__`, which clang 17 rejects in the original order. Not the dest compiler (ROCm 7.14.0, see toolchain/pin/README.md), so VGPR counts differ from the PR's; ISA counts are static instruction counts in the `.s`, not executed counts. Output kept on the box under `/home/box/wikiclones/work-32d4cd85/harness/`.
[^t32-fa-int4]: INT4 prefill launcher and dispatch @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:6090-6125](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L6090-L6125) and [6264-6296](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L6264-L6296); INT4 split-K decode `exp2f` and `M_partial` conversion [5889](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5889), [5998-6018](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5998-L6018), [6083-6086](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L6083-L6086)
[^t32-fa-pv]: `run_pv` (pair-interleaved V, `fa_row_share<m>`, `sched_barrier`) @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4510-4577](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4510-L4577); `pack_v_pair` [4392-4405](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4392-L4405)
[^t32-fa-k]: `fa_prefill_paged_varlen_gqa_kernel` signature, constants, static asserts, swizzle and reverse-causal order @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4037-4114](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4037-L4114)
