---
title: "gfx1030 FA occupancy report"
sources:
  - https://rocm.docs.amd.com/projects/HIP/en/docs-6.3.1/how-to/hip_cpp_language_extensions.html
  - https://github.com/opengfx1030/vllm-rdna/commit/8f2583d2c6e49664c59c490d9843f6265f79b90a
  - https://rocm.docs.amd.com/projects/HIP/en/latest/understand/hardware_implementation.html
  - https://github.com/opengfx1030/vllm-rdna/commit/0fdb1884cb9705f2c45653afb3c0e1bf1d1b462b
  - https://github.com/opengfx1030/vllm-rdna/commit/07ebb0d6b13cf6fa47cad7db894a69e18e7420f4
  - https://github.com/opengfx1030/vllm-rdna/commit/f263172a45b55f78cdfa1b4fef4b3be5c2aad09c
  - https://github.com/opengfx1030/vllm-rdna/commit/77d6fdf801f8618a66dee12e6df14d983b530b33
  - https://github.com/opengfx1030/vllm-rdna/commit/d414eac51b3aec9bffe871457339e00341805185
  - https://raw.githubusercontent.com/BlivionIaG/vllm/rdna2_extras/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/rdna_launcher_common.sh
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_rdna.sh
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/platforms/rocm.py
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/fa_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/sparse_mla_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/indexer_paged_mqa_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/ops.h
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/fa_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/sparse_mla_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/indexer_paged_mqa_rdna2.cu
  - https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/ops.h
  - https://llvm.org/docs/AMDGPUUsage.html
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/opengfx1030/vllm-rdna/commit/e054854f239b139b8bec5991345056b49315735d
  - https://github.com/ROCm/hip/issues/2521
  - https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042
  - https://github.com/opengfx1030/vllm-rdna/pull/257
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_prefill_gqa.cuh
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_int4.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_legacy.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/a63a6b0010fd4e761fb14393e32d3491f4a1460b/csrc/rocm/skinny_gemms.cu
---

# gfx1030 FA occupancy report

## Update at dest `rdna_extras` @ `315fcb70` (#257, checked 2026-12-04)

`fa_rdna2.cu` was split into `fa_rdna2_{cache,decode,int4,legacy,prefill}.cu` plus three headers at `315fcb70`.[^t57-tip] Every `__launch_bounds__` / `amdgpu_waves_per_eu` below is unchanged (GQA prefill `(256, 1)`; decode `(HEAD_DIM)` + `waves_per_eu(4, 8)`; INT4 register decode `(128)` + `(4, 8)`; GQA decode `(256)`; legacy prefill `(128, 1)` / `(256, 1)`; `reshape_and_cache_flash` `(128, 4)`).[^t57-gqa-k][^t57-dec][^t57-i4][^t57-leg] LDS formulas are unchanged. What moved is register allocation: the D = 256 FP16/BF16 GQA prefill no longer spills (box clang 17: 177–185 VGPR, 5 waves/SIMD, 0 spills, was 256 VGPR with 171–177 spills; the PR reports 116–127 VGPR on ROCm 7.14), D = 128 FP16/BF16 went from 256 VGPR with 4 spills to 247–249 with none, and FP16 decode fell from 57 to 45–47 VGPR (still capped at 8 waves/SIMD by the attribute). WG/WGP stays 2 for GQA prefill on the box counts. The full table, the path map from `fa_rdna2.cu` to the new files and the `Later` note are in [fa-gqa.md](fa-gqa.md#update-at-dest-rdna_extras--315fcb70-257-tu-split-kvstoragetraits-frozen-rdnaattnconfig-checked-2026-12-04).[^t57-pr][^t57-box] Occupancy cells in the dated sections below are *historical* at their own pins, and their `fa_rdna2.cu` links are SHA-pinned to commits where that file existed.

## Update at dest `rdna_extras` @ `32d4cd85` (#256, checked 2026-12-04)

GQA prefill (`fa_prefill_paged_varlen_gqa_kernel`) is still `__launch_bounds__(256, 1)`, but its LDS grows to 51,200 B (D = 128) / 33,792 B (D = 256) and its VGPR count reaches the 256 cap on FP16/BF16, so it binds at **2 WG/WGP** (arithmetic). The INT8-KV prefill moved to `__launch_bounds__(256)` + `amdgpu_waves_per_eu(1, 6)`. Full table, compiler caveats and the ISA delta: [fa-gqa.md](fa-gqa.md) and [kv-int8.md](../../kernels/attention/kv-int8.md).[^t32-tip][^t32-fa-host][^t32-pr] The `1dc3bac4` row "the GQA prefill is `(256, 1)`" still holds; its ~14 KiB LDS figure is historical at `f860168a`.

## Current state at dest tip `1dc3bac4` (v0.31.0 port, checked 2026-10-11)

Everything below this section is dated history; where it disagrees with this table, this table wins.

| Item | State at `1dc3bac4` |
|---|---|
| Paged decode, D=128 | `fa_decode_paged_splitk_kernel`: `__launch_bounds__(128)` + `amdgpu_waves_per_eu(4, 8)`.[^fa-tip-dec128] |
| Paged decode, D=256 | `fa_decode_paged_splitk_kernel_256`: `__launch_bounds__(256)` + `amdgpu_waves_per_eu(4, 8)`.[^fa-tip-dec256] |
| GQA decode | `fa_decode_paged_splitk_gqa_kernel_256`: `__launch_bounds__(256)`, **no** `waves_per_eu` attribute.[^fa-tip-gqa-dec] |
| Prefill (fp16, split-K, INT8, GQA) | Every `fa_prefill_paged_varlen_*` kernel is `__launch_bounds__(N, 1)` with N = 128 or 256; the GQA prefill is `(256, 1)`.[^fa-tip-prefill] |
| KV-cache writers | `reshape_and_cache_int8_rdna2_kernel` `__launch_bounds__(HEAD_DIM, 4)`; `reshape_and_cache_flash_rdna2_kernel` `__launch_bounds__(128, 4)`.[^fa-tip-cache] |
| FA selection | The platform pins `RDNA_ATTN` only when the attention backend is unset/auto, `VLLM_USE_RDNA2_FA == "1"` and the GPU is gfx10x; the `envs.py` default for `VLLM_USE_RDNA2_FA` is `"False"`.[^fa-tip-platform][^fa-tip-envs] |
| GQA decode gate | **Off by env default** in the kernel library: `fa_gqa_decode_enabled()` is true only when `VLLM_FA_RDNA2_GQA_DECODE` starts with `1`, and the dispatch comment says it has been off by default since 2026-09-09 because `n_dec>=2` produced garbage.[^fa-tip-gqa-gate] **On in launcher serves:** `serve_rdna.sh` defaults `ATTN=fa`, and `rdna_select_attention fa` exports `VLLM_USE_RDNA2_FA=1` and `VLLM_FA_RDNA2_GQA_DECODE=${VLLM_FA_RDNA2_GQA_DECODE:-1}`, so any launcher serve that does not set the variable runs the GQA decode kernel.[^fa-tip-launcher][^fa-tip-select] By recipe at the tip: `flashnext`, `flashnext-mtp0`, `flashnext-mtp2`, `27b-awq` and `27b-exl3` set `ATTN=fa`; `full` and `dsv4-flash` set `ATTN=none` (`full` exports `VLLM_USE_RDNA2_FA=1` itself but not the GQA-decode flag).[^fa-tip-recipes] This is an open fork question for `fork/`; this page records the code, not a decision. |
| Occupancy conclusion | Unchanged and not re-measured at this tip: the §8 compiled dump (2026-08-24) found LDS, not the launch-bounds pin, limits FA to 1 WG per 64 KiB. No new fatbin dump was taken for `1dc3bac4`. |

## extras lock 2026-10-02 — `opengfx1030/vllm-rdna` `rdna_extras` @ `bb40498c` (PR #34)

GQA prefill LDS shrink for D=128 default path — **not** an occupancy-card close. No tok/s. No invented %.

- Kernel renamed/templated: `fa_prefill_paged_varlen_gqa_kernel<HEAD_DIM,…>` still `__launch_bounds__(256, 1)`. Four instantiations (128/256 × even/odd).[^rocm-how-to-hip-cpp-language-extensions-html]
- Default `subgroup` dispatch sends D=128 prefill through the GQA register-O path (~14 KiB LDS/CTA) instead of `_short` (~45 KiB LDS/CTA). Other prefill kernels remain `(N, 1)`; LDS leftover on non-GQA tiles unchanged.
- Still `__builtin_amdgcn_fdot2`. Tip-reported compile gate 80–93 VGPR / 0 spills / 0 scratch — not a new fatbin dump in this wiki pass. See [fa-gqa.md](fa-gqa.md).

Do not close the occupancy card. Do not copy tok/s.

---

## extras lock 2026-09-28 — `opengfx1030/vllm-rdna` `rdna_extras` @ `ae5bedfd` (production launcher FA)

Dispatch / launcher only — **not** an occupancy-card close. No `csrc` launch_bounds or LDS shape change. No tok/s. No invented %.

- Prefill still `__launch_bounds__(N, 1)`; decode still `__launch_bounds__(128|256)` (+ existing `waves_per_eu` where present). LDS remains the binding leftover on non-GQA prefill tiles.[^rocm-how-to-hip-cpp-language-extensions-html]
- Production launcher (`serve_gfx1030_flashnext.sh`): `VLLM_USE_RDNA2_FA` defaults **1**; `VLLM_FA_RDNA2_GQA_DECODE` defaults **1**. Set `VLLM_USE_RDNA2_FA=0` for Triton fallback. Same decode/prefill occupancy envelope as the FA path already locked. See [fa-gqa.md](fa-gqa.md).
- PYTHONPATH pin is import hygiene, not an occupancy delta.

Do not close the occupancy card. Do not copy tok/s.

---

## extras lock 2026-09-28 — `opengfx1030/vllm-rdna` `rdna_extras` @ `83e6af80` (PR #28 follow-up)

Dispatch / launcher only — **not** an occupancy-card close. No `csrc` launch_bounds or LDS shape change. No tok/s. No invented %.

- Prefill still `__launch_bounds__(N, 1)`; decode still `__launch_bounds__(128|256)` (+ existing `waves_per_eu` where present). LDS remains the binding leftover on non-GQA prefill tiles.[^rocm-how-to-hip-cpp-language-extensions-html]
- MTP verify-through-decode reuses the validated decode kernel for uniform short causal (`q_len` 2–8) — same decode occupancy envelope, not a new tile.
- MTP launcher (`serve_gfx1030_flashnext_mtp.sh`): ATTN default **fa**; when fa, `VLLM_FA_RDNA2_GQA_DECODE` defaults **1**. `ATTN=triton` remains the fallback. See [fa-gqa.md](fa-gqa.md).

Do not close the occupancy card. Do not copy tok/s.

---

## extras lock 2026-09-28 — `opengfx1030/vllm-rdna` `rdna_extras` @ `bfd5286d` (PR #28)

Silicon host/kernel contract only — **not** an occupancy-card close. No tok/s. No invented %.

- Prefill still `__launch_bounds__(N, 1)` on the varlen kernels; decode still `__launch_bounds__(128|256)` (+ existing `waves_per_eu` where present). LDS remains the binding leftover on non-GQA prefill tiles.[^rocm-how-to-hip-cpp-language-extensions-html]
- GQA prefill D=256: further LDS shrink — softmax left `sM`/`sL`/`sD` LDS for register `__shfl_xor`; O already register-resident. See [fa-gqa.md](fa-gqa.md).
- Still `__builtin_amdgcn_fdot2` + XOR `fa_swz_d` where previously used. `fa_clip_kv_walk` / `fa_masked` change tile visitation, not launch bounds or LDS tile shapes (BR/BC).
- Host: caller `out` + model `scale`; `rdna2_persist_empty` for overwritten persist slots. Default ATTN = triton; FA opt-in `VLLM_USE_RDNA2_FA`. *(Historical at `bfd5286d`: at `1dc3bac4` `serve_rdna.sh` defaults `ATTN=fa`; see the current-state table.)*[^fa-tip-launcher]

Do not close the occupancy card. Do not copy tok/s.

---

## extras lock 2026-09-17 — `opengfx1030/vllm-rdna` `rdna_extras` @ `50120e13` (`d1b200b1`)

GQA prefill `fa_prefill_paged_varlen_gqa_kernel_256`: O left LDS for registers (see [fa-gqa.md](fa-gqa.md)). Launcher smem no longer reserves `HEADS*BR*HEAD_DIM` floats for `sO`. **Not** a `__launch_bounds__` flip; other FA prefill kernels still `(N, 1)`. Do not close the occupancy card. Do not copy tok/s.[^rocm-how-to-hip-cpp-language-extensions-html]

---

## dest lock 2026-09-03 — `opengfx1030/vllm-rdna` `rdna_extras` @ `ea78104d`

Official dest tip (BlivionIaG `rdna2_extras` is archive). FA HIP delta vs `8f2583d2`:[^commit-8f2583d2]

- Decode: still `__launch_bounds__(128|256)` + `amdgpu_waves_per_eu(4, 8)` (minBlocks=1 form **not** restored). INT8 fused into the same decode templates via `IS_INT8` (fp16 LDS + `fdot2`).[^rocm-how-to-hip-cpp-language-extensions-html]
- Prefill fp16/FP8: still `__launch_bounds__(N, 1)`. New INT8 prefill splitk also `(N, 1)`.[^rocm-how-to-hip-cpp-language-extensions-html]
- LDS / BR/BC tile shapes unchanged (decode Bc 64/32; prefill Br 16). No new VGPR dump this hour — do not retip pin closed. Occupancy leftover still FA prefill LDS (1 WG / 64 KB).[^rocm-gpu-arch-specs][^llvm-baseinfo]
- Platform: `VLLM_USE_RDNA2_FA=1` prefers `RDNA_ATTN`; custom paged-attn gate allows head 128/256 and `block_size >= 1` (hybrids 784/1056).

Do not copy tok/s. See [kernels/attention/kv-int8.md](../../kernels/attention/kv-int8.md).

Capture / Triton tile note: clamp staged K/V with `TILE×head×el×stages+256 ≤ 65536` before cudagraph ([lds-tiles.md](../lds-and-tiles/lds-tiles.md) Radiance A-tile). Does **not** clear the prefill `(N, 1)` / 1 WG @ 64 KiB leftover.

---

Live human branch: **`rdna2_extras`** @ **`0fdb1884`** (prep half2 vectorize; GDN stack: delta_h u8 / o BV64 / prep vec). FA status: decode pinned `(N)` + `waves_per_eu(4, 8)`; prefill still `(N, 1)`. **Compiled resource dump DONE (2026-08-24) — see §8.** Conclusion: the `(N, 1)` second arg is semantically wrong per HIP docs but **empirically inert** — every FA kernel compiles ≤111 VGPR / 0 spills, and LDS (45–60 KB) is the sole occupancy limiter at 1 WG/64 KB regardless of the pin. Decode `(4, 8)` flip was occupancy-neutral (40–43 VGPR, never binding). The +1% on Qwen3.8-27B-AWQ 16k/1k TP=4 was noise, as suspected. No launch-bounds change can move FA occupancy; only an LDS-tile shrink (BR/BC) could.[^hip-hw-impl][^commit-0fdb1884]

## extras lock 2026-08-30 — `097f62a4` (FA vectorize + W4 alloc)

Tip after `07ebb0d6`. D=256 Q/KV global loads are `uint4` (16 B / 8 halves) into LDS rows padded 256→264. Inner QK is still `__builtin_amdgcn_fdot2`. Prefill still `__launch_bounds__(N, 1)`. INT8/FP8 path still scalar `fa_kv_load`. **Not** occupancy. Do not copy 2.4×/3.6×.[^rocm-how-to-hip-cpp-language-extensions-html][^commit-07ebb0d6]

W4: `hipMallocAsync` split-K partials raced (mempool reuse, missing K-split). `torch::empty` is the fix. DOT/nibble lock stays `f263172a`. Dispatch restored `32<M≤128` HIP.[^commit-f263172a]

EXL3 GEMMs unchanged this window. Pin stays closed.


## extras lock 2026-08-29 — `07ebb0d6` split-K index (not occupancy)

`fa_rdna2` splitk kernels + reduce used `[N, H_q, BR_PREFILL, kv_splits, D]` strides. Host `O_partial` is `[N, H_q, kv_splits, D]`. With `BR_PREFILL=16` that silently corrupts short prefill and OOB-faults `fa_prefill_paged_varlen_splitk_kernel_256` at ~5k tok (Qwen3.8-27B-AWQ full HIP). Slot is now per query token. **Not** an occupancy flip. Pin stays closed. Do not invent tok/s.

GDN `o` (`77d6fdf8`): still `(2, 4)`, BV=64, ~56 KB LDS, `fdot2`. No new ELF VGPR dump on this pass — do not quote 256 VGPR / 110 spill.[^commit-77d6fdf8]


This dump below is a **historical snapshot** of `perf/rdna2_w4a16` (tree SHA `9ac015d0a936e9e3bdbe5dc7483e1a8b48c65370`). Decode rows in the table are stale vs `d414eac5`.[^commit-d414eac5]

Live tree: [`csrc/rocm/fa_rdna2.cu` on dest `rdna_extras` @ `1dc3bac4`](https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu).[^extras-fa-rdna2-cu] *(The BlivionIaG `rdna2_extras` raw link is the archive overlay, historical.)*[^raw-rocm-fa-rdna2-cu]
Snapshot sources: [`fa_rdna2.cu`](https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/fa_rdna2.cu), [`sparse_mla_rdna2.cu`](https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/sparse_mla_rdna2.cu), [`indexer_paged_mqa_rdna2.cu`](https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/indexer_paged_mqa_rdna2.cu), [`ops.h`](https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/ops.h).[^raw-rocm-fa-rdna2-cu-2][^raw-rocm-sparse-mla-rdna2-cu][^raw-rocm-indexer-paged-mqa-rdna2-cu][^raw-rocm-ops-h][^extras-fa-rdna2-cu][^extras-sparse-mla-rdna2-cu][^extras-indexer-paged-mqa-rdna2-cu][^extras-ops-h]

VGPR columns below §8 are source comments or live-state estimates (as originally written). **§8 replaces the estimates with real compiled values from the `.hip_fatbin` of the built `_rocm_C.abi3.so`** (NT_AMDGPU_METADATA via pyelftools + msgpack). LDS bytes are the host `size_t smem` formulas (what HIP actually reserves).[^llvm-amdgpuusage]

Hardware model used for occupancy (as requested): **16 waves/SIMD32**, **1024 VGPR/SIMD**, **granule 16**, **LDS 64 KB/WG**. RDNA2 default HIP mode is WGP (4 SIMD32, 128 KB LDS address space) but a single WG still cannot allocate more than 64 KB (ISA §3.6.6 / comments in `fa_rdna2.cu`). Authors treat gfx1030 as “64 KB per-CU, 1 block/CU”.[^isa70648]

---

## d414eac5 decode pin (2026-08-23)

| Kernel | Now | Still leftover |
|---|---|---|
| `fa_decode_paged_splitk_kernel` | `__launch_bounds__(128)` + `waves_per_eu(4, 8)` | VGPR / hipOccupancy not dumped [^rocm-how-to-hip-cpp-language-extensions-html] |
| `fa_decode_paged_splitk_kernel_256` | `__launch_bounds__(256)` + **same** `(4, 8)` | Wiki CUDA-port for 256-thr is min **8** (`(256,8)`). `(4,8)` is looser min, max 8 = 1 WG/SIMD [^rocm-how-to-hip-cpp-language-extensions-html] |
| `wvSplitKrc_` | gfx950-gated, stub on gfx1030 | no max pin [^wvsplitkrc-na] |
| prefill `fa_prefill_*` 128/256 / splitk / int8 | `__launch_bounds__(N, 1)` | **still the trap** [^rocm-how-to-hip-cpp-language-extensions-html] |

`(4, 8)` is a compiler occupancy *range*, not a runtime query. If decode already sat ≤128 VGPR, +1% is expected. Do not close the occupancy card. Fat-M W4 / ConfigA unchanged.[^extras-fa-rdna2-cu]

`gdn_decode_rdna2` + five `gdn_prefill_*`: all `(2, 4)`, not `(1,1)` (still true at `1dc3bac4`).[^gdn-tip-wpe] kkt stays scalar FMA. wy ~58 KB. delta_h @ `e054854f` is 128-thr / 0 LDS *(historical: at `1dc3bac4` `GDN_THREADS = 256` in `gdn_prefill_delta_h_rdna2.cu`)*. o-kernel @ `77d6fdf8` is BV 64 / ~56 KB LDS (was 32 / ~44) *(historical: at `1dc3bac4` `GDN_BV = 32` and `GDN_LDS_TOTAL_BYTES` = 16384 + 16384 + 8192 + 4096 + 256 = 45312 B, about 44 KiB, i.e. the BV=32 shape)*.[^gdn-tip-o] Not the FA occupancy leftover. See [../kernels/gdn-prefill.md](../../kernels/linear-attn/gdn-prefill.md).[^commit-e054854f][^commit-77d6fdf8]

## 1. `__launch_bounds__` → `amdgpu_waves_per_eu`


HIP does **not** treat the second argument as CUDA `minBlocksPerMultiprocessor`.

HIP docs (`__launch_bounds__(MAX_THREADS_PER_BLOCK, MIN_WARPS_PER_EXECUTION_UNIT)`) and the `amd_hip_runtime.h` macro (ROCm/hip#2521) lower:[^hip-hw-impl][^rocm-how-to-hip-cpp-language-extensions-html][^github-issues-2521]

```c
__attribute__((amdgpu_flat_work_group_size(1, requiredMaxThreadsPerBlock),
               amdgpu_waves_per_eu(minBlocksPerMultiprocessor)))
```

The second argument is passed **verbatim** as `amdgpu_waves_per_eu(N)` = **minimum waves per SIMD32**. Default is already 1.

| Written in source | Lowers to | Meaning on gfx1030 wave32 | If they meant CUDA min-blocks=1 they should have written |
|---|---|---|---|
| `__launch_bounds__(128, 1)` | `flat_work_group_size(1,128)` + `amdgpu_waves_per_eu(1)` | max WG 128; **min 1 wave/SIMD32** (default). VGPR cap ≈ 1024/1 = 256 (file max). | `__launch_bounds__(128, 4)` because `(1 * 128) / 32 = 4` [^rocm-how-to-hip-cpp-language-extensions-html] |
| `__launch_bounds__(256, 1)` | `flat_work_group_size(1,256)` + `amdgpu_waves_per_eu(1)` | max WG 256; **min 1 wave/SIMD32**. Same default VGPR cap (256). Does **not** mean “1 block/CU”. | `__launch_bounds__(256, 8)` because `(1 * 256) / 32 = 8` [^rocm-how-to-hip-cpp-language-extensions-html] |
| `__launch_bounds__(THREADS)` with `THREADS=32` | `flat_work_group_size(1,32)` only (no 2nd arg) | max WG 32; waves/EU defaults to 1 | n/a [^rocm-how-to-hip-cpp-language-extensions-html] |
| no attribute | compiler assumes device-max block (1024) | worse VGPR budget than pinning the real WG size | pin the real size |

**`(256, 1)` on HIP = 1 wave per SIMD32.** That is a *minimum-occupancy* hint, and 1 is the default, so it does **not** force 1-wave occupancy and does **not** encode the “1 block/CU” the LDS comments want. It only pins `maxThreadsPerBlock=256`. The compiler is free to spend up to 256 VGPR/lane. A CUDA-style “please keep enough registers for 1 block of 256” would have been `(256, 8)` = 8 waves/EU = VGPR ≤ 128.

Conversion formula from HIP docs (porting CUDA):[^hip-hw-impl]

```
MIN_WARPS_PER_EXECUTION_UNIT = (MIN_BLOCKS_PER_MULTIPROCESSOR * MAX_THREADS_PER_BLOCK) / warpSize
```

---

## 2. Short table *(historical snapshot of BlivionIaG `perf/rdna2_w4a16`, not the dest tip)*

The launch-bounds column below is the snapshot. At `1dc3bac4` both paged decode kernels carry `amdgpu_waves_per_eu(4, 8)`, not `(N, 1)`, and `sparse_mla_decode_kernel` / `paged_mqa_logits_decode_kernel` are not in dest (DSV4 now uses `csrc/rocm/rdna/dsv4/sparse_mla_decode.cu` and `indexer_mqa_logits.cu`). See the current-state table at the top.[^fa-tip-dec128][^fa-tip-dsv4]

LDS-limited WGs use the 64 KB/WG cap (authors + HIP `MaxSharedMemoryPerBlock`). After the 1 KB ISA granule the rounded allocation is still ≤ 64 KB for every kernel, so **no LDS occupancy-0**. Closest is prefill-256 at 59620 B (5.9 KB headroom; 60416 B after 1 KB round).[^rocm-gpu-arch-specs][^llvm-baseinfo]

| Kernel | `__launch_bounds__` | `amdgpu_waves_per_eu` | WG | waves/WG | LDS B (KiB) | VGPR | Br / Bc / D | split-K | LDS WGs / 64KB | occ-0? [^rocm-how-to-hip-cpp-language-extensions-html] |
|---|---|---|---|---|---|---|---|---|---|---|
| `fa_decode_paged_splitk_kernel` | `(128, 1)` | **1** | 128 | 4 | 33300 (32.52) | not in source | 1 / 64 / 128 | yes (grid.z, max 16) | 1 | no (LDS) |
| `fa_decode_paged_splitk_kernel_256` | **`(256, 1)`** | **1** | 256 | 8 | 33444 (32.66) | not in source | 1 / 32 / 256 | yes | 1 | **VGPR risk** if compiled VGPR is huge; LDS OK |
| `fa_decode_combine_kernel` | none | default 1 | D (128 or 256) | 4 or 8 | `(3*splits+1)*4` = 196 @ splits=16 | not in source | n/a | reduce | many | no |
| `fa_prefill_paged_varlen_kernel_128` | `(128, 1)` | **1** | 128 | 4 | 49364 (48.21) | not in source | 16 / 64 / 128 | no | 1 | no (LDS) |
| `fa_prefill_paged_varlen_kernel_128_short` | **`(256, 1)`** | **1** | 256 | 8 | 45476 (44.41) | not in source | 32 / 32 / 128 | no | 1 | **VGPR risk** (same as other 256,1) |
| `fa_prefill_paged_varlen_kernel_256` | **`(256, 1)`** | **1** | 256 | 8 | **59620 (58.22)** | not in source | 16 / 32 / 256 | no | 1 | **LDS-tight** (5.9 KB left). Not 0. |
| `fa_prefill_paged_varlen_splitk_kernel_128` | `(128, 1)` | **1** | 128 | 4 | 49364 (48.21) | not in source | 16 / 64 / 128 | yes (z = seq*splits) | 1 | no (LDS) |
| `fa_prefill_paged_varlen_splitk_kernel_256` | **`(256, 1)`** | **1** | 256 | 8 | **59620 (58.22)** | not in source | 16 / 32 / 256 | yes | 1 | **LDS-tight** |
| `fa_prefill_*_splitk_reduce_kernel_{128,256}` | none | default 1 | D | 4 or 8 | 0 | not in source | n/a | reduce | n/a | no |
| `sparse_mla_decode_kernel` | `(32)` | default 1 | 32 | 1 | 1168 (1.14) static | comment: **64+64 fp32/thread** (~128–160+) | H=64, D=512 (448+64), 4 heads/CTA | no (16 CTAs/query) | 56 | no. V1 spilled ~1028 fp32/thread; V2 is the live kernel |
| `paged_mqa_logits_decode_kernel<128,64,64,128>` | none | default 1 | 64 | 2 | 49152 (48.00) | not in source | H=64, D=128, Bc=128 | no | 1 | no (LDS) |

**Sage INT8 QK:** **not present** in this tree. No `sage*`, no `qk_int8`, no `sdot4` / `__builtin_amdgcn_sdot4` in the attention kernels. Planned only (research note). Live QK opcode is **`fdot2`** — see §4.

---

## 3. Per-kernel detail *(historical snapshot; decode `(N, 1)` became `(N)` + `waves_per_eu(4, 8)` at `d414eac5` and is still so at `1dc3bac4`)*

### 3.1 Decode D=128 — `fa_decode_paged_splitk_kernel`

```c
__global__ __launch_bounds__(128, 1) void fa_decode_paged_splitk_kernel(...)
```

- Host launch: `dim3 block1(128)`, grid `(num_tokens, H_q, kv_splits)`, `kv_splits ∈ [1,16]`.
- LDS (host formula):

```
HEAD_DIM*2 + BC*HEAD_DIM*2*2 + BC*4 + (THREADS/32+1)*4
= 256 + 16384 + 16384 + 256 + 20
= 33300 B
```

  Layout: `sQ[D] half`, `sK[Bc,D] half`, `sV[Bc,D] half`, `sP[Bc] float`, `sRed[5] float`.
- Live state/thread: `m_i`, `l_i`, `o_acc` (3 fp32) + QK `fdot2` temps. No VGPR attribute.
- QK: `acc = fdot2(q2, k2, acc)` over `d += 2`. PV is scalar `sP[k] * half2float(sV[k,t])`.
- No XOR swizzle (linear `sK[i]`).
- Occupancy: 4 waves/WG. LDS → 1 WG in 64 KB (2 WG/WGP if the second CU’s 64 KB is used). Waves/SIMD ≈ 1 (CU) or 1–2 (WGP with 2 WGs). Far below 16.[^rocm-gpu-arch-specs][^llvm-baseinfo]

### 3.2 Decode D=256 — `fa_decode_paged_splitk_kernel_256`

```c
__global__ __launch_bounds__(256, 1) void fa_decode_paged_splitk_kernel_256(...)
```

- **This is the `(256, 1)` the prompt called out.** HIP meaning: **1 wave/SIMD32 min**, not 1 block/CU. 256 threads = 8 waves. Correct CUDA-style 1-block hint would be `(256, 8)`.
- Host: `THREADS=256`, `BC_256=32`.
- LDS: `512 + 32*256*2*2 + 32*4 + 9*4 = 33444 B`.
- Same algorithm, `fdot2` over 256, no swizzle.
- Occupancy: 8 waves/WG → 2 waves/SIMD in WGP mode for 1 WG. LDS still 1 WG/64 KB. `(256, 1)` lets the compiler use up to 256 VGPR; if it actually does, occupancy stays 1 WG (2 waves/SIMD) — low, not zero. Occupancy-0 would require the compiler to miss the WG (VGPR > 256, or a CU-mode calculator that tries to put all 8 waves on one SIMD).[^rocm-gpu-arch-specs][^llvm-baseinfo]

### 3.3 Decode combine — `fa_decode_combine_kernel`

- No `__launch_bounds__`. Launch `block2(D)` = 128 or 256.[^rocm-how-to-hip-cpp-language-extensions-html]
- LDS: `(3 * kv_splits + 1) * 4` → 196 B at `kv_splits=16`.
- Softmax merge of split partials. Not occupancy-interesting.

### 3.4 Prefill D=128 — `fa_prefill_paged_varlen_kernel_128`

```c
__global__ __launch_bounds__(128, 1) void fa_prefill_paged_varlen_kernel_128(...)
```

- Host LDS:

```
BR*D*2 + BC*D*2*2 + BC*BR*4 + BR*4*3 + BR*D*4 + (T/32+1)*4
= 4096 + 32768 + 4096 + 192 + 8192 + 20
= 49364 B
```

  Kernel pointer chain is `sQ, sK, sV, sP, sM, sL, sO` = **49280 B** live. Host adds one extra `BR` floats + `sRed` (84 B). Comment in file: “≈ 48 KB (fits gfx1030 64 KB per-CU limit with 1 block/CU)”.
- XOR swizzle on sK/sV (see §5).
- QK: `fdot2`. PV: scalar `fmaf` at swizzled V.
- Occupancy: LDS → 1 WG/64 KB. 4 waves/WG.[^rocm-gpu-arch-specs][^llvm-baseinfo]

### 3.5 Prefill D=128 short (q_len < 4096) — `fa_prefill_paged_varlen_kernel_128_short`

```c
__global__ __launch_bounds__(256, 1) void fa_prefill_paged_varlen_kernel_128_short(...)
```

- Local constexpr: `BR=32`, `BC=32`, `THREADS=256`, `D=128`.
- LDS: `8192 + 16384 + 4096 + 384 + 16384 + 36 = 45476 B`.
- Another **`(256, 1)`** → 1 wave/SIMD32. Comment claims “~48 KB”; measured 44.41 KiB.
- Swizzle on (vectorized half2) K/V. Softmax uses 32-lane `__shfl_xor` butterfly per row.
- Occupancy: 8 waves/WG, 1 WG/64 KB.[^extras-fa-rdna2-cu]

### 3.6 Prefill D=256 — `fa_prefill_paged_varlen_kernel_256`

```c
__global__ __launch_bounds__(256, 1) void fa_prefill_paged_varlen_kernel_256(...)
```

- `BC_256=32` “to stay under gfx1030's 64KB shared memory limit”.
- LDS: `8192 + 32768 + 2048 + 192 + 16384 + 36 = 59620 B` (**58.22 KiB**, 5916 B free, 60416 B after 1 KB granule).
- **No swizzle** (linear `sK[i]`). `fdot2` QK, scalar PV.
- Occupancy-0 from LDS: **no**, but this is the tightest tile. One extra `BR*D` fp32 array would die. 2 WGs/WGP still fit in 128 KB (118 KB).[^extras-fa-rdna2-cu]

### 3.7 Prefill split-K 128 / 256

Same `__launch_bounds__` and same host LDS formulas as the non-split twins.[^rocm-how-to-hip-cpp-language-extensions-html]

- Grid.z = `num_seqs * kv_splits`. Each CTA owns a KV slice; writes unnormalized `(O,M,L)`.
- **Split-K 128 does not call `fa_swz_d`** (linear stores), unlike the non-split 128 kernel. Inconsistency in the same file.
- Reduce kernels: no bounds, `block=HEAD_DIM`, `smem=0`.

### 3.8 Sparse MLA decode (DeepSeek V4)

```c
__global__ void __launch_bounds__(THREADS) sparse_mla_decode_kernel(...)  // THREADS=32
```

- Grid `(num_queries, 16)` — 16 CTAs/query, 4 heads/CTA, 1 wave32.[^extras-fa-rdna2-cu]
- Static LDS, 16-byte aligned, double-buffered:

```
s_fp8[2][448]      = 896 B   // FP8 e4m3 OCP K_nope
s_k_rope[2][64]    = 256 B   // bf16
s_scales_raw[2][8] =  16 B   // E8M0
total                1168 B
```

- VGPR (quoted): “Q slices and accumulators are register-resident **(64 + 64 floats/thread)**”. Plus `k_nope[14]`, `k_rope[2]`, `m_i[4]`, `l_i[4]` → ~152 fp32 before addresses. Granule 16 → **~160 VGPR**. Waves/SIMD from VGPR: `1024/160 = 6`. One-wave WG, so ~6 WGs/SIMD, LDS is not the limiter.
- V1 (replaced) “~1028 floats/thread … spilled to local memory” — that *was* an occupancy disaster; not the live kernel.
- `ops.h` still says “2 heads per thread”; the `.cu` header is V2 (4 heads/CTA). Believe the `.cu`.

### 3.9 Paged MQA logits (Lightning Indexer fallback)

- No `__launch_bounds__`. Instantiation `HEAD_DIM=128, N_HEADS=64, BLOCK_THREADS=64, BLOCK_K=128`.[^rocm-how-to-hip-cpp-language-extensions-html]
- LDS: `sizeof(uint16_t)*64*128 + sizeof(float)*64*128 = 16384 + 32768 = 49152 B` exactly 48 KiB.
- Occupancy: 2 waves/WG, 1 WG/64 KB.

### 3.10 Not in this tree

- HEAD_DIM=72 vision prefill: **comment only** (“NO swizzle: 72 isn't a power of 2”). No `__global__` body, not launched.
- HEAD_DIM=64 FA tile: **missing** (research note: Triton hole).
- Sage INT8 QK kernel: **missing**.

---

## 4. Sage INT8 QK — opcode

**There is no Sage INT8 QK kernel** on this snapshot / on `rdna2_extras`. `ops.h` registers only FA2 fp16, sparse MLA, and paged MQA logits. Repo-wide search of the downloaded ROCm sources found no `sage`, `qk_int8`, `sdot4`, `__builtin_amdgcn_sdot4`, or `v_dot4c`.

What the live attention paths actually issue:

**FA2 QK (every `fa_*` kernel that scores):**

```c
__device__ __forceinline__ float fdot2(half2 q, half2 k, float acc) {
  return __builtin_amdgcn_fdot2(q, k, acc, false);
}
// ...
acc = fdot2(q2, k2, acc);   // V_DOT2_F32_F16, 2×fp16 FMA, fp32 accum
```

File header: “V_DOT2_F32_F16 intrinsic: 2 fp16 multiply-adds per instruction.”

**Sparse MLA QK:** FP8 e4m3 → half via `__hip_cvt_fp8_to_halfraw(..., __HIP_E4M3)`, scale by `exp2f(E8M0-127)`, then **scalar `float` mul-add**. No `sdot4`, no `fdot2`.

```c
__half_raw r = __hip_cvt_fp8_to_halfraw(s_fp8[buf][ch], __HIP_E4M3);
k_nope[j] = __half2float(r) * sc;
// ...
partial += q_nope[hh][j] * k_nope[j];
```

**Paged MQA logits QK:** FP8 → fp16 bits, then **scalar float** after `__half2float`:

```c
dot += __half2float(q_half) * __half2float(k_half);
```

**W8A16-FP8 GEMM** (not attention; `ops.h` comment only): “Per-tile FP8 (E4M3) -> fp16 dequant via 256-entry LUT, then `v_dot2_f32_f16`.” Still fdot2 after dequant, not sdot4.

Research note `10-fa-dispatch-sage-head64.md` says Sage INT8 QK via **sdot4** is a *future prefill* idea (IU8 pipe, 512 ops/clock/CU). It is not implemented. If/when it is, the intrinsic to look for is `__builtin_amdgcn_sdot4` → `V_DOT4_I32_I8`. Today QK is **fdot2 after fp16**, or **float FMA after FP8 dequant**.

---

## 5. Bank-conflict / padding

Visible in `fa_rdna2.cu` *(historical snapshot; the file was split at `315fcb70`)*:

```c
// XOR swizzle for sK/sV shared-memory indexing to reduce LDS bank conflicts.
// Pattern: d_swizzled = d ^ ((k & 7) << 4). For HEAD_DIM=128 / RDNA2 64-bank
// LDS, this shifts access patterns so 32-thread lanes reading different rows
// (k) but the same column (d) hit distinct banks rather than colliding on one.
// Smem cost: zero (same storage layout, remapped indexing on read & write).
__device__ __forceinline__ int fa_swz_d(int d, int k) {
  return d ^ ((k & 7) << 4);
}
```

| Kernel | Swizzle? |
|---|---|
| decode 128 / decode 256 | **no** — linear `sK[i]` |
| prefill 128 (non-split) | **yes** — store/load `fa_swz_d(d, k)` |
| prefill 128 short | **yes** — half2 store at swizzled even-d |
| prefill 256 (non-split and split-K) | **no** |
| prefill 128 split-K | **no** (same tile as swizzled non-split; regression / incomplete port) |
| D=72 comment | “NO swizzle: 72 isn't a power of 2 so XOR swizzle bits would alias” |
| sparse MLA | 16-byte `__align__(16)` on the three static arrays; no bank pad. Double-buffer only. |
| paged MQA | no pad / no swizzle. `q_shared[h,d]` then `partial[h, BLOCK_K]`. |

No column-padding (`D+1` / `D+8`) anywhere. Swizzle is index remap, zero extra LDS.

ISA LDS allocations are 1 KB granules, so HIP-reserved 33300 → 33792, 49364 → 50176, 59620 → 60416. Still 1 WG in 64 KB.

---

## 6. Occupancy estimate (16 waves/SIMD, 1024 VGPR, granule 16, 64 KB/WG)

Assumptions: wave32, WGP mode (4 SIMD32), one WG’s waves spread across the WGP. LDS pool quoted both as 64 KB (author “per-CU”) and 128 KB (WGP).[^rocm-gpu-arch-specs][^llvm-baseinfo]

| Kernel | waves/WG | LDS WGs @64KB | LDS WGs @128KB WGP | waves/SIMD if 1 WG | waves/SIMD if 2 WG/WGP | VGPR-limited waves/SIMD | Bound [^rocm-gpu-arch-specs][^llvm-baseinfo] |
|---|---|---|---|---|---|---|---|
| decode 128 | 4 | 1 | 2 | 1 | 2 | unknown (likely ≫ 2; decode state is tiny) | **LDS** → 2/16 = 12.5% |
| decode 256 | 8 | 1 | 2 | 2 | 4 | unknown; `(256,1)` allows 256 VGPR → 4 waves max | **LDS** (or VGPR if ≥128) |
| prefill 128 / splitk 128 | 4 | 1 | 2 | 1 | 2 | unknown | **LDS** → 12.5% |
| prefill 128 short | 8 | 1 | 2 | 2 | 4 | unknown | **LDS** |
| prefill 256 / splitk 256 | 8 | 1 | 2 (118 KB) | 2 | 4 | unknown | **LDS-tight** |
| combine / reduce | 4–8 | many | many | 1–2 | — | low | not interesting |
| sparse MLA | 1 | 56 | 56 | 1 / WG | VGPR ~6 | **~6 / 16 = 37.5%** | **VGPR** |
| paged MQA | 2 | 1 | 2 | 0.5–1 | 1 | unknown | **LDS** |

**Occupancy-0 flags**

1. **LDS > 64 KB:** none. Worst is 59620 B.[^rocm-gpu-arch-specs][^llvm-baseinfo]
2. **`(256, 1)` VGPR blow-up:** four kernels (`decode_256`, `prefill_128_short`, `prefill_256`, `prefill_splitk_256`). The hint does not *cause* occ-0; it *fails to prevent* a 256-VGPR compile. A 256-thread WG at 256 VGPR still places 1 WG in WGP mode (2 waves × 256 = 512 ≤ 1024). Occ-0 needs VGPR > 256 (compile fail / spill) or a tool that requires all 8 waves on one SIMD (`1024/align(vgpr,16) < 8`). hip-craft notes a **203 VGPR / 256-thread** tile reported occ-0 on gfx1030 in that accounting — **unverified here** (no resource dump). Treat `(256, 1)` as “unpinned occupancy”, not as a 1-block guarantee.
3. **MLA V1 (dead):** 1028 fp32/thread would be occ-0 / scratch. V2 is fine.
4. **Wanted “1 block/CU”** is achieved by LDS size, not by `__launch_bounds__(*, 1)`.[^rocm-how-to-hip-cpp-language-extensions-html]

Recommended pin if they actually want the LDS-era 1–2 WG occupancy *and* a VGPR cap that matches it:

```c
// 256-thread FA tiles: 8 waves, 2 waves/SIMD at 1 WG/WGP → ask for 2..4
__launch_bounds__(256, 2)   // HIP: min 2 waves/EU, VGPR ≤ 256 (file cap)
// or, if they really meant CUDA minBlocks=1:
__launch_bounds__(256, 8)   // min 8 waves/EU, VGPR ≤ 128 — compile may fail if the kernel needs more
```

Do not keep `(256, 1)` under the belief it means 1 block/CU.

---

## Sources



- https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/fa_rdna2.cu
- https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/sparse_mla_rdna2.cu
- https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/indexer_paged_mqa_rdna2.cu
- https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/ops.h
- HIP `__launch_bounds__`: https://rocm.docs.amd.com/projects/HIP/en/docs-6.3.1/how-to/hip_cpp_language_extensions.html (second arg = `MIN_WARPS_PER_EXECUTION_UNIT`; CUDA port formula)
- Macro lowering: https://github.com/ROCm/hip/issues/2521
- Live branch: `rdna2_extras` @ `0fdb1884cb` (FA pins unchanged: decode `(4, 8)`, prefill `(N, 1)`).
- Snapshot tree listing: `GET /repos/BlivionIaG/vllm/git/trees/perf/rdna2_w4a16?recursive=1` SHA `9ac015d0…`

---

Footnotes:

[^rocm-how-to-hip-cpp-language-extensions-html]: HIP C++ language extensions — HIP 6.3.42133 Documentation. https://rocm.docs.amd.com/projects/HIP/en/docs-6.3.1/how-to/hip_cpp_language_extensions.html (checked 2026-10-11)
[^commit-8f2583d2]: opengfx1030/vllm-rdna commit `8f2583d2c6e4`. https://github.com/opengfx1030/vllm-rdna/commit/8f2583d2c6e49664c59c490d9843f6265f79b90a (exists, verified via GitHub API 2026-10-11)
[^hip-hw-impl]: ROCm HIP docs, "Hardware implementation". https://rocm.docs.amd.com/projects/HIP/en/latest/understand/hardware_implementation.html (checked 2026-10-11)
[^commit-0fdb1884]: opengfx1030/vllm-rdna commit `0fdb1884cb97`. https://github.com/opengfx1030/vllm-rdna/commit/0fdb1884cb9705f2c45653afb3c0e1bf1d1b462b (exists, verified via GitHub API 2026-10-11)
[^commit-07ebb0d6]: opengfx1030/vllm-rdna commit `07ebb0d6b13c`. https://github.com/opengfx1030/vllm-rdna/commit/07ebb0d6b13cf6fa47cad7db894a69e18e7420f4 (exists, verified via GitHub API 2026-10-11)
[^commit-f263172a]: opengfx1030/vllm-rdna commit `f263172a45b5`. https://github.com/opengfx1030/vllm-rdna/commit/f263172a45b55f78cdfa1b4fef4b3be5c2aad09c (exists, verified via GitHub API 2026-10-11)
[^commit-77d6fdf8]: opengfx1030/vllm-rdna commit `77d6fdf801f8`. https://github.com/opengfx1030/vllm-rdna/commit/77d6fdf801f8618a66dee12e6df14d983b530b33 (exists, verified via GitHub API 2026-10-11)
[^commit-d414eac5]: opengfx1030/vllm-rdna commit `d414eac51b3a`. https://github.com/opengfx1030/vllm-rdna/commit/d414eac51b3aec9bffe871457339e00341805185 (exists, verified via GitHub API 2026-10-11)
[^raw-rocm-fa-rdna2-cu]: raw.githubusercontent.com/BlivionIaG/vllm/rdna2_extras/csrc/rocm/fa_rdna2.cu. https://raw.githubusercontent.com/BlivionIaG/vllm/rdna2_extras/csrc/rocm/fa_rdna2.cu (checked 2026-10-11)
[^extras-fa-rdna2-cu]: `csrc/rocm/fa_rdna2.cu`, opengfx1030/vllm-rdna rdna_extras at 1dc3bac4 (2026-10-11 tip); the page may describe an older commit named inline. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu
[^raw-rocm-fa-rdna2-cu-2]: BlivionIaG/vllm `csrc/rocm/fa_rdna2.cu` @ `3baecdb5` (archive; historical snapshot; dest copy at 1dc3bac4 is cited in the current-state table). https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/fa_rdna2.cu (checked 2026-10-11)
[^raw-rocm-sparse-mla-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/sparse_mla_rdna2.cu` @ `3baecdb5` (archive; historical, absent on dest at 1dc3bac4). https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/sparse_mla_rdna2.cu (checked 2026-10-11)
[^raw-rocm-indexer-paged-mqa-rdna2-cu]: BlivionIaG/vllm `csrc/rocm/indexer_paged_mqa_rdna2.cu` @ `3baecdb5` (archive; historical, absent on dest at 1dc3bac4). https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/indexer_paged_mqa_rdna2.cu (checked 2026-10-11)
[^raw-rocm-ops-h]: BlivionIaG/vllm `csrc/rocm/ops.h` @ `3baecdb5` (archive; historical). https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/ops.h (checked 2026-10-11)
[^extras-sparse-mla-rdna2-cu]: `csrc/rocm/sparse_mla_rdna2.cu` on BlivionIaG/vllm `perf/rdna2_w4a16` (archive overlay, historical snapshot), pinned to the branch head `3baecdb5` (last commit 2026-08-21). Not present on dest `rdna_extras` at `1dc3bac4`. https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/sparse_mla_rdna2.cu
[^extras-indexer-paged-mqa-rdna2-cu]: `csrc/rocm/indexer_paged_mqa_rdna2.cu` on BlivionIaG/vllm `perf/rdna2_w4a16` (archive overlay, historical snapshot), pinned to the branch head `3baecdb5` (last commit 2026-08-21). Not present on dest `rdna_extras` at `1dc3bac4`. https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/indexer_paged_mqa_rdna2.cu
[^extras-ops-h]: `csrc/rocm/ops.h` on BlivionIaG/vllm `perf/rdna2_w4a16` (archive overlay, historical snapshot), pinned to the branch head `3baecdb5` (last commit 2026-08-21). Dest has its own `csrc/rocm/ops.h` at `1dc3bac4` (https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/ops.h); this footnote is the snapshot file. https://github.com/BlivionIaG/vllm/blob/3baecdb516cb969a9ae5a24eadf345dde7b54724/csrc/rocm/ops.h
[^llvm-amdgpuusage]: LLVM User Guide for AMDGPU Backend (AMDGPUUsage). https://llvm.org/docs/AMDGPUUsage.html (checked 2026-10-11)
[^isa70648]: AMD "RDNA 2" Instruction Set Architecture Reference Guide, doc 70648, 2020-11-30. https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture (checked 2026-10-11)
[^commit-e054854f]: opengfx1030/vllm-rdna commit `e054854f239b`. https://github.com/opengfx1030/vllm-rdna/commit/e054854f239b139b8bec5991345056b49315735d (exists, verified via GitHub API 2026-10-11)
[^github-issues-2521]: __launch_bounds__ lowers to the wrong thing. · Issue #2521 · ROCm/hip. https://github.com/ROCm/hip/issues/2521 (checked 2026-10-11)

## 8. Compiled resource dump (2026-08-24) — the missing data

Extracted from the built `_rocm_C.abi3.so` (`.hip_fatbin` section, gfx1030 code objects, `NT_AMDGPU_METADATA` parsed with pyelftools + msgpack) on a 4× V620 reference build, venv-7.14.0. **Replaces the VGPR estimates in the tables above with real compiled numbers.** LDS comes from the host `size_t smem` formulas (kernels use dynamic `extern __shared__`, so metadata `.group_segment_fixed_size` = 0).[^llvm-amdgpuusage]

| Kernel | launch bounds | wg | **VGPR** | spill | SGPR | LDS B (host) | VGPR waves/SIMD | LDS WGs/64KB | binding [^rocm-gpu-arch-specs][^llvm-baseinfo] |
|---|---|---|---:|---:|---:|---:|---:|---:|---|
| `fa_decode_paged_splitk_kernel` | `(128)` + `(4,8)` | 128 | 41–43 | 0 | 42–52 | 33300 | ~21 | 1 | **LDS** |
| `fa_decode_paged_splitk_kernel_256` | `(256)` + `(4,8)` | 256 | 40–42 | 0 | 42–50 | 33444 | ~21 | 1 | **LDS** |
| `fa_decode_combine_kernel` | none | D | 17 | 0 | 20 | 196 | 32 | many | — |
| `fa_prefill_paged_varlen_kernel_128` | `(128, 1)` | 128 | **110–111** | 0 | 94 | 49364 | 9 | 1 | **LDS** |
| `fa_prefill_paged_varlen_kernel_128_short` | `(256, 1)` | 256 | **100** | 0 | 64 | 45476 | 10 | 1 | **LDS** |
| `fa_prefill_paged_varlen_kernel_256` | `(256, 1)` | 256 | 47–49 | 0 | 63 | 59620 | 21 | 1 | **LDS-tight** |
| `fa_prefill_paged_varlen_splitk_kernel_128` | `(128, 1)` | 128 | 47 | 0 | 97 | 49364 | 21 | 1 | **LDS** |
| `fa_prefill_paged_varlen_splitk_kernel_256` | `(256, 1)` | 256 | 46 | 0 | 66 | 59620 | 21 | 1 | **LDS-tight** |
| `fa_prefill_paged_varlen_splitk_kernel_int8_128` | `(128, 1)` | 128 | 60 | 0 | 107 | — | 17 | 1 | **LDS** |
| `fa_prefill_paged_varlen_splitk_kernel_int8_256` | `(256, 1)` | 256 | 63 | 0 | 73 | — | 16 | 1 | **LDS** |
| `fa_prefill_paged_varlen_splitk_reduce_kernel_{128,256}` | none | 1024 | 14 | 0 | 26 | 0 | 32 | many | — |

(Adjacent reference: `gdn_decode_rdna2` 76 VGPR/0 spill, `gdn_prefill_prep` 145/0, `gdn_prefill_kkt` 255/0 @ 16 KB LDS, `gdn_prefill_solve_wy` 125/0 @ 59392 B LDS, `gdn_prefill_delta_h` 182/0, `gdn_prefill_o` 256+110 spill @ 444 B scratch.) (unsourced)

### Conclusion: the `(N, 1)` trap is empirically inert

1. **The predicted VGPR blow-up did not materialize.** Every prefill kernel compiles at ≤111 VGPR with **zero spills**. The loose `(N, 1)` cap did not cause the compiler to over-allocate registers. VGPR-limited occupancy is 9–21 waves/SIMD — never the binding constraint. (unsourced)

2. **LDS is the sole occupancy limiter.** All FA tiles reserve 33–60 KB → exactly **1 workgroup per 64 KB CU budget**, independent of the launch-bounds pin. Occupancy is 1–2 waves/SIMD (12.5–25% of the 16-wave model) and no `__launch_bounds__` argument can change that.[^rocm-how-to-hip-cpp-language-extensions-html]

3. **The decode `(4, 8)` flip was occupancy-neutral.** Decode compiles at 40–43 VGPR — the `(4,8)` VGPR≤128 cap was never binding. The observed +1% on Qwen3.8-27B-AWQ 16k/1k TP=4 is noise, as the merge note already suspected.

4. **Prefill-256's "LDS-tight" is real but harmless.** 59,620 B leaves ~4.4 KB headroom to 64 KB; after the 1 KB ISA granule it rounds to 60,416 B. Never >64 KB, never occupancy-0.

5. **The only lever that could move FA occupancy is an LDS-tile shrink** (smaller BR/BC), which is a kernel restructure with real correctness/perf risk — not a launch-bounds edit. As written, the prefill `(N, 1)` is semantically wrong per HIP docs (§1) but **functionally identical** to `(N)` on this silicon. Cleaning it to `(N)` (or `(N, 2)` for the 256-thr tiles) is zero-risk documentation hygiene; expecting it to change measured throughput would be wrong.[^hip-hw-impl]

**Card resolution**: dump done, conclusion above. No FA patch on `rdna2_extras` — the ticket's premise ("128-thr prefill is the one that can actually move") is not supported by the compiled data; LDS binds all tiles equally.
[^llvm-baseinfo]: LLVM AMDGPUBaseInfo.cpp (IsaInfo), main snapshot eb61ef62df4f. https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp (checked 2026-10-11)
[^rocm-gpu-arch-specs]: ROCm docs 7.2.4, "GPU architecture specifications" (Radeon PRO V620 row: gfx1030, 32 GiB, 72 CU, wave 32/64, LDS 128 KiB, Infinity Cache 128 MiB, L2 4 MiB, GL1 128 KiB, L0 vector 16 KiB, L0 scalar 16 KiB, L0 instruction 32 KiB, VGPR file 512 KiB). https://rocm.docs.amd.com/en/docs-7.2.4/reference/gpu-arch-specs.html (checked 2026-10-11)
[^fa-tip-dec128]: `fa_decode_paged_splitk_kernel` attributes, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L283-L284
[^fa-tip-dec256]: `fa_decode_paged_splitk_kernel_256` attributes, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L535-L536
[^fa-tip-gqa-dec]: `fa_decode_paged_splitk_gqa_kernel_256` attributes, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L776
[^fa-tip-prefill]: prefill kernels `__launch_bounds__(128|256, 1)` at L1054, L1272, L1527, L1819, L2088, L2447, L2695 and GQA prefill L3810 of `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L3810
[^fa-tip-cache]: `reshape_and_cache_*_rdna2_kernel` attributes, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L4554
[^fa-tip-platform]: `VLLM_USE_RDNA2_FA=1` pins `RDNA_ATTN`, `vllm/platforms/rocm.py`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/platforms/rocm.py#L1134-L1149
[^fa-tip-envs]: `VLLM_USE_RDNA2_FA` default `"False"`, `vllm/envs.py`, dest at 1dc3bac4 (the type annotation at L165 says `bool = True`; the lambda default is what is read). https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/envs.py#L1439-L1444
[^fa-tip-gqa-gate]: `fa_gqa_decode_enabled()` and the GQA decode dispatch comment, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L2937-L2943 and https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L3061-L3068
[^fa-tip-launcher]: `ATTN=${ATTN:-fa}` and `rdna_select_attention "$ATTN"`, `tools/rdna/serve_rdna.sh`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_rdna.sh#L146 and https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_rdna.sh#L234-L238
[^fa-tip-select]: `rdna_select_attention()` exports `VLLM_USE_RDNA2_FA=1` and `VLLM_FA_RDNA2_GQA_DECODE=${VLLM_FA_RDNA2_GQA_DECODE:-1}`, `tools/rdna/rdna_launcher_common.sh`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/rdna_launcher_common.sh#L106-L119
[^fa-tip-dsv4]: DSV4 HIP kernels `csrc/rocm/rdna/dsv4/` (`sparse_mla_decode.cu`, `indexer_mqa_logits.cu`, `kv_insert.cu`, `mhc.cu`), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/tree/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna/dsv4
[^fa-tip-recipes]: `ATTN=` lines in `tools/rdna/recipes/*.env` (flashnext.env L27, flashnext-mtp0.env L18, flashnext-mtp2.env L18, 27b-awq.env L26, 27b-exl3.env L18, full.env L19 and L35, dsv4-flash.env L30), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/tree/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/recipes
[^gdn-tip-wpe]: `__launch_bounds__(…) __attribute__((amdgpu_waves_per_eu(2, 4)))` on `gdn_decode_rdna2.cu` L53-L54, `gdn_prefill_delta_h_rdna2.cu` L67-L68 (`GDN_THREADS = 256` at L47), `gdn_prefill_kkt_rdna2.cu` L41-L42, `gdn_prefill_o_rdna2.cu` L193-L194, `gdn_prefill_prep_rdna2.cu` L84-L85, `gdn_prefill_solve_wy_rdna2.cu` L127-L128, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L47-L68
[^gdn-tip-o]: `GDN_BV = 32` (L51) and the LDS byte constants (L66-L77) in `csrc/rocm/gdn_prefill_o_rdna2.cu`, dest at 1dc3bac4; this file arrived in the v0.31.0 port commit `00ac7eec6577c7c050795e4b0dbf37c2191169d8` ("RDNA2 HIP kernel library and op bindings"). https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/gdn_prefill_o_rdna2.cu#L51-L77
[^t32-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123), "[ROCm][RDNA2] Upgrade fa_rdna2 prefill: 2D register tiling, double buffering, Wave32 ping-pong, sdot4 PV, L3 swizzle (#256)", committed 2026-12-04 07:21 Europe/Paris; range [`f860168a...32d4cd85`](https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123) (1 commit: `csrc/rocm/fa_rdna2.cu` +996/−302, `csrc/rocm/int8_fp16_kv_cache.cu` +443/−189, `csrc/rocm/int8_kv_layout_common.cuh` +33, `tests/kernels/attention/test_fa_rdna2_writer_layout.py`; nothing under `vllm/`). Read 2026-12-04 ~09:50 Paris (`git fetch`, `git show` / `git diff` only).
[^t32-fa-host]: `fa_rdna2_prefill_paged_varlen_gqa_impl` grid and smem formula @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:5076-5119](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5076-L5119)
[^t32-pr]: PR [#256](https://github.com/opengfx1030/vllm-rdna/pull/256) body (head `7e2c981993` vs base `1f74ef02f3`; `csrc/rocm/fa_rdna2.cu`, `int8_fp16_kv_cache.cu` and `int8_kv_layout_common.cuh` are identical at `1f74ef02` and `f860168a8418fb6054deb66e6e1b35cc99597005`), "Kernel-by-Kernel Before vs After" table (ROCm 7.14.0 `clang++ -Rpass-analysis=kernel-resource-usage`) and "Claims" 1–5; squash-merged as `32d4cd8589dc655794d33ea8959e54f16069f123`.
[^t57-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`315fcb7045283f8be0ee1697e64d4ca18f971042`](https://github.com/opengfx1030/vllm-rdna/commit/315fcb7045283f8be0ee1697e64d4ca18f971042), "[ROCm][FA-RDNA2] Split TUs, KVStorageTraits policy, and frozen RdnaAttnConfig (#257)", committed 2026-12-04 12:39 Europe/Paris (git); one commit on top of [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/CMakeLists.txt); range [`32d4cd85...315fcb70`](https://github.com/opengfx1030/vllm-rdna/compare/32d4cd8589dc655794d33ea8959e54f16069f123...315fcb7045283f8be0ee1697e64d4ca18f971042). Read 2026-12-04 ~13:05 Paris (`git fetch`). 18 files: `csrc/rocm/fa_rdna2.cu` removed (−6,298), `fa_rdna2_{cache,decode,int4,legacy,prefill}.cu`, `fa_rdna2_{common,kv_traits,prefill_gqa}.cuh` added, `int8_fp16_kv_cache.cu`, `ops.h`, `CMakeLists.txt`, `vllm/envs.py`, `rdna_attn.py`, two tests, two benchmark files.
[^t57-pr]: PR [#257](https://github.com/opengfx1030/vllm-rdna/pull/257) body ("Claims" 1 to 4 and the "Kernel-by-Kernel Before vs After" table; ROCm 7.14 `llvm-readobj --notes` counts, PR head `9adf159cc4` / `cbcaa04143`, base `7e2c981993` = #256): D = 256 FP16/BF16 prefill `256 VGPR / 33–27 spills / 136–112 B scratch` → `116–127 VGPR / 0 spills / 0 B scratch` (SlotInnermostV 116, SymmetricX8 123 FP16 / 119 BF16, Generic 127); D = 128 `209–254 VGPR, 0 spills, 0 B scratch`; decode and INT4 kernels `0 spills, 0 B scratch`. The PR's TF/s, speedup and end-to-end percentages are not quoted on this wiki.
[^t57-box]: Box device-only compile, 2026-12-04 Paris: Debian `hipcc` 5.7.1 / clang 17.0.6, `hipcc --offload-arch=gfx1030 -O3 --cuda-device-only -c -std=c++20 -D__HIP_PLATFORM_AMD__ -save-temps -Rpass-analysis=kernel-resource-usage`; the GQA prefill set was repeated at `-O2` (the default `RelWithDebInfo` build does not put `fa_rdna2_*.cu` on the per-file `-O3` list) with the same spill state (0) and VGPR within 1 of the `-O3` figures. The harness is the device part of each translation unit at `315fcb7045283f8be0ee1697e64d4ca18f971042` (host launchers stripped, torch stubbed, `hip/hip_bfloat16.h` shimmed to `hip/hip_bf16.h` for hipcc 5.7) with explicit instantiations of: `fa_prefill_paged_varlen_gqa_kernel` for all 7 traits × 6 geometries (42), `fa_decode_paged_splitk_kernel` for 4 traits × D = 128 / 256, `fa_decode_paged_splitk_int4_reg_kernel` D = 128 / 256, the non-template legacy kernels, and `int8_prefill_paged_varlen_gqa_kernel` / `int8_decode_paged_splitk_kernel`. The before column for the GQA prefill and INT8 prefill is the same harness at `32d4cd8589dc655794d33ea8959e54f16069f123` (recorded 2026-12-04 at `32d4cd85`); the before column for decode and legacy kernels was compiled now from `csrc/rocm/fa_rdna2.cu` at `32d4cd8589dc655794d33ea8959e54f16069f123` with the same flags. Not the dest compiler (ROCm 7.14.0, see toolchain/pin/README.md), so VGPR counts differ from the PR's; ISA counts are static instruction counts in the `.s` (`v_dot2c_f32_f16` counted as `fdot2`), not executed counts. Output kept on the box under `/home/box/wikiclones/work-315fcb70/harness/`.
[^t57-gqa-k]: `fa_prefill_paged_varlen_gqa_kernel<HEAD_DIM, HEADS_PER_CTA, BR_STEP, Traits>` @ `315fcb7045283f8be0ee1697e64d4ca18f971042`: [csrc/rocm/fa_rdna2_prefill_gqa.cuh:24-35](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_prefill_gqa.cuh#L24-L35) (`__launch_bounds__(256, 1)`, no `waves_per_eu`); RAST_Q = 4 swizzle [csrc/rocm/fa_rdna2_prefill_gqa.cuh:69-82](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_prefill_gqa.cuh#L69-L82); dynamic LDS carve-up `extern __shared__` [csrc/rocm/fa_rdna2_prefill_gqa.cuh:118-124](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_prefill_gqa.cuh#L118-L124).
[^t57-dec]: Decode @ `315fcb7045283f8be0ee1697e64d4ca18f971042`: gate `fa_gqa_decode_enabled()` (`std::getenv("VLLM_FA_RDNA2_GQA_DECODE")`, true only for `"1"`) [csrc/rocm/fa_rdna2_decode.cu:22-28](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu#L22-L28); unified `fa_decode_paged_splitk_kernel<HEAD_DIM, BC_LOC, Traits>` with `__launch_bounds__(HEAD_DIM)` + `amdgpu_waves_per_eu(4, 8)` [csrc/rocm/fa_rdna2_decode.cu:30-35](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu#L30-L35); `fa_decode_paged_splitk_gqa_kernel_256` `__launch_bounds__(256)` L168; combine kernel L367 and launcher L446; `launch_fp16_decode` (LDS `D·2 + BC·(D+8)·4 + BC·4 + (THREADS/32+1)·4`) [csrc/rocm/fa_rdna2_decode.cu:418-444](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu#L418-L444); FP16 layout pick (`slot_innermost_v` only, no SymmetricX8 in decode) and the GQA-decode branch (`num_tokens·H_kv >= 4`, `slot_innermost_v`, `1 < G <= 8`) [csrc/rocm/fa_rdna2_decode.cu:556-621](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu#L556-L621); INT4 fallback launches [csrc/rocm/fa_rdna2_decode.cu:458-490](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_decode.cu#L458-L490).
[^t57-i4]: INT4 TU @ `315fcb7045283f8be0ee1697e64d4ca18f971042`: register-streaming decode `fa_decode_paged_splitk_int4_reg_kernel<HEAD_DIM>` `__launch_bounds__(128)` + `waves_per_eu(4, 8)` [csrc/rocm/fa_rdna2_int4.cu:25-40](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_int4.cu#L25-L40); `M_partial` ×ln 2 at L302; `fa_int4_prefill_launch` (BC = 32 tile, LDS formula as GQA) [csrc/rocm/fa_rdna2_int4.cu:308-341](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_int4.cu#L308-L341); `fa_rdna2_paged_int4_fp16_block` entry, reg-kernel launches and prefill dispatch [csrc/rocm/fa_rdna2_int4.cu:343-490](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_int4.cu#L343-L490).
[^t57-leg]: Legacy TU @ `315fcb7045283f8be0ee1697e64d4ca18f971042`: header ("Quarantined non-default prefill fallbacks (GQA_MODE != \"subgroup\") and test-only legacy INT8 per-(token, head) ops") [csrc/rocm/fa_rdna2_legacy.cu:1-5](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_legacy.cu#L1-L5); FP16-only `fa_prefill_paged_varlen_kernel_128` L19 (`__launch_bounds__(128, 1)`) and `_256` L491 (`(256, 1)`); entries `fa_rdna2_prefill_paged_varlen` L1998, `_short` L2119, `_splitk` L2201; INT8 per-token writer `reshape_and_cache_int8_rdna2` L2537. Cache TU: `reshape_and_cache_flash_rdna2_kernel` `__launch_bounds__(128, 4)` [csrc/rocm/fa_rdna2_cache.cu:14-45](https://github.com/opengfx1030/vllm-rdna/blob/315fcb7045283f8be0ee1697e64d4ca18f971042/csrc/rocm/fa_rdna2_cache.cu#L14-L45) (body differs from `32d4cd8589dc655794d33ea8959e54f16069f123` only by brace style).
[^wvsplitkrc-na]: dest `csrc/rocm/skinny_gemms.cu` @ `a63a6b0010fd4e761fb14393e32d3491f4a1460b`: L1364 `#if defined(__gfx950__)`, L1368-L1369 `amdgpu_waves_per_eu(1, 1)` on `wvSplitKrc_`; L1840-L1848 `#else` `UNREACHABLE_CODE` stub with no attribute and no `launch_bounds`; L1849 stale `#endif  // defined(__HIP__GFX9__)` comment. https://github.com/opengfx1030/vllm-rdna/blob/a63a6b0010fd4e761fb14393e32d3491f4a1460b/csrc/rocm/skinny_gemms.cu#L1364-L1369 ; https://github.com/opengfx1030/vllm-rdna/blob/a63a6b0010fd4e761fb14393e32d3491f4a1460b/csrc/rocm/skinny_gemms.cu#L1840-L1849
