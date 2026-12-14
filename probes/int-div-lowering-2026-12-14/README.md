# int-div-lowering probe (2026-12-14)

Page: [silicon/occupancy/int-div-lowering-occupancy.md](../../silicon/occupancy/int-div-lowering-occupancy.md)

| File | What |
|---|---|
| `int_div.hip` | Main probe kernels (HIP headers). Built with hipcc 5.7.1 → `int_div.s` (COV4), `int_div_cov5.s` (`-mcode-object-version=5`) |
| `int_div_nohdr.hip` | The same kernels without headers, for Compiler Explorer → `int_div_714.s` (`clang-rocm-71400`) |
| `loop_div.hip` | Strided-loop runtime / fastdiv / carry variants → `loop_div_714.s`, `loop_div_57.s` |
| `div24.hip` | Known-24-bit / 16-bit operands → `div24_714.s`, `div24_1000.s` (`clang-rocm-100000`), `div24_trunk.s` (`clang_trunk`), `div24_57.s` |
| `count.py` | Per-kernel VGPR / instruction / opcode-class counter (`python3 count.py file.s`) |
| `loopbody.py` | Loop-body (back-edge block) counter |
| `check_fastdiv.py` | Host exactness check of ggml fastdiv and the float-reciprocal trick |
| `ce*.py` | Compiler Explorer API drivers (`-x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S`) |
| `repro_div24.hip` | **Silicon repro, not run** (the box has no GPU). Run it on a V620 with ROCm 7.14 to confirm or refute the 24-bit float-path off-by-one |

Toolchains: Debian hipcc 5.7.1 (clang 17.0.6), CE `clang-rocm-71400`, `clang-rocm-100000` and `clang_trunk`, compiled on 2026-12-14. No silicon run. No tok/s.
