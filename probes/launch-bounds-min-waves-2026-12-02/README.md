# Probe: `__launch_bounds__(512, k)` on a 148-VGPR fdot2 kernel (gfx1030), 2026-12-02

Page: [silicon/occupancy/launch-bounds-min-waves-floor.md](../../silicon/occupancy/launch-bounds-min-waves-floor.md)

- `build.sh` fetches `src/hy4/hy4_kernels.cu` from Dictor/project-maya-gfx1030-docker at `fa3cc909e4252b4d8fd80bddb9870580a5e976e7`, extracts `attn_fdot2_64h_kernel` and its helpers, and replaces the launch bound with a macro `LB`.
- `ce_pre.h` is a header-free shim (`-nogpuinc -nogpulib`) for `threadIdx`, `__syncthreads`, `float2`/`uint4`, `__byte_perm`, and the lane xor (`ds_bpermute`). It replaces only the HIP headers. The kernel body is unchanged.
- `ce_run.py` compiles one variant per hint on Compiler Explorer `clang-rocm-71400` and prints `; NumVgprs`, `; ScratchSize`, `; Occupancy`, `.vgpr_spill_count`, and the `v_dot2c_f32_f16` count.
- The kernel text is not copied into this repo. Rerun `build.sh` to regenerate it.
