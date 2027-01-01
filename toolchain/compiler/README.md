---
owner: ROCM_specialist
updated: 2027-01-01
sources:
  - "https://github.com/llvm/llvm-project/issues/257823"
  - "https://github.com/ROCm/rocm-libraries/issues/18661"
  - "https://github.com/ggml-org/llama.cpp/issues/34186"
  - "https://github.com/ggml-org/llama.cpp/issues/34167"
  - "https://github.com/ROCm/TheRock/issues/10537"
  - "https://github.com/llvm/llvm-project/issues/248118"
  - "https://github.com/iree-org/iree/issues/25375"
  - https://github.com/ROCm/llvm-project/issues/5318
  - https://github.com/llvm/llvm-project/pull/220348
  - https://github.com/triton-lang/triton/pull/12042
  - https://github.com/vladmandic/sdnext/issues/5232
  - https://download.pytorch.org/whl/rocm7.14/triton-rocm/
  - https://github.com/triton-lang/triton-windows/pull/58
  - https://github.com/opengfx1030/vllm-rdna-docker/blob/7f4cf93a9fea5cc1291b6bf02f299f3ae41d746d/docker-bake.hcl
  - https://github.com/mw00/project-maya/issues/1281
  - https://github.com/ROCm/TheRock/issues/10295
  - https://github.com/ROCm/TheRock/issues/10272
  - https://github.com/ROCm/TheRock/issues/9564
  - https://github.com/pantheongpu/pantheonsim/issues/728
  - https://github.com/pantheongpu/pantheonsim/issues/722
  - https://github.com/ROCm/rocm-systems/issues/16468
  - https://github.com/ROCm/TheRock/issues/9865
  - https://rocm.docs.amd.com/projects/llvm-project/en/docs-7.14.0/reference/rocmcc.html
  - https://rocm.docs.amd.com/projects/HIP/en/docs-7.14.0/how-to/hip_cpp_language_extensions.html
  - https://clang.llvm.org/docs/AttributeReference.html#amdgpu-waves-per-eu
  - https://github.com/Niko1221/Strata/issues/1180
  - https://github.com/ROCm/rocm-systems/pull/11618
  - https://github.com/bitsandbytes-foundation/bitsandbytes/pull/2089
  - https://github.com/ggml-org/llama.cpp/pull/29910
  - https://github.com/ggml-org/llama.cpp/blob/master/.github/workflows/hip-quality-check.yml
  - https://github.com/ggml-org/llama.cpp/pull/29927
  - https://github.com/ROCm/rocm-systems/blob/65575fbbe6f73b9d9d96bfbcb523c856709e664c/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h
  - https://github.com/ROCm/TheRock/issues/7751
  - https://github.com/ROCm/TheRock/issues/7909
  - https://github.com/ROCm/rocm-systems/pull/10701
  - https://github.com/ROCm/rocm-libraries/issues/12473
  - https://github.com/ROCm/rocm-libraries/pull/12638
  - https://github.com/llvm/llvm-project/pull/232066
  - https://github.com/pytorch/pytorch/pull/198208
  - https://github.com/triton-lang/triton/pull/10906
  - https://github.com/ROCm/TheRock/issues/9294
  - https://github.com/ROCm/rocm-examples/issues/566
  - https://github.com/ROCm/llvm-project/issues/5478
  - https://github.com/ROCm/TheRock/pull/8585
  - https://github.com/ROCm/llvm-project/issues/4513
  - https://github.com/llvm/llvm-project/pull/232317
  - https://github.com/triton-lang/triton/issues/12469
---

# Compiler

Date: **2026-10-13**. Audience: someone compiling HIP for **gfx1030** (live dest), with later **gfx1100** and **gfx900** translation units.

What DPP, `ds_bpermute`, and `amdgpu_waves_per_eu` do on the gfx1030 ISA is in [silicon/occupancy/dpp-crosslane-occupancy.md](../../silicon/occupancy/dpp-crosslane-occupancy.md), [silicon/occupancy/vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md), and [silicon/hip-craft/hip-craft.md](../../silicon/hip-craft/hip-craft.md). This page keeps flags and compiler-version bugs. The nightly SHA log is [../log/compiler-scans.md](../log/compiler-scans.md).

## Flags

ROCm 7.14.0 ships two HIP compiler interfaces, `hipcc` and `amdclang++`. Both use LLVM with the AMDGPU backend. `hipcc` links the HIP runtime for you. `amdclang++` needs `--hip-link` (or `-lamdhip64`). When no GPU is named, `hipcc` targets the GPUs it finds on the machine; `amdclang++` defaults to gfx803.[^rocmcc]

`--offload-arch=<target>` is the HIP offload target id. The 7.14.0 compiler reference says it may be passed more than once, and the same page's multi-image section shows one compiled image per `--offload-arch` inside one binary (`--offload-arch=gfx906` together with `--offload-arch=gfx908` is the documented shape).[^rocmcc] The live project line stays:

```text
hipcc --offload-arch=gfx1030 -O3
```

Pass `gfx1100` as its own `--offload-arch` when that translation unit is in the bundle. RCCL's device-compile parser rejects the generic ids `gfx10-3-generic` and `gfx11-generic` (it divides the digits after `gfx` and then misses the SGPR-limit table).[^rccl10701] Use the specific ids.

**hipcc is on its way out.** An AMD engineer opened rocm-examples#566 on 2026-10-30 saying ROCm is "migrating away from `hipcc` and `hipconfig` across the ROCm organization": projects should call `amdclang++` directly and use CMake's HIP language support in place of `hipconfig`.[^hipccmig] The issue lists what a straight swap loses. `HIPCC_COMPILE_FLAGS_APPEND` is read only by hipcc, so with `amdclang++` an `--offload-arch` passed that way is silently dropped and the build falls back to the default target. The issue also calls `hipcc --genco` a hipcc-only option. hipcc's machine auto-detection becomes `--offload-arch=native`. The issue's replacement line is `amdclang++ --hip-path=${ROCM_PATH} --hip-device-lib-path=${ROCM_PATH}/lib/llvm/amdgcn/bitcode -x hip --offload-arch=gfx1100 ...`, and `hipcc --hipcc-verbose=7 <args>` prints the clang command hipcc builds today.[^hipccmig] For our builds: keep the `hipcc` line above while ROCm ships it, but write new build files so `--offload-arch=gfx1030` (and `gfx1100` / `gfx900` where needed) is passed explicitly on the compile line, never only through `HIPCC_COMPILE_FLAGS_APPEND` or auto-detection. As of 2026-11-04 we found no ROCm release note that removes hipcc; the issue is the only source here.

```mermaid
flowchart LR
  hipcc["hipcc"]
  clang["clang, LLVM AMDGPU"]
  co1030["image for gfx1030"]
  co1100["image for gfx1100"]
  bundle["one binary, one image per --offload-arch"]
  hipcc --> clang
  clang -->|"--offload-arch=gfx1030"| co1030
  clang -->|"--offload-arch=gfx1100"| co1100
  co1030 --> bundle
  co1100 --> bundle
```

On RDNA, rocmcc documents `-mwavefrontsize64` / `-mno-wavefrontsize64` and `-mcumode` (CU mode versus WGP mode).[^rocmcc] HIP's language extensions say AMD devices return `warpSize` 64 on gfx9 and 32 on gfx10 and above, and that HIP does not support `warpSize` of 64 on gfx10 and above. The same page says the `mwavefrontsize64` compiler option is not supported by the HIP runtime.[^hipwarp] What WGP versus CU mode does to LDS and the SIMD map is [silicon/hip-craft/hip-craft.md](../../silicon/hip-craft/hip-craft.md). Do not add `-mwavefrontsize64` or `-mcumode` on the live gfx1030 line.

`-Rpass-analysis=kernel-resource-usage` is how the spill notes below were read. `--save-temps` keeps the assembly.

## Gotcha — `amdgpu_waves_per_eu` can miscompile on clang 22

Clang documents `__attribute__((amdgpu_waves_per_eu(min[, max])))` as an optimization hint. The backend may limit SGPRs, VGPRs, and group or private memory so that at least `min` and at most `max` waves fit on an execution unit. It warns when it cannot meet the request. Passing `0, 0` means no extra limit.[^clangwpe] The gfx1030 reading of "EU" (one SIMD32) and the VGPR ladder are [silicon/occupancy/vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md). This page only records where that hint produced wrong answers.

Strata [#1180](https://github.com/Niko1221/Strata/issues/1180) (open; the occupancy cap is switched off in engine 0.1.40.2 when `__clang_major__ >= 22`): a gfx11 WMMA MoE prefill kernel built with `amdgpu_waves_per_eu(8)` returned wrong results on **gfx1100** with ROCm 7.10 / AMD clang 22. Relative RMS against the kernel's own int8-rounded model was 6.544e-02. With the barrier present, the cap at 8 failed 0/20 runs and the cap at 1 passed 20/20.[^strata1180] The same issue also had a missing `__syncthreads()` after a double-buffered LDS write, which failed about 45% of runs on that machine; the two defects are independent in the report.[^strata1180]

On gfx1151 with ROCm 7.14.1 / `AMD clang version 23.0.0git`, a follow-up measured the cap at 8 and the cap at 1 on engine 0.1.40.2. Both passed `hip_prefill_fused_iq` with the same worst error against the FP64 reference (2.942e-02) and zero failures. Fused kernel time per layer at 8192 tokens dropped with the cap at 8: IQ2_S/Q2_0 41.92 → 40.21 ms (−4.1%), IQ2_XXS/Q2_0 38.29 → 32.44 ms (−15.3%), IQ3_S/IQ4_NL 40.48 → 34.99 ms (−13.6%), IQ3_XXS/IQ4_NL 39.88 → 33.63 ms (−15.7%).[^strata1180c] So the cap is a per-compiler, per-arch result. Clang 22 on gfx1100 computed wrong values; clang 23 on gfx1151 computed the same parity result faster. Gate any cap on a parity run and on `-Rpass-analysis=kernel-resource-usage` for the compiler you actually ship. A `__clang_major__` cutoff is how 0.1.40.2 turned the fast path off on clang 23 as well.[^strata1180c]

No repro on the 7.14.0 dest is written here. No pin change.

## Gotcha — `__shfl_xor` keeps a bounds check

CLR `__shfl_xor` has a lane bounds check that should fold away when `width == warpSize`. [rocm-systems#11618](https://github.com/ROCm/rocm-systems/pull/11618) (closed 2026-10-14 without merge) said LLVM cannot prove `__lane_id() < warpSize`, so the check survives as `v_cndmask`. The PR masks the lane id with `warpSize - 1`. On a wave32 butterfly (`k32.hip`, five steps) compiled with ROCm 10.0 / LLVM 23, gfx1030 and gfx1100 each go from 32 `v_*` and 5 `v_cndmask` to 11 `v_*` and 0 `v_cndmask`. gfx90a (`k64.hip`) goes from 40 / 6 to 17 / 0. With `width = 8` the `v_cndmask` count is unchanged.[^shfl11618] What a shuffle costs in pipes and waitcnt on gfx1030 is [silicon/occupancy/dpp-crosslane-occupancy.md](../../silicon/occupancy/dpp-crosslane-occupancy.md).

#11618 was closed as superseded by a compiler fix: upstream [llvm-project#232066](https://github.com/llvm/llvm-project/pull/232066) (merged 2026-10-14, `c9355b8eb0e2`) tightens the InstCombine range of `mbcnt` so `__lane_id()` is known to be in `[0, 64)`, which folds the `__shfl_xor` bounds check when width is the wave size.[^shfl11618][^llvm232066] Whether ROCm's `amd-staging` LLVM or any TheRock pin carries it was not checked this pass. Until a pin we build has it, `--save-temps` and a search for `v_cndmask` in a full-wave reduction is the check. No pin change.

## Gotcha — cross-workgroup flags in WGP mode

[pytorch#198208](https://github.com/pytorch/pytorch/pull/198208) described a race that made `torch.compile` silently return wrong 64-bit split-scan results (`cumsum` on `int64`, `float64`, and promoted `int32`/`bool`) on RDNA: reproduced on gfx1151, gfx1200 and gfx1101, not on CDNA or NVIDIA. The decoupled look-back publishes a block's payload with a plain store plus a release flag, and the reader does an acquire on the flag and then a plain load. Triton runs the atomic on one lane, so the acquire's `buffer_gl0_inv` executes inside a one-lane exec-masked region, while every wave loads the payload. In WGP mode a workgroup of more than two waves spans both CUs of a WGP, which have separate L0 caches, so waves on the CU that never ran the invalidate read a stale line.[^pt198208] The PR was closed on 2026-10-14 because the problem was already fixed by [triton#10906](https://github.com/triton-lang/triton/pull/10906) (merged 2026-07-31), which PyTorch main has with Triton 3.9.[^pt198208] triton#10906 itself restricts an AMD barrier lowering to CDNA because it caused this numeric drift on RDNA3 and RDNA4.[^tri10906]

The PR's reports are gfx11 and gfx12. The WGP layout it relies on (two CUs, separate L0) is the same on gfx1030, which also runs WGP mode by default ([runtime/](../runtime/README.md)); see [silicon/occupancy/l0-gl1-occupancy.md](../../silicon/occupancy/l0-gl1-occupancy.md). For our HIP kernels that pass data between workgroups through flags (split-K reductions, look-back scans, persistent queues): make sure every wave that reads the payload is ordered after an acquire that invalidates its own CU's L0, not just the lane that polled the flag. On Triton, use 3.9 or later before trusting split-scan results on RDNA.

## Gotcha — pass DPP operands as bits

`__builtin_amdgcn_mov_dpp` is integer-typed. bitsandbytes [#2089](https://github.com/bitsandbytes-foundation/bitsandbytes/pull/2089) (open) reports that passing a `float` through it on ROCm 6.4.4 / clang 19 emitted numeric float↔int conversions. On RX 7900 GRE / gfx1100 the `Linear4bit` warp reduction had relative L1 error 0.125295 before the patch and 0.002051 after wrapping the value in `__float_as_uint` / `__uint_as_float`. A patched ROCm 10 / clang 23 build passed the same three tests.[^bnb2089] The bit pattern DPP moves, and which DPP controls exist on gfx1030, are [silicon/occupancy/dpp-crosslane-occupancy.md](../../silicon/occupancy/dpp-crosslane-occupancy.md). Keep the bitcast so the result does not depend on the compiler's implicit conversion. No pin change.

## Gotcha — full unroll can spill VGPRs on RDNA

llama.cpp [#29910](https://github.com/ggml-org/llama.cpp/pull/29910) (open) reports Q2_K MMQ spills from a full `#pragma unroll` plus a staged temporary. The PR's table: gfx1030 DP4A 836 → 0 spills, gfx1100 MMA 1387 → 0, after gentler unroll. gfx906 pp2048 at ubatch 512 went from 204.92 t/s to 571.23 t/s in that table.[^llama29910] Unroll factor is a register-pressure knob. Sweep it and read `VGPRs Spill` / `ScratchSize` from `-Rpass-analysis=kernel-resource-usage` per arch.

The spill job in llama.cpp's `hip-quality-check.yml` on master (read 2026-10-11) rebuilds with `-DGPU_TARGETS=gfx908` and runs `scripts/hip/gcn-cdna-vgpr-check.py`. A separate `-Werror` build uses gfx942. The spill gate's GPU target in that job is gfx908.[^hipci] RDNA spills are outside that job. The script parses the remarks log, so a fork can point the same check at `gfx1030`, `gfx1100`, and `gfx900`. No pin change.

## Gotcha — `__byte_perm` is a byte-index loop

At rocm-systems `65575fbbe6f73b9d9d96bfbcb523c856709e664c`, HIP `__byte_perm` in `amd_device_functions.h` stores `x` and `y` into an 8-byte array and indexes it four times from nibbles of the selector (`c[i] & 0x07` and `(c[i] & 0x70) >> 4`).[^byteperm] It is not one `v_perm_b32`.

llama.cpp [#29927](https://github.com/ggml-org/llama.cpp/pull/29927) (open) replaces `__byte_perm` with `__builtin_amdgcn_perm` on the Q1_0 unpack path. On Instinct MI50 (gfx906) the PR reports tg128 66.99 → 128.96 t/s.[^llama29927] How the builtin's selector bytes differ from HIP's nibble index was not re-opened this pass (unsourced). Check the ISA with `--save-temps` before treating the two as the same operation. No pin change.

## Gotcha — a dynamic stack gets 1 KB per thread

[rocm-libraries#12473](https://github.com/ROCm/rocm-libraries/issues/12473) (closed 2026-10-12 by the docs-only PR [#12638](https://github.com/ROCm/rocm-libraries/pull/12638)): hipThreads calls user code through a function pointer, so the compiler cannot size the callee's frame and marks the kernel `.uses_dynamic_stack: true`. The runtime then gives each thread only `hipLimitStackSize`, 1024 bytes by default. Overflow gave no diagnostic: either `HSA_STATUS_ERROR_EXCEPTION` or silent corruption of a neighbouring wave's scratch and an intermittent hang. In the same report, an ordinary kernel with a 4096-byte local compiled to `.private_segment_fixed_size: 4112` and `.uses_dynamic_stack: false` and ran fine under the same 1 KB limit. The field report was on MI350 (gfx950), ROCm 10.1 RC1.[^ht12473][^ht12638]

For our forks: if a kernel calls through a function pointer, read `.uses_dynamic_stack` in its code-object metadata (the dump in [silicon/occupancy/occupancy-dump.md](../../silicon/occupancy/occupancy-dump.md) shows it). If it is true, make the call direct or raise `hipLimitStackSize` to a size you have worked out. This page has no gfx1030 repro.

## Gotcha — `-g` can change the generated code

[TheRock#9294](https://github.com/ROCm/TheRock/issues/9294) (open) reports a gfx1100 kernel (W7900, ROCm 7.1.1, AMD clang 20) that hits `HIP error 700` (illegal memory access) when built with `-g` at `-O1`, `-O2` or `-O3`, and runs correctly from the same source without `-g`.[^tr9294] An AMD LLVM developer replied that `-g` currently does change codegen, that internal bugs track it, and named spilling `exec` to describe its unwinding as one cause.[^tr9294] For our forks: do correctness parity and performance runs on the same flags you ship, and treat a crash that only appears with `-g` as a possible compiler difference before you blame the kernel. This page has no gfx1030 repro.

## Gotcha — `llvm-mc` misprints the K of `v_fmamk` / `v_fmaak`

[llvm-project#237158](https://github.com/llvm/llvm-project/issues/237158) (open): the AMDGPU disassembler decodes the 32-bit K constant that follows `v_fmamk_*` / `v_fmaak_*` as if it were a 9-bit source-operand code. K = `0xff` crashes it in the `_f16` forms; K = `0x80` to `0xf8` prints an inline constant's value instead of K, so the printed text reassembles to a different word. The reporter saw it with LLVM 22.1.8 on gfx1151, gfx1100, gfx1200 and, for the f32 forms, gfx1030; a commenter reproduced it on LLVM main. The assembler encodes correctly.[^llvm237158] For ISA reviews: when a disassembled `v_fmamk`/`v_fmaak` shows a small K, check the raw dword before trusting it, and do not round-trip disassembly back through the assembler.

## Gotcha — `mulhs` on 24-bit types returns the wrong bits

[llvm-project#237718](https://github.com/llvm/llvm-project/issues/237718) (open, filed 2026-11-01) reports that the AMDGPU `performMulhsCombine` has no width check, so a signed high multiply on a non-i32 type (for example `_BitInt(24)`, also i7/i8/i16/i64 of sign-extended 24-bit values) lowers to `v_mul_hi_i32_i24`, which returns bits 32..47 of the product instead of bits N..2N-1. The reporter's `h24(2^22, 2^22)` returns 4096 instead of 1048576 on `-mcpu=gfx900` trunk and lists every target with 24-bit multiplies, including gfx1100.[^llvm237718] The report scopes the bug to `mulhs` of types other than i32. Avoid `_BitInt` high-multiply idioms in our kernels until a fix lands.

## Gotcha — the first kernel launch reseeds `rand()`

[TheRock#9865](https://github.com/ROCm/TheRock/issues/9865) (open, filed 2026-11-10) reports that with the TheRock pip SDK on Linux (HIP 7.16.26385, gfx1100) the first kernel launch in a process calls `srand()` with a random seed, so an app that seeded `rand()` for reproducible runs gets a different stream every run. The backtrace in the report goes `hipLaunchKernel` → `amd_comgr_do_action` → `llvm::sys::fs::createUniqueDirectory` → `llvm::sys::Process::GetRandomNumber()` → glibc `srandom`; the SDK's `libLLVM.so.24.0git` imports `srand` and not `arc4random`, which the reporter attributes to building against a glibc older than 2.36. Ubuntu 24.04's distro comgr (`libLLVM-17.so.1`) imports `arc4random` and is not affected.[^tr9865] The issue names only gfx1100, but the path is comgr on the host, so it should not depend on the GPU target (inferred, not measured on gfx1030). For our test harnesses: seed `rand()` after the first kernel launch, or use a C++ `<random>` engine you own, until the SDK's LLVM stops using `srand`.

## Gotcha — ROCm 7.1 `__half2float` returns the negated value (SDWA peephole)

[ROCm/llvm-project#5478](https://github.com/ROCm/llvm-project/issues/5478) (open, filed 2026-11-17, no replies yet) reports that the ROCm 7.1 compiler (AMD clang 20.0.0git, roc-7.1.0 25425) miscompiles an fp16 → fp32 cast in a grid-stride loop at `-O2` and `-O3`: `__half2float(0x3C00)` returns -1.0 instead of 1.0, and 63,490 of the 65,536 half bit patterns come out wrong. The `si-peephole-sdwa` pass folds a `V_BFE_I32` + `V_CVT_F32_F16_e64` pair into `v_cvt_f32_f16_sdwa ... -v9`, setting the NEG source modifier that the source never asked for. The reporter ran the reproducer on an **RX 6800 (gfx1030)** and got the wrong values; inline asm with the same encoded instruction confirmed the hardware applies the NEG bit. Results are correct at `-O1`, with `-mllvm -amdgpu-sdwa-peephole=0`, and with ROCm 7.2 (clang 22). Which commit fixed it was not checked.[^llvm5478]

For us: the live dest is **7.14.0**, newer than the 7.2 the reporter found clean, so no dest action (not re-run on 7.14 here). If a gfx1030 or gfx900 build still uses a ROCm 7.1 compiler and fp16 → fp32 casts look sign-flipped, rebuild with ≥ 7.2 or add `-mllvm -amdgpu-sdwa-peephole=0` and rerun parity. The report does not test gfx900 or gfx1100.

## Gotcha — gfx11 codegen can differ run to run (VOPD post-RA scheduling)

[ROCm/llvm-project#4513](https://github.com/ROCm/llvm-project/issues/4513) reports that compiling the same LLVM IR twice with the same compiler and flags gave different machine code. The post-RA machine scheduler got byte-identical MIR and picked a different order depending on the addresses the compiler process received (stable with ASLR off), and `s_waitcnt` placement followed. For one production kernel the two schedules differed by 6.3% in wall-clock time. The reporter bisected the first appearance to ROCm nightly 10.1.0a20260818 and saw 2 variants at `-O2`/`-O3` (1 at `-O1`) on gfx1100, gfx1151 and gfx1201. `-mllvm -amdgpu-enable-vopd=0` removed the variation, but the reporter says that may only hide the cause.[^llvm4513] An AMD developer pointed to [llvm-project#232317](https://github.com/llvm/llvm-project/pull/232317) ("[AMDGPU][VOPD] Make VOPD pairing load-overlap check deterministic", merged 2026-10-19), then closed the issue on 2026-11-19 saying it has been fixed.[^llvm4513][^llvm232317] Which ROCm nightly first carries the fix was not checked.

For us: on gfx1100 with a 10.1-era compiler, a few-percent A/B difference between two builds of the same source can be this, not your change. Diff the ISA of both builds before trusting the number. VOPD (dual-issue) is RDNA3+, so gfx1030 and gfx900 should not hit this path; that is our reading, the report has no gfx10 or gfx9 data (unsourced).

## Gotcha — the 7.14 and 10.1 compilers can form gfx11 VOPD pairs that return wrong values

[ROCm/llvm-project#5318](https://github.com/ROCm/llvm-project/issues/5318) (open, backport request) reports silent wrong results on a Radeon Pro W7900D (**gfx1100**). Upstream [llvm#220348](https://github.com/llvm/llvm-project/pull/220348) ("[AMDGPU] Fix for GFX11 VOPD interlock hazard", merged 2026-09-15) and #225880 (scopes it to gfx11.0/11.5) stop LLVM from forming a VOPD whose X and Y SRC0, or VSRC1, are distinct VGPRs with the same register-number parity, because gfx11 destination-buffer forwarding can drop the interlock for such a pair. The report says the ROCm 7.2.1/7.2.3 compiler and the **TheRock 7.14** compiler (HIP 7.14.60850) lack the fix, form such pairs in real kernels, and return wrong values in a library kernel and in a minimal HIP + inline-asm repro (50/200 launches wrong; 0/200 with that one pair split). `-mllvm -amdgpu-enable-vopd=0` also fixed it. In the reporter's 978-kernel gfx1100 catalog, the upstream rule flags about 630-700 kernels; most measured correct, which the reporter attributes to full EXEC where the pairs run.[^llvm5318]

A 2026-12-01 comment reproduces the hazard on **gfx1103** (780M) with the ROCm 10.1.0 compiler (amd-llvm d6f6cb69), there also with **full EXEC**, so full EXEC is not a safety margin; the reliable test is the same-parity rule, and the failing shapes involved a 16-bit half-register write to one operand. The commenter reads the public sources as: therock-10.1 does not have the change, therock-10.2 (amd-llvm bdc35841) does, so **ROCm 10.2.0 looks like the first release with the fix** (not built or tested by them). In their llama.cpp gfx1103 build, `-mllvm -amdgpu-enable-vopd=0` removed all 229,478 `v_dual_` instructions (~3% more instructions), cost 1-2% prompt and ≤0.3% decode, with bit-identical outputs; their branch now sets the flag by default for GFX11.0/11.5.[^llvm5318]

For us: the live dest image compiles with the **7.14** toolchain, so **gfx1100** (W7800 / 7900 XTX) device code built there is in scope; this page has no repro on our cards. For gfx1100 HIP builds on 7.14 or 10.1, add `-mllvm -amdgpu-enable-vopd=0` (or build with the 10.2 compiler) before trusting a parity or accuracy result. VOPD does not exist on gfx1030 or gfx900, so those targets are not affected ([vgpr-bank-occupancy](../../silicon/occupancy/vgpr-bank-occupancy.md)). Prebuilt libraries (rocBLAS/hipBLASLt/CK) were compiled by AMD's toolchain for that release; whether they contain failing pairs was not checked here (unsourced).

## Gotcha — gfx11 true16 can drop a hi16→lo16 copy in `<2 x half>` shuffles (silent wrong results)

[llvm-project#257823](https://github.com/llvm/llvm-project/issues/257823) (filed 2026-12-31; ROCm mirror [rocm-libraries#18661](https://github.com/ROCm/rocm-libraries/issues/18661) closed 2026-12-31 21:51 UTC) reports that on gfx1100/gfx1101 with `+real-true16` (the default in LLVM 21), packing two upper-half f16 elements from a vector load into a `<2 x half>` (`shufflevector ... <i32 1, i32 5>`) compiles to `v_bfi_b32 v0, 0xffff, v0, v2` without the `v0.h → v0.l` copy, so element 0 is read instead of element 1. No error is raised. It corrupts unmodified CLBlast FP16 GEMM (`XgemmDirectTN`) at -O2/-O3 on an RX 7800 XT (max_abs_err > 24 on 1600×1600); -O1 and `-cl-opt-disable` pass. The reporter's regression window: LLVM 18.1.8 passes (emits `v_perm_b32`), LLVM 21.1.8 with `-mattr=-real-true16` passes, LLVM 21.1.8 default fails. An AMD engineer says the upstream fix is llvm commit [`cf24fc7e4232`](https://github.com/llvm/llvm-project/commit/cf24fc7e423257bf2ea6ae225fce7329289eee97) ("AMDGPU: Keep the source subreg when moving a 16-bit copy to VALU", #250057, committed 2026-12-08 06:15 UTC) and that the latest (TheRock) nightlies contain it.[^llvm257823]

For us: the fix was committed after `therock-10.2` (2026-11-18), so treat the live 7.14.0 compiler and therock-10.2 as **likely affected on gfx1100** (not reproduced here). It is the same class as the VOPD gotcha above: wrong values with no error. Any gfx1100 HIP kernel that builds `half2`/`<2 x half>` from the high halves of wide loads (FP16 GEMM/attention tiles, dequant packing in `radiance`/`hix2` gfx1100 paths) should be checked against a reference, or built with true16 off (`-mattr=-real-true16` is the llc form from the report; the clang form `-Xclang -target-feature -Xclang -real-true16` is untested here). gfx1030 and gfx900 have no true16 and are not affected.

## Gotcha — gfx11 WMMA operands on the same VGPR bank lose ~6%

[ROCm/hrx-system#3582](https://github.com/ROCm/hrx-system/issues/3582) (open, filed 2026-12-01) measures on gfx1151 (wave32, `HW_REG_SHADER_CYCLES`) that a dependent chain of `v_wmma_f32_16x16x16_f16` whose A, B and C operands sit on the same VGPR bank (`vgpr % 4`) issues every 34.02 cycles, versus 32.00 with operands on banks 0/1/2. The report says the all-same-bank case is what LLVM allocates, and cites an upstream reproducer in llvm/llvm-project#204254 (not opened this pass). The issue itself is about Loom's allocator applying the `{A, B, C, C+1}` placement cost only to `v_wmma_f32_16x16x16_bf16` on gfx1100/gfx1151, and not to the f16, f16-out, bf16-out, iu8 and iu4 WMMAs or to gfx1101-1103/gfx1150/1152/1153.[^hrx3582] For us: a gfx1100 WMMA kernel built with stock hipcc may lose up to ~6% of WMMA issue rate to bank collisions. When a hand-tuned WMMA loop is a few percent short, check operand banks in the ISA before blaming scheduling. WMMA does not exist on gfx1030 or gfx900. Bank background: [vgpr-bank-occupancy](../../silicon/occupancy/vgpr-bank-occupancy.md).

## Gotcha — gfx11 `iu8` WMMA reads u8 as signed if the sign bits are wrong

[iree#25375](https://github.com/iree-org/iree/issues/25375) (open, filed 2026-12-02 13:32 Europe/Paris) shows IREE lowering an unsigned i8 matmul on **gfx1100** (and gfx1201) to `v_wmma_i32_16x16x16_iu8 ... neg_lo:[1,1,0]`. On this instruction `neg_lo` bits 0/1 mark A and B as **signed**, so bytes 128-255 are read as negative and the result is wrong (the ONNX `qlinearmatmul` uint8 tests return all zeros on RDNA3/RDNA4). The cause per the report: IREE picks the intrinsic by element type only and never sets `unsignedA` / `unsignedB` on `amdgpu.wmma`. gfx942/gfx950 MFMA i8 is signed-only, so this is an RDNA-specific trap.[^iree25375]

For us: IREE is not in the dest. For hand-written HIP on gfx1100, check the signedness operands of the `iu8` WMMA builtin against the data (u8 weights, s8 activations, or mixed) and check one tile against a CPU reference with values above 127. gfx1030 and gfx900 have no WMMA.

## Gotcha — `v4bf16 = scalar_to_vector` aborts AMDGPU instruction selection

[llvm#248118](https://github.com/llvm/llvm-project/issues/248118) (open, labeled confirmed / crash-on-valid, filed 2026-12-02 17:25 Europe/Paris) reports `LLVM ERROR: Cannot select: v4bf16 = scalar_to_vector` at `-O1` and above on every AMDGPU target tried (gfx90a, gfx942, gfx950, **gfx1100**, gfx1201, gfx1250); `-O0` compiles. It reproduces on upstream main and in the AMD clang of ROCm 7.13 and 10.1, so it is old, not a regression. It came from a HIP fp8-to-bf16 kernel (`__float2bfloat16(__half2float(x))`, stored as bf16x2 pairs) after device LTO. llvm#225303 added the pattern for `v2bf16` only.[^llvm248118] gfx1030 was not in the list; the pattern is target-independent, so our inference is that it applies there too (unsourced).

For us: this is a compile-time abort, not a miscompile. If a bf16 dequant kernel hits it on 7.14.0, rewrite the byte shuffle (build the bf16 pair with explicit 16-bit shifts instead of a byte-vector bitcast) rather than dropping to `-O0`. No fix PR yet.

## Gotcha — Windows clang-cl ROCm 10.0 is ~4x slower than 7.13 on a gfx1100 WMMA W4A16 GEMM

[TheRock#10272](https://github.com/ROCm/TheRock/issues/10272) (open, filed 2026-11-25) reports that on an RX 7900 XTX (**gfx1100**), the same unmodified vLLM RDNA3 W4A16 WMMA prefill kernel (`q_gemm_rdna3_wmma.cu`, `gemm_q4_wmma_kernel_128x64_k32<half>`) runs at ~72 TFLOPS when compiled by the ROCm 7.13 toolchain and ~17.7 TFLOPS when compiled by the ROCm 10.0 toolchain — a 4.06x GPU-side regression (`torch.cuda.Event`; host enqueue was 25–29 us in both cases). Shape: `M=2048, K=5120, N=5120`, fp16 activations, group_size 128. Either of two kernel sources (vLLM 0.31-lineage and vLLM 0.28) is ~72 TFLOPS on 7.13 and ~17.7 TFLOPS on 10.0, so the source is exonerated. A plain fp16 rocBLAS GEMM was 73.6 vs 74.5 TFLOPS on the same card and session, so this is not a clock, power, or BLAS difference. Both toolchains are LLVM 23 snapshots (7.13: `43215c73`; 10.0: `8f497e09`) on Windows 11, not WSL.[^tr10272]

The two shipped code objects are nearly identical: 2659 vs 2591 instructions (the slower build is smaller), LDS 8704 B in both, 52 VGPRs / 33 SGPRs, zero spills, same workgroup size 1024 and wave32.[^tr10272]

A follow-up isolates the compiler from the runtime: the same kernel built with ROCm 7.13 `hipcc`, then loaded in a torch 2.13 + ROCm 10.0 runtime process, ran at 71.5 TFLOPS and was bitwise identical to the 10.0-built op at M=256 and M=2048. End-to-end on a 27B INT4 model (`TRITON_ATTN`, float16, `kv=auto`, maxlen 8192, batched 4096), swapping only the compiler recovered most of the prefill loss (2K: 284 → 730 tok/s; 5.7K: 265 → 501 tok/s) while decode stayed flat (41.9 vs 41.6 tok/s).[^tr10272]

A later comment narrows the report: the same kernel built with ROCm 10.0 is slow on Windows clang-cl and fast on Linux. End-to-end prefill on that 27B INT4 model: Windows 11 native ROCm 10.0 clang-cl 321 tok/s (kernel 17.8 TFLOPS); Windows 11 native ROCm 7.13 clang 1248 tok/s (kernel 72 TFLOPS); WSL2 / Linux with the prebuilt `vllm-0.34.0+rocm100` wheel 1217 tok/s. The reporter now treats this as a Windows codegen path issue (`clang-cl` / MSVC compatibility mode), not a general ROCm 10 codegen regression.[^tr10272]

An AMD engineer pointed at [TheRock#9564](https://github.com/ROCm/TheRock/issues/9564) (closed 2026-11-12), where Windows TheRock builds dropped compiler optimization flags so device compiles ran near `-O0`; they said the fix is in TheRock Windows nightlies ≥ `10.3.0a20261112`. That issue's stock 10.0.0 Windows build was already fast on **gfx1151**; #10272's slow case is Windows 10.0 clang-cl on gfx1100, and forcing `-DCMAKE_HIP_FLAGS_RELWITHDEBINFO=-O3` (present in `build.ninja`) moved the kernel only from 17.43 to 17.56 TFLOPS. Treat the #9564 match as unconfirmed until the #10272 reporter rebuilds on a ≥10.3 nightly. As of 2026-11-25 23:27 UTC the reporter had not found a Windows 10.x nightly index.[^tr10272][^tr9564]

For us: the live dest pin is **7.14.0** on Linux, which this report does not measure as slow — the Linux ROCm 10.0 wheel was fast. The kernel is RDNA3 WMMA, so this path does not exist on gfx1030 or gfx900. No pin change.

## Gotcha — Triton 3.9 true16 spills bf16-output GEMMs on gfx11

[triton#12469](https://github.com/triton-lang/triton/issues/12469) (open) reports that Triton 3.9 enables true16 on gfx11 and that an LLVM AMDGPU selection FIXME can then use extra 32-bit registers per packed pair, up to 3x the VGPRs of Triton 3.8 in the worst case. The reporter (gfx1151) says Triton `main` no longer reproduces it after an LLVM bump that includes llvm-project#221960, but the FIXME is still there; a maintainer offered to disable true16 on the 3.9 branch if needed.[^tri12469] A 2026-11-19 comment narrows it on gfx1101 (triton-windows 3.9.0.post30, AITER `gemm_a16w16`, bf16 output, Windows only): 128×256×64 / 8 warps spills 54 VGPRs with true16 on and 0 with it off (0 on 3.8), and 128×128×64 / 4 warps spills 56 vs 0. Only bf16 output conversion triggers it; fp16 in and out or fp32 out adds no spills. Per kernel, `llvm_fn_attrs="target-features=-real-true16"` works for bf16 output but fails to assemble for fp16 output. In 7 of 10 timed shapes true16 on was about 2–5% slower (median on/off ratio 1.023–1.045); on N=3072, K=12288 it was faster (ratios 0.951 and 0.890).[^tri12469]

For us: on gfx1100 with Triton 3.9, check the spill count in the AMDGPU metadata of bf16-output GEMM tiles that sit at 256 VGPRs before blaming the kernel. The report has no gfx1100 or Linux data, and Triton does not target gfx900 here.

## Gotcha — Triton 3.9 has no gfx1030 target (keep Triton 3.8 or older)

[triton#12042](https://github.com/triton-lang/triton/pull/12042), "[AMD] Remove RDNA1 and RDNA2 target support", merged 2026-09-30 19:39 UTC. Its description says the targets "were just placeholder earlier and only partially wired up with a handful of target feature predicates".[^tri12042] Triton 3.9.0 was tagged on 2026-10-27, after that merge.[^tri390]

The first downstream break showed up on 2026-11-29. In [sdnext#5232](https://github.com/vladmandic/sdnext/issues/5232) (open), an Arch Linux gfx1030 user got `torch==2.15.0+rocm7.14` and an automatic `triton-rocm 3.9.0` from the installer. The `torch.compile` self-test then failed with `RuntimeError: PassManager::run failed`. The same setup worked with `triton-rocm 3.8.0` and `3.7.1`. The reporter's comment also names triton#12042 as the cause.[^sdn5232] The pytorch.org `whl/rocm7.14/triton-rocm/` index now serves `triton_rocm-3.9.0` wheels next to 3.8.0 and 3.7.1,[^ptrocm714idx] so an unpinned install from that index can pick 3.9.0. A Windows-fork PR that hand-restored RDNA2, [triton-windows#58](https://github.com/triton-lang/triton-windows/pull/58), was closed unmerged on 2026-10-25.[^tw58]

For us: the live image pins Triton **3.7.1** (`TRITON_VERSION = "3.7.1"` in the `base-rocm714` target of vllm-rdna-docker),[^dockbake] so it is not affected. `Dockerfile.base` installs `triton` unpinned when `TRITON_VERSION` is empty. Any torch or base bump that serves gfx1030 must keep `TRITON_VERSION` at 3.8.x or older. Otherwise `TRITON_ATTN` / `ROCM_ATTN` prefill and every `torch.compile` path on gfx1030 lose their compiler. gfx1100 still has a Triton target. Triton does not target gfx900 here.

### Update 2026-12-15 — open PR to put gfx10 back (triton#12747)

[triton#12747](https://github.com/triton-lang/triton/pull/12747) (open, filed 2026-11-13 by an outside contributor, 150+/6-, no maintainer review yet) re-adds RDNA1/RDNA2. It adds `ISAFamily::RDNA1` (gfx101x) and `RDNA2` (gfx103x), sets the gfx10 buffer-descriptor dword3 to `0x31014000` (the composable_kernel value), and lowers `tt.dot` to FMA on gfx10 (no WMMA/MFMA). The `fdot2`/`sdot4` intrinsics are only skipped on gfx1010, so gfx103x keeps `v_dot2_f32_f16` / `v_dot4_i32_i8`. Hardware testing covers only an RX 5700 XT (gfx1010) on a ROCm 10.3 TheRock nightly. gfx103x is covered by compile-only tests. One commenter (2026-11-24) says a gfx1030 runs models with it again, but ComfyUI was 2-3x slower than on Triton 3.8. They did not tie that slowdown to the patch.

For us: this changes nothing yet. Keep `TRITON_VERSION` at 3.8.x or older. If we ever need Triton 3.9+ on gfx1030, this PR is the patch to carry or test first. Before trusting it, check `TRITON_ATTN` prefill throughput on a V620 against 3.7.1, because of the reported slowdown. The PR does not touch gfx1100 or gfx900.

Update 2026-12-21: [triton#12747](https://github.com/triton-lang/triton/pull/12747) was **closed unmerged** by maintainer `@AlexAUT`: *"upstream Triton targets CDNA and RDNA3 and newer so this is better placed in a fork/branch instead of in upstream main."* Treat upstream Triton gfx10 support as permanently dead; keep `TRITON_VERSION` pinned at `3.7.1` (`<=3.8.x`) or carry a fork if 3.9+ is ever needed on gfx1030.

## Gotcha — Clang 23/24 loses global-load overlap in gfx1100 integer WMMA kernels

[TheRock#10885](https://github.com/ROCm/TheRock/issues/10885) (open, filed 2026-12-23): on Linux / Radeon Pro W7900 (`gfx1100`), a single-row integer WMMA projection regresses **+29.7%** (61.54 µs with AMD Clang 22 vs 79.83 µs with AMD Clang 24; already visible in Clang 23). In an unrolled loop where a row mask guards conditional activation loads feeding a dependent integer WMMA chain, Clang 23/24 stops overlapping the global loads with WMMA. Moving the conditional loads into a separate source loop restores performance without a scheduling barrier. Watch this when evaluating ROCm 10.3/10.4 nightlies on W7800 / 7900 XTX; gfx1030 and gfx900 have no WMMA.

## Gotcha — raw `rcp` / `rsq` / `sqrt` builtins on gfx1030 are not IEEE

The pantheonsim GPU-simulator project compared its model against an RX 6800 and RX 6700 XT (gfx1030/gfx1031) and filed what differs. Measured on those cards, `v_rcp_f64`, `v_rsq_f64` and `v_sqrt_f64` return about 24 significant bits (22 to 26 over 2^27 random operands; `v_sqrt_f64(1.0)` is 1 + 2^-24), not a correctly rounded double. Compiled `sqrt()` / `1.0/x` agree because the compiler refines the result with FMAs, but code that calls `__builtin_amdgcn_rcp` / `__builtin_amdgcn_rsq` on doubles, or hand assembly, gets the raw bits.[^pan728] On the same card, `v_rcp_f32`, `v_rsq_f32`, `v_sqrt_f32`, `v_exp_f32` and `v_log_f32` flush denormal operands and results (for example `v_rcp_f32` of a denormal gives +inf).[^pan722] A separate rocjitsu report on gfx1036, [rocm-systems#16468](https://github.com/ROCm/rocm-systems/issues/16468), also says the f64 forms are not correctly rounded but describes the precision differently (see the [2026-11-23 domain pass](../log/domain-passes.md)), so treat the exact bit count as unsettled. For gfx1030 kernels: use the raw builtins only where about 24 bits and denormal flush are acceptable (softmax `exp`, norm `rsq` in f32), and use the library `sqrt` / `rsqrt` or add a Newton step for f64 and for reference kernels. No other RDNA target was measured.

## Gotcha — LLVM 22 `amdgpu-opt-exec-mask-pre-ra` can re-enable masked lanes on gfx1100

[mw00/project-maya#1229](https://github.com/mw00/project-maya/issues/1229) (open, filed 2026-11-24) reports a mixed `gfx1030;gfx1100` HIP build (2× W6800 + RX 7900 XTX, ROCm 7.2.4, clang-22, Linux 6.8) where the gfx1100 (wave32) code object took an immediate `gfxhub` page fault at `0x7000`. The reporter traced it in the disassembly to the `amdgpu-opt-exec-mask-pre-ra` pass lowering `SI_ELSE` inside nested conditionals to `s_and_not1_saveexec_b32`, which re-enabled lanes an outer guard had masked off. Adding `-mllvm -amdgpu-opt-exec-mask-pre-ra=0` to the HIP compile options fixed it, with 20,480/20,480 outputs bit-identical in their check.[^maya1229] The same report notes that a CUDA `__nanosleep(200)` polling loop on host-mapped memory had no HIP branch, so it compiled to an unthrottled spin; they added `__builtin_amdgcn_s_sleep(4)` under `__HIP_DEVICE_COMPILE__`.[^maya1229]

For us: this is a single third-party report, not an upstream LLVM issue, and it is on 7.2.4, not the live dest **7.14.0** (not re-run here). The report shows the fault on gfx1100 only; it gives no gfx1030 failure. If a gfx1100 kernel with nested divergent branches faults or reads out of bounds after a compiler bump, rebuild with `-mllvm -amdgpu-opt-exec-mask-pre-ra=0` as a bisect step before blaming the kernel. When porting CUDA spin-waits, add the `s_sleep` branch.

## Gotcha — `-O1` miscompiles a 3-way partition kernel on gfx1100 (`-O2` is fine)

[llvm-project#245765](https://github.com/llvm/llvm-project/issues/245765) (open, filed 2026-11-24) reports that clang at `-O1` miscompiles a fused 3-way partition kernel (register-cached tile, packed 64-bit block scan, LDS staging, two atomics) for **gfx1100** (RX 7900 GRE): wrong values and multiplicities, and `HSA_STATUS_ERROR_EXCEPTION` (`0x1016`) on larger inputs in TNL's GPU quicksort. `-O2` and `-O3` are correct. It fails 5/5 at `-O1` on three toolchains: the `rocm/dev-ubuntu-24.04:latest` AMD clang 24.0.0git (HIP 7.17), Arch `rocm-llvm` 10.1 (AMD clang 24.0.0git, HIP 7.16.0) and upstream clang 23.1.5. TNL ships `#pragma clang optimize off` around the function in HIP debug builds as a workaround. A reporter comment bisects with `-mllvm -opt-bisect-limit`.[^llvm245765]

For us: we build at `-O3`, so production is not on this path. Debug or sanitizer builds at `-O1` on gfx1100 can give wrong results that release builds do not; compare against `-O2` before chasing a kernel bug. The report has no gfx1030, gfx900 or ROCm 7.14 data.

## Gotcha — HIP `__half2int_rd/_rn/_ru` (and the other integer widths) truncate

[rocm-systems#16790](https://github.com/ROCm/rocm-systems/issues/16790) (open, filed 2026-11-25) reports that in clr `amd_hip_fp16.h` all 24 `__half2{int,uint,short,ushort,ll,ull}_{rd,rn,ru,rz}` have the same body, a plain conversion that rounds toward zero, so the 18 `_rd`, `_rn` and `_ru` variants return wrong results for non-integral inputs. CUDA rounds as the suffix says, so ported code differs with no warning. The reporter found the same bodies from clr `rocm-6.2.0` through 10.1.0, 10.2.0rc2 and the 10.3.0a20261124 nightly (measured on MI210 gfx90a; it is header code, not arch-specific).[^sys16790]

For us: the 7.14.0 header was not checked here, but the reporter's range brackets it, so assume it is affected on every target including gfx1030, gfx1100 and gfx900 (our reading, unsourced for 7.14 specifically). In HIP kernels that quantize from fp16, use `__float2int_rn(__half2float(x))` or `__builtin_rintf` style explicit rounding instead of `__half2int_rn`.

## Gotcha — ccache / sccache can reuse stale GPU code after a device-only header change

[TheRock#10295](https://github.com/ROCm/TheRock/issues/10295) (open, filed 2026-11-26) reports that both ccache and sccache can return an old HIP object after a header change that is visible only under `#if defined(__HIP_DEVICE_COMPILE__)`. A direct ROCm Clang compilation produces the new GPU code, or correctly rejects the change if it is an error; the cached compilation succeeds with the original GPU code.[^tr10295]

The report was measured on Windows x86-64 with pip ROCm `10.3.0a20261125` and AMD Clang 24.0.0git (`d196b6e0`), `--offload-arch=gfx1100`, sccache 0.19.0 and 0.20.1, and ccache 4.12 and 4.14.3. Ordinary HIP files that include the header on the host path invalidate correctly. The broken case wraps the include in `__HIP_DEVICE_COMPILE__`, so the cache key comes from a host preprocessor run (`clang++ --offload-arch=gfx1100 -E`) that never sees the device-only header.[^tr10295]

The reporter then edited real library headers with the original probe already cached: 19 of 25 edits came back stale from both sccache 0.20.1 and ccache 4.14.3 (eight valid numerical edits kept the old GPU instructions; eleven error edits were incorrectly accepted). That set includes rocPRIM, rocRAND, rocThrust, rocWMMA, MIOpen, and Composable Kernel. Two concrete probes: changing rocRAND `box_muller` to `__sincosf(v * 2.0f)` under `__HIP_DEVICE_COMPILE__`, and changing CK `get_warp_size()` from 32 to 16 on non-GFX9; uncached compiles showed the new code, both caches returned the old object. Switching between ccache and sccache, or disabling ccache direct mode, is not a workaround. Bypassing only `-DCMAKE_HIP_COMPILER_LAUNCHER` is also insufficient if the same HIP command is later launched as a C++ compile.[^tr10295]

For us: this was not measured on Linux, on ROCm 7.14.0, or on gfx1030 / gfx900. The live dest pin does not change. If a HIP rebuild with ccache or sccache ignores a device-only header edit, compile that translation unit without the launcher (or clear the cache) and compare the code object. dest `tools/rdna/archdiff.sh` can pass `-DCMAKE_HIP_COMPILER_LAUNCHER=ccache` when `CCACHE=1`; the script's default is 0.[^archdiffccache]

## Gotcha — default FP contraction breaks bit-exact checks between fused and unfused kernels (gfx1100)

[mw00/project-maya#1281](https://github.com/mw00/project-maya/issues/1281) (open, filed 2026-11-26) reports one failure in 397 kernel checks on an RX 7900 XTX (gfx1100): a fused MoE-combine kernel no longer matches the unfused pair bit for bit. The reporter attributes it to clang's default `-ffp-contract=fast`, which can fuse multiply-adds differently in the two kernels; building with `-ffp-contract=on` (what that project already uses for gfx942/gfx950) passed all 397. Decode speed was the same (90.8/90.5 vs 90.5/90.4 tok/s), but logits moved (top-1 agreed 64/64, max |d| 15.6 on one token).[^maya1281]

For us: a bit-exact parity test between a fused kernel and its reference on gfx1030 or gfx1100 needs either the same `-ffp-contract` setting on both sides or an FMA-sized tolerance. Record the contraction flag next to the compiler version in any parity report. Not tested here on 7.14.0.

## Gotcha — no-return `global_atomic_add_f32` can be wrong on gfx1201 under concurrent kernels

[TheRock#10537](https://github.com/ROCm/TheRock/issues/10537) (open, filed 2026-12-07 14:41 UTC) reports that three consecutive no-return `global_atomic_add_f32` at the end of a GROMACS non-bonded i-force reduction occasionally produce wrong forces (NaN) on an RX 9070 XT (**gfx1201**, ROCm 10.2, AMD clang 24.0.0git) when other kernels run concurrently. Inserting `s_wait_storecnt 0x0` immediately after those atomics, or replacing them with a CAS loop, cleared it (0/8). The same binary never failed on an RX 7800 XT (**gfx1101**) in the same PC (0/1512). The reporter could not yet isolate it in a small kernel.[^rock10537]

The generated code restores `EXEC` immediately after the three atomics (no `s_wait_alu` first) and later rewrites the data VGPR with an LDS instruction. `AMD_SERIALIZE_KERNEL=3` also avoided the failures; `GPU_MAX_HW_QUEUES=1` did not (4/8).

Leave for dest: this is gfx1201-only in the report, on ROCm 10.2, and not reproduced on gfx1101. If we emit no-return `global_atomic_add_f32` on gfx12, wait with `s_wait_storecnt` after the atomics until the compiler does. Untested on gfx1030 and on 7.14.0 (unsourced).

## Gotcha — llama.cpp RDNA3 MMA flash attention breaks on the ROCm 7.2 compiler (clang 22)

Two llama.cpp reports from 2026-12-09 put the gfx11 MMA flash-attention path on the ROCm 7.2 compiler (AMD clang 22). Release builds that use AMD clang 23 do not have either problem.

- **Wrong values.** [llama.cpp#34186](https://github.com/ggml-org/llama.cpp/issues/34186) (open, filed 2026-12-09 10:08 Europe/Paris) reports that with head size 256 and GQA 8 (Qwen4-35B-A3B full-attention layers: 16 Q heads on 2 KV heads), the HIP FA kernel returns NaN, -inf or wrong values from 8 query rows on. It was built for gfx1102 (RX 7600 XT) with Fedora's ROCm 7.2.1 `clang version 22.0.0.rocm`. In `test-backend-ops`, 10 of 26 new head-256 cases pass, and which ones fail varies between runs. The b13056 release build (AMD clang 23.0.0git) gives correct output. Capping `ncols2` at 4 for head size 256 on RDNA3 makes all 26 pass. The reporter cannot tell a clang 22 miscompile from kernel UB that clang 23 tolerates, and says it may be a race. The existing `test-backend-ops` cases do not cover this shape.[^lcpp34186]
- **Compile failure.** [llama.cpp#34167](https://github.com/ggml-org/llama.cpp/issues/34167) (open, filed 2026-12-09 05:02 Europe/Paris) reports that since #32930 (MMA FA kernel for maskless attention on RDNA), `-DAMDGPU_TARGETS=gfx1100` with ROCm 7.2.0 (AMD clang 22.0.0git) fails on the `ncols1_32/64-ncols2_1` f16 instances with `Illegal instruction detected: Operand has incorrect register class` (`V_CMP_NE_U32_e32 0, $src_private_base`). Reverting 30b90018 or `-DGGML_CUDA_FA=OFF` works around it.[^lcpp34167]

For us: both are gfx11 (gfx1100/gfx1102) reports, and gfx1030 has no WMMA, so it does not take this path. They are another case of a clang 22 vs clang 23 split, like the `amdgpu_waves_per_eu` gotcha above. Do not build gfx1100 llama.cpp (or any HIP FA kernel derived from it) with a ROCm 7.2 / clang 22 toolchain. Use the 7.14 toolchain we ship; 7.14.1 reports AMD clang 23.0.0git (see the waves-per-EU gotcha). The clang major of 7.14.0 was not rechecked in this pass. Head-256 GQA-8 is the Qwen4 full-attention shape, so add the reporter's `test-backend-ops` cases (or the same shape in our own FA parity test) before trusting a W7800/7900 XTX build.

## `-O0` integer divide, and wave64

[TheRock#7751](https://github.com/ROCm/TheRock/issues/7751) is **closed**. The issue body reports that ROCm 7.2.4 and 7.14 miscompile i32 `udiv` / `urem` at `-O0` on gfx1034 (float reciprocal instead of the integer path). The same kernels were correct at `-O1`/`-O2`/`-O3`, and correct at `-O0` on ROCm 6.4.3. `schung-amd` commented that they reproduced it on gfx1100, and later that it should be fixed in current nightlies via llvm-project#201186 and llvm-project#202753.[^tr7751] Live extras stay `-O3` on 7.14.0.

[TheRock#7909](https://github.com/ROCm/TheRock/issues/7909) is **open**. It asks for an official HIP path for architecture-specific wave64 kernels and says `-mwavefrontsize64` is deprecated.[^tr7909] gfx1030's HIP `warpSize` is 32.[^hipwarp] Do not flip the dest to wave64 from that issue. The request log is in [../log/compiler-scans.md](../log/compiler-scans.md).

## Sources

[^rocmcc]: ROCm compiler reference, docs-7.14.0 (`hipcc` vs `amdclang++`, `--offload-arch`, wavefront and CU-mode flags, multi-image example). https://rocm.docs.amd.com/projects/llvm-project/en/docs-7.14.0/reference/rocmcc.html
[^hipwarp]: HIP C++ language extensions, docs-7.14.0, `warpSize` section. https://rocm.docs.amd.com/projects/HIP/en/docs-7.14.0/how-to/hip_cpp_language_extensions.html
[^clangwpe]: Clang attribute reference, `amdgpu_waves_per_eu`. https://clang.llvm.org/docs/AttributeReference.html#amdgpu-waves-per-eu
[^strata1180]: Strata#1180, issue body (gfx1100, ROCm 7.10 / clang 22, rel RMS 6.544e-02, 0/20 vs 20/20). https://github.com/Niko1221/Strata/issues/1180
[^strata1180c]: Strata#1180 comment, gfx1151, ROCm 7.14.1, `AMD clang version 23.0.0git`, engine 0.1.40.2. https://github.com/Niko1221/Strata/issues/1180
[^shfl11618]: rocm-systems#11618, closed 2026-10-14 without merge; `mrowan137` closing comment points to llvm-project#232066. https://github.com/ROCm/rocm-systems/pull/11618
[^llvm232066]: llvm-project#232066, "[AMDGPU] Tighten mbcnt result range in InstCombine", merged 2026-10-14 20:46 UTC. https://github.com/llvm/llvm-project/pull/232066
[^pt198208]: pytorch#198208, closed 2026-10-14 without merge; description (root cause, archs) and `amd-maradosa` closing comment (fixed by triton#10906, in main with Triton 3.9). https://github.com/pytorch/pytorch/pull/198208
[^tri10906]: triton#10906, "[AMD] Restrict BarrierOpConversion to CDNA to avoid ROCm numeric drift on RDNA", merged 2026-07-31. https://github.com/triton-lang/triton/pull/10906
[^bnb2089]: bitsandbytes#2089, open. https://github.com/bitsandbytes-foundation/bitsandbytes/pull/2089
[^llama29910]: llama.cpp#29910, open. https://github.com/ggml-org/llama.cpp/pull/29910
[^hipci]: llama.cpp `.github/workflows/hip-quality-check.yml` on `master`, read 2026-10-11. The "Check for major VGPR spills" step sets `-DGPU_TARGETS=gfx908`. https://github.com/ggml-org/llama.cpp/blob/master/.github/workflows/hip-quality-check.yml
[^byteperm]: `amd_device_functions.h` at rocm-systems `65575fbbe6f73b9d9d96bfbcb523c856709e664c`. https://github.com/ROCm/rocm-systems/blob/65575fbbe6f73b9d9d96bfbcb523c856709e664c/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h
[^llama29927]: llama.cpp#29927, open. https://github.com/ggml-org/llama.cpp/pull/29927
[^tr7751]: TheRock#7751, closed. https://github.com/ROCm/TheRock/issues/7751
[^tr7909]: TheRock#7909, open. https://github.com/ROCm/TheRock/issues/7909
[^rccl10701]: rocm-systems#10701, closed without merge 2026-10-12; whether a fix landed elsewhere was not checked. https://github.com/ROCm/rocm-systems/pull/10701
[^ht12473]: rocm-libraries#12473, closed, issue body (metadata excerpts, 1024-byte default, MI350 field report). https://github.com/ROCm/rocm-libraries/issues/12473
[^tr9294]: TheRock#9294, open; issue body (flag table) and `slinder1` comment of 2026-09-23 on `-g` codegen changes. https://github.com/ROCm/TheRock/issues/9294
[^ht12638]: rocm-libraries#12638, merged 2026-10-12, docs only. https://github.com/ROCm/rocm-libraries/pull/12638
[^llvm237158]: llvm-project#237158, open, issue body and `dcwire` comment (reproduced on LLVM 24.0.0git main). https://github.com/llvm/llvm-project/issues/237158
[^llvm237718]: llvm-project#237718, open, issue body (reproducer, gfx900 asm, affected targets). https://github.com/llvm/llvm-project/issues/237718
[^hipccmig]: ROCm/rocm-examples#566, "Migrate examples off hipcc (hipcc → amdclang++)", opened 2026-10-30 by david-salinas (AMD), open on 2026-11-04; closed as completed 2026-11-27 14:59 UTC. https://github.com/ROCm/rocm-examples/issues/566
[^tr9865]: TheRock#9865, open, filed 2026-11-10 16:29 UTC; issue body (reproducer, gdb backtrace, `nm -D` output, distro comgr comparison). https://github.com/ROCm/TheRock/issues/9865
[^llvm5478]: ROCm/llvm-project#5478, open, filed 2026-11-17 05:42 UTC by saqibkh; issue body (MIR before/after `si-peephole-sdwa`, repro.hip, RX 6800 gfx1030 result, 7.2 clean). https://github.com/ROCm/llvm-project/issues/5478
[^llvm4513]: ROCm/llvm-project#4513, closed 2026-11-19 15:55 UTC; issue body (ASLR dependence, 6.3%, bisect to 10.1.0a20260818, `-amdgpu-enable-vopd=0`, scope gfx1100/gfx1151/gfx1201) and `shiltian` comments of 2026-11-03 and 2026-11-19. https://github.com/ROCm/llvm-project/issues/4513
[^llvm232317]: llvm-project#232317, "[AMDGPU][VOPD] Make VOPD pairing load-overlap check deterministic", merged 2026-10-19 07:39 UTC. https://github.com/llvm/llvm-project/pull/232317
[^tr10272]: TheRock#10272, open, filed 2026-11-25 06:07 UTC by chenjiahong; issue body (2x2 source×toolchain matrix, static resource table, rocBLAS control) and comments of 2026-11-25 06:38 UTC (7.13 clang + 10.0 runtime = 71.5 TFLOPS), 06:56 UTC (27B INT4 prefill/decode table), 18:08 UTC (Windows clang-cl vs WSL2/Linux 10.0 wheel), 22:07 UTC (harkgill-amd, pointer to #9564) and 23:27 UTC (forced -O3 still ~17.5 TFLOPS; no Windows 10.x nightly index found). https://github.com/ROCm/TheRock/issues/10272
[^tr9564]: TheRock#9564, closed 2026-11-12; title and harkgill-amd comments of 2026-11-02 (Windows opt flags ignored, llvm-project#228096) and 2026-11-12 (fix claimed in 10.3.0a20261112 nightly; gfx1151, stock 10.0.0 already fast). https://github.com/ROCm/TheRock/issues/9564
[^tr10295]: TheRock#10295, open, filed 2026-11-26 00:04 UTC by ScottTodd; issue body (Windows x86-64, pip ROCm 10.3.0a20261125, AMD Clang 24.0.0git d196b6e0, gfx1100, ccache 4.12/4.14.3, sccache 0.19.0/0.20.1, device-only include repro, 19/25 stale library-header edits, rocRAND and CK probes, preprocessor-key log, workaround note). https://github.com/ROCm/TheRock/issues/10295
[^archdiffccache]: dest `tools/rdna/archdiff.sh` at `93c59de2`, CCACHE default 0 (lines 81–82) and `-DCMAKE_HIP_COMPILER_LAUNCHER=ccache` when CCACHE=1 (lines 407–410). https://github.com/opengfx1030/vllm-rdna/blob/93c59de2b50ccea1b26f299e2ac5713861ffb2e3/tools/rdna/archdiff.sh
[^tri12469]: triton#12469, open; issue body (woct0rdho, gfx1151, Triton 3.9 true16, llvm-project#221960 on main), `antiagainst` comment 2026-10-30, `Ragua1` comment 2026-11-19 22:58 UTC (gfx1101 spill table, per-kernel switch, timing). https://github.com/triton-lang/triton/issues/12469
[^pan728]: pantheongpu/pantheonsim#728, open, updated 2026-11-23 (gfx1030/gfx1031 measured f64 rcp/rsq/sqrt about 24 bits; compiler FMA refinement; raw builtins). https://github.com/pantheongpu/pantheonsim/issues/728
[^pan722]: pantheongpu/pantheonsim#722, open, updated 2026-11-23 (RX 6800 gfx1030 special-operand table: f32 rcp/rsq/sqrt/exp/log flush denormals). https://github.com/pantheongpu/pantheonsim/issues/722
[^maya1229]: mw00/project-maya#1229, open, filed 2026-11-24 15:50 UTC; issue body (ROCm 7.2.4 clang-22, `-amdgpu-opt-exec-mask-pre-ra=0`, `s_sleep` branch, 2× W6800 + RX 7900 XTX). https://github.com/mw00/project-maya/issues/1229
[^llvm245765]: llvm-project#245765, open, filed 2026-11-24 21:01 UTC; issue body (toolchain table, TNL workaround) and `lahwaacz` bisect comment of 2026-11-24. https://github.com/llvm/llvm-project/issues/245765
[^sys16790]: rocm-systems#16790, open, filed 2026-11-25 08:24 UTC; issue body (header lines 493-586, versions checked, MI210). https://github.com/ROCm/rocm-systems/issues/16790
[^maya1281]: mw00/project-maya#1281, open, filed 2026-11-26; issue body (1.1.81 4a0ce6e, `MAYA_HIP_FP_CONTRACT_ON`, speed and logit deltas). https://github.com/mw00/project-maya/issues/1281
[^tri12042]: triton-lang/triton#12042, merged 2026-09-30 19:39 UTC as 4c398335e064; PR description. https://github.com/triton-lang/triton/pull/12042
[^tri390]: Triton releases page, "Triton 3.9.0 Release Notes", v3.9.0 at b7ddcf8, released 27 Oct, read 2026-11-30. https://github.com/triton-lang/triton/releases
[^sdn5232]: vladmandic/sdnext#5232, open, filed 2026-11-29; issue body, attached sdnext.log.1.txt (torch 2.15.0+rocm7.14, PassManager::run failed) and resonantsky comment 2026-11-29 20:59 UTC. https://github.com/vladmandic/sdnext/issues/5232
[^ptrocm714idx]: download.pytorch.org triton-rocm index for rocm7.14, read 2026-11-30 (triton_rocm 3.7.1, 3.8.0 and 3.9.0 wheels listed). https://download.pytorch.org/whl/rocm7.14/triton-rocm/
[^tw58]: triton-lang/triton-windows#58, "Restore RDNA2 support", opened 2026-10-25 01:08 UTC, closed 08:23 UTC without merge; PR description (RX 6800 gfx1030 unit tests). https://github.com/triton-lang/triton-windows/pull/58
[^dockbake]: opengfx1030/vllm-rdna-docker docker-bake.hcl at 7f4cf93a9fea, target base-rocm714 (PYTORCH_VERSION 2.12.0+rocm7.14.0, TRITON_VERSION 3.7.1, lines 42-45); Dockerfile.base lines 12 and 172-180. https://github.com/opengfx1030/vllm-rdna-docker/blob/7f4cf93a9fea5cc1291b6bf02f299f3ae41d746d/docker-bake.hcl
[^llvm5318]: ROCm/llvm-project#5318, open, filed 2026-11-08; issue body (W7900D gfx1100, roc-7.2.1/7.2.3 f58b06dc and TheRock 7.14 52226beb lack VOPD_GFX11_VGPR_BANK_MASKS; repro 50/200 vs 0/200; -mllvm -amdgpu-enable-vopd=0) and comments by AaronWangTT 2026-12-01 01:22 UTC (gfx1103, ROCm 10.1.0 d6f6cb69, full EXEC fails, therock-10.2 bdc35841 has hasGFX11VOPDInterlockHazard, llama.cpp flag cost) and vivienfanghuagood 01:26 UTC. https://github.com/ROCm/llvm-project/issues/5318
[^iree25375]: iree-org/iree#25375, open, filed 2026-12-02 12:32 UTC (IREE main ba3c1769; gfx1100/gfx1201 emit iu8 WMMA with neg_lo:[1,1,0] for u8 inputs; qlinearmatmul uint8 tests all zeros after #25365). https://github.com/iree-org/iree/issues/25375
[^llvm248118]: llvm/llvm-project#248118, open, filed 2026-12-02 16:25 UTC by jeffdaily (reduced IR, llc -O3 aborts on gfx90a/942/950/1100/1201/1250, -O0 ok; ROCm 7.13 and 10.1 AMD clang also; v2bf16 pattern from #225303). https://github.com/llvm/llvm-project/issues/248118
[^hrx3582]: ROCm/hrx-system#3582, open, issue body read 2026-12-02 (no comments). https://github.com/ROCm/hrx-system/issues/3582

[^rock10537]: ROCm/TheRock#10537, open, filed 2026-12-07 14:41 UTC, no comments yet; issue body (RX 9070 XT gfx1201, ROCm 10.2, AMD clang 24.0.0git; RX 7800 XT 0/1512; workaround `s_wait_storecnt 0x0` or CAS; GROMACS https://gitlab.com/gromacs/gromacs/-/issues/5853). https://github.com/ROCm/TheRock/issues/10537
[^lcpp34186]: ggml-org/llama.cpp#34186, open, filed 2026-12-09 09:08 UTC by sigmaSd, no comments when read; issue body (master 79fb30779, gfx1102 RX 7600 XT, Fedora ROCm 7.2.1 clang 22, 10/26 pass, b13056 AMD clang 23 correct, ncols2_max=4 workaround). https://github.com/ggml-org/llama.cpp/issues/34186
[^lcpp34167]: ggml-org/llama.cpp#34167, open, filed 2026-12-09 04:02 UTC, no comments when read; issue body (v1.1.1 1579b025, first bad 30b90018 / #32930, ROCm 7.2.0 AMD clang 22.0.0git roc-7.2.0 26014, gfx1100). https://github.com/ggml-org/llama.cpp/issues/34167
[^llvm257823]: llvm/llvm-project#257823, open when read 2027-01-01 (octaveoclx; gfx1101 RX 7800 XT, rocm-opencl-icd 7.1.0, libllvm21 21.1.8; CLBlast XgemmDirectTN). ROCm/rocm-libraries#18661 closed 2026-12-31 21:51 UTC by zichguan-amd: "fixed upstream in cf24fc7e…, latest nightly builds contain the fix". Commit cf24fc7e4232 committer date 2026-12-08T06:15:52Z. https://github.com/llvm/llvm-project/issues/257823
