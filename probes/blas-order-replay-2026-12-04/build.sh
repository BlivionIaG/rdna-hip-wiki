#!/bin/sh
# Box: Debian hipcc 5.7.1 (HIP 5.7.31921, Debian clang 17.0.6). Compile-only; no GPU.
set -e
hipcc --offload-arch=gfx1030 -O3 -c --save-temps mix_probe.hip -o mix_probe.o
python3 parse.py > results.txt
gcc -O2 -ffp-contract=off -o order_model order_model.c -lm && ./order_model > order_model.out
