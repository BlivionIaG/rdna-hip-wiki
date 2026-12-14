        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      k_loop_rt
        .globl  k_loop_rt
        .p2align        8
        .type   k_loop_rt,@function
k_loop_rt:
        s_load_dwordx2 s[8:9], s[4:5], 0x10
        s_add_u32 s10, s4, 24
        s_addc_u32 s11, s5, 0
        s_mov_b32 s0, exec_lo
        s_waitcnt lgkmcnt(0)
        v_cmpx_le_u32_e64 s9, v0
        s_xor_b32 s0, exec_lo, s0
        s_cbranch_execz .LBB0_2
        s_load_dword s1, s[10:11], 0xc
        s_waitcnt lgkmcnt(0)
        s_and_b32 s12, s1, 0xffff
.LBB0_2:
        s_or_saveexec_b32 s7, s0
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v3, 0
        v_mov_b32_e32 v1, s12
        s_xor_b32 exec_lo, exec_lo, s7
        s_cbranch_execz .LBB0_6
        v_cvt_f32_u32_e32 v1, s8
        s_sub_i32 s4, 0, s8
        s_load_dword s5, s[10:11], 0xc
        v_mov_b32_e32 v3, 0
        v_mov_b32_e32 v5, v0
        v_rcp_iflag_f32_e32 v1, v1
        v_mul_f32_e32 v1, 0x4f7ffffe, v1
        v_cvt_u32_f32_e32 v1, v1
        v_mul_lo_u32 v2, s4, v1
        s_waitcnt lgkmcnt(0)
        s_and_b32 s4, s5, 0xffff
        s_mov_b32 s5, 0
        v_mul_hi_u32 v4, v1, v2
        v_mov_b32_e32 v2, 0
        v_add_nc_u32_e32 v4, v1, v4
        .p2align        6
.LBB0_4:
        v_mul_hi_u32 v1, v5, v4
        v_mul_lo_u32 v6, v1, s8
        v_add_nc_u32_e32 v7, 1, v1
        v_sub_nc_u32_e32 v6, v5, v6
        v_subrev_nc_u32_e32 v8, s8, v6
        v_cmp_le_u32_e32 vcc_lo, s8, v6
        v_cndmask_b32_e32 v1, v1, v7, vcc_lo
        v_cndmask_b32_e32 v6, v6, v8, vcc_lo
        v_add_nc_u32_e32 v7, 1, v1
        v_cmp_le_u32_e32 vcc_lo, s8, v6
        v_cndmask_b32_e32 v1, v1, v7, vcc_lo
        v_lshl_add_u32 v1, v1, 3, v5
        v_add_nc_u32_e32 v5, s4, v5
        v_lshlrev_b64 v[6:7], 2, v[1:2]
        v_add_co_u32 v6, vcc_lo, s0, v6
        v_add_co_ci_u32_e64 v7, null, s1, v7, vcc_lo
        v_cmp_le_u32_e32 vcc_lo, s9, v5
        global_load_dword v1, v[6:7], off
        s_or_b32 s5, vcc_lo, s5
        s_waitcnt vmcnt(0)
        v_add_f32_e32 v3, v3, v1
        s_andn2_b32 exec_lo, exec_lo, s5
        s_cbranch_execnz .LBB0_4
        s_or_b32 exec_lo, exec_lo, s5
        v_mov_b32_e32 v1, s4
.LBB0_6:
        s_or_b32 exec_lo, exec_lo, s7
        v_mad_u64_u32 v[0:1], null, s6, v1, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end0:
        .size   k_loop_rt, .Lfunc_end0-k_loop_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_loop_rt
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 280
                .amdhsa_user_sgpr_count 6
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_flat_scratch_init 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_system_sgpr_private_segment_wavefront_offset 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 9
                .amdhsa_next_free_sgpr 13
                .amdhsa_reserve_vcc 1
                .amdhsa_reserve_flat_scratch 0
                .amdhsa_float_round_mode_32 0
                .amdhsa_float_round_mode_16_64 0
                .amdhsa_float_denorm_mode_32 3
                .amdhsa_float_denorm_mode_16_64 3
                .amdhsa_dx10_clamp 1
                .amdhsa_ieee_mode 1
                .amdhsa_fp16_overflow 0
                .amdhsa_workgroup_processor_mode 1
                .amdhsa_memory_ordered 1
                .amdhsa_forward_progress 1
                .amdhsa_shared_vgpr_count 0
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_loop_rt.num_vgpr, 9
        .set .Lk_loop_rt.num_agpr, 0
        .set .Lk_loop_rt.numbered_sgpr, 13
        .set .Lk_loop_rt.num_named_barrier, 0
        .set .Lk_loop_rt.private_seg_size, 0
        .set .Lk_loop_rt.uses_vcc, 1
        .set .Lk_loop_rt.uses_flat_scratch, 0
        .set .Lk_loop_rt.has_dyn_sized_stack, 0
        .set .Lk_loop_rt.has_recursion, 0
        .set .Lk_loop_rt.has_indirect_call, 0
        .protected      k_loop_fast
        .globl  k_loop_fast
        .p2align        8
        .type   k_loop_fast,@function
k_loop_fast:
        s_load_dwordx4 s[8:11], s[4:5], 0x14
        s_mov_b32 s0, exec_lo
        s_waitcnt lgkmcnt(0)
        v_cmpx_le_u32_e64 s8, v0
        s_xor_b32 s0, exec_lo, s0
        s_cbranch_execz .LBB1_2
        s_load_dword s1, s[4:5], 0x2c
        s_waitcnt lgkmcnt(0)
        s_and_b32 s11, s1, 0xffff
.LBB1_2:
        s_or_saveexec_b32 s7, s0
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v3, 0
        v_mov_b32_e32 v1, s11
        s_xor_b32 exec_lo, exec_lo, s7
        s_cbranch_execz .LBB1_6
        s_load_dword s5, s[4:5], 0x2c
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v3, 0
        v_mov_b32_e32 v4, v0
        s_mov_b32 s4, 0
        s_waitcnt lgkmcnt(0)
        s_and_b32 s5, s5, 0xffff
        .p2align        6
.LBB1_4:
        v_mul_hi_u32 v1, v4, s9
        v_add_nc_u32_e32 v1, v4, v1
        v_lshrrev_b32_e32 v1, s10, v1
        v_lshl_add_u32 v1, v1, 3, v4
        v_add_nc_u32_e32 v4, s5, v4
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        v_add_co_u32 v5, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v6, null, s1, v6, vcc_lo
        v_cmp_le_u32_e32 vcc_lo, s8, v4
        global_load_dword v1, v[5:6], off
        s_or_b32 s4, vcc_lo, s4
        s_waitcnt vmcnt(0)
        v_add_f32_e32 v3, v3, v1
        s_andn2_b32 exec_lo, exec_lo, s4
        s_cbranch_execnz .LBB1_4
        s_or_b32 exec_lo, exec_lo, s4
        v_mov_b32_e32 v1, s5
.LBB1_6:
        s_or_b32 exec_lo, exec_lo, s7
        v_mad_u64_u32 v[0:1], null, s6, v1, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end1:
        .size   k_loop_fast, .Lfunc_end1-k_loop_fast
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_loop_fast
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 288
                .amdhsa_user_sgpr_count 6
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_flat_scratch_init 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_system_sgpr_private_segment_wavefront_offset 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 7
                .amdhsa_next_free_sgpr 12
                .amdhsa_reserve_vcc 1
                .amdhsa_reserve_flat_scratch 0
                .amdhsa_float_round_mode_32 0
                .amdhsa_float_round_mode_16_64 0
                .amdhsa_float_denorm_mode_32 3
                .amdhsa_float_denorm_mode_16_64 3
                .amdhsa_dx10_clamp 1
                .amdhsa_ieee_mode 1
                .amdhsa_fp16_overflow 0
                .amdhsa_workgroup_processor_mode 1
                .amdhsa_memory_ordered 1
                .amdhsa_forward_progress 1
                .amdhsa_shared_vgpr_count 0
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_loop_fast.num_vgpr, 7
        .set .Lk_loop_fast.num_agpr, 0
        .set .Lk_loop_fast.numbered_sgpr, 12
        .set .Lk_loop_fast.num_named_barrier, 0
        .set .Lk_loop_fast.private_seg_size, 0
        .set .Lk_loop_fast.uses_vcc, 1
        .set .Lk_loop_fast.uses_flat_scratch, 0
        .set .Lk_loop_fast.has_dyn_sized_stack, 0
        .set .Lk_loop_fast.has_recursion, 0
        .set .Lk_loop_fast.has_indirect_call, 0
        .protected      k_loop_carry
        .globl  k_loop_carry
        .p2align        8
        .type   k_loop_carry,@function
k_loop_carry:
        s_clause 0x2
        s_load_dwordx2 s[2:3], s[4:5], 0x10
        s_load_dword s1, s[4:5], 0x24
        s_load_dwordx4 s[8:11], s[4:5], 0x0
        v_mov_b32_e32 v2, 0
        s_mov_b32 s4, exec_lo
        s_waitcnt lgkmcnt(0)
        s_and_b32 s1, s1, 0xffff
        v_cvt_f32_u32_e32 v1, s2
        v_rcp_iflag_f32_e32 v1, v1
        v_mul_f32_e32 v1, 0x4f7ffffe, v1
        v_cvt_u32_f32_e32 v1, v1
        v_readfirstlane_b32 s0, v1
        v_cmpx_gt_u32_e64 s3, v0
        s_cbranch_execz .LBB2_4
        s_sub_i32 s5, 0, s2
        v_mov_b32_e32 v5, v0
        s_mul_i32 s5, s5, s0
        s_mul_hi_u32 s5, s0, s5
        s_add_i32 s0, s0, s5
        v_mul_hi_u32 v1, v0, s0
        s_mul_hi_u32 s0, s1, s0
        s_mul_i32 s5, s0, s2
        s_add_i32 s7, s0, 1
        s_sub_i32 s5, s1, s5
        s_sub_i32 s12, s5, s2
        v_mul_lo_u32 v2, v1, s2
        v_add_nc_u32_e32 v3, 1, v1
        s_cmp_ge_u32 s5, s2
        s_cselect_b32 s0, s7, s0
        s_cselect_b32 s5, s12, s5
        s_add_i32 s7, s0, 1
        s_cmp_ge_u32 s5, s2
        v_sub_nc_u32_e32 v2, v0, v2
        s_cselect_b32 s5, s7, s0
        s_mov_b32 s7, 0
        s_mul_i32 s0, s5, s2
        s_add_i32 s13, s2, 8
        v_subrev_nc_u32_e32 v4, s2, v2
        v_cmp_le_u32_e32 vcc_lo, s2, v2
        s_sub_i32 s12, s1, s0
        v_cndmask_b32_e32 v1, v1, v3, vcc_lo
        v_cndmask_b32_e32 v2, v2, v4, vcc_lo
        v_mov_b32_e32 v4, 0
        v_add_nc_u32_e32 v3, 1, v1
        v_cmp_le_u32_e32 vcc_lo, s2, v2
        v_mov_b32_e32 v2, 0
        v_cndmask_b32_e32 v3, v1, v3, vcc_lo
        v_mul_lo_u32 v1, v3, s2
        v_sub_nc_u32_e32 v1, v0, v1
        .p2align        6
.LBB2_2:
        v_mad_u64_u32 v[6:7], null, v3, s13, v[1:2]
        v_mov_b32_e32 v7, v4
        v_add_nc_u32_e32 v1, s12, v1
        v_add_nc_u32_e32 v5, s1, v5
        v_cmp_le_u32_e64 s0, s2, v1
        v_lshlrev_b64 v[6:7], 2, v[6:7]
        v_add_co_ci_u32_e64 v3, null, s5, v3, s0
        v_add_co_u32 v6, vcc_lo, s8, v6
        v_add_co_ci_u32_e64 v7, null, s9, v7, vcc_lo
        v_cmp_le_u32_e32 vcc_lo, s3, v5
        global_load_dword v6, v[6:7], off
        v_subrev_nc_u32_e32 v7, s2, v1
        s_or_b32 s7, vcc_lo, s7
        v_min_u32_e32 v1, v1, v7
        s_waitcnt vmcnt(0)
        v_add_f32_e32 v2, v2, v6
        s_andn2_b32 exec_lo, exec_lo, s7
        s_cbranch_execnz .LBB2_2
        s_or_b32 exec_lo, exec_lo, s7
.LBB2_4:
        s_or_b32 exec_lo, exec_lo, s4
        v_mad_u64_u32 v[0:1], null, s6, s1, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s10, v0
        v_add_co_ci_u32_e64 v1, null, s11, v1, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end2:
        .size   k_loop_carry, .Lfunc_end2-k_loop_carry
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_loop_carry
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 280
                .amdhsa_user_sgpr_count 6
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_flat_scratch_init 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_system_sgpr_private_segment_wavefront_offset 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 14
                .amdhsa_reserve_vcc 1
                .amdhsa_reserve_flat_scratch 0
                .amdhsa_float_round_mode_32 0
                .amdhsa_float_round_mode_16_64 0
                .amdhsa_float_denorm_mode_32 3
                .amdhsa_float_denorm_mode_16_64 3
                .amdhsa_dx10_clamp 1
                .amdhsa_ieee_mode 1
                .amdhsa_fp16_overflow 0
                .amdhsa_workgroup_processor_mode 1
                .amdhsa_memory_ordered 1
                .amdhsa_forward_progress 1
                .amdhsa_shared_vgpr_count 0
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_loop_carry.num_vgpr, 8
        .set .Lk_loop_carry.num_agpr, 0
        .set .Lk_loop_carry.numbered_sgpr, 14
        .set .Lk_loop_carry.num_named_barrier, 0
        .set .Lk_loop_carry.private_seg_size, 0
        .set .Lk_loop_carry.uses_vcc, 1
        .set .Lk_loop_carry.uses_flat_scratch, 0
        .set .Lk_loop_carry.has_dyn_sized_stack, 0
        .set .Lk_loop_carry.has_recursion, 0
        .set .Lk_loop_carry.has_indirect_call, 0
        .p2alignl 6, 3214868480
        .fill 48, 4, 3214868480
        .section        .AMDGPU.gpr_maximums,"",@progbits
        .set amdgpu.max_num_vgpr, 0
        .set amdgpu.max_num_agpr, 0
        .set amdgpu.max_num_sgpr, 0
        .set amdgpu.max_num_named_barrier, 0
        .text
        .type   __hip_cuid_dffbb6fdaa5f662d,@object
        .section        .bss,"aw",@nobits
        .globl  __hip_cuid_dffbb6fdaa5f662d
__hip_cuid_dffbb6fdaa5f662d:
        .byte   0
        .size   __hip_cuid_dffbb6fdaa5f662d, 1

        .ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
        .section        ".note.GNU-stack","",@progbits
        .addrsig
        .addrsig_sym __hip_cuid_dffbb6fdaa5f662d
        .amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           D
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           n
.offset:         20
.size:           4
.value_kind:     by_value
      - .offset:         24
.size:           4
.value_kind:     hidden_block_count_x
      - .offset:         28
.size:           4
.value_kind:     hidden_block_count_y
      - .offset:         32
.size:           4
.value_kind:     hidden_block_count_z
      - .offset:         36
.size:           2
.value_kind:     hidden_group_size_x
      - .offset:         38
.size:           2
.value_kind:     hidden_group_size_y
      - .offset:         40
.size:           2
.value_kind:     hidden_group_size_z
      - .offset:         42
.size:           2
.value_kind:     hidden_remainder_x
      - .offset:         44
.size:           2
.value_kind:     hidden_remainder_y
      - .offset:         46
.size:           2
.value_kind:     hidden_remainder_z
      - .offset:         64
.size:           8
.value_kind:     hidden_global_offset_x
      - .offset:         72
.size:           8
.value_kind:     hidden_global_offset_y
      - .offset:         80
.size:           8
.value_kind:     hidden_global_offset_z
      - .offset:         88
.size:           2
.value_kind:     hidden_grid_dims
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 280
.max_flat_workgroup_size: 1024
.name:           k_loop_rt
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         k_loop_rt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           D
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           n
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           mp
.offset:         24
.size:           4
.value_kind:     by_value
      - .name:           L
.offset:         28
.size:           4
.value_kind:     by_value
      - .offset:         32
.size:           4
.value_kind:     hidden_block_count_x
      - .offset:         36
.size:           4
.value_kind:     hidden_block_count_y
      - .offset:         40
.size:           4
.value_kind:     hidden_block_count_z
      - .offset:         44
.size:           2
.value_kind:     hidden_group_size_x
      - .offset:         46
.size:           2
.value_kind:     hidden_group_size_y
      - .offset:         48
.size:           2
.value_kind:     hidden_group_size_z
      - .offset:         50
.size:           2
.value_kind:     hidden_remainder_x
      - .offset:         52
.size:           2
.value_kind:     hidden_remainder_y
      - .offset:         54
.size:           2
.value_kind:     hidden_remainder_z
      - .offset:         72
.size:           8
.value_kind:     hidden_global_offset_x
      - .offset:         80
.size:           8
.value_kind:     hidden_global_offset_y
      - .offset:         88
.size:           8
.value_kind:     hidden_global_offset_z
      - .offset:         96
.size:           2
.value_kind:     hidden_grid_dims
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 288
.max_flat_workgroup_size: 1024
.name:           k_loop_fast
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k_loop_fast.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           D
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           n
.offset:         20
.size:           4
.value_kind:     by_value
      - .offset:         24
.size:           4
.value_kind:     hidden_block_count_x
      - .offset:         28
.size:           4
.value_kind:     hidden_block_count_y
      - .offset:         32
.size:           4
.value_kind:     hidden_block_count_z
      - .offset:         36
.size:           2
.value_kind:     hidden_group_size_x
      - .offset:         38
.size:           2
.value_kind:     hidden_group_size_y
      - .offset:         40
.size:           2
.value_kind:     hidden_group_size_z
      - .offset:         42
.size:           2
.value_kind:     hidden_remainder_x
      - .offset:         44
.size:           2
.value_kind:     hidden_remainder_y
      - .offset:         46
.size:           2
.value_kind:     hidden_remainder_z
      - .offset:         64
.size:           8
.value_kind:     hidden_global_offset_x
      - .offset:         72
.size:           8
.value_kind:     hidden_global_offset_y
      - .offset:         80
.size:           8
.value_kind:     hidden_global_offset_z
      - .offset:         88
.size:           2
.value_kind:     hidden_grid_dims
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 280
.max_flat_workgroup_size: 1024
.name:           k_loop_carry
.private_segment_fixed_size: 0
.sgpr_count:     16
.sgpr_spill_count: 0
.symbol:         k_loop_carry.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata