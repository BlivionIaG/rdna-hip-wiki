#!/bin/sh
# Rebuild every artifact (CE: godbolt.org API, clang-rocm-71400 = ROCm/llvm-project 46fcb339fb61119b337f973c7ca9e710a319fdd0).
set -e
B="-x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S"
python3 ce.py clang-rocm-71400 mul24.hip ce714_gfx1030.s "$B --offload-arch=gfx1030"
python3 ce.py clang-rocm-71400 mul24.hip ce714_gfx1030.ll "$B -emit-llvm --offload-arch=gfx1030"
python3 count.py ce714_gfx1030.s > results_ce714_gfx1030.txt
