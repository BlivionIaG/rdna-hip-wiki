# dot-formation probe (2026-12-17)

Page: [silicon/occupancy/dot-formation-occupancy.md](../../silicon/occupancy/dot-formation-occupancy.md)

| File | What |
|---|---|
| `dotform.hip` | 31 kernels, no HIP headers (CE `clang-rocm-*` has no device libs). Plain-C int8 / u8 / int4 / fp16 dot idioms next to the `__builtin_amdgcn_sdot4/udot4/sdot8/fdot2` reference, single-shot and K-loop (NK = 64 packed words per row) |
| `ce714_gfx1030.s` | Compiler Explorer `clang-rocm-71400` (ROCm/llvm-project `46fcb339fb61119b337f973c7ca9e710a319fdd0`), `-x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S --offload-arch=gfx1030` |
| `ce714_gfx1030_noslp.s` | same plus `-fno-slp-vectorize` |
| `ce714_gfx1030_fast.s` | same plus `-ffast-math` |
| `ce714_gfx1030.ll` | same flags plus `-emit-llvm` (shows `llvm.vector.reduce.add.v4i32` for the char4 shapes) |
| `clang17_gfx1030.s` | Box Debian clang 17.0.6 (the hipcc 5.7.1 compiler), same flags |
| `results_*.txt` | `count.py` tables: VGPR / SGPR / LDS / VGPR-only waves per SIMD32 / instruction classes for the whole kernel and the innermost loop; `w/it` and `valu/w` = words per loop iteration and loop VALU per packed word (blank where the loop counter uses `s_cmpk`, e.g. `k_i8_loop_bytes`, or on clang 17) |
| `ce.py`, `build.sh`, `count.py` | Drivers; `sh build.sh` rebuilds everything |
| `toolchain.txt` | Compiler version strings |

Compiled 2026-12-17 (Europe/Paris). No silicon run (the box has no GPU). No tok/s.
