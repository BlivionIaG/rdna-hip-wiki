---
title: "Byte-permute lowering (v_perm_b32, __byte_perm, int4/int8 unpack) vs effective occupancy (gfx1030)"
updated: 2026-12-15
sources:
  - https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/SIISelLowering.cpp
  - https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/AMDGPUPromoteAlloca.cpp
  - https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/SISchedule.td
  - https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/VOP3Instructions.td
  - https://github.com/ROCm/rocm-systems/commit/7854e2f6bf29badfa1ecf5186e64c9f10e076194
  - https://github.com/ROCm/rocm-systems/blob/1919b1a9d493867d3bd368f1f28cf8d7c98e670c/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h
  - https://github.com/ROCm/rocm-systems/blob/81f82feea7120c02434d4432a2f373af0aa18dd0/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h
  - https://github.com/opengfx1030/vllm-rdna/tree/5cc78d52028d5561ef203f7051df33dcb434eb7f
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
---

# Byte-permute lowering (`v_perm_b32`, `__byte_perm`, int4/int8 unpack) vs effective occupancy (gfx1030)

Lock: **`v_perm_b32` is one full-rate VALU op on gfx1030 (VOP3 opcode 0x344 on GFX10). It picks each output byte from the 8 bytes `{S0, S1}` with one selector byte. Selector 0–3 = S1 bytes, 4–7 = S0 bytes, 8–11 = sign-fill from the top bit of byte 1/3/5/7, 12 = `0x00`, ≥ 13 = `0xFF`.**[^isa-perm][^llvm-vop3] `__builtin_amdgcn_perm(s0, s1, sel)` maps 1:1 onto it.[^llvm-intr] The selector can be a literal (GFX10 VOP3 literal, [constant-bus-occupancy.md](constant-bus-occupancy.md)), an SGPR or a VGPR.

Occupancy lock: **the old HIP `__byte_perm` with a non-constant selector is not just slow. `AMDGPUPromoteAlloca` turns its 8-byte array into LDS: 8 B × the kernel's max flat WG size.** That is 2048 B at `amdgpu_flat_work_group_size(…,256)`, 512 B at 64, and **8192 B with no launch bound (default max 1024)**. The probe shows this on CE `clang-rocm-71400`, `clang-rocm-100000` and Debian clang 17 / hipcc 5.7.1.[^probe][^promote] The pass only checks LDS against the occupancy it computes for the *declared* WG range. A kernel left at the default 1024 and launched with 64 threads therefore drops from **16 to 8 waves/SIMD** (LDS-bound, WGP mode: 131072 / 8192 = 16 WGs × 2 waves = 32 waves per WGP). With 32 threads it drops to 4 waves/SIMD ([lds-occupancy.md](../lds-and-tiles/lds-occupancy.md)). With a constant selector it folds and uses no LDS.

Header lock: **rocm-systems develop rewrote `__byte_perm` on 2026-12-03 (20:25 Europe/Paris) as 2 × `v_perm_b32` + 3 VALU (`7854e2f6`).**[^rs-7854][^rs-dev] **`release/therock-7.14` (`81f82fee`) and the box hipcc 5.7.1 header still ship the byte-array body**,[^rs-714][^h571] so ROCm 7.14 builds that call `__byte_perm` with a runtime selector still get the LDS promotion above. This updates the gotcha in [toolchain/compiler/README.md](../../toolchain/compiler/README.md#gotcha--__byte_perm-is-a-byte-index-loop). That gotcha left the selector semantics unsourced. They are now checked: the new body matches CUDA semantics on 200 000 random `(x, y, s)` in the host model.[^probe]

This does **not** change extras HIP or any UNC card: `csrc/rocm` has no `__byte_perm` call (§5). No tok/s. Do not restate the FA pin.

Date: **2026-12-15** Europe/Paris.

Companions: [constant-bus-occupancy.md](constant-bus-occupancy.md) (perm selector literal), [lds-occupancy.md](../lds-and-tiles/lds-occupancy.md) (LDS ladder), [wg-size-occupancy.md](wg-size-occupancy.md) (pin the flat WG size), `int-div-lowering-occupancy.md` (on branch `idle/int-div-lowering-2026-12-14`, not on `main` yet), [kernels/quant/hi2-v6.md](../../kernels/quant/hi2-v6.md) (FAM 3/4 perm LUT), [kernels/quant/rdna-hint-flex.md](../../kernels/quant/rdna-hint-flex.md) (INT8 pairing via one `v_perm_b32`).

## Take / Leave / Import

| | Timing | |
|---|---|---|
| **Take** | Now | Use `__builtin_amdgcn_perm` for every byte shuffle you mean to be one op: interleave, bswap, nibble codebook, int8 → f16 high-byte stuffing. Remap the selector, don't just rename: one **byte** per output byte, S1 = low 4 bytes. `__byte_perm(x, y, 0x5140)` = `__builtin_amdgcn_perm(y, x, 0x05010400)` (host-checked).[^probe] |
| **Take** | Now | 16-entry int8 codebook (4 dwords): `r0 = perm(cb1, cb0, n & 0x07070707)`, `r1 = perm(cb3, cb2, …)`, then a **third perm** `perm(r1, r0, ((n >> 1) & 0x04040404) \| 0x03020100)` for bit 3. That is 69 VALU / 22 VGPR per uint4 decode, all full rate. Exact over all 65 536 nibble quads.[^probe] |
| **Leave** | Now | Bit-3 select via a `× 0xFF` mask (`((n >> 3) & 0x01010101) * 0xFF` + `v_bfi`). It costs one **`v_mul_lo_u32`** per decoded dword: 8 per uint4, 77 VALU. LLVM's GFX10 model rates `WriteIntMul` like `WriteQuarterRate32` (8 vs 5 for a 32-bit op).[^sched] Writing the mask as shifts (`(b<<4)-b`, `(x<<4)+x`) does **not** help: InstCombine folds it back to `× 255` and the ISA is identical, with 8 `v_mul_lo_u32`.[^probe] |
| **Leave** | Now | Old-header `__byte_perm` with a runtime / per-lane selector on 7.14: `ds_write_b64` + 4 × `ds_read_u8` + LDS per WG (above). If you must ship it, pin `amdgpu_flat_work_group_size` / `__launch_bounds__` to the real launch so the promoted LDS is sized for that, not for 1024. Better: call the builtin. |
| **Take** | Now | int8 → f16 ×4: `perm(0x64646464, x ^ 0x80808080, 0x04010400 / 0x04030402)` then `v_pk_add_f16` by −1152 is **4 VALU** (2 perm + 2 pk_add), vs **9 VALU** for C casts (3 shifts + 4 `v_cvt_f16_i16_sdwa` + 2 `v_pack_b32_f16`). Exact for all 256 bytes.[^probe] |
| **Leave** | Now | Expecting the DAG combiner to find a 2-source 4-byte interleave written as shifts/masks. `performOrCombine` / `matchPERM` matched only part of it: **7 VALU** (3 shl, 2 and, 1 partial perm, 1 or3) vs 1 for the builtin. Same for the old `__byte_perm` with a constant `0x5140`.[^llvm-or][^probe] Single-source shuffles and two-source byte masks *are* matched: `bswap` → 1 perm, `(a & 0x00ff00ff) \| (b & 0xff00ff00)` → 1 perm. |
| **Leave** | Now | LDS codebook (`__shared__ int8 cb[16]`): 32 `ds_read_u8` + 80 VALU + **35 VGPR** per uint4 (more VGPR than the perm form). No occupancy change at 35 VGPR (still 16 waves), but it adds lgkm waits and LDS issue slots for no gain over a register LUT. |
| **Import** | Later | Nothing from the develop header until a ROCm we pin ships it. Until then, call the builtin directly. |
| **Dead** | — | Byte unpack is never a VGPR-rung problem. Every probe row except the 35-VGPR LDS table is ≤ 23 VGPR = 16 waves. The occupancy risk is only the promoted LDS. |

## 1. What the hardware and LLVM do

- ISA (RDNA 2, doc 70648, VOP3 op 836, `V_PERM_B32`): `D.u[8k+7:8k] = byte_permute({S0, S1}, S2.u[8k+7:8k])`, with the 8 / 9 / 10 / 11 / 12 / ≥ 13 special cases above.[^isa-perm] This is the model in `check_model.py`.
- LLVM: `Intrinsic::amdgcn_perm` → `AMDGPUISD::PERM` → `V_PERM_B32_e64` (GFX10 real encoding `0x344`).[^llvm-intr][^llvm-vop3] `performAndCombine` / `performOrCombine` form a perm only when both sides are single-use `and`/`shl`/`srl` with a known byte mask (`getPermuteMask`) and don't need two sources inside one byte. Otherwise `matchPERM` tries a byte-provider walk.[^llvm-or] The high-half/low-half case is deliberately left to SDWA (`LHSUsedLanes == 0x0c0c0000 && RHSUsedLanes == 0x00000c0c`).[^llvm-or]
- `AMDGPUPromoteAlloca`: `hasSufficientLocalMem` computes the max occupancy for the *declared* flat WG range and current LDS. It allows promotion up to `getMaxLocalMemSizeWithWaveCount(MaxOccupancy)`. `tryPromoteAllocaToLDS` sizes the new array as `WorkGroupSize (= getFlatWorkGroupSizes(F).second) × allocaBytes`.[^promote] So a promotion never lowers the occupancy *the compiler believes*. It can lower the real occupancy when the launch is much smaller than the declared max.

## 2. Probe table: one shuffle per lane

CE `clang-rocm-71400`, `-x hip --offload-arch=gfx1030 --offload-device-only -nogpulib -nogpuinc -O3`. `clang-rocm-100000` is identical in every column. Debian clang 17.0.6 (hipcc 5.7.1) is identical except `k_ubyte_f32` (see note). Kernels are `amdgpu_flat_work_group_size(64,256)` unless stated. "waves" = VGPR-only waves/SIMD (wave32, granule 16).[^probe]

| Kernel | What | VGPR | LDS B | waves | insts | VALU | perm | ds r/w |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `k_amdgcn_perm` | builtin, interleave `0x05010400` | 6 | 0 | 16 | 18 | 10 | 1 | 0 |
| `k_bp_new_const` | new `__byte_perm(…, 0x5140)` | 6 | 0 | 16 | 18 | 10 | 1 | 0 |
| `k_bp_new_rt` | new `__byte_perm`, SGPR selector | 6 | 0 | 16 | 24 | 14 | 2 | 0 |
| `k_bp_new_vsel` | new, per-lane selector | 7 | 0 | 16 | 24 | 15 | 2 | 0 |
| `k_bp_old_const` | old `__byte_perm(…, 0x5140)` | 6 | 0 | 16 | 25 | 16 | 1 | 0 |
| `k_bp_old_rt` | old, SGPR selector | 9 | **2048** | 16 | 44 | 20 | 0 | 4 / 1 |
| `k_bp_old_vsel` | old, per-lane selector | 10 | **2048** | 16 | 45 | 25 | 0 | 4 / 1 |
| `k_bp_old_rt_wg1024` | old, SGPR sel, **no WG attribute** | 9 | **8192** | 16 (VGPR) / **8 @ 64-thr launch** | 44 | 20 | 0 | 4 / 1 |
| `k_bp_old_rt_wg64` | old, `flat_work_group_size(64,64)` | 9 | 512 | 16 | 44 | 20 | 0 | 4 / 1 |
| `k_hdr_bp_rt` (hipcc 5.7.1, real header) | old, SGPR sel, no bound | 9 | **8192** | as above | 45 | 20 | 0 | 4 / 1 |
| `k_hdr_bp_rt_lb256` (hipcc 5.7.1) | same, `__launch_bounds__(256)` | 9 | 2048 | 16 | 45 | 20 | 0 | 4 / 1 |
| `k_shiftor_ilv` | interleave as C shifts/masks | 6 | 0 | 16 | 25 | 16 | 1 | 0 |
| `k_andor_mix` | `(a&0x00ff00ff)\|(b&0xff00ff00)` | 6 | 0 | 16 | 18 | 10 | 1 | 0 |
| `k_bswap` | `__builtin_bswap32` | 4 | 0 | 16 | 14 | 8 | 1 | 0 |
| `k_i8_f16_cast` | 4 × `(_Float16)(int8)` | 7 | 0 | 16 | 24 | 18 | 0 | 0 |
| `k_i8_f16_magic` | perm `0x64` stuffing + `v_pk_add_f16` | 5 | 0 | 16 | 22 | 14 | 2 | 0 |
| `k_ubyte_f32` | 4 × `(float)` byte extract | 7 / 6 | 0 | 16 | 22 / 20 | 16 / 14 | 0 | 0 |

Baseline kernel overhead (address, loads, store) is about 9 VALU. The shuffle cost is the VALU column minus about 9. Note on `k_ubyte_f32`: ROCm 7.14 / 10.0 emit 2 SDWA ops and no `v_cvt_f32_ubyteN`. clang 17 emits 4 `v_cvt_f32_ubyte{0..3}` (14 VALU).

LDS + occupancy check, kernel already holding a 40 KiB tile (WG 256): `k_bp_old_rt_tile40k` = 43 008 B vs `k_bp_new_rt_tile40k` = 40 960 B. Both are 3 WGs/WGP = 6 waves/SIMD. The pass stayed inside the tier, as its source says. (Both show 145 VGPR on 7.14 / 10.0 from the unrolled tile-fill loop, and 9 / 6 VGPR on clang 17. That comes from the copy loop, not the perm.)[^probe]

## 3. Probe table: int4 → int8 decode of one `uint4` (32 nibbles → 8 dwords → 8 `v_dot4c_i32_i8`)

Same compiler / flags. All three compilers agree within 1 VGPR / 3 instructions.[^probe]

| Kernel | Decode | VGPR | LDS B | waves | insts | VALU | perm | `v_mul_lo_u32` | ds r/w |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `k_dec_swar` | linear `q − 8` SWAR (not a codebook; reference) | 9 | 0 | 16 | 55 | 45 | 0 | 0 | 0 |
| `k_dec_perm3` | 16-entry LUT, **3 × perm** | 22 | 0 | 16 | 82 | **69** | 24 | **0** | 0 |
| `k_dec_perm` | 16-entry LUT, 2 × perm + `× 0xFF` mask + `v_bfi` | 23 | 0 | 16 | 89 | 77 | 16 | **8** | 0 |
| `k_dec_mux4` | 2 × perm + shift/sub mask (extras `swar_mux4` shape) | 23 | 0 | 16 | 89 | 77 | 16 | **8** | 0 |
| `k_dec_lds` | `__shared__` 16-byte table | 35 | 16 | 16 | 138 | 80 | 0 | 0 | 32 / 1 |
| `k_dec_bpold` | LUT through old `__byte_perm`, runtime selector | 23 | **8192** | 16 (VGPR); LDS-bound below 128-thr launches | 363 | 219 | 0 | 0 | 64 / 16 |

Reading: perm-LUT vs SWAR costs +24 VALU per uint4 for an arbitrary codebook. The 3-perm select saves 8 VALU and **all 8 quarter-rate multiplies** over the mask form. VGPR never leaves the 16-wave rung.

## 4. Rules

1. Byte shuffles in hot unpack: `__builtin_amdgcn_perm`, literal selector. Don't rely on the combiner for 2-source interleaves.
2. Never call the ROCm ≤ 7.14 `__byte_perm` with a non-constant selector. If a third-party header does, pin the flat WG size to the real launch and read `.group_segment_fixed_size` in the `.s` ([occupancy-dump.md](occupancy-dump.md)).
3. 4-bit codebooks: 2 perms + **perm select**, not a multiply mask. Check for `v_mul_lo_u32` in the decode loop (`rg -c v_mul_lo_u32` on the `--save-temps` `.s`).
4. int8 → f16: perm + `0x64` stuffing + one `v_pk_add_f16` per pair.
5. Occupancy reading: unpack is VALU-slot cost. LDS appears only through alloca promotion, so audit `group_segment_fixed_size` for kernels that declare no `__shared__`.

## 5. Extras / dest (read-only grep, Later only)

opengfx1030/vllm-rdna `rdna_extras` tip **`5cc78d52028d5561ef203f7051df33dcb434eb7f`** (committed 2026-12-11 21:38 Europe/Paris, read 2026-12-15).[^extras]

- `csrc/rocm`: **no `__byte_perm`** anywhere. The byte shuffles are `__builtin_amdgcn_perm` (hi2, hi2_v6, rdna_hint_flex, moe_lowp_*, moe_prefill_bm, qwen_vit, …); the other `perm` hits are `permlanex16`. No promoted-LDS risk.
- Already the 3-perm form: `hi2_rdna2.cu` L1378–L1388 and `moe_prefill_bm_rdna2.cu` L140–L149 (`lut_e2m1_x2`).[^extras-3perm]
- **Later (VALU only):** `hi2_v6_rdna2.cu` `swar_mux4` (L282–L288), used by the FAM 4 decoder (L353–L358). By the `k_dec_mux4` probe this compiles to one `v_mul_lo_u32` per decoded dword. A third-perm select (like the two files above) would remove it. A/B on a FAM 4 CID only. It does not change VGPR (≤ 1) or occupancy, and it is not a correctness issue.[^extras-mux4]
- `csrc/attention/octave_format.cuh` `lut4` (L61–L68) has the `× 0xFF` mask form, but the Octave KV sources are built only for `gfx942|gfx1100` (CMakeLists L371–L384), so they are not a gfx1030 path. Leave.[^extras-octave]
- `__byte_perm` in `csrc/quantization/marlin/dequant.h`, `csrc/moe/moe_wna16_utils.h` and `csrc/cutlass_extensions/vllm_numeric_conversion.cuh` uses only constant selectors (`0x7650`–`0x7653`, `0x7632`, or a const `prmt_indices[4]` array in an unrolled loop). Those fold without LDS even through the old header (`k_bp_old_const`). Leave.

No finding here makes a current extras kernel wrong or materially limited: no extras tip or UNC change.

## Sources

[^isa-perm]: AMD "RDNA 2" Instruction Set Architecture, doc 70648, VOP3 opcode 836 `V_PERM_B32` pseudo-code (local text `/workspace/rdna2-src/rdna2-isa.txt` L11090–L11105). https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
[^llvm-vop3]: llvm/llvm-project [`5613d529` `VOP3Instructions.td` L443](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/VOP3Instructions.td#L443) (`V_PERM_B32 : VOP3Inst<…, AMDGPUperm>`) and [L2849](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/VOP3Instructions.td#L2849) (`VOP3_Real_gfx10<0x344>`).
[^llvm-intr]: llvm/llvm-project [`5613d529` `SIISelLowering.cpp` L11761–L11763](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L11761-L11763): `Intrinsic::amdgcn_perm` → `AMDGPUISD::PERM`.
[^llvm-or]: llvm/llvm-project [`5613d529` `SIISelLowering.cpp`](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/SIISelLowering.cpp#L14946): `getPermuteMask` L14946, `performAndCombine` L14987 (perm block L15140–L15185), `matchPERM` L15694, `performOrCombine` L15822 (perm block L15913–L15981, including the SDWA hi/lo exclusion).
[^promote]: llvm/llvm-project [`5613d529` `AMDGPUPromoteAlloca.cpp` L1468–L1593](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/AMDGPUPromoteAlloca.cpp#L1468-L1593) (`hasSufficientLocalMem`: `MaxOccupancy` from `getWavesPerEU(getFlatWorkGroupSizes(F), …)`, `LocalMemLimit = getMaxLocalMemSizeWithWaveCount`) and [L1595–L1637](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/AMDGPUPromoteAlloca.cpp#L1595-L1637) (`AllocSize = WorkGroupSize * ElemSize`, `WorkGroupSize = getFlatWorkGroupSizes(F).second`).
[^sched]: llvm/llvm-project [`5613d529` `SISchedule.td` L366–L380](https://github.com/llvm/llvm-project/blob/5613d5295602da35df41420a8c4f752084262558/llvm/lib/Target/AMDGPU/SISchedule.td#L366-L380): `GFX10SpeedModel`, `Write32Bit` 5, `WriteQuarterRate32` 8, `WriteIntMul` 8 ("latency values are 1 / (operations / cycle)").
[^rs-7854]: ROCm/rocm-systems [`7854e2f6bf29badfa1ecf5186e64c9f10e076194`](https://github.com/ROCm/rocm-systems/commit/7854e2f6bf29badfa1ecf5186e64c9f10e076194) "[CLR] Implement __byte_perm with __builtin_amdgcn_perm (#12189)", committed 2026-12-03 19:25:50 UTC (20:25 Europe/Paris).
[^rs-dev]: ROCm/rocm-systems develop [`1919b1a9` `amd_device_functions.h` L267–L299](https://github.com/ROCm/rocm-systems/blob/1919b1a9d493867d3bd368f1f28cf8d7c98e670c/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h#L267-L299): `perm(0, s, 0x04010400)`, `(sel | sel << 4) & 0x07070707`, `perm(y, x, sel)`; byte-array fallback only without the builtin.
[^rs-714]: ROCm/rocm-systems `release/therock-7.14` [`81f82fee` `amd_device_functions.h` L246–L258](https://github.com/ROCm/rocm-systems/blob/81f82feea7120c02434d4432a2f373af0aa18dd0/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h#L246-L258): byte-array body only.
[^h571]: Box Debian HIP 5.7.31921 `/usr/include/hip/amd_detail/amd_device_functions.h` L243–L255, same byte-array body (package file, no git SHA); compiled as `k_hdr_bp_*` in the probe.
[^probe]: [`probes/byte-perm-lowering-2026-12-15/`](../../probes/byte-perm-lowering-2026-12-15/README.md): `results_*.txt` (tables in §2–§3), `check_model.out` (host exactness), `.s` for CE `clang-rocm-71400`, `clang-rocm-100000`, Debian clang 17.0.6 and hipcc 5.7.1.
[^extras]: opengfx1030/vllm-rdna [`5cc78d52`](https://github.com/opengfx1030/vllm-rdna/tree/5cc78d52028d5561ef203f7051df33dcb434eb7f), `rg -n '__byte_perm|__builtin_amdgcn_perm' csrc` (read-only).
[^extras-3perm]: [`hi2_rdna2.cu` L1378–L1388](https://github.com/opengfx1030/vllm-rdna/blob/5cc78d52028d5561ef203f7051df33dcb434eb7f/csrc/rocm/hi2_rdna2.cu#L1378-L1388), [`moe_prefill_bm_rdna2.cu` L140–L149](https://github.com/opengfx1030/vllm-rdna/blob/5cc78d52028d5561ef203f7051df33dcb434eb7f/csrc/rocm/moe_prefill_bm_rdna2.cu#L140-L149) at `5cc78d52`.
[^extras-mux4]: [`hi2_v6_rdna2.cu` L282–L288, L353–L358](https://github.com/opengfx1030/vllm-rdna/blob/5cc78d52028d5561ef203f7051df33dcb434eb7f/csrc/rocm/hi2_v6_rdna2.cu#L282-L288) at `5cc78d52`; ISA shape from probe `k_dec_mux4`.
[^extras-octave]: [`octave_format.cuh` L61–L68](https://github.com/opengfx1030/vllm-rdna/blob/5cc78d52028d5561ef203f7051df33dcb434eb7f/csrc/attention/octave_format.cuh#L61-L68), [`CMakeLists.txt` L371–L384](https://github.com/opengfx1030/vllm-rdna/blob/5cc78d52028d5561ef203f7051df33dcb434eb7f/CMakeLists.txt#L371-L384) at `5cc78d52`.
