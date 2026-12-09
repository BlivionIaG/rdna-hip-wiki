#!/bin/sh
# Compiler Explorer clang-rocm-71400 (ROCm 7.14.0 amdclang, ROCm/llvm-project 46fcb339), header-free.
set -e; C=clang-rocm-71400
for spec in "default|" "fastmath|-ffast-math" "noieee|-mno-amdgpu-ieee -fno-honor-nans" "nocontract|-ffp-contract=off" "ftz|-fgpu-flush-denormals-to-zero"; do
  tag=${spec%%|*}; fl=${spec#*|}; python3 ce.py $C $tag "$fl"; echo "== ROCm 7.14 $tag: $fl"; python3 parse.py ce_${C}_$tag.s; done
python3 ce.py $C default "" --ll; python3 ce.py $C nocontract "-ffp-contract=off" --ll
