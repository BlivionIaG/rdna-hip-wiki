#!/bin/sh
# Rebuild every artifact (box: Debian clang 17.0.6 = hipcc 5.7.1 compiler; CE: godbolt.org API, clang-rocm-71400 = ROCm/llvm-project 46fcb339fb61119b337f973c7ca9e710a319fdd0).
set -e
B="-x hip --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S"
python3 ce.py clang-rocm-71400 dotform.hip ce714_gfx1030.s "$B --offload-arch=gfx1030"
python3 ce.py clang-rocm-71400 dotform.hip ce714_gfx1030_noslp.s "$B --offload-arch=gfx1030 -fno-slp-vectorize"
python3 ce.py clang-rocm-71400 dotform.hip ce714_gfx1030_fast.s "$B --offload-arch=gfx1030 -ffast-math"
python3 ce.py clang-rocm-71400 dotform.hip ce714_gfx1030.ll "$B -emit-llvm --offload-arch=gfx1030"
clang++-17 $B --offload-arch=gfx1030 dotform.hip -o clang17_gfx1030.s
for f in ce714_gfx1030 ce714_gfx1030_noslp ce714_gfx1030_fast clang17_gfx1030; do python3 count.py $f.s > results_$f.txt; done
