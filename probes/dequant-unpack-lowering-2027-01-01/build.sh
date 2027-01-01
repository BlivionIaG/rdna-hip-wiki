#!/bin/sh
# Rebuild: godbolt.org API, clang-rocm-71400 = ROCm/llvm-project 46fcb339fb61119b337f973c7ca9e710a319fdd0.
set -e
B="-x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S --offload-arch=gfx1030"
python3 ce.py clang-rocm-71400 unpack.hip ce714_gfx1030.s "$B"
python3 ce.py clang-rocm-71400 unpack.hip ce714_gfx1030_fast.s "$B -ffast-math"
