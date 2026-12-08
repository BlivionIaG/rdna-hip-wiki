#!/bin/sh
# Box: Debian hipcc 5.7.1 (HIP 5.7.31921, Debian clang 17.0.6). Compile-only; no GPU on the box.
set -e
run() { tag=$1; shift; mkdir -p h571_$tag; (cd h571_$tag && hipcc --offload-arch=gfx1030 -O3 -c --save-temps "$@" ../fdiv_probe.hip -o p.o 2>/dev/null && cp fdiv_probe-hip-amdgcn-amd-amdhsa-gfx1030.s ../h571_$tag.s && cp fdiv_probe-hip-amdgcn-amd-amdhsa-gfx1030.ll ../h571_$tag.ll 2>/dev/null || true); rm -rf h571_$tag; echo "== hipcc 5.7.1 $tag: $*"; python3 parse.py h571_$tag.s; }
run default
run nocr -fno-hip-fp32-correctly-rounded-divide-sqrt
run nocr_ftz -fno-hip-fp32-correctly-rounded-divide-sqrt -fgpu-flush-denormals-to-zero
run ftz -fgpu-flush-denormals-to-zero
run fastmath -ffast-math
