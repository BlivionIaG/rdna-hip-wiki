# byte-perm-lowering probe (2026-12-15)

Page: [silicon/occupancy/byte-perm-lowering-occupancy.md](../../silicon/occupancy/byte-perm-lowering-occupancy.md)

| File | What |
|---|---|
| `byteperm_nohdr.hip` | All probe kernels, no HIP headers (CE `clang-rocm-*` has no device libs). Carries the **old** `__byte_perm` body (hipcc 5.7.1 / rocm-systems `release/therock-7.14`) and the **new** body (rocm-systems develop `7854e2f6`) as `byte_perm_old` / `byte_perm_new` |
| `byteperm_hdr.hip` | The runtime-selector case through the real hipcc 5.7.1 header `__byte_perm` → `hipcc571_hdr.s` |
| `ce_clang-rocm-71400.s`, `ce_clang-rocm-100000.s` | Compiler Explorer output, `-x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3 -g0 -S` |
| `clang17_nohdr.s` | Box Debian clang 17.0.6 (the hipcc 5.7.1 compiler), same flags |
| `results_*.txt` | `count.py` tables: VGPR / SGPR / LDS bytes / private bytes / VGPR-only waves per SIMD / instruction classes |
| `count.py` | Per-kernel counter (reads `.amdhsa_kernel` blocks) |
| `check_model.py` → `check_model.out` | Host model of `v_perm_b32` (RDNA2 ISA op 836 pseudo-code) and exactness checks: new `__byte_perm` vs CUDA semantics (200k random), both 16-entry LUT forms (all 65 536 nibble quads), int8 → f16 magic (all 256 bytes) |
| `ce.py`, `build.sh` | Drivers; `sh build.sh` rebuilds everything |

Compiled 2026-12-15 (Europe/Paris). No silicon run (the box has no GPU). No tok/s.
