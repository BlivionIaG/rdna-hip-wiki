#!/bin/sh
# Box: Debian hipcc 5.7.1 (HIP 5.7.31921, Debian clang 17.0.6). Compile-only; no GPU on the box.
set -e
hipcc --offload-arch=gfx1030 -O3 -c --save-temps dot8_probe.hip -o dot8_probe.o
python3 parse.py dot8_probe-hip-amdgcn-amd-amdhsa-gfx1030.s > results_hipcc571.txt
# Compiler Explorer ROCm 7.14.0 (header-free NOHIP path)
python3 ce.py clang-rocm-71400 && sed -i 's/^        /\t/' ce_clang-rocm-71400.s && python3 parse.py ce_clang-rocm-71400.s > results_rocm714.txt
gcc -O2 -o nibble_model nibble_model.c -lm && ./nibble_model > nibble_model.out
python3 ce_ll.py
