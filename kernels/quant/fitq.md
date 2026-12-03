---
title: "FITQ v1 (trellis-coded weights, A8 `sdot4`) on gfx1030"
sources:
  - https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af
  - https://github.com/opengfx1030/vllm-rdna/compare/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0...b71ef50a066e479418fb64b106e26174e2f067af
  - https://github.com/opengfx1030/vllm-rdna/pull/261
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/CMakeLists.txt
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq_moe.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/models/qwen4_exp/common/fitq_ple_embedding.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/models/qwen4_exp/common/ngram_embedding.py
  - https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/tools/rdna/recipes/flashnext-fitq-mtp0.env
  - https://github.com/Morrowmake/fitq
  - https://arxiv.org/abs/2406.11235
updated: 2026-12-03
---
# FITQ v1 (trellis-coded weights, A8 `sdot4`) on gfx1030

Back to [quant formats](README.md). MoE dispatch context: [gemm-moe](../gemm-moe/README.md).

## New @ dest `rdna_extras` `b71ef50a` (#261) (2026-12-03)

Dest moved `01ff11c8` → `b71ef50a`, one squash commit (#261). It adds a new HIP file, `csrc/rocm/fitq_rdna2.cu`, with 11 kernels (21 compiled variants) for Morrowmake FITQ v1 checkpoints.[^fq-tip] Nothing existing on the HIP side changed: the rest of the silicon diff is the CMake source list and op declarations/bindings.[^fq-cmake]

**What FITQ is, in one line.** Routed-expert weights are trellis-coded per 16×16 tile (codes `t2`, `t2p5`, `t3`, `t3p5`, `t4`, `t5`, `t6`), with Hadamard (FWHT) incoherence rotations and sign masks on the input and output sides. It is the same family as QTIP-style trellis codes.[^fq-spec][^qtip-fq]

### Arch gate

- Device code exists only for `__gfx1030__` (`__HIP__RDNA2__` is defined only when `__HIPCC__ && __gfx1030__`). On a non-gfx1030 device pass the kernels are not emitted, and each wrapper body falls to a `TORCH_CHECK(false, "... requires gfx1030")` `#else`. The host pass always takes the launch branch, so a non-gfx1030 build has the op symbols but no FITQ kernels; `archdiff` in the PR shows 0 `fitq_` functions on gfx1100/gfx1200.[^fq-gate][^fq-pr]
- CMake adds `fitq_rdna2.cu` to the HIP `_rocm_C` source list, and adds its `.hip` to the `-O3` `COMPILE_OPTIONS` list inside `if(VLLM_ROCM_HAS_GFX1030)`. There is no new arch branch.[^fq-cmake]
- **Python gate is wider.** `fitq_kernels_available()` returns True on **any gfx10x** (`on_gfx10x()`) as long as the op symbol `fitq_moe_gemm_a8_rdna2` exists. The symbol exists in every build, because the host wrappers are always compiled. So a gfx1031/1032/1010 card would pick FITQ and then fail when the first kernel launches, because no code object exists for it. This is a loud failure, not a silent wrong-output one (static read, not run).[^fq-avail]

### Dequant scheme and DOT

- **DOT:** `__builtin_amdgcn_sdot4` (`v_dot4_i32_i8`) only. No `fdot2` and no `sdot8` anywhere in the file.[^fq-sdot4]
- **Weights:** a 16-lane cooperative tile decoder turns the trellis stream into int8 in registers, with zero LDS (`__shfl` + `v_alignbit_b32`). `t3p5`/`t4` decode straight to `[0..57]`. `t2`/`t2p5`/`t3`/`t5`/`t6` are XORed with `0x80808080` into signed int8. The constant centre shift is folded into the epilogue as `shiftC · Σx_i8`.[^fq-decode]
- **Activations:** A8. Sign-flip + Sylvester FWHT + symmetric per-token int8 (`[-127, 127]`) with `a_scale` and `a_sum`. A fused SwiGLU + transform kernel builds the w2 input.[^fq-xform]
- **Epilogue:** `(acc + shiftC · x_sum) · x_scale · eff_scale[e, row]`, written as fp16. A final kernel applies the output FWHT + signs + top-k weights and reduces.[^fq-gemm][^fq-unrot]
- **Dense layers and `lm_head`:** not run in FITQ form. They are `plain8`, unrotated to fp16 on the GPU **at load time** (`fitq_unrotate_plain8_*`) and then served by the normal unquantized fp16 path.[^fq-dense]

### EP MoE path: a new GEMM, not `moe_q_gemm`

`FITQMoEMethod` uses its own kernels, not `moe_q_gemm`. It reuses only the routing metadata: `moe_align_block_size` and HI2's `moe_prefill_cta_rdna2` `cta_info`.[^fq-moe]

| Tokens M | w13 / w2 GEMM | Routing |
|---|---|---|
| M ≤ `VLLM_FITQ_SPLITK_MAX_TOKENS` (default **24**) | `fitq_moe_decode_splitk_a8_kernel<4>` | `fitq_map_eids_kernel` (direct pairs, no `moe_align`) |
| M ≥ `VLLM_FITQ_PREFILL_MIN_TOKENS` (default **896**) | `fitq_prefill_a8_kernel` | `moe_align_block_size` + `moe_prefill_cta_rdna2` |
| in between | `fitq_moe_gemm_a8_kernel<BM>` | `moe_align_block_size` |

The pipeline is: transform_i8 → GEMM (w13) → swiglu_transform_i8 → GEMM (w2) → unrot_reduce.[^fq-moe]

### Occupancy (gfx1030, wave32, 128 KB LDS per WGP)

VGPR / SGPR / LDS come from two compiles of the same source. The PR #261 head `28ab2b71` has a `csrc/` tree identical to the squash.[^fq-tip]
- "**ROCm 7.14**" is the PR author's ELF notes (author-reported, not re-run).[^fq-pr]
- "**box**" is our own device-only compile, `hipcc` (HIP 5.7 / clang 17) `--offload-arch=gfx1030 -O3 -Rpass-analysis=kernel-resource-usage`.

WG/WGP is arithmetic: min(LDS fit, VGPR wave fit), 4 SIMD32 per WGP, at most 16 waves/SIMD. No `waves_per_eu` attribute and no launch_bounds min-waves argument appear anywhere.[^fq-lb]

| Kernel | Block (waves) | LDS B/WG | VGPR 7.14 / box | SGPR 7.14 / box | WG/WGP (7.14) | Bound |
|---|---|---|---|---|---|---|
| `fitq_decode_tiles_kernel<0..6>` | 64 (2) | 0 | 11–26 / 10–23 | 10 / 10 | 32 | waves |
| `fitq_unrotate_plain8_pass1_kernel` | 256 (8) | 16,384 | 18 / 17 | 37 / 36 | 8 | LDS = waves |
| `fitq_unrotate_plain8_pass2_kernel` | 32 or 128 (1 or 4) | 1,024 | 23 / 22 | 25 / 24 | 64 or 16 | waves |
| `fitq_moe_transform_i8_kernel` | 256 (8) | 16,448 | 44 / 28 | 40 / 39 | **7** | LDS (64 B over 16 KiB) |
| `fitq_moe_swiglu_transform_i8_kernel` | 256 (8) | 18,496 | 62 / 56 | 51 / 47 | **7** | LDS |
| `fitq_moe_gemm_a8_kernel<1,2,4,8>` | 64 (2) | 0 | 27–37 / 31–37 | 54–107 / 50–84 | 32 | waves |
| `fitq_map_eids_kernel<i32,i64>` | 256 (8) | 0 | 4–5 / 4–5 | 12 / 10 | 8 | waves |
| `fitq_moe_decode_splitk_a8_kernel<4>` | 64 (2) | 256 | 39 / 39 | 47 / 48 | 32 | waves |
| `fitq_prefill_a8_kernel` | 128 (4) | 4,608 | **67** / 37 | 53 / 53 | 14 (box: 16) | VGPR (67 → 72 → 14 waves/SIMD) |
| `fitq_moe_unrot_reduce_128_kernel` | 128 (4) | 0 | 40 / 38 | 22 / 26 | 16 | waves |
| `fitq_moe_unrot_reduce_generic_kernel` | 128 (4) | 2,048 | 9 / 10 | 44 / 42 | 16 | waves |

[^fq-lb][^fq-pr][^fq-box]

- Every kernel is far from the 128-VGPR cliff. The only occupancy losses are the two transforms (7 WG/WGP from LDS: 16,448 and 18,496 B against a 16 KiB step) and prefill on ROCm 7.14 (14 waves/SIMD).
- **Spills/scratch:** the PR reports 0 private bytes for all 21 variants on ROCm 7.14. On the box toolchain, `fitq_prefill_a8_kernel` compiles to 37 VGPR but **144 B/lane scratch** (0 spills). That is probably a private array kept on the stack by the old compiler. It is not a ROCm 7.14 issue, but it means the 0-scratch result depends on the toolchain.[^fq-box]
- No tok/s here. Timings in the PR body are the author's and are not repeated.

### int8row PLE embedding (not HIP)

`Qwen4ExpPLEFITQInt8RowEmbeddingMethod` keeps the PLE table as uint8 + one fp16 scale per row, in rank-local pinned host RAM. A **Triton** kernel reads it over UVA and computes `(u8 − 128) · scale`. No HIP or ISA change is involved. It refuses `VLLM_PLE_QUANT_DIR`, `VLLM_PLE_CPU_OFFLOAD` and `embedding_dtype`. Same PCIe-read class as [engram-uva-pcie](../../silicon/interconnect/engram-uva-pcie.md).[^fq-ple]

### Env gates and defaults

FITQ is selected by the checkpoint format: `--load-format fitq`, or `auto` when a `*.fitq` is present without `*.safetensors`. Without a FITQ checkpoint none of these kernels run, so FITQ is **opt-in by model**.[^fq-pr]

| Env | Default | Meaning |
|---|---|---|
| `VLLM_FITQ_SPLITK_MAX_TOKENS` | 24 | upper M for the split-K decode kernel |
| `VLLM_FITQ_PREFILL_MIN_TOKENS` | 896 | lower M for the BM 32 / BN 128 / BK 128 prefill kernel |
| `VLLM_FITQ_REF` | unset (off) | `1` = slow PyTorch reference path |

[^fq-env]

Recipe `flashnext-fitq-mtp0` sets TP=4 + EP, `MTP=0`, `--load-format fitq`, `PLE=bf16`, `DENSE_INT8=0`/`_ONLY=0`, `FUSED_SE=0`, and `VLLM_RDNA_AR=1` with `AR_MAX_KB=64` and `AR_ONESHOT_KB=64`. That means one-shot only. The recipe comment says two-shot "is not boot-safe under PCIe load". The FITQ envs are left at their code defaults.[^fq-recipe] Because this recipe has `DENSE_INT8=0`, it is outside the #259 suspect set ([w8a8.md](w8a8.md)).

### Risks

- Python gate is `on_gfx10x()`, while the device code is gfx1030-only (see above).
- The `t2..t6` per-code `switch` is resolved inside the kernel. Its VGPR cost is covered by the table above, and no per-code split was measured.
- Box-toolchain scratch on prefill (see above).
- No independent tok/s or quality figure; all perf and PPL numbers are the author's.

## Sources

[^fq-tip]: opengfx1030/vllm-rdna `rdna_extras` head [`b71ef50a`](https://github.com/opengfx1030/vllm-rdna/commit/b71ef50a066e479418fb64b106e26174e2f067af) (squash of #261, committed 2026-12-03 12:09 Paris); range [`01ff11c8...b71ef50a`](https://github.com/opengfx1030/vllm-rdna/compare/01ff11c860a1442790c6206ca9e6b0d7cdacb3a0...b71ef50a066e479418fb64b106e26174e2f067af). PR head `28ab2b712cf9ec0305f1d2070dcf4e0124ea7056`; `git diff 28ab2b71 b71ef50a -- csrc/` is empty.
[^fq-cmake]: [CMakeLists.txt @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/CMakeLists.txt#L1791-L1797) (+`csrc/rocm/fitq_rdna2.cu` in the HIP list, L1794) and [L1900-L1904] (inside `if(VLLM_ROCM_HAS_GFX1030)`, `COMPILE_OPTIONS "-O3"`)(https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/CMakeLists.txt#L1900-L1904); op declarations in `csrc/rocm/ops.h` and `csrc/rocm/torch_bindings.cpp` @ `b71ef50a`.
[^fq-spec]: [`fitq_rdna2.cu:1-23` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L1-L23) (design header); spec: <https://github.com/Morrowmake/fitq> (not re-read here).
[^qtip-fq]: Tseng et al., *QTIP: Quantization with Trellises and Incoherence Processing*, arXiv:2406.11235. <https://arxiv.org/abs/2406.11235>. Family analogy only; FITQ's codes are its own spec.
[^fq-gate]: [`fitq_rdna2.cu:37-39`, `L54`, `L1440-L1441`, `L1538-L1540` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L37-L54).
[^fq-avail]: [`fitq_moe.py:42-53` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq_moe.py#L42-L53); [`fitq.py:64-69`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq.py#L64-L69).
[^fq-sdot4]: [`fitq_rdna2.cu:84-88` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L84-L88); `rg 'fdot2|sdot8'` on the file at `b71ef50a` returns nothing.
[^fq-decode]: [`fitq_rdna2.cu:171-440` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L171-L440) (code meta, lane plan, `alignbit`, `xor80`).
[^fq-xform]: [`fitq_rdna2.cu:90-103`, `540-867` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L540-L867).
[^fq-gemm]: [`fitq_rdna2.cu:901-1010` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L901-L1010) (epilogue L999-L1008).
[^fq-unrot]: [`fitq_rdna2.cu:1337-1431` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L1337-L1431).
[^fq-dense]: [`fitq_rdna2.cu:445-535` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L445-L535); [`fitq.py:70-75`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq.py#L70-L75) (`LinearBase` → `UnquantizedLinearMethod`); recipe header L6.
[^fq-moe]: [`fitq_moe.py:500-630` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq_moe.py#L500-L630).
[^fq-lb]: `__launch_bounds__` single-argument at [`fitq_rdna2.cu:423, 445, 490, 540, 685, 902, 1016, 1055, 1216, 1337, 1380` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/csrc/rocm/fitq_rdna2.cu#L56-L65) (constants L56-L65); launch grids L1446-L1447, L1522-L1533 (`bthreads` = 32 if `rot_out` == 128 else 128), L1629-L1630, L1700-L1704, L1728, L1758, L1793-L1805.
[^fq-pr]: PR [#261](https://github.com/opengfx1030/vllm-rdna/pull/261) body (read 2026-12-03 via `gh pr view`): ISA table from `llvm-readelf --notes` on `fitq_rdna2.hip.o`, ROCm 7.14.0, tree `28ab2b712c` ("0 private/scratch bytes … across all 21 compiled kernel variants"); loader/`auto` delegation; `archdiff.sh` PASS on gfx1030/gfx1100/gfx1200. Author-reported, not re-run here.
[^fq-box]: Box compile 2026-12-03 of `fitq_rdna2.cu` @ `b71ef50a` lines 1-24 + 29-1433 (device section, torch includes dropped) with all 21 template instances referenced; `hipcc` HIP 5.7.31921 / Debian clang 17.0.6, `--offload-arch=gfx1030 -O3 --cuda-device-only -Rpass-analysis=kernel-resource-usage`. `fitq_prefill_a8_kernel`: 37 VGPR, 53 SGPR, 4,608 B LDS, ScratchSize 144 B/lane, 0 VGPR/SGPR spills. Not the fork's toolchain.
[^fq-ple]: [`fitq_ple_embedding.py:152-172` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/models/qwen4_exp/common/fitq_ple_embedding.py#L152-L172); selection and guards [`ngram_embedding.py:222-240`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/models/qwen4_exp/common/ngram_embedding.py#L222-L240).
[^fq-env]: [`fitq_moe.py:158-165`, `L482`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/vllm/model_executor/layers/quantization/fitq_moe.py#L158-L165) @ `b71ef50a`.
[^fq-recipe]: [`tools/rdna/recipes/flashnext-fitq-mtp0.env:22-49` @ `b71ef50a`](https://github.com/opengfx1030/vllm-rdna/blob/b71ef50a066e479418fb64b106e26174e2f067af/tools/rdna/recipes/flashnext-fitq-mtp0.env#L22-L49).
