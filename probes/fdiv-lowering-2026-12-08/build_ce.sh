#!/bin/sh
# Compiler Explorer clang-rocm-71400 (ROCm 7.14.0 amdclang), header-free NOHIP path.
set -e; C=clang-rocm-71400
for spec in "default|" "nocr|-fno-hip-fp32-correctly-rounded-divide-sqrt" "nocr_ftz|-fno-hip-fp32-correctly-rounded-divide-sqrt -fgpu-flush-denormals-to-zero" "ftz|-fgpu-flush-denormals-to-zero" "fastmath|-ffast-math"; do
  tag=${spec%%|*}; fl=${spec#*|}; python3 ce.py $C $tag "$fl"; echo "== ROCm 7.14 $tag: $fl"; python3 parse.py ce_${C}_$tag.s; done
python3 ce.py $C default "" --ll; python3 ce.py $C nocr "-fno-hip-fp32-correctly-rounded-divide-sqrt" --ll
