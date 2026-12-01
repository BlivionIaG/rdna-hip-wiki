---
title: "External: GGUF post-trainer (fgroo/rdna2-gguf-posttrainer) — quantized-base backward dX and LoRA fdot2 kernels, shape and occupancy on gfx1030"
sources:
  - https://github.com/fgroo/rdna2-gguf-posttrainer/commit/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/README.md
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/LICENSE
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/build.sh
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/design.md
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/verification.md
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/stability-rocm.md
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/lora_gemm.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/intrinsics.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/quant/blocks.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/quant/quantize.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/selftest/gate_suite.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/engine/layer_forward.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/objectives/losses.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/queue/queue_mode.h
  - https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/examples/model_desc/modernbert-large-q8_0.model_desc
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/vgpr-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/scratch-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/occupancy-composite.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/dot-issue-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/lds-and-tiles/lds-occupancy.md
  - https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/arch-and-memory/architecture.md
---
# External: GGUF post-trainer — quantized-base backward dX and LoRA `fdot2` kernels

Idle HIP/ISA research, 2026-12-01. Back to the [quant formats index](README.md). Companions: [sdot4-explore.md](sdot4-explore.md), [vgpr-occupancy.md](../../silicon/occupancy/vgpr-occupancy.md), [scratch-occupancy.md](../../silicon/occupancy/scratch-occupancy.md), [dot-issue-occupancy.md](../../silicon/occupancy/dot-issue-occupancy.md).

**Subject.** `fgroo/rdna2-gguf-posttrainer` is MIT-licensed. It trains LoRA adapters, norm gains and heads on top of a **frozen** GGUF-quantized base, with SFT, GRPO and on-policy distillation objectives. It is one C++/HIP program that also builds as an OpenMP host program.[^lic][^readme-what] The quantized products run on `v_dot4_i32_i8` ("dp4a") and `v_dot2_f32_f16` ("fdot2"), and the weights are "never dequantized into an FP16 copy of the model".[^readme-why] The README calls the repo pre-release, "validated on a single machine (Radeon RX 6800, ROCm 7.2 and ROCm 10.1)".[^readme-status] Pin: `0bf35bc0` (2026-11-30 03:55 Paris), "contributing: development happens in a separate repository". The repo was created on GitHub at 2026-11-30 03:40 Paris (GitHub API `created_at`).[^c-head]

**Scope.** This page covers shape, occupancy and numerics of the quantized forward, the **transposed backward dX** through frozen weights, and the LoRA kernels, plus what the gate suite actually checks. It gives no throughput of ours. The repo's only timing quoted here is the gate-suite wall time ("about three minutes (192 s) on an RX 6800 with ROCm 7.2"), which is repo-reported.[^ver-time]

## Take / Leave

| | |
|---|---|
| **Take (lesson)** | **One lane owning a whole 32-wide K block with a 4×32 int8 transposed tile cannot sit in VGPRs at 16 waves.** At 0 spills the compiler keeps `acc_dx[32]` + `w_tile[4][32]` in the **private segment**: 304 / 272 B/lane and 231 / 104 scratch stores (hipcc 5.7.1). Making them register-resident (full unroll + real launch bounds) costs **183 / 250 VGPR → 5 / 4 waves/SIMD**. Probe §3. Scratch is not in the occupancy min, so "16 waves/SIMD" on the base kernel is a theoretical figure that hides the memory traffic.[^probe][^wiki-scratch] |
| **Take (craft, re-confirmed)** | **No `__launch_bounds__` on a 32-thread kernel = a 128-VGPR budget.** `kernel_gguf_iq1_s_backward_dx_dp4a` hits exactly 128 VGPR with 34 spills (8 waves). With `__launch_bounds__(32)` (its real block) it compiles to 159 VGPR, 0 spills and 0 scratch (6 waves). This is the existing wiki rule, "set `MAX_THREADS` to the **real** block size".[^probe][^wiki-vgpr-lb] |
| **Take (numerics idea)** | Backward dX for Q8_0/Q4_0/Q4_K/IQ1_S **re-quantizes the upstream gradient to int8 per group of 4 output rows**. The weight block scale is folded in first (`dy·d_w`), then scaled by `max/127`, so the int8 `sdot4` reduces over the **N** (output) axis. The Q4_K `dmin·m` term is subtracted once per 32-wide sub-block in fp32. This is a compact way to run Wᵀ·dy on `sdot4` without dequantizing.[^f-bwd-dp4a][^f-bwd-q4k] |
| **Leave** | The thread→work mapping. Forward is one lane per (token, output row) walking a whole weight row. Backward is one lane per (token, 32-wide K block) walking all N. No LDS, no cross-lane reduction, 1-wave WGs. That is fine for a correctness-first trainer, but it is not a GEMM tile to copy into a serving kernel.[^f-fwd][^f-bwd-kernel][^probe] |
| **Leave** | The `use_fdot2_backend` fp16 path inside `kernel_gguf_backward_dx`. Every call site at this pin passes `false`, so it is dead in practice.[^f-bwd-kernel][^f-calls] |
| **Leave** | Any idea that the gate suite finite-differences the quantized backward or the LoRA A/B gradients. Part 1 compares quantized forward and dX against an FP32 reference by **cosine**. Central finite differences cover GDN dK, MoE router dW, GRPO and the marker-scatter dX. Our grep found no FD check on LoRA A/B at this pin (§6).[^ver-table][^f-gate1][^f-gate-fd] |

## 1. Kernel inventory and launch geometry

All quantized GEMM kernels are launched with **32-thread blocks** (`dim3(32, 1)`), which is one wave32 per WG. The LoRA kernels use 64-thread blocks (2 waves).[^f-calls][^f-lora-launch]

| Kernel | Grid × block | One lane computes | Inner DOT | Used by |
|---|---|---|---|---|
| `kernel_gguf_forward_dp4a` (Q8_0 / Q4_0) | `(⌈N/32⌉, T) × (32,1)` | `y[b, n]`: walks all `K/32` blocks of weight row `n` against the Q8_1-quantized activation row `b` | `sdot4`, 8 per Q8_0 block | main loop, losses, queue-mode encoder forward [^f-fwd][^f-calls] |
| `kernel_gguf_q4_K_forward_dp4a`, `_iq3_xxs_forward_fdot2`, `_iq1_s_forward_dp4a` | same | same | `sdot4` / `fdot2` (IQ3 codebook → `half2`) | **gate suite Part 1 only** (grep at pin) [^f-gate1] |
| `kernel_gguf_backward_dx` (Q8_0 / Q4_0) | `(⌈(K/32)/32⌉, T) × (32,1)` | `dx[b, 32·kb .. 32·kb+31]`: walks all N in steps of 4 | `sdot4` (the `fdot2` branch is unused) | main loop backward, losses [^f-bwd-kernel][^f-calls] |
| `kernel_gguf_q4_K_backward_dx_dp4a`, `_iq3_xxs_backward_dx_fdot2`, `_iq1_s_backward_dx_dp4a` | same, per 32-wide sub-block | same | `sdot4` / `fdot2` (2 rows per step) | **gate suite Part 1 only** [^f-gate1] |
| `kernel_lora_forward_fdot2` | `(1, T) × (64,1)` | phase 1: `H[b, r]` for `r = tid, tid+64, …`; then `__syncthreads`; phase 2: `y[b, n] += s·(H·Bᵀ)` | `fdot2` over K, then over R | main loop [^f-lora-fwd][^f-layer-fwd] |
| `kernel_lora_backward_dh_dx_fdot2` | `(T) × (64)` | `dH[b, r]` (reduce over N), then `dx[b, k] +=` (reduce over R) | `fdot2` | main loop [^f-lora-dhdx][^f-lora-launch] |
| `kernel_lora_backward_db_da_fdot2` | `(⌈max(N·R, R·K)/64⌉) × (64)` | one `dB[n, r]` and one `dA[r, k]` element, reduced over tokens | `fdot2` over token pairs | main loop [^f-lora-dbda][^f-lora-launch] |

Notes (our reading of the code):

- **Queue mode, the README's "production path", runs only the quantized *forward*.** `src/queue/queue_mode.h` launches `kernel_gguf_forward_dp4a` and no `*_backward_dx`. The backward-dX kernels are exercised by the description-driven main loop and the losses, both of which run end to end only in the self-test today.[^f-queue][^readme-what][^f-losses]
- In both quantized kernels the token index comes from `blockIdx.y` (`blockDim.y = 1`), so `b` is wave-uniform. In the backward pass `grad_dy[b·N + n]` is therefore one value per wave per `n`. Adjacent lanes read adjacent weight blocks `[n·(K/32) + kb]` of the **same** row `n`. With `#pragma pack(1)` those blocks are 34 B (Q8_0) or 18 B (Q4_0) apart.[^f-bwd-kernel][^f-blocks]
- In the forward pass each lane walks its own weight row (`bw = W + n·(K/32)`), so lanes are one full row stride apart.[^f-fwd]
- **Fill (arithmetic).** For the shipped example description (`d_model = 1024`, Q8_0 everywhere), backward dX into a 1024-wide input has `K/32 = 32` lanes per token, which is exactly one wave per token. A V620 (gfx1030, 72 CU = 36 WGP) has 144 SIMD32s.[^wiki-arch] Filling 16 waves/SIMD on each takes 2,304 resident waves, which means ≥ 2,304 tokens summed across the batch (T counts tokens over all sequences). The repo refuses any single sequence over 3,840 tokens.[^f-desc][^ver-refuse]

## 2. The transposed backward: Wᵀ·dy on block-quantized rows

`dx[k] = Σₙ dy[n]·W[n, k]`. The weight is stored row-major in GGUF blocks of 32 along K, so a K block of one row is contiguous. The reduction runs **down a column** (over n), which crosses rows.[^f-bwd-dp4a]

Per lane, per step of 4 output rows (`n0 .. n0+3`), `backward_gguf_dx_dp4a_tile` does the following:[^f-bwd-dp4a]

1. Loads the 4 blocks `W[n0+dn, kb]` and unpacks them into `int8_t w_tile[4][32]`. Q4_0 nibbles become `q − 8` (signed, −8..7). Q8_0 bytes are copied as they are.
2. Forms `dy_scaled[dn] = dy[n0+dn] · d_w(n0+dn, kb)`, **folding the weight block's fp16 scale into the gradient**, and tracks `max|dy_scaled|`.
3. Skips the group if the max is 0. Otherwise it quantizes the 4 values to int8 with `d_dy = max/127` (round, clamp ±127) and packs them into one dword `packed_dy`.
4. For each of the 32 columns `j`, packs the **column** `w_tile[0..3][j]` into a dword and issues `sdot4(packed_dy, packed_w_col, 0)`. This is the transpose: the 4-wide int8 dot runs along N, not K. It then does `acc_dx[j] += d_dy · float(dot4)`.
5. After all N, it stores `acc_dx[0..31]` to `dx[b, 32·kb + j]`.

Consequences (our arithmetic from the code):

- Each `sdot4` has accumulator 0 and is consumed right away by an int→float conversion and an fp32 FMA. The DOT chain length is 1. The **i32 → fp32 hop happens on every DOT**, not once per block as in the forward pass.[^f-bwd-dp4a][^f-fwd-dot]
- The column pack (`pack_int8x4(w_tile[0][j], …, w_tile[3][j])`) is a byte transpose of the 4×32 tile, done 32 times per step. With `#pragma unroll 8` the `j` index stays dynamic, which is why the tile and the accumulator array live in scratch (§3).[^f-bwd-dp4a][^probe]
- **Q4_K.** The nibbles are used unsigned (0..15 in int8), and `d_eff = d·sc` is folded into dy. The min term `Σₙ dy[n]·dmin·m` does not depend on k inside a 32-wide sub-block, so it is accumulated as one fp32 scalar and subtracted from all 32 outputs at the end.[^f-bwd-q4k]
- **IQ3_XXS.** This path does not re-quantize. dy goes to fp16 in pairs (2 rows per step). Codebook lookups produce `half2` weights, which are re-paired into columns `{w0.x, w1.x}` etc. and fed to `fdot2` with an fp32 accumulator.[^f-bwd-iq3]
- **Forward Q4_0 uses the offset trick.** The unsigned nibbles go straight into the signed `sdot4` against Q8_1 activations, and the `−8` is applied as `−8·s` with `s = d_x·Σq_x` stored in the Q8_1 block.[^f-fwd-dot][^f-q81]

## 3. Occupancy (probe)

**Probe.** The unmodified `src/main.cpp` @ `0bf35bc0` was compiled with the repo's `build.sh` flags plus `--offload-arch=gfx1030 --cuda-device-only -Rpass-analysis=kernel-resource-usage -save-temps`. Toolchain: **Debian hipcc 5.7.1 / HIP 5.7.31921, clang 17.0.6**. This is **not** the ROCm 7.14.0 dest pin and not the repo's tested ROCm 7.2 / 10.1, so re-check the numbers there. All 56 kernels are wave32 and WGP mode. Raw remarks, variant patches, scripts and the ISA census are in [`probes/gguf-posttrainer-backward-2026-12-01/`](../../probes/gguf-posttrainer-backward-2026-12-01/README.md).[^probe][^f-build]

**Ladder.** Waves/SIMD = `min(16, floor(1024 / alignTo(vgpr, 16)))`. LDS is 128 KiB/WGP in WGP mode, with a 64 KiB per-WG cap. A 1-wave WG needs no barrier slot, so 1-wave WGs are bound only by the 16 wave slots per SIMD. Scratch is **not** a term in the min.[^wiki-vgpr][^wiki-lds][^wiki-composite][^wiki-scratch]

| Kernel | Variant | VGPR → aligned → waves/SIMD | Scratch B/lane | VGPR spill | LDS |
|---|---|---|---|---|---|
| `kernel_gguf_forward_dp4a` | base | 26 → 32 → **16** | 0 | 0 | 0 |
| `kernel_gguf_q4_K_forward_dp4a` | base | 58 → 64 → **16** | 0 | 0 | 0 |
| `kernel_gguf_backward_dx` (Q8_0/Q4_0) | base | 56 → 64 → 16 | **304** | 0 | 0 |
| | v1 full unroll of `j` | 128 (cap) → **8** | 216 | **275** | 0 |
| | v3 unroll + `__launch_bounds__(32)` | 183 → 192 → **5** | **0** | 0 | 0 |
| `kernel_gguf_q4_K_backward_dx_dp4a` | base | 60 → 64 → 16 | **272** | 0 | 0 |
| | v1 | 128 (cap) → 8 | 412 | 185 | 0 |
| | v3 | 250 → 256 → **4** | **0** | 0 | 0 |
| `kernel_gguf_iq3_xxs_backward_dx_fdot2` | all | 64 → 64 → **16** | 0 | 0 | 0 |
| `kernel_gguf_iq1_s_backward_dx_dp4a` | base | 128 (cap) → 8 | 76 | **34** | 0 |
| | v2 `__launch_bounds__(32)` | 159 → 160 → **6** | **0** | 0 | 0 |
| `kernel_lora_forward_fdot2` / `_backward_dh_dx_` / `_backward_db_da_` | base | 18 / 14 / 18 → **16** | 0 | 0 | 0 |

How to read it:

- **Base backward dX is "16 waves" only because its arrays live in scratch.** The census shows 190 `buffer_store_dword` + 41 byte/short stores and 92 `buffer_load_dword` on the private segment in `kernel_gguf_backward_dx` (104 / 48 for Q4_K), with 0 spills. The arrays alone are `32·4 + 4·32 = 256 B` per lane (arithmetic). The wiki treats a non-zero private segment as an inner-loop reject for latency.[^probe][^wiki-scratch]
- **The 128 cap is the default flat-WG budget.** Without launch bounds, the kernel has to stay legal for a 1,024-thread WG (8 waves/SIMD), so VGPR is capped at 128. v1 shows this: unrolling without telling the compiler the block is 32 turns private arrays into **spills**. Adding `__launch_bounds__(32)` (v2) changes nothing for the base Q8_0/Q4_0/Q4_K kernels (they are already at 56–60), but frees IQ1_S.[^probe][^wiki-vgpr-lb]
- **Register-resident costs 4–5 waves.** With v3, the one-lane-per-32-K-block mapping needs 183 VGPR (Q8_0/Q4_0, both the dp4a and the dead fdot2 tile in one kernel) and 250 VGPR (Q4_K). IQ3_XXS stays at 64 VGPR / 0 scratch in every variant. Our reading of why: its `acc_dx` is indexed `g·4 + c` with a constant `c`, and it has no `w_tile` byte array.[^probe][^f-bwd-iq3]
- **DOT encoding.** The `sdot4(…, false)` / `fdot2(…, false)` wrappers lower to the 4-byte VOP2 `v_dot4c_i32_i8_e32` / `v_dot2c_f32_f16_e32` (census). That matches the wiki's "keep the C form" rule.[^probe][^f-intrin][^wiki-dot]
- **An alternative shape (idea, not measured).** Give the 32 lanes of a wave the 32 columns of one K block (lane = `j`), and let the wave walk N. Then `acc_dx` is one VGPR per lane, the weight block is one coalesced 34 B / 18 B read per row per wave, and the int8 column pack becomes a per-lane byte gather. (unsourced; design sketch only)

## 4. Accumulation precision

| Path | Operand precision into the DOT | Accumulator | Source |
|---|---|---|---|
| Forward Q8_0 / Q4_0 / Q4_K / IQ1_S | int8 weights × int8 Q8_1 activations (per-32 block `amax/127`) | i32 per block, then fp32 `sumf += d_w·d_x·sumi` (Q4_0: `− 8·s`) | [^f-fwd-dot][^f-q81] |
| Forward IQ3_XXS | fp16 codebook × fp16 activations | fp32 (`fdot2`) | [^f-bwd-iq3] |
| Backward dX Q8_0 / Q4_0 / Q4_K / IQ1_S | int8 weights × **int8 re-quantized `dy·d_w`, per 4 output rows** | i32 per 4 rows → fp32 FMA per `sdot4` | [^f-bwd-dp4a][^f-bwd-q4k] |
| Backward dX IQ3_XXS | fp16 dy × fp16 codebook | fp32 | [^f-bwd-iq3] |
| LoRA forward / backward | every fp32 operand converted to fp16 right before `fdot2`; odd tail in fp32 | fp32 | [^f-lora-fwd][^f-lora-dhdx][^f-lora-dbda] |

- `docs/design.md` says "the input-gradient kernels convert the upstream gradient to FP16". That matches the LoRA, dense and IQ3_XXS `fdot2` paths. For the Q8_0/Q4_0 `sdot4` path that the main loop actually calls, the code at this pin converts it to **int8 per 4-row group** (the fp16 tile is the unused branch). Our reading; the doc does not distinguish the two.[^f-design-fp16][^f-bwd-dp4a][^f-calls]
- The repo's own known issue is that, at `--grad-accum 1`, the option-marker gradient is divided by the question count "before it enters the FP16 backward kernels". The README reports gradient-direction cosine ≥ 0.9997 up to about 64 questions, 0.99 at 256 and 0.72 at 1024 (host build, repo-reported).[^readme-precision]

## 5. LoRA kernels (`fdot2`)

- **Forward** (`(1, T) × 64`). One WG per token. Phase 1 computes `H[b, :] = x[b, :]·Aᵀ` with lanes striding `r`. At the shipped `lora_rank = 16`, only 16 of the 64 lanes have work in phase 1 (arithmetic). Phase 2 computes `y[b, n] += scale·H[b, :]·B[n, :]ᵀ` over `n`. `H` goes through global memory between the phases, so the census shows one `buffer_gl0_inv` at the `__syncthreads`.[^f-lora-fwd][^f-desc][^probe]
- **Backward** is split into two kernels with **no atomics**. `dh_dx` is one WG per token: `dH` reduces over N, then `dx +=` reduces over R. `db_da` gives one lane per weight element and reduces over tokens in `fdot2` pairs. The token reduction is where many-question batches lose small gradients in fp16 (§4).[^f-lora-dhdx][^f-lora-dbda][^f-design-table]
- At 14–18 VGPR, 0 LDS, 0 scratch these kernels are at 16 waves/SIMD. Each converts its fp32 operands to fp16 in the loop: the census counts 8 `v_cvt_f16_f32_e32` against 2 `v_dot2c_f32_f16_e32` per LoRA kernel.[^probe]

## 6. What the gate suite checks

`./rdna2-gguf-posttrainer <desc>` with no data runs nine parts and exits non-zero on any failure.[^ver-table]

| Part | Check on the kernels above | Pass criterion (code) |
|---|---|---|
| 1 | Forward and dX of Q8_0, Q4_0, Q4_K, IQ3_XXS, IQ1_S at `B = 4, K = 256, N = 64` against a host FP32 `W`/`Wᵀ` reference | cosine: Q8_0 y ≥ 0.9995, dX ≥ 0.9990; Q4_K ≥ 0.99 / 0.98; IQ3 ≥ 0.97 / 0.95; IQ1 ≥ 0.75 / 0.75; Q4_0 dX ≥ 0.98; RMSE(Q8_0)·3 < RMSE(Q4_0) [^f-gate1] |
| 2 | GDN recurrent dK, MoE router dW; GRPO (unclipped / clipped) on host-side logits | **central finite difference**: GDN / MoE ε = 1e-3, `|analytic − FD| ≤ 1e-3`; GRPO ε = 5e-4, `< 1e-4` [^f-gate-fd][^f-grpo-fd] |
| 6 | "3-arm skew": FP32 vs Q8_0 vs Q4_0 forward and dX (with LoRA forward on top) | `max|err|(Q8_0)·3 < max|err|(Q4_0)` for both y and dX [^f-gate6] |
| 7 | 8 steps with `launch_lora_backward_parallel` + AdamW, checkpoint at step 4, resume | loss and every optimizer tensor bit-identical [^ver-table] |
| 8 | Marker-scatter dX | central FD with ε = 1e-2 ("fp16 noise floor for the GPU fdot2 path"), `≤ 1e-3` [^f-gate-fd] |

Repo-reported reference values from an RX 6800 / ROCm 7.2 run: Q8_0 forward (backward) cosine 1.000000 (1.000000), Q4_K 0.999996 (0.999978), IQ3_XXS 0.999925 (0.999633), IQ1_S 0.999819 (0.971995). FD pairs agree to 3–4 decimal places, for example GRPO unclipped −0.477409 vs −0.477374.[^ver-ref]

So the quantized dX kernels are validated **against an FP32 reference by cosine and max-error ordering**, not by finite differences, and Part 1 runs a single 1-super-block shape. LoRA A/B gradients are covered indirectly (the Part 7 resume parity, Part 5 PyTorch loss parity). Our grep of `gate_suite.h` at this pin found `eps_fd` only at the GDN/MoE (L192) and marker (L1598) sites, with GRPO in its own helper (`losses.h`, ε = 5e-4).[^f-gate-fd][^f-grpo-fd]

## 7. Relevance to the gfx1030 serving work

- **No change to extras HIP.** The serving fork does no training and no backward. These kernels sit at 1 wave/WG with no LDS tiling, and the one transferable lesson (launch bounds = real block; do not leave private arrays dynamically indexed) is already wiki craft.[^wiki-vgpr-lb][^wiki-scratch]
- **Side note, repo-reported, not checked by us.** `docs/stability-rocm.md` describes a ROCm 10.1.0 (HIP 7.16.0) user-space startup segfault in `libamdhip64`. It attributes it to aligned 256-bit `vmovdqa` stores to 16-byte-aligned memory, triggered by the first runtime call that allocates the affected object (for example a second `hipStreamCreateWithFlags`), and says ROCm 7.2 is not affected. It is a lead for anyone soaking ROCm 10.x, not a finding of this page.[^f-stab]

## Sources

[^lic]: fgroo/rdna2-gguf-posttrainer `LICENSE` @ [`0bf35bc0`](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/LICENSE) (MIT License, "Copyright (c) 2026 fgroo").
[^readme-what]: `README.md` @ [`0bf35bc0` L1-L39](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/README.md#L1-L39): frozen quantized base; SFT / GRPO / distillation; host build; "What it can train" table (queue mode = production path; main loop "no command line for real data yet").
[^readme-why]: `README.md` @ [`0bf35bc0` L16-L28](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/README.md#L16-L28).
[^readme-status]: `README.md` @ [`0bf35bc0` L12-L14, L43-L47](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/README.md#L12-L47) (pre-release; RX 6800 gfx1030; ROCm 7.2 (HIP 7.2) and ROCm 10.1 (HIP 7.16)).
[^readme-precision]: `README.md` @ [`0bf35bc0` L241-L249](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/README.md#L241-L249).
[^c-head]: fgroo/rdna2-gguf-posttrainer commit [`0bf35bc07ab8f79714d771cb9f9f1df2007bbf06`](https://github.com/fgroo/rdna2-gguf-posttrainer/commit/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06) (2026-11-30 03:55 +01:00), default-branch head when checked 2026-12-01; repo `created_at` 2026-11-30T02:40:36Z = 03:40 Paris (`api.github.com/repos/fgroo/rdna2-gguf-posttrainer`, checked 2026-12-01).
[^ver-time]: `docs/verification.md` @ [`0bf35bc0` L11](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/verification.md#L11).
[^ver-table]: `docs/verification.md` @ [`0bf35bc0` L1-L27](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/verification.md#L1-L27) (nine parts; Part 1 cosine vs FP32; Part 2 central FD; Part 7 bit-identical resume).
[^ver-ref]: `docs/verification.md` @ [`0bf35bc0` L29-L51](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/verification.md#L29-L51).
[^ver-refuse]: `docs/verification.md` @ [`0bf35bc0` L74-L76](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/verification.md#L74-L76) ("a sequence over 3840 tokens exits with code 2").
[^f-build]: `build.sh` @ [`0bf35bc0` L16-L19, L43](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/build.sh#L16-L43) (`-O3 -std=c++17 -fopenmp -mavx2 -mf16c -mfma`, `GPU_ARCH` default gfx1030).
[^f-intrin]: `src/kernels/intrinsics.h` @ [`0bf35bc0` L14-L53](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/intrinsics.h#L14-L53) (`rocm_dp4a` → `__builtin_amdgcn_sdot4(a, b, acc, false)`; `rocm_fdot2` → `__builtin_amdgcn_fdot2(…, false)`; arch gate includes gfx1030).
[^f-blocks]: `src/quant/blocks.h` @ [`0bf35bc0` L10-L51](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/quant/blocks.h#L10-L51) (`#pragma pack(push, 1)`; `block_q8_0` = u16 d + 32 i8; `block_q4_0` = u16 d + 16 B; `block_q4_K` 144 B; `block_iq3_xxs` 98 B; `block_iq1_s` 50 B; `block_q8_1` = f32 d, f32 s, 8 × i32).
[^f-q81]: `src/quant/blocks.h` @ [`0bf35bc0` L120-L149](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/quant/blocks.h#L120-L149) (per-32 `amax/127`, round, clamp ±127, `s = d·Σq`).
[^f-fwd-dot]: `src/kernels/gguf_gemm.h` @ [`0bf35bc0` L14-L92](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h#L14-L92) (`vec_dot_q8_0/q4_0/q4_K_q8_1_dp4a`; Q4_0 `d_w·(d_x·sumi − 8·s)` at L52).
[^f-fwd]: `src/kernels/gguf_gemm.h` @ [`0bf35bc0` L157-L194](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h#L157-L194) (`kernel_gguf_forward_dp4a`: `n = blockIdx.x·blockDim.x + threadIdx.x`, `b = blockIdx.y·blockDim.y + threadIdx.y`, `bw = W + n·num_blocks_K`).
[^f-bwd-dp4a]: `src/kernels/gguf_gemm.h` @ [`0bf35bc0` L254-L324](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h#L254-L324) (`backward_gguf_dx_dp4a_tile`: `acc_dx[32]`, `w_tile[4][32]`, `n0 += 4`, `dy·d_w`, `max/127` int8 re-quant, column `pack_int8x4`, `#pragma unroll 8`, `rocm_dp4a(packed_dy, packed_w_col, 0)`).
[^f-bwd-q4k]: `src/kernels/gguf_gemm.h` @ [`0bf35bc0` L326-L401](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h#L326-L401) (Q4_K: unsigned nibbles, `d_eff = d·sc` folded into dy, `subblock_min_offset += dy·dmin·m`, subtracted at L399).
[^f-bwd-iq3]: `src/kernels/gguf_gemm.h` @ [`0bf35bc0` L94-L126, L403-L453](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h#L403-L453) (IQ3_XXS forward `fdot2` L94-L126; backward 2 rows per step, `half2` dy, column re-pair, `acc_dx[g·4 + c]`).
[^f-bwd-kernel]: `src/kernels/gguf_gemm.h` @ [`0bf35bc0` L456-L569](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/gguf_gemm.h#L456-L569) (fp16 `backward_gguf_dx_fdot2_tile` L456-L510; `kernel_gguf_backward_dx` with `use_fdot2_backend` branch L512-L544; Q4_K backward kernel L546-L569; `kb = blockIdx.x·blockDim.x + threadIdx.x`, `b = blockIdx.y·…`).
[^f-calls]: Launch sites @ `0bf35bc0`: [`src/engine/layer_forward.h` L45-L101](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/engine/layer_forward.h#L45-L101); [`src/objectives/losses.h` L37, L69-L70, L169](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/objectives/losses.h#L69-L70); [`src/selftest/gate_suite.h` L95-L98, L640-L706, L1284-L1287](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/selftest/gate_suite.h#L640-L706). Every `kernel_gguf_backward_dx` launch passes `use_fdot2_backend = false`, every quantized launch uses `dim3(32, 1)` (`rg` over `src/` at the pin).
[^f-queue]: `src/queue/queue_mode.h` @ [`0bf35bc0` L440-L465](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/queue/queue_mode.h#L440-L465) (`kernel_gguf_forward_dp4a` launches; no `*_backward_dx` in the file).
[^f-losses]: `src/objectives/losses.h` @ [`0bf35bc0` L60-L72](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/objectives/losses.h#L60-L72) (vocab-projection backward through the frozen Q8_0/Q4_0 matrix via `kernel_gguf_backward_dx`).
[^f-desc]: `examples/model_desc/modernbert-large-q8_0.model_desc` @ [`0bf35bc0` L5, L22, L25-L33](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/examples/model_desc/modernbert-large-q8_0.model_desc#L5-L33) (`d_model = 1024`, `lora_rank = 16`, all weights Q8_0).
[^f-lora-fwd]: `src/kernels/lora_gemm.h` @ [`0bf35bc0` L14-L63](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/lora_gemm.h#L14-L63) (`fdot2_vector_product`: fp32 → fp16 pairs, fp32 acc, fp32 odd tail; `kernel_lora_forward_fdot2`).
[^f-lora-dhdx]: `src/kernels/lora_gemm.h` @ [`0bf35bc0` L65-L156](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/lora_gemm.h#L65-L156).
[^f-lora-dbda]: `src/kernels/lora_gemm.h` @ [`0bf35bc0` L158-L256](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/lora_gemm.h#L158-L256).
[^f-lora-launch]: `src/kernels/lora_gemm.h` @ [`0bf35bc0` L258-L269](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/kernels/lora_gemm.h#L258-L269) (`dim3(B), dim3(64)` and `dim3(div_ceil(max(N·R, R·K), 64)), dim3(64)`).
[^f-layer-fwd]: `src/engine/layer_forward.h` @ [`0bf35bc0` L45-L59](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/engine/layer_forward.h#L45-L59) (`kernel_lora_forward_fdot2, dim3(1, T_tot), dim3(64, 1)`).
[^f-design-fp16]: `docs/design.md` @ [`0bf35bc0` L117-L125](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/design.md#L117-L125).
[^f-design-table]: `docs/design.md` @ [`0bf35bc0` L67-L71](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/design.md#L67-L71) (kernel table; LoRA "Split data-parallel / feature-parallel, no atomics").
[^f-gate1]: `src/selftest/gate_suite.h` @ [`0bf35bc0` L28-L156](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/selftest/gate_suite.h#L28-L156) (Part 1: `B_lin = 4, K_lin = 256, N_lin = 64`; FP32 reference L65-L77; launches L82-L104; cosine thresholds L152-L156).
[^f-gate-fd]: `src/selftest/gate_suite.h` @ [`0bf35bc0` L192-L263, L1598-L1624, L1712](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/selftest/gate_suite.h#L192-L263) (`eps_fd = 1e-3f`, central difference, `> 1e-3f` fail; GRPO via `verify_grpo_surrogate_and_kl_fd_gate` L267-L269; marker `eps_fd = 1e-2f` L1598, fail at L1712).
[^f-gate6]: `src/selftest/gate_suite.h` @ [`0bf35bc0` L1264-L1300](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/selftest/gate_suite.h#L1264-L1300) (3-arm skew; `skew_y_q8·3 < skew_y_q4 && skew_dx_q8·3 < skew_dx_q4`).
[^f-grpo-fd]: `src/objectives/losses.h` @ [`0bf35bc0` L176-L266](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/src/objectives/losses.h#L176-L266) (`verify_grpo_surrogate_and_kl_fd_gate`: host logits, `eps_fd = 5e-4f`, pass if `< 1e-4f` for clipped and unclipped).
[^f-stab]: `docs/stability-rocm.md` @ [`0bf35bc0` L59-L92](https://github.com/fgroo/rdna2-gguf-posttrainer/blob/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06/docs/stability-rocm.md#L59-L92).
[^probe]: Box probe 2026-12-01, Debian hipcc 5.7.1 / HIP 5.7.31921 / clang 17.0.6, `--offload-arch=gfx1030`, source @ `0bf35bc07ab8f79714d771cb9f9f1df2007bbf06`: [`probes/gguf-posttrainer-backward-2026-12-01/`](../../probes/gguf-posttrainer-backward-2026-12-01/README.md) (`summary.txt`, `isa-census.txt`, `resusage-*.txt`, `variant-*.patch`). Not ROCm 7.14.0.
[^wiki-vgpr]: rdna-hip-wiki `silicon/occupancy/vgpr-occupancy.md` @ [`21b7ac68` L16](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/vgpr-occupancy.md#L16) (1024 VGPR/SIMD32, granule 16, max 16).
[^wiki-vgpr-lb]: rdna-hip-wiki `silicon/occupancy/vgpr-occupancy.md` @ [`21b7ac68` L29, L105-L107](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/vgpr-occupancy.md#L105-L107) (set `MAX_THREADS` to the real block size; `amdgpu_flat_work_group_size` "so the compiler does not budget a 1024-thread block you never launch").
[^wiki-lds]: rdna-hip-wiki `silicon/lds-and-tiles/lds-occupancy.md` @ [`21b7ac68` L25](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/lds-and-tiles/lds-occupancy.md#L25) (WGP 131072 B pool, 65536 B per-WG cap).
[^wiki-composite]: rdna-hip-wiki `silicon/occupancy/occupancy-composite.md` @ [`21b7ac68` L86](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/occupancy-composite.md#L86) (barrier term `min(MaxWaves/N, 32)` WGP; `N == 1` free).
[^wiki-scratch]: rdna-hip-wiki `silicon/occupancy/scratch-occupancy.md` @ [`21b7ac68` L16-L28](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/scratch-occupancy.md#L16-L28) (private segment is not in the waves/SIMD min; treat `> 0` as an inner-loop reject for latency).
[^wiki-dot]: rdna-hip-wiki `silicon/occupancy/dot-issue-occupancy.md` @ [`21b7ac68` L48](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/occupancy/dot-issue-occupancy.md#L48) (keep the `C` form: `v_dot2c_f32_f16` / `v_dot4c_i32_i8`).
[^wiki-arch]: rdna-hip-wiki `silicon/arch-and-memory/architecture.md` @ [`21b7ac68` L686](https://github.com/BlivionIaG/rdna-hip-wiki/blob/21b7ac68e161e2bab13a088d8263831cc9aecffd/silicon/arch-and-memory/architecture.md#L686) (ROCm GPU arch specs row: Radeon PRO V620 gfx1030, 72 CU); 72 CU / 2 = 36 WGP, × 4 SIMD32 = 144 (arithmetic).
