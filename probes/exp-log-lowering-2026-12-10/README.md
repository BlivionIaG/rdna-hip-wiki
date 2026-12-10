# Probe: FP32 exp / exp2 / log lowering on gfx1030 (softmax lens), 2026-12-10

Page: [silicon/occupancy/exp-log-lowering-occupancy.md](../../silicon/occupancy/exp-log-lowering-occupancy.md). Compile-only (no GPU, no local hipcc on the box). No timing, no tok/s.

| File | What |
|---|---|
| `exp_probe.hip` | e0 `expf`, e1 `__expf`, e2 `exp2f`, e3 `__builtin_amdgcn_exp2f`; l0 `logf`, l1 `__logf`, l2 `log2f`, l3 `__builtin_amdgcn_logf`; s0–s3: one 16-score softmax row per lane (max, exp, sum, `rcpf`, store) with the four exp spellings. 256 threads, 0 LDS. |
| `build_ce.sh`, `ce.py` | Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0), `-x hip --offload-arch=gfx1030 --cuda-device-only -O3 -S`, header-free `-nogpulib -nogpuinc -DNOHIP` path (CE has no ROCm device libs / HIP runtime for this compiler: a header build fails with "cannot find ROCm device library"). The `NOHIP` bodies copy upstream `__clang_hip_math.h` @ llvm-project `bb8b6e5dd1f6bc9f04611dad29e1d15475713a91`. |
| `parse.py` | VGPR / SGPR / LDS / scratch / Occupancy + instruction counts per kernel |
| `results_rocm714.txt` | Parser output for the 4 flag sets |
| `ce_clang-rocm-71400_<tag>.s` / `.ll` | Saved asm (all tags) and IR (`default`, `ftz`, `fastmath`) |

Flag tags: `default` (none), `ftz` = `-fgpu-flush-denormals-to-zero`, `afn` = `-fapprox-func`, `fastmath` = `-ffast-math`.
