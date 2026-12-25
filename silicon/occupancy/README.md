# Occupancy

Hard limiters (VGPR, LDS, barriers, WG size, wave size, WGP/CU mode) and the effective-occupancy pages: things that are not a PIX MaxWaves row but park or starve waves inside a held slot.

Up: [silicon/](../README.md)

| Page | Contents |
|---|---|
| [occupancy-composite.md](occupancy-composite.md) | Fold: min(VGPR, LDS, WG/barrier); llvm-calc-occupancy; PIX↔LLVM; measured vs theory |
| [occupancy-dump.md](occupancy-dump.md) | NT_AMDGPU_METADATA VGPR/SGPR/LDS/scratch dump recipe |
| [vgpr-occupancy.md](vgpr-occupancy.md) | VGPR waves/EU: 1024 file, granule 16, launch_bounds EU=SIMD32; WG spanning |
| [sgpr-occupancy.md](sgpr-occupancy.md) | SGPR is **not** a limiter on GFX10+; descriptor SGPR count must be 0; 128 always allocated |
| [scratch-occupancy.md](scratch-occupancy.md) | Scratch/private AS 5 is not a waves/SIMD limiter; ROCr may cut waves_per_cu |
| [barrier-occupancy.md](barrier-occupancy.md) | Barrier slots 32 WGP / 16 CU; single-wave free; not FA leftover |
| [wg-size-occupancy.md](wg-size-occupancy.md) | PIX Thread Group Size: atomic WG lifetime; flat_work_group_size range; ≠ Barriers |
| [wave-size-occupancy.md](wave-size-occupancy.md) | Wave32 vs wave64: rescales VGPR/N/beats; HIP ships wave32; not a PIX row |
| [wgp-cu-mode-occupancy.md](wgp-cu-mode-occupancy.md) | WGP vs CU (`-mcumode`): LDS pool / barriers / SIMDs-per-WG; HIP ships WGP |
| [spi-ace-occupancy.md](spi-ace-occupancy.md) | SPI/ACE: measured ≤ theory (lack of work / launch-rate); V620 fill 36 WGP × 4 × 16 = 2304; not a PIX MaxWaves row |
| [icache-occupancy.md](icache-occupancy.md) | I$/SQC 32 KB/WGP: not a PIX MaxWaves row; fetch-stall vs effective occupancy |
| [kcache-occupancy.md](kcache-occupancy.md) | K$/SQC DCache 16 KB/WGP: not a PIX MaxWaves row; scalar/kernarg miss vs effective occupancy |
| [l0-gl1-occupancy.md](l0-gl1-occupancy.md) | Vector L0/TCP 16 KB/CU + GL1 128 KB/SA: not a PIX MaxWaves row; thrash vs effective occupancy |
| [l0-acquire-barrier-occupancy.md](l0-acquire-barrier-occupancy.md) | WGP per-CU L0 acquire race after grid/lookback barriers (pytorch#198208): not a PIX MaxWaves row; all-wave agent inv vs single-lane; MonoKernel Live |
| [l2-occupancy.md](l2-occupancy.md) | L2 4 MiB GPU-wide (mid vs IC): not a PIX MaxWaves row; thrash vs effective occupancy |
| [infinity-cache-occupancy.md](infinity-cache-occupancy.md) | IC/MALL 128 MiB GPU-wide (last-level vs L2): not a PIX MaxWaves row; thrash vs effective occupancy |
| [hard-clause-occupancy.md](hard-clause-occupancy.md) | gfx10+ `S_CLAUSE` hard clauses: not a PIX MaxWaves row; arbiter lock / burst vs effective interleave |
| [waitcnt-occupancy.md](waitcnt-occupancy.md) | waitcnt / VMCNT+VSCNT+LGKMCNT scoreboard: not a PIX MaxWaves row; park vs effective occupancy |
| [exec-divergence-occupancy.md](exec-divergence-occupancy.md) | EXEC / lane divergence: not a PIX MaxWaves row; lane-idle vs effective occupancy |
| [trans-occupancy.md](trans-occupancy.md) | Transcendental / SFU (¼ rate, 8-wide, co-issue): not a PIX MaxWaves row; TRANS starve vs effective occupancy |
| [dot-issue-occupancy.md](dot-issue-occupancy.md) | Packed DOT / VALU dependency chain: 1 VALU/cycle/SIMD32 + 5 cycles exposed (deck); LLVM `GFX10SpeedModel` gives `fdot2`/`sdot4`/`sdot8` `Write32Bit`=5; need ready waves × independent accumulators ≥ 5; clang does not split single-accumulator chains (probe); keep 4-byte `v_dot*c` (no clamp); gfx10 has no `VALUBusy`; not a PIX MaxWaves row |
| [vgpr-bank-occupancy.md](vgpr-bank-occupancy.md) | VGPR 4-bank (`vN mod 4`) / SGPR 8 paired-bank operand reads: not a PIX MaxWaves row; LLVM dropped bank reassign (D101313) — footnote, never trade VGPRs |
| [wave-priority-occupancy.md](wave-priority-occupancy.md) | Wave priority (`S_SETPRIO`, SPI+USER prio, age tiebreak) / `S_SLEEP` / `S_WAKEUP`: not a PIX MaxWaves row; arbiter bias / voluntary park inside reserved slots; LLVM `-amdgpu-set-wave-priority` is an off-by-default A/B |
| [atomic-occupancy.md](atomic-occupancy.md) | Atomics: gfx1030 has **no** global/flat FP add atomic — fp32 `atomicAdd` is a `global_atomic_cmpswap` retry loop (even with `-munsafe-fp-atomics`); LDS `ds_add_f32` native; global fmin/fmax native only with no-fine-grained md; not a PIX MaxWaves row (vmcnt parks + EXEC shrink inside a held slot) |
| [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md) | Cross-lane ops: DPP `row_shr`/`row_xmask` + `v_permlanex16` are VALU; `__shfl*` = `ds_bpermute` (LDS pipe, 0 LDS bytes, `lgkmcnt` park); `wave_reduce_*` = serial readlane loop on clang 22; `row_bcast`/`wave_*` gone in GFX10; extras `REDUCE_SUM_DPP_WAVE32` (`0x118…0x111`) verified correct; not a PIX MaxWaves row |
| [hazard-occupancy.md](hazard-occupancy.md) | Software hazard waitstates: gfx1030 has HW interlocks and none of the gfx101x hazard features, so clang emits 0 `s_nop`/`s_waitcnt_depctr`/`vscnt null` (probe); gfx1013/gfx101x builds of the same source get them, so gfx1030 objects are unsafe on BC-250; don't copy NOP padding; not a PIX MaxWaves row |
| [buffer-oob-occupancy.md](buffer-oob-occupancy.md) | Buffer V# range check (`OOB_SELECT`): raw V# (CK gfx103 word3 `0x31014000` = RAW, RESOURCE_LEVEL 1, FORMAT 32_UINT) replaces the `if (i<n)` tail — no `s_and_saveexec`/`execz` (probe 7.14/10.0); OOB reads 0, writes dropped; ISA vs Mesa conflict on gfx10 mode-3 `offset+payload`; gfx103 `LLC_NOALLOC` bits 26–27 unverified; not a PIX MaxWaves row |
| [hwid-residency-occupancy.md](hwid-residency-occupancy.md) | In-kernel placement probe: one `s_getreg HW_ID1` gives SE/SA/WGP/SIMD/wave slot (gfx103 layout); `__smid()` on gfx10 drops slot + a SIMD bit and appends HW_ID1 bit 8 as "CU" even in WGP mode (`__AMDGCN_CUMODE__` always defined); residency recipe vs theory; not a PIX MaxWaves row |
| [fence-occupancy.md](fence-occupancy.md) | Fences / acquire-release: `__threadfence()` = seq_cst agent = drain + `buffer_gl1_inv; buffer_gl0_inv`; release-only = drain only; workgroup scope never invalidates GL1; extras HC split-K ticket verified correct at `b30757c2`; not a PIX MaxWaves row |
| [spin-hwq-occupancy.md](spin-hwq-occupancy.md) | Device-side spins vs `GPU_MAX_HW_QUEUES=2`: MonoKernel barrier/peer, `rdna_ar` arrive/peer, HC/GDN/QSA tickets — **safe** for same-GPU hwq deadlock at extras `5bda4c24`; `=2` vs `=4` is skew / TheRock#9306, not these spins; not a PIX MaxWaves row |
| [constant-bus-occupancy.md](constant-bus-occupancy.md) | VALU constant bus: gfx1030 reads **2** scalar values per VALU op (SGPR/VCC/EXEC/literal; 1 for 64-bit shifts; implicit VCC counts), **1** literal max, VOP3 literal legal on GFX10 (96-bit); over-limit operands become VGPR copies; inline constants free; not a PIX MaxWaves row |
| [vmem-addressing-occupancy.md](vmem-addressing-occupancy.md) | VMEM addressing: global SADDR (uniform SGPR base + 32-bit VGPR offset, 1 VGPR per pointer vs 2) needs zext/non-negative i32 index on gfx1030; offsets global/scratch 12-bit signed, flat non-negative, MUBUF 12-bit unsigned; gfx101x flat-offset bugs absent on gfx1030; not a PIX MaxWaves row |
| [lds-dma-occupancy.md](lds-dma-occupancy.md) | VMEM-to-LDS direct loads: gfx1030 **has** MUBUF/GLOBAL `lds`-bit loads (dword and narrower; LLVM `vmem-to-lds-load-insts` in GFX10, not GFX11/12); drops prefetch destination VGPRs (probe 36→27) at one `M0` write per load; no `dwordx4`; LDS bytes unchanged; ROCm 7.14.0 clang accepts size 4 on gfx1030 (re-probe 2026-11-09); not a PIX MaxWaves row |
| [salu-occupancy.md](salu-occupancy.md) | Scalar ALU (SALU) issue / scalar-pipe contention: ~1 SALU per CU / 2 per WGP (deck); CF / EXEC / s_mov / post-SMEM waits burn shared SALU inside a held VGPR∩LDS slot; not a PIX MaxWaves row; warn against HIP CDNA 5-issue |
| [address-mode-occupancy.md](address-mode-occupancy.md) | VMEM address mode: 64-bit `vaddr` (2 VGPR/addr) vs GLOBAL `SADDR` + 32-bit offset (1) vs buffer V# `offen`+`soffset` (1 shared); dword gathers 23–40 → 17 VGPR in probe, dwordx4 unchanged (addr aliases dest); not a PIX MaxWaves row |
| [issue-pipe-occupancy.md](issue-pipe-occupancy.md) | Independent issue pipes (VALU ∥ VMEM ∥ LDS ∥ SALU): not a PIX MaxWaves row; sibling-wave / ILP fill of parked time inside a held VGPR∩LDS slot; Leave CDNA 5-issue + RDNA3 VOPD |
| [fwd-progress-occupancy.md](fwd-progress-occupancy.md) | Kernel descriptor RSRC1 `FWD_PROGRESS` (oldest-first vs forward-progress wave pick) / `MEM_ORDERED` (in-order `vmcnt`): ROCm ≤ 6.4 emits `forward_progress 0`, 7.0.1+ (incl. dest 7.14) emits 1 for gfx1030; LLVM #128367, opt-out attr `amdgpu-no-fwd-progress`; not a PIX MaxWaves row |
| [ieee-mode-occupancy.md](ieee-mode-occupancy.md) | `IEEE_MODE` / `DX10_CLAMP` (RSRC1 bits 23 / 21): not a PIX MaxWaves row; `-mno-amdgpu-ieee` blocks inlining of `__ockl_*` / `__ocml_*` (exact mode-match inline check), so `threadIdx`/`rsqrtf` become calls with VGPR 32 / SGPR 33 / stack; drop canonicalizes with `-ffinite-math-only` instead |
| [waves-per-eu-sched-occupancy.md](waves-per-eu-sched-occupancy.md) | `amdgpu_waves_per_eu` **max** = default GCN scheduler's occupancy target (VGPR license, probe 25→103 VGPR at `(4,8)`); min below flat-WG-implied waves/SIMD (256 thr WGP → 2) silently drops the whole range; `-amdgpu-sched-strategy` A/B only; dest pins all kept |
| [smem-noclobber-occupancy.md](smem-noclobber-occupancy.md) | Uniform global loads: SMEM only with an LLVM no-clobber proof (`__restrict__` / `__constant__` / barrier-only); an aliasing store sends scales to VMEM (`global_load` SADDR + `vmcnt(0)` per step), noinline helper → `flat_load`; restrict raises in-flight VGPRs (8 → 17); not a PIX MaxWaves row |

| [int-mul-24bit-occupancy.md](int-mul-24bit-occupancy.md) | 24-bit vs 32-bit integer mul/MAD: `v_mul_lo_u32` / `v_mad_u64_u32` are quarter-rate `WriteIntMul` (and `v_mad_u64_u32` wastes a 64-bit VGPR pair on 32-bit MAD); `v_mul_u32_u24` / `v_mad_u32_u24` / `v_mul_lo_u16` are full-rate `Write32Bit`; `__builtin_assume(stride < 1<<24)`, `& 0xFFFFFFu`, or `__umul24` unlock 1-op `v_mad_u32_u24` (probe 7.14: 8-step hash 9→7 VGPR, 8→0 `WriteIntMul`); never use `__umul24` on uniform SGPRs; `int64_t` stride emits 2× `v_mad_u64_u32`; not a PIX MaxWaves row |

## Sources

This is an index page; it makes no technical claims of its own. Primary sources are cited with footnotes and a `## Sources` section on each linked page.
