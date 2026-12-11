# trig-rsqrt-lowering-2026-12-11

Compile-only probe for [silicon/occupancy/trig-rsqrt-lowering-occupancy.md](../../silicon/occupancy/trig-rsqrt-lowering-occupancy.md).

- `rope_probe.hip`: sin/cos spellings, inv_freq, full RoPE (q+k, head_dim 128), RMSNorm rsqrt spellings.
- Debian hipcc 5.7.1 (clang 17.0.6 + rocm-device-libs-17): `hipcc -x hip --offload-arch=gfx1030 -O3 --cuda-device-only -S [-fgpu-flush-denormals-to-zero | -ffast-math] rope_probe.hip` → `h571_*.s`; `python3 parse.py h571_default.s` → `results_h571.txt`.
- `nohip.hip` on Compiler Explorer `clang-rocm-71400` with `-nogpulib -nogpuinc` (`python3 ce.py clang-rocm-71400 nohip.hip n714 "-nogpulib -nogpuinc"`) → `ce_clang-rocm-71400_n714.s`, `results_ce714.txt`. CE has no device libs for ROCm 7.14, so ocml paths are 5.7.1 only.
- No silicon run. Occupancy = compiler `; Occupancy:` comment.
