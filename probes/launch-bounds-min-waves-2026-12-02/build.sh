#!/usr/bin/env bash
# Rebuild the probe source from Dictor/project-maya-gfx1030-docker at fa3cc909e4 (kernel text is fetched, not vendored here).
set -euo pipefail
SHA=fa3cc909e4252b4d8fd80bddb9870580a5e976e7
curl -sfL "https://raw.githubusercontent.com/Dictor/project-maya-gfx1030-docker/$SHA/src/hy4/hy4_kernels.cu" -o hy4_kernels.cu
sed -n 58,73p hy4_kernels.cu > helpers.inc            # warp_sum / warp_max
sed -n 931,938p hy4_kernels.cu >> helpers.inc          # gfx1030 hy4_fdot2 (__builtin_amdgcn_fdot2) + hy4_pack_h2_rn
sed -n 1093,1258p hy4_kernels.cu | sed 's/__launch_bounds__(512, 2)/LB/' > kernel_body.inc   # kTile64 + attn_fdot2_64h_kernel
{ cat ce_pre.h helpers.inc; printf '\nconstexpr int kRowW = 288;\n'; cat kernel_body.inc
  printf '\ntemplate __global__ void attn_fdot2_64h_kernel<false>(const float*, int, const void*, int, const int*, int, const int*, const int*, float, const float*, float*, int);\n'
  printf 'template __global__ void attn_fdot2_64h_kernel<true>(const float*, int, const void*, int, const int*, int, const int*, const int*, float, const float*, float*, int);\n'; } > ce_src.hip
# Compiler Explorer clang-rocm-71400, one compile per hint:
python3 ce_run.py
# Local cross-check (Debian clang 17 / hipcc 5.7.1 gave the same 148/153 VGPR at (512,2)):
# clang++-17 -x hip --offload-arch=gfx1030 --cuda-device-only -nogpulib -nogpuinc -O3 -S -fms-extensions \
#   -DLB='__attribute__((amdgpu_flat_work_group_size(1,512),amdgpu_waves_per_eu(2)))' ce_src.hip -o local.s
