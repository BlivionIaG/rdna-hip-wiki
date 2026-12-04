---
title: "FA GQA (gfx1030)"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/bc5fbee5d0a1f0661e2a5dbbab9857b3d4de1a50
  - https://github.com/opengfx1030/vllm-rdna/commit/bb40498cc00255281be56973ce61b743885f37a9
  - https://github.com/opengfx1030/vllm-rdna/commit/284fbad0a146db28a8fb19a7c16b1fac6a374693
  - https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/commit/6ed390937941971770e5babe8442f48401159409
  - https://github.com/opengfx1030/vllm-rdna/commit/e0112c55e48d85030450edab706a77645166d93b
  - https://github.com/opengfx1030/vllm-rdna/commit/83e6af80d4bf7a4f99b64a97af077f4d299726a2
  - https://github.com/opengfx1030/vllm-rdna/commit/bfd5286d846b78097ef2500a77fb25b5652c3652
  - https://github.com/opengfx1030/vllm-rdna/commit/97fbae588d0e0aea69dadc2da32af4659c9d0b3b
  - https://github.com/opengfx1030/vllm-rdna/commit/f22fee0268056d7d521ffa390ca20b87b4ff6d66
  - https://github.com/opengfx1030/vllm-rdna/commit/50120e13b46895fc5d074e88fc493f1eef69da9f
  - https://github.com/opengfx1030/vllm-rdna/commit/5c3c0c6f53a3bffc20319de5621f1e560ffa4ab4
  - https://github.com/opengfx1030/vllm-rdna/commit/d1b200b1c1ceb204c2a6cbc85b80f9b6526d052f
  - https://github.com/opengfx1030/vllm-rdna/commit/13a3daf458f46986d379fae8fd29b7b258892c73
  - https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123
  - https://github.com/opengfx1030/vllm-rdna/pull/256
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/f860168a8418fb6054deb66e6e1b35cc99597005/csrc/rocm/fa_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py
  - https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/tests/kernels/attention/test_fa_rdna2_writer_layout.py
---

# FA GQA (gfx1030)

## Update at dest `rdna_extras` @ `32d4cd85`: #256 GQA prefill rewrite (checked 2026-12-04)

Dest moved `f860168a` → `32d4cd85`, one squash commit, HIP only.[^t32-tip] **Silicon changed.** `fa_prefill_paged_varlen_gqa_kernel` is rewritten: BC 16 → 32 keys per tile, 64 (D = 128) or 32 (D = 256) query rows per CTA instead of 16, a 2D register tile per lane, DPP row reductions, base-2 softmax, fdot2 PV with no `sP` LDS, two-stage buffering and a CTA order change.[^t32-fa-hdr][^t32-fa-k][^t32-fa-old] The INT8-KV prefill got the same treatment with `sdot4`; see [kv-int8.md](../../kernels/attention/kv-int8.md).

**Occupancy first.** Still `__launch_bounds__(256, 1)` (8 waves), no `waves_per_eu`. LDS is dynamic and itemized from the launcher formula and the in-kernel carve-up.[^t32-fa-smem] Waves/SIMD use the [vgpr-occupancy.md](../occupancy/vgpr-occupancy.md) ladder, WG/WGP = min(⌊4 · waves/SIMD / 8⌋, ⌊131,072 / LDS⌋) in WGP mode; both columns are arithmetic.[^t32-fa-host][^t32-fa-int4]

| Instantiation (host pick) | Rows / CTA | LDS per WG | VGPR: PR (ROCm 7.14) · box (clang 17) | waves/SIMD | WG/WGP |
|---|---|---|---|---|---|
| `<128, 4/2/1, 16/32/64>` FP16 / BF16 | 64 | **51,200 B** = `sQ` 64×136×2 (17,408) + `sK[2]` 2×32×136×2 (17,408) + `sV_pair[2]` 2×16×128×4 (16,384) | 234–239 FP16, 226–230 BF16, 0 spills · FP16 256, 4 spilled, 20 B scratch | 4 | **2** (VGPR 2, LDS 2) |
| `<256, 4/2/1, 8/16/32>` FP16 / BF16 | 32 | **33,792 B** = `sQ` 32×264×2 + one shared `sKV` 32×264×2 | 256 with 33 spills / 136 B scratch (FP16), 27 / 112 B (BF16) · FP16 256 with 171–177 spills, 608–640 B scratch | 4 | **2** (VGPR 2, LDS 3) |
| `<128, …, uint8, …, INT4>` | 64 | 51,200 B (same formula) | 209–210 · 249–250, 0 spills | 4 | **2** |
| `<256, …, uint8, …, INT4>` | 32 | 33,792 B | 127 · 217, 0 spills | 8 (PR) · 4 (box) | **3** (LDS) at the PR count; 2 (VGPR) at the box count |

Sources for the table: PR body[^t32-pr] and the box compile.[^t32-box] Both fit the 64 KB per-workgroup cap. At 2 WG/WGP that is 16 waves per WGP, 4 per SIMD.

- **Before, historical at `f860168a`:** BC = 16, 16 query rows per CTA, launcher LDS `sQ + sK + sV + sP` = 13,824 B (D = 128) or 26,112 B (D = 256), plus 128 B static (640 B for INT4). The same box compile gives 83–86 VGPR on FP16 (76–83 on INT4) with 0 spills (96 → 10 waves/SIMD → 5 WG/WGP VGPR-bound at D = 128; 4 WG/WGP LDS-bound at D = 256). PR #256's "before" column instead reports 244–249 VGPR (D = 128 FP16) and 256 + 210 spills (D = 256 FP16) under ROCm 7.14, and the `bb40498c` lock above reported 80–93. That disagreement is not resolved here; the after-numbers are on both compilers at or near the 256-VGPR cap either way.[^t32-fa-old][^t32-pr][^t32-box]
- **VGPR pressure from the 2D tile.** Each lane owns RPT = 4 (D = 128) or 2 (D = 256) rows × RDS = 8 or 16 output dims, so `o_acc` is 32 fp32 registers in both cases, plus `sacc[RPT][2]`, `m_run`/`l_run`, packed P `pk[RPT]` and 16 VGPRs of global→LDS staging (`k_stg` + `v_stg_a/b` at D = 128, one `kv_stg[4]` reused for K and V at D = 256).[^t32-fa-qk][^t32-fa-128][^t32-fa-256] `__launch_bounds__(256, 1)` lets the allocator take all 256; it did on FP16/BF16 for both compilers, and D = 256 FP16/BF16 still spills on the dest compiler. The PR body says stacked PR #257 removes that spill; #257 is not on dest (**Later**, watch).[^t32-pr]
- **Stale comments in the source.** The header says D = 256 runs THREADS = 128 / RPT = 4 and "2 CTAs/CU = 8 waves/CU"; the code is THREADS = 256, RPT = 2 (`static_assert` + L4780 comment), and the arithmetic above is 2 CTAs per WGP at 8 waves each.[^t32-fa-hdr][^t32-fa-k][^t32-fa-256]

**DOT builtins.** QK and PV are both `__builtin_amdgcn_fdot2` (`v_dot2_f32_f16`) through `fa_dot2`. PV packs P for keys `kg` and `kg + 16` into one half2 (`fa_pack_h2`, so P is rounded to FP16), broadcasts lane m's pair across the 16-lane row group with DPP `row_share`, and dots it with V stored pair-interleaved (V[m][d], V[m+16][d]) in LDS. There is **no `sdot4` in this kernel**. Box ISA, static counts: 1,664 `v_dot2_f32_f16` (D = 128) / 544 (D = 256), 0 `v_dot4_i32_i8`, 192 / 32 `row_share`, 80 / 24 `row_xmask`, 0 `ds_bpermute` on FP16.[^t32-fa-help][^t32-fa-pv][^t32-box] At `f860168a` PV was scalar `fmaf(p, float(v))` from an `sP` LDS tile, not fdot2.[^t32-fa-old] The FP16 P costs exactness: the PR reports non-bit-identical greedy output, and the GQA tests moved from `max_rel_err < 5e-3` to `max_abs < 5e-3 && rel_L2 < 2e-3`.[^t32-pr][^t32-test]

**Double buffering and the Wave32 ping-pong (D = 128 only).**
- LDS stages `sK[2]` / `sV[2]`; tile t+1 is loaded global → registers, then stored into stage `next` while stage `cur` is consumed.[^t32-fa-128]
- The 8 waves split into WG0 (threads 0–127, waves 0–3) and WG1 (waves 4–7). Phase A: WG0 runs QK(t) + softmax while WG1 runs PV(t−1). Phase B: WG0 runs PV(t) while WG1 runs QK(t). Each phase ends in `__syncthreads()` (2 barriers per tile; WG1 finishes the last PV after the loop).[^t32-fa-128]
- `s_setprio(1)` brackets the compute in **both** halves and drops to 0 around the global prefetch and LDS store, so priority does not favour either half. The "ping-pong" is a phase offset between two instruction mixes, not a priority handoff, and which SIMD each wave lands on is not controlled. This follows the bracket-and-restore rule in [wave-priority-occupancy.md](../occupancy/wave-priority-occupancy.md), which still asks for a measured A/B.[^t32-fa-help][^t32-fa-128]
- D = 256 has **no LDS double buffer**: one `sKV` region holds K for QK, then pair-V for PV, with 4 barriers per tile. V(t) prefetches into `kv_stg` during QK(t) and K(t+1) during PV(t).[^t32-fa-256]

**LDS banks** (64 banks × 4 B, [lds-tiles.md](../lds-and-tiles/lds-tiles.md); arithmetic). `DSK = D + 8` halves gives row strides of 68 / 132 dwords, both ≡ 4 mod 64, so the 16 lanes of a row group reading K rows `kg` with `ds_read_b128` start on banks 4·kg and cover all 64 banks once: conflict-free. Q reads are one address per row group (broadcast). `sV_pair` is unpadded and read as 16 contiguous 16-B chunks: conflict-free. The FP16 vector-path V store (`store_v_lds`, `vcol`) sends lanes vd and vd + 4 of each 8-lane group to dwords c and c + 64, the same bank: a 2-way conflict on those per-tile dword stores. The D = 256 store has the same pattern with columns c and c + 128.[^t32-fa-128][^t32-fa-256]

**"L3 swizzle".** A CTA re-mapping, not a cache feature. The grid becomes `(q_blocks · NUM_GROUPS, H_kv, seqs)` (was `(q_blocks, H_kv · groups, seqs)`). Within one `h_kv`, consecutive `blockIdx.x` walk RAST_Q = 4 q-blocks for each of the NUM_GROUPS query-head groups before moving on, so CTAs that read the same KV pages run close together in time; the target is L2 / Infinity Cache reuse ([infinity-cache.md](../arch-and-memory/infinity-cache.md)). Causal launches are also reversed (`q_block = seq_q_blocks − 1 − raw`) so the longest rows start first. No cache-policy bits or new instructions are involved, dispatch order following `blockIdx.x` is not guaranteed by HIP, and the PR does not measure this piece separately. The swizzle branch only runs when NUM_GROUPS = G / HEADS_PER_CTA > 1, so it is **off whenever G / HEADS_PER_CTA = 1** (G = 1, 2 or 4).[^t32-fa-k][^t32-fa-host][^t32-pr]

**Gates and env.** No env var or Python change in this window. RDNA_ATTN prefill reaches this kernel when `H_q % H_kv == 0` and (`VLLM_FA_RDNA2_GQA_MODE` is `subgroup`, the default, or BF16, or non-causal); `VLLM_USE_RDNA2_FA` defaults `"1"`. The host picks HEADS_PER_CTA = 4 / 2 / 1 on G % 4 / G % 2. FP16 groups of four now also get 4 heads per CTA (BF16 only before); the Python comment that "FP16 keeps its existing two-head or one-head tiles" is stale. `VLLM_FA_RDNA2_UNFUSED_PREFILL` (default off) still diverts long D = 256 chunks to rocBLAS. INT4-KV prefill (`int4_fp16_block`) uses the same kernel with the same geometry.[^t32-py][^t32-fa-disp][^t32-fa-int4]

**Short query runs.** A CTA now holds BR = 16/32/64 rows per head (D = 128) instead of 4/8/16, and the removed comment about filling rows for draft `q_len = 4` is gone. Prefill calls with few query tokens per sequence (verify-through-prefill, chunk tails) leave most rows of a 64-row CTA masked. **Later:** a short-q A/B before calling this a win for MTP / DFlash verify.[^t32-fa-disp][^t32-fa-old]

**Take / Leave.** Take: pair-interleaved V + `row_share` fdot2 PV (no `sP`), DPP `row_xmask` reductions, deferred `l_run`, 4·kg-bank `D + 8` pad. Leave: reading "2 CTAs/CU" or "spill-free D = 256" from the source comments; quoting the PR's TF/s or tok/s.

*Historical:* the `1dc3bac4` current-state row and the `bb40498c` lock below (16 rows per CTA, `sQ+sK+sV+sP`, ~14 KiB D = 128 LDS, 80–93 VGPR) describe the kernel up to `f860168a`. The dispatch gate they describe still holds.

## Current state at dest tip `1dc3bac4` (v0.31.0 port, checked 2026-10-11)

Sections below are dated locks; where they disagree with this table, this table wins. *(Historical for the kernel body: superseded at `32d4cd85` by the section above; the gate rows still hold.)*

| Surface | State at `1dc3bac4` |
|---|---|
| GQA prefill | Templated `fa_prefill_paged_varlen_gqa_kernel`, `__launch_bounds__(256, 1)`; dispatch reads `VLLM_FA_RDNA2_GQA_MODE` (default `subgroup`) in `vllm/v1/attention/backends/rdna_attn.py`.[^gqa-tip-prefill][^gqa-tip-mode] |
| GQA decode kernel | `fa_decode_paged_splitk_gqa_kernel_256`, `__launch_bounds__(256)`, `GQA_MAX_G = 8`, no `waves_per_eu`.[^gqa-tip-dec] |
| GQA decode gate | **Off by env default, on in launcher serves.** The kernel library runs it only when `VLLM_FA_RDNA2_GQA_DECODE` starts with `1`; the dispatch comment says it is off by default since 2026-09-09 because `n_dec>=2` produced garbage from the first decode token.[^gqa-tip-gate] But `serve_rdna.sh` defaults `ATTN=fa`, and `rdna_select_attention fa` exports `VLLM_USE_RDNA2_FA=1` and `VLLM_FA_RDNA2_GQA_DECODE=${VLLM_FA_RDNA2_GQA_DECODE:-1}`.[^gqa-tip-launcher][^gqa-tip-select] By recipe at the tip: `flashnext`, `flashnext-mtp0`, `flashnext-mtp2`, `27b-awq` and `27b-exl3` set `ATTN=fa`; `full` and `dsv4-flash` set `ATTN=none` (`full` exports `VLLM_USE_RDNA2_FA=1` itself but not the GQA-decode flag).[^fa-tip-recipes] Whether the launcher should keep setting the flag is an open `fork/` question; this page records the code only. |
| Launcher scripts | `serve_gfx1030_flashnext.sh` and `serve_gfx1030_flashnext_mtp.sh` are now 4-line aliases that `exec serve_rdna.sh RECIPE=flashnext` / `RECIPE=flashnext-mtp2`; the defaults described in the dated locks below now come from `serve_rdna.sh` and `rdna_launcher_common.sh`.[^gqa-tip-alias] |
| Split decode | `VLLM_FA_RDNA2_SPLIT_DECODE` default `1`, `_SPLIT_DECODE_MAX_ROWS = 256`, `VLLM_FA_RDNA2_VERIFY_FULL_GRAPH` default `1`; all still read in `rdna_attn.py`.[^gqa-tip-mode] |

## extras lock 2026-10-02 — tip `bb40498c` (PR #34 GQA prefill HEAD_DIM 128/256)

Dest: `opengfx1030/vllm-rdna` `rdna_extras` (`bc5fbee5`→`bb40498c`, +3; silicon in `284fbad0`, then bench/docs). Occupancy first. No tok/s. No fabricated occupancy %.[^commit-bc5fbee5][^commit-bb40498c][^commit-284fbad0]

`csrc/rocm/fa_rdna2.cu` + `rdna_attn.py` / `fa_rdna2_backend.py` dispatch:[^extras-fa-rdna2-cu]

| Surface | Lock |
|---|---|
| Kernel | `fa_prefill_paged_varlen_gqa_kernel_256` → templated `fa_prefill_paged_varlen_gqa_kernel<HEAD_DIM, HEADS_PER_CTA, BR_STEP, …>` with `HEAD_DIM` ∈ {128, 256}. Still `__launch_bounds__(256, 1)`. |
| Instantiations | Even GQA: `HEADS_PER_CTA=2`, `BR_STEP=8` (16 query rows / CTA). Odd groups + MHA: `HEADS_PER_CTA=1`, `BR_STEP=16` (same 16 rows). Host picks on `(H_q/H_kv) % 2`. |
| LDS / registers | Same register-O + register softmax path as D=256 (#28): launcher smem = `sQ+sK+sV+sP` only (`DSK = HEAD_DIM+8`). D=128 GQA CTA ~14 KiB LDS vs prior `_short` ~45 KiB LDS with O in LDS RMW. |
| Dispatch | `VLLM_FA_RDNA2_GQA_MODE=subgroup` (default): **all** prefill (D=128 and D=256, even/odd/MHA) routes through `fa_rdna2_prefill_paged_varlen_gqa`. Any other mode value restores prior `_short` / split-K / general. D=256 even-group path bit-identical to pre-tip. |
| Unchanged ISA | Still `__builtin_amdgcn_fdot2`; XOR LDS swizzle; `fa_clip_kv_walk` / `fa_masked`. CMake gfx1030 list unchanged. Tip-reported gate: 80–93 VGPR, 0 spills, 0 scratch, wave32, four instantiations present. |
| Leave | Bench JSON / tok/s under `bench_results/`; do not copy. |

Do not invent numbers. Do not copy tok/s. Occupancy card stays open — GQA prefill LDS shrink for D=128 default path; other prefill kernels still `(N, 1)`.

---

## extras lock 2026-09-28 — tip `e0112c55` (PR #29 split decode + row gate)

Dest: `opengfx1030/vllm-rdna` `rdna_extras` (`6ed39093`→`e0112c55`, +4 incl. merge of PR #29). Occupancy first. No tok/s. No fabricated occupancy %.[^commit-6ed39093][^commit-e0112c55]

`csrc/rocm/fa_rdna2.cu` + ops/bindings + `rdna_attn.py` dispatch:[^extras-fa-rdna2-cu]

| Surface | Lock |
|---|---|
| Decode multi-token | Device helper `fa_decode_token_seq`: with optional `cu_query_lens`, map query token → sequence and per-token causal `kv_len = seq_len - (end - 1 - tok)` (graph padding past `cu[-1]` → 0). Without it, one query token per sequence (prior contract). |
| Kernel signature | Decode kernels (D=128 `__launch_bounds__(128)`, D=256 / GQA `__launch_bounds__(256)`) take `cu_query_lens` + `num_seqs`; `block_table` / `seq_lens` indexed by **sequence**, not token. |
| Host ops | `fa_rdna2_decode_paged(..., out, cu_query_lens=None)`; fp8/int8 decode paths pass `nullptr, 0` (no multi-token yet). |
| Dispatch | Replaces the per-position verify-through-decode Python loop (`83e6af80`) with one `fa_rdna2_decode_paged` launch over decode-first tokens + `decode_query_start_loc`. Mixed batches: decode slice then `_forward_prefill` on the rest. [^commit-83e6af80] |
| Row gate | Split decode only when `num_decode_tokens * num_heads <= 256` (`_SPLIT_DECODE_MAX_ROWS`); above that route the batch through prefill. Env `VLLM_FA_RDNA2_SPLIT_DECODE` defaults **1**. |
| Capture | With split decode + `VLLM_FA_RDNA2_VERIFY_FULL_GRAPH=1` (default **on**): `UNIFORM_BATCH`. Capture zeros `seq_lens` and `query_start_loc`. hippihx V1 single-token hook + `supports_draft_decode_metadata_update` retained. |
| Unchanged ISA | Still `__launch_bounds__(128|256)` (prefill often `(N, 1)`); `__builtin_amdgcn_fdot2`; XOR LDS swizzle; `fa_clip_kv_walk` / `fa_masked` / GQA register softmax. CMake gfx1030 list unchanged. |
| Later | One CTA per request owning all 1+k verify tokens (K/V read once) — not this tip. |

Do not invent numbers. Do not copy tok/s.

---

## extras lock 2026-09-28 — tip `ae5bedfd` (production launcher FA defaults)

Dest: `opengfx1030/vllm-rdna` `rdna_extras`. Occupancy first. No tok/s. No fabricated occupancy %.

**No `csrc/rocm` / CMake gfx1030 / `__launch_bounds__` / `fdot2` / LDS tile delta** — production launcher script only. Kernel ISA stays the PR #28 + MTP verify-decode locks below.

| Surface | Lock |
|---|---|
| Production launcher FA | *(historical at `ae5bedfd`; at `1dc3bac4` this script is an alias for `serve_rdna.sh RECIPE=flashnext`, same effective defaults via `rdna_select_attention`)* `serve_gfx1030_flashnext.sh`: `VLLM_USE_RDNA2_FA` defaults **1**; `VLLM_FA_RDNA2_GQA_DECODE` defaults **1** (overridable; `VLLM_USE_RDNA2_FA=0` falls back to Triton). Mirrors MTP launcher defaults at `83e6af80`. [^commit-83e6af80] |
| Tree pin | Same script exports `PYTHONPATH=<script's tree>` first so the served code matches the launcher (avoids a copied venv's other-tree editable finder winning). |
| Unchanged ISA | Still `__launch_bounds__(128|256)` (prefill often `(N, 1)`); `__builtin_amdgcn_fdot2`; XOR LDS swizzle; `fa_clip_kv_walk` / `fa_masked` / GQA register softmax; MTP verify-through-decode as at `83e6af80`. [^commit-83e6af80] |

Production as-shipped confirmation run on this launcher was still pending free GPUs at commit time — do not invent numbers. Do not copy tok/s.

---

## extras lock 2026-09-28 — tip `83e6af80` (PR #28 follow-up item 3)

Dest: `opengfx1030/vllm-rdna` `rdna_extras`. Occupancy first. No tok/s. No fabricated occupancy %.

**No `csrc/rocm` / CMake gfx1030 / `__launch_bounds__` / `fdot2` / LDS tile delta** — Python + MTP launcher only. Kernel ISA stays the PR #28 lock below.

| Surface | Lock |
|---|---|
| MTP verify path | Uniform short causal batches (`1 < max_seqlen_q <= 8` and `sum(q_lens) == nseq * max`) run one `fa_rdna2_decode_paged` per position with `seq_len_i = S - (L-1-i)` — exact per-token causal prefix; reuses validated decode kernel (no prefill walk). |
| Capture metadata | `RdnaAttentionMetadataBuilder` `_cudagraph_support` = `UNIFORM_BATCH` (was `UNIFORM_SINGLE_TOKEN_DECODE`); `supports_draft_decode_metadata_update = True`. Capture zeros `seq_lens` only; keeps capture-shaped `query_start_loc`. |
| MTP launcher defaults | *(historical at `83e6af80`; at `1dc3bac4` an alias for `serve_rdna.sh RECIPE=flashnext-mtp2`)* `serve_gfx1030_flashnext_mtp.sh`: `ATTN` default **fa** (was triton; `ATTN=triton` remains fallback). When fa: `VLLM_USE_RDNA2_FA=1` and `VLLM_FA_RDNA2_GQA_DECODE` defaults **1** (was opt-in off). |
| Unchanged ISA | Still `__launch_bounds__(128|256)` (prefill often `(N, 1)`); `__builtin_amdgcn_fdot2`; XOR LDS swizzle; `fa_clip_kv_walk` / `fa_masked` / GQA register softmax as at `bfd5286d`. [^commit-bfd5286d] |

QSA still blocks the fused draft path (`supports_draft_decode_metadata_update` is inert there). Do not invent numbers. Do not copy tok/s.

---

## extras lock 2026-09-28 — tip `bfd5286d` (PR #28 / `690cbf02`)

Dest: `opengfx1030/vllm-rdna` `rdna_extras`. Occupancy first. No tok/s. No fabricated occupancy %.

`fa_prefill_paged_varlen_gqa_kernel_256` + shared helpers in `csrc/rocm/fa_rdna2.cu`:[^extras-fa-rdna2-cu]

| Surface | Lock |
|---|---|
| Prefill KV walk | `fa_clip_kv_walk` clips causal/sliding-window K/V tile range per CTA; tile boundaries unchanged → bit-identical vs walk-and-mask. |
| Prefill sliding window | `fa_masked`: keep keys with `q - k < w` (was `k >= q - w`); matches decode + FA/Triton. |
| GQA prefill D=256 softmax | Online softmax in registers via BC-lane `__shfl_xor` (BC=16); one barrier fewer per tile; **no** `sM`/`sL`/`sD` LDS. Launcher smem = `sQ+sK+sV+sP` only; O stays `o_acc[RDS]` registers (prior register-O lock). |
| Decode | Whole-tile splits keep `uint4` V load on every split; keys left of sliding window skipped (`kv_lo`); combine zeros `seq_len==0` (graph padding) instead of NaN. |
| GQA decode kernel | `fa_decode_paged_splitk_gqa_kernel_256` opt-in `VLLM_FA_RDNA2_GQA_DECODE=1` (default **off** in the kernel library). *(At `1dc3bac4` still off by env default, but launcher serves with `ATTN=fa` export it as `1`; see the current-state table.)* |
| Host / persist | Ops take model softmax `scale` + caller-provided `out` (RDNA_ATTN in-place); drop staging memset/`copy_`; `rdna2_persist_empty` for fully-overwritten decode/split-K scratch (GEMM/AR `rdna2_persist_zeros` unchanged). |
| Unchanged ISA | Still `__launch_bounds__(128|256)` (prefill often `(N, 1)`); `__builtin_amdgcn_fdot2`; XOR LDS swizzle where previously present. Default ATTN remains triton; FA path opt-in `VLLM_USE_RDNA2_FA`. *(Historical at `bfd5286d`: at `1dc3bac4` `serve_rdna.sh` defaults `ATTN=fa`.)* |

CMake gfx1030 append list: **unchanged** this tip window. `97fbae58` (hippihx V1) and `f22fee02` (HIP MoE MTP) are Python-only — no `csrc/rocm` object contract.[^commit-97fbae58][^commit-f22fee02]

---

Dest: `opengfx1030/vllm-rdna` `rdna_extras` tip **`50120e13`** (was through `5c3c0c6f`; silicon delta `d1b200b1`). No tok/s.[^commit-50120e13][^commit-5c3c0c6f][^commit-d1b200b1]

## Prefill

- Templated multi-q-head CTA sharing K/V smem.
- **Production default = subgroup** (`HEADS_PER_CTA=2`, BR=8).
- `true` GQA variant dropped from dest (`13a3daf4`); env `VLLM_FA_RDNA2_GQA_MODE` = `subgroup|off` (subgroup default). Do not resurrect true-GQA without new soak.[^commit-13a3daf4]

### extras lock 2026-09-17 (tip `50120e13`, HIP `d1b200b1`)

`fa_prefill_paged_varlen_gqa_kernel_256` in `csrc/rocm/fa_rdna2.cu`:[^extras-fa-rdna2-cu]

| Surface | Delta |
|---|---|
| O accumulator | Left LDS (`sO`) for per-thread registers `o_acc[RDS]`. Thread `t` owns row `t/RP` and `RDS` consecutive dims (`RP = THREADS/ROWS`, `RDS = 256/RP`). Online-softmax rescale is register-only (no full sO sweep). |
| P·V | Hoists `sP[row*BC+k]` out of the dim loop; V strip via `uint4` (16 B) loads into FMA on `o_acc`. |
| S = Q·Kᵀ | Same `acc0`/`acc1` `fdot2` partition; loads widened to `uint4` / 8-half. fp16 accumulation order unchanged. |
| Launcher smem | Drops dead `sO` term; `sM`/`sL`/`sD` counted as `* 3` (was under-counted by one row-set). |

Still fdot2 / half2. No `__launch_bounds__` change on this kernel. LDS pressure falls by the old `HEADS*BR*256` float O tile — occupancy-relevant for this GQA prefill shape, but the broader FA prefill `(N, 1)` leftover on other kernels is **not** closed. Do not invent numbers. Do not copy tok/s.

## Decode

- `fa_decode_paged_splitk_gqa_kernel_256` with `GQA_MAX_G=8`, `__launch_bounds__(256)`, LDS K/V tiles + fdot2 QK.

## Occupancy

Prefill kernels still carry `__launch_bounds__(128|256, 1)` — **occupancy still first**. Register-O is an LDS shrink on this GQA kernel only, not the occupancy-card close. Same leftover as [fa-occupancy.md](fa-occupancy.md).

## Sources

Primary sources for this page, cited inline as footnotes:

[^commit-bc5fbee5]: opengfx1030/vllm-rdna commit `bc5fbee5d0a1`. https://github.com/opengfx1030/vllm-rdna/commit/bc5fbee5d0a1f0661e2a5dbbab9857b3d4de1a50 (exists, verified via GitHub API 2026-10-11)
[^commit-bb40498c]: opengfx1030/vllm-rdna commit `bb40498cc002`. https://github.com/opengfx1030/vllm-rdna/commit/bb40498cc00255281be56973ce61b743885f37a9 (exists, verified via GitHub API 2026-10-11)
[^commit-284fbad0]: opengfx1030/vllm-rdna commit `284fbad0a146`. https://github.com/opengfx1030/vllm-rdna/commit/284fbad0a146db28a8fb19a7c16b1fac6a374693 (exists, verified via GitHub API 2026-10-11)
[^extras-fa-rdna2-cu]: `csrc/rocm/fa_rdna2.cu`, opengfx1030/vllm-rdna rdna_extras at 1dc3bac4 (2026-10-11 tip); the page may describe an older commit named inline. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu
[^commit-6ed39093]: opengfx1030/vllm-rdna commit `6ed390937941`. https://github.com/opengfx1030/vllm-rdna/commit/6ed390937941971770e5babe8442f48401159409 (exists, verified via GitHub API 2026-10-11)
[^commit-e0112c55]: opengfx1030/vllm-rdna commit `e0112c55e48d`. https://github.com/opengfx1030/vllm-rdna/commit/e0112c55e48d85030450edab706a77645166d93b (exists, verified via GitHub API 2026-10-11)
[^commit-83e6af80]: opengfx1030/vllm-rdna commit `83e6af80d4bf`. https://github.com/opengfx1030/vllm-rdna/commit/83e6af80d4bf7a4f99b64a97af077f4d299726a2 (exists, verified via GitHub API 2026-10-11)
[^commit-bfd5286d]: opengfx1030/vllm-rdna commit `bfd5286d846b`. https://github.com/opengfx1030/vllm-rdna/commit/bfd5286d846b78097ef2500a77fb25b5652c3652 (exists, verified via GitHub API 2026-10-11)
[^commit-97fbae58]: opengfx1030/vllm-rdna commit `97fbae588d0e`. https://github.com/opengfx1030/vllm-rdna/commit/97fbae588d0e0aea69dadc2da32af4659c9d0b3b (exists, verified via GitHub API 2026-10-11)
[^commit-f22fee02]: opengfx1030/vllm-rdna commit `f22fee026805`. https://github.com/opengfx1030/vllm-rdna/commit/f22fee0268056d7d521ffa390ca20b87b4ff6d66 (exists, verified via GitHub API 2026-10-11)
[^commit-50120e13]: opengfx1030/vllm-rdna commit `50120e13b468`. https://github.com/opengfx1030/vllm-rdna/commit/50120e13b46895fc5d074e88fc493f1eef69da9f (exists, verified via GitHub API 2026-10-11)
[^commit-5c3c0c6f]: opengfx1030/vllm-rdna commit `5c3c0c6f53a3`. https://github.com/opengfx1030/vllm-rdna/commit/5c3c0c6f53a3bffc20319de5621f1e560ffa4ab4 (exists, verified via GitHub API 2026-10-11)
[^commit-d1b200b1]: opengfx1030/vllm-rdna commit `d1b200b1c1ce`. https://github.com/opengfx1030/vllm-rdna/commit/d1b200b1c1ceb204c2a6cbc85b80f9b6526d052f (exists, verified via GitHub API 2026-10-11)
[^commit-13a3daf4]: opengfx1030/vllm-rdna commit `13a3daf458f4`. https://github.com/opengfx1030/vllm-rdna/commit/13a3daf458f46986d379fae8fd29b7b258892c73 (exists, verified via GitHub API 2026-10-11)
[^gqa-tip-prefill]: `fa_prefill_paged_varlen_gqa_kernel` `__launch_bounds__(256, 1)`, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L3810
[^gqa-tip-mode]: `VLLM_USE_RDNA2_FA`, `VLLM_FA_RDNA2_GQA_MODE` (default `subgroup`), `VLLM_FA_RDNA2_SPLIT_DECODE`, `_SPLIT_DECODE_MAX_ROWS`, `VLLM_FA_RDNA2_VERIFY_FULL_GRAPH` in `vllm/v1/attention/backends/rdna_attn.py`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/vllm/v1/attention/backends/rdna_attn.py#L66-L89
[^gqa-tip-dec]: `GQA_MAX_G` and `fa_decode_paged_splitk_gqa_kernel_256`, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L772-L776
[^gqa-tip-gate]: `fa_gqa_decode_enabled()` and the GQA-decode dispatch comment, `csrc/rocm/fa_rdna2.cu`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L2937-L2943 and https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/csrc/rocm/fa_rdna2.cu#L3061-L3068
[^gqa-tip-launcher]: `ATTN=${ATTN:-fa}` and the `case $ATTN` dispatch, `tools/rdna/serve_rdna.sh`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_rdna.sh#L146 and https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_rdna.sh#L234-L238
[^gqa-tip-select]: `rdna_select_attention()`, `tools/rdna/rdna_launcher_common.sh`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/rdna_launcher_common.sh#L106-L119
[^gqa-tip-alias]: `tools/rdna/serve_gfx1030_flashnext.sh` and `tools/rdna/serve_gfx1030_flashnext_mtp.sh`, dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_gfx1030_flashnext.sh and https://github.com/opengfx1030/vllm-rdna/blob/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/serve_gfx1030_flashnext_mtp.sh
[^fa-tip-recipes]: `ATTN=` lines in `tools/rdna/recipes/*.env` (flashnext.env L27, flashnext-mtp0.env L18, flashnext-mtp2.env L18, 27b-awq.env L26, 27b-exl3.env L18, full.env L19 and L35, dsv4-flash.env L30), dest at 1dc3bac4. https://github.com/opengfx1030/vllm-rdna/tree/1dc3bac4cda3201a1b4fb345e044578e84a272cf/tools/rdna/recipes
[^t32-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`32d4cd8589dc655794d33ea8959e54f16069f123`](https://github.com/opengfx1030/vllm-rdna/commit/32d4cd8589dc655794d33ea8959e54f16069f123), "[ROCm][RDNA2] Upgrade fa_rdna2 prefill: 2D register tiling, double buffering, Wave32 ping-pong, sdot4 PV, L3 swizzle (#256)", committed 2026-12-04 07:21 Europe/Paris; range [`f860168a...32d4cd85`](https://github.com/opengfx1030/vllm-rdna/compare/f860168a8418fb6054deb66e6e1b35cc99597005...32d4cd8589dc655794d33ea8959e54f16069f123) (1 commit: `csrc/rocm/fa_rdna2.cu` +996/−302, `csrc/rocm/int8_fp16_kv_cache.cu` +443/−189, `csrc/rocm/int8_kv_layout_common.cuh` +33, `tests/kernels/attention/test_fa_rdna2_writer_layout.py`; nothing under `vllm/`). Read 2026-12-04 ~09:50 Paris (`git fetch`, `git show` / `git diff` only).
[^t32-pr]: PR [#256](https://github.com/opengfx1030/vllm-rdna/pull/256) body (head `7e2c981993` vs base `1f74ef02f3`; `csrc/rocm/fa_rdna2.cu`, `int8_fp16_kv_cache.cu` and `int8_kv_layout_common.cuh` are identical at `1f74ef02` and `f860168a8418fb6054deb66e6e1b35cc99597005`), "Kernel-by-Kernel Before vs After" table (ROCm 7.14.0 `clang++ -Rpass-analysis=kernel-resource-usage`) and "Claims" 1–5; squash-merged as `32d4cd8589dc655794d33ea8959e54f16069f123`.
[^t32-box]: Box device-only compile, 2026-12-04 Paris: Debian `hipcc` 5.7.1 / clang 17.0.6, `hipcc --offload-arch=gfx1030 -O3 --cuda-device-only -std=c++20 -save-temps -Rpass-analysis=kernel-resource-usage`. The harness is the device part of `csrc/rocm/fa_rdna2.cu` / `csrc/rocm/int8_fp16_kv_cache.cu` at `32d4cd8589dc655794d33ea8959e54f16069f123` (and at `f860168a8418fb6054deb66e6e1b35cc99597005` for the before column) with the torch includes stubbed and explicit instantiations of every host-dispatched template; the only source edit is moving `alignas(16)` before `__shared__`, which clang 17 rejects in the original order. Not the dest compiler (ROCm 7.14.0, see toolchain/pin/README.md), so VGPR counts differ from the PR's; ISA counts are static instruction counts in the `.s`, not executed counts. Output kept on the box under `/home/box/wikiclones/work-32d4cd85/harness/`.
[^t32-fa-help]: `fa_dot2`, `fa_pack_h2`, `fa_row_xor`, `fa_row_share`, `fa_setprio` @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:106-142](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L106-L142)
[^t32-fa-hdr]: Kernel header comment @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4014-4034](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4014-L4034)
[^t32-fa-k]: `fa_prefill_paged_varlen_gqa_kernel` signature, constants, static asserts, swizzle and reverse-causal order @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4037-4114](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4037-L4114)
[^t32-fa-smem]: Dynamic LDS carve-up and Q load @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4135-4167](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4135-L4167)
[^t32-fa-qk]: Row-group mapping, register accumulators, `run_qk_and_softmax` @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4185-4215](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4185-L4215) and [4407-4508](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4407-L4508)
[^t32-fa-pv]: `run_pv` (pair-interleaved V, `fa_row_share<m>`, `sched_barrier`) @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4510-4577](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4510-L4577); `pack_v_pair` [4392-4405](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4392-L4405)
[^t32-fa-128]: D=128 two-stage LDS buffers + WG0/WG1 phases @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4579-4778](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4579-L4778) (vcol formula L4590-4593, `store_v_lds` L4689-4711, phases L4721-4777)
[^t32-fa-256]: D=256 shared `sKV` + register `kv_stg[4]` pipeline @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:4779-4972](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L4779-L4972)
[^t32-fa-host]: `fa_rdna2_prefill_paged_varlen_gqa_impl` grid and smem formula @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:5076-5119](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5076-L5119)
[^t32-fa-disp]: `fa_rdna2_prefill_paged_varlen_gqa` instantiation pick @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:5121-5191](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5121-L5191)
[^t32-fa-int4]: INT4 prefill launcher and dispatch @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [csrc/rocm/fa_rdna2.cu:6090-6125](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L6090-L6125) and [6264-6296](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L6264-L6296); INT4 split-K decode `exp2f` and `M_partial` conversion [5889](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5889), [5998-6018](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L5998-L6018), [6083-6086](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/csrc/rocm/fa_rdna2.cu#L6083-L6086)
[^t32-fa-old]: GQA prefill at `f860168a8418fb6054deb66e6e1b35cc99597005`: [csrc/rocm/fa_rdna2.cu:3976-4510](https://github.com/opengfx1030/vllm-rdna/blob/f860168a8418fb6054deb66e6e1b35cc99597005/csrc/rocm/fa_rdna2.cu#L3976-L4510) (BC=16, `sP` in LDS, PV `fmaf(p, vf.x, …)`, grid `(q_blocks, H_kv·groups, seqs)`, smem `sQ+sK+sV+sP`, BF16 group-of-four `<D,4,4>`).
[^t32-py]: `vllm/v1/attention/backends/rdna_attn.py` @ `32d4cd8589dc655794d33ea8959e54f16069f123` (unchanged in this window): `VLLM_USE_RDNA2_FA` default `"1"` [L96](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L96), `VLLM_FA_RDNA2_GQA_MODE` default `subgroup` [L99-100](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L99-L100), quantized-KV prefill/decode call [L590-640](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L590-L640), `_forward_prefill_kernels` GQA gate and comment [L849-886](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L849-L886), unfused opt-in [L79-82](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/vllm/v1/attention/backends/rdna_attn.py#L79-L82)
[^t32-test]: `_assert_gqa_close` (max_abs < 5e-3 and rel_L2 < 2e-3 replaces max_rel_err < 5e-3 for GQA cases) @ `32d4cd8589dc655794d33ea8959e54f16069f123`: [tests/kernels/attention/test_fa_rdna2_writer_layout.py:203-218](https://github.com/opengfx1030/vllm-rdna/blob/32d4cd8589dc655794d33ea8959e54f16069f123/tests/kernels/attention/test_fa_rdna2_writer_layout.py#L203-L218)
