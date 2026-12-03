#!/usr/bin/env bash
# Rebuild every number in results.txt / order_model.out. No GPU needed (no silicon run in this probe).
set -euo pipefail
cd "$(dirname "$0")"
# 1. Box: Debian clang 17.0.6 (the clang under Debian hipcc 5.7.1), header-free variants.
for V in 0 1 2 3 4 5 6 7 8 10 11; do
  clang++-17 -x hip --offload-arch=gfx1030 --cuda-device-only -nogpulib -nogpuinc -O3 -S -DVARIANT=$V reduce_probe.hip -o local17_v$V.s
done
# 2. Box: real HIP 5.7.1 headers (__shfl_xor / __shfl_down as shipped).
hipcc --offload-arch=gfx1030 --cuda-device-only -O3 -S hip_real.hip -o hipcc571_real.s
# 3. Compiler Explorer: ROCm 7.14.0, ROCm 10.0.0 and LLVM trunk (-g0: CE's default -g asserts in ROCm 10.0 LiveRegUnits).
python3 ce_run.py clang-rocm-71400,clang-rocm-100000,clang_trunk 0,1,2,3,4,5,6,7,8,10,11
# 4. Host model of the reduction ORDER (float bit identity), not silicon.
gcc -O2 -ffp-contract=off -fno-fast-math -o order_model order_model.c -lm && ./order_model > order_model.out
python3 stats.py local17_v*.s ce_*_v*.s
