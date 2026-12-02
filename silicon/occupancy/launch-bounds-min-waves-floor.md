---
title: "launch_bounds min-waves below the WG-size floor is dropped (gfx1030 occupancy)"
updated: 2026-12-02
sources:
  - https://github.com/Dictor/project-maya-gfx1030-docker/commit/fa3cc909e4252b4d8fd80bddb9870580a5e976e7
  - https://github.com/Dictor/project-maya-gfx1030-docker/blob/fa3cc909e4252b4d8fd80bddb9870580a5e976e7/src/hy4/hy4_kernels.cu
  - https://github.com/Dictor/project-maya-gfx1030-docker/blob/fa3cc909e4252b4d8fd80bddb9870580a5e976e7/docker/Dockerfile.gfx1030
  - https://github.com/ROCm/rocm-systems/blob/ca887ee80abfb82671fe1d6d8da708a713438e05/projects/clr/hipamd/include/hip/amd_detail/amd_hip_runtime.h
  - https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/AMDGPUSubtarget.cpp
  - https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp
  - https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/include/llvm/TargetParser/AMDGPUTargetParser.h
  - https://github.com/ROCm/llvm-project/commit/46fcb339fb61119b337f973c7ca9e710a319fdd0
---
# launch_bounds min-waves below the WG-size floor is dropped (gfx1030 occupancy)

Source: Dictor/project-maya-gfx1030-docker `fa3cc909` (v1.1.84.3) changed `attn_fdot2_64h_kernel` from `__launch_bounds__(512, 1)` to `__launch_bounds__(512, 2)`.[^c-diff] The README line for the same release calls this "`HY4_ATTN_64H` 2-WGP occupancy".[^c-readme] This page checks what that second argument does on gfx1030. It does nothing.

Up: [occupancy/](README.md). Semantics of the second argument: [fa-occupancy.md](../attention/fa-occupancy.md) §1. VGPR rungs: [vgpr-occupancy.md](vgpr-occupancy.md). WG-size floor: [wg-size-occupancy.md](wg-size-occupancy.md). CU vs WGP: [wgp-cu-mode-occupancy.md](wgp-cu-mode-occupancy.md).

## Verdicts

| Verdict | Claim |
|---|---|
| **Take (rule)** | A HIP min-waves hint (`__launch_bounds__(N, k)` or `amdgpu_waves_per_eu(k)`) only has an effect when **k > ceil(ceil(N/32) / SIMDs-per-WG)**. In WGP mode (HIP default) that is 4 SIMDs, so the floor is N/128 for wave32: **4 at N=512, 2 at N=256, 1 at N=128**. LLVM drops any lower minimum and keeps its default.[^llvm-eff][^llvm-wpwg][^llvm-simds][^llvm-full] |
| **Take (fact, CE ROCm 7.14.0)** | Over the verbatim kernel body, `(512)`, `(512,1)`, `(512,2)` and `(512,4)` emit **identical ISA**. The only diff lines are the source-file md5. All four give **153 / 158 VGPR, occupancy 6, no scratch** (non-Q8 / Q8 instantiations).[^ce] |
| **Take (fact)** | Hints that actually bind on this kernel: `(512,7)` gives 144 VGPR with 6/11 spilled VGPRs and 28/48 B scratch. `(512,8)` gives 128 VGPR with 21/26 spills and 88/108 B scratch. `(512,6)` is accepted and moves the count to 151, still occupancy 6.[^ce] |
| **Take (arithmetic)** | Residency at 153 VGPR: a 512-thread block is 4 waves on each of the 4 SIMD32s. Six waves/SIMD fit one block, not two. LDS (19264 / 20288 B per block) and barriers (`min(64/16, 32) = 4` WGs) do not bind, so **VGPR sets the limit at 1 block per WGP**. Two blocks per WGP need ≤128 VGPR, which is the spilling `(512,8)` build.[^ce][^llvm-maxwg] |
| **Take (craft)** | Before you add or change a min-waves argument, compute the WG-size floor. If k is at or below it, the change is a no-op. Check by diffing `.vgpr_count` / `; Occupancy:` ([occupancy-dump.md](occupancy-dump.md)), not by benchmark. |
| **Leave** | Their 2-block claim as a silicon fact for this kernel. Their build pins `spill_vgpr_count == 0` on Hy4 kernels,[^c-docker] and the only hint that reaches 2 blocks spills. Any speed change they saw in v1.1.84.3 came from the other edits in that commit (empty-chunk early exit, launch coalescing), not from this hint. That is inference: we have no silicon run. |
| **No extras change** | This is the same `(N, 1)` trap the wiki already tracks for `fa_rdna2` prefill and skinny GEMMs (see [fa-occupancy.md](../attention/fa-occupancy.md) §1). No UNC card changes. |

## 1. Why the hint is dropped (LLVM `eb61ef62`)

`__launch_bounds__(MAX, k)` lowers to `amdgpu_flat_work_group_size(1, MAX)` plus `amdgpu_waves_per_eu(k)` (rocm-systems `ca887ee8`, the therock-7.14.1 pin).[^hip-macro]

`AMDGPUSubtarget::getEffectiveWavesPerEU` builds a default range first:[^llvm-eff]

```text
Default.first  = getWavesPerEUForWorkGroup(maxFlatWG)    // ceil(waves per WG / SIMDs per WG)
Default.second = occupancy cap from WG sizes and LDS
if (Requested.first < Default.first || Requested.first > Default.second || ...)
    return Default;                                       // the request is discarded
```

Inputs:

- `getWavesPerEUForWorkGroup` = `divideCeil(getWavesPerWorkGroup, getNumWorkGroupSIMDs(isFullSIMDMode))`. `getWavesPerWorkGroup` = `divideCeil(FlatWG, wavesize)`.[^llvm-wpwg]
- `getNumWorkGroupSIMDs(Full)` = 4 when full-SIMD (WGP) mode, 2 otherwise.[^llvm-simds]
- `isFullSIMDMode` = `!FeatureCuMode` (or gfx1250).[^llvm-full] HIP on gfx1030 builds without `-mcumode` unless asked, and the maya Dockerfile does not pass it.[^c-docker]

**Arithmetic.** N = 512, wave32: 16 waves per WG. WGP mode: ceil(16/4) = **4**. A request of 1 or 2 is below 4, so it is dropped. A request of 4 equals the default. Neither changes codegen.

| Flat max (wave32) | Floor WGP mode (4 SIMDs) | Floor CU mode (2 SIMDs) | VGPR cap at the floor |
|---|---|---|---|
| 128 | 1 | 2 | 256 / 256 |
| 256 | 2 | 4 | 256 / 256 |
| 512 | 4 | 8 | 256 / **128** |
| 1024 | 8 | 16 | 128 / 64 |

CU mode check (local Debian clang 17, `-mcumode`, same source with `(512,2)`): the floor becomes 8, and the kernel compiles to **128 VGPR, 104/124 B scratch, occupancy 8** without any hint. A 512-thread kernel at 153 VGPR could not fit one block on a CU's 2 SIMDs, so the compiler forces it down. This is not their build mode.[^local]

## 2. Probe

Kernel: `attn_fdot2_64h_kernel<Q8>` at `fa3cc909`, verbatim (512 threads, 16 warps × 4 heads, `kTile64 = 16` KV rows in LDS, 272 `v_dot2c_f32_f16`).[^c-kernel] The only change is `LB` in place of the launch bound. A header-free shim stands in for the HIP headers. Files: [probes/launch-bounds-min-waves-2026-12-02/](../../probes/launch-bounds-min-waves-2026-12-02/).

Compiler: Compiler Explorer `clang-rocm-71400` (x86-64 clang rocm-7.14.0, ROCm/llvm-project `46fcb339`). Flags: `-x hip --offload-arch=gfx1030 --cuda-device-only -nogpulib -nogpuinc -O3 -S -fms-extensions`. Run 2026-12-02 ~14:55 Europe/Paris (CET).[^ce]

| Hint (`flat 1..512` + waves/EU min) | VGPR (non-Q8 / Q8) | Spilled VGPRs | Scratch B | `; Occupancy:` | ISA vs `(512)` |
|---|---|---|---|---|---|
| none `(512)` | 153 / 158 | 0 / 0 | 0 / 0 | 6 / 6 | — |
| `(512, 1)` | 153 / 158 | 0 / 0 | 0 / 0 | 6 / 6 | identical |
| `(512, 2)` (maya v1.1.84.3) | 153 / 158 | 0 / 0 | 0 / 0 | 6 / 6 | identical |
| `(512, 4)` | 153 / 158 | 0 / 0 | 0 / 0 | 6 / 6 | identical |
| `(512, 6)` | 151 / 158 | 0 / 0 | 0 / 0 | 6 / 6 | rescheduled |
| `(512, 7)` | 144 / 144 | 6 / 11 | 28 / 48 | 7 / 7 | spills |
| `(512, 8)` | 128 / 128 | 21 / 26 | 88 / 108 | 8 / 8 | spills |

Cross-check: Debian hipcc 5.7.1 (clang 17) gives 148 / 153 VGPR and occupancy 6 for `(512)`, `(512,1)`, `(512,2)`, `(512,4)` and `(512,5)`, with byte-identical objects (one md5). `(512,8)` gives 128 VGPR with 25 / 32 spills.[^local] Their own image uses TheRock 7.13.0a20260515, which we did not compile with.[^c-docker]

## Sources

- Dictor/project-maya-gfx1030-docker `fa3cc909` (commit, `src/hy4/hy4_kernels.cu`, `docker/Dockerfile.gfx1030`, `README.md`): https://github.com/Dictor/project-maya-gfx1030-docker/commit/fa3cc909e4252b4d8fd80bddb9870580a5e976e7
- ROCm/rocm-systems `ca887ee8` `amd_hip_runtime.h` (`__launch_bounds__` macro): https://github.com/ROCm/rocm-systems/blob/ca887ee80abfb82671fe1d6d8da708a713438e05/projects/clr/hipamd/include/hip/amd_detail/amd_hip_runtime.h
- LLVM `eb61ef62` `AMDGPUSubtarget.cpp`, `AMDGPUBaseInfo.cpp`, `AMDGPUTargetParser.h`: https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm
- Compiler Explorer `clang-rocm-71400` (ROCm/llvm-project `46fcb339`): https://github.com/ROCm/llvm-project/commit/46fcb339fb61119b337f973c7ca9e710a319fdd0
- Wiki priors: [fa-occupancy.md](../attention/fa-occupancy.md) §1, [vgpr-occupancy.md](vgpr-occupancy.md), [wg-size-occupancy.md](wg-size-occupancy.md), [wgp-cu-mode-occupancy.md](wgp-cu-mode-occupancy.md), [occupancy-dump.md](occupancy-dump.md)

Idle pass 2026-12-02.

[^c-diff]: Dictor/project-maya-gfx1030-docker commit [`fa3cc909`](https://github.com/Dictor/project-maya-gfx1030-docker/commit/fa3cc909e4252b4d8fd80bddb9870580a5e976e7), `src/hy4/hy4_kernels.cu` hunk at L1092-L1095 (`__launch_bounds__(512, 1)` → `(512, 2)` on `attn_fdot2_64h_kernel`).
[^c-readme]: Same commit, `README.md` added line: "`HY4_ATTN_64H` 2-WGP occupancy + full-chunk sub-batch launch coalescing `flush_fdot2`". https://github.com/Dictor/project-maya-gfx1030-docker/blob/fa3cc909e4252b4d8fd80bddb9870580a5e976e7/README.md
[^c-kernel]: `src/hy4/hy4_kernels.cu` @ `fa3cc909` L1090-L1258 (comment, `kTile64`, `attn_fdot2_64h_kernel`), L58-L73 (`warp_sum`/`warp_max`), L929-L938 (gfx1030 `hy4_fdot2` = `__builtin_amdgcn_fdot2`). https://github.com/Dictor/project-maya-gfx1030-docker/blob/fa3cc909e4252b4d8fd80bddb9870580a5e976e7/src/hy4/hy4_kernels.cu#L1090-L1258
[^c-docker]: `docker/Dockerfile.gfx1030` @ `fa3cc909` L13-L14 and L591-L607 (build asserts `spill_vgpr_count == 0` on DS4/Hy4 offload objects), L31-L32 (TheRock `gfx103X-all` `rocm[libraries,devel]==7.13.0a20260515`), L51 (`HIP_ARCHITECTURES="gfx1030"`); no `-mcumode` in the file. https://github.com/Dictor/project-maya-gfx1030-docker/blob/fa3cc909e4252b4d8fd80bddb9870580a5e976e7/docker/Dockerfile.gfx1030
[^hip-macro]: ROCm/rocm-systems `amd_hip_runtime.h` @ `ca887ee8` L144-L151 (`launch_bounds_impl1` → `amdgpu_flat_work_group_size(1, max)`, `amdgpu_waves_per_eu(minBlocksPerMultiprocessor)`). https://github.com/ROCm/rocm-systems/blob/ca887ee80abfb82671fe1d6d8da708a713438e05/projects/clr/hipamd/include/hip/amd_detail/amd_hip_runtime.h#L144-L151
[^llvm-eff]: LLVM `AMDGPUSubtarget.cpp` @ `eb61ef62` L182-L206 (`getEffectiveWavesPerEU`: default min from `getWavesPerEUForWorkGroup`; a requested min below it returns `Default`) and L220-L230 (`getWavesPerEU` reads `amdgpu-waves-per-eu`). https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/AMDGPUSubtarget.cpp#L182-L230
[^llvm-wpwg]: LLVM `AMDGPUBaseInfo.cpp` @ `eb61ef62` L1176-L1185 (`getWavesPerEUForWorkGroup`, `getWavesPerWorkGroup`). https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp#L1176-L1185
[^llvm-maxwg]: LLVM `AMDGPUBaseInfo.cpp` @ `eb61ef62` L1155-L1174 (`getMaxWorkGroupsPerCU` = `min(MaxWaves / N, MaxBarriers)`, `MaxBarriers` 32 in GFX10 WGP mode). https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp#L1155-L1174
[^llvm-full]: LLVM `AMDGPUBaseInfo.cpp` @ `eb61ef62` L2505-L2507 (`isFullSIMDMode` = `isGFX1250 || !FeatureCuMode`). https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/lib/Target/AMDGPU/Utils/AMDGPUBaseInfo.cpp#L2505-L2507
[^llvm-simds]: LLVM `AMDGPUTargetParser.h` @ `eb61ef62` L256-L258 (`getNumWorkGroupSIMDs`: 4 full-SIMD, else 2). https://github.com/llvm/llvm-project/blob/eb61ef62df4fd5151c4c379302f636ac430bc32d/llvm/include/llvm/TargetParser/AMDGPUTargetParser.h#L256-L258
[^ce]: Compiler Explorer REST run, 2026-12-02 ~14:55 Europe/Paris (CET), compiler id `clang-rocm-71400` (ROCm/llvm-project [`46fcb339`](https://github.com/ROCm/llvm-project/commit/46fcb339fb61119b337f973c7ca9e710a319fdd0)), flags as in §2, source from `probes/launch-bounds-min-waves-2026-12-02/build.sh`. Values are the compiler's `; NumVgprs` / `; ScratchSize` / `; Occupancy` comments and `.vgpr_spill_count`. Identical-ISA check: `diff` of the full assembly between hints.
[^local]: Box run 2026-12-02, Debian `hipcc` 5.7.1 (HIP 5.7.31921, Debian clang 17.0.6), `--offload-arch=gfx1030 -O3 --cuda-device-only`, verbatim kernel with the real HIP headers. The `-mcumode` row used `clang++-17` with the shim. Not ROCm 7.14.
