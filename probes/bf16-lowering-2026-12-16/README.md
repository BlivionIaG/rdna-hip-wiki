# bf16-lowering probe (2026-12-16)

Page: [silicon/occupancy/bf16-lowering-occupancy.md](../../silicon/occupancy/bf16-lowering-occupancy.md)

| File | What |
|---|---|
| `bf16_nohdr.hip` | All probe kernels with native `__bf16` / `ext_vector_type(2) __bf16`, no HIP headers (CE `clang-rocm-*` has no device libs). This is what the ROCm 7.14 `amd_hip_bf16.h` (rocm-systems `81f82fee`) lowers `__hadd`/`__hmul`/`__hfma`/`__hfma2` to. `-DGFX11` adds the gfx11-only `__builtin_amdgcn_fdot2_f32_bf16` kernel |
| `bf16_hdr571.hip` | `__hadd` / `__hfma` / `__hfma2` / `__hmax` through the real Debian HIP 5.7.1 header (struct type, manual RNE) → `hipcc571_hdr_gfx1030.s` |
| `ce714_gfx1030.s`, `ce714_gfx1100.s` | Compiler Explorer `clang-rocm-71400`, `-x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S --offload-arch=…` |
| `clang17_gfx1030.s`, `clang17_gfx1100.s` | Box Debian clang 17.0.6 (the hipcc 5.7.1 compiler), same flags. **The three plain-C GEMV kernels (`k_gemv_bf16`, `k_gemv_f16_c`, `k_gemv_bf16_bfacc`) came out as "store 0" on clang 17 (loop deleted); not investigated, rows unused** |
| `results_*.txt` | `count.py` tables: VGPR / SGPR / LDS / private bytes / VGPR-only waves per SIMD32 / instruction classes for the whole kernel and the innermost loop |
| `count.py` | Per-kernel counter (reads `.amdhsa_kernel` blocks; loop = shortest `.LBB` → `s_cbranch` back edge) |
| `check_model.py` → `check_model.out` | Host model: f32-fma-then-RNE vs correctly rounded bf16 fma (200k targeted triples), bf16×bf16 product exactness in f32, RNE redundancy after `v_max_f32`, clang 17 truncation vs RNE |
| `ce.py`, `build.sh` | Drivers; `sh build.sh` rebuilds everything |

Compiled 2026-12-16 (Europe/Paris). No silicon run (the box has no GPU). No tok/s.
