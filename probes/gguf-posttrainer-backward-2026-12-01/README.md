# Probe: fgroo/rdna2-gguf-posttrainer quantized GEMM / LoRA kernels on gfx1030 (2026-12-01)

Companion to [kernels/quant/gguf-posttrainer-backward.md](../../kernels/quant/gguf-posttrainer-backward.md).

**Source under test.** `fgroo/rdna2-gguf-posttrainer` @ `0bf35bc07ab8f79714d771cb9f9f1df2007bbf06` (MIT), unmodified `src/main.cpp`. That file pulls the whole program in as one translation unit. <https://github.com/fgroo/rdna2-gguf-posttrainer/tree/0bf35bc07ab8f79714d771cb9f9f1df2007bbf06>

**Toolchain.** Box Debian `hipcc` 5.7.1 (HIP 5.7.31921, Debian clang 17.0.6). See `toolchain.txt`. This is **not** the ROCm 7.14.0 dest pin and **not** the repo's tested ROCm 7.2 / 10.1. Re-check the VGPR numbers on those before relying on them. This is a compile-only probe. Nothing ran on a GPU and nothing was timed.

## Commands

Flags are the repo's `build.sh` flags plus device-only and resource remarks:

```bash
git clone https://github.com/fgroo/rdna2-gguf-posttrainer && git -C rdna2-gguf-posttrainer checkout 0bf35bc07ab8f79714d771cb9f9f1df2007bbf06
/usr/bin/hipcc -O3 -std=c++17 -fopenmp -mavx2 -mf16c -mfma --offload-arch=gfx1030 \
  --cuda-device-only -c rdna2-gguf-posttrainer/src/main.cpp \
  -Rpass-analysis=kernel-resource-usage -save-temps -o main.dev.o > resusage-base.txt 2>&1
python3 parse.py resusage-*.txt > summary.txt
python3 isa-census.py main-hip-amdgcn-amd-amdhsa-gfx1030.s > isa-census.txt
```

Variants. These are local edits for the probe only, not proposals to upstream. Each patch is applied to a copy of `src/`, then compiled with the same command:

| File | Change |
|---|---|
| `resusage-base.txt` | unmodified source |
| `resusage-v1-unroll-full.txt` | `variant-v1-unroll-full.patch`: `#pragma unroll 8` → `#pragma unroll` on the three backward-tile `j` loops in `gguf_gemm.h` |
| `resusage-v2-launch-bounds-32.txt` | `variant-v2-launch-bounds-32.patch`: `__launch_bounds__(32)` (the real launch block size) on the four `kernel_gguf_*backward_dx*` kernels |
| `resusage-v3-lb32-unroll-full.txt` | `variant-v3-lb32-unroll-full.patch`: v1 + v2 together |

## Files

- `toolchain.txt`: `hipcc --version` output and Debian package versions.
- `resusage-*.txt`: raw `-Rpass-analysis=kernel-resource-usage` remarks for every kernel in the TU. Paths are made relative to the repo root.
- `summary.txt`: `parse.py` output, covering the GEMM, LoRA, dense and quantize kernels only.
- `isa-census.txt`: `isa-census.py` output from the base `-save-temps` `.s`. It counts DOT instructions, global, buffer (private segment) and LDS instructions per `gguf` / `lora` kernel. It also counts wave32 and WGP-mode kernels.
- `parse.py`, `isa-census.py`: the scripts.

## Headline numbers (base, from `summary.txt`)

| Kernel | VGPR | Scratch B/lane | VGPR spill | LDS | Waves/SIMD (compiler) |
|---|---|---|---|---|---|
| `kernel_gguf_forward_dp4a` (Q8_0/Q4_0) | 26 | 0 | 0 | 0 | 16 |
| `kernel_gguf_backward_dx` (Q8_0/Q4_0) | 56 | **304** | 0 | 0 | 16 |
| `kernel_gguf_q4_K_backward_dx_dp4a` | 60 | **272** | 0 | 0 | 16 |
| `kernel_gguf_iq3_xxs_backward_dx_fdot2` | 64 | 0 | 0 | 0 | 16 |
| `kernel_gguf_iq1_s_backward_dx_dp4a` | **128** | 76 | **34** | 0 | **8** |
| `kernel_lora_forward_fdot2` / `_backward_dh_dx_` / `_backward_db_da_` | 18 / 14 / 18 | 0 | 0 | 0 | 16 |

All 56 kernels in the object are wave32 (`.amdhsa_wavefront_size32 1`) and WGP mode (`.amdhsa_workgroup_processor_mode 1`). The `sdot4` / `fdot2` calls lower to the 4-byte VOP2 forms `v_dot4c_i32_i8_e32` / `v_dot2c_f32_f16_e32` (`isa-census.txt`). The base backward-dx private segment is real private-array traffic, not spills (0 VGPR spill). It shows up as MUBUF `buffer_store_*` / `buffer_load_dword` on the scratch resource: 231 stores and 92 loads in `kernel_gguf_backward_dx`, 104 and 48 in the Q4_K kernel.

Variants (backward-dx kernels only):

| Kernel | v1 unroll | v2 `__launch_bounds__(32)` | v3 both |
|---|---|---|---|
| `kernel_gguf_backward_dx` | 128 VGPR, 275 spill, 216 B, 8 w | = base (56, 304 B, 16 w) | **183 VGPR, 0 scratch, 5 w** |
| `kernel_gguf_q4_K_backward_dx_dp4a` | 128, 185 spill, 412 B, 8 w | = base (60, 272 B, 16 w) | **250 VGPR, 0 scratch, 4 w** |
| `kernel_gguf_iq1_s_backward_dx_dp4a` | = base | **159 VGPR, 0 spill, 0 scratch, 6 w** | 159, 0, 0, 6 w |
| `kernel_gguf_iq3_xxs_backward_dx_fdot2` | = base (64, 0, 16 w) | = base | = base |
