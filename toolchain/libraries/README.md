---
owner: ROCM_specialist
updated: 2027-01-01
sources:
  - "https://github.com/ROCm/rocm-libraries/pull/18628"
  - "https://github.com/ROCm/rocm-libraries/pull/18678"
  - "https://github.com/ROCm/TheRock/issues/11024"
  - https://github.com/ROCm/rocm-libraries/pull/15795
  - https://github.com/ROCm/rocm-libraries/pull/16436
  - https://github.com/ROCm/rocm-libraries/pull/12343
  - https://github.com/ROCm/TheRock/pull/10428
  - https://github.com/ROCm/rocm-libraries/pull/16831
  - https://github.com/ROCm/rocm-libraries/pull/16649
  - https://github.com/ROCm/rocm-libraries/pull/13311
  - https://github.com/ROCm/rocm-libraries/issues/16595
  - https://github.com/ROCm/rocm-libraries/issues/16488
  - https://github.com/ROCm/TheRock/pull/10071
  - https://github.com/ROCm/rocm-systems/issues/15656
  - https://github.com/ROCm/rocm-systems/pull/15786
  - https://github.com/ROCm/rocm-systems/issues/16097
  - https://github.com/ROCm/rocm-libraries/issues/15578
  - https://github.com/ROCm/rocm-libraries/pull/15586
  - https://github.com/Comfy-Org/ComfyUI/pull/17684
  - https://github.com/Comfy-Org/ComfyUI/pull/17686
  - https://github.com/Comfy-Org/ComfyUI/issues/17659
  - https://github.com/Comfy-Org/ComfyUI/pull/17667
  - https://github.com/Comfy-Org/comfy-kitchen/pull/337
  - https://github.com/ROCm/rocm-libraries/issues/15527
  - https://github.com/ROCm/TheRock/issues/8729
  - https://github.com/Niko1221/Strata/pull/1123
  - https://github.com/Niko1221/Strata/pull/1167
  - https://github.com/ROCm/rocm-libraries/pull/6996
  - https://github.com/ROCm/rocm-libraries/pull/10720
  - https://github.com/ROCm/rocm-libraries/pull/13150
  - https://github.com/ROCm/rocm-libraries/pull/13129
  - https://github.com/ROCm/rocm-libraries/issues/12240
  - https://rocm.docs.amd.com/en/docs-10.1.0/about/release-notes.html
  - https://github.com/ROCm/rocPRIM/issues/778
  - https://github.com/openxla/xla/issues/50464
  - https://github.com/kijai/ComfyUI-WanVideoWrapper/issues/2053
  - https://github.com/ROCm/aotriton/issues/168
  - https://github.com/pytorch/pytorch/issues/200999
  - https://github.com/pytorch/pytorch/commit/fba88a5dd7c53d679cb82fd33cbe084c3d6b3f31
  - https://github.com/ROCm/TheRock/issues/9066
  - https://github.com/Niko1221/Strata/issues/5060
  - https://github.com/ROCm/TheRock/blob/main/docs/rfcs/RFC0008-Multi-Arch-Packaging.md
  - https://github.com/Comfy-Org/ComfyUI/issues/17500
  - https://github.com/ROCm/rocm-libraries/issues/14965
  - https://github.com/ROCm/rocm-libraries/pull/14966
  - https://github.com/ROCm/rocm-libraries/pull/14837
  - https://github.com/ROCm/rocm-libraries/pull/14859
  - https://github.com/ROCm/rocm-libraries/pull/14111
  - https://github.com/ROCm/rocm-libraries/issues/14993
  - https://github.com/ROCm/rocm-libraries/pull/15079
  - https://github.com/ROCm/TheRock/pull/9759
  - https://github.com/ROCm/rocm-libraries/pull/14905
  - https://github.com/ROCm/TheRock/pull/9763
---

# Libraries

Date: **2026-10-13**. Which GEMM or convolution library runs on gfx1030 versus gfx1100. Live dest stays ROCm **7.14.0** ([pin](../pin/README.md)). Nightly library-pin scans are [../log/pin-scans.md](../log/pin-scans.md).

## Who serves the GEMM

```mermaid
flowchart TD
  conv["MIOpen convolution, solver GemmFwdRest"]
  hblt["hipBLASLt"]
  roc["rocBLAS"]
  ck["MIOpen CK grouped-conv library"]
  conv -->|"Linux default in the 10.0.0 wheel report"| hblt
  conv -->|"MIOPEN_GEMM_ENFORCE_BACKEND=1"| roc
  hblt -->|"gfx1030 wheel in that report"| nogfx["TensileLibrary_lazy_gfx1030.dat missing, hipBlasLt error"]
  ck -->|"gfx1030 wheel in that report"| nock["libMIOpenCKGroupedConv_gfx1030.so absent, and no gfx103x solvers"]
  ck -->|"gfx1100 wheel in that report"| yesgfx["libMIOpenCKGroupedConv_gfx1100.so is in the wheel"]
  roc -->|"gfx1030, author report"| tuned["tuned kernels for FP16 to FP16, int8, FP32 to FP32"]
  roc -->|"gfx1030 HS or BS GemmEx, author report"| fb["fallback kernels, about 5 TFLOPS"]
```

### MIOpen `GemmFwdRest` on gfx1030

[TheRock#8729](https://github.com/ROCm/TheRock/issues/8729) (open) started as a missing `libMIOpenCKGroupedConv_gfx1030.so` in the ROCm 10.0.0 `rocm-sdk-device-gfx1030` wheel. The gfx1100 wheel in that report does ship `libMIOpenCKGroupedConv_gfx1100.so`.[^tr8729]

AMD (`BradPepersAMD`, 2026-10-08) reproduced the conv on gfx1030 with those wheels and wrote that the missing CK library is not the failure: the warning prints on runs that pass, and MIOpen has no CK grouped-conv solvers for gfx103x. The failure is `GemmFwdRest`, which handles the conv as one GEMM. On Linux, MIOpen sends that GEMM to **hipBLASLt**, and hipBLASLt has no gfx1030 kernels (`gemm_v2.cpp:346: hipBlasLt error encountered`, and `TensileLibrary_lazy_gfx1030.dat` cannot be read). Default find mode logs the error and falls back to another solver. `MIOPEN_FIND_MODE=FAST` fails at every N tested with `miopenStatusInternalError`. `MIOPEN_GEMM_ENFORCE_BACKEND=1` sends the GEMM to **rocBLAS** and passed in that repro, matching `F.linear`.[^tr8729c]

Workaround on gfx1030: `MIOPEN_GEMM_ENFORCE_BACKEND=1`. Dropping `MIOPEN_FIND_MODE=FAST` also avoided the failure in that comment. No pin change.

### rocBLAS HS/BS on gfx1030

Strata [#1123](https://github.com/Niko1221/Strata/pull/1123) (open) says the rocBLAS installed for gfx1030 (ROCm `10.2.0a20260930`, and ROCm 10.0.0 / rocBLAS 5.6.0) has tuned kernels for FP16→FP16, int8, and FP32→FP32. `hipblasGemmEx` with FP16 or BF16 inputs and FP32 output (HS/BS) hits fallback kernels at about 5 TFLOPS. On an RX 6800, a 12K-token prompt went from 343 tok/s on that default path to 534 tok/s when both inputs were widened to FP32 SGEMM, and to 619 tok/s on the pure FP16 route.[^st1123] Those are the PR author's numbers. On gfx1030, benchmark the GemmEx type combination the fork actually calls.

Strata [#1167](https://github.com/Niko1221/Strata/pull/1167) (open) adds `tools/hip/tune_rocblas` and a per-shape solution-index table (`tools/hip/gfx1030-rocblas-5.6.0.8d1ae90e.txt`) for the FP16 prompt route. On RX 6900 XT, ROCm 10.0.0 / rocBLAS 5.6.0.8d1ae90e, the author's A/B median gain was +13.3% at 833–1084 prompt tokens and +11.1% at 3065–4376 tokens. The 435–540 token bucket was flat (prompt read token by token, no prompt GEMM).[^st1167]

### hipBLASLt on gfx1100

hipBLASLt is the Linux MIOpen GEMM backend in the gfx1030 triage above, and the gfx1100 10.0.0 wheel in that issue does ship the CK grouped-conv library the gfx1030 wheel lacks.[^tr8729][^tr8729c] The 10.1.0 component table lists hipBLASLt 1.4.1 for Instinct, Radeon, and Ryzen without a per-arch exclusion line.[^rn1010]

[rocm-libraries#10720](https://github.com/ROCm/rocm-libraries/pull/10720) (open, updated in the PR text through the gfx11 WMMA case) says TensileLite's automatic LDS pad for gfx10/gfx11 WMMA fp16/bf16 kernels is an even number of instruction widths, so it cannot change bank-conflict parity. The PR says gfx12 is unaffected. It matters for gfx1100 hipBLASLt GEMMs that stage 16-bit WMMA operands through LDS.[^lt10720] gfx1030 has no hipBLASLt kernel file in the 10.0.0 wheel report above.[^tr8729c]

[rocm-libraries#16436](https://github.com/ROCm/rocm-libraries/pull/16436) merged into `develop` on 2026-12-16 at 02:33 UTC (03:33 Europe/Paris) as `c5c87ca578b0`. It is logic YAML only: new Range tables for gfx1100 (`navi31`) and gfx1201 that route the 16 per-GPU bf16 TN weight shapes of Qwen3.5-9B (TP1) and Qwen3.8-27B (TP4) to better existing kernels. The PR says those shapes were missing from the GridBased tables, so some token counts borrowed a kernel up to about 2x slower on gfx1100 and about 2.5x slower on gfx1201. The Range rows match only those exact (N, K) pairs, and no kernel code changed. It is not in therock-10.2 or rocm-7.14.0. gfx1030 is not covered, and hipBLASLt has no gfx1030 kernels in the wheel report above.[^lt16436]

Update 2027-01-01: [rocm-libraries#18678](https://github.com/ROCm/rocm-libraries/pull/18678) (open, filed 2027-01-01) fixes hipBLASLt's Tensile lazy loader, which keeps one process-wide Tensile library chosen from the **first** initialized GPU's architecture. A second device of another arch then gets `NO_ALGO` for every query. The trigger is [TheRock#11024](https://github.com/ROCm/TheRock/issues/11024) (Windows, ROCm 7.2.0, RX 9070 gfx1201 + RX 7900 XT gfx1100 in one process: every bf16 GEMM on the gfx1100 returns no algo in either device order). The bug is in shared host code, so a Linux process that sees both a gfx1030 and a gfx1100 (e.g. V620 + W7800 with no `HIP_VISIBLE_DEVICES` split) can hit the same first-arch-wins selection. For us: keep one GPU architecture per process (`HIP_VISIBLE_DEVICES` / `ROCR_VISIBLE_DEVICES`) until #18678 ships.[^lib18678]

### Tensile `MaxLgkmcnt`

[rocm-libraries#6996](https://github.com/ROCm/rocm-libraries/pull/6996) (open) says Tensile hard-codes `MaxLgkmcnt` to 15. The PR's assembler check accepts `s_waitcnt lgkmcnt(63)` on gfx1100 and rejects `lgkmcnt(64)`. The change touches Tensile asm caps that rocBLAS gfx1030 kernels use.[^ten6996]

### rocKE / hipDNN generic targets

[rocm-libraries#13150](https://github.com/ROCm/rocm-libraries/pull/13150) (merged 2026-10-16 00:05 UTC; not yet in a TheRock pin as of this pass) builds RDNA WMMA SDPA once as `gfx11-generic` (gfx1100, gfx1101, gfx1102, gfx1103, gfx1150, gfx1151, gfx1152, gfx1153) and `gfx12-generic` (gfx1200, gfx1201). The PR does not list gfx1030 or gfx900.[^ke13150] [rocm-libraries#13129](https://github.com/ROCm/rocm-libraries/pull/13129) (open) lets hipDNN kernel descriptors name those generic targets.[^dnn13129] A specific processor id still wins when the caller sets one; the PR says `base_arch_from_target_id()` is unchanged.[^ke13150]

[rocm-libraries#15795](https://github.com/ROCm/rocm-libraries/pull/15795) (merged 2026-12-07 17:52 UTC as `3ac894fdd4fa`) registers per-arch tuned tables for rocKE's general SDPA backward on **gfx1151 and gfx1201** only: 27 entries each (10 at d=64, 17 at d=128), selected and verified on device. The PR says it does not change kernels or emitted IR, and it leaves the gfx942 / gfx950 tables alone. It does not list gfx1030 or gfx1100. The gfx1151 / gfx1201 shards of the backward AOT engine and the per-arch UHD ranker are later work on the same ticket.[^ke15795] Leave for dest; Watch only if a later pin picks up official rocKE backward on those arches.

### Nightly rocBLAS xml wrapper

[rocm-libraries#12240](https://github.com/ROCm/rocm-libraries/issues/12240) (open) says Linux gfx103X rocBLAS nightly shards can be marked failed with zero gtest failures because of the xml wrapper. Open the log before treating a red gfx103X rocBLAS nightly as a kernel regression.[^xml12240]

### hipCUB scan temp-storage alignment

[rocPRIM#778](https://github.com/ROCm/rocPRIM/issues/778) (open) reports that `hipcub::DeviceScan::ExclusiveScan` returns `hipSuccess` and silently wrong sums when `d_temp_storage` is misaligned. On a Radeon Pro W7800 (gfx1100) with ROCm 7.2.0, a pointer offset by 4 bytes failed 14 to 18 of 200 iterations; the same storage rounded up to 256 bytes failed 0 of 200. Every wrong region started on a 1024-element tile boundary, with a whole tile lost or counted twice. The issue notes that CUB on CUDA does not require an aligned temp pointer.[^prim778] If a kernel carves scan scratch out of a larger arena, round the offset to 256 bytes. gfx1030 was not tested in the report.

### rocPRIM / hipCUB compile time on gfx1031-gfx1036

[rocm-libraries#13311](https://github.com/ROCm/rocm-libraries/pull/13311) (merged to `develop` 2026-10-20) changed how rocPRIM drops unused kernel configs. Since then, a device pass for an amdgcn arch that `get_target_arch_from_name` does not list builds **every** config. gfx1031 to gfx1036 were not listed, so hipCUB/rocPRIM radix sort compiled about 5x slower for them, and XLA's sort kernel hit a 900 s compile limit in the JAX nightly on TheRock 10.3 nightlies.[^prim16831] [rocm-libraries#16831](https://github.com/ROCm/rocm-libraries/pull/16831) (merged 2026-11-27 03:49 UTC) adds gfx1031-gfx1036 to the arch enum and maps them to `gen::rdna2`. It supersedes [#16649](https://github.com/ROCm/rocm-libraries/pull/16649), whose fallback-only approach made a `gfx10-3-generic` build abort at run time on a gfx1030 device.[^prim16831] For us: gfx1030 itself was already listed. The change matters for RDNA2 variants (RX 6700/6600-class gfx1031/gfx1032) and for fat builds that list them. rocm-7.14.0 (2026-07-16) predates #13311; which TheRock releases carry #13311 without #16831 was not checked.

### XLA on gfx1030

[openxla/xla#50464](https://github.com/openxla/xla/issues/50464) (open) says `gfx1030` is in XLA's supported list but `has_hipblaslt()` is false for it, and the GEMM rewriter no longer falls back to rocBLAS. The reporter measured on MI100 (gfx908): fp64 dots fail to compile, and fp16/fp32 dots run as Triton fusions at about 16% of rocBLAS speed. The gfx1030 claim comes from the same code path, not a gfx1030 run.[^xla50464] This matches the gfx1030 hipBLASLt gap above; JAX matmuls on V620 need a measurement before anyone relies on them.

### PyTorch SDPA at head_dim > 256 on gfx11

[ComfyUI-WanVideoWrapper#2053](https://github.com/kijai/ComfyUI-WanVideoWrapper/issues/2053) (open): on gfx1100 (RX 7900 XTX, torch 2.13.0), `F.scaled_dot_product_attention` with head_dim 384 still dispatches to AOTriton's fused kernels. With aotriton 0.13.x (the ROCm 10.0.0 stable wheel and 10.1/10.2 nightlies) the result is silently wrong: relative error about 1.1 against the MATH backend, all values finite, so NaN or Inf checks miss it. With aotriton 0.14.50 in the ROCm 10.1.0 stable wheel the call fails with `hipErrorProfilerNotInitialized`. head_dim 64, 128, 192 and 256 were correct on every build. The working guard routes head_dim > 256 to `SDPBackend.MATH`.[^wan2053] An AOTriton maintainer wrote in April that head_dim > 256 is disabled on purpose on all gfx11, because of LDS and register-file limits and Triton codegen trouble at `BLOCK_DMODEL=512`, and would be revisited later.[^aot168]

[pytorch#200999](https://github.com/pytorch/pytorch/issues/200999) (closed 2026-10-15) reproduced the same silent error on an RX 7900 XT with plain `F.scaled_dot_product_attention`. A PyTorch maintainer wrote that mainline already has the fix, commit `fba88a5dd7c5` ("Cap SDPA head dim at 256 on gfx11xx for AOTriton 0.11 and later"), that 2.14.1 missed it, and that it will ship in PyTorch 2.15.[^pt200999][^ptfba88a5]

[TheRock#10071](https://github.com/ROCm/TheRock/pull/10071) (merged 2026-11-19) adds `TestSDPA::test_large_head_dim` (head_dim 288, 320, 384, 512 in FP16 and BF16 against a CPU FP32 reference) to TheRock's PyTorch wheel smoke tests. Its description says ROCm/pytorch backported the cap to release/2.12, 2.13 and 2.14 on 2026-10-16. On gfx1151 it measured wrong values with torch 2.12.0+rocm7.14.1 (AOTriton 0.13.50) and 2.14.0a0+rocm7.15.0a20260711 (AOTriton 0.12.1), the profiler error with 2.14.0+rocm10.2.0a20261015, and correct results from 2.14.0+rocm10.2.0a20261017 onward and on 2.15/2.16 rocm10.3.0a20261117 nightlies (AOTriton 0.15.0). It ran only on gfx1151, not gfx1100.[^therock10071]

For gfx1100 code that calls torch SDPA on a 2.14.x or older wheel built before that backport, add that guard for head_dim > 256 rather than trusting the dispatcher. Which SDPA backend gfx1030 gets at that size was not checked this pass (unsourced).

### PyTorch nightly wheels and gfx900

[TheRock#9066](https://github.com/ROCm/TheRock/issues/9066) (open, filed 2026-10-16) says the multi-arch PyTorch nightly wheel builds fail, so no nightly wheels are produced. PyTorch commit `31a88272c8` (pytorch#200307, a CK-Tile group GEMM backend) compiles `ck_tile_group_gemm.hip` for every arch in `PYTORCH_ROCM_ARCH`, including gfx900, gfx906, gfx90c and gfx1010-1012, and CK-Tile's `get_compiler_target()` returns void for those.[^tr9066] This is a build break on the nightly line, not a 7.14.0 dest change. Anyone building PyTorch from source for gfx900 after that commit should expect the same failure until it is gated.


### kpack: bundled math libraries lose their device code

ROCm installs that use kpack split device code out of the libraries into `<rocm>/.kpack/*_lib_<arch>.kpack` archives. [Strata#5060](https://github.com/Niko1221/Strata/issues/5060) (open, filed 2026-11-03, gfx1100) shows that the bundled `librocblas.so.5`, `libhipblaslt.so.1` and `librocsolver.so.0` then carry an empty `.hip_fatbin` and a `.rocm_kpack_ref` path relative to the library, such as `../.kpack/blas_lib_@GFXARCH@.kpack`. When an app copies those libraries into its own folder without the `.kpack` archives, most calls still work through the Tensile files, but the first kernel rocBLAS keeps in its own fat binary fails with `hipErrorInvalidKernelFile`, and `AMD_LOG_LEVEL=1` prints "Could not find device type specific kpack code objects".[^st5060] The packaging design is in TheRock's [RFC0008](https://github.com/ROCm/TheRock/blob/main/docs/rfcs/RFC0008-Multi-Arch-Packaging.md).[^rfc0008]

For our own containers or fork builds on a kpack ROCm (Strata's report uses `/opt/rocm/core-10.1`), copy the matching `.kpack` archives next to the bundled libraries at the same relative path, or link against the system ROCm instead of vendoring the libraries. Run one rocBLAS call outside the Tensile path in a smoke test, because the failure only appears on the first such kernel. Whether our 7.14.0 dest images use kpack was not checked this pass (unsourced).

To see which archive is missing, run with `AMD_LOG_LEVEL=4` and `ROCM_KPACK_DEBUG=1`. At the default log level the HIP runtime names neither the archive nor the paths it searched. With both switches the kpack loader prints the expanded pattern, such as `../.kpack/blas_lib_@GFXARCH@.kpack` → `blas_lib_gfx11-generic.kpack`, then `blas_lib_gfx1100.kpack`, and each "archive not found".[^sys16097] The pattern is resolved from the library's own directory, so in a flat app folder it points at the parent directory. [rocm-systems#16097](https://github.com/ROCm/rocm-systems/issues/16097) (open, filed 2026-11-18) asks for a default-level message.[^sys16097]

[rocm-systems#15656](https://github.com/ROCm/rocm-systems/issues/15656) is a second kpack failure, in the splitter rather than the install. The wheel splitter numbered the TOC entries of a multi-TU binary per architecture, while clr looks them up by the global TU index. When one TU has no code for an architecture, every later TU on that architecture resolves to the wrong code object or to none (`Cannot find Symbol` or `hipErrorInvalidImage`). The issue lists gfx900/906/908, gfx10 and gfx11 as affected in current PyTorch nightly wheels: `AsyncMM.hip` has no code for them, so the gloo kernels after it are one entry off. With `USE_ROCM_CK_SDPA_GFX11=ON` (TheRock#9902) about 1850 CK TUs sit behind that gap on gfx11, and the first CK SDPA call aborts.[^sys15656] The fix, [rocm-systems#15786](https://github.com/ROCm/rocm-systems/pull/15786), keys entries by source bundle index and merged 2026-11-19 07:15 UTC.[^sys15786] At 2026-11-19 ~10:40 Paris, TheRock main (`3e427d5d4887`) still pinned rocm-systems `b0ea07182e28`, 74 commits behind the fix merge (`a3b0717fc873`), so torch nightlies built before the next rocm-systems bump still carry the bug. Do not judge a gfx1100 CK SDPA trial (TheRock#10047) or a gloo failure on gfx1030/gfx900 from a wheel built before that bump. The fix is on the splitter side, so only kpack-split wheels are affected, not our 7.14.0 dest (unsourced: dest packaging not checked).

### Non-contiguous batched GEMM operands on gfx1030

[ComfyUI#17500](https://github.com/Comfy-Org/ComfyUI/issues/17500) (open, filed 2026-11-03) measured `baddbmm` on an RX 6800 XT (gfx1030, PyTorch 2.13.0+rocm10.0.0) with a strided, non-contiguous key. One attention call at 32,760 tokens took 16.37 s as-is and 1.56 s after `key.contiguous()`, with unchanged output; at 20,280 tokens it went from 0.88 s to 0.53 s.[^cf17500] The report also notes that gfx1030 has no AOTriton SDPA kernels, so PyTorch SDPA falls back to MATH there.[^cf17500] Which rocBLAS or hipBLASLt path the strided layout lands on was not isolated in the report. In HIP-side code that feeds batched GEMMs from permuted views on gfx1030, make the operand contiguous and time both layouts before trusting the library to handle the stride.

### MIOpen dilated fp32 Conv1d on RDNA

[rocm-libraries#14965](https://github.com/ROCm/rocm-libraries/issues/14965) (open, filed 2026-11-03) reports that on RDNA an fp32 forward 1D convolution with dilation > 1 has only two applicable MIOpen solvers, `ConvDirectNaiveConvFwd` and `GemmFwdRest`. Find picks the naive one (10x to 23x slower than `GemmFwdRest` on the reported gfx1151 and gfx1201 shapes), and with `MIOPEN_DEBUG_CONV_DIRECT_NAIVE_CONV_FWD=0` the convolution fails with "No suitable algorithm was found".[^mi14965] The fix PR [rocm-libraries#14966](https://github.com/ROCm/rocm-libraries/pull/14966) (open) says CK rejects fp32 convolutions on gfx11/gfx12 and `GetWorkSpaceSizeGEMM()` returns 0 for dilation > 1, so PyTorch never gives `GemmFwdRest` a workspace. It adds a tiled HIP direct solver, `ConvHipDirectConv1dFwd`, whose applicability list includes `gfx103X`, but the PR says it was not run on gfx10 or gfx110X hardware.[^mi14966] Until it lands, expect dilated fp32 Conv1d (audio vocoders and decoders) to run on the naive kernel on gfx1030 and gfx1100 as well (inferred from the gfx103X/gfx110X applicability list, not measured).

### hipBLASLt FP64/FP32 emulation (Ozaki) on RDNA 3 and later

[rocm-libraries#14837](https://github.com/ROCm/rocm-libraries/pull/14837) (open) enables hipBLASLt's fixed-point FP64 and FP32 emulation (Ozaki Scheme II), previously MI350X/MI355X only, on RDNA 3, RDNA 3.5 and RDNA 4 targets. It adds a measured chip row for the Radeon PRO W7800 (`0x745e`, gfx1100) and per-target arithmetic-intensity thresholds for gfx1100/1101/1102, gfx1150/1151/1152 and gfx1200/1201; a device with neither row is never emulated.[^lt14837] gfx1030 is not in the list, so on RDNA2 FP64 GEMMs stay native.[^lt14837] Kernel side is [rocm-libraries#14859](https://github.com/ROCm/rocm-libraries/pull/14859) (open).[^lt14859]

### hip-kernel-provider FlyDSL kernels skip gfx103X

[rocm-libraries#14111](https://github.com/ROCm/rocm-libraries/pull/14111) (merged 2026-10-30) adds prebuilt FlyDSL code objects to hipDNN's hip-kernel-provider: RMSNorm forward/backward for gfx11-generic, gfx12-generic and CDNA, and RDNA SDPA forward and decode engines for gfx11-generic and gfx12-generic only.[^hkp14111] gfx1030 gets none of these engines, so on RDNA2 hipDNN RMSNorm and SDPA fall through to other providers.

### hipBLASLt gfx1100: long-k fp16 GEMMs never split k

[rocm-libraries#14993](https://github.com/ROCm/rocm-libraries/issues/14993) (open, filed 2026-11-03) reports that on gfx1100, for fp16 GEMMs with `HIPBLAS_COMPUTE_32F`, transA=T, transB=N, a small output and a long k, every algorithm the heuristic returns is unsplit. Measured on a Radeon Pro W7800, the same on ROCm 10.1.0 (hipBLASLt 1.4.1) and the 10.3.0a20261103 nightly (hipBLASLt 1.5.0): at 16 x 2 output the error is 0.57, 2.44 and 8.34 fp16 ulp at k = 2^16, 2^18 and 2^20, and all 32 returned algorithms report a workspace size of 0.[^lt14993] Forcing split-k with `hipblaslt_ext::GemmTuning::setSplitK` on the same kernel brings that case to 0.63 ulp at 16 splits or more and from 2294 us to about 50 us at 64 splits; the issue attributes the error to accumulating the whole k chain in the WMMA accumulator, and says `torch.matmul` inherits it.[^lt14993] For gfx1100 reductions with very long k (for example long-sequence dot products), force split-k or accumulate in fp32 outside hipBLASLt until this is fixed. gfx1030 was not measured.

### hipBLASLt fp32 GEMM on gfx1100 is about 8x below rocBLAS

[rocm-libraries#16488](https://github.com/ROCm/rocm-libraries/issues/16488) (open, filed 2026-11-21 by the AMD Radeon Cloud team) measured square `torch.matmul` on a Radeon PRO W7900D (gfx1100). fp32 through hipBLASLt, PyTorch's default ROCm BLAS backend, reached 2.5 / 2.6 / 2.6 / 1.3 TFLOPS at N = 1024 / 2048 / 4096 / 8192. rocBLAS reached 11.7 / 19.4 / 20.6 / 20.3, and TunableOp reached 14.3 to 22.1. bf16 and fp16 through hipBLASLt were fine (25 to 60 TFLOPS). The numbers were the same within 4% on PyTorch 2.13.0+rocm10.0.0 and 2.10.0+rocm7.2.4, and `allow_tf32=True` changed nothing. The issue calls fp32 on gfx11 a known limitation and asks hipBLASLt or PyTorch to route fp32 to rocBLAS by default. Workarounds it lists: `torch.backends.cuda.preferred_blas_library("cublas")` (rocBLAS on ROCm), `TORCH_BLAS_PREFER_HIPBLASLT=0`, or `PYTORCH_TUNABLEOP_ENABLED=1`.[^lt16488] For gfx1100 tools and benchmarks that run fp32 GEMMs (reference checks, fp32 baselines, fp32 heads), force rocBLAS or TunableOp and say which one the result used. gfx1030 is not affected in the same way: hipBLASLt has no gfx1030 kernels, so those GEMMs already go to rocBLAS (see above).

### MIOpen FP16 Winograd returns inf on gfx1100

[rocm-libraries#16595](https://github.com/ROCm/rocm-libraries/issues/16595) (open, filed 2026-11-23) reports that MIOpen's FP16 Winograd forward convolution returns inf or NaN for inputs whose exact result is well inside the FP16 range. On a Radeon PRO W7800 (gfx1100), Winograd is the default solver for a 512-channel 3x3 conv at 64x64. With TheRock 10.2.0a20261022 and PyTorch 2.16.0a0, inputs of magnitude 30000 (exact output max 3360) gave inf in every output with the default `ConvWinoFuryRxS<2-3>`. `MIOPEN_DEBUG_AMD_WINOGRAD_FURY_RXS_F2X3=0` stayed finite at 30000 but gave inf at 40000. `MIOPEN_DEBUG_CONV_WINOGRAD=0` stayed finite at both, with the smallest error. On gfx950 the default solver is not Winograd and stays finite.[^mi16595] For FP16 conv workloads on gfx1100 (vision encoders, diffusion) that see sudden inf with large activations, retry with `MIOPEN_DEBUG_CONV_WINOGRAD=0` before you suspect the model. gfx1030 was not tested.

### hipBLASLt uniform summation order off by default on gfx11*/gfx120*

[rocm-libraries#15079](https://github.com/ROCm/rocm-libraries/pull/15079) (merged 2026-11-05, commit `ab45d0bba4f1`) defaults `uniform_summation_order` to 0 when `gcnArchName` contains `gfx11` or `gfx120`, because USO disables StaggerU and slowed some RDNA GEMMs after #14010 (bf16 / `F.linear` reports up to ~1.9×). Explicit settings still override; non-RDNA stays default-on.[^lt15079] **gfx1030 is not in that arch check**, so RDNA2 keeps the previous default. **In TheRock tip** as of 2026-11-06 ~13:53 Europe/Paris: TheRock [#9759](https://github.com/ROCm/TheRock/pull/9759) merged libraries `98e132f` → `37f616f` (main `be87ca4970ff`); ancestry check shows `ab45d0bb` is an ancestor of `37f616f`.[^tr9759] Sibling bumps #9769 / #9781 closed unmerged (superseded). Dest stays 7.14.0 — tip Watch for gfx1100 nightlies that rebuild on this pin.


### MIOpen gfx103X WrW tolerance in tip pin

[rocm-libraries#14905](https://github.com/ROCm/rocm-libraries/pull/14905) (merged 2026-11-04, commit `a2b512b2`) adds a gfx103X `SetTolerance` for `ConvHipImplicitGemmV4R1WrW` so TheRock's gfx103X nightly no longer fails ROCM-23567 on a default `1.0` tolerance. The PR calls it a test calibration gap, not a product defect.[^mi14905] In TheRock libraries pin `37f616f` via [#9759](https://github.com/ROCm/TheRock/pull/9759) as of 2026-11-06.[^tr9759]


### No INT8 `torch._int_mm` on gfx1030 through hipBLASLt

[ComfyUI#17659](https://github.com/Comfy-Org/ComfyUI/issues/17659) (open, filed 2026-11-10) reports that INT8 models fail on an RX 6900 XT (gfx1030, ROCm 7.2) with `HIPBLAS_STATUS_INVALID_VALUE` from `hipblasLtMatmulAlgoGetHeuristic` inside `torch._int_mm`, while the bf16 variant of the same model runs.[^cf17659] The fix PR [ComfyUI#17667](https://github.com/Comfy-Org/ComfyUI/pull/17667) (open) says PyTorch's ROCm wheels ship hipBLASLt without INT8 Tensile kernels for RDNA2 and older, and routes INT8 linears through comfy-kitchen's Triton backend instead. On an RX 6800 (gfx1030, ROCm 7.2, torch 2.14.1) it reports about 39 TOPS for the Triton INT8 GEMM at N=4096 against about 7 TF/s for the bf16 fallback, and 19.7 s to 8.7 s per step on one Qwen Image 2.1 INT8 forward.[^cf17667] A SIMT INT8 GEMM for GPUs without matrix cores is proposed in [comfy-kitchen#337](https://github.com/Comfy-Org/comfy-kitchen/pull/337) (open).[^ck337] For our forks: on gfx1030, do not expect `torch._int_mm` or hipBLASLt INT8 to work; use a Triton or hand-written HIP INT8 GEMM and check it against a dequantized reference.

### MIOpen naive-solver timeout still stalls PyTorch

[rocm-libraries#15527](https://github.com/ROCm/rocm-libraries/issues/15527) (open, filed 2026-11-11) reports that MIOpen's `TryNaiveWithTimeout` stops waiting on the naive convolution kernel during Find but does not cancel it, and PyTorch's `emptyCache()` after each Find calls `hipFree`, which synchronizes the device, so the host thread stalls until the naive kernel finishes. It was measured on a Radeon PRO W7800 (gfx1100) with ROCm 10.1.0 in Kokoro-82M TTS with variable lengths.[^mi15527] Fix PRs [rocm-libraries#15532](https://github.com/ROCm/rocm-libraries/pull/15532) and [#15548](https://github.com/ROCm/rocm-libraries/pull/15548) are open. This compounds the naive-solver fallback above: with variable-length audio convolutions on RDNA, a warm user DB or fixed shapes avoids repeated Find.

### hipDNN RDNA decode attention: NaN on lowest-value bf16 masks

[rocm-libraries#15578](https://github.com/ROCm/rocm-libraries/issues/15578) (open, filed 2026-11-11) reports that the hip-kernel-provider's RDNA split-KV decode attention kernel (`hipkernel:Gfx1151WmmaAttentionDecode`, rocKE) returns NaN with no error when an additive bf16 or f32 mask uses the dtype's lowest finite value instead of `-inf`, as Hugging Face masks do with `torch.finfo(dtype).min`, and every key in a wave's first 16-key tile is masked (for example with left padding). fp16 masks and `-inf` masks are not affected. It reproduced on gfx1100 and gfx1201, and the issue says the dispatcher also sends many short prefills (most with Sq ≤ 64) to this kernel.[^dnn15578] The fix [rocm-libraries#15586](https://github.com/ROCm/rocm-libraries/pull/15586) (merged into `develop` 2026-11-16 03:57 UTC as `05d0e5cd8bc6`; not in any release yet) says the kernel ships only for gfx1100–1103, gfx1150–1153, gfx1200 and gfx1201, so gfx1030 never reaches it.[^dnn15586] For our forks on gfx1100: if hipDNN serves SDPA, pass `-inf` masks or check bf16 padded batches for NaN until a ROCm build that includes `05d0e5cd8bc6` is the pin.

### ck-tile FMHA: 16-row paged KV on gfx1100 split-KV

[rocm-libraries#12343](https://github.com/ROCm/rocm-libraries/pull/12343) (merged 2026-12-03 02:28 UTC as `db06da3ca534`) adds a `bn0=32` split-KV tile for gfx1100 hdim128 so a 16-row page can be served, plus a pipeline path that merges a K/V tile that straddles one page block. The PR says vLLM allocates its KV cache in 16-row blocks, and that paged split-KV previously required the page to hold a whole K/V tile (smallest tile `kN0 = 64`; the runner rejected a `page_block_size` that was not a multiple of 128). The new tile and the runner relaxation are restricted to gfx1100. The page-alignment predicates and a dispatcher combine-matching change apply to every architecture. The PR calls this a capability rather than a performance win, and notes that small pages cost throughput.[^ck12343] It is on rocm-libraries `develop` only. The latest TheRock libraries bump, [#10428](https://github.com/ROCm/TheRock/pull/10428) (merged 2026-12-03 01:25 UTC, `20cf082` → `ac951eb`), landed before this merge, so TheRock tip does not include it yet.[^tr10428] Not in therock-10.2 or rocm-7.14.0. Live dest stays 7.14.0. gfx1030 does not get the new tile.

### ComfyUI picks FP32, not FP16, on GPUs without BF16

Two open ComfyUI PRs filed 2026-11-11 say that models whose `supported_inference_dtypes` list only BF16 and FP32 fall through to FP32 on GPUs without BF16 ("RDNA2 and older"), and that `--fp16-unet` was the only way to get FP16. On a 16 GB gfx1030 with ROCm 7.2 they measure FP16 against FP32 at 7.06 vs 7.78 s/it for MOSS-Image and 5.06 vs 6.23 s/it for Qwen Image 2.1, with no NaN or Inf at 1024² to 2048².[^cf17684][^cf17686] For our forks: on gfx1030, check which dtype the app actually selected before benchmarking, and keep an FP16 path with a residual clamp where activations approach the FP16 range.

### Host OpenBLAS in the ROCm torch wheels stalls CPU work

[TheRock#10499](https://github.com/ROCm/TheRock/issues/10499) (open, filed 2026-12-04) reports that the ROCm PyTorch wheels run ordinary CPU ops 15x to 60x slower than stock CPU torch. The cause given is the host OpenBLAS that TheRock ships as `_rocm_sdk_core/lib/host-math/lib/librocm-openblas.so.0`: `third-party/host-blas` sets no threading option, so OpenBLAS runs its own pthreads pool (one thread per CPU) next to PyTorch's OpenMP pool, also one per CPU. One `aten::sub` took 4 ms instead of 18 µs. Seen with `torch 2.13.0+rocm7.14.0`; the reporter says `2.14.0+rocm10.1.0` ships the same configuration. The measurements are from a Ryzen AI Max+ 395 (gfx1151 APU), but the problem is host-side and does not depend on the GPU. A TheRock maintainer called it worth fixing. Fix PR [TheRock#10500](https://github.com/ROCm/TheRock/pull/10500) (open) builds the host OpenBLAS with `USE_OPENMP`.[^tr10499]

For us: the fork's harness puts `$SITE/_rocm_sdk_core/lib/host-math/lib` on `LD_LIBRARY_PATH` (see [runtime/pinned-host-mlock-hwq.md](../runtime/pinned-host-mlock-hwq.md)), so this OpenBLAS is the one that loads. Whether the live `torch 2.12.0+rocm7.14.0` image has the same pthreads build was not checked. This matters for CPU-side work in the same process (CPU MoE offload such as ktransformers, host sampling, tokenizer or pre/post-processing in torch). The issue says `OMP_NUM_THREADS=16` on a 32-thread CPU (OpenBLAS also reads it) made the stall go away. `OPENBLAS_NUM_THREADS=1` is the usual way to keep OpenBLAS off the cores torch uses, but it is untested here. Measure before setting either in a serving image.

### llama.cpp HIP on RDNA2: MMVQ to MMQ crossover at 7 columns

[llama.cpp#34209](https://github.com/ggml-org/llama.cpp/pull/34209) (merged 2026-12-10 00:14 Paris) moves Q4_K and Q5_K on RDNA2 from MMVQ to MMQ from 7 columns (`ne11 >= 7`). The old crossover was 8. At 7 and 8 columns MMVQ decodes the K-quant blocks again for every column. On one RX 6600M (gfx1032 run as gfx1030 with `HSA_OVERRIDE_GFX_VERSION=10.3.0`, ROCm 6.4.4), aggregate decode at 8 sequences improved 13-64% (Qwen2.5-Coder 7B Q4_K_M 98.95 to 162.58 t/s). Batch 1-6 and other quant types did not change. `test-backend-ops -o MUL_MAT` passed 2883/2883. The author notes that small matrices such as the 256-row K/V projections are slower with MMQ, and only the whole-model number goes up. It is untested on a 72-CU part (V620, RX 6800/6900). Take it for a gfx1030 llama.cpp baseline at 7-8 concurrent sequences. For our own W4 decode kernels, the lesson is the same: past about 6 columns, dequantize once and reuse, instead of dequantizing once per column.

Watch: [llama.cpp#34217](https://github.com/ggml-org/llama.cpp/pull/34217) (open) adds a half-warp row split to the RDNA2 `mul_mat_vec_q_moe` kernel when a row is shorter than half a warp. An example is IQ3_S / IQ3_XXS at K = 512, the Qwen4-35B-A3B `ffn_down_exps` shape, where lanes 16-31 sat idle. On an RX 6800 (gfx1030, ROCm 7.2.2) it is 1.28-1.52x faster for n = 1-3. The same idle-lane trap applies to any Wave32 MoE mat-vec with short K.

### AOTInductor multi-arch packages build Triton kernels at -O0

With `aot_inductor.emit_multi_arch_kernel=True` on ROCm, AOTInductor recompiles each Triton kernel from LLVM IR with `clang` and passes no `-O` flag, so the AMDGPU backend runs at `-O0`. Results are correct, but packages run 1.2x to 15x slower than single-arch packages and often slower than eager. There is no warning ([pytorch#208377](https://github.com/pytorch/pytorch/issues/208377), measured on gfx90a with torch 2.17.0a0+rocm10.3.0a20261203). The cause is in `torch/_inductor/rocm_multiarch_utils.py`, so it is not arch-specific. Fix PR [pytorch#208468](https://github.com/pytorch/pytorch/pull/208468) adds `-O3`. It landed on pytorch main as `ba2a0570` on 2026-12-10 (20:29 Europe/Paris), so only nightlies after that date have it. For us: package one AOTI model per arch (gfx1030, gfx1100, gfx900) with the flag off until a torch we ship contains `ba2a0570`. The live 2.12.0+rocm7.14.0 image does not.

### Inductor autotune: duplicate MFMA-only candidates on RDNA

On archs without MFMA (RDNA3/4, gfx906), Inductor's mm and flex autotune lists tried `matrix_instr_nonkdim` 0 and 16, and flex decode also tried `kpack` 1 and 2. Triton ignores these options there, so each pair compiled to identical code (`.text` checked on gfx1100, ROCm 10.1) and was benchmarked twice. [pytorch#208214](https://github.com/pytorch/pytorch/pull/208214) adds `mfma_supported()` (gfx908, gfx90a, gfx942, gfx950). PyTorch lands merges through its bot, so GitHub shows the PR as closed rather than merged; issue [#207411](https://github.com/pytorch/pytorch/issues/207411) closed as completed on 2026-12-08. gfx1030 and gfx900 have no MFMA either, so the same rule applies to them. Older torch spends about twice the needed max-autotune time on RDNA. That costs time, not correctness.

### MIOpen `ConvHipImplicitGemmV4R1Fwd`: wrong FP16 conv forward on gfx1030

[rocm-libraries#17748](https://github.com/ROCm/rocm-libraries/issues/17748) (open, filed 2026-12-13) reports wrong FP16 `Conv2d` forward output on an RX 6900 XT (gfx1030) with MIOpen 3.5.1, 3.6.0 and 3.6.2 (each bundled with a PyTorch build). With `torch.backends.cudnn.benchmark = True` (which makes PyTorch ask MIOpen for NORMAL Find) and an empty user DB, MIOpen picked `ConvHipImplicitGemmV4R1Fwd` for all three tested 5x1 stride-3 shapes, and the NRMSE against an FP32 CPU reference was 0.44 to 0.77. With `MIOPEN_FIND_MODE=NORMAL` and `benchmark = False`, two of the three shapes were still wrong. With `MIOPEN_DEBUG_CONV_IMPLICIT_GEMM_HIP_FWD_V4R1=0`, MIOpen picked `GemmFwdRest` and NRMSE was 0.000208 on every shape and stack. For gfx1030 FP16 conv paths (vision patch embeds, audio front ends), set `MIOPEN_DEBUG_CONV_IMPLICIT_GEMM_HIP_FWD_V4R1=0` or check conv outputs against a reference before trusting them. The report does not cover gfx1100 or ROCm 7.14.0 by name.

Update 2027-01-01: fix PR [rocm-libraries#18628](https://github.com/ROCm/rocm-libraries/pull/18628) (open, filed 2026-12-30) says `ConvHipImplicitGemmV4R1Fwd` and `ConvHipImplicitGemmV4R1WrW` have two silent FP16/BF16 bugs. The one behind #17748: forward weight reads are vectorized along E = C/EPack×Y×X in up to 4 elements, but only Y×X elements are contiguous, so when the vector length does not divide Y×X (3×3, 5×1, …) a read crosses into the next filter's input channel. The fix uses a vector length that divides Y×X, as the backward-weights solver already does. The PR says these solvers run on gfx8, gfx90X and gfx103X (not gfx94X/gfx950), so **gfx900 is exposed too**; the fixes are split out of #5462, which also enables the solvers on gfx120X. Not merged, in no release: keep `MIOPEN_DEBUG_CONV_IMPLICIT_GEMM_HIP_FWD_V4R1=0` (verified in #17748) for FP16/BF16 conv forward on gfx1030 and gfx900, and check V4R1 WrW FP16/BF16 weight gradients against a reference.[^lib18628]

### MIOpen `ConvHipBwdWrW53`: NaN in FP32 weight gradients on gfx1030

[rocm-libraries#17749](https://github.com/ROCm/rocm-libraries/issues/17749) (open, filed 2026-12-13, same reporter and RX 6900 XT, torch 2.11.0+rocm10.0.0, MIOpen 3.6.0) reports that NORMAL Find with an empty find-db picks the WrW53 solver for most FP32 1-D weight-gradient problems, and dW held NaN in 15 of 34 fresh-cache runs. The kernel binaries were byte-identical across runs. A follow-up links NaN to an idle gap (`time.sleep` of 0.05 s or more) between forward and backward. The cause is unknown. This is training-only, so it is a Leave for inference, but it is a second gfx1030 MIOpen correctness report in one day.

Update 2026-12-16: [rocm-libraries#17934](https://github.com/ROCm/rocm-libraries/pull/17934) (open, filed 2026-12-15) gives the root cause. The last work-item of each row reads past `MLO_LCL_SZ`, the part of LDS the kernel zeroes, when the width is not a multiple of `MLO_IN_TILE0` (example: width 3200, 1x3 filter reads index 3212 of 3202). Stale LDS times a zero output pixel is harmless unless the stale value is NaN or Inf, which explains the run-to-run flakiness. The fix reserves and zeroes the extra elements in both the plain and grouped WrW53 kernels. It also widens the solver's name check from `gfx103` to `gfx10`. Tested on gfx1010 only: 0 of 32 shapes NaN after the fix versus 14 of 32 (fp32) before, with LDS pre-filled with NaN. Not merged, so keep avoiding WrW53 for FP32 weight gradients on gfx1030 until a release carries it. (Update 2026-12-25: [rocm-libraries#17934](https://github.com/ROCm/rocm-libraries/pull/17934) **merged 2026-12-22**, closing #17749; still on `develop` only, not in any release yet.)

### hipBLASLt: FP32 GEMM on gfx1100 is ~8x slower than rocBLAS

[rocm-libraries#16488](https://github.com/ROCm/rocm-libraries/issues/16488) (open, updated 2026-12-25) and [pytorch#211094](https://github.com/pytorch/pytorch/pull/211094) (open, 2026-12-25): PyTorch defaults to hipBLASLt on `gfx1100`, where FP32 GEMMs reach only **1.3–2.6 TFLOPS** vs **~20 TFLOPS** on rocBLAS (bf16/fp16 are unaffected at 51–60 TFLOPS). PyTorch PR #211094 routes default FP32 `mm`/`bmm`/`addmm` on `gfx1100` back to rocBLAS while keeping fp16/bf16 on hipBLASLt. Workaround until landed: set `TORCH_BLAS_PREFER_HIPBLASLT=0` for FP32-heavy workloads on W7800 / 7900 XTX.

### Tensile: no WMMA fp16-in, fp32-out GEMM on gfx1100

[rocm-libraries#17731](https://github.com/ROCm/rocm-libraries/issues/17731) (open, filed 2026-12-12) reports that on an RX 7900 XTX (gfx1100, ROCm 10.2 from source) rocBLAS/Tensile has no `V_WMMA_F32_16X16X16_F16` solution with fp32 output. `gemm_ex` with fp16 inputs and fp32 C/D (m=28672, n=5670, k=5376) ran a VALU-only kernel at about 12 TFLOPS, while fp16 output reached about 60 TFLOPS with WMMA. A comment says gfx12 cross-dispatches to hipBLASLt, which has coverage there, but gfx1100 does not. For gfx1100 GEMMs that need fp32 output, use fp16 output with an fp32 compute type, or call hipBLASLt and time it, instead of trusting rocBLAS `gemm_ex`. gfx1030 has no WMMA, so this does not apply to it.

## Sources

[^tr8729]: TheRock#8729, open, issue body (wheel contents, gfx1030 vs gfx1100). https://github.com/ROCm/TheRock/issues/8729
[^tr8729c]: TheRock#8729 comment by `BradPepersAMD`, 2026-10-08. https://github.com/ROCm/TheRock/issues/8729
[^st1123]: Strata#1123, open. https://github.com/Niko1221/Strata/pull/1123
[^st1167]: Strata#1167, open. https://github.com/Niko1221/Strata/pull/1167
[^rn1010]: ROCm Core SDK 10.1.0 release notes, component table, dated 2026-10-05. https://rocm.docs.amd.com/en/docs-10.1.0/about/release-notes.html
[^lt10720]: rocm-libraries#10720, open. https://github.com/ROCm/rocm-libraries/pull/10720
[^ten6996]: rocm-libraries#6996, open. https://github.com/ROCm/rocm-libraries/pull/6996
[^ke13150]: rocm-libraries#13150, open. https://github.com/ROCm/rocm-libraries/pull/13150
[^dnn13129]: rocm-libraries#13129, open. https://github.com/ROCm/rocm-libraries/pull/13129
[^xml12240]: rocm-libraries#12240, open. https://github.com/ROCm/rocm-libraries/issues/12240
[^prim778]: rocPRIM#778, open. https://github.com/ROCm/rocPRIM/issues/778
[^xla50464]: openxla/xla#50464, open. https://github.com/openxla/xla/issues/50464
[^wan2053]: ComfyUI-WanVideoWrapper#2053, open, issue body and build table. https://github.com/kijai/ComfyUI-WanVideoWrapper/issues/2053
[^pt200999]: pytorch#200999, closed 2026-10-15; `xinyazhang` and `naromero77amd` comments. https://github.com/pytorch/pytorch/issues/200999
[^therock10071]: ROCm/TheRock#10071, merged 2026-11-19 16:15 UTC (commit 3a449c0e6ba8; backport date and gfx1151 result table in the PR description). https://github.com/ROCm/TheRock/pull/10071
[^ptfba88a5]: pytorch commit `fba88a5dd7c5`, committed 2026-08-28 (#194280). https://github.com/pytorch/pytorch/commit/fba88a5dd7c53d679cb82fd33cbe084c3d6b3f31
[^tr9066]: TheRock#9066, open. https://github.com/ROCm/TheRock/issues/9066
[^aot168]: ROCm/aotriton#168, open, `xinyazhang` comments 2026-04-25 and 2026-04-28. https://github.com/ROCm/aotriton/issues/168
[^sys15656]: rocm-systems#15656, closed 2026-11-19 07:15 UTC (per-arch TOC numbering vs global TU lookup; affected-target list incl. gfx900/gfx10/gfx11; CK SDPA gfx11 note). https://github.com/ROCm/rocm-systems/issues/15656
[^sys15786]: rocm-systems#15786 by mgehre-amd, merged 2026-11-19 07:15 UTC, merge commit a3b0717fc873 (TOC keyed by source bundle index; gloo `initializeMemory` repro on gfx1151 torch 2.15.0+rocm10.3.0a20261113). https://github.com/ROCm/rocm-systems/pull/15786
[^st5060]: Strata#5060, open, filed 2026-11-03 05:48 UTC (kpack ref sections, `hipErrorInvalidKernelFile`, AMD_LOG_LEVEL=1 message). https://github.com/Niko1221/Strata/issues/5060
[^rfc0008]: TheRock RFC0008, Multi-Arch Packaging. https://github.com/ROCm/TheRock/blob/main/docs/rfcs/RFC0008-Multi-Arch-Packaging.md
[^cf17500]: ComfyUI#17500, open, filed 2026-11-03 01:41 UTC (RX 6800 XT gfx1030, timings, AOTriton note). https://github.com/Comfy-Org/ComfyUI/issues/17500
[^mi14965]: rocm-libraries#14965, open, filed 2026-11-03 11:27 UTC (solver list, timings on gfx1151/gfx1201, failure with naive disabled). https://github.com/ROCm/rocm-libraries/issues/14965
[^mi14966]: rocm-libraries#14966, open (motivation, applicability table, known gaps). https://github.com/ROCm/rocm-libraries/pull/14966
[^lt14837]: rocm-libraries#14837, open (device table, W7800 chip row, RDNA architecture rows). https://github.com/ROCm/rocm-libraries/pull/14837
[^lt16488]: rocm-libraries#16488, open, filed 2026-11-21 01:44 UTC (W7900D gfx1100 TFLOPS table: hipBLASLt vs rocBLAS vs TunableOp, fp32/bf16/fp16; three images; workarounds). https://github.com/ROCm/rocm-libraries/issues/16488
[^lt14859]: rocm-libraries#14859, open. https://github.com/ROCm/rocm-libraries/pull/14859
[^hkp14111]: rocm-libraries#14111, merged 2026-10-30 21:15 UTC (engine/target table). https://github.com/ROCm/rocm-libraries/pull/14111
[^lt14993]: rocm-libraries#14993, open, filed 2026-11-03 18:29 UTC by `jeffdaily` (W7800 ulp table, split-k sweep, torch repro). https://github.com/ROCm/rocm-libraries/issues/14993
[^lt15079]: rocm-libraries#15079, merged 2026-11-05 (USO default off on gfx11/gfx120). https://github.com/ROCm/rocm-libraries/pull/15079
[^tr9759]: TheRock#9759, merged 2026-11-06T12:36:50Z; libraries submodule `37f616f6a510`. https://github.com/ROCm/TheRock/pull/9759
[^mi14905]: rocm-libraries#14905, merged 2026-11-04 (gfx103X WrW tolerance). https://github.com/ROCm/rocm-libraries/pull/14905
[^cf17659]: ComfyUI#17659, open, filed 2026-11-10 15:14 UTC (RX 6900 XT gfx1030, ROCm 7.2, hipBLASLt heuristic error). https://github.com/Comfy-Org/ComfyUI/issues/17659
[^cf17667]: ComfyUI#17667, open, PR description (cause, gfx1030 measurements, tests). https://github.com/Comfy-Org/ComfyUI/pull/17667
[^ck337]: comfy-kitchen#337, open. https://github.com/Comfy-Org/comfy-kitchen/pull/337
[^mi15527]: rocm-libraries#15527, open, filed 2026-11-11 00:17 UTC (mechanism, PyTorch reproducer, W7800 gfx1100). https://github.com/ROCm/rocm-libraries/issues/15527
[^dnn15578]: rocm-libraries#15578, open, filed 2026-11-11 19:56 UTC (trigger, cause, gfx1100/gfx1201/gfx1151 reproduction). https://github.com/ROCm/rocm-libraries/issues/15578
[^dnn15586]: rocm-libraries#15586, filed 2026-11-11 20:32 UTC, merged 2026-11-16 03:57 UTC as 05d0e5cd8bc6cfffb187aa752dbe3cf274b779c7 (ASIC coverage section). https://github.com/ROCm/rocm-libraries/pull/15586
[^cf17684]: ComfyUI#17684, open, filed 2026-11-11 (MOSS-Image FP16, gfx1030 timings and numerics). https://github.com/Comfy-Org/ComfyUI/pull/17684
[^cf17686]: ComfyUI#17686, open, filed 2026-11-11 (Qwen Image 2.1 FP16, gfx1030 timings and numerics, `--fp16-unet` note). https://github.com/Comfy-Org/ComfyUI/pull/17686
[^sys16097]: rocm-systems#16097, open, filed 2026-11-18 04:43 UTC by saman-amd (default-level silence in clr hip_fatbin.cpp, debug switches, flat-directory trace from llama.cpp#27557 on ROCm 10.1). https://github.com/ROCm/rocm-systems/issues/16097
[^mi16595]: rocm-libraries#16595, open, filed 2026-11-23 (PyTorch repro, gfx1100 W7800 solver table at 16000/30000/40000, gfx950 forced-Winograd table, TheRock 10.2.0a20261022). https://github.com/ROCm/rocm-libraries/issues/16595
[^ck12343]: rocm-libraries#12343, merged 2026-12-03 02:28:43 UTC as db06da3ca534a8199348349b0c2bff6d36bb3d7f (PR body: 16-row vLLM pages, bn0=32 gfx1100 hdim128 tile, cross-page merge, gfx1100-only tile and runner relaxation, page-alignment predicates and dispatcher combine matching on every arch, capability not performance). https://github.com/ROCm/rocm-libraries/pull/12343
[^tr10428]: TheRock#10428, merged 2026-12-03 01:25:53 UTC, bump rocm-libraries 20cf082 → ac951eb (before #12343). https://github.com/ROCm/TheRock/pull/10428
[^prim16831]: rocm-libraries#16831, merged 2026-11-27 03:49 UTC (merge 962bf21ec6c7), PR body (regression since #13311, ~5x radix-sort compile, XLA 900 s limit on TheRock 10.3 nightlies, supersedes #16649, gfx10-3-generic abort on gfx1030); #13311 merged 2026-10-20 15:24 UTC. https://github.com/ROCm/rocm-libraries/pull/16831
[^tr10499]: TheRock#10499, open, filed 2026-12-04; maintainer comment 2026-12-04 20:30 UTC; fix PR TheRock#10500 open. https://github.com/ROCm/TheRock/issues/10499
[^ke15795]: rocm-libraries#15795, merged 2026-12-07 17:52 UTC as 3ac894fdd4faff32aea883eb6088a008f47c9da0 (PR body: 27 entries each for gfx1201 and gfx1151, 10 at d=64 and 17 at d=128; no kernel or emitted-IR change; AOT engine shards and UHD ranker deferred; ASIC coverage gfx1201 and gfx1151 only). https://github.com/ROCm/rocm-libraries/pull/15795

[^lt16436]: rocm-libraries#16436, merged 2026-12-16 02:33 UTC as `c5c87ca578b0` (hipBLASLt gfx1100/gfx1201 bf16 TN Range YAML for Qwen3.5/3.8 shapes; logic only; up to ~2x gfx1100 / ~2.5x gfx1201 borrowed-kernel slowdown). https://github.com/ROCm/rocm-libraries/pull/16436
[^lib18628]: ROCm/rocm-libraries#18628, open when read 2027-01-01, filed 2026-12-30 ("Fixes #17748"; V4R1 Fwd/WrW FP16/BF16; solvers run on gfx8, gfx90X, gfx103X; split from #5462). https://github.com/ROCm/rocm-libraries/pull/18628
[^lib18678]: ROCm/rocm-libraries#18678, open when read 2027-01-01 (tensile_host.cpp per-arch library cache, regression test in algo_order_gtest.cpp); ROCm/TheRock#11024, open, Windows ROCm 7.2.0 gfx1201+gfx1100. Linux exposure is inferred from the shared host code, not reproduced. https://github.com/ROCm/rocm-libraries/pull/18678
