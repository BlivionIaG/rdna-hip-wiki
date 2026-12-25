# Integer multiply & 24-bit MAD lowering probe (gfx1030, 2026-12-25)

Compile-only probe backing [../../silicon/occupancy/int-mul-24bit-occupancy.md](../../silicon/occupancy/int-mul-24bit-occupancy.md).

- Compiler: Compiler Explorer `clang-rocm-71400` (`ROCm/llvm-project@46fcb339fb61119b337f973c7ca9e710a319fdd0`), `--offload-arch=gfx1030 -O3`.
- `-nogpulib -nogpuinc`: `llvm.amdgcn.mul.{u,i}24.i32` stands in for HIP `__umul24` / `__mul24` (which route through `__ockl_mul24_{u,i}32`).
- Rebuild: `sh build.sh`.
