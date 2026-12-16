#!/bin/sh
# Rebuild every artifact in this folder (box: Debian hipcc 5.7.1 / clang 17.0.6; CE: godbolt.org API, clang-rocm-71400 = ROCm/llvm-project 46fcb339).
set -e
B="-x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S"
python3 ce.py clang-rocm-71400 bf16_nohdr.hip ce714_gfx1030.s "$B --offload-arch=gfx1030"
python3 ce.py clang-rocm-71400 bf16_nohdr.hip ce714_gfx1100.s "$B --offload-arch=gfx1100 -DGFX11"
clang++-17 $B --offload-arch=gfx1030 bf16_nohdr.hip -o clang17_gfx1030.s
clang++-17 $B --offload-arch=gfx1100 -DGFX11 bf16_nohdr.hip -o clang17_gfx1100.s
hipcc --offload-arch=gfx1030 --offload-device-only -O3 -S bf16_hdr571.hip -o hipcc571_hdr_gfx1030.s
for f in ce714_gfx1030 ce714_gfx1100 clang17_gfx1030 clang17_gfx1100 hipcc571_hdr_gfx1030; do python3 count.py $f.s > results_$f.txt; done
python3 check_model.py > check_model.out
