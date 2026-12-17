        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      k_i8_vec
        .globl  k_i8_vec
        .p2align        8
        .type   k_i8_vec,@function
k_i8_vec:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshrrev_b16 v5, 8, v2
        s_waitcnt vmcnt(1)
        v_lshrrev_b16 v6, 8, v3
        v_mul_i32_i24_sdwa v7, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v8, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v2, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:BYTE_3
        v_mul_i32_i24_sdwa v5, sext(v6), sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_add_nc_u32_e32 v3, v7, v8
        v_add_nc_u32_e32 v2, v5, v2
        s_waitcnt vmcnt(0)
        v_add3_u32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end0:
        .size   k_i8_vec, .Lfunc_end0-k_i8_vec
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_vec
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_vec.num_vgpr, 9
        .set .Lk_i8_vec.num_agpr, 0
        .set .Lk_i8_vec.numbered_sgpr, 7
        .set .Lk_i8_vec.num_named_barrier, 0
        .set .Lk_i8_vec.private_seg_size, 0
        .set .Lk_i8_vec.uses_vcc, 1
        .set .Lk_i8_vec.uses_flat_scratch, 0
        .set .Lk_i8_vec.has_dyn_sized_stack, 0
        .set .Lk_i8_vec.has_recursion, 0
        .set .Lk_i8_vec.has_indirect_call, 0
        .protected      k_u8_vec
        .globl  k_u8_vec
        .p2align        8
        .type   k_u8_vec,@function
k_u8_vec:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        v_mov_b32_e32 v5, 0xffff
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_and_b32_sdwa v6, v5, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
        s_waitcnt vmcnt(1)
        v_and_b32_sdwa v5, v5, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
        v_mul_u32_u24_sdwa v7, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_mul_u32_u24_sdwa v8, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:BYTE_2
        v_mul_u32_u24_sdwa v2, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:BYTE_3
        v_add_nc_u32_e32 v3, v7, v8
        v_mad_u32_u24 v2, v5, v6, v2
        s_waitcnt vmcnt(0)
        v_add3_u32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end1:
        .size   k_u8_vec, .Lfunc_end1-k_u8_vec
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_u8_vec
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_u8_vec.num_vgpr, 9
        .set .Lk_u8_vec.num_agpr, 0
        .set .Lk_u8_vec.numbered_sgpr, 7
        .set .Lk_u8_vec.num_named_barrier, 0
        .set .Lk_u8_vec.private_seg_size, 0
        .set .Lk_u8_vec.uses_vcc, 1
        .set .Lk_u8_vec.uses_flat_scratch, 0
        .set .Lk_u8_vec.has_dyn_sized_stack, 0
        .set .Lk_u8_vec.has_recursion, 0
        .set .Lk_u8_vec.has_indirect_call, 0
        .protected      k_i8_shift
        .globl  k_i8_shift
        .p2align        8
        .type   k_i8_shift,@function
k_i8_shift:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshlrev_b32_e32 v5, 16, v2
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v6, 16, v3
        v_lshlrev_b32_e32 v7, 8, v2
        v_lshlrev_b32_e32 v8, 8, v3
        v_perm_b32 v2, v2, v2, 0xc0c0003
        v_perm_b32 v3, v3, v3, 0xc0c0003
        v_perm_b32 v5, v7, v5, 0x7030c0c
        v_perm_b32 v6, v8, v6, 0x7030c0c
        v_or_b32_e32 v2, v5, v2
        v_or_b32_e32 v3, v6, v3
        s_waitcnt vmcnt(0)
        v_dot4c_i32_i8 v4, v3, v2
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end2:
        .size   k_i8_shift, .Lfunc_end2-k_i8_shift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_shift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_shift.num_vgpr, 9
        .set .Lk_i8_shift.num_agpr, 0
        .set .Lk_i8_shift.numbered_sgpr, 7
        .set .Lk_i8_shift.num_named_barrier, 0
        .set .Lk_i8_shift.private_seg_size, 0
        .set .Lk_i8_shift.uses_vcc, 1
        .set .Lk_i8_shift.uses_flat_scratch, 0
        .set .Lk_i8_shift.has_dyn_sized_stack, 0
        .set .Lk_i8_shift.has_recursion, 0
        .set .Lk_i8_shift.has_indirect_call, 0
        .protected      k_u8_shift
        .globl  k_u8_shift
        .p2align        8
        .type   k_u8_shift,@function
k_u8_shift:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot4_u32_u8 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end3:
        .size   k_u8_shift, .Lfunc_end3-k_u8_shift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_u8_shift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_u8_shift.num_vgpr, 6
        .set .Lk_u8_shift.num_agpr, 0
        .set .Lk_u8_shift.numbered_sgpr, 7
        .set .Lk_u8_shift.num_named_barrier, 0
        .set .Lk_u8_shift.private_seg_size, 0
        .set .Lk_u8_shift.uses_vcc, 1
        .set .Lk_u8_shift.uses_flat_scratch, 0
        .set .Lk_u8_shift.has_dyn_sized_stack, 0
        .set .Lk_u8_shift.has_recursion, 0
        .set .Lk_u8_shift.has_indirect_call, 0
        .protected      k_su8_vec
        .globl  k_su8_vec
        .p2align        8
        .type   k_su8_vec,@function
k_su8_vec:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        v_mov_b32_e32 v5, 0xffff
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshrrev_b16 v6, 8, v2
        s_waitcnt vmcnt(1)
        v_and_b32_sdwa v5, v5, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
        v_mul_i32_i24_sdwa v7, v3, sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v8, v3, sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v2, v3, sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:BYTE_3
        v_mul_i32_i24_sdwa v5, v5, sext(v6) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_add_nc_u32_e32 v3, v7, v8
        v_add_nc_u32_e32 v2, v5, v2
        s_waitcnt vmcnt(0)
        v_add3_u32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end4:
        .size   k_su8_vec, .Lfunc_end4-k_su8_vec
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_su8_vec
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_su8_vec.num_vgpr, 9
        .set .Lk_su8_vec.num_agpr, 0
        .set .Lk_su8_vec.numbered_sgpr, 7
        .set .Lk_su8_vec.num_named_barrier, 0
        .set .Lk_su8_vec.private_seg_size, 0
        .set .Lk_su8_vec.uses_vcc, 1
        .set .Lk_su8_vec.uses_flat_scratch, 0
        .set .Lk_su8_vec.has_dyn_sized_stack, 0
        .set .Lk_su8_vec.has_recursion, 0
        .set .Lk_su8_vec.has_indirect_call, 0
        .protected      k_i8_bi
        .globl  k_i8_bi
        .p2align        8
        .type   k_i8_bi,@function
k_i8_bi:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot4c_i32_i8 v4, v2, v3
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end5:
        .size   k_i8_bi, .Lfunc_end5-k_i8_bi
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_bi
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_bi.num_vgpr, 6
        .set .Lk_i8_bi.num_agpr, 0
        .set .Lk_i8_bi.numbered_sgpr, 7
        .set .Lk_i8_bi.num_named_barrier, 0
        .set .Lk_i8_bi.private_seg_size, 0
        .set .Lk_i8_bi.uses_vcc, 1
        .set .Lk_i8_bi.uses_flat_scratch, 0
        .set .Lk_i8_bi.has_dyn_sized_stack, 0
        .set .Lk_i8_bi.has_recursion, 0
        .set .Lk_i8_bi.has_indirect_call, 0
        .protected      k_u8_bi
        .globl  k_u8_bi
        .p2align        8
        .type   k_u8_bi,@function
k_u8_bi:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot4_u32_u8 v2, v2, v3, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end6:
        .size   k_u8_bi, .Lfunc_end6-k_u8_bi
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_u8_bi
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_u8_bi.num_vgpr, 6
        .set .Lk_u8_bi.num_agpr, 0
        .set .Lk_u8_bi.numbered_sgpr, 7
        .set .Lk_u8_bi.num_named_barrier, 0
        .set .Lk_u8_bi.private_seg_size, 0
        .set .Lk_u8_bi.uses_vcc, 1
        .set .Lk_u8_bi.uses_flat_scratch, 0
        .set .Lk_u8_bi.has_dyn_sized_stack, 0
        .set .Lk_u8_bi.has_recursion, 0
        .set .Lk_u8_bi.has_indirect_call, 0
        .protected      k_i8_loop_vec
        .globl  k_i8_loop_vec
        .p2align        8
        .type   k_i8_loop_vec,@function
k_i8_loop_vec:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v4, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v3, 6, v0
        s_mov_b32 s6, s7
.LBB7_1:
        v_add_nc_u32_e32 v1, s6, v3
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_load_dwordx4 s[8:11], s[8:9], 0x0
        s_add_i32 s6, s6, 4
        v_add_co_u32 v5, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v6, null, s1, v6, vcc_lo
        global_load_dwordx4 v[5:8], v[5:6], off
        s_waitcnt lgkmcnt(0)
        s_ashr_i32 s12, s8, 24
        s_bfe_i32 s13, s8, 0x80010
        s_bfe_i32 s14, s8, 0x80008
        s_sext_i32_i8 s8, s8
        s_ashr_i32 s15, s9, 24
        s_bfe_i32 s16, s9, 0x80010
        s_bfe_i32 s17, s9, 0x80008
        s_sext_i32_i8 s9, s9
        s_ashr_i32 s18, s10, 24
        s_bfe_i32 s19, s10, 0x80010
        s_bfe_i32 s20, s10, 0x80008
        s_sext_i32_i8 s10, s10
        s_ashr_i32 s21, s11, 24
        s_bfe_i32 s22, s11, 0x80010
        s_bfe_i32 s23, s11, 0x80008
        s_sext_i32_i8 s11, s11
        s_cmp_eq_u32 s6, 64
        s_waitcnt vmcnt(0)
        v_lshrrev_b16 v1, 8, v5
        v_lshrrev_b16 v9, 8, v6
        v_mul_i32_i24_sdwa v12, s8, sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v13, s13, sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v5, s12, sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_mul_i32_i24_sdwa v1, s14, sext(v1) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_lshrrev_b16 v10, 8, v7
        v_mul_i32_i24_sdwa v14, s9, sext(v6) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v15, s16, sext(v6) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v6, s15, sext(v6) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_add_nc_u32_e32 v12, v12, v13
        v_mul_i32_i24_sdwa v9, s17, sext(v9) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_add_nc_u32_e32 v1, v1, v5
        v_lshrrev_b16 v11, 8, v8
        v_mul_i32_i24_sdwa v16, s10, sext(v7) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v17, s19, sext(v7) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v7, s18, sext(v7) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_add_nc_u32_e32 v13, v14, v15
        v_mul_i32_i24_sdwa v10, s20, sext(v10) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_add_nc_u32_e32 v6, v9, v6
        v_add3_u32 v1, v12, v1, v4
        v_mul_i32_i24_sdwa v18, s11, sext(v8) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v5, s22, sext(v8) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v4, s21, sext(v8) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_add_nc_u32_e32 v8, v16, v17
        v_mul_i32_i24_sdwa v9, s23, sext(v11) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_add_nc_u32_e32 v7, v10, v7
        v_add3_u32 v1, v13, v6, v1
        v_add_nc_u32_e32 v5, v18, v5
        v_add_nc_u32_e32 v4, v9, v4
        v_add3_u32 v1, v8, v7, v1
        v_add3_u32 v4, v5, v4, v1
        s_cbranch_scc0 .LBB7_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end7:
        .size   k_i8_loop_vec, .Lfunc_end7-k_i8_loop_vec
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_loop_vec
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 19
                .amdhsa_next_free_sgpr 24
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

        .set .Lk_i8_loop_vec.num_vgpr, 19
        .set .Lk_i8_loop_vec.num_agpr, 0
        .set .Lk_i8_loop_vec.numbered_sgpr, 24
        .set .Lk_i8_loop_vec.num_named_barrier, 0
        .set .Lk_i8_loop_vec.private_seg_size, 0
        .set .Lk_i8_loop_vec.uses_vcc, 1
        .set .Lk_i8_loop_vec.uses_flat_scratch, 0
        .set .Lk_i8_loop_vec.has_dyn_sized_stack, 0
        .set .Lk_i8_loop_vec.has_recursion, 0
        .set .Lk_i8_loop_vec.has_indirect_call, 0
        .protected      k_i8_loop_shift
        .globl  k_i8_loop_shift
        .p2align        8
        .type   k_i8_loop_shift,@function
k_i8_loop_shift:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v5, 0x7000c03
        v_mov_b32_e32 v3, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s6, s7
.LBB8_1:
        v_add_nc_u32_e32 v1, s6, v4
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[6:7], 2, v[1:2]
        s_load_dwordx4 s[8:11], s[8:9], 0x0
        s_add_i32 s6, s6, 4
        v_add_co_u32 v6, vcc_lo, s0, v6
        v_add_co_ci_u32_e64 v7, null, s1, v7, vcc_lo
        global_load_dwordx4 v[6:9], v[6:7], off
        s_waitcnt lgkmcnt(0)
        s_lshl_b32 s12, s8, 16
        s_lshl_b32 s13, s8, 8
        s_lshl_b32 s14, s9, 16
        s_lshl_b32 s15, s9, 8
        v_perm_b32 v1, s13, s8, v5
        v_perm_b32 v10, s12, s12, 0xc0c030c
        v_perm_b32 v11, s15, s9, v5
        v_perm_b32 v12, s14, s14, 0xc0c030c
        s_lshl_b32 s16, s10, 16
        s_lshl_b32 s17, s10, 8
        v_or_b32_e32 v1, v1, v10
        v_perm_b32 v13, s17, s10, v5
        v_or_b32_e32 v10, v11, v12
        v_perm_b32 v14, s16, s16, 0xc0c030c
        s_lshl_b32 s18, s11, 16
        s_lshl_b32 s19, s11, 8
        v_perm_b32 v16, s18, s18, 0xc0c030c
        v_perm_b32 v15, s19, s11, v5
        s_cmp_eq_u32 s6, 64
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v11, 8, v6
        v_lshlrev_b32_e32 v12, 16, v6
        v_lshlrev_b32_e32 v17, 16, v7
        v_lshlrev_b32_e32 v18, 8, v7
        v_lshlrev_b32_e32 v19, 16, v8
        v_perm_b32 v6, v11, v6, 0x7000c03
        v_perm_b32 v11, v12, v12, 0xc0c030c
        v_lshlrev_b32_e32 v12, 8, v8
        v_perm_b32 v7, v18, v7, 0x7000c03
        v_perm_b32 v17, v17, v17, 0xc0c030c
        v_lshlrev_b32_e32 v20, 16, v9
        v_or_b32_e32 v6, v6, v11
        v_lshlrev_b32_e32 v11, 8, v9
        v_perm_b32 v8, v12, v8, 0x7000c03
        v_perm_b32 v12, v19, v19, 0xc0c030c
        v_or_b32_e32 v7, v7, v17
        v_dot4c_i32_i8 v3, v1, v6
        v_or_b32_e32 v1, v13, v14
        v_perm_b32 v6, v11, v9, 0x7000c03
        v_perm_b32 v9, v20, v20, 0xc0c030c
        v_or_b32_e32 v8, v8, v12
        v_dot4c_i32_i8 v3, v10, v7
        v_or_b32_e32 v7, v15, v16
        v_or_b32_e32 v6, v6, v9
        v_dot4c_i32_i8 v3, v1, v8
        v_dot4c_i32_i8 v3, v7, v6
        s_cbranch_scc0 .LBB8_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end8:
        .size   k_i8_loop_shift, .Lfunc_end8-k_i8_loop_shift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_loop_shift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 21
                .amdhsa_next_free_sgpr 20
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

        .set .Lk_i8_loop_shift.num_vgpr, 21
        .set .Lk_i8_loop_shift.num_agpr, 0
        .set .Lk_i8_loop_shift.numbered_sgpr, 20
        .set .Lk_i8_loop_shift.num_named_barrier, 0
        .set .Lk_i8_loop_shift.private_seg_size, 0
        .set .Lk_i8_loop_shift.uses_vcc, 1
        .set .Lk_i8_loop_shift.uses_flat_scratch, 0
        .set .Lk_i8_loop_shift.has_dyn_sized_stack, 0
        .set .Lk_i8_loop_shift.has_recursion, 0
        .set .Lk_i8_loop_shift.has_indirect_call, 0
        .protected      k_i8_loop_bytes
        .globl  k_i8_loop_bytes
        .p2align        8
        .type   k_i8_loop_bytes,@function
k_i8_loop_bytes:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        s_mov_b32 s6, 0
        v_lshlrev_b32_e32 v1, 8, v0
.LBB9_1:
        v_add_nc_u32_e32 v3, s6, v1
        v_mov_b32_e32 v5, s6
        s_add_i32 s6, s6, 8
        s_waitcnt lgkmcnt(0)
        global_load_dwordx2 v[3:4], v3, s[0:1]
        global_load_dwordx2 v[5:6], v5, s[2:3]
        s_cmpk_eq_i32 s6, 0x100
        s_waitcnt vmcnt(0)
        v_dot4c_i32_i8 v2, v5, v3
        v_dot4c_i32_i8 v2, v6, v4
        s_cbranch_scc0 .LBB9_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end9:
        .size   k_i8_loop_bytes, .Lfunc_end9-k_i8_loop_bytes
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_loop_bytes
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_loop_bytes.num_vgpr, 7
        .set .Lk_i8_loop_bytes.num_agpr, 0
        .set .Lk_i8_loop_bytes.numbered_sgpr, 7
        .set .Lk_i8_loop_bytes.num_named_barrier, 0
        .set .Lk_i8_loop_bytes.private_seg_size, 0
        .set .Lk_i8_loop_bytes.uses_vcc, 1
        .set .Lk_i8_loop_bytes.uses_flat_scratch, 0
        .set .Lk_i8_loop_bytes.has_dyn_sized_stack, 0
        .set .Lk_i8_loop_bytes.has_recursion, 0
        .set .Lk_i8_loop_bytes.has_indirect_call, 0
        .protected      k_i8_loop_bi
        .globl  k_i8_loop_bi
        .p2align        8
        .type   k_i8_loop_bi,@function
k_i8_loop_bi:
        s_clause 0x1
        s_load_dwordx4 s[16:19], s[4:5], 0x0
        s_load_dwordx2 s[20:21], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v3, 0
        s_mov_b32 s23, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s22, s23
        s_inst_prefetch 0x1
        .p2align        6
.LBB10_1:
        v_add_nc_u32_e32 v1, s22, v4
        s_lshl_b64 s[0:1], s[22:23], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s0, s18, s0
        s_addc_u32 s1, s19, s1
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_load_dwordx16 s[0:15], s[0:1], 0x0
        s_add_i32 s22, s22, 16
        s_cmp_eq_u32 s22, 64
        v_add_co_u32 v17, vcc_lo, s16, v5
        v_add_co_ci_u32_e64 v18, null, s17, v6, vcc_lo
        s_clause 0x3
        global_load_dwordx4 v[5:8], v[17:18], off
        global_load_dwordx4 v[9:12], v[17:18], off offset:16
        global_load_dwordx4 v[13:16], v[17:18], off offset:32
        global_load_dwordx4 v[17:20], v[17:18], off offset:48
        s_waitcnt vmcnt(3) lgkmcnt(0)
        v_dot4c_i32_i8 v3, s0, v5
        v_dot4c_i32_i8 v3, s1, v6
        v_dot4c_i32_i8 v3, s2, v7
        v_dot4c_i32_i8 v3, s3, v8
        s_waitcnt vmcnt(2)
        v_dot4c_i32_i8 v3, s4, v9
        v_dot4c_i32_i8 v3, s5, v10
        v_dot4c_i32_i8 v3, s6, v11
        v_dot4c_i32_i8 v3, s7, v12
        s_waitcnt vmcnt(1)
        v_dot4c_i32_i8 v3, s8, v13
        v_dot4c_i32_i8 v3, s9, v14
        v_dot4c_i32_i8 v3, s10, v15
        v_dot4c_i32_i8 v3, s11, v16
        s_waitcnt vmcnt(0)
        v_dot4c_i32_i8 v3, s12, v17
        v_dot4c_i32_i8 v3, s13, v18
        v_dot4c_i32_i8 v3, s14, v19
        v_dot4c_i32_i8 v3, s15, v20
        s_cbranch_scc0 .LBB10_1
        s_inst_prefetch 0x2
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s20, v0
        v_add_co_ci_u32_e64 v1, null, s21, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end10:
        .size   k_i8_loop_bi, .Lfunc_end10-k_i8_loop_bi
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_loop_bi
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 21
                .amdhsa_next_free_sgpr 24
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

        .set .Lk_i8_loop_bi.num_vgpr, 21
        .set .Lk_i8_loop_bi.num_agpr, 0
        .set .Lk_i8_loop_bi.numbered_sgpr, 24
        .set .Lk_i8_loop_bi.num_named_barrier, 0
        .set .Lk_i8_loop_bi.private_seg_size, 0
        .set .Lk_i8_loop_bi.uses_vcc, 1
        .set .Lk_i8_loop_bi.uses_flat_scratch, 0
        .set .Lk_i8_loop_bi.has_dyn_sized_stack, 0
        .set .Lk_i8_loop_bi.has_recursion, 0
        .set .Lk_i8_loop_bi.has_indirect_call, 0
        .protected      k_i4_shift
        .globl  k_i4_shift
        .p2align        8
        .type   k_i4_shift,@function
k_i4_shift:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_bfe_i32 v5, v2, 0, 4
        s_waitcnt vmcnt(1)
        v_bfe_i32 v6, v3, 0, 4
        v_bfe_i32 v7, v2, 4, 4
        v_bfe_i32 v8, v3, 4, 4
        s_waitcnt vmcnt(0)
        v_mad_i32_i24 v4, v5, v6, v4
        v_bfe_i32 v5, v2, 8, 4
        v_bfe_i32 v6, v3, 8, 4
        v_mad_i32_i24 v4, v7, v8, v4
        v_bfe_i32 v7, v2, 12, 4
        v_bfe_i32 v8, v3, 12, 4
        v_mad_i32_i24 v4, v5, v6, v4
        v_bfe_i32 v5, v2, 16, 4
        v_bfe_i32 v6, v3, 16, 4
        v_mad_i32_i24 v4, v7, v8, v4
        v_bfe_i32 v7, v2, 20, 4
        v_bfe_i32 v8, v3, 20, 4
        v_mad_i32_i24 v4, v5, v6, v4
        v_bfe_i32 v5, v2, 24, 4
        v_bfe_i32 v6, v3, 24, 4
        v_ashrrev_i32_e32 v2, 28, v2
        v_ashrrev_i32_e32 v3, 28, v3
        v_mad_i32_i24 v4, v7, v8, v4
        v_mad_i32_i24 v4, v5, v6, v4
        v_mad_i32_i24 v2, v2, v3, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end11:
        .size   k_i4_shift, .Lfunc_end11-k_i4_shift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i4_shift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i4_shift.num_vgpr, 9
        .set .Lk_i4_shift.num_agpr, 0
        .set .Lk_i4_shift.numbered_sgpr, 7
        .set .Lk_i4_shift.num_named_barrier, 0
        .set .Lk_i4_shift.private_seg_size, 0
        .set .Lk_i4_shift.uses_vcc, 1
        .set .Lk_i4_shift.uses_flat_scratch, 0
        .set .Lk_i4_shift.has_dyn_sized_stack, 0
        .set .Lk_i4_shift.has_recursion, 0
        .set .Lk_i4_shift.has_indirect_call, 0
        .protected      k_i4_bi
        .globl  k_i4_bi
        .p2align        8
        .type   k_i4_bi,@function
k_i4_bi:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot8_i32_i4 v2, v2, v3, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end12:
        .size   k_i4_bi, .Lfunc_end12-k_i4_bi
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i4_bi
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i4_bi.num_vgpr, 6
        .set .Lk_i4_bi.num_agpr, 0
        .set .Lk_i4_bi.numbered_sgpr, 7
        .set .Lk_i4_bi.num_named_barrier, 0
        .set .Lk_i4_bi.private_seg_size, 0
        .set .Lk_i4_bi.uses_vcc, 1
        .set .Lk_i4_bi.uses_flat_scratch, 0
        .set .Lk_i4_bi.has_dyn_sized_stack, 0
        .set .Lk_i4_bi.has_recursion, 0
        .set .Lk_i4_bi.has_indirect_call, 0
        .protected      k_h2_f32
        .globl  k_h2_f32
        .p2align        8
        .type   k_h2_f32,@function
k_h2_f32:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot2c_f32_f16 v4, v2, v3
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end13:
        .size   k_h2_f32, .Lfunc_end13-k_h2_f32
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_f32
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_h2_f32.num_vgpr, 6
        .set .Lk_h2_f32.num_agpr, 0
        .set .Lk_h2_f32.numbered_sgpr, 7
        .set .Lk_h2_f32.num_named_barrier, 0
        .set .Lk_h2_f32.private_seg_size, 0
        .set .Lk_h2_f32.uses_vcc, 1
        .set .Lk_h2_f32.uses_flat_scratch, 0
        .set .Lk_h2_f32.has_dyn_sized_stack, 0
        .set .Lk_h2_f32.has_recursion, 0
        .set .Lk_h2_f32.has_indirect_call, 0
        .protected      k_h2_f32_fma
        .globl  k_h2_f32_fma
        .p2align        8
        .type   k_h2_f32_fma,@function
k_h2_f32_fma:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot2c_f32_f16 v4, v2, v3
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end14:
        .size   k_h2_f32_fma, .Lfunc_end14-k_h2_f32_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_f32_fma
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_h2_f32_fma.num_vgpr, 6
        .set .Lk_h2_f32_fma.num_agpr, 0
        .set .Lk_h2_f32_fma.numbered_sgpr, 7
        .set .Lk_h2_f32_fma.num_named_barrier, 0
        .set .Lk_h2_f32_fma.private_seg_size, 0
        .set .Lk_h2_f32_fma.uses_vcc, 1
        .set .Lk_h2_f32_fma.uses_flat_scratch, 0
        .set .Lk_h2_f32_fma.has_dyn_sized_stack, 0
        .set .Lk_h2_f32_fma.has_recursion, 0
        .set .Lk_h2_f32_fma.has_indirect_call, 0
        .protected      k_h2_hacc
        .globl  k_h2_hacc
        .p2align        8
        .type   k_h2_hacc,@function
k_h2_hacc:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(1)
        v_pk_mul_f16 v2, v2, v3
        v_add_f16_sdwa v2, v2, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
        s_waitcnt vmcnt(0)
        v_fma_mix_f32 v2, v2, 1.0, v4 op_sel_hi:[1,1,0]
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end15:
        .size   k_h2_hacc, .Lfunc_end15-k_h2_hacc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_hacc
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_h2_hacc.num_vgpr, 6
        .set .Lk_h2_hacc.num_agpr, 0
        .set .Lk_h2_hacc.numbered_sgpr, 7
        .set .Lk_h2_hacc.num_named_barrier, 0
        .set .Lk_h2_hacc.private_seg_size, 0
        .set .Lk_h2_hacc.uses_vcc, 1
        .set .Lk_h2_hacc.uses_flat_scratch, 0
        .set .Lk_h2_hacc.has_dyn_sized_stack, 0
        .set .Lk_h2_hacc.has_recursion, 0
        .set .Lk_h2_hacc.has_indirect_call, 0
        .protected      k_h2_bi
        .globl  k_h2_bi
        .p2align        8
        .type   k_h2_bi,@function
k_h2_bi:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(0)
        v_dot2c_f32_f16 v4, v2, v3
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end16:
        .size   k_h2_bi, .Lfunc_end16-k_h2_bi
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_bi
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_h2_bi.num_vgpr, 6
        .set .Lk_h2_bi.num_agpr, 0
        .set .Lk_h2_bi.numbered_sgpr, 7
        .set .Lk_h2_bi.num_named_barrier, 0
        .set .Lk_h2_bi.private_seg_size, 0
        .set .Lk_h2_bi.uses_vcc, 1
        .set .Lk_h2_bi.uses_flat_scratch, 0
        .set .Lk_h2_bi.has_dyn_sized_stack, 0
        .set .Lk_h2_bi.has_recursion, 0
        .set .Lk_h2_bi.has_indirect_call, 0
        .protected      k_h2_loop_f32
        .globl  k_h2_loop_f32
        .p2align        8
        .type   k_h2_loop_f32,@function
k_h2_loop_f32:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v4, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v3, 6, v0
        s_mov_b32 s6, s7
.LBB17_1:
        v_add_nc_u32_e32 v1, s6, v3
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_load_dwordx8 s[8:15], s[8:9], 0x0
        s_add_i32 s6, s6, 8
        s_cmp_eq_u32 s6, 64
        v_add_co_u32 v9, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v10, null, s1, v6, vcc_lo
        s_clause 0x1
        global_load_dwordx4 v[5:8], v[9:10], off
        global_load_dwordx4 v[9:12], v[9:10], off offset:16
        s_waitcnt vmcnt(1) lgkmcnt(0)
        v_fma_mix_f32 v1, v5, s8, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v13, v6, s9, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v1, v5, s8, v1 op_sel_hi:[1,1,0]
        v_fma_mix_f32 v5, v7, s10, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v6, v6, s9, v13 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v4, v1
        v_fma_mix_f32 v4, v8, s11, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v5, v7, s10, v5 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v1, v6
        s_waitcnt vmcnt(0)
        v_fma_mix_f32 v6, v9, s12, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v4, v8, s11, v4 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v1, v5
        v_fma_mix_f32 v5, v10, s13, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v6, v9, s12, v6 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v1, v4
        v_fma_mix_f32 v4, v11, s14, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v5, v10, s13, v5 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v1, v6
        v_fma_mix_f32 v6, v12, s15, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        v_fma_mix_f32 v4, v11, s14, v4 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v1, v5
        v_fma_mix_f32 v5, v12, s15, v6 op_sel_hi:[1,1,0]
        v_add_f32_e32 v1, v1, v4
        v_add_f32_e32 v4, v1, v5
        s_cbranch_scc0 .LBB17_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end17:
        .size   k_h2_loop_f32, .Lfunc_end17-k_h2_loop_f32
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_loop_f32
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 14
                .amdhsa_next_free_sgpr 16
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

        .set .Lk_h2_loop_f32.num_vgpr, 14
        .set .Lk_h2_loop_f32.num_agpr, 0
        .set .Lk_h2_loop_f32.numbered_sgpr, 16
        .set .Lk_h2_loop_f32.num_named_barrier, 0
        .set .Lk_h2_loop_f32.private_seg_size, 0
        .set .Lk_h2_loop_f32.uses_vcc, 1
        .set .Lk_h2_loop_f32.uses_flat_scratch, 0
        .set .Lk_h2_loop_f32.has_dyn_sized_stack, 0
        .set .Lk_h2_loop_f32.has_recursion, 0
        .set .Lk_h2_loop_f32.has_indirect_call, 0
        .protected      k_h2_loop_hacc
        .globl  k_h2_loop_hacc
        .p2align        8
        .type   k_h2_loop_hacc,@function
k_h2_loop_hacc:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v4, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v3, 6, v0
        s_mov_b32 s6, s7
.LBB18_1:
        v_add_nc_u32_e32 v1, s6, v3
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s16, s2, s8
        s_addc_u32 s17, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_clause 0x1
        s_load_dwordx8 s[8:15], s[16:17], 0x0
        s_load_dwordx8 s[16:23], s[16:17], 0x20
        s_add_i32 s6, s6, 16
        s_cmp_eq_u32 s6, 64
        v_add_co_u32 v17, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v18, null, s1, v6, vcc_lo
        s_clause 0x3
        global_load_dwordx4 v[5:8], v[17:18], off
        global_load_dwordx4 v[9:12], v[17:18], off offset:16
        global_load_dwordx4 v[13:16], v[17:18], off offset:32
        global_load_dwordx4 v[17:20], v[17:18], off offset:48
        s_waitcnt vmcnt(3) lgkmcnt(0)
        v_pk_fma_f16 v1, v5, s8, v4
        v_pk_fma_f16 v1, v6, s9, v1
        v_pk_fma_f16 v1, v7, s10, v1
        v_pk_fma_f16 v1, v8, s11, v1
        s_waitcnt vmcnt(2)
        v_pk_fma_f16 v1, v9, s12, v1
        v_pk_fma_f16 v1, v10, s13, v1
        v_pk_fma_f16 v1, v11, s14, v1
        v_pk_fma_f16 v1, v12, s15, v1
        s_waitcnt vmcnt(1)
        v_pk_fma_f16 v1, v13, s16, v1
        v_pk_fma_f16 v1, v14, s17, v1
        v_pk_fma_f16 v1, v15, s18, v1
        v_pk_fma_f16 v1, v16, s19, v1
        s_waitcnt vmcnt(0)
        v_pk_fma_f16 v1, v17, s20, v1
        v_pk_fma_f16 v1, v18, s21, v1
        v_pk_fma_f16 v1, v19, s22, v1
        v_pk_fma_f16 v4, v20, s23, v1
        s_cbranch_scc0 .LBB18_1
        v_mov_b32_e32 v1, 0
        v_fma_mix_f32 v2, v4, 1.0, v4 op_sel:[0,0,1] op_sel_hi:[1,1,1]
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end18:
        .size   k_h2_loop_hacc, .Lfunc_end18-k_h2_loop_hacc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_loop_hacc
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 21
                .amdhsa_next_free_sgpr 24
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

        .set .Lk_h2_loop_hacc.num_vgpr, 21
        .set .Lk_h2_loop_hacc.num_agpr, 0
        .set .Lk_h2_loop_hacc.numbered_sgpr, 24
        .set .Lk_h2_loop_hacc.num_named_barrier, 0
        .set .Lk_h2_loop_hacc.private_seg_size, 0
        .set .Lk_h2_loop_hacc.uses_vcc, 1
        .set .Lk_h2_loop_hacc.uses_flat_scratch, 0
        .set .Lk_h2_loop_hacc.has_dyn_sized_stack, 0
        .set .Lk_h2_loop_hacc.has_recursion, 0
        .set .Lk_h2_loop_hacc.has_indirect_call, 0
        .protected      k_h2_loop_bi
        .globl  k_h2_loop_bi
        .p2align        8
        .type   k_h2_loop_bi,@function
k_h2_loop_bi:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v3, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s6, s7
        s_inst_prefetch 0x1
        .p2align        6
.LBB19_1:
        v_add_nc_u32_e32 v1, s6, v4
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s16, s2, s8
        s_addc_u32 s17, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_clause 0x1
        s_load_dwordx8 s[8:15], s[16:17], 0x0
        s_load_dwordx8 s[16:23], s[16:17], 0x20
        s_add_i32 s6, s6, 16
        s_cmp_eq_u32 s6, 64
        v_add_co_u32 v17, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v18, null, s1, v6, vcc_lo
        s_clause 0x3
        global_load_dwordx4 v[5:8], v[17:18], off
        global_load_dwordx4 v[9:12], v[17:18], off offset:16
        global_load_dwordx4 v[13:16], v[17:18], off offset:32
        global_load_dwordx4 v[17:20], v[17:18], off offset:48
        s_waitcnt vmcnt(3) lgkmcnt(0)
        v_dot2c_f32_f16 v3, s8, v5
        v_dot2c_f32_f16 v3, s9, v6
        v_dot2c_f32_f16 v3, s10, v7
        v_dot2c_f32_f16 v3, s11, v8
        s_waitcnt vmcnt(2)
        v_dot2c_f32_f16 v3, s12, v9
        v_dot2c_f32_f16 v3, s13, v10
        v_dot2c_f32_f16 v3, s14, v11
        v_dot2c_f32_f16 v3, s15, v12
        s_waitcnt vmcnt(1)
        v_dot2c_f32_f16 v3, s16, v13
        v_dot2c_f32_f16 v3, s17, v14
        v_dot2c_f32_f16 v3, s18, v15
        v_dot2c_f32_f16 v3, s19, v16
        s_waitcnt vmcnt(0)
        v_dot2c_f32_f16 v3, s20, v17
        v_dot2c_f32_f16 v3, s21, v18
        v_dot2c_f32_f16 v3, s22, v19
        v_dot2c_f32_f16 v3, s23, v20
        s_cbranch_scc0 .LBB19_1
        s_inst_prefetch 0x2
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end19:
        .size   k_h2_loop_bi, .Lfunc_end19-k_h2_loop_bi
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_loop_bi
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 21
                .amdhsa_next_free_sgpr 24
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

        .set .Lk_h2_loop_bi.num_vgpr, 21
        .set .Lk_h2_loop_bi.num_agpr, 0
        .set .Lk_h2_loop_bi.numbered_sgpr, 24
        .set .Lk_h2_loop_bi.num_named_barrier, 0
        .set .Lk_h2_loop_bi.private_seg_size, 0
        .set .Lk_h2_loop_bi.uses_vcc, 1
        .set .Lk_h2_loop_bi.uses_flat_scratch, 0
        .set .Lk_h2_loop_bi.has_dyn_sized_stack, 0
        .set .Lk_h2_loop_bi.has_recursion, 0
        .set .Lk_h2_loop_bi.has_indirect_call, 0
        .protected      k_i8_cast_chain
        .globl  k_i8_cast_chain
        .p2align        8
        .type   k_i8_cast_chain,@function
k_i8_cast_chain:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshrrev_b16 v5, 8, v2
        s_waitcnt vmcnt(1)
        v_lshrrev_b16 v6, 8, v3
        v_mul_i32_i24_sdwa v7, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v8, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v2, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:BYTE_3
        v_mul_i32_i24_sdwa v5, sext(v6), sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_add_nc_u32_e32 v3, v7, v8
        v_add_nc_u32_e32 v2, v5, v2
        s_waitcnt vmcnt(0)
        v_add3_u32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end20:
        .size   k_i8_cast_chain, .Lfunc_end20-k_i8_cast_chain
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_cast_chain
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_cast_chain.num_vgpr, 9
        .set .Lk_i8_cast_chain.num_agpr, 0
        .set .Lk_i8_cast_chain.numbered_sgpr, 7
        .set .Lk_i8_cast_chain.num_named_barrier, 0
        .set .Lk_i8_cast_chain.private_seg_size, 0
        .set .Lk_i8_cast_chain.uses_vcc, 1
        .set .Lk_i8_cast_chain.uses_flat_scratch, 0
        .set .Lk_i8_cast_chain.has_dyn_sized_stack, 0
        .set .Lk_i8_cast_chain.has_recursion, 0
        .set .Lk_i8_cast_chain.has_indirect_call, 0
        .protected      k_i8_ushift
        .globl  k_i8_ushift
        .p2align        8
        .type   k_i8_ushift,@function
k_i8_ushift:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshlrev_b32_e32 v5, 16, v2
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v6, 16, v3
        v_lshlrev_b32_e32 v7, 8, v2
        v_lshlrev_b32_e32 v8, 8, v3
        v_perm_b32 v2, v2, v2, 0xc0c0003
        v_perm_b32 v3, v3, v3, 0xc0c0003
        v_perm_b32 v5, v7, v5, 0x7030c0c
        v_perm_b32 v6, v8, v6, 0x7030c0c
        v_or_b32_e32 v2, v5, v2
        v_or_b32_e32 v3, v6, v3
        s_waitcnt vmcnt(0)
        v_dot4c_i32_i8 v4, v3, v2
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end21:
        .size   k_i8_ushift, .Lfunc_end21-k_i8_ushift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_ushift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_ushift.num_vgpr, 9
        .set .Lk_i8_ushift.num_agpr, 0
        .set .Lk_i8_ushift.numbered_sgpr, 7
        .set .Lk_i8_ushift.num_named_barrier, 0
        .set .Lk_i8_ushift.private_seg_size, 0
        .set .Lk_i8_ushift.uses_vcc, 1
        .set .Lk_i8_ushift.uses_flat_scratch, 0
        .set .Lk_i8_ushift.has_dyn_sized_stack, 0
        .set .Lk_i8_ushift.has_recursion, 0
        .set .Lk_i8_ushift.has_indirect_call, 0
        .protected      k_i8_loop_ushift
        .globl  k_i8_loop_ushift
        .p2align        8
        .type   k_i8_loop_ushift,@function
k_i8_loop_ushift:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v5, 0x7030c0c
        v_mov_b32_e32 v3, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s6, s7
.LBB22_1:
        v_add_nc_u32_e32 v1, s6, v4
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[6:7], 2, v[1:2]
        s_load_dwordx4 s[8:11], s[8:9], 0x0
        s_add_i32 s6, s6, 4
        v_add_co_u32 v6, vcc_lo, s0, v6
        v_add_co_ci_u32_e64 v7, null, s1, v7, vcc_lo
        global_load_dwordx4 v[6:9], v[6:7], off
        s_waitcnt lgkmcnt(0)
        s_lshl_b32 s12, s8, 16
        s_lshl_b32 s13, s8, 8
        v_perm_b32 v1, s8, s8, 0xc0c0003
        s_lshl_b32 s8, s9, 16
        s_lshl_b32 s14, s9, 8
        v_perm_b32 v10, s9, s9, 0xc0c0003
        v_perm_b32 v13, s13, s12, v5
        v_perm_b32 v14, s14, s8, v5
        s_lshl_b32 s9, s10, 16
        s_lshl_b32 s15, s10, 8
        v_perm_b32 v11, s10, s10, 0xc0c0003
        v_or_b32_e32 v1, v13, v1
        v_or_b32_e32 v10, v14, v10
        v_perm_b32 v15, s15, s9, v5
        s_lshl_b32 s10, s11, 16
        s_lshl_b32 s16, s11, 8
        v_perm_b32 v12, s11, s11, 0xc0c0003
        v_perm_b32 v16, s16, s10, v5
        s_cmp_eq_u32 s6, 64
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v13, 16, v6
        v_lshlrev_b32_e32 v14, 8, v6
        v_perm_b32 v6, v6, v6, 0xc0c0003
        v_lshlrev_b32_e32 v17, 16, v7
        v_lshlrev_b32_e32 v18, 8, v7
        v_perm_b32 v7, v7, v7, 0xc0c0003
        v_perm_b32 v13, v14, v13, 0x7030c0c
        v_lshlrev_b32_e32 v14, 16, v8
        v_lshlrev_b32_e32 v19, 8, v8
        v_perm_b32 v17, v18, v17, 0x7030c0c
        v_perm_b32 v8, v8, v8, 0xc0c0003
        v_or_b32_e32 v6, v13, v6
        v_lshlrev_b32_e32 v13, 16, v9
        v_lshlrev_b32_e32 v18, 8, v9
        v_perm_b32 v14, v19, v14, 0x7030c0c
        v_or_b32_e32 v7, v17, v7
        v_dot4c_i32_i8 v3, v1, v6
        v_or_b32_e32 v1, v15, v11
        v_perm_b32 v6, v9, v9, 0xc0c0003
        v_perm_b32 v9, v18, v13, 0x7030c0c
        v_or_b32_e32 v8, v14, v8
        v_dot4c_i32_i8 v3, v10, v7
        v_or_b32_e32 v7, v16, v12
        v_or_b32_e32 v6, v9, v6
        v_dot4c_i32_i8 v3, v1, v8
        v_dot4c_i32_i8 v3, v7, v6
        s_cbranch_scc0 .LBB22_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end22:
        .size   k_i8_loop_ushift, .Lfunc_end22-k_i8_loop_ushift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_loop_ushift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 20
                .amdhsa_next_free_sgpr 17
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

        .set .Lk_i8_loop_ushift.num_vgpr, 20
        .set .Lk_i8_loop_ushift.num_agpr, 0
        .set .Lk_i8_loop_ushift.numbered_sgpr, 17
        .set .Lk_i8_loop_ushift.num_named_barrier, 0
        .set .Lk_i8_loop_ushift.private_seg_size, 0
        .set .Lk_i8_loop_ushift.uses_vcc, 1
        .set .Lk_i8_loop_ushift.uses_flat_scratch, 0
        .set .Lk_i8_loop_ushift.has_dyn_sized_stack, 0
        .set .Lk_i8_loop_ushift.has_recursion, 0
        .set .Lk_i8_loop_ushift.has_indirect_call, 0
        .protected      k_u8_loop_shift
        .globl  k_u8_loop_shift
        .p2align        8
        .type   k_u8_loop_shift,@function
k_u8_loop_shift:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v3, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s6, s7
        .p2align        6
.LBB23_1:
        v_add_nc_u32_e32 v1, s6, v4
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_load_dwordx4 s[8:11], s[8:9], 0x0
        s_add_i32 s6, s6, 4
        s_cmp_eq_u32 s6, 64
        v_add_co_u32 v5, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v6, null, s1, v6, vcc_lo
        global_load_dwordx4 v[5:8], v[5:6], off
        s_waitcnt vmcnt(0) lgkmcnt(0)
        v_dot4_u32_u8 v1, s8, v5, v3
        v_dot4_u32_u8 v1, s9, v6, v1
        v_dot4_u32_u8 v1, s10, v7, v1
        v_dot4_u32_u8 v3, s11, v8, v1
        s_cbranch_scc0 .LBB23_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end23:
        .size   k_u8_loop_shift, .Lfunc_end23-k_u8_loop_shift
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_u8_loop_shift
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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

        .set .Lk_u8_loop_shift.num_vgpr, 9
        .set .Lk_u8_loop_shift.num_agpr, 0
        .set .Lk_u8_loop_shift.numbered_sgpr, 12
        .set .Lk_u8_loop_shift.num_named_barrier, 0
        .set .Lk_u8_loop_shift.private_seg_size, 0
        .set .Lk_u8_loop_shift.uses_vcc, 1
        .set .Lk_u8_loop_shift.uses_flat_scratch, 0
        .set .Lk_u8_loop_shift.has_dyn_sized_stack, 0
        .set .Lk_u8_loop_shift.has_recursion, 0
        .set .Lk_u8_loop_shift.has_indirect_call, 0
        .protected      k_h2_loop_chain
        .globl  k_h2_loop_chain
        .p2align        8
        .type   k_h2_loop_chain,@function
k_h2_loop_chain:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v3, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s6, s7
        .p2align        6
.LBB24_1:
        v_add_nc_u32_e32 v1, s6, v4
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_load_dwordx8 s[8:15], s[8:9], 0x0
        s_add_i32 s6, s6, 8
        s_cmp_eq_u32 s6, 64
        v_add_co_u32 v9, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v10, null, s1, v6, vcc_lo
        s_clause 0x1
        global_load_dwordx4 v[5:8], v[9:10], off
        global_load_dwordx4 v[9:12], v[9:10], off offset:16
        s_waitcnt vmcnt(1) lgkmcnt(0)
        v_dot2c_f32_f16 v3, s8, v5
        v_dot2c_f32_f16 v3, s9, v6
        v_dot2c_f32_f16 v3, s10, v7
        v_dot2c_f32_f16 v3, s11, v8
        s_waitcnt vmcnt(0)
        v_dot2c_f32_f16 v3, s12, v9
        v_dot2c_f32_f16 v3, s13, v10
        v_dot2c_f32_f16 v3, s14, v11
        v_dot2c_f32_f16 v3, s15, v12
        s_cbranch_scc0 .LBB24_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end24:
        .size   k_h2_loop_chain, .Lfunc_end24-k_h2_loop_chain
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_loop_chain
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 13
                .amdhsa_next_free_sgpr 16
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

        .set .Lk_h2_loop_chain.num_vgpr, 13
        .set .Lk_h2_loop_chain.num_agpr, 0
        .set .Lk_h2_loop_chain.numbered_sgpr, 16
        .set .Lk_h2_loop_chain.num_named_barrier, 0
        .set .Lk_h2_loop_chain.private_seg_size, 0
        .set .Lk_h2_loop_chain.uses_vcc, 1
        .set .Lk_h2_loop_chain.uses_flat_scratch, 0
        .set .Lk_h2_loop_chain.has_dyn_sized_stack, 0
        .set .Lk_h2_loop_chain.has_recursion, 0
        .set .Lk_h2_loop_chain.has_indirect_call, 0
        .protected      k_h2_loop_fmaf
        .globl  k_h2_loop_fmaf
        .p2align        8
        .type   k_h2_loop_fmaf,@function
k_h2_loop_fmaf:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v2, 0
        v_mov_b32_e32 v3, 0
        s_mov_b32 s7, 0
        v_lshlrev_b32_e32 v4, 6, v0
        s_mov_b32 s6, s7
        .p2align        6
.LBB25_1:
        v_add_nc_u32_e32 v1, s6, v4
        s_lshl_b64 s[8:9], s[6:7], 2
        s_waitcnt lgkmcnt(0)
        s_add_u32 s8, s2, s8
        s_addc_u32 s9, s3, s9
        v_lshlrev_b64 v[5:6], 2, v[1:2]
        s_load_dwordx8 s[8:15], s[8:9], 0x0
        s_add_i32 s6, s6, 8
        s_cmp_eq_u32 s6, 64
        v_add_co_u32 v9, vcc_lo, s0, v5
        v_add_co_ci_u32_e64 v10, null, s1, v6, vcc_lo
        s_clause 0x1
        global_load_dwordx4 v[5:8], v[9:10], off
        global_load_dwordx4 v[9:12], v[9:10], off offset:16
        s_waitcnt vmcnt(1) lgkmcnt(0)
        v_dot2c_f32_f16 v3, s8, v5
        v_dot2c_f32_f16 v3, s9, v6
        v_dot2c_f32_f16 v3, s10, v7
        v_dot2c_f32_f16 v3, s11, v8
        s_waitcnt vmcnt(0)
        v_dot2c_f32_f16 v3, s12, v9
        v_dot2c_f32_f16 v3, s13, v10
        v_dot2c_f32_f16 v3, s14, v11
        v_dot2c_f32_f16 v3, s15, v12
        s_cbranch_scc0 .LBB25_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end25:
        .size   k_h2_loop_fmaf, .Lfunc_end25-k_h2_loop_fmaf
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_loop_fmaf
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 13
                .amdhsa_next_free_sgpr 16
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

        .set .Lk_h2_loop_fmaf.num_vgpr, 13
        .set .Lk_h2_loop_fmaf.num_agpr, 0
        .set .Lk_h2_loop_fmaf.numbered_sgpr, 16
        .set .Lk_h2_loop_fmaf.num_named_barrier, 0
        .set .Lk_h2_loop_fmaf.private_seg_size, 0
        .set .Lk_h2_loop_fmaf.uses_vcc, 1
        .set .Lk_h2_loop_fmaf.uses_flat_scratch, 0
        .set .Lk_h2_loop_fmaf.has_dyn_sized_stack, 0
        .set .Lk_h2_loop_fmaf.has_recursion, 0
        .set .Lk_h2_loop_fmaf.has_indirect_call, 0
        .protected      k_h2_chain_nocontract
        .globl  k_h2_chain_nocontract
        .p2align        8
        .type   k_h2_chain_nocontract,@function
k_h2_chain_nocontract:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(1)
        v_fma_mix_f32 v5, v2, v3, neg(0) op_sel_hi:[1,1,0]
        v_fma_mix_f32 v2, v2, v3, neg(0) op_sel:[1,1,0] op_sel_hi:[1,1,0]
        s_waitcnt vmcnt(0)
        v_add_f32_e32 v3, v4, v5
        v_add_f32_e32 v2, v2, v3
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end26:
        .size   k_h2_chain_nocontract, .Lfunc_end26-k_h2_chain_nocontract
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_chain_nocontract
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_h2_chain_nocontract.num_vgpr, 6
        .set .Lk_h2_chain_nocontract.num_agpr, 0
        .set .Lk_h2_chain_nocontract.numbered_sgpr, 7
        .set .Lk_h2_chain_nocontract.num_named_barrier, 0
        .set .Lk_h2_chain_nocontract.private_seg_size, 0
        .set .Lk_h2_chain_nocontract.uses_vcc, 1
        .set .Lk_h2_chain_nocontract.uses_flat_scratch, 0
        .set .Lk_h2_chain_nocontract.has_dyn_sized_stack, 0
        .set .Lk_h2_chain_nocontract.has_recursion, 0
        .set .Lk_h2_chain_nocontract.has_indirect_call, 0
        .protected      k_i8_ptr
        .globl  k_i8_ptr
        .p2align        8
        .type   k_i8_ptr,@function
k_i8_ptr:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshrrev_b16 v5, 8, v2
        s_waitcnt vmcnt(1)
        v_lshrrev_b16 v6, 8, v3
        v_mul_i32_i24_sdwa v7, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v8, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v2, sext(v3), sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:BYTE_3
        v_mul_i32_i24_sdwa v5, sext(v6), sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:BYTE_0
        v_add_nc_u32_e32 v3, v7, v8
        v_add_nc_u32_e32 v2, v5, v2
        s_waitcnt vmcnt(0)
        v_add3_u32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end27:
        .size   k_i8_ptr, .Lfunc_end27-k_i8_ptr
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_ptr
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_ptr.num_vgpr, 9
        .set .Lk_i8_ptr.num_agpr, 0
        .set .Lk_i8_ptr.numbered_sgpr, 7
        .set .Lk_i8_ptr.num_named_barrier, 0
        .set .Lk_i8_ptr.private_seg_size, 0
        .set .Lk_i8_ptr.uses_vcc, 1
        .set .Lk_i8_ptr.uses_flat_scratch, 0
        .set .Lk_i8_ptr.has_dyn_sized_stack, 0
        .set .Lk_i8_ptr.has_recursion, 0
        .set .Lk_i8_ptr.has_indirect_call, 0
        .protected      k_i8_loop_ptr
        .globl  k_i8_loop_ptr
        .p2align        8
        .type   k_i8_loop_ptr,@function
k_i8_loop_ptr:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_mov_b32_e32 v2, 0
        v_lshlrev_b32_e32 v1, 6, v0
        v_lshlrev_b64 v[3:4], 2, v[1:2]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v3
        v_add_co_ci_u32_e64 v3, null, s1, v4, vcc_lo
        v_mov_b32_e32 v4, 0
        s_mov_b32 s1, 0
        s_mov_b32 s0, s1
.LBB28_1:
        s_lshl_b64 s[6:7], s[0:1], 2
        v_add_co_u32 v9, vcc_lo, v1, s6
        v_add_co_ci_u32_e64 v10, null, s7, v3, vcc_lo
        s_add_u32 s6, s2, s6
        s_addc_u32 s7, s3, s7
        global_load_dwordx4 v[5:8], v2, s[6:7]
        global_load_dwordx4 v[9:12], v[9:10], off
        s_add_i32 s0, s0, 4
        s_waitcnt vmcnt(1)
        v_readfirstlane_b32 s6, v5
        s_waitcnt vmcnt(0)
        v_lshrrev_b16 v5, 8, v9
        v_readfirstlane_b32 s7, v6
        v_lshrrev_b16 v6, 8, v10
        v_readfirstlane_b32 s8, v7
        s_ashr_i32 s10, s6, 24
        s_bfe_i32 s11, s6, 0x80010
        s_bfe_i32 s12, s6, 0x80008
        s_sext_i32_i8 s6, s6
        v_mul_i32_i24_sdwa v5, s12, sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v13, s6, sext(v9) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v14, s11, sext(v9) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v9, s10, sext(v9) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        s_ashr_i32 s13, s7, 24
        s_bfe_i32 s14, s7, 0x80010
        s_bfe_i32 s15, s7, 0x80008
        s_sext_i32_i8 s7, s7
        v_lshrrev_b16 v7, 8, v11
        v_mul_i32_i24_sdwa v15, s7, sext(v10) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v6, s15, sext(v6) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v16, s14, sext(v10) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v10, s13, sext(v10) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_add_nc_u32_e32 v13, v13, v14
        v_add_nc_u32_e32 v5, v5, v9
        v_readfirstlane_b32 s9, v8
        s_ashr_i32 s16, s8, 24
        s_bfe_i32 s17, s8, 0x80010
        s_bfe_i32 s18, s8, 0x80008
        s_sext_i32_i8 s8, s8
        v_lshrrev_b16 v8, 8, v12
        v_mul_i32_i24_sdwa v17, s8, sext(v11) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v7, s18, sext(v7) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v18, s17, sext(v11) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v11, s16, sext(v11) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_add_nc_u32_e32 v14, v15, v16
        v_add_nc_u32_e32 v6, v6, v10
        v_add3_u32 v4, v13, v5, v4
        s_ashr_i32 s19, s9, 24
        s_bfe_i32 s20, s9, 0x80010
        s_bfe_i32 s21, s9, 0x80008
        s_sext_i32_i8 s9, s9
        v_mul_i32_i24_sdwa v8, s21, sext(v8) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v9, s9, sext(v12) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
        v_mul_i32_i24_sdwa v5, s20, sext(v12) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
        v_mul_i32_i24_sdwa v10, s19, sext(v12) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_add_nc_u32_e32 v12, v17, v18
        v_add_nc_u32_e32 v7, v7, v11
        v_add3_u32 v4, v14, v6, v4
        v_add_nc_u32_e32 v5, v9, v5
        v_add_nc_u32_e32 v6, v8, v10
        s_cmp_eq_u32 s0, 64
        v_add3_u32 v4, v12, v7, v4
        v_add3_u32 v4, v5, v6, v4
        s_cbranch_scc0 .LBB28_1
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end28:
        .size   k_i8_loop_ptr, .Lfunc_end28-k_i8_loop_ptr
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_loop_ptr
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_vgpr 19
                .amdhsa_next_free_sgpr 22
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

        .set .Lk_i8_loop_ptr.num_vgpr, 19
        .set .Lk_i8_loop_ptr.num_agpr, 0
        .set .Lk_i8_loop_ptr.numbered_sgpr, 22
        .set .Lk_i8_loop_ptr.num_named_barrier, 0
        .set .Lk_i8_loop_ptr.private_seg_size, 0
        .set .Lk_i8_loop_ptr.uses_vcc, 1
        .set .Lk_i8_loop_ptr.uses_flat_scratch, 0
        .set .Lk_i8_loop_ptr.has_dyn_sized_stack, 0
        .set .Lk_i8_loop_ptr.has_recursion, 0
        .set .Lk_i8_loop_ptr.has_indirect_call, 0
        .protected      k_i8_maskcast
        .globl  k_i8_maskcast
        .p2align        8
        .type   k_i8_maskcast,@function
k_i8_maskcast:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_load_dword v4, v[0:1], off
        s_waitcnt vmcnt(2)
        v_lshlrev_b32_e32 v5, 16, v2
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v6, 16, v3
        v_lshlrev_b32_e32 v7, 8, v2
        v_lshlrev_b32_e32 v8, 8, v3
        v_perm_b32 v2, v2, v2, 0xc0c0003
        v_perm_b32 v3, v3, v3, 0xc0c0003
        v_perm_b32 v5, v7, v5, 0x7030c0c
        v_perm_b32 v6, v8, v6, 0x7030c0c
        v_or_b32_e32 v2, v5, v2
        v_or_b32_e32 v3, v6, v3
        s_waitcnt vmcnt(0)
        v_dot4c_i32_i8 v4, v3, v2
        global_store_dword v[0:1], v4, off
        s_endpgm
.Lfunc_end29:
        .size   k_i8_maskcast, .Lfunc_end29-k_i8_maskcast
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_maskcast
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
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
                .amdhsa_next_free_sgpr 7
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

        .set .Lk_i8_maskcast.num_vgpr, 9
        .set .Lk_i8_maskcast.num_agpr, 0
        .set .Lk_i8_maskcast.numbered_sgpr, 7
        .set .Lk_i8_maskcast.num_named_barrier, 0
        .set .Lk_i8_maskcast.private_seg_size, 0
        .set .Lk_i8_maskcast.uses_vcc, 1
        .set .Lk_i8_maskcast.uses_flat_scratch, 0
        .set .Lk_i8_maskcast.has_dyn_sized_stack, 0
        .set .Lk_i8_maskcast.has_recursion, 0
        .set .Lk_i8_maskcast.has_indirect_call, 0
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
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_vec
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_vec.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_u8_vec
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_u8_vec.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_shift
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_shift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_u8_shift
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_u8_shift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_su8_vec
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_su8_vec.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_bi
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_bi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_u8_bi
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_u8_bi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_loop_vec
.private_segment_fixed_size: 0
.sgpr_count:     26
.sgpr_spill_count: 0
.symbol:         k_i8_loop_vec.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     19
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_loop_shift
.private_segment_fixed_size: 0
.sgpr_count:     22
.sgpr_spill_count: 0
.symbol:         k_i8_loop_shift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     21
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_loop_bytes
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_loop_bytes.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_loop_bi
.private_segment_fixed_size: 0
.sgpr_count:     26
.sgpr_spill_count: 0
.symbol:         k_i8_loop_bi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     21
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i4_shift
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i4_shift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i4_bi
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i4_bi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_f32
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_h2_f32.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_f32_fma
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_h2_f32_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_hacc
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_h2_hacc.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_bi
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_h2_bi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_loop_f32
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_h2_loop_f32.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     14
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_loop_hacc
.private_segment_fixed_size: 0
.sgpr_count:     26
.sgpr_spill_count: 0
.symbol:         k_h2_loop_hacc.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     21
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_loop_bi
.private_segment_fixed_size: 0
.sgpr_count:     26
.sgpr_spill_count: 0
.symbol:         k_h2_loop_bi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     21
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_cast_chain
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_cast_chain.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_ushift
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_ushift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_loop_ushift
.private_segment_fixed_size: 0
.sgpr_count:     19
.sgpr_spill_count: 0
.symbol:         k_i8_loop_ushift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     20
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_u8_loop_shift
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k_u8_loop_shift.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_loop_chain
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_h2_loop_chain.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     13
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_loop_fmaf
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_h2_loop_fmaf.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     13
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_h2_chain_nocontract
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_h2_chain_nocontract.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_ptr
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_ptr.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_loop_ptr
.private_segment_fixed_size: 0
.sgpr_count:     24
.sgpr_spill_count: 0
.symbol:         k_i8_loop_ptr.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     19
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_i8_maskcast
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_maskcast.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata