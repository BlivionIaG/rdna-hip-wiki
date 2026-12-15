#!/bin/sh
# Rebuild every artifact in this folder (box: Debian hipcc 5.7.1 / clang 17.0.6; CE: godbolt.org API).
set -e
python3 ce.py clang-rocm-71400  byteperm_nohdr.hip ce_clang-rocm-71400.s
python3 ce.py clang-rocm-100000 byteperm_nohdr.hip ce_clang-rocm-100000.s
clang++-17 -x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S byteperm_nohdr.hip -o clang17_nohdr.s
hipcc --offload-arch=gfx1030 --offload-device-only -O3 -S byteperm_hdr.hip -o hipcc571_hdr.s
for f in ce_clang-rocm-71400 ce_clang-rocm-100000 clang17_nohdr; do python3 count.py $f.s > results_$f.txt; done
python3 count.py hipcc571_hdr.s > results_hipcc571_hdr.txt
python3 check_model.py > check_model.out
