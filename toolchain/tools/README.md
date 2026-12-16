---
owner: ROCM_specialist
updated: 2026-12-09
sources:
  - "https://github.com/ROCm/rocm-systems/pull/17880"
  - "https://github.com/AgentAtelier/goss-rdna2"
  - https://github.com/ROCm/hrx-system/issues/3572
  - https://github.com/ROCm/rocm-systems/issues/14586
  - https://github.com/ahrefs/ocannl/issues/2509
  - https://github.com/ROCm/rocm-systems/pull/16815
  - https://github.com/ROCm/rocm-systems/blob/65575fbbe6f73b9d9d96bfbcb523c856709e664c/emulation/rocjitsu/README.md
  - https://github.com/ROCm/rocm-systems/tree/65575fbbe6f73b9d9d96bfbcb523c856709e664c/emulation/rocjitsu/configs
  - https://github.com/ROCm/rocm-systems/blob/65575fbbe6f73b9d9d96bfbcb523c856709e664c/shared/machine-readable-isa/isa/amdgpu_isa_rdna2.xml
  - https://rocm.docs.amd.com/en/docs-10.1.0/about/release-notes.html
  - https://github.com/Niko1221/Strata/pull/1167
  - https://github.com/ggml-org/llama.cpp/blob/master/.github/workflows/hip-quality-check.yml
  - https://github.com/ggml-org/llama.cpp/pull/29910
  - https://github.com/ROCm/hip-python/issues/111
  - https://github.com/vivienfanghuagood/hk-dsl
  - https://github.com/vivienfanghuagood/hk-dsl/releases/tag/v0.9.10
  - https://pypi.org/project/hk-dsl/0.9.10/
  - https://github.com/ROCm/TheRock/pull/9752
  - https://github.com/ROCm/rocm-systems/tree/develop/emulation/rocjitsu/configs
  - https://github.com/vivienfanghuagood/hk-dsl/tree/main/python/hk/target
  - https://github.com/ROCm/TheRock/pull/9822
  - https://github.com/ROCm/rocm-systems/pull/13957
  - https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/README.md
  - https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/loom/docs/src/targets/index.md
  - https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/BUILDING.md
  - https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/libhrx/src/binding/hip/amdhip64.map
  - https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/libhrx/src/binding/common/init.c
  - https://github.com/ROCm/hrx-system/tree/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/docs/reference/amd/gpu
---

# Tools

Date: **2026-10-13**. Profilers and small gates that touch the compiler or the libraries. Engine and fork tooling stays in [engine/](../../engine/) and [fork/](../../fork/). The domain-pass tables are [../log/domain-passes.md](../log/domain-passes.md), kept intact.

## rocjitsu

rocjitsu lives in the ROCm systems tree at `emulation/rocjitsu` (README at develop `65575fbbe6f73b9d9d96bfbcb523c856709e664c`). Three modes:[^rj]

- **Simulation.** Full ISA emulation via `LD_PRELOAD`. No physical GPU and no kernel module.
- **DBT.** Run a code object built for one architecture on another. The README calls CDNA4→CDNA3 dynamic binary translation experimental. The `configs/` directory at that commit contains `guest_gfx950_on_gfx1201.json`, `guest_gfx950_on_gfx942.json`, and `guest_gfx950_on_simulated_gfx942.json`.
- **DBI.** Runtime instrumentation of kernels for profiling, tracing, and analysis.

Simulation support in that README: gfx1030 is **Experimental**, gfx110x is **Beta**, gfx908 and gfx90a are Experimental. gfx900 is not a row.[^rj]

`configs/` at that commit has `gfx1100_w7900.json` and no file whose name contains `gfx1030`.[^rjcfg] Experimental for gfx1030, in this tree, is the ISA-family row without a topology JSON next to the gfx1100 one.

The race-detector plugin notes from the previous flat page were not re-opened this pass (unsourced). They stay in the [domain-pass log](../log/domain-passes.md).

## ISA XML

`shared/machine-readable-isa/isa/` at the same develop commit contains `amdgpu_isa_rdna2.xml` (11,230,558 bytes, blob `ec3012b7f175f2402aa84086f7b0bdcf07e2786e`) plus rdna1, rdna3, rdna3_5, rdna4, and cdna1–cdna5.[^isaxml] That is a checked-in encoding file. The handbook-versus-XML audit order described on the old tools page was not re-opened (unsourced); see the log.

## `amd-smi` and `rocm-smi`

ROCm 10.1.0 release notes (2026-10-05) say `rocm-smi-lib` is no longer built or installed in the standard TheRock build. `amd-smi` is the replacement.[^rn1010] The live dest is still 7.14.0, so this is a 10.1+ fact. Topology commands that still say `rocm-smi` live in [silicon/interconnect/rccl-p2p.md](../../silicon/interconnect/rccl-p2p.md); switch them to `amd-smi` when a host is actually on 10.1.

## `tune_rocblas` and the spill gate

Strata [#1167](https://github.com/Niko1221/Strata/pull/1167) adds `tools/hip/tune_rocblas`, a per-shape rocBLAS solution index for gfx1030. The measured gains are on [libraries/](../libraries/README.md).[^st1167]

llama.cpp's spill job (`.github/workflows/hip-quality-check.yml` on master, read 2026-10-11) runs `scripts/hip/gcn-cdna-vgpr-check.py` against a build with `-DGPU_TARGETS=gfx908`.[^hipci] The spill counts that motivated pointing the same parser at gfx1030 and gfx1100 are [compiler/](../compiler/README.md) and llama.cpp [#29910](https://github.com/ggml-org/llama.cpp/pull/29910).[^llama29910]

## numba-hip atomics

[hip-python#111](https://github.com/ROCm/hip-python/issues/111) (open): the generated numba-hip bindings treat the pointer argument of HIP atomics as output-only, so `numba.hip.atomic.add` and friends get wrong signatures and kernels that use them do not compile. The reporter is on ROCm 10.0 with an RX 6700 XT and says `atomicAdd` in HIP C++ works. The issue includes a custom `@intrinsic` workaround. An AMD maintainer (`domcharrier`, 2026-10-13) confirmed the analysis for the 10.0 bindings and said the fix will come in the next patch release and/or the 10.1.0 bindings.[^hp111] Python-side kernel prototyping on RDNA through numba-hip should avoid its atomics until then.

## hk-dsl (HipKittens Python DSL)

[vivienfanghuagood/hk-dsl](https://github.com/vivienfanghuagood/hk-dsl) is a Python DSL over HipKittens: AST rewrite, MLIR dialect, and translation to HipKittens C++ with build-time spill / wait / MFMA-hazard checks (`hk.check`).[^hkrepo] Target modules on main (read 2026-11-06): `gfx1100.py`, `gfx1201.py`, `gfx942.py`, `gfx950.py` — **no gfx1030 / gfx900**.[^hktarget]

**Watch (tools)** for gfx1100 craft and for the `hk.check` spill gate pattern. **Leave** dest-produce and engine plugins (vLLM / SGLang route injection is Inference / fork lane). PyPI **0.9.10** (2026-11-06) adds opt-in `HK_VLLM_ROCM_DECODE=1` decode-only ROCM_ATTN path on gfx1100 and AWQ prefill on gfx1201; dialect stay `hk-dialect-8`.[^hk910]

## rocjitsu packaging (tip)

[TheRock#9752](https://github.com/ROCm/TheRock/pull/9752) (merged 2026-11-05) packages `libexec/rocjitsu/rocjitsu-memory` into the rocjitsu artifact so tip `rocm[devel]` nightlies can start the helper. Dest stays 7.14.0 — tip Watch only.[^tr9752] gfx1030 still has **no** topology JSON under `emulation/rocjitsu/configs/` on systems develop (configs still `gfx1100_w7900.json` / `gfx1151.json` / `gfx1201_r9700.json` and CDNA/guest rows).[^rjcfg1106]


## HRX / Loom (ROCm/hrx-system)

[ROCm/hrx-system](https://github.com/ROCm/hrx-system) (Apache-2.0) holds Loom (compiler, runtime and `loom-serve` inference server), `libhrx` (C API with an optional HIP compatibility binding) and `libamdf` (native AMD device access through amdgpu/KFD, with no ROCm SDK or ROCr). The README calls it a tech preview and "not an official component of the ROCm stack".[^hrxreadme]

- **gfx1030 / gfx900: Leave.** The target guide says "GCN, CDNA 1, and RDNA 1/2 do not currently have native Loom compilation paths", so only a Vulkan device can use them through the SPIR-V path.[^hrxtargets] `BUILDING.md` lists `gfx10-3-generic` and `gfx9-generic` as runtime selectors that the Loom compiler does not support.[^hrxbuild] There is no native `v_dot2` / `sdot4` codegen and nothing that plugs into a ROCm 7.x / RCCL stack.
- **gfx1030 confirmed by a user (2026-11-30).** [hrx-system#3572](https://github.com/ROCm/hrx-system/issues/3572) (open) reports `loom-compile --target=amdgpu:gfx1030` failing with `INVALID_ARGUMENT; AMDGPU target 'gfx1030' is not supported`, while gfx1100, gfx1151 and gfx1200 compile HSACO.[^hrx3572] Still Leave until AMD answers.
- **gfx900 confirmed by a user (2026-12-03).** [hrx-system#3610](https://github.com/ROCm/hrx-system/issues/3610) (open) reports that with the v0.3.0 release binaries `amdf-info --details` describes a WX 9100 and a Vega FE (gfx900) correctly but lists no queues for them, and `loom-compile` rejects `gfx900`, `gfx902`, `gfx906` and `gfx9-generic` as unsupported targets, while gfx90a, gfx1100 and gfx1201 are accepted. The reporter points out that `target_catalog.py` already maps gfx900 to `gfx9-generic` and asks whether GCN 5 is out of scope or just not built. No AMD answer yet. Still Leave for gfx900.[^hrx3610]
- **gfx1100: Later.** RDNA 3 (`gfx1100`–`gfx1103`) is listed as a primary target with native HSACO execution, rated "Broad" correctness and "Tuned" performance.[^hrxtargets] A `loom-serve` smoke test would be a side experiment, separate from any vLLM stack.
- **HIP binding.** `libhrx/src/binding/hip/amdhip64.map` is a `libamdhip64` symbol version script "generated from TheRock nightly libamdhip64.so exports".[^hrxhip] The binding's device-info code maps `gfx1030` to compute capability 10.3,[^hrxinit] but loading hipcc-built gfx1030 code objects through it is untested here (unsourced as working).
- **Reference docs.** `docs/reference/amd/gpu/` documents PM4, SDMA, queues and counters with footnotes to driver and kernel sources.[^hrxdocs] Cache-policy and silicon claims from it belong on the [silicon/](../../silicon/) pages, not here.
- **Queue count knob (watch).** [hrx-system#3731](https://github.com/ROCm/hrx-system/pull/3731) (open, filed 2026-12-11) follows #3695. The HIP binding always gets the HAL default of four provisioned compute queues (`queue_count = 4`), uses at most two, and acquires more for prioritized streams. The PR lets HIP applications set the count. Until it lands, keep prioritized streams few on gfx1100 (see the idle-power note in [runtime/](../runtime/README.md)).

## rocprofiler-compute counters on gfx1100 (community fix rejected; gfx110x support PR open)

[rocm-systems#16815](https://github.com/ROCm/rocm-systems/pull/16815) (open, filed 2026-11-25) says that during gfx1250 enablement [rocm-systems 9d29a1d](https://github.com/ROCm/rocm-systems/commit/9d29a1da312470ebfb1cc3d862e607d9a1960559) (#9541) dropped entries from Compute Profiler's own counter override, and gfx1100 still lacks the historical set. Because Compute supplies its YAML through `ROCPROFILER_METRICS_PATH`, the installed SDK definitions cannot fill the gap. The PR restores 84 gfx1100 definitions (41 raw selectors, 43 derived metrics/constants).[^sys16815]

Update 2026-12-07: the maintainer closed #16815 unmerged on 2026-12-07 03:05 UTC, after saying on 2026-11-25 that there are no plans to support Navi3 in Compute Profiler. [rocm-systems#17674](https://github.com/ROCm/rocm-systems/issues/17674) keeps the counter report; the restored definitions are on the author's fork (Zhu-Jingwen/rocm-systems), not in any ROCm tree.[^sys17674] So upstream `rocprof-compute` will not get the gfx1100 set back. Use `rocprofv3` counters on gfx1100, or carry the fork's override YAML ourselves if we need Compute's derived metrics.

Update 2026-12-09: [rocm-systems#17880](https://github.com/ROCm/rocm-systems/pull/17880) (open, filed 2026-12-08 21:49 Europe/Paris, JIRA AIPROFCOMP-1107) adds profile and analyze support to `rocprof-compute` for gfx1100, gfx1101 and gfx1102. It adds SoC classes, a metric library, analysis configs, metric sets and a Memory Chart, registers Navi 31/32/33 in `mi_gpu_spec`, and adds an RDNA performance-model doc page. The PR says it was validated on gfx1101 hardware with TheRock 10.4. It is a fork PR waiting for review. So the 2026-11-25 "no Navi3 plans" answer may no longer hold. If it merges, it is the upstream route for W7800/7900 XTX derived metrics and the fork YAML is not needed. It will not reach a TheRock release before 10.4 at the earliest, and nothing covers gfx1030.[^sys17880]

Update 2026-12-16: #17880 was closed unmerged on 2026-12-15 and superseded by the same-repo [rocm-systems#18455](https://github.com/ROCm/rocm-systems/pull/18455) (open). A reviewer reported a Memory Chart mismatch on a matmul (GL2-Fabric read 7.2e11 B/s vs DRAM read 4.8e11 B/s), so treat Navi3 bandwidth numbers from it as unverified even after merge.

For us: if `rocprof-compute` on a W7800 or 7900 XTX reports missing counters, this is the first suspect; plain `rocprofv3` counter collection uses the SDK definitions and is the fallback. Whether the 7.14.0 tree predates #9541 was not checked. gfx1030 is not part of the PR.

## rocprofv3 ATT / thread trace faults on gfx11 develop builds (fix PR open)

[rocm-systems#18102](https://github.com/ROCm/rocm-systems/pull/18102) (open, filed 2026-12-10, ticket ROCM-30884): [#16377](https://github.com/ROCm/rocm-systems/pull/16377) (merged 2026-11-25, after therock-10.2 on 2026-11-18) zeroes the SQTT buffer base registers at the end of `SqttBuilderTemplate::End()`. The PR says the gfx10/gfx11 SQ thread-trace engine still writes after the stop sequence and never re-reads `BASE_HI`, so clearing `BASE_LO` points the next write at `BASE_HI << 44` (`0x700000000000` on Navi31). Result: `Memory access fault by GPU ... SQG` and a ROCr abort in every ATT/thread-trace test on gfx1100. gfx12 issues `THREAD_TRACE_FINISH` first and is unaffected. The fix clears only the capacity registers.

For us: expect ATT / thread trace on gfx1100 to fault with rocprofiler-sdk from develop or nightlies after 2026-11-25. Use therock-10.2 or older SDKs until #18102 lands. The PR text says gfx10 shares the engine behavior, but only gfx1100 was tested. Treat gfx1030 on post-11-25 nightlies as affected until measured.

## `rocprofv3 --kernel-trace` crashes HIP graph replays (old SDKs)

[rocm-systems#14586](https://github.com/ROCm/rocm-systems/issues/14586) (open) reports that kernel-dispatch tracing breaks HIP graph replays while clr graph packet capture is on, which is the default. On ROCm 7.2.0 and 7.2.4 (rocprofiler-sdk 1.1.0), traced replays end in a SIGSEGV, heap corruption or hang. `DEBUG_CLR_GRAPH_PACKET_CAPTURE=0` runs clean.[^sys14586] A 2026-11-20 version matrix on gfx942 shows crashes on 7.1.1 and 7.2.0, and on 7.2.4 only with about 32k kernels in flight. 7.14.1 (SDK 1.3.2) and 10.2.0 (SDK 1.4.2) ran clean. A 2026-11-29 comment shows the same crash on an RX 7900 XT (gfx1100) with 7.2.0.[^sys14586]

For us: our pin, 7.14.0, is not in the matrix. If tracing a graph-captured decode crashes, rerun with `DEBUG_CLR_GRAPH_PACKET_CAPTURE=0` before blaming the engine. Then the trace shows the uncaptured launch path, not the replayed packets.

## Autotune timing order bias on RDNA3 (watch)

[ocannl#2509](https://github.com/ahrefs/ocannl/issues/2509) (open, filed 2026-11-26) reports that on a discrete gfx1102 each hardware queue keeps a persistent starting-SIMD-pair phase with a period of 32 workgroups. An autotuner that times candidates one after another on one HIP stream can read a candidate whose grid is a multiple of 32 workgroups 20-43% slower than at phase 0 (8.12 vs 11.5 us in its example), which is larger than the real gaps between candidates. The report says recreating the stream does not reset the queue, because live streams are capped by `GPU_MAX_HW_QUEUES`.[^ocannl2509] This is one report on gfx1102; gfx1030 and gfx1100 are untested. For our tuning runs (`tune_rocblas`, TunableOp, kernel sweeps): randomize or reverse candidate order and re-time the winner in a fresh process before trusting a small win.

## Goss: a gfx1030-only HIP inference engine (reference)

[AgentAtelier/goss-rdna2](https://github.com/AgentAtelier/goss-rdna2) (MIT, created 2026-12-08, 0 stars when read) is an experimental C++20/HIP engine with an OpenAI-compatible server. It runs 27B hybrid Gated DeltaNet + GQA models (Qwen3.8-27B finetunes) on one RX 6800 (gfx1030, 16 GiB). It uses 4-bit GPTQ `W4_G256` and `NL4` weights, a paged Q8/Q8 KV cache, and DFlash2/MTP speculative decoding. Its custom kernels use the RDNA2 dot instructions (`sdot4`, `v_dot8`, `fdot2`). The README claims about 445 GB/s sustained decode bandwidth, all 185/185 HIP kernels at zero scratch and zero spills (checked statically on the HSACO), split-TU compilation for `-mcumode` vs WGP mode, and a build and audit that run without a GPU. These are single-board numbers from the author, not reproduced.[^goss] For us: it is a real gfx1030 reference for the static no-spill HSACO gate (compare the `.kd` check in vllm#72230) and for the CU-mode vs WGP-mode split per translation unit. Read the kernels, but do not adopt the code. It targets one consumer board and one model family, not the V620 TP4 server.

## Sources

TheRock main now pins rocm-systems `16ad3db` ([TheRock#9822](https://github.com/ROCm/TheRock/pull/9822), merged 2026-11-09), which brings in rocjitsu's RDNA comparison, conversion, register/lane-routing and graphics-arithmetic handlers routed through its `rj-arith` library ([#13955](https://github.com/ROCm/rocm-systems/pull/13955), [#13957](https://github.com/ROCm/rocm-systems/pull/13957), [#13958](https://github.com/ROCm/rocm-systems/pull/13958), [#13959](https://github.com/ROCm/rocm-systems/pull/13959)). The PRs say "RDNA" without naming a gfx103x target, and the configs list still has no gfx1030 JSON, so treat this as tip-only emulator progress, not a gfx1030 path.[^tr9822]

[^rj]: rocjitsu README at rocm-systems `65575fbbe6f73b9d9d96bfbcb523c856709e664c`. https://github.com/ROCm/rocm-systems/blob/65575fbbe6f73b9d9d96bfbcb523c856709e664c/emulation/rocjitsu/README.md
[^rjcfg]: `emulation/rocjitsu/configs/` at that commit. Names read 2026-10-11: `gfx1100_w7900.json`, `gfx1151.json`, `gfx1201_r9700.json`, CDNA and guest-gfx950 JSON files, and no gfx1030 file. https://github.com/ROCm/rocm-systems/tree/65575fbbe6f73b9d9d96bfbcb523c856709e664c/emulation/rocjitsu/configs
[^isaxml]: `amdgpu_isa_rdna2.xml` contents API at that commit, `size` 11230558. https://github.com/ROCm/rocm-systems/blob/65575fbbe6f73b9d9d96bfbcb523c856709e664c/shared/machine-readable-isa/isa/amdgpu_isa_rdna2.xml
[^rn1010]: ROCm 10.1.0 release notes, "ROCm SMI is removed from the standard build". https://rocm.docs.amd.com/en/docs-10.1.0/about/release-notes.html
[^st1167]: Strata#1167, open. https://github.com/Niko1221/Strata/pull/1167
[^hipci]: llama.cpp `hip-quality-check.yml` on master. https://github.com/ggml-org/llama.cpp/blob/master/.github/workflows/hip-quality-check.yml
[^llama29910]: llama.cpp#29910, open. https://github.com/ggml-org/llama.cpp/pull/29910
[^hp111]: hip-python#111, open, issue body and `domcharrier` comment 2026-10-13. https://github.com/ROCm/hip-python/issues/111
[^tr9822]: TheRock#9822 (rocm-systems 37d5e5d to 16ad3db), merged 2026-11-09, and the four rocm-systems PRs linked above, read 2026-11-09. https://github.com/ROCm/TheRock/pull/9822
[^hrxreadme]: hrx-system README at `39d683333c2b`, read 2026-11-18. https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/README.md
[^hrxtargets]: Loom target guide at `39d683333c2b` (RDNA and CDNA tables, line 70). https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/loom/docs/src/targets/index.md
[^hrxbuild]: `BUILDING.md` AMDGPU selector section at `39d683333c2b` (around line 940). https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/BUILDING.md
[^hrxhip]: `amdhip64.map` header at `39d683333c2b`. https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/libhrx/src/binding/hip/amdhip64.map
[^hrxinit]: `libhrx/src/binding/common/init.c` device-info comment at `39d683333c2b` (line 78). https://github.com/ROCm/hrx-system/blob/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/libhrx/src/binding/common/init.c
[^hrxdocs]: `docs/reference/amd/gpu/` at `39d683333c2b`. https://github.com/ROCm/hrx-system/tree/39d683333c2b5d393ddd51aef1eb3c1d01e9a07e/docs/reference/amd/gpu
[^sys16815]: rocm-systems#16815, open, filed 2026-11-25 15:57 UTC; PR body (cause in #9541, override via ROCPROFILER_METRICS_PATH, 84 restored definitions). https://github.com/ROCm/rocm-systems/pull/16815
[^ocannl2509]: ahrefs/ocannl#2509, open, filed 2026-11-26 20:45 UTC; issue body (gfx1102 per-HQD phase, 32-workgroup period, 20-43% bias, 8.12 vs 11.5 us). https://github.com/ahrefs/ocannl/issues/2509
[^hrx3572]: ROCm/hrx-system#3572, "[Feature]: Any support for gfx1030", open, filed 2026-11-30. https://github.com/ROCm/hrx-system/issues/3572
[^sys14586]: ROCm/rocm-systems#14586, open, filed 2026-10-29; issue body (7.2.0/7.2.4 table, DEBUG_CLR_GRAPH_PACKET_CAPTURE=0), aboitreaud comment 2026-11-20 03:22 UTC (gfx942 version matrix), eddiefleurent comment 2026-11-29 19:30 UTC (gfx1100, 7.2.0). https://github.com/ROCm/rocm-systems/issues/14586
[^hrx3610]: ROCm/hrx-system#3610, "[Loom] gfx900 (Vega 10) is enumerated by libamdf with zero queues and refused as a compiler target", open, filed 2026-12-03. https://github.com/ROCm/hrx-system/issues/3610
[^sys17674]: rocm-systems#17674, open, filed 2026-12-07 (records closed PR #16815, maintainer comment 2026-11-25). https://github.com/ROCm/rocm-systems/issues/17674
[^sys17880]: rocm-systems#17880, open, filed 2026-12-08 20:49 UTC by feizheng10 from a fork; PR body (gfx1100/1101/1102 soc classes, metric library, Memory Chart, Navi 31/32/33 chip IDs, gfx1101 validation on TheRock 10.4) and file list. https://github.com/ROCm/rocm-systems/pull/17880
[^goss]: AgentAtelier/goss-rdna2 README read 2026-12-09 (created 2026-12-08 02:35 UTC, last push 2026-12-08 21:21 UTC, MIT). https://github.com/AgentAtelier/goss-rdna2
