---
title: "Occupancy composite (gfx1030)"
sources:
  - https://llvm.org/docs/CommandGuide/llvm-calc-occupancy.html
  - https://gpuopen.com/learn/occupancy-explained/
  - https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp
  - https://rocm.docs.amd.com/projects/HIP/en/latest/understand/hardware_implementation.html
  - https://llvm.org/docs/AMDGPUUsage.html
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
---

# Occupancy composite (gfx1030)

Lock: **theoretical waves/EU is the min of the PIX limiter set**, folded the same way LLVM does. For HIP default (**wave32 + WGP**) that is:

```text
waves/EU = min(
  getOccupancyWithNumVGPRs(V),                          // VGPR page
  getOccupancyWithNumSGPRs(S),                          // always MaxWaves=16 on GFX10+
  getOccupancyWithWorkGroupSizes(LDS, {WG_lo, WG_hi})   // LDS + WG size + barriers
)
```

`llvm-calc-occupancy` is the thin CLI over that `GCNSubtarget` math. Scratch is **out** of the min (latency / rare ROCr cut only). Completes the occupancy set as the **fold** page — siblings own each term.[^llvm-calc-occupancy]

Does **not** change extras HIP or tickets. No tok/s. Do not restate the FA pin.

Companions: [vgpr-occupancy.md](vgpr-occupancy.md), [lds-occupancy.md](../lds-and-tiles/lds-occupancy.md), [barrier-occupancy.md](barrier-occupancy.md), [wg-size-occupancy.md](wg-size-occupancy.md), [wave-size-occupancy.md](wave-size-occupancy.md), [wgp-cu-mode-occupancy.md](wgp-cu-mode-occupancy.md), [sgpr-occupancy.md](sgpr-occupancy.md), [scratch-occupancy.md](scratch-occupancy.md), [icache-occupancy.md](icache-occupancy.md), [kcache-occupancy.md](kcache-occupancy.md), [l0-gl1-occupancy.md](l0-gl1-occupancy.md), [l2-occupancy.md](l2-occupancy.md), [infinity-cache-occupancy.md](infinity-cache-occupancy.md), [hard-clause-occupancy.md](hard-clause-occupancy.md), [waitcnt-occupancy.md](waitcnt-occupancy.md), [exec-divergence-occupancy.md](exec-divergence-occupancy.md), [trans-occupancy.md](trans-occupancy.md), [vgpr-bank-occupancy.md](vgpr-bank-occupancy.md), [wave-priority-occupancy.md](wave-priority-occupancy.md), [atomic-occupancy.md](atomic-occupancy.md), [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md), [hazard-occupancy.md](hazard-occupancy.md), [salu-occupancy.md](salu-occupancy.md), [lds-dma-occupancy.md](lds-dma-occupancy.md), [spi-ace-occupancy.md](spi-ace-occupancy.md), [occupancy-dump.md](occupancy-dump.md), [hip-craft.md](../hip-craft/hip-craft.md) §1.3 / §6, [fa-occupancy.md](../attention/fa-occupancy.md), [architecture.md](../arch-and-memory/architecture.md) § occupancy.

## Take / Leave

| | |
|---|---|
| **Take** | Size with `llvm-calc-occupancy -mcpu=gfx1030 -mattr=+wavefrontsize32 --wg-size=N --vgprs=V --lds=L`. Read **Limited by:** then open the matching sibling page. Omit `--sgprs` on gfx1030 (non-limiter). [^llvm-calc-occupancy] |
| **Take** | Wave size is an **input** to the fold, not a PIX row — keep `+wavefrontsize32` unless measuring an LLVM-only wave64 experiment ([wave-size-occupancy.md](wave-size-occupancy.md)). |
| **Take** | Launch mode (WGP/`-mno-cumode` vs CU/`-mcumode`) is also an **input** — keep WGP unless measuring LDS-bandwidth CU ([wgp-cu-mode-occupancy.md](wgp-cu-mode-occupancy.md)). |
| **Take** | Gate launches with `hipOccupancyMaxActiveBlocksPerMultiprocessor` after the theory pass — runtime 0 means do not launch, even when the calc says otherwise ([vgpr-occupancy.md](vgpr-occupancy.md) §4). |
| **Take** | PIX / GPUOpen limiter names map 1:1 to wiki pages: **VGPR** → vgpr; **LDS** → lds; **Thread Group Size** → wg-size; **Barriers** → barrier. SGPR is absent on RDNA (fixed 128). |
| **Take** | Measured occupancy can sit under theory for **lack of work** (grid << **36** WGP × 4 SIMD × 16 = **2304** on V620) or **launch-rate** drain — those are SPI/ACE issues, not a fifth PIX resource ([spi-ace-occupancy.md](spi-ace-occupancy.md)). |
| **Leave** | Do not use GPUOpen RDNA3 examples (1536 VGPR / RX 7900) as gfx1030 constants — V620 SIMD file is **1024** VGPR, MaxWaves **16**. |
| **Leave** | Do not put `.private_segment_fixed_size` / scratch into `llvm-calc-occupancy` or the theoretical min ([scratch-occupancy.md](scratch-occupancy.md)). [^llvm-calc-occupancy] |
| **Leave** | Do not put I$ / code size into the theoretical min — fetch stalls are effective occupancy only ([icache-occupancy.md](icache-occupancy.md)). |
| **Leave** | Do not put K$ / `__constant__` size into the theoretical min — scalar-load stalls are effective occupancy only ([kcache-occupancy.md](kcache-occupancy.md)). |
| **Leave** | Do not put L0/GL1 capacity into the theoretical min — vector-cache thrash is effective occupancy only ([l0-gl1-occupancy.md](l0-gl1-occupancy.md)). |
| **Leave** | Do not put L2 capacity into the theoretical min — GPU-wide mid-cache thrash is effective occupancy only ([l2-occupancy.md](l2-occupancy.md)). |
| **Leave** | Do not put Infinity Cache capacity into the theoretical min — GPU-wide last-level thrash is effective occupancy only ([infinity-cache-occupancy.md](infinity-cache-occupancy.md)). |
| **Leave** | Do not put hard-clause / `S_CLAUSE` length into the theoretical min — arbiter lock / burst is effective interleave only ([hard-clause-occupancy.md](hard-clause-occupancy.md)). |
| **Leave** | Do not put waitcnt / scoreboard depth into the theoretical min — memory-wait parks are effective occupancy only ([waitcnt-occupancy.md](waitcnt-occupancy.md)). |
| **Leave** | Do not put EXEC / active-lane density into the theoretical min — lane-idle NOPs are effective utilization only ([exec-divergence-occupancy.md](exec-divergence-occupancy.md)). |
| **Leave** | Do not put transcendental / SFU rate into the theoretical min — TRANS throughput starve is effective occupancy only ([trans-occupancy.md](trans-occupancy.md)). |
| **Leave** | Do not put packed-DOT / VALU dependency-chain shape (accumulator count, 5-cycle exposed latency) into the theoretical min — it sets how many *ready* waves keep the SIMD issuing, inside held slots ([dot-issue-occupancy.md](dot-issue-occupancy.md)). |
| **Leave** | Do not put VGPR/SGPR operand-bank conflicts into the theoretical min — extra operand-read cycles inside a filled slot; LLVM ≥ 13 does not model them ([vgpr-bank-occupancy.md](vgpr-bank-occupancy.md)). |
| **Leave** | Do not put wave priority (`S_SETPRIO`) or `S_SLEEP` time into the theoretical min — arbiter bias / voluntary park inside a reserved slot ([wave-priority-occupancy.md](wave-priority-occupancy.md)). |
| **Leave** | Do not put atomics / CAS retries into the theoretical min — gfx1030 global fp `atomicAdd` is a CAS loop of `vmcnt(0)` parks inside a held slot ([atomic-occupancy.md](atomic-occupancy.md)). |
| **Leave** | Do not put cross-lane ops into the theoretical min or `--lds=` — DPP/permlane are VALU; `ds_bpermute`/`__shfl*` use the LDS pipe with **0** LDS bytes (`lgkmcnt` parks only); `wave_reduce_*` is a serial readlane loop ([dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md)). |
| **Leave** | Do not put hazard padding (`s_nop` / `s_waitcnt_depctr` / `vscnt null`) into the min. gfx1030 compiler output has none; it only appears in gfx101x/gfx1013 builds or copied inline asm ([hazard-occupancy.md](hazard-occupancy.md)). |
| **Leave** | Do not count VMEM-to-LDS (`lds`-bit) loads as a limiter or subtract them from `--lds=`. They lower `vgpr_count` for in-flight prefetch and add one `M0` SALU write per load; LDS bytes are unchanged ([lds-dma-occupancy.md](lds-dma-occupancy.md)). |
| **Leave** | Do not put SALU issue / scalar-pipe density into the theoretical min — shared SALU contention lowers effective util inside a held slot ([salu-occupancy.md](salu-occupancy.md)). |
| **Leave** | Do not put SPI/ACE / launch-rate into the theoretical min — lack of work and refill drain are measured-only ([spi-ace-occupancy.md](spi-ace-occupancy.md)). |
| **Leave** | Do not maximize occupancy as a goal. ALU-bound kernels want utilization, not more waves; memory-bound kernels can thrash IC/L2 if you over-fill ([GPUOpen Occupancy explained](https://gpuopen.com/learn/occupancy-explained/)). [^gpuopen-occupancy] |
| **Leave** | Do not open a ticket / retip extras for this fold. |


```mermaid
flowchart TB
  V["VGPR count"] --> FV["getOccupancyWithNumVGPRs"]
  S["SGPR count"] --> FS["getOccupancyWithNumSGPRs<br/>always 16 on GFX10+"]
  L["LDS bytes + WG size"] --> FW["getOccupancyWithWorkGroupSizes<br/>LDS, wave slots, barriers"]
  FV --> MIN(("min"))
  FS --> MIN
  FW --> MIN
  D["packed DOT / VALU dependency chain<br/>(ready waves × accumulators vs 5-cycle latency)"] -. "effective only" .-> M
  MIN --> T["theoretical waves/EU (EU = SIMD32)"]
  T --> M["measured occupancy ≤ theory"]
  X["scratch, I$, K$, L0/GL1/L2/IC, waitcnt, clauses,<br/>EXEC, TRANS, banks, priority, atomics,<br/>cross-lane, hazards, SALU, SPI/ACE fill"] -. "effective occupancy only,<br/>not in the min" .-> M
```

*Diagram: The fold this page describes: three LLVM terms feed the min; everything on the "out of min" rows of §1 only lowers measured or effective occupancy.*[^llvm-calc-occupancy][^llvm-baseinfo]

## 1. PIX four → LLVM fold

| PIX / GPUOpen limiter | Wiki page | LLVM hook |
|---|---|---|
| VGPR | [vgpr-occupancy.md](vgpr-occupancy.md) | `getOccupancyWithNumVGPRs` / alloc granule 16 / file 1024 |
| LDS | [lds-occupancy.md](../lds-and-tiles/lds-occupancy.md) | `MaxWGsLDS = floor(LocalMemorySize / alignTo(LDS))` inside `getOccupancyWithWorkGroupSizes` |
| Thread Group Size | [wg-size-occupancy.md](wg-size-occupancy.md) | `WavesPerWG = ceil(WG / 32)`; atomic WG lifetime on SPI |
| Barriers | [barrier-occupancy.md](barrier-occupancy.md) | `getMaxWorkGroupsPerCU` → `min(MaxWaves/N, 32)` WGP / `16` CU; `N==1` free [^llvm-baseinfo] |
| *(absent)* SGPR | [sgpr-occupancy.md](sgpr-occupancy.md) | `isSGPROccupancyLimited` false → always 16 [^llvm-baseinfo] |
| *(out of min)* Scratch | [scratch-occupancy.md](scratch-occupancy.md) | not in `computeOccupancy` / no `--scratch` |
| *(out of min)* I$ / code size | [icache-occupancy.md](icache-occupancy.md) | not a PIX MaxWaves row; SQC miss → wave idle |
| *(out of min)* K$ / `__constant__` | [kcache-occupancy.md](kcache-occupancy.md) | not a PIX MaxWaves row; SQC DCache miss → `lgkmcnt` / SALU wait |
| *(out of min)* L0 / GL1 (TCP) | [l0-gl1-occupancy.md](l0-gl1-occupancy.md) | not a PIX MaxWaves row; thrash → memory-wait / weaker latency hiding |
| *(out of min)* L2 | [l2-occupancy.md](l2-occupancy.md) | not a PIX MaxWaves row; thrash → memory-wait / weaker latency hiding (mid vs IC) |
| *(out of min)* Infinity Cache / MALL | [infinity-cache-occupancy.md](infinity-cache-occupancy.md) | not a PIX MaxWaves row; thrash → GDDR6 miss latency / weaker latency hiding (last-level vs L2) |
| *(out of min)* Hard clause / `S_CLAUSE` | [hard-clause-occupancy.md](hard-clause-occupancy.md) | not a PIX MaxWaves row; arbiter locks one wave on that instruction type for the burst |
| *(out of min)* Waitcnt / scoreboard | [waitcnt-occupancy.md](waitcnt-occupancy.md) | not a PIX MaxWaves row; `s_waitcnt` park / weaker latency hiding while VGPR∩LDS looks full |
| *(out of min)* EXEC / lane divergence | [exec-divergence-occupancy.md](exec-divergence-occupancy.md) | not a PIX MaxWaves row; inactive lanes NOP / weak SIMD util while VGPR∩LDS looks full |
| *(out of min)* Transcendental / SFU | [trans-occupancy.md](trans-occupancy.md) | not a PIX MaxWaves row; ¼-rate / 8-wide TRANS starve while VGPR∩LDS looks full |
| *(out of min)* Packed DOT / VALU dependency chain | [dot-issue-occupancy.md](dot-issue-occupancy.md) | not a PIX MaxWaves row; 1 VALU/cycle/SIMD + 5 exposed → one accumulator per wave needs ~5 ready waves; ALU-saturated beyond that |
| *(out of min)* VGPR / SGPR operand banks | [vgpr-bank-occupancy.md](vgpr-bank-occupancy.md) | not a PIX MaxWaves row; `vN mod 4` / SGPR-pair bank collision → extra operand-read cycle; no compiler pass since LLVM 13 |
| *(out of min)* Wave priority / sleep | [wave-priority-occupancy.md](wave-priority-occupancy.md) | not a PIX MaxWaves row; `S_SETPRIO` biases arbiter (`{SPI+USER prio, age}`), `S_SLEEP` parks ~64·N clocks; slot stays reserved |
| *(out of min)* Atomics / CAS loops | [atomic-occupancy.md](atomic-occupancy.md) | not a PIX MaxWaves row; no global FP add on gfx1030 → `global_atomic_cmpswap` loop, trips ≥ same-address lanes; LDS `ds_add_f32` native |
| *(out of min)* Cross-lane (DPP / permlane / bpermute) | [dpp-crosslane-occupancy.md](dpp-crosslane-occupancy.md) | not a PIX MaxWaves row; `ds_bpermute` allocates no LDS but parks on `lgkmcnt`; DPP/permlane VALU; `wave_reduce_*` = readlane loop on clang 22 |
| *(out of min)* Software hazard waitstates | [hazard-occupancy.md](hazard-occupancy.md) | empty on gfx1030 (HW interlocks, no gfx101x hazard features; probe 0 `s_nop`/`depctr`); gfx1013/gfx101x builds pay `depctr_vm_vsrc(0)` / `vscnt null` parks |
| *(out of min)* VMEM-to-LDS direct loads | [lds-dma-occupancy.md](lds-dma-occupancy.md) | not a PIX MaxWaves row; input to the VGPR term (no destination VGPR), dword-only on gfx1030, one `M0` write per load, `vmcnt` + barrier before use |
| *(out of min)* SALU / scalar issue | [salu-occupancy.md](salu-occupancy.md) | not a PIX MaxWaves row; shared SALU (~1/CU) busy with CF / EXEC / s_mov / post-SMEM work while VGPR∩LDS looks full; do not import HIP CDNA 5-issue |
| *(out of min)* SPI / ACE / grid fill | [spi-ace-occupancy.md](spi-ace-occupancy.md) | not a PIX MaxWaves row; lack of work / launch-rate → measured < theory |

`getMaxWorkGroupsPerCU` (AMDGPUBaseInfo.cpp) already packs **wave slots + barriers**:[^llvm-baseinfo]

```text
MaxWaves = 16 * getNumWorkGroupSIMDs(WGP→4)   // 64 slots/WGP
N        = ceil(FlatWG / WaveSize)
if N == 1: return MaxWaves                    // no barrier
MaxBarriers = (GFX10+ && !CuMode) ? 32 : 16
return min(MaxWaves / N, MaxBarriers)
```

`getOccupancyWithWorkGroupSizes` then `min`s that with `MaxWGsLDS`, converts WGs×waves → waves/EU by spreading across `getNumWorkGroupSIMDs()`, and returns a **(min, max)** range when `amdgpu_flat_work_group_size` is a range (LLVM PR #123748).

Final CLI combine (`llvm-calc-occupancy.cpp`, same as `GCNSubtarget::computeOccupancy`):[^llvm-calc-occupancy]

```text
Occ = min(WG+LDS term, VGPR term, SGPR term)
Limited by: list every term that equals Occ
```

## 2. gfx1030 constants (not RDNA3 deck)

| Knob | gfx1030 WGP wave32 | Common GPUOpen example (RDNA3) |
|---|---|---|
| Max waves / SIMD (EU) | **16** | 16 |
| VGPR file / SIMD | **1024** | 1536 (RX 7900 class) |
| VGPR alloc granule | **16** | architecture-dependent |
| SIMDs / workgroup unit | **4** (WGP) | 4 |
| Wave slots / WGP | **64** | 64 |
| Barriers / WGP | **32** | 16 per SIMD *pair* (= CU half) |
| LDS pool | **128 KB** WGP / **64 KB** WG cap | same RDNA shape [^rocm-gpu-arch-specs][^llvm-baseinfo] |
| V620 WGP count | **36** (72 CU / 2) | ASIC-specific [^v620-product] |

Max theoretical wave slots on one V620 ≈ `36 × 4 × 16 = 2304`. A dispatch with fewer wavefronts **cannot** hit 100% measured occupancy even at full theory ([spi-ace-occupancy.md](spi-ace-occupancy.md)).

## 3. Worked folds (hand calc = CLI)

Assume HIP default: wave32, WGP, no `-mcumode`.

| Shape | WG | V | LDS | VGPR waves/EU | WGs from LDS | WGs from slots/bar | Binding WGs | waves/EU |
|---|---|---|---|---|---|---|---|---|
| Skinny decode-ish | 256 | 64 | 4 KiB | `floor(1024/64)=16` | `floor(128/4)=32` | `min(64/8,32)=8` | **8** | **8** (WG/barrier) |
| Mid tile | 256 | 128 | 32 KiB | 8 | 4 | 8 | **4** | **8** (LDS = VGPR) |
| Fat prefill-ish | 256 | 208 | 48 KiB | `floor(1024/208)=4` | 2 | 8 | **2** | **4** (LDS = VGPR) |
| Single-wave | 32 | 128 | 1 KiB | 8 | 128 | **64** (no barrier) | LDS/slots | **8** (VGPR) |

Recipe:

```bash
# theory (same math as backend remarks)
llvm-calc-occupancy -mcpu=gfx1030 -mattr=+wavefrontsize32 \
  --wg-size=256 --vgprs=128 --lds=32k
# → Occupancy: 8 waves/EU; Limited by: workgroup size / LDS, VGPRs

# dump live .co then re-check (reject spills)
# see occupancy-dump.md
```

`--limits` prints the Max-VGPR / Max-SGPR columns per occupancy rung — use it when walking a VGPR cliff; SGPR column stays at the hardware max on gfx1030.

## 4. Theoretical vs measured (GPUOpen)

GPUOpen Occupancy explained (updated 2024-06-26):[^gpuopen-occupancy]

- **Theoretical** = resources reserved at compile / launch (the min above).
- **Measured** ≤ theory when (a) the grid cannot fill the ASIC, (b) end-of-dispatch drain, or (c) **launch-rate** (waves finish faster than SPI can refill; dependency barriers force empty-GPU ramp).
- PIX `WaveOccupancyLimiters` percentages are **binary which-resource** signals, **not** “how occupancy-bound.” A non-zero limiter means that resource blocked a launch attempt that clock; duration of waves warps the percentage.

Craft implication for extras kernels: if RGP / PIX shows theory high but measured low on a fat FA/W4 grid, first check **grid fill and barriers between dispatches** ([spi-ace-occupancy.md](spi-ace-occupancy.md)), not another VGPR shave. If theory equals measured and both are low, open the limiter sibling.

## 5. HIP API naming trap

| Name in API / docs | Means on gfx1030 |
|---|---|
| EU / Execution Unit in `amdgpu_waves_per_eu`, `__launch_bounds__` 2nd arg | **one SIMD32** |
| HIP “Compute Unit consists of 4 Execution Units” | **WGP** picture (4 SIMD), not ISA CU (2 SIMD) [^hip-hw-impl] |
| `rocminfo` “SIMDs per CU: 4” | same WGP confusion |
| `hipOccupancyMaxActiveBlocksPerMultiprocessor` “multiprocessor” | treat as **WGP** under HIP default; verify against `llvm-calc-occupancy` × WGP count [^llvm-calc-occupancy] |

Pin `__launch_bounds__(REAL_BLOCK, MIN_WAVES)` or `amdgpu_waves_per_eu` + `amdgpu_flat_work_group_size` to the **actual** launch — never `__launch_bounds__(1024)` on a 128/256-thr kernel ([hip-craft.md](../hip-craft/hip-craft.md) §1.3).

## 6. Operational checklist

1. Dump NT_AMDGPU_METADATA ([occupancy-dump.md](occupancy-dump.md)): reject `.vgpr_spill_count` / `.sgpr_spill_count` / unexpected private.[^llvm-amdgpuusage]
2. Run `llvm-calc-occupancy` with real WG / VGPR / LDS.[^llvm-calc-occupancy]
3. Read **Limited by:** → open sibling; change **one** lever (tile LDS, WG size, or VGPR ceiling via `waves_per_eu`).
4. Confirm `hipOccupancyMaxActiveBlocksPerMultiprocessor` > 0 for the launch config.
5. Profile measured vs theory only after theory matches the intended limiter.

## Sources

1. GPUOpen Occupancy explained — https://gpuopen.com/learn/occupancy-explained/ (2023-12-20 / 2024-06-26)
2. `llvm-calc-occupancy` — https://llvm.org/docs/CommandGuide/llvm-calc-occupancy.html
3. LLVM `AMDGPUSubtarget::getOccupancyWithWorkGroupSizes` / `IsaInfo::getMaxWorkGroupsPerCU` — `AMDGPUSubtarget.cpp`, `AMDGPUBaseInfo.cpp` (main tip 2026-09-11)
4. LLVM `llvm-calc-occupancy.cpp` combine loop (`Limited by:` list)
5. RDNA 2 ISA 70648 §2.3.1 / §10.3 — WGP vs CU, LDS cap
6. Sibling locks in this folder (VGPR / LDS / barrier / WG-size / SGPR / scratch / I$ / L0-GL1 / L2 / dump)

Footnotes:

[^llvm-calc-occupancy]: LLVM llvm-calc-occupancy command guide. https://llvm.org/docs/CommandGuide/llvm-calc-occupancy.html (checked 2026-10-11)
[^gpuopen-occupancy]: GPUOpen, "Occupancy explained". https://gpuopen.com/learn/occupancy-explained/ (checked 2026-10-11)
[^llvm-baseinfo]: LLVM AMDGPUBaseInfo.cpp (IsaInfo), main snapshot eb61ef62df4f. https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp (checked 2026-10-11)
[^hip-hw-impl]: ROCm HIP docs, "Hardware implementation". https://rocm.docs.amd.com/projects/HIP/en/latest/understand/hardware_implementation.html (checked 2026-10-11)
[^llvm-amdgpuusage]: LLVM User Guide for AMDGPU Backend (AMDGPUUsage). https://llvm.org/docs/AMDGPUUsage.html (checked 2026-10-11)
[^isa70648]: AMD "RDNA 2" Instruction Set Architecture Reference Guide, doc 70648, 2020-11-30. https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture (checked 2026-10-11)
[^rocm-gpu-arch-specs]: ROCm docs 7.2.4, "GPU architecture specifications" (Radeon PRO V620 row: gfx1030, 32 GiB, 72 CU, wave 32/64, LDS 128 KiB, Infinity Cache 128 MiB, L2 4 MiB, GL1 128 KiB, L0 vector 16 KiB, L0 scalar 16 KiB, L0 instruction 32 KiB, VGPR file 512 KiB). https://rocm.docs.amd.com/en/docs-7.2.4/reference/gpu-arch-specs.html (checked 2026-10-11)
[^v620-product]: AMD Radeon PRO V620 product page (72 CU, 4608 stream processors, 32 GB GDDR6, 256-bit, 512 GB/s, 300 W TBP, 2.2 GHz peak engine clock, 20.28 TFLOPs FP32 / 40.55 TFLOPs FP16 vector). https://www.amd.com/en/products/accelerators/radeon-pro/amd-radeon-pro-v620.html (checked 2026-10-11)
