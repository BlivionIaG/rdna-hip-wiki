# Probe: u4 dot8 + offset vs signed i4 dot8, and nontemporal load width (gfx1030), 2026-12-07

Page: [kernels/quant/u4-dot8-offset.md](../../kernels/quant/u4-dot8-offset.md). Compile-only (no GPU on the box).

| File | What |
|---|---|
| `dot8_probe.hip` | Toy Q4_0 × Q8_1 row-dot, modes 0 `sdot4` / 1 `udot8` per-block pack / 2 `udot8` pre-packed / 3 `sdot8` exact / 4 `sdot8` balanced (lossy); NT 0/1/2; `nt_width<0|1>` (2×16-bit vs 32-bit nontemporal) |
| `build.sh` | hipcc 5.7.1 build + Compiler Explorer ROCm 7.14 (`ce.py`, `ce_ll.py`) + host model |
| `parse.py` | VGPR/SGPR/LDS/scratch/Occupancy + dot / load / `slc` counts per kernel |
| `results_hipcc571.txt`, `results_rocm714.txt` | parse output |
| `nibble_model.c` / `.out` | Host emulation of `v_dot8_u32_u4` / `v_dot8_i32_i4` (clamp 0): exhaustive 16×256 + 200k random blocks |
| `*.s`, `*.ll` | Saved ISA (clang 17, ROCm 7.14) and ROCm 7.14 IR |
