# Probe: FP32 divide / reciprocal / rsqrt lowering on gfx1030, 2026-12-08

Page: [silicon/occupancy/fdiv-lowering-occupancy.md](../../silicon/occupancy/fdiv-lowering-occupancy.md). Compile-only (no GPU on the box). No timing, no tok/s.

| File | What |
|---|---|
| `fdiv_probe.hip` | k0 `a/b`, k1 `__fdividef`, k2 `a*__builtin_amdgcn_rcpf(b)`, k3 `1/x`, k4 `1/sqrtf(x)`, k5 `__builtin_amdgcn_rsqf`, k6 8 accumulators `/ l`, k7 one `1/l` + 8 multiplies. 256 threads, 0 LDS. |
| `build_local.sh` | Box Debian hipcc 5.7.1 (HIP 5.7.31921, clang 17.0.6), real HIP headers; 5 flag sets → `h571_<tag>.s`, `results_hipcc571.txt` |
| `build_ce.sh`, `ce.py` | Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0), header-free `-DNOHIP` path (`__fdividef` copied from the upstream header body, `sqrtf` = `__builtin_sqrtf`) → `ce_clang-rocm-71400_<tag>.s`, `results_rocm714.txt`, plus `.ll` for default and `nocr` |
| `parse.py` | VGPR / SGPR / LDS / scratch / Occupancy + instruction counts per kernel |

Flag tags: `default` (none), `nocr` = `-fno-hip-fp32-correctly-rounded-divide-sqrt`, `nocr_ftz` = `nocr` + `-fgpu-flush-denormals-to-zero`, `ftz` = `-fgpu-flush-denormals-to-zero`, `fastmath` = `-ffast-math`.
