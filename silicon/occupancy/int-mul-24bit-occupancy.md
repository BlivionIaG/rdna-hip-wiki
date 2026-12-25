---
title: "24-bit vs 32-bit integer multiply and MAD lowering on gfx1030"
sources:
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/GCNProcessors.td
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SISchedule.td
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/VOP2Instructions.td
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/VOP3Instructions.td
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp
  - https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/amd/device-libs/ockl/inc/ockl.h
  - https://github.com/ROCm/rocm-systems/blob/81f82feea7120c02434d4432a2f373af0aa18dd0/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h
  - https://docs.amd.com/v/u/en-US/rdna2-shader-instruction-set-architecture
  - https://github.com/opengfx1030/radiance/tree/178168645452ddf1f09da9a0c6b11f3301d04005
  - https://github.com/opengfx1030/vllm-rdna/tree/4569f249bdfbecd2959912cdd384e5a457fbafca
---

# 24-bit vs 32-bit integer multiply and MAD lowering (gfx1030)

Lock: **On gfx1030, 32-bit divergent integer multiply (`v_mul_lo_u32`, `v_mul_hi_u32`, `v_mad_u64_u32`) is quarter-rate `WriteIntMul`, whereas 24-bit integer multiply/MAD (`v_mul_u32_u24`, `v_mul_i32_i24`, `v_mad_u32_u24`, `v_mad_i32_i24`) and 16-bit `v_mul_lo_u16` are full-rate `Write32Bit`.** ROCm 7.14 LLVM only narrows plain C `a * b` or `a * b + c` to 24-bit ops when **both** operands are proven 24-bit (`isU24` / `isI24`). A single unknown 32-bit runtime stride—even multiplied by `threadIdx.x`—falls back to quarter-rate `v_mad_u64_u32 v[d:d+1], null, ...` (or `v_mul_lo_u32`), which also **writes an unused 64-bit VGPR pair** for a 32-bit result. PyTorch/vLLM-style `int64_t` strides emit **two** quarter-rate `v_mad_u64_u32` ops. This is not a PIX / `llvm-calc-occupancy` MaxWaves row on its own (every isolated probe sits at 2–9 VGPR, LDS 0, **16 waves/SIMD32**), but inside a held VGPR∩LDS slot it hits both VALU issue rate (4× slower multiply pipe) and live VGPR pressure (+1–2 VGPR from 64-bit `v_mad_u64_u32` destination pairs, e.g. 9 vs 7 VGPR in an 8-step hash loop).[^llvm-sched][^llvm-isel][^probe]

No tok/s. No ms. Do not restate the FA pin. Not a V620 run: compile-only probe on Compiler Explorer `clang-rocm-71400` (ROCm 7.14.0 live dest pin).

Date: **2026-12-25** Europe/Paris.

## 1. Take / Leave / Import

| Verdict | What | When |
|---|---|---|
| **Take** | For divergent `tid * stride + base` where `stride < 2^24`, give LLVM a 24-bit proof: `__builtin_assume(stride < (1u << 24))`, `stride & 0xFFFFFFu`, or HIP `__umul24(tid, stride) + base`. All three lower to a single full-rate `v_mad_u32_u24` with **zero** extra mask instructions (`simplifyMul24` strips `& 0xFFFFFFu`) and drop the unused 64-bit VGPR pair (3 → 2 VGPR in the probe). Relevant to hot indexing and trellis/hash decode loops in `opengfx1030/radiance` (`libgfx1030`), `BlivionIaG/hix2`, and `rdna_extras`.[^llvm-isel][^probe] | Later (awareness / new kernels) |
| **Take** | For signed 24-bit MAD in plain C without device-lib headers, `((a << 8) >> 8) * ((b << 8) >> 8) + c` lowers identically to `llvm.amdgcn.mul.i24` + add: one full-rate `v_mad_i32_i24` with zero shifts emitted. For unsigned 24-bit MAD, `(a & 0xFFFFFFu) * (b & 0xFFFFFFu) + c` lowers identically to `__umul24(a, b) + c`: one `v_mad_u32_u24` with zero masks emitted.[^probe] | Later (awareness) |
| **Take** | Avoid `int64_t` runtime strides in divergent inner-loop pointer math when 32-bit (or 24-bit × 24-bit → 48-bit) suffices. `(int64_t)tid * stride64` emits **2 × quarter-rate `v_mad_u64_u32`** (4 VGPR). Masking a 24-bit stride in a 64-bit index (`(uint64_t)tid * (uint64_t)(stride & 0xFFFFFFu)`) emits **2 × full-rate** `v_mul_u32_u24_e32` + `v_mul_hi_u32_u24_e32` (3 VGPR, zero `WriteIntMul`); when total element offset fits in `uint32_t`, a 32-bit 24-bit MAD index drops it to **1 × `v_mad_u32_u24`** (6 VALU vs 8).[^probe] | Later (awareness) |
| **Leave** | Do **not** call `__umul24` / `__mul24` on **uniform** (SGPR) values such as `blockIdx.x * stride + blockIdx.y`. Plain C stays on SALU (`s_mul_i32`) because `performMulCombine` skips `!N->isDivergent()`, whereas the 24-bit intrinsic forces an SGPR operand into a VGPR (`v_mov_b32`) and burns a VALU `v_mad_u32_u24`.[^llvm-isel][^probe] | Now (anti-pattern) |
| **Leave** | Do **not** expect a `uint16_t` kernel parameter to fuse into `v_mad_u32_u24`. On ROCm 7.14 it emits `s_and_b32 0xffff` + `v_mul_u32_u24_e32` + `v_add_nc_u32_e32` (2 full-rate VALU instead of 1 `v_mad_u32_u24`). Pass `uint32_t` with `__builtin_assume` or `& 0xFFFFFFu` if a single fused MAD matters.[^probe] | Later (awareness) |
| **Import** | None. `hi2_v6_rdna2.cu` on `rdna_extras` already uses `__umul24` for its hot u24 trellis hash; no `rdna_extras` or UNC card changes.[^extras-ref] | Dead (already in place for HI2 v6) |

## 2. Hardware and LLVM scheduling contract (gfx1030)

In ROCm 7.14 LLVM (`ROCm/llvm-project@46fcb339fb61119b337f973c7ca9e710a319fdd0`):

- `GCNProcessors.td:233` binds `gfx1030` to `GFX10SpeedModel`.[^llvm-proc]
- `SISchedule.td:387-402` gives `GFX10SpeedModel`:
  - `Write32Bit` = latency 5 on `[HWVALU, HWRC]` (full-rate VALU, 1 wave32/cycle).
  - `WriteQuarterRate32` = latency 8 on `[HWVALU, HWRC]` (quarter-rate VALU).
  - `WriteIntMul` = latency 8 on `[HWVALU, HWRC]` (quarter-rate VALU, matching `WriteQuarterRate32`; in contrast, CDNA `SIDPFullSpeedModel` / `SIDPGFX942FullSpeedModel` set `WriteIntMul` to 1).[^llvm-sched]
- `VOP3Instructions.td:216-221` puts `V_MUL_LO_U32`, `V_MUL_HI_U32`, `V_MUL_LO_I32`, and `V_MUL_HI_I32` under `SchedRW = [WriteIntMul]`.[^llvm-vop3]
- `VOP3Instructions.td:436-440` puts `V_MAD_U64_U32` and `V_MAD_I64_I32` under `SchedRW = [WriteIntMul, WriteSALUDummy]` (still quarter-rate, plus a 64-bit VGPR destination pair).[^llvm-vop3]
- `VOP2Instructions.td:878-881` defines `V_MUL_I32_I24`, `V_MUL_HI_I32_I24`, `V_MUL_U32_U24`, and `V_MUL_HI_U32_U24` with no `WriteIntMul` override (inheriting `Write32Bit`, 4-byte `_e32` VOP2 encoding).[^llvm-vop2]
- `VOP3Instructions.td:185-186` defines `V_MAD_I32_I24` and `V_MAD_U32_U24` with no `WriteIntMul` override (inheriting `Write32Bit`, 8-byte VOP3 encoding). `V_MUL_LO_U16` (`VOP3Instructions.td:2547`) likewise inherits `Write32Bit`.[^llvm-vop3]

## 3. When ROCm 7.14 narrows plain C to 24-bit ops

In `AMDGPUISelLowering.cpp`:

1. **Divergence gate (`performMulCombine`, L4756):** returns early if `!N->isDivergent()`, keeping uniform multiplies on SALU `s_mul_i32`.[^llvm-isel]
2. **Both-operands proof (`isU24` / `isI24`, L4022–4031, L4817–4827):** narrows to `AMDGPUISD::MUL_U24` / `MUL_I24` only if **both** operands have `numBitsUnsigned <= 24` (or both `numBitsSigned <= 24` with width ≥ 24). `threadIdx.x` alone (10 bits) is not enough if `stride` is an unconstrained `uint32_t`.[^llvm-isel]
3. **Mask/shift stripping (`simplifyMul24`, L4033):** because 24-bit mul hardware ignores bits 24..31, `SimplifyDemandedBits` with a 24-bit mask deletes `& 0xFFFFFFu` and sign-extension shifts `((x << 8) >> 8)` automatically.[^llvm-isel]
4. **64-bit product (`getMul24`, L4731):** when both operands pass `isU24`/`isI24` and the result is 64-bit, LLVM emits `v_mul_u32_u24` + `v_mul_hi_u32_u24` (two full-rate VOP2 ops, zero `WriteIntMul`).[^llvm-isel]
5. **HIP header mapping:** Clang has no `__builtin_amdgcn_mul_u24` builtin; HIP's `amd_device_functions.h:225,262,291` maps `__mul24` → `__ockl_mul24_i32` and `__umul24` → `__ockl_mul24_u32` (note: `__umul24` is declared returning `int` in the HIP header).[^hip-hdr][^ockl-h]

## 4. Compile probe results (ROCm 7.14.0, `--offload-arch=gfx1030 -O3`)

All 25 kernels compile cleanly on Compiler Explorer `clang-rocm-71400` (`LDS = 0`, `Scratch = 0`, **16 waves/SIMD32** in isolation). Key columns: `qMUL` = `v_mul_lo_u32`, `qM64` = `v_mad_u64_u32` (both quarter-rate `WriteIntMul`), `M24` = `v_mul_{,hi_}{u,i}32_{u,i}24`, `MAD24` = `v_mad_{u,i}32_{u,i}24`, `M16` = `v_mul_lo_u16`, `sMUL` = `s_mul_i32`.[^probe]

| Kernel | VGPR | SGPR | VALU | qMUL | qM64 | M24 | MAD24 | M16 | sMUL | Emitted multiply / MAD |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| `k_u32_mul` | 3 | 6 | 2 | **1** | 0 | 0 | 0 | 0 | 0 | `v_mul_lo_u32` |
| `k_u32_mad` | 4 | 8 | 2 | 0 | **1** | 0 | 0 | 0 | 0 | `v_mad_u64_u32 v[0:1], null, ...` |
| `k_tid_mul_arg` | 2 | 6 | 2 | **1** | 0 | 0 | 0 | 0 | 0 | `v_mul_lo_u32 v1, s2, v0` |
| `k_tid_mad_arg` | 3 | 6 | 2 | 0 | **1** | 0 | 0 | 0 | 0 | `v_mad_u64_u32 v[1:2], null, s2, v0, s[4:5]` |
| `k_tid_mad_arg_assume` | **2** | 6 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, s2, v0, s3` |
| `k_tid_mad_arg_mask24` | **2** | 6 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, s2, v0, s3` (mask stripped) |
| `k_tid_mad_u16_arg` | 2 | 6 | 3 | 0 | 0 | **1** | 0 | 0 | 0 | `s_and_b32 0xffff` + `v_mul_u32_u24_e32` + `v_add_nc_u32_e32` |
| `k_tid_mad_u24_intrin` | **2** | 6 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, v0, s2, s3` |
| `k_tid_mad_const48` | 2 | 6 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, v0, 48, s2` |
| `k_tid_mad_const1000` | 2 | 6 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, 0x3e8, v0, s2` |
| `k_mask_u24_mul` | 3 | 6 | 2 | 0 | 0 | **1** | 0 | 0 | 0 | `v_mul_u32_u24_e32 v1, v2, v1` |
| `k_mask_u24_mad` | 4 | 8 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, v2, v1, v3` |
| `k_intrin_u24_mad` | 4 | 8 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_u32_u24 v1, v1, v2, v3` |
| `k_shift_i24_mad` | 4 | 8 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_i32_i24 v1, v2, v1, v3` |
| `k_intrin_i24_mad` | 4 | 8 | 2 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mad_i32_i24 v1, v1, v2, v3` |
| `k_uniform_mul` | 2 | 8 | 2 | 0 | 0 | 0 | 0 | 0 | **1** | `s_mul_i32 s2, s2, s6` (SALU) |
| `k_uniform_u24_intrin` | 2 | 8 | 3 | 0 | 0 | 0 | **1** | 0 | 0 | `v_mov_b32` + `v_mad_u32_u24` (forced onto VALU) |
| `k_ptr_u64_u32stride` | 3 | 8 | 7 | 0 | **1** | 0 | 0 | 0 | 0 | 1 × `v_mad_u64_u32` |
| `k_ptr_i64_i64stride` | 4 | 8 | 8 | 0 | **2** | 0 | 0 | 0 | 0 | 2 × `v_mad_u64_u32` (`stride.lo` + `stride.hi`) |
| `k_ptr_u64_mask24` | 3 | 8 | 8 | 0 | 0 | **2** | 0 | 0 | 0 | `v_mul_u32_u24_e32` + `v_mul_hi_u32_u24_e32` |
| `k_ptr_u32_u24idx` | 3 | 8 | **6** | 0 | 0 | 0 | **1** | 0 | 0 | 1 × `v_mad_u32_u24` |
| `k_u16_mul` | 3 | 6 | 2 | 0 | 0 | 0 | 0 | **1** | 0 | `v_mul_lo_u16` |
| `k_loop_u32_hash` | 9 | 10 | 15 | 0 | **8** | 0 | 0 | 0 | 0 | 8 × `v_mad_u64_u32` (64-bit VGPR pairs) |
| `k_loop_u24_intrin_hash` | **7** | **7** | 16 | 0 | 0 | 1 | **7** | 0 | 0 | 1 × `v_mul_u32_u24_e32` + 7 × `v_mad_u32_u24` |
| `k_loop_mask24_hash` | **7** | **7** | 16 | 0 | 0 | 1 | **7** | 0 | 0 | identical to `k_loop_u24_intrin_hash` |

### Why `k_loop_u32_hash` costs +2 VGPR and +3 SGPR

Because `v_mad_u64_u32` writes a 64-bit register pair `v[d:d+1]` even though the C code only consumes the low 32 bits, LLVM must keep non-overlapping 2-VGPR destinations alive across the unrolled 8-step chain (`v[3:4]..v[7:8]`, 9 VGPR / 10 SGPR). Switching to 24-bit MAD (`__umul24` or `& 0xFFFFFFu`) writes single 32-bit VGPRs (`v2..v6`, **7 VGPR / 7 SGPR**) and replaces all 8 quarter-rate `WriteIntMul` ops with full-rate `Write32Bit` ops.[^probe]

## See also

- [dot-issue-occupancy.md](dot-issue-occupancy.md) — full-rate `Write32Bit` vs quarter-rate VALU scheduling on gfx1030
- [vmem-addressing-occupancy.md](vmem-addressing-occupancy.md) — 32-bit SADDR offsets vs 64-bit VMEM pointers
- [vgpr-occupancy.md](vgpr-occupancy.md) — gfx1030 wave32 VGPR occupancy ladder
- [hi2-v6.md](../../kernels/quant/hi2-v6.md) — live `__umul24` trellis hash usage on gfx1030

## Sources

[^llvm-proc]: `ROCm/llvm-project` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`, `llvm/lib/Target/AMDGPU/GCNProcessors.td:233` (`gfx1030` → `GFX10SpeedModel`). https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/GCNProcessors.td#L233
[^llvm-sched]: `ROCm/llvm-project` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`, `llvm/lib/Target/AMDGPU/SISchedule.td:387-402` (`GFX10SpeedModel`: `Write32Bit` = 5, `WriteQuarterRate32` = 8, `WriteIntMul` = 8). https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/SISchedule.td#L387-L402
[^llvm-vop2]: `ROCm/llvm-project` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`, `llvm/lib/Target/AMDGPU/VOP2Instructions.td:878-881` (`V_MUL_{I32_I24,HI_I32_I24,U32_U24,HI_U32_U24}`). https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/VOP2Instructions.td#L878-L881
[^llvm-vop3]: `ROCm/llvm-project` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`, `llvm/lib/Target/AMDGPU/VOP3Instructions.td:185-186,216-221,436-440,2547` (`V_MAD_{I,U}32_{I,U}24`, `V_MUL_{LO,HI}_{U,I}32`, `V_MAD_{U,I}64_{U,I}32`, `V_MUL_LO_U16`). https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/VOP3Instructions.td#L216-L221
[^llvm-isel]: `ROCm/llvm-project` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`, `llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp:4022-4060,4731-4889` (`isU24`, `isI24`, `simplifyMul24`, `getMul24`, `performMulCombine`, `performMulLoHiCombine`). https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/llvm/lib/Target/AMDGPU/AMDGPUISelLowering.cpp#L4756-L4835
[^hip-hdr]: `ROCm/rocm-systems` @ `81f82feea7120c02434d4432a2f373af0aa18dd0` (`release/therock-7.14`), `projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h:219-293` (`__mul24`, `__umul24`). https://github.com/ROCm/rocm-systems/blob/81f82feea7120c02434d4432a2f373af0aa18dd0/projects/clr/hipamd/include/hip/amd_detail/amd_device_functions.h#L262-L293
[^ockl-h]: `ROCm/llvm-project` @ `46fcb339fb61119b337f973c7ca9e710a319fdd0`, `amd/device-libs/ockl/inc/ockl.h:140-141` (`__ockl_mul24_{i,u}32`). https://github.com/ROCm/llvm-project/blob/46fcb339fb61119b337f973c7ca9e710a319fdd0/amd/device-libs/ockl/inc/ockl.h#L140-L141
[^extras-ref]: `opengfx1030/vllm-rdna` `rdna_extras` @ `4569f249bdfbecd2959912cdd384e5a457fbafca` (`hi2_v6_rdna2.cu` uses `__umul24` → `v_mul_u32_u24`); `opengfx1030/radiance` `gfx1030` @ `178168645452ddf1f09da9a0c6b11f3301d04005` (152 `.hip` files in `libgfx1030/`).
[^probe]: Compile-only probe in [probes/int-mul-24bit-lowering-2026-12-25](../../probes/int-mul-24bit-lowering-2026-12-25/README.md) (Compiler Explorer `clang-rocm-71400`, `--offload-arch=gfx1030 -O3`, 2026-12-25).
