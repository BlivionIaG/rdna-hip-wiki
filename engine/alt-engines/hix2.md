---
title: "hix2 — Zig + KFD AQL engine, kernels occupancy and ISA pass (738fdd2e)"
updated: 2026-12-08
sources:
  - https://github.com/BlivionIaG/hix2/commit/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/README.md
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/build.zig
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/Dockerfile
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/check_isa.py
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_mega_sync.h
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/inkling2_megakernel.hip
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/qwen4_megakernel.hip
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/p2p_allreduce.hip
  - https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/loader/model_config.zig
  - https://github.com/BlivionIaG/hix2/actions/runs/48040860177
  - https://github.com/BlivionIaG/hix2/releases/tag/v0.2.0
  - https://github.com/BlivionIaG/hix2/pull/64
---
# hix2 — Zig + KFD AQL engine, kernels occupancy and ISA pass

Date: 2026-12-08. Engine review of [BlivionIaG/hix2](https://github.com/BlivionIaG/hix2) at `738fdd2e` (committed 2026-12-08 21:27 Paris).[^hx-tip] Read-only pass over `kernels/`: inventory, per-kernel occupancy, DOT and cross-lane use, and the two persistent decode megakernels. Occupancy first. This page quotes no tok/s of our own; the README's throughput table is not reproduced here.

hix2 is Blivion's own engine, **not** the vLLM `rdna_extras` port and not a hippih/hipfire peer. It is Zig 0.17.1, drives `/dev/kfd` AQL queues directly with no ROCm runtime, and loads ahead-of-time Wave32 code objects.[^hx-readme-intro] Sibling pages: [alt-engines.md](alt-engines.md), [hippih.md](hippih.md), [hipfire.md](hipfire.md). Silicon background: [occupancy-dump.md](../../silicon/occupancy/occupancy-dump.md), [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md), [sgpr-occupancy.md](../../silicon/occupancy/sgpr-occupancy.md), [scratch-occupancy.md](../../silicon/occupancy/scratch-occupancy.md), [wgp-cu-mode-occupancy.md](../../silicon/occupancy/wgp-cu-mode-occupancy.md), [spin-hwq-occupancy.md](../../silicon/occupancy/spin-hwq-occupancy.md).

## Verdict

- **Tip.** `738fdd2e`. `origin/main` has since moved to `bc805286` (docs only, README + BENCHMARKS, 2026-12-08 21:39 Paris); `kernels/`, `build.zig`, `Dockerfile`, `abi/` and `src/` are byte-identical.[^hx-later]
- **Real compiler numbers exist and are the primary ones.** No `.hsaco`/`.co` is committed. The CI `isa-audit-matrix (gfx1030)` job printed VGPR / SGPR / LDS / scratch / waves-per-SIMD for **all 163 `__global__` kernels** from code objects built by `rocm/dev-ubuntu-24.04:7.2.4` clang.[^hx-ci] Its head `5309d309` has no diff against `738fdd2e` in `kernels/`, `build.zig`, `Dockerfile`. Every VGPR / SGPR / LDS / scratch / w/SIMD value below without a `c17` label comes from that job; WG/WGP is derived from it.
- **README "0 B register scratch" holds at 7.2.4** for 163 / 163 gfx1030 kernels, with two limits (below): the gate reads only `private_segment_fixed_size`, and spill counts are not gated.
- **Megakernels** (Inkling-2, Qwen4): 256-thread WGs, 8 waves, **4 WG/WGP** (9 waves/SIMD from VGPR 104 / 109), grid = KFD CU count (72 on V620), grid-wide ticket barrier with no timeout. Co-residency is assumed, not enforced.
- **No HI2 v6 anywhere in hix2** *(historical @ `738fdd2e`; v6.0/v6.1 landed later, see the update under [HI2 support](#hi2-support))*. HI2 v5 (`HI2BLOB2`) is supported; a `format_version` string `"6.0"` falls through to the v4.1 branch (below).
- **README on `bc805286` leads with numbers from open PR #64**, a branch that rewrites `qwen4_megakernel.hip`. Those kernels are not what this page audited.[^hx-pr64]

## Inventory: language, format, build

| Item | What it is |
|---|---|
| Kernels | 30 `kernels/hip/*.hip` (HIP C++, `extern "C" __global__`) plus 12 `.h` headers; **163 `__global__`**. All 30 `.hip` files are wired in `build.zig`.[^hx-inv] |
| Raw asm / LLVM IR | None committed. Inline `asm volatile` only: `s_memrealtime`, `v_exp_f32`, `global_load_dword … glc dlc`, `global_store_dword … glc`, `buffer_gl0/gl1_inv`, `s_dcache_inv`, `s_waitcnt_vscnt null, 0`.[^hx-asm] |
| Device pointer idiom | `G_PTR` / `G_CPTR` macros in `hix2_rdna.h` (L19-25) force `address_space(1)` global pointers so no `flat_*` is emitted (CI audit forbids `flat_load_`/`flat_store_`, `v_movrel`, `s_atomic_`, `buffer_wbinvl1`).[^hx-audit] |
| Build | `build.zig` `buildHipHsacoModule`: `clang -x hip --cuda-device-only -O3 --offload-arch=<arch> -S` → `llvm-mc -mcpu=<arch> -filetype=obj` → `ld.lld -shared` → `.hsaco`. No `-mcumode`, no `-mwavefrontsize64`.[^hx-build] |
| Audit gate | `kernels/check_isa.py` per kernel: `private_segment_fixed_size == 0`, `wavefront_size == 32`, `vgpr_count <= max`, required / forbidden instruction regexes. `install_step` depends on the audit, so a failing kernel is not installed.[^hx-audit] |
| Toolchain pin | `Dockerfile` `ARG ROCM_BUILDER_IMAGE=rocm/dev-ubuntu-24.04:7.2.4`, Zig 0.17.1. `build.zig` **defaults** `-Dllvm-bin` to `/opt/rocm/core-7.14/llvm/bin`, so a bare local `zig build` uses a different compiler than the Docker/CI path (`/opt/rocm/llvm/bin`).[^hx-docker] |
| `tools/` | Python helpers only: `query_isa.py`, `check_cpu_isa.py`, `gen_*_ref.py`, `pr_receipt.py`; none compile kernels. `ebpf/kfd_watch.bpf.c` is host-side. |
| Code object | v0.2.0 release `.hsaco` `.comment`: `AMD clang version 22.0.0git … roc-7.2.4`, `AMD LLD 22.0.0`. All 93 kernel descriptors there have `WGP_MODE=1`, `MEM_ORDERED=1`, `FWD_PROGRESS=1` (`compute_pgm_rsrc1` bits 29–31).[^hx-rel] That release is older code (93 kernels, not 163). |

Arch support is gfx1030 – gfx1036 and gfx1100 – gfx1103 (`-Dgpu-arch`). On gfx1030 the only DOT ops are `fdot2` (`v_dot2_f32_f16`) and `sdot4` (`v_dot4_i32_i8`); `hix2_wmma.h` is RDNA3-only. The c17 ISA of all 163 kernels contains no `sdot8` / `udot`, `permlane` (not on gfx10), WMMA, `flat_*` or `s_atomic_*`.[^hx-dot]

## How the numbers were produced (label every one)

| Label | Source | Use |
|---|---|---|
| **7.2.4 CI** | `isa-audit-matrix (gfx1030)` job log, run 48040860177, head `5309d309` (same kernels as `738fdd2e`): lines `[ISA-AUDIT PASS] name: vgpr=V/cap (kd=K, Nw/simd) sgpr= lds= scratch=`. 326 lines = 163 kernels × 2 passes, no disagreeing pair.[^hx-ci] | Primary. VGPR, kd, SGPR, LDS, scratch, w/SIMD. |
| **v0.2.0 hsaco** | `llvm-readelf-17 --notes` on the 17 released gfx1030 `.hsaco` (93 kernels, older source). | Compiler identity, spill counts (all 0 / 0), WGP mode. Not `738fdd2e` values. |
| **c17** | Box Debian clang 17.0.6 `--cuda-device-only -O3 -mcpu=gfx1030` with `-Rpass-analysis=kernel-resource-usage` on a **shimmed copy**: `address_space(1)` struct loads/stores wrapped (`hx_ld`/`hx_st`), `HIP_vector_type` mapped to ext-vector types, HIP 5.7 headers mocked. Kernel code otherwise unchanged; 30 modules, 0 errors, 0 `flat_*`. | Secondary. Static instruction counts (DOT, x-lane, `s_sleep`, barriers, atomics), spill counts, and a cross-check. **Not hix2's compiler**; do not quote c17 scratch/VGPR as hix2 facts. |

Occupancy rule (same as earlier pages): waves/SIMD = min(16, ⌊1024 ÷ VGPR alloc⌋) with the audit's 16-VGPR step (`check_isa.py` L33-38); WG/WGP = min(⌊4 · waves/SIMD ÷ waves per WG⌋, ⌊131072 ÷ LDS⌋). Block size = launch-bounds max (every kernel has `__launch_bounds__`); the host launches 256-thread blocks for the megakernels and P2P kernels, others were not traced per call site.

Of 163 kernels, c17 and 7.2.4 agree within 7 VGPRs on 149; the 14 that differ by ≥ 8 are listed in [c17 vs 7.2.4](#c17-vs-724).

## Persistent decode megakernels

| | `hix2_decode_megakernel` (Inkling-2) | `hix2_qwen4_decode_megakernel` (Qwen4) |
|---|---|---|
| file:line | `inkling2_megakernel.hip:1144` (`__global__` L1142)[^hx-imega] | `qwen4_megakernel.hip:659` (`__global__` L657)[^hx-qmega] |
| `__launch_bounds__` / `amdgpu_waves_per_eu` | 256 / (8, 16) | 256 / (8, 16) |
| **7.2.4 CI** VGPR (kd) / SGPR / LDS B / scratch | 104 (104) / 107 / 13,968 / 0 | 109 (112) / 107 / 16,464 / 0 |
| **7.2.4 CI** w/SIMD → WG/WGP | 9 → **4** (LDS alone would allow 9) | 9 → **4** (LDS alone would allow 7) |
| v0.2.0 hsaco (old code) VGPR / SGPR / LDS | 118 / 100 / 13,952; spills 0 / 0 | not in v0.2.0 |
| c17 VGPR / SGPR / spill V,S / scratch | 110 / 107 / 0,**12** / **8 B** | 107 / 107 / 0,**7** / **8 B** |
| c17 DOT | fdot2 468, sdot4 6 | fdot2 185, sdot4 252 |
| c17 x-lane | `ds_swizzle` 593, `ds_bpermute` 4, `v_perm_b32` 182, DPP 0 | `ds_swizzle` 1590, `ds_bpermute` 160, `v_perm_b32` 273, DPP 0 |
| c17 sync, static count | `s_sleep` 29, `s_barrier` 131, global atomics 28, ds atomics 0, `s_atomic_*` 0 | `s_sleep` 55, `s_barrier` 453, global atomics 53, ds atomics 12, `s_atomic_*` 0 |
| `mega_grid_sync` call sites in source (wrapper excluded) | 23 (2 inside `mega_p2p_sync_and_wait`) | 44 |

All c17 rows are c17 static counts, not dynamic.

**Launch and spread.** Both kernels are submitted once as `{mega_ctas,1,1} × {256,1,1}` and then live in the queue as a worker (`startWorker`).[^hx-launch] `mega_ctas = min(simd_count / 2, 256)`, i.e. the KFD **CU** count; `72` is the fallback and the unit-test value for `simd_count = 144`.[^hx-ctas] `docs/BENCHMARKS.md` gives the V620 as 72 CUs / 144 SIMDs.[^hx-bench] Derived arithmetic, not measured:

- 72 CTAs × 8 waves = 576 waves; on 36 WGPs (144 SIMDs) that is 2 CTAs per WGP and **4 waves/SIMD** if the dispatcher balances. Capacity is 4 WG/WGP = 144 CTA slots, so the grid fits twice over on an otherwise idle V620.
- Nothing pins CTAs to CUs or WGPs: no CU mask in `src/`, only `max_cu_id = cu_count − 1` in the queue struct. Spread is whatever the hardware dispatcher does. All 93 v0.2.0 kernel descriptors set `WGP_MODE=1`, so a 256-thread WG may span all 4 SIMDs of one WGP (v0.2.0 descriptors).
- Occupancy is not the limiter: VGPR 104 / 109 against the `waves_per_eu` floor of 8 (cap 128). The 4 WG/WGP is VGPR-bound; 5 would need `kd ≤ 96`, and the grid does not need it.
- The binding constraint is **co-residency**: every CTA must be resident at once or the grid barrier never completes. That depends on no other kernel holding WGPs.

**Synchronization** (`hix2_mega_sync.h`).[^hx-sync]

1. Grid barrier `hix2_mega_barrier_sync` (L75-121): `s_waitcnt_vscnt null,0` + `__syncthreads`; lane 0 of each CTA does **one relaxed `atomic_fetch_add`** on a single global counter (`barrier_ctr_va`); ticket `== next_gen × n_ctas` marks the last arriver, which does `global_store_dword … glc` of the generation word; everyone else spins on `global_load_dword … glc dlc` + `s_waitcnt vmcnt(0)` with `s_sleep(1)` between polls. Then `buffer_gl1_inv` (lane 0), `__syncthreads`, `buffer_gl0_inv; s_dcache_inv` (all lanes). That is 72 atomics on one address per barrier at 72 CTAs, plus (by default, `InvVec`/`InvSmem` true) an L0/GL1/scalar-cache invalidate after each.
2. **No timeout or abort in this spin.** A missing CTA hangs the queue. The P2P waits (below) do have timeouts.
3. Idle loop: CTA 0 lane 0 polls the host step packet with `s_sleep(1)` (Inkling-2 `doorbell_seq`, L1268-1276; Qwen4 `seq`, L763-774, system-scope acquire), the other CTAs wait in the grid barrier. So while idle the GPU keeps 72 CTAs spinning, 4 waves/SIMD on average, between tokens. A second `s_sleep` poll at `qwen4_megakernel.hip` L857 waits for async PLE readiness (`ple_ready_sigs`).
4. Work split: `hix2_partition_ctas` carves the grid into CTA groups for MoE (Inkling-2 L1479 into 3 groups, L2508 into `top_k` groups). `hix2_mega_group_sync` is defined but has no call site in `kernels/`.
5. In-megakernel P2P (Inkling-2 only): `mega_p2p_sync_and_wait` (L588-611, called at L2100 and L2927) grid-syncs, CTA 0 announces and waits for peers, grid-syncs again; `mega_p2p_argmax_cta0` (L636, called L3123). `docs/ARCHITECTURE.md` §2.3 says the megakernel is `TP=1`; the source carries TP paths. I did not trace whether `serve` takes them at `tp > 1`.

## P2P tensor parallel

Mechanism (single process, peer BAR): `TpGroup` maps each rank's staging and flag buffers into every peer (`enablePeerAccess`, `AMDKFD_IOC_MAP_MEMORY_TO_GPU`), and decode with `TP > 1` goes through `AqlGraph` replay, not the megakernel (per ARCHITECTURE).[^hx-p2p-doc] Collectives are `p2p_allreduce.hip`:

| Kernel (7.2.4 CI) | file:line | VGPR (kd) / SGPR / LDS B / scratch | w/SIMD → WG/WGP |
|---|---|---|---|
| `p2p_allreduce_f16` | `p2p_allreduce.hip:267` | 69 (72) / 67 / 8 / 0 | 12 → 6 |
| `p2p_allreduce_f32` | `:272` | 37 (40) / 67 / 8 / 0 | 16 → 8 |
| `p2p_argmax_f32` | `:291` | 21 (24) / 70 / 8 / 0 | 16 → 8 |
| `p2p_zero_u32` | `:328` | 4 (8) / 9 / 0 / 0 | 16 → 8 |

- **Push-only.** Each rank writes its payload into every peer's staging slot `(parity × world + rank)`, 16-byte vector stores, staggered start peer `(rank + k) mod world`; reads are local. Parity is `seq & 1`.[^hx-p2p]
- **Barrier.** `s_waitcnt_vscnt null,0` + `__syncthreads`, one `atomic_fetch_add` on a local `arrive` counter per block; block 0 spins (`s_sleep(1)`) until all `n_blocks` have arrived, then publishes `seq` and writes `seq` into each peer's flag slot with system-scope release stores; every block's lane 0 then polls its own flags with `s_sleep(1)`. `n_blocks` is 4 / 16 / 32 by payload size (`pickBlocks`), `argmax` 1 / 4 / 16, so the intra-kernel barrier needs 4–32 co-resident 256-thread blocks.
- **Timeouts.** `hix2_p2p_wait_peers` polls with `s_sleep(1)`, checks the clock every 256 polls, and aborts on `wait_ticks`, a "lost" peer, or another abort, via CAS on `timeout_va` and a coded report word. Aborted ranks copy input to output.
- **Sums are in fixed rank order** for `world = 2` and `4`, so results are rank-independent (read from `hix2_p2p_load_sum_f4`).
- No DOT, no DPP/bpermute in these kernels (c17 counts 0).
- No measured P2P bandwidth or latency is claimed on this page.

## HI2 support

> **Update 2026-12-11 (not re-read here):** the v6 claims on this page are at `738fdd2e` and are superseded on hix2 `main`. [hix2#75](https://github.com/BlivionIaG/hix2/pull/75) (merge [`e366d6c5`](https://github.com/BlivionIaG/hix2/commit/e366d6c5f8504f07f2d1a436ffee1edcd16a42f6), 2026-12-09 12:58 Paris) adds HI2 v6.0 (spec, strict version parser, loader/FP64 oracle, Wave32 RDNA2/RDNA3 kernels); [hix2#94](https://github.com/BlivionIaG/hix2/pull/94) (merge [`20131ec8`](https://github.com/BlivionIaG/hix2/commit/20131ec837321275c260953aaba7a3cf5c88eddd), 2026-12-10 11:01 Paris) adds HI2 v6.1 optional per-(row, blk_k) FP16 block scales.

- **v5: yes.** Qwen4 uses `HI2 v5.0` / `HI2BLOB2` (`src/loader/hi2_v5.zig`, `R_GROUP=64` K-first repack, signed-int8 Lloyd-Max codebooks per ARCHITECTURE); kernels `hi2_v5.hip` (6 kernels, `v5_gemv_a8`, `v5_gemm_a8`, `v5_gemm_a8_splitk`, `v5_fwht_quant_i8`, `v5_unrot_out_128`, `v5_splitk_reduce`) and `hi2_prefill_a8.hip` (`moe_prefill_a8_v8`: 188 VGPR, 5 w/SIMD, 5 WG/WGP, sdot4). Inkling-2 uses `HI2 v4.1` (`HI2BLOB1`).[^hx-v5]
- **v6: none.** No `hi2_v6`, `u24`, trellis or `format_version 6` in source, docs, tests or loaders at `738fdd2e`. Contrast: the vllm-rdna `rdna_extras` HI2 v6 work (#270, `hi2_v6_rdna2.cu`) is a separate tree.
- **Version-parse hazard (read, not run).** `parseHi2QuantVersion` (`model_config.zig` L374-392): integer `i >= 5` → `hi2_v5_0` (so `6` is treated as v5), float `>= 5.0` → v5 with `ver = 5`, string only matches prefixes `"5"`, `"hi2v5"`, `"v5"`; anything else, including `"6.0"`, returns **`hi2_v4_1`**. A v6 checkpoint tagged with a string version would be loaded as v4.1 without an error.[^hx-ver]

## README "0 B register scratch"

README L92: "Verified on `main` with `0B` register scratch …"; `docs/BENCHMARKS.md` L4 and L24-29 repeat `scratch=0B`.[^hx-readme]

- **7.2.4 CI:** `scratch=0B` on 163 / 163 gfx1030 kernels, including both megakernels and the four `prefill_attn` kernels. **Claim holds** for what the audit measures.
- **What the gate does not see:** it asserts `private_segment_fixed_size == 0` only. `vgpr_spill_count` / `sgpr_spill_count` are not read.[^hx-audit] SGPR spills to VGPR lanes cost no scratch. Both megakernels report SGPR 107 at 7.2.4, so spill-to-lane is plausible; v0.2.0 shows 0 / 0 for all 93 kernels but at SGPR 100 and older code. **Not verifiable for `738fdd2e` at 7.2.4** without the spill fields or the `.hsaco`. SGPR count is not an occupancy limiter on gfx10 ([sgpr-occupancy.md](../../silicon/occupancy/sgpr-occupancy.md)); a spill would cost VGPRs and issue slots.
- **c17 disagrees on 6 kernels** (scratch B/lane / spills V,S): `decode_megakernel` 8 / 0,12; `qwen4_decode_megakernel` 8 / 0,7; `prefill_attn_tiled_fp16` 188 / 84,0; `prefill_attn_tiled_i8` 192 / 47,0; `prefill_attn_l3_split_fp16` 208 / 103,0; `prefill_attn_l3_split_i8` 248 / 81,0. The `prefill_attn` four hit the 256-VGPR cap on c17; at 7.2.4 they sit at 233 – 239 VGPR (kd 240) with no scratch. Those are compiler differences, not hix2 regressions, but they show **no headroom**: 17 – 23 VGPRs to the 256 cap on kernels that already run 4 WG/WGP.
- Receipt drift: BENCHMARKS L25-29 quote `vgpr=97/128` (Inkling-2 mega), `106/128` (Qwen4 mega), `50/64` (`qsa_attn_f16`); the 7.2.4 CI values for `738fdd2e` are 104, 109, 54. The `0B` statement is unchanged, the VGPR receipts are stale.[^hx-bench]
- A local `zig build` without `-Dllvm-bin` compiles with the 7.14 default, so a local audit result is not the 7.2.4 one.

## Red flags

1. **README headline numbers are from open PR #64**, not from audited `main` kernels: PR #64 (`perf/qwen4-decode-roofline`, head `5ba80227`, open, unmerged) rewrites `qwen4_megakernel.hip` (+1,638 lines of diff), `hix2_mega_sync.h` (+91), `qwen4_hc.hip`, `qwen4_moe.hip`, `qwen4_gdn.hip`. None of that is in the 163-kernel audit above.[^hx-pr64] Re-audit before trusting any occupancy statement for that branch.
2. **Megakernel grid barrier has no timeout and is unpinned.** All 72 CTAs must be co-resident; there is no abort path, unlike P2P.
3. **Spills are not gated.** `check_isa.py` should also fail on non-zero `.vgpr_spill_count` / `.sgpr_spill_count`. At 7.2.4 only scratch is proven zero.
4. **Both megakernels sit at SGPR 107.** `PinSgpr` (`asm volatile("" : "+s")`) in `hix2_mega_sync.h` L9-L27 keeps uniform values in SGPRs; Qwen4 passes `PinSgpr=false` to the grid sync, Inkling-2 uses the default `true`.
5. **`prefill_attn` ×4 at 233 – 239 of 256 VGPR, 4 WG/WGP**, the only DPP users (`__builtin_amdgcn_update_dpp`, controls `0x160+M` / `0x150+N`, i.e. gfx10 `row_xmask` / `row_share`; L32 and L37). Any added live range spills.
6. **`dense_gemm_64x128` is 2 WG/WGP** (LDS 49,152 B, 187 VGPR, kd 200, 4 w/SIMD); `128x128` is 4 WG/WGP (232 VGPR, LDS 32,768 B).
7. **`fwht128_dpp.hip` does not use DPP.** It butterflies with `ds_swizzle` (`hix2_common.h` L60-71); c17 DPP count 0 for both kernels.
8. **HI2 version string `"6.0"` loads as v4.1** (see above).
9. **BENCHMARKS VGPR receipts are stale** and ARCHITECTURE §2.3 says megakernel `TP=1` while the Inkling-2 kernel has P2P paths.

## c17 vs 7.2.4

Kernels where c17 VGPR differs from 7.2.4 CI by ≥ 8 (kernel: c17 → 7.2.4): `dense_gemm_64x128` 172 → 187; `hi2_gemv_f16` 78 → 61; `moe_fwht_i8_prefill` 34 → 51; `dspark_linear` 38 → 29; `prefill_attn_tiled_fp16` 256 → 233; `…_tiled_i8` 256 → 235; `…_l3_split_fp16` 256 → 235; `…_l3_split_i8` 256 → 239; `vit_layernorm` 84 → 57; `vit_embed` 82 → 65; `lfm3_resize_v_patchify` 47 → 33; `p2p_argmax_f32` 32 → 21; `qwen4_moe_combine_f16` 27 → 35; `qwen4_moe_hc_combine_f16` 28 → 37. LDS: c17 and 7.2.4 agree on 160 of 163; `qwen4_qsa_idx_topk` 2,064 vs 2,056 and `qwen4_qsa_attn_f16` / `_split_f16` 8,208 vs 8,200 differ by 8 B. Cross-lane and DOT counts in the table come from c17 and will not match 7.2.4 instruction for instruction.

## All 163 kernels

Columns: **bounds / wpe** = `__launch_bounds__` max (and `amdgpu_waves_per_eu` where set). **VGPR (kd)**, **SGPR**, **LDS**, **scr**, **w/SIMD** are 7.2.4 CI. **WG/WGP** is derived from the 7.2.4 w/SIMD and LDS and the launch-bounds block size. **c17** columns: `V/S` = VGPR/SGPR, `spill V/S`, scratch bytes per lane, then static counts of `fdot2`/`sdot4`, DPP, `ds_bpermute` (bperm), `ds_swizzle` (swz) and `v_perm_b32` (perm). `file:line` is the kernel signature line.

| `kernels/hip/` file:line | kernel | bounds / wpe | VGPR (kd) | SGPR | LDS B | scr B | w/SIMD | WG/WGP | c17 V/S, spill V/S, scr B/lane | DOT (c17) | x-lane (c17) |
|---|---|---|---:|---:|---:|---:|---:|---:|---|---|---|
| blit_copy.hip:11 | `blit_copy` | 256 | 12 (16) | 17 | 0 | 0 | 16 | 8 | 12/20, 0/0, 0 | – | – |
| blit_copy.hip:29 | `blit_batch` | 256 | 23 (24) | 18 | 0 | 0 | 16 | 8 | 23/20, 0/0, 0 | – | – |
| common_ops.hip:52 | `rms_norm_f32_to_f16` | 256 | 26 (32) | 26 | 32 | 0 | 16 | 8 | 30/24, 0/0, 0 | – | swz 10 |
| common_ops.hip:158 | `dense_gemv_f16` | 64 | 30 (32) | 22 | 0 | 0 | 16 | 32 | 28/24, 0/0, 0 | fdot2 14 | swz 5 |
| common_ops.hip:502 | `gemv_f16_multi` | 128 | 42 (48) | 20 | 0 | 0 | 16 | 16 | 42/18, 0/0, 0 | fdot2 40 | swz 10 |
| common_ops.hip:512 | `batched_dense_multi` | 128 | 36 (40) | 44 | 8192 | 0 | 16 | 16 | 37/50, 0/0, 0 | fdot2 496 | swz 310, perm 16 |
| common_ops.hip:580 | `moe_weighted_accum_f32` | 256 | 12 (16) | 18 | 0 | 0 | 16 | 8 | 12/12, 0/0, 0 | – | – |
| common_ops.hip:609 | `moe_weighted_sum_f32` | 256 | 12 (16) | 26 | 2048 | 0 | 16 | 8 | 15/38, 0/0, 0 | – | – |
| common_ops.hip:653 | `copy_f32` | 256 | 4 (8) | 9 | 0 | 0 | 16 | 8 | 4/9, 0/0, 0 | – | – |
| common_ops.hip:661 | `copy_bytes_u32` | 256 | 9 (16) | 14 | 0 | 0 | 16 | 8 | 9/14, 0/0, 0 | – | – |
| common_ops.hip:680 | `batch_copy_u32` | 256 | 10 (16) | 11 | 0 | 0 | 16 | 8 | 10/11, 0/0, 0 | – | – |
| common_ops.hip:714 | `softcap_argmax_f32` | 256 | 13 (16) | 15 | 64 | 0 | 16 | 8 | 13/15, 0/0, 0 | – | swz 16 |
| common_ops.hip:729 | `softcap_argmax_val_f32` | 256 | 13 (16) | 17 | 64 | 0 | 16 | 8 | 13/17, 0/0, 0 | – | swz 16 |
| common_ops.hip:739 | `batched_softcap_argmax` | 256 | 13 (16) | 17 | 64 | 0 | 16 | 8 | 13/17, 0/0, 0 | – | swz 16 |
| common_ops.hip:748 | `softcap_argmax_part_f32` | 256 | 13 (16) | 19 | 64 | 0 | 16 | 8 | 13/22, 0/0, 0 | – | swz 16 |
| common_ops.hip:779 | `softcap_argmax_final_f32` | 256 | 10 (16) | 16 | 64 | 0 | 16 | 8 | 10/16, 0/0, 0 | – | swz 16 |
| common_ops.hip:808 | `sample_logits_f32` | 256 | 30 (32) | 40 | 9304 | 0 | 16 | 8 | 31/41, 0/0, 0 | – | bperm 24, swz 30 |
| dense_gemm.hip:57 | `dense_gemm_128x128` | 128 | 232 (232) | 29 | 32768 | 0 | 4 | 4 | 229/29, 0/0, 0 | fdot2 768 | – |
| dense_gemm.hip:62 | `dense_gemm_64x128` | 128 | 187 (200) | 29 | 49152 | 0 | 4 | 2 | 172/33, 0/0, 0 | fdot2 384 | – |
| doorbell_ping.hip:5 | `doorbell_ping` | 32 | 4 (8) | 7 | 0 | 0 | 16 | 64 | 4/7, 0/0, 0 | – | – |
| fwht128_dpp.hip:19 | `fwht128_f16` | 64 | 13 (16) | 14 | 0 | 0 | 16 | 32 | 12/14, 0/0, 0 | – | swz 20 |
| fwht128_dpp.hip:61 | `fwht128_scale_f16` | 64 | 15 (16) | 14 | 0 | 0 | 16 | 32 | 12/16, 0/0, 0 | – | swz 20 |
| hi2_gemv.hip:34 | `hi2_gemv_f16` | 64 | 61 (64) | 73 | 2048 | 0 | 16 | 32 | 78/82, 0/0, 0 | fdot2 144 | perm 126 |
| hi2_prefill_a8.hip:32 | `moe_router_topk8_prefill` | 128 | 34 (72) | 26 | 10240 | 0 | 12 | 12 | 34/26, 0/0, 0 | – | swz 15 |
| hi2_prefill_a8.hip:121 | `moe_sort_tiles_prefill` | 256 | 34 (88) | 20 | 22528 | 0 | 10 | 5 | 34/20, 0/0, 0 | – | bperm 2 |
| hi2_prefill_a8.hip:224 | `moe_fwht_i8_prefill` | 256 | 51 (56) | 43 | 32 | 0 | 16 | 8 | 34/49, 0/0, 0 | – | swz 130, perm 5 |
| hi2_prefill_a8.hip:347 | `moe_prefill_a8_v8` | 128 | 188 (192) | 30 | 5504 | 0 | 5 | 5 | 185/38, 0/0, 0 | sdot4 512 | perm 35 |
| hi2_v5.hip:15 | `v5_fwht_quant_i8` | 256 | 40 (40) | 44 | 4128 | 0 | 16 | 8 | 41/50, 0/0, 0 | – | swz 130, perm 5 |
| hi2_v5.hip:32 | `v5_unrot_out_128` | 64 | 17 (24) | 14 | 0 | 0 | 16 | 32 | 17/14, 0/0, 0 | – | swz 20 |
| hi2_v5.hip:309 | `v5_gemv_a8` | 64 | 34 (40) | 54 | 0 | 0 | 16 | 32 | 34/52, 0/0, 0 | sdot4 144 | perm 36 |
| hi2_v5.hip:706 | `v5_gemm_a8` | 128 | 128 (128) | 42 | 4480 | 0 | 8 | 8 | 128/42, 0/0, 0 | sdot4 256 | perm 48 |
| hi2_v5.hip:711 | `v5_gemm_a8_splitk` | 128 | 119 (120) | 42 | 4352 | 0 | 8 | 8 | 120/42, 0/0, 0 | sdot4 256 | perm 48 |
| hi2_v5.hip:716 | `v5_splitk_reduce` | 256 | 8 (8) | 22 | 0 | 0 | 16 | 8 | 6/20, 0/0, 0 | – | – |
| inkling2_attn.hip:32 | `kv_prep_f16` | 128 | 43 (48) | 54 | 16 | 0 | 16 | 16 | 45/51, 0/0, 0 | – | swz 5 |
| inkling2_attn.hip:119 | `rel_attn_decode_f16` | 32 | 34 (40) | 33 | 32 | 0 | 16 | 64 | 34/34, 0/0, 0 | fdot2 3 | bperm 5, swz 15 |
| inkling2_batched_decode.hip:56 | `batched_kv_prep_paged` | 128 | 37 (40) | 56 | 16 | 0 | 16 | 16 | 37/54, 0/0, 0 | – | bperm 4, swz 14 |
| inkling2_batched_decode.hip:101 | `batched_rel_attn_split` | 32 | 33 (40) | 58 | 32 | 0 | 16 | 64 | 34/62, 0/0, 0 | fdot2 3, sdot4 1 | bperm 14, swz 20, perm 1 |
| inkling2_batched_decode.hip:144 | `batched_rel_attn_reduce` | 128 | 15 (16) | 28 | 0 | 0 | 16 | 16 | 15/28, 0/0, 0 | – | – |
| inkling2_batched_decode.hip:217 | `batched_sconv_res` | 256 | 20 (24) | 26 | 0 | 0 | 16 | 8 | 20/26, 0/0, 0 | – | – |
| inkling2_batched_decode.hip:226 | `batched_sconv_res_attn_f32` | 256 | 19 (24) | 26 | 0 | 0 | 16 | 8 | 19/26, 0/0, 0 | – | – |
| inkling2_batched_decode.hip:234 | `batched_sconv_res_f32` | 256 | 19 (24) | 22 | 0 | 0 | 16 | 8 | 19/22, 0/0, 0 | – | – |
| inkling2_batched_decode.hip:242 | `batched_moe_group` | 256 | 7 (8) | 31 | 1024 | 0 | 16 | 8 | 7/31, 0/0, 0 | – | – |
| inkling2_batched_decode.hip:285 | `batched_moe_fwht_scale` | 256 | 17 (24) | 33 | 0 | 0 | 16 | 8 | 17/48, 0/0, 0 | – | swz 20 |
| inkling2_batched_decode.hip:350 | `batched_hi2_moe` | 64 | 117 (120) | 66 | 2048 | 0 | 8 | 16 | 116/70, 0/0, 0 | fdot2 144 | perm 126 |
| inkling2_batched_decode.hip:424 | `batched_moe_accum_sconv_res` | 256 | 19 (24) | 28 | 0 | 0 | 16 | 8 | 19/28, 0/0, 0 | – | – |
| inkling2_batched_decode.hip:823 | `decode_l3_mq4_fp16` | 96 / 4 | 62 (72) | 62 | 8608 | 0 | 12 | 15 | 62/64, 0/0, 0 | fdot2 6 | bperm 2, swz 60 |
| inkling2_batched_decode.hip:828 | `decode_l3_mq4_i8` | 96 / 4 | 72 (72) | 62 | 5024 | 0 | 12 | 16 | 71/65, 0/0, 0 | fdot2 2, sdot4 2 | bperm 26, swz 60, perm 4 |
| inkling2_batched_decode.hip:833 | `decode_l3_mq8_fp16` | 96 / 3 | 94 (96) | 64 | 9024 | 0 | 10 | 13 | 99/70, 0/0, 0 | fdot2 6 | bperm 2, swz 104 |
| inkling2_batched_decode.hip:838 | `decode_l3_mq8_i8` | 96 / 2 | 108 (112) | 66 | 5440 | 0 | 9 | 12 | 111/70, 0/0, 0 | fdot2 2, sdot4 2 | bperm 50, swz 104, perm 8 |
| inkling2_dspark.hip:50 | `dspark_mix_rms` | 288 | 62 (64) | 26 | 108 | 0 | 16 | 7 | 63/30, 0/0, 0 | – | swz 15 |
| inkling2_dspark.hip:143 | `dspark_embed_block` | 288 | 29 (32) | 23 | 36 | 0 | 16 | 7 | 29/23, 0/0, 0 | – | swz 10 |
| inkling2_dspark.hip:194 | `dspark_add_rmsnorm` | 288 | 23 (24) | 18 | 36 | 0 | 16 | 7 | 25/18, 0/0, 0 | – | swz 5 |
| inkling2_dspark.hip:230 | `dspark_silu_mul` | 256 | 34 (40) | 10 | 0 | 0 | 16 | 8 | 34/10, 0/0, 0 | – | – |
| inkling2_dspark.hip:251 | `dspark_linear` | 128 | 29 (32) | 72 | 0 | 0 | 16 | 16 | 38/58, 0/0, 0 | fdot2 32 | swz 40 |
| inkling2_dspark.hip:318 | `dspark_qkv_prep` | 256 | 23 (24) | 34 | 0 | 0 | 16 | 8 | 25/34, 0/0, 0 | – | swz 5 |
| inkling2_dspark.hip:410 | `dspark_attn_split` | 96 / 2 | 113 (120) | 38 | 8192 | 0 | 8 | 10 | 116/50, 0/0, 0 | fdot2 16 | swz 40 |
| inkling2_dspark.hip:540 | `dspark_attn_combine` | 128 | 16 (16) | 18 | 0 | 0 | 16 | 16 | 17/18, 0/0, 0 | – | – |
| inkling2_dspark.hip:575 | `dspark_markov_step` | 256 | 44 (48) | 26 | 2048 | 0 | 16 | 8 | 42/26, 0/0, 0 | – | – |
| inkling2_dspark.hip:624 | `dspark_head_logits` | 256 | 13 (16) | 20 | 512 | 0 | 16 | 8 | 12/26, 0/0, 0 | fdot2 4 | swz 5 |
| inkling2_dspark.hip:662 | `dspark_argmax` | 256 | 7 (8) | 14 | 64 | 0 | 16 | 8 | 7/14, 0/0, 0 | – | swz 16 |
| inkling2_glue.hip:29 | `attn_res_f32` | 256 | 47 (48) | 50 | 1440 | 0 | 16 | 8 | 46/48, 0/0, 0 | – | swz 95 |
| inkling2_glue.hip:167 | `msg_gate_down_f32` | 256 | 15 (16) | 22 | 9248 | 0 | 16 | 8 | 15/22, 0/0, 0 | fdot2 1 | swz 15 |
| inkling2_glue.hip:228 | `msg_gate_mix_f32` | 256 | 32 (32) | 22 | 512 | 0 | 16 | 8 | 32/22, 0/0, 0 | – | – |
| inkling2_glue.hip:278 | `sconv_f32` | 256 | 40 (40) | 20 | 0 | 0 | 16 | 8 | 40/20, 0/0, 0 | – | – |
| inkling2_megakernel.hip:1144 | `decode_megakernel` | 256 / 8,16 | 104 (104) | 107 | 13968 | 0 | 9 | 4 | 110/107, 0/12, 8 | fdot2 468, sdot4 6 | bperm 4, swz 593, perm 182 |
| inkling2_moe_ops.hip:25 | `moe_router_topk8_f32` | 128 | 19 (24) | 29 | 1280 | 0 | 16 | 16 | 19/29, 0/0, 0 | – | swz 5 |
| inkling2_moe_ops.hip:98 | `softcapped_swiglu_f16` | 256 | 12 (16) | 22 | 0 | 0 | 16 | 8 | 12/13, 0/0, 0 | – | – |
| inkling2_paged_attn.hip:29 | `kv_prep_paged_f16` | 128 | 49 (56) | 70 | 16 | 0 | 16 | 16 | 50/67, 0/0, 0 | – | bperm 4, swz 14 |
| inkling2_paged_attn.hip:99 | `rel_attn_split_paged` | 32 | 33 (40) | 46 | 32 | 0 | 16 | 64 | 34/46, 0/0, 0 | fdot2 3, sdot4 1 | bperm 14, swz 20, perm 1 |
| inkling2_paged_attn.hip:146 | `rel_attn_split_reduce` | 128 | 15 (16) | 24 | 0 | 0 | 16 | 16 | 15/24, 0/0, 0 | – | – |
| inkling2_prefill_attn.hip:44 | `prefill_kv_prep_paged` | 128 | 43 (48) | 58 | 528 | 0 | 16 | 16 | 47/50, 0/0, 0 | – | bperm 4, swz 14 |
| inkling2_prefill_attn.hip:144 | `prefill_kv_state_commit` | 128 | 18 (24) | 22 | 0 | 0 | 16 | 16 | 20/15, 0/0, 0 | – | – |
| inkling2_prefill_attn.hip:1114 | `prefill_attn_tiled_fp16` | 128 / 1 | 233 (240) | 59 | 32032 | 0 | 4 | 4 | 256/66, 84/0, 188 | fdot2 1920 | dpp 269 |
| inkling2_prefill_attn.hip:1119 | `prefill_attn_tiled_i8` | 128 / 1 | 235 (240) | 61 | 32032 | 0 | 4 | 4 | 256/66, 47/0, 192 | fdot2 1920 | dpp 269, perm 192 |
| inkling2_prefill_attn.hip:1124 | `prefill_attn_l3_split_fp16` | 128 / 1 | 235 (240) | 57 | 32032 | 0 | 4 | 4 | 256/66, 103/0, 208 | fdot2 1920 | dpp 269 |
| inkling2_prefill_attn.hip:1129 | `prefill_attn_l3_split_i8` | 128 / 1 | 239 (240) | 59 | 32032 | 0 | 4 | 4 | 256/66, 81/0, 248 | fdot2 1920 | dpp 269, perm 192 |
| inkling2_prefill_attn.hip:1137 | `prefill_attn_l3_combine` | 32 | 34 (40) | 24 | 0 | 0 | 16 | 64 | 34/24, 0/0, 0 | – | bperm 4 |
| inkling2_prefill_glue.hip:15 | `embed_norm_prefill` | 256 | 10 (16) | 18 | 32 | 0 | 16 | 8 | 10/18, 0/0, 0 | – | swz 5 |
| inkling2_prefill_glue.hip:40 | `attn_res_prefill` | 256 | 47 (48) | 57 | 480 | 0 | 16 | 8 | 46/53, 0/0, 0 | – | swz 65 |
| inkling2_prefill_glue.hip:71 | `msg_gate_prep_prefill` | 256 | 13 (16) | 20 | 32 | 0 | 16 | 8 | 12/20, 0/0, 0 | – | swz 10 |
| inkling2_prefill_glue.hip:101 | `msg_gate_mix_norm_prefill` | 256 | 25 (32) | 30 | 9504 | 0 | 16 | 8 | 23/30, 0/0, 0 | – | swz 15 |
| inkling2_prefill_glue.hip:216 | `sconv_residual_prefill` | 256 | 16 (16) | 21 | 0 | 0 | 16 | 8 | 16/21, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:221 | `sconv_residual_f32_prefill` | 256 | 14 (16) | 24 | 0 | 0 | 16 | 8 | 14/26, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:243 | `sconv_state_commit_f16` | 256 | 11 (16) | 12 | 0 | 0 | 16 | 8 | 9/12, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:248 | `sconv_state_commit_f32` | 256 | 10 (16) | 12 | 0 | 0 | 16 | 8 | 9/12, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:254 | `moe_accum_prefill` | 256 | 18 (24) | 24 | 0 | 0 | 16 | 8 | 18/24, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:296 | `moe_state_commit` | 256 | 9 (16) | 18 | 0 | 0 | 16 | 8 | 10/18, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:324 | `capture_tap_bf16` | 256 | 4 (8) | 9 | 0 | 0 | 16 | 8 | 4/9, 0/0, 0 | – | – |
| inkling2_prefill_glue.hip:333 | `final_norm_tap_prefill` | 256 | 10 (16) | 22 | 32 | 0 | 16 | 8 | 10/22, 0/0, 0 | – | swz 5 |
| inkling2_vit.hip:69 | `vit_gather_patches` | 256 | 17 (24) | 24 | 0 | 0 | 16 | 8 | 17/16, 0/0, 0 | – | – |
| inkling2_vit.hip:107 | `vit_gemm` | 256 | 103 (104) | 42 | 24576 | 0 | 9 | 4 | 105/34, 0/0, 0 | fdot2 384 | – |
| inkling2_vit.hip:179 | `vit_layernorm` | 256 | 57 (64) | 22 | 0 | 0 | 16 | 8 | 84/22, 0/0, 0 | – | bperm 10 |
| inkling2_vit.hip:207 | `vit_embed` | 256 | 65 (72) | 24 | 0 | 0 | 12 | 6 | 82/25, 0/0, 0 | – | bperm 10 |
| inkling2_vit.hip:271 | `vit_rope_tables` | 256 | 15 (16) | 12 | 0 | 0 | 16 | 8 | 15/14, 0/0, 0 | – | – |
| inkling2_vit.hip:296 | `vit_rope_qk` | 256 | 12 (16) | 22 | 0 | 0 | 16 | 8 | 12/14, 0/0, 0 | – | – |
| inkling2_vit.hip:317 | `vit_pool` | 256 | 9 (16) | 14 | 0 | 0 | 16 | 8 | 9/14, 0/0, 0 | – | – |
| inkling2_vit.hip:350 | `vit_attention` | 128 / 2,4 | 119 (200) | 22 | 21760 | 0 | 4 | 4 | 117/22, 0/0, 0 | fdot2 96 | bperm 24, perm 8 |
| inkling2_vit.hip:672 | `vit_inject_embeds` | 256 | 10 (16) | 23 | 0 | 0 | 16 | 8 | 11/22, 0/0, 0 | – | – |
| inkling2_vit.hip:712 | `vit_rgb_to_cells` | 256 | 11 (16) | 18 | 0 | 0 | 16 | 8 | 18/22, 0/0, 0 | – | – |
| inkling2_vit.hip:761 | `vit_nv12_to_cells` | 256 | 16 (16) | 22 | 0 | 0 | 16 | 8 | 17/20, 0/0, 0 | – | – |
| lfm3_audio.hip:8 | `lfm3_mel_f16` | 256 | 23 (24) | 24 | 5120 | 0 | 16 | 8 | 22/25, 0/0, 0 | – | – |
| lfm3_audio.hip:47 | `lfm3_ds_in_f16` | 256 | 8 (8) | 30 | 0 | 0 | 16 | 8 | 9/30, 0/0, 0 | – | – |
| lfm3_audio.hip:71 | `lfm3_ds_dw_f16` | 256 | 8 (8) | 27 | 0 | 0 | 16 | 8 | 7/28, 0/0, 0 | – | – |
| lfm3_audio.hip:94 | `lfm3_ds_flatten_f16` | 256 | 11 (16) | 21 | 0 | 0 | 16 | 8 | 11/14, 0/0, 0 | – | – |
| lfm3_audio.hip:163 | `lfm3_aqk_prep_f16` | 32 | 31 (32) | 22 | 0 | 0 | 16 | 64 | 28/18, 0/0, 0 | – | swz 19 |
| lfm3_audio.hip:177 | `lfm3_aattn_f16` | 32 | 14 (16) | 30 | 0 | 0 | 16 | 64 | 14/30, 0/0, 0 | fdot2 1 | swz 10 |
| lfm3_audio.hip:230 | `lfm3_repeat_rows_f16` | 256 | 13 (16) | 18 | 0 | 0 | 16 | 8 | 13/10, 0/0, 0 | – | – |
| lfm3_audio.hip:240 | `lfm3_depth_z_f16` | 256 | 8 (8) | 14 | 0 | 0 | 16 | 8 | 8/14, 0/0, 0 | – | – |
| lfm3_audio.hip:252 | `lfm3_codebook_sum_f16` | 256 | 7 (8) | 15 | 0 | 0 | 16 | 8 | 6/15, 0/0, 0 | – | – |
| lfm3_block.hip:25 | `lfm3_embed_gather_f16` | 256 | 9 (16) | 18 | 0 | 0 | 16 | 8 | 9/15, 0/0, 0 | – | – |
| lfm3_block.hip:48 | `lfm3_rmsnorm_f16` | 256 | 25 (32) | 20 | 32 | 0 | 16 | 8 | 28/20, 0/0, 0 | – | swz 10 |
| lfm3_block.hip:117 | `lfm3_post_add_rmsnorm_f16` | 256 | 27 (32) | 22 | 32 | 0 | 16 | 8 | 27/22, 0/0, 0 | – | swz 20 |
| lfm3_block.hip:205 | `lfm3_add_f16` | 256 | 6 (8) | 10 | 0 | 0 | 16 | 8 | 6/10, 0/0, 0 | – | – |
| lfm3_block.hip:216 | `lfm3_layernorm_f16` | 256 | 26 (32) | 20 | 32 | 0 | 16 | 8 | 26/20, 0/0, 0 | – | swz 20 |
| lfm3_block.hip:288 | `lfm3_bias_act_f16` | 256 | 9 (16) | 22 | 0 | 0 | 16 | 8 | 11/18, 0/0, 0 | – | – |
| lfm3_block.hip:305 | `lfm3_swiglu_f16` | 256 | 10 (16) | 10 | 0 | 0 | 16 | 8 | 10/10, 0/0, 0 | – | – |
| lfm3_block.hip:361 | `lfm3_short_conv_f16` | 128 | 32 (32) | 32 | 0 | 0 | 16 | 16 | 33/31, 0/0, 0 | – | – |
| lfm3_block.hip:401 | `lfm3_qk_prep_f16` | 32 | 28 (32) | 39 | 0 | 0 | 16 | 64 | 32/39, 0/0, 0 | – | swz 5 |
| lfm3_block.hip:472 | `lfm3_attn_split_f16` | 256 | 34 (72) | 47 | 19072 | 0 | 12 | 6 | 38/48, 0/0, 0 | fdot2 20 | swz 10 |
| lfm3_block.hip:572 | `lfm3_attn_combine_f16` | 32 | 13 (16) | 19 | 0 | 0 | 16 | 64 | 13/21, 0/0, 0 | – | – |
| lfm3_block.hip:626 | `lfm3_attn_tiled_f16` | 128 | 172 (200) | 34 | 28288 | 0 | 4 | 4 | 172/34, 0/0, 0 | fdot2 64 | swz 4 |
| lfm3_vision.hip:26 | `lfm3_vconv_f16` | 128 | 27 (32) | 38 | 0 | 0 | 16 | 16 | 29/37, 0/0, 0 | – | – |
| lfm3_vision.hip:75 | `lfm3_vqk_prep_f16` | 32 | 22 (24) | 21 | 0 | 0 | 16 | 64 | 22/20, 0/0, 0 | – | swz 5 |
| lfm3_vision.hip:99 | `lfm3_vattn_f16` | 128 | 106 (168) | 26 | 22528 | 0 | 5 | 5 | 103/26, 0/0, 0 | fdot2 96 | swz 24, perm 8 |
| lfm3_vision.hip:474 | `lfm3_nv12_to_rgb` | 256 | 7 (8) | 10 | 0 | 0 | 16 | 8 | 7/9, 0/0, 0 | – | – |
| lfm3_vision.hip:495 | `lfm3_resize_h` | 128 | 28 (88) | 14 | 12288 | 0 | 10 | 10 | 28/17, 0/0, 0 | – | – |
| lfm3_vision.hip:538 | `lfm3_resize_v_patchify` | 128 | 33 (40) | 21 | 1040 | 0 | 16 | 16 | 47/24, 0/0, 0 | – | – |
| p2p_allreduce.hip:267 | `p2p_allreduce_f16` | 256 | 69 (72) | 67 | 8 | 0 | 12 | 6 | 69/66, 0/0, 0 | – | – |
| p2p_allreduce.hip:272 | `p2p_allreduce_f32` | 256 | 37 (40) | 67 | 8 | 0 | 16 | 8 | 37/66, 0/0, 0 | – | – |
| p2p_allreduce.hip:291 | `p2p_argmax_f32` | 256 | 21 (24) | 70 | 8 | 0 | 16 | 8 | 32/69, 0/0, 0 | – | – |
| p2p_allreduce.hip:328 | `p2p_zero_u32` | 256 | 4 (8) | 9 | 0 | 0 | 16 | 8 | 4/13, 0/0, 0 | – | – |
| qwen4_gdn.hip:8 | `qwen4_gdn_conv_silu_f16` | 256 | 31 (32) | 14 | 0 | 0 | 16 | 8 | 31/14, 0/0, 0 | – | perm 1 |
| qwen4_gdn.hip:47 | `qwen4_gdn_step_f32` | 128 | 45 (48) | 39 | 1584 | 0 | 16 | 16 | 45/39, 0/0, 0 | – | swz 25 |
| qwen4_gdn.hip:143 | `qwen4_gdn_recurrence_f32` | 128 | 60 (64) | 34 | 1056 | 0 | 16 | 16 | 60/36, 0/0, 0 | – | swz 50 |
| qwen4_gdn.hip:248 | `qwen4_gdn_norm_gate_f16` | 128 | 13 (16) | 18 | 16 | 0 | 16 | 16 | 13/18, 0/0, 0 | – | swz 5 |
| qwen4_hc.hip:5 | `qwen4_hc_expand_f16` | 256 | 9 (16) | 18 | 0 | 0 | 16 | 8 | 9/18, 0/0, 0 | – | – |
| qwen4_hc.hip:32 | `qwen4_hc_norm_f16` | 256 | 22 (24) | 20 | 32 | 0 | 16 | 8 | 22/20, 0/0, 0 | – | swz 10 |
| qwen4_hc.hip:108 | `qwen4_hc_silu_div_f16` | 256 | 14 (16) | 12 | 0 | 0 | 16 | 8 | 14/12, 0/0, 0 | – | – |
| qwen4_hc.hip:141 | `qwen4_hc_gate_mix_f16` | 256 | 12 (16) | 18 | 0 | 0 | 16 | 8 | 12/18, 0/0, 0 | – | – |
| qwen4_hc.hip:163 | `qwen4_hc_combine_f16` | 256 | 15 (16) | 18 | 0 | 0 | 16 | 8 | 15/17, 0/0, 0 | – | – |
| qwen4_hc.hip:211 | `qwen4_hc_down_silu_inj_f16` | 64 | 20 (24) | 23 | 0 | 0 | 16 | 32 | 17/23, 0/0, 0 | fdot2 5 | swz 5 |
| qwen4_hc.hip:267 | `qwen4_hc_up_gate_mix_f16` | 128 | 33 (40) | 34 | 2056 | 0 | 16 | 16 | 33/34, 0/0, 0 | fdot2 5 | swz 5 |
| qwen4_megakernel.hip:659 | `qwen4_decode_megakernel` | 256 / 8,16 | 109 (112) | 107 | 16464 | 0 | 9 | 4 | 107/107, 0/7, 8 | fdot2 185, sdot4 252 | bperm 160, swz 1590, perm 273 |
| qwen4_moe.hip:6 | `qwen4_router_topk8_f32` | 256 | 22 (24) | 23 | 10240 | 0 | 16 | 8 | 23/23, 0/0, 0 | fdot2 5 | swz 25 |
| qwen4_moe.hip:63 | `qwen4_moe_combine_f16` | 256 | 35 (40) | 28 | 96 | 0 | 16 | 8 | 27/28, 0/0, 0 | fdot2 5 | swz 5 |
| qwen4_moe.hip:159 | `qwen4_moe_hc_combine_f16` | 256 | 37 (40) | 47 | 160 | 0 | 16 | 8 | 28/45, 0/0, 0 | fdot2 5 | swz 5 |
| qwen4_moe.hip:281 | `qwen4_embed_int8_f16` | 256 | 4 (8) | 14 | 0 | 0 | 16 | 8 | 4/14, 0/0, 0 | – | – |
| qwen4_ple.hip:6 | `qwen4_ple_gate_f16` | 256 | 37 (40) | 34 | 32 | 0 | 16 | 8 | 37/34, 0/0, 0 | – | swz 40 |
| qwen4_ple.hip:31 | `qwen4_ple_conv_add_f16` | 256 | 21 (24) | 24 | 0 | 0 | 16 | 8 | 17/26, 0/0, 0 | – | – |
| qwen4_qsa.hip:11 | `qwen4_qsa_prep_f16` | 128 | 23 (24) | 42 | 16 | 0 | 16 | 16 | 27/43, 0/0, 0 | – | bperm 16, swz 46 |
| qwen4_qsa.hip:95 | `qwen4_qsa_idx_prep_f16` | 128 | 22 (24) | 43 | 16 | 0 | 16 | 16 | 19/43, 0/0, 0 | – | swz 10 |
| qwen4_qsa.hip:166 | `qwen4_qsa_idx_ring_commit_f16` | 128 | 7 (8) | 20 | 0 | 0 | 16 | 16 | 7/20, 0/0, 0 | – | – |
| qwen4_qsa.hip:185 | `qwen4_qsa_idx_topk` | 256 | 23 (24) | 36 | 2056 | 0 | 16 | 8 | 25/37, 0/0, 0 | fdot2 12 | bperm 34, swz 4 |
| qwen4_qsa.hip:229 | `qwen4_qsa_attn_f16` | 256 | 54 (56) | 68 | 8200 | 0 | 16 | 8 | 50/70, 0/0, 0 | fdot2 4 | swz 10 |
| qwen4_qsa.hip:244 | `qwen4_qsa_attn_split_f16` | 256 | 51 (56) | 71 | 8200 | 0 | 16 | 8 | 48/73, 0/0, 0 | fdot2 4 | swz 10 |
| qwen4_qsa.hip:260 | `qwen4_qsa_attn_reduce_f16` | 128 | 13 (16) | 22 | 0 | 0 | 16 | 16 | 14/22, 0/0, 0 | – | – |
| qwen4_qsa_ws.hip:20 | `qwen4_qsa_tail_union_warmup` | 256 | 23 (24) | 36 | 1032 | 0 | 16 | 8 | 25/37, 0/0, 0 | – | bperm 34 |
| qwen4_qsa_ws.hip:89 | `qwen4_qsa_miss_plan` | 256 | 19 (24) | 44 | 16384 | 0 | 16 | 8 | 18/44, 0/0, 0 | – | – |
| qwen4_vision.hip:78 | `qwen4_vit_gemm_f16` | 128 | 144 (168) | 33 | 24576 | 0 | 5 | 5 | 140/33, 0/0, 0 | fdot2 384 | – |
| qwen4_vision.hip:112 | `qwen4_vit_pos_add_f16` | 256 | 16 (16) | 21 | 0 | 0 | 16 | 8 | 16/21, 0/0, 0 | – | – |
| qwen4_vision.hip:157 | `qwen4_vit_qkv_rope_f16` | 64 | 15 (16) | 17 | 0 | 0 | 16 | 32 | 14/17, 0/0, 0 | – | – |
| qwen4_vision.hip:188 | `qwen4_vit_attn_f16` | 128 | 62 (136) | 24 | 17152 | 0 | 7 | 7 | 59/25, 0/0, 0 | fdot2 52 | swz 12, perm 8 |
| qwen4_vision.hip:539 | `qwen4_embed_inject_f16` | 256 | 9 (16) | 16 | 0 | 0 | 16 | 8 | 9/16, 0/0, 0 | – | – |

## Sources

[^hx-tip]: hix2 commit `738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6` (2026-12-08 21:27 Paris), [commit](https://github.com/BlivionIaG/hix2/commit/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6). `bc8052863bcadb6d1e41bc8a8ca511a4e0ddddf0` (21:39 Paris) is the later tip when this page was written.
[^hx-readme-intro]: [README.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/README.md); [docs/ARCHITECTURE.md §2.1-2.3](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/ARCHITECTURE.md): `KfdAql` opens `/dev/kfd`, 64-byte AQL rings, `.hsaco` via `elf_hsaco.zig`, H2D/D2D by compute blit kernels.
[^hx-later]: `git diff --stat 738fdd2e origin/main` touches only `README.md` and `docs/BENCHMARKS.md`; the diff is empty for `kernels build.zig Dockerfile abi src`. [bc80528](https://github.com/BlivionIaG/hix2/commit/bc8052863bcadb6d1e41bc8a8ca511a4e0ddddf0).
[^hx-ci]: CI run [48040860177](https://github.com/BlivionIaG/hix2/actions/runs/48040860177) (success, 2026-12-08 10:33 UTC), job `isa-audit-matrix (gfx1030)` id 147389500552, `ROCM_BUILDER_IMAGE: rocm/dev-ubuntu-24.04:7.2.4`, `-Dllvm-bin=/opt/rocm/llvm/bin`. Run head is `5309d309`; `git diff 5309d309 738fdd2e -- kernels build.zig Dockerfile` is empty. Log text read with `gh run view --job … --log`; it is not committed in the repo.
[^hx-inv]: [build.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/build.zig) module list L180-495; `grep -c __global__ kernels/hip/*.hip` sums to 163; 163 names in the CI log equal the 163 compiled on the box.
[^hx-asm]: [hix2_rdna.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_rdna.h) L42, L56, L63; [hix2_mega_sync.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_mega_sync.h) L52-67, L88-120.
[^hx-audit]: [kernels/check_isa.py](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/check_isa.py) L18-19, L33-38 (occupancy model: pool 1024, step 16), L153-172; [build.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/build.zig) L99-125 (`install_step.step.dependOn(&audit_cmd.step)`).
[^hx-build]: [build.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/build.zig) L59-98: `clang -x hip --cuda-device-only --rocm-path -O3 --offload-arch -S`, `llvm-mc -triple amdgcn-amd-amdhsa -mcpu`, `ld.lld -shared`.
[^hx-docker]: [Dockerfile](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/Dockerfile) L1; [build.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/build.zig) L500-501 (defaults `/opt/rocm/core-7.14/llvm/bin`, `/opt/rocm/core-7.14`).
[^hx-rel]: [release v0.2.0](https://github.com/BlivionIaG/hix2/releases/tag/v0.2.0) gfx1030 tarball, 17 `.hsaco`; `llvm-readelf-17 -p .comment` and `--notes`; kernel descriptors read at byte 48 (`compute_pgm_rsrc1`). Older source than `738fdd2e`.
[^hx-dot]: [hix2_rdna.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_rdna.h) L27-33 (`sdot4_i8`), [hix2_common.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_common.h) L137 (`__builtin_amdgcn_fdot2`).
[^hx-imega]: [inkling2_megakernel.hip](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/inkling2_megakernel.hip) L1142-1145 (declaration and attributes), L556 (`partition_ctas`), L571, L574-L700 (`mega_p2p_*`), L1256, L1268-1276 (doorbell poll), L1479, L2508, L3123.
[^hx-qmega]: [qwen4_megakernel.hip](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/qwen4_megakernel.hip) L7-8 (256 threads, 8 waves), L95-100, L657-660, L763-774, L857.
[^hx-launch]: [src/model/inkling2/decode.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/model/inkling2/decode.zig) L1950-1957; [src/model/qwen4/megakernel.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/model/qwen4/megakernel.zig) L519-530.
[^hx-ctas]: [src/hal/hal.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/hal/hal.zig) L378-385; [megakernel.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/model/qwen4/megakernel.zig) L10, L25-27, L633; [abi/hix2_inkling2_abi.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/abi/hix2_inkling2_abi.h) L139-140 (`HIX2_MEGA_CTAS 72`, `MAX 256`); [src/hal/kfd_aql.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/hal/kfd_aql.zig) L1221-1222.
[^hx-bench]: [docs/BENCHMARKS.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/BENCHMARKS.md) L4, L6, L24-29.
[^hx-sync]: [kernels/hip/hix2_mega_sync.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_mega_sync.h) L30-50 (`partition_ctas`), L52-67, L75-121 (barrier), L125-153 (grid / group sync).
[^hx-p2p-doc]: [docs/ARCHITECTURE.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/ARCHITECTURE.md) §2.3 items 1-3; [src/sched/p2p_tp.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/sched/p2p_tp.zig) L15-26 (`pickBlocks`, `pickArgmaxBlocks`), L123, L231, L313.
[^hx-p2p]: [p2p_allreduce.hip](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/p2p_allreduce.hip) L5-146 (`p2p_exchange_barrier`; L77-90 push, L109-134 arrive and publish), L226, L267-295; [hix2_p2p_common.h](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip/hix2_p2p_common.h) L51-72 (`announce`), L73-130 (`wait_peers`).
[^hx-v5]: [docs/ARCHITECTURE.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/ARCHITECTURE.md) L116-117, L145-146, L160; kernels `hi2_v5.hip`, `hi2_prefill_a8.hip` rows in the table.
[^hx-ver]: [src/loader/model_config.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/loader/model_config.zig) L374-392 (`parseHi2QuantVersion`), L475-476, L980. Not executed; read only. `grep -rniE 'hi2[ _-]?v6|u24|trellis'` over `*.zig *.md *.h *.hip *.py` finds nothing.
[^hx-readme]: [README.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/README.md) L92; [docs/BENCHMARKS.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/BENCHMARKS.md) L4, L18, L24-29.
[^hx-pr64]: [PR #64](https://github.com/BlivionIaG/hix2/pull/64) "perf(qwen4): pipeline HI2v5 decode, Split-K, HyperConnections & barrier elimination", state OPEN, head `5ba80227c7b0c5d95728dcfd08cf55a5cfef3c11`, base `main`; merge-base with `738fdd2e` is `5309d309`. `git diff --stat 738fdd2e origin/perf/qwen4-decode-roofline -- kernels build.zig`: 9 files, +2,472 / −402. README `bc805286` quotes "PR #64 megakernel" numbers.

## Sources

- hix2 at `738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6`: [README.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/README.md), [build.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/build.zig), [Dockerfile](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/Dockerfile), [kernels/check_isa.py](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/check_isa.py), [kernels/hip/](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/kernels/hip), [docs/ARCHITECTURE.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/ARCHITECTURE.md), [docs/BENCHMARKS.md](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/docs/BENCHMARKS.md), [src/loader/model_config.zig](https://github.com/BlivionIaG/hix2/blob/738fdd2e7b9fbf11a7db22ff129d5b9fc3900ac6/src/loader/model_config.zig). Fetched 2026-12-08.
- CI: [run 48040860177](https://github.com/BlivionIaG/hix2/actions/runs/48040860177), job `isa-audit-matrix (gfx1030)`.
- Release: [v0.2.0](https://github.com/BlivionIaG/hix2/releases/tag/v0.2.0).
- Open PR: [#64](https://github.com/BlivionIaG/hix2/pull/64).
- Box method: clang 17.0.6 device-only with the shims described above; harness is not committed to this wiki.
