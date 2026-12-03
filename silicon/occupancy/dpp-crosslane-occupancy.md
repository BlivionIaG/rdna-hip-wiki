---
title: "Cross-lane ops (DPP / permlane / ds_bpermute / wave.reduce) vs effective occupancy (gfx1030)"
sources:
  - https://llvm.org/docs/CommandGuide/llvm-calc-occupancy.html
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/skinny_gemms_int4.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af
  - https://llvm.org/docs/AMDGPUUsage.html
  - https://github.com/opengfx1030/vllm-rdna/commit/5864b4e567c8a5591703edba69cfa7b0537e3eed
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/gdn_prefill_delta_h_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/mono_qsa_decode_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/rebase-v0.32.0-inventory.md
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu
---

# Cross-lane ops (DPP / permlane / ds_bpermute / wave.reduce) vs effective occupancy (gfx1030)

Lock: **Cross-lane data movement is not a PIX / `llvm-calc-occupancy` MaxWaves row.** DPP and `v_permlane*` are plain VALU (no LDS bytes, no waitcnt). `ds_bpermute_b32` / `ds_permute_b32` / `ds_swizzle_b32` run on the **LDS pipe** but allocate **no** LDS (`group_segment_fixed_size` stays 0), so they never lower `MaxWGsLDS`. What they cost is time inside a slot you already hold: each `__shfl_xor` step is an LDS-pipe op plus an `s_waitcnt lgkmcnt(0)` park, and `__builtin_amdgcn_wave_reduce_*` on gfx1030 is a **serial `v_readlane` loop**, not DPP. Sibling of [waitcnt-occupancy.md](waitcnt-occupancy.md) (lgkm parks), [exec-divergence-occupancy.md](exec-divergence-occupancy.md) (DPP/permlane want full EXEC) and [lds-bank-occupancy.md](../lds-and-tiles/lds-bank-occupancy.md) (bpermute shares the LDS pipe with real tile traffic).[^llvm-calc-occupancy]

**Closes an open item:** [hip-craft.md](../hip-craft/hip-craft.md) §5.3 listed "DPP `0x118/0x114/0x112/0x111` wave32 reduce encodings vs ISA 70648 — not verified". Verified this pass: they are `row_shr:8/4/2/1`, legal on gfx1030, and the extras `REDUCE_SUM_DPP_WAVE32` (`csrc/rocm/skinny_gemms_int4.cu`, `rdna_extras` @ `c6d99ca3`, read 2026-10-08) is correct as written for `THRDS == 32` (result in lane 31). No extras change is needed.[^isa70648][^extras-skinny-gemms-int4-cu][^commit-c6d99ca3]

No tok/s. No ms. Do not restate the FA pin.

Date: **2026-10-08** Europe/Paris.

Companions: [dpp-bitwise-reduce-order.md](dpp-bitwise-reduce-order.md) (bitwise `warp_sum` order, compiler auto-fold), [occupancy-composite.md](occupancy-composite.md), [waitcnt-occupancy.md](waitcnt-occupancy.md), [exec-divergence-occupancy.md](exec-divergence-occupancy.md), [lds-bank-occupancy.md](../lds-and-tiles/lds-bank-occupancy.md), [lds-occupancy.md](../lds-and-tiles/lds-occupancy.md), [atomic-occupancy.md](atomic-occupancy.md) (register pre-reduce before the CAS), [hip-craft.md](../hip-craft/hip-craft.md) §5.2, [lds-tiles.md](../lds-and-tiles/lds-tiles.md) (row-max / row-sum), [../toolchain/compiler/README.md](../../toolchain/compiler/README.md) (`__shfl_xor` `v_cndmask` fix, rocm-systems#11618), [../kernels/skinny-gemm.md](../../kernels/gemm-moe/skinny-gemm.md).



## Take / Leave

| | |
|---|---|
| **Take** | Full wave32 reduce, every lane gets the result: **`row_xmask:1,2,4,8` + `v_permlanex16_b32`**. 4 DPP-fused VALU + 1 permlane + 1 add, zero LDS ops, zero waitcnt. This is exactly what LLVM's own atomic optimizer (DPP strategy) emits on gfx1030 (probe §3). Ascending order: same sum, **not** bitwise equal to a `__shfl_xor` `warp_sum` (descending 16→1). For bit parity use the descending chain in [dpp-bitwise-reduce-order.md](dpp-bitwise-reduce-order.md). |
| **Take** | Reduce-to-one-lane (store from the last lane): `row_shr:8,4,2,1` (`0x118/0x114/0x112/0x111`) leaves each 16-lane row's sum in lanes 15 and 31; one cross-row step finishes it. That is the extras `REDUCE_SUM_DPP_WAVE32` shape — correct on gfx1030. |
| **Take** | For the cross-row step prefer `v_permlanex16_b32` (VALU) over `__shfl_xor(v, 16)` (`ds_bpermute` + `lgkmcnt(0)`). **Later** craft only: one LDS-pipe op per reduced value at the end of the K loop; A/B, not a fix. Fork call (VLLM_FORK_Manager), not this page. |
| **Take** | Butterflies written as `for (off = 16; off; off >>= 1) v += __shfl_xor(v, off)` cost **5 `ds_bpermute` + 5 `lgkmcnt(0)` parks** per value on gfx1030 (probe). Hot per-row loops (`rdna_fused_glue.cu` `wave_reduce<MT>`, skinny int4 MoE, sparse-MLA partials) are the places a DPP rewrite would bite. **Later**, A/B only. |
| **Take** | For max / min reductions pass the identity as `old` (`-inf` / `+inf`) and keep `bound_ctrl` off; `0` is only an identity for sum. Without `nnan` (`-ffinite-math-only` / fast-math) `fmaxf` adds a `v_max x,x` canonicalize per step and DPP does not fuse into the max (probe). |
| **Take** | No `s_nop` padding is needed on gfx1030 between a VALU write and a DPP read of that VGPR (ISA 70648 §4.5: "Inserting S_NOP is not required to achieve correct operation"; probe: gfx906 gets `s_nop 1`, gfx1030 none). Copied gfx9 inline asm with `v_nop; v_nop` before `v_*_dpp` is dead weight on gfx1030. [^isa70648] |
| **Take** | Keep DPP / permlane under **full EXEC** (ISA §6.9: scan needs EXEC all 1s; seed unused lanes with the identity). ISA §6.10 also says `V_PERMLANE` may not immediately follow `V_CMPX` (insert any VALU). clang 22 does **not** pad this on gfx1030 (its `vcmpx-permlane-hazard` feature is gfx101x-only; forcing it inserts `v_mov_b32 v1, v1`). Doc and compiler disagree; not silicon-tested. If you hand-write permlane inside a branch, add a dummy VALU yourself. [^isa70648] |
| **Leave** | Do **not** use `row_bcast:15/31` (`0x142/0x143`) or `wave_shl/shr/rol/ror` (`0x130–0x13C`) on gfx1030 — removed in GFX10. `llvm-mc` rejects them; clang hard-errors "Invalid dpp_ctrl value: broadcasts are not supported on GFX10+". A gfx9 reduce copy fails at compile time, not silently. |
| **Leave** | Do **not** trust `__builtin_amdgcn_wave_reduce_*` (`llvm.amdgcn.wave.reduce.*`) strategy hint 2 = DPP on gfx1030. clang 22.1.8 emits the same `s_ff1` / `v_readlane` / SALU-add loop for hints 0, 1 and 2 (up to 32 serial trips for a divergent value; `fadd_f32` adds a `v_add` + `v_readfirstlane` per trip). The ROCm 7.14 amd-llvm pin is not verified here. |
| **Leave** | Do **not** count `ds_bpermute` / `ds_swizzle` as LDS allocation in `--lds=` or `MaxWGsLDS` (ISA §10.4.4: "use the LDS hardware but do not use any memory storage, and may be used by waves which have not allocated any LDS space"). Effective occupancy only. [^isa70648] |
| **Leave** | Do **not** invent DPP / permlane / bpermute latency or throughput numbers. ISA 70648 gives none per op. [^isa70648] |
| **Leave** | Do **not** open UNC / retip extras / edit `rdna_extras` from this page. |

## 1. What the ISA says (RDNA 2, Document 70648; local text `/workspace/rdna2-src/rdna2-isa.txt`)

- §6.9 DPP: two forms, **DPP8** (arbitrary swizzle inside 8-lane groups) and **DPP16** (fixed swizzles inside 16-lane rows). VOP1/VOP2 only (and VOPC for DPP8). Scan needs EXEC all 1s; "Readlane, readfirstlane and writelane cannot be used with DPP."
- Table 91 DPP_CTRL (~16670): `QUAD_PERM 000–0FF`, `ROW_SL 101–10F`, `ROW_SR 111–11F`, `ROW_RR 121–12F`, `ROW_MIRROR 140`, `ROW_HALF_MIRROR 141`. **No** `ROW_BCAST` / `WAVE_*`. The table is also silent on `ROW_SHARE 150–15F` / `ROW_XMASK 160–16F`; LLVM accepts both for GFX10+ and AMD's own compiler emits `row_xmask` on gfx1030 (§3), so treat them as legal with that caveat.
- §6.10: `V_PERMLANE` may not occur immediately after a `V_CMPX`; insert any VALU.
- §4.5: "Inserting S_NOP is not required to achieve correct operation."
- §10.4.4 LDS lane-permute ops: `ds_permute_b32` (scatter) / `ds_bpermute_b32` (gather) across 32 lanes; index in **bytes** (×4), only bits [6:2] used, wraps; EXEC honored; reading a disabled lane returns 0; no LDS storage used.


```mermaid
flowchart LR
  subgraph A["Full wave32 reduce (every lane gets the sum)"]
    a1["v_add_dpp row_xmask:1"] --> a2["row_xmask:2"] --> a3["row_xmask:4"] --> a4["row_xmask:8"] --> a5["v_permlanex16_b32 + v_add"]
  end
  subgraph B["extras REDUCE_SUM_DPP_WAVE32 (sum in last lane)"]
    b1["v_add_dpp row_shr:8 (0x118)"] --> b2["row_shr:4 (0x114)"] --> b3["row_shr:2 (0x112)"] --> b4["row_shr:1 (0x111)"] --> b5["cross-row: __shfl_xor(v,16)<br/>= ds_bpermute + lgkmcnt(0)"]
  end
```

*Diagram: The two reduce shapes from Take/Leave and the probe table: path A is all VALU (0 LDS ops, no waitcnt); path B is what extras ships and is correct on gfx1030, with one LDS-pipe step that `v_permlanex16_b32` could replace (Later).*[^isa70648][^probe-dpp]

## 2. Cost model inside a held slot

| Op | Pipe | Waitcnt | LDS bytes | Notes |
|---|---|---|---|---|
| `v_*_dpp` (DPP16 / DPP8) | VALU | none | 0 | Usually fuses into the add/max (`v_add_f32_dpp`). Needs a temp VGPR when it cannot fuse. |
| `v_permlane16_b32` / `v_permlanex16_b32` | VALU (VOP3) | none | 0 | Selects are SGPR/literal; LLVM adds a `v_mov` copy of the source (+1 VGPR live). [^probe-dpp] |
| `ds_bpermute_b32` / `ds_permute_b32` / `ds_swizzle_b32` | LDS pipe | `lgkmcnt` | 0 | Shares the WGP LDS pipe with tile `ds_read`/`ds_write`; every dependent step parks on `lgkmcnt(0)`. HIP `__shfl*` lowers here. |
| `v_readlane_b32` loop (`wave_reduce_*`) | VALU→SALU per lane | none | 0 | Serial, ≤ 32 trips for wave32; SALU-bound, the wave sits in its slot. |

## 3. Probe (box, upstream clang/LLVM 22.1.8 — not the ROCm 7.14 pin)

Files: `/workspace/dpp-probe/` (`p.hip`, `q.hip`, `m.hip`, `h.hip`, `ao.hip`, `*.s`). `clang-22 -x hip --cuda-device-only -nogpulib -nogpuinc --offload-arch=gfx1030 -O3 -S`; `llvm-mc-22 -mcpu=gfx1030 -show-encoding`.[^probe-dpp]

| Case | gfx1030 | Contrast |
|---|---|---|
| `row_shr:1/8`, `row_ror:4`, `row_mirror`, `quad_perm`, `row_share:3`, `row_xmask:1`, `dpp8` | encode (`row_shr:8` byte `0x18`, `row_xmask:1` `0x61`) | gfx906: `row_share`/`row_xmask`/`dpp8` invalid |
| `row_bcast:15/31`, `wave_shl/shr/rol/ror` | `llvm-mc`: not a valid operand; clang: "broadcasts are not supported on GFX10+" | gfx906 encodes `0x142/0x143/0x130…` |
| `update_dpp` `0x111,0x112,0x114,0x118` after a VALU write | `v_add_f32_dpp … row_shr:N bound_ctrl:1`, **no `s_nop`** | gfx906: `s_nop 1` before each DPP |
| `__builtin_amdgcn_mov_dpp(float, …)` (extras macro form) | `bitcast float→i32` (no `v_cvt`), fuses to `v_add_f32_dpp` | — |
| extras `REDUCE_SUM_DPP_WAVE32` + `__shfl_xor(v,16)` (bpermute) | 4× `v_add_f32_dpp row_shr` + 1 `ds_bpermute` + `lgkmcnt(0)` | same with `permlanex16`: 0 LDS ops |
| 5-step `ds_bpermute` butterfly | 5 `ds_bpermute_b32`, 5 `s_waitcnt lgkmcnt(0)`, `group_segment_fixed_size: 0` | — |
| `row_xmask:1,2,4,8` + `permlanex16` sum | 4 fused `v_add_f32_dpp row_xmask` + `v_permlanex16_b32`, no waitcnt | — |
| same, fmax with `-inf` old | 4× `v_mov_b32_dpp` + `v_max` + canonicalize `v_max x,x`; with `-ffinite-math-only` the canonicalize goes | — |
| `__builtin_amdgcn_wave_reduce_add_u32(v, 0/1/2)`, `…_fadd_f32(v, 2)` | `s_ff1` / `v_readlane` / `s_add` (`v_add_f32` + `v_readfirstlane`) loop for **all** hints | — |
| atomic optimizer `-amdgpu-atomic-optimizer-strategy=DPP`, divergent i32 add | `v_add_nc_u32_dpp row_xmask:1,2,4,8` + `v_permlanex16_b32` + one `global_atomic_add` | — |
| `v_cmpx` → `v_permlanex16` (divergent branch) | no VALU inserted (SALU only between) | `+vcmpx-permlane-hazard`: `v_mov_b32 v1, v1` inserted; gfx1010 avoids `v_cmpx` entirely |

## 4. Extras read (no edit; `rdna_extras` @ `c6d99ca3`, 2026-10-08)

- `skinny_gemms_int4.cu` `REDUCE_SUM_DPP_WAVE32` under `__HIP__GFX1X__`: `row_shr:8,4,2,1` + `__shfl_xor(val,16)`, store from `threadIdx.x == THRDS-1` with launch `THRDS = 32` → **correct**. Cross-row step is a bpermute (Later craft above).
- `__shfl_xor` butterflies (5 steps) in `rdna_fused_glue.cu` `wave_reduce<MT>`, skinny int4 MoE/dense tails, `sparse_mla_rdna2.cu` (historical name; `rdna/dsv4/sparse_mla_decode.cu` at `1dc3bac4`), `layernorm.cu`;[^dpp-tip-shfl] short 1–8 xor steps in the GDN kernels. All correct; all on the LDS pipe.
- `attention.cu` `v_nop; v_nop; v_*_dpp row_ror` inline asm sits under `__HIP__GFX9__` (MFMA paged attention) → **Leave**; not a gfx1030 path.
- No `wave_reduce_*`, `permlane*`, or `row_bcast` in the 52 rdna/rocm sources read.

## Dest @ `00f106c5`: DPP `row_xmask` gated per device arch; Inkling-2 cross-lane use (2026-11-23)

- **Gate (`5864b4e5`).** `gdn_ksum_dpp` (GDN prefill delta-h) and `xor_dpp<M>` (monolithic QSA decode) now emit `update_dpp` only under `__GFX10__ || __GFX11__ || __GFX12__`. Other device passes use the shuffle tree (`gdn_ksum`, `__shfl_xor(v, M, 32)`). The fork's inventory doc says the first six-architecture build stopped on these GFX10-only `row_xmask` controls. The gfx1030 instruction path is unchanged.[^f-00f106c5-gdn-dpp][^f-00f106c5-qsa-dpp][^c-5864b4e5]
- **Inkling-2 attention.** `i2_row_xor<M>` is `update_dpp` control `0x160 + M` (`row_xmask`, M < 16), and `i2_row_share<N>` is `0x150 + N` (`row_share`). The pipelined prefill tile uses `row_xmask` for the row max instead of `ds_bpermute`, and uses `row_share` to hand register-resident probability pairs to the row, so no P tile goes through LDS.[^f-00f106c5-i2-dpp][^f-00f106c5-i2-pipe]
- **Inkling-2 fused chain / glue.** The `xor_lane<O>` butterfly is `permlanex16` for lane^16, then `row_xmask:8` (`0x168`), `row_xmask:4` (`0x164`), and `quad_perm` `0x4E` / `0xB1`. This is the full-wave reduce shape in the Take row above, with no LDS ops. These files compile device code only for gfx1030.[^f-00f106c5-fuse-xor]
- **Inkling-2 glue (update @ `f22c794a`, 2026-11-24).** `inkling2_glue_rdna2.cu` now has the same butterfly as `xor_lane_i32<O>` / `xor_lane<O>` under `__HIP__RDNA2__`, with `__shfl_xor` kept for other device passes. `wave_sum`, `wave_max`, `block_sum` (so `rms_norm`), a new interleaved `wave_sum_n<N>` and the router top-k arg-max (value and id) all use it. The source calls it "bit-identical to shfl_xor". *Correction / historical @ `d71bddca`:* the glue file's `wave_sum` / `wave_max` and top-k were still `__shfl_xor` loops until this change, so the bullet above held only for the fused chain at `00f106c5`. Details: [inkling2-mini-hip.md](../../kernels/models/inkling2-mini-hip.md).[^f-f22c794a-glue-xor][^f-d71bddca-glue-shfl]
- **Inkling-2 DSpark draft (update @ `ba9b43bc`, 2026-11-24).** `inkling2_dspark_rdna2.cu` adds `dspark_xor_lane<O>` under `__HIP__RDNA2__`. It is the same butterfly: `permlanex16` with selects `0x76543210` / `0xfedcba98`, then `update_dpp` `0x168` / `0x164` / `0x4E` / `0xB1`, all with row and bank mask `0xF` and `bound_ctrl` off. Other device passes keep `__shfl_xor`. `warp_sum` and `warp_max` use it, so the split-KV online softmax max and sum have no `ds_bpermute`. The GEMV K-split, Markov-step and argmax `__shfl_xor` loops in that file are unchanged. Kernel geometry and LDS are on the [Inkling-2 page](../../kernels/models/inkling2-mini-hip.md).[^f-ba9b43bc-dspark-xor] *Historical @ `f22c794a`:* `warp_sum` / `warp_max` were the 5-step `__shfl_xor` loop.[^f-f22c794a-dspark-shfl]

## Bitwise order and compiler auto-fold (2026-12-03)

[dpp-bitwise-reduce-order.md](dpp-bitwise-reduce-order.md) adds three things. (1) A DPP chain is bitwise equal to `warp_sum` only if it pairs lanes in the same descending xor order: `permlanex16`, `row_ror:8`/`row_xmask:8`, `row_xmask:4`, `quad_perm 0x4E`, `0xB1`. The `row_xmask:1,2,4,8` + `permlanex16` and `row_shr:8,4,2,1` shapes on this page are valid reductions with a different grouping. (2) LLVM `17cc4f77` (`17cc4f77109d91e42731bc128ecec12569afb7f5`) (constant shuffle patterns → DPP/permlane/swizzle) plus `c9355b8e` (`c9355b8eb0e27299853f17d9ea823bf37fd01d9f`) (`mbcnt` range, folds the HIP bounds check) make LLVM trunk compile a plain `__shfl_xor` butterfly to that chain with 0 `ds_bpermute`. ROCm 10.0.0 folds only a raw lane-xor helper, and ROCm 7.14.0 folds neither. (3) No VGPR or occupancy change in any variant. Trigger: Strata patch 0008 (Vop3p/dual-6900xt-flash-next-tuning `08887bdadfe3b98b2147948b301fa8717645a358`).

## Sources

1. RDNA 2 ISA Reference Guide (AMD, Document 70648) — §4.5, §6.9, §6.10, Table 91 DPP_CTRL, §10.4.4, DS_BPERMUTE_B32 / V_PERMLANEX16_B32 opcode entries.
2. LLVM AMDGPU backend as shipped in clang/LLVM 22.1.8 (Debian) — DPP operand validation, `GCNHazardRecognizer` (`vcmpx-permlane-hazard`), wave.reduce lowering, `AMDGPUAtomicOptimizer` DPP strategy; observed via the probe, not source-read this pass.
3. LLVM AMDGPUUsage — https://llvm.org/docs/AMDGPUUsage.html — DPP / permlane intrinsics.
4. `opengfx1030/vllm-rdna` `rdna_extras` @ `c6d99ca3` — `csrc/rocm/skinny_gemms_int4.cu`, `rdna_fused_glue.cu`, `attention.cu` (read-only via GitHub API).

Footnotes:

[^llvm-calc-occupancy]: LLVM llvm-calc-occupancy command guide. https://llvm.org/docs/CommandGuide/llvm-calc-occupancy.html (checked 2026-10-11)
[^isa70648]: AMD "RDNA 2" Instruction Set Architecture Reference Guide, doc 70648, 2020-11-30. https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture (checked 2026-10-11)
[^extras-skinny-gemms-int4-cu]: `csrc/rocm/skinny_gemms_int4.cu`, opengfx1030/vllm-rdna rdna_extras at 1dc3bac4 (2026-10-11 tip); the page may describe an older commit named inline. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/skinny_gemms_int4.cu
[^commit-c6d99ca3]: opengfx1030/vllm-rdna commit `c6d99ca30580`. https://github.com/opengfx1030/vllm-rdna/commit/c6d99ca30580f0ce6a97a168fa53bf9c6ee6b2af (exists, verified via GitHub API 2026-10-11)
[^probe-dpp]: Box compiler probe `/workspace/dpp-probe/` (HIP sources and `.s` output; `.ident` "Debian clang version 22.1.8 (1~deb13u4)", upstream clang 22.1.8, not the ROCm 7.14.0 pin). Local box path, not a public URL; re-run to reproduce.
[^llvm-amdgpuusage]: LLVM User Guide for AMDGPU Backend (AMDGPUUsage). https://llvm.org/docs/AMDGPUUsage.html (checked 2026-10-11)
[^dpp-tip-shfl]: `__shfl_xor` reduces in `csrc/rocm/rdna_fused_glue.cu` L137-L141 (`wave_reduce`), `csrc/rocm/rdna/dsv4/sparse_mla_decode.cu` L220 / L690 and `csrc/rocm/layernorm.cu` L43 / L58 (`__shfl_xor_sync`), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna_fused_glue.cu#L137-L141 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/rdna/dsv4/sparse_mla_decode.cu#L220 ; https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/layernorm.cu#L43-L58
[^c-5864b4e5]: opengfx1030/vllm-rdna commit [`5864b4e5`](https://github.com/opengfx1030/vllm-rdna/commit/5864b4e567c8a5591703edba69cfa7b0537e3eed) (2026-11-18 20:14 Paris): "fix(rocm): gate RDNA DPP row XOR on supported architectures"; inventory note in `docs/rdna2/rebase-v0.32.0-inventory.md`. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/docs/rdna2/rebase-v0.32.0-inventory.md>
[^f-00f106c5-gdn-dpp]: `csrc/rocm/gdn_prefill_delta_h_rdna2.cu` @ `00f106c5` L341-L353. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/gdn_prefill_delta_h_rdna2.cu#L341-L353>
[^f-00f106c5-qsa-dpp]: `csrc/rocm/mono_qsa_decode_rdna2.cu` @ `00f106c5` L799-L807. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/mono_qsa_decode_rdna2.cu#L799-L807>
[^f-00f106c5-i2-dpp]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L114-L134. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L114-L134>
[^f-00f106c5-i2-pipe]: `csrc/rocm/inkling2_attn_rdna2.cu` @ `00f106c5` L1519-L1546. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_attn_rdna2.cu#L1519-L1546>
[^f-00f106c5-fuse-xor]: `csrc/rocm/inkling2_fuse_attn_rdna2.cu` @ `00f106c5` L34-L36, L61-L83. <https://github.com/opengfx1030/vllm-rdna/blob/00f106c5b035bd6d562267bfee9e4ac020b7055d/csrc/rocm/inkling2_fuse_attn_rdna2.cu#L61-L83>
[^f-f22c794a-glue-xor]: `csrc/rocm/inkling2_glue_rdna2.cu` @ `f22c794a` L88-L153 and L1210-L1214. <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_glue_rdna2.cu#L88-L153>
[^f-d71bddca-glue-shfl]: *Historical* `csrc/rocm/inkling2_glue_rdna2.cu` @ `d71bddca` L88-L100 and L1134-L1144. <https://github.com/opengfx1030/vllm-rdna/blob/d71bddca6e0f9d9f22390b8dde758cf7baf60481/csrc/rocm/inkling2_glue_rdna2.cu#L88-L100>
[^f-ba9b43bc-dspark-xor]: `csrc/rocm/inkling2_dspark_rdna2.cu` @ `ba9b43bc` L155-L196 (`dspark_xor_lane`, `warp_sum`, `warp_max`); remaining `__shfl_xor` at L550-L556, L997-L1002, L1073-L1090. <https://github.com/opengfx1030/vllm-rdna/blob/ba9b43bcd479acc4bddcc98a375a31152279a872/csrc/rocm/inkling2_dspark_rdna2.cu#L155-L196>
[^f-f22c794a-dspark-shfl]: *Historical* `csrc/rocm/inkling2_dspark_rdna2.cu` @ `f22c794a` L155-L165. <https://github.com/opengfx1030/vllm-rdna/blob/f22c794a00e609fc8c03f35d374c5258f8e5187c/csrc/rocm/inkling2_dspark_rdna2.cu#L155-L165>
