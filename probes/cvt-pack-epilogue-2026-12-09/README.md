# Probe: epilogue conversion lowering (f32 → f16 / bf16 / int8) on gfx1030, 2026-12-09

Page: [silicon/occupancy/cvt-pack-epilogue-occupancy.md](../../silicon/occupancy/cvt-pack-epilogue-occupancy.md). Compile-only (no GPU, and no local hipcc on the box this run). No timing, no tok/s.

| File | What |
|---|---|
| `cvt_probe.hip` | k0 RNE cast pair, k1 `__builtin_amdgcn_cvt_pkrtz`, k2 8×f32·s → 4 half2 RNE (dwordx4 store), k3 same with pkrtz, k4 int8 quant fminf/fmaxf + rintf, k5 same with `__builtin_amdgcn_fmed3f`, k6 integer-domain clamp, k7 bf16 RNE by hand, k8 bf16 truncate. 256 threads, 0 LDS. |
| `build_ce.sh`, `ce.py` | Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0; clang 23.0.0git, ROCm/llvm-project `46fcb339fb61119b337f973c7ca9e710a319fdd0`), header-free, five flag sets → `ce_clang-rocm-71400_<tag>.s`, plus `.ll` for `default` and `nocontract` |
| `parse.py` | VGPR / SGPR / Occupancy + instruction counts per kernel |
| `results_rocm714.txt` | Parsed table for all five flag sets (identical across flags) |
