        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      k_bp_old_const
        .globl  k_bp_old_const
        .p2align        8
        .type   k_bp_old_const,@function
k_bp_old_const:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v3, null, s3, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v5, null, s1, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v4, 8, v2
        v_lshlrev_b32_e32 v2, 16, v2
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v5, 8, v3
        v_and_b32_e32 v4, 0xff00, v4
        v_and_b32_e32 v2, 0xff000000, v2
        v_perm_b32 v3, v5, v3, 0xc060c00
        v_or3_b32 v2, v3, v4, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end0:
        .size   k_bp_old_const, .Lfunc_end0-k_bp_old_const
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_old_const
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

        .set .Lk_bp_old_const.num_vgpr, 6
        .set .Lk_bp_old_const.num_agpr, 0
        .set .Lk_bp_old_const.numbered_sgpr, 7
        .set .Lk_bp_old_const.num_named_barrier, 0
        .set .Lk_bp_old_const.private_seg_size, 0
        .set .Lk_bp_old_const.uses_vcc, 1
        .set .Lk_bp_old_const.uses_flat_scratch, 0
        .set .Lk_bp_old_const.has_dyn_sized_stack, 0
        .set .Lk_bp_old_const.has_recursion, 0
        .set .Lk_bp_old_const.has_indirect_call, 0
        .protected      k_bp_old_rt
        .globl  k_bp_old_rt
        .p2align        8
        .type   k_bp_old_rt,@function
k_bp_old_rt:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[6:7], 0x0
        v_mov_b32_e32 v4, 0
        v_lshl_or_b32 v3, s8, 8, v0
        s_load_dwordx2 s[8:9], s[6:7], 0x10
        v_lshlrev_b64 v[3:4], 2, v[3:4]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v5, vcc_lo, s0, v3
        v_add_co_ci_u32_e64 v6, null, s1, v4, vcc_lo
        v_add_co_u32 v7, vcc_lo, s2, v3
        v_add_co_ci_u32_e64 v8, null, s3, v4, vcc_lo
        global_load_dword v5, v[5:6], off
        global_load_dword v6, v[7:8], off
        s_load_dwordx2 s[0:1], s[4:5], 0x4
        s_load_dword s2, s[6:7], 0x18
        s_waitcnt lgkmcnt(0)
        s_lshr_b32 s0, s0, 16
        s_lshr_b32 s3, s2, 12
        s_mul_i32 s0, s0, s1
        v_mul_lo_u32 v0, s0, v0
        s_lshr_b32 s0, s2, 8
        v_mad_u32_u24 v0, v1, s1, v0
        s_lshr_b32 s1, s2, 4
        v_add_lshl_u32 v0, v0, v2, 3
        v_and_or_b32 v1, s2, 7, v0
        v_and_or_b32 v2, s1, 7, v0
        v_and_or_b32 v7, s0, 7, v0
        v_and_or_b32 v8, s3, 7, v0
        s_waitcnt vmcnt(0)
        ds_write_b64 v0, v[5:6]
        ds_read_u8 v0, v1
        ds_read_u8 v1, v2
        ds_read_u8 v2, v7
        ds_read_u8 v5, v8
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v0, v1, 8, v0
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v1, 16, v2
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v2, 24, v5
        v_or3_b32 v2, v0, v1, v2
        v_add_co_u32 v0, vcc_lo, s8, v3
        v_add_co_ci_u32_e64 v1, null, s9, v4, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end1:
        .size   k_bp_old_rt, .Lfunc_end1-k_bp_old_rt
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_old_rt
                .amdhsa_group_segment_fixed_size 2048
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 8
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 1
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
                .amdhsa_system_vgpr_workitem_id 2
                .amdhsa_next_free_vgpr 9
                .amdhsa_next_free_sgpr 10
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

        .set .Lk_bp_old_rt.num_vgpr, 9
        .set .Lk_bp_old_rt.num_agpr, 0
        .set .Lk_bp_old_rt.numbered_sgpr, 10
        .set .Lk_bp_old_rt.num_named_barrier, 0
        .set .Lk_bp_old_rt.private_seg_size, 0
        .set .Lk_bp_old_rt.uses_vcc, 1
        .set .Lk_bp_old_rt.uses_flat_scratch, 0
        .set .Lk_bp_old_rt.has_dyn_sized_stack, 0
        .set .Lk_bp_old_rt.has_recursion, 0
        .set .Lk_bp_old_rt.has_indirect_call, 0
        .protected      k_bp_new_const
        .globl  k_bp_new_const
        .p2align        8
        .type   k_bp_new_const,@function
k_bp_new_const:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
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
        s_waitcnt vmcnt(0)
        v_perm_b32 v2, v3, v2, 0x5010400
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end2:
        .size   k_bp_new_const, .Lfunc_end2-k_bp_new_const
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_new_const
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

        .set .Lk_bp_new_const.num_vgpr, 6
        .set .Lk_bp_new_const.num_agpr, 0
        .set .Lk_bp_new_const.numbered_sgpr, 7
        .set .Lk_bp_new_const.num_named_barrier, 0
        .set .Lk_bp_new_const.private_seg_size, 0
        .set .Lk_bp_new_const.uses_vcc, 1
        .set .Lk_bp_new_const.uses_flat_scratch, 0
        .set .Lk_bp_new_const.has_dyn_sized_stack, 0
        .set .Lk_bp_new_const.has_recursion, 0
        .set .Lk_bp_new_const.has_indirect_call, 0
        .protected      k_bp_new_rt
        .globl  k_bp_new_rt
        .p2align        8
        .type   k_bp_new_rt,@function
k_bp_new_rt:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[6:7], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        s_load_dword s0, s[4:5], 0x18
        v_add_co_u32 v0, vcc_lo, s6, v0
        v_add_co_ci_u32_e64 v1, null, s7, v1, vcc_lo
        s_waitcnt lgkmcnt(0)
        v_perm_b32 v4, 0, s0, 0x4010400
        v_lshlrev_b32_e32 v5, 4, v4
        v_or_b32_e32 v4, v5, v4
        v_and_b32_e32 v4, 0x7070707, v4
        s_waitcnt vmcnt(0)
        v_perm_b32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end3:
        .size   k_bp_new_rt, .Lfunc_end3-k_bp_new_rt
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_new_rt
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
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
                .amdhsa_next_free_sgpr 8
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

        .set .Lk_bp_new_rt.num_vgpr, 6
        .set .Lk_bp_new_rt.num_agpr, 0
        .set .Lk_bp_new_rt.numbered_sgpr, 8
        .set .Lk_bp_new_rt.num_named_barrier, 0
        .set .Lk_bp_new_rt.private_seg_size, 0
        .set .Lk_bp_new_rt.uses_vcc, 1
        .set .Lk_bp_new_rt.uses_flat_scratch, 0
        .set .Lk_bp_new_rt.has_dyn_sized_stack, 0
        .set .Lk_bp_new_rt.has_recursion, 0
        .set .Lk_bp_new_rt.has_indirect_call, 0
        .protected      k_bp_old_vsel
        .globl  k_bp_old_vsel
        .p2align        8
        .type   k_bp_old_vsel,@function
k_bp_old_vsel:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx8 s[12:19], s[6:7], 0x0
        v_mov_b32_e32 v4, 0
        v_lshl_or_b32 v3, s8, 8, v0
        s_load_dwordx2 s[0:1], s[4:5], 0x4
        v_lshlrev_b64 v[3:4], 2, v[3:4]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v5, vcc_lo, s16, v3
        v_add_co_ci_u32_e64 v6, null, s17, v4, vcc_lo
        v_add_co_u32 v7, vcc_lo, s12, v3
        v_add_co_ci_u32_e64 v8, null, s13, v4, vcc_lo
        global_load_dword v9, v[5:6], off
        v_add_co_u32 v5, vcc_lo, s14, v3
        v_add_co_ci_u32_e64 v6, null, s15, v4, vcc_lo
        global_load_dword v7, v[7:8], off
        global_load_dword v8, v[5:6], off
        s_lshr_b32 s0, s0, 16
        s_mul_i32 s0, s0, s1
        v_mul_lo_u32 v0, s0, v0
        v_mad_u32_u24 v0, v1, s1, v0
        v_add_lshl_u32 v0, v0, v2, 3
        s_waitcnt vmcnt(2)
        v_lshrrev_b32_e32 v1, 4, v9
        v_lshrrev_b32_e32 v2, 8, v9
        v_lshrrev_b32_e32 v5, 12, v9
        v_and_or_b32 v6, v9, 7, v0
        v_and_or_b32 v1, v1, 7, v0
        v_and_or_b32 v2, v2, 7, v0
        v_and_or_b32 v5, v5, 7, v0
        s_waitcnt vmcnt(0)
        ds_write_b64 v0, v[7:8]
        ds_read_u8 v0, v6
        ds_read_u8 v1, v1
        ds_read_u8 v2, v2
        ds_read_u8 v5, v5
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v0, v1, 8, v0
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v1, 16, v2
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v2, 24, v5
        v_or3_b32 v2, v0, v1, v2
        v_add_co_u32 v0, vcc_lo, s18, v3
        v_add_co_ci_u32_e64 v1, null, s19, v4, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end4:
        .size   k_bp_old_vsel, .Lfunc_end4-k_bp_old_vsel
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_old_vsel
                .amdhsa_group_segment_fixed_size 2048
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
                .amdhsa_user_sgpr_count 8
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 1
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
                .amdhsa_system_vgpr_workitem_id 2
                .amdhsa_next_free_vgpr 10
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

        .set .Lk_bp_old_vsel.num_vgpr, 10
        .set .Lk_bp_old_vsel.num_agpr, 0
        .set .Lk_bp_old_vsel.numbered_sgpr, 20
        .set .Lk_bp_old_vsel.num_named_barrier, 0
        .set .Lk_bp_old_vsel.private_seg_size, 0
        .set .Lk_bp_old_vsel.uses_vcc, 1
        .set .Lk_bp_old_vsel.uses_flat_scratch, 0
        .set .Lk_bp_old_vsel.has_dyn_sized_stack, 0
        .set .Lk_bp_old_vsel.has_recursion, 0
        .set .Lk_bp_old_vsel.has_indirect_call, 0
        .protected      k_bp_new_vsel
        .globl  k_bp_new_vsel
        .p2align        8
        .type   k_bp_new_vsel,@function
k_bp_new_vsel:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx8 s[8:15], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s12, v0
        v_add_co_ci_u32_e64 v3, null, s13, v1, vcc_lo
        global_load_dword v6, v[2:3], off
        v_add_co_u32 v2, vcc_lo, s8, v0
        v_add_co_ci_u32_e64 v3, null, s9, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s10, v0
        v_add_co_ci_u32_e64 v5, null, s11, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s14, v0
        v_add_co_ci_u32_e64 v1, null, s15, v1, vcc_lo
        s_waitcnt vmcnt(2)
        v_perm_b32 v4, 0, v6, 0x4010400
        v_lshl_or_b32 v4, v4, 4, v4
        v_and_b32_e32 v4, 0x7070707, v4
        s_waitcnt vmcnt(0)
        v_perm_b32 v2, v3, v2, v4
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end5:
        .size   k_bp_new_vsel, .Lfunc_end5-k_bp_new_vsel
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_new_vsel
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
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

        .set .Lk_bp_new_vsel.num_vgpr, 7
        .set .Lk_bp_new_vsel.num_agpr, 0
        .set .Lk_bp_new_vsel.numbered_sgpr, 16
        .set .Lk_bp_new_vsel.num_named_barrier, 0
        .set .Lk_bp_new_vsel.private_seg_size, 0
        .set .Lk_bp_new_vsel.uses_vcc, 1
        .set .Lk_bp_new_vsel.uses_flat_scratch, 0
        .set .Lk_bp_new_vsel.has_dyn_sized_stack, 0
        .set .Lk_bp_new_vsel.has_recursion, 0
        .set .Lk_bp_new_vsel.has_indirect_call, 0
        .protected      k_amdgcn_perm
        .globl  k_amdgcn_perm
        .p2align        8
        .type   k_amdgcn_perm,@function
k_amdgcn_perm:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v3, null, s3, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v5, null, s1, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_perm_b32 v2, v2, v3, 0x5010400
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end6:
        .size   k_amdgcn_perm, .Lfunc_end6-k_amdgcn_perm
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_amdgcn_perm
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

        .set .Lk_amdgcn_perm.num_vgpr, 6
        .set .Lk_amdgcn_perm.num_agpr, 0
        .set .Lk_amdgcn_perm.numbered_sgpr, 7
        .set .Lk_amdgcn_perm.num_named_barrier, 0
        .set .Lk_amdgcn_perm.private_seg_size, 0
        .set .Lk_amdgcn_perm.uses_vcc, 1
        .set .Lk_amdgcn_perm.uses_flat_scratch, 0
        .set .Lk_amdgcn_perm.has_dyn_sized_stack, 0
        .set .Lk_amdgcn_perm.has_recursion, 0
        .set .Lk_amdgcn_perm.has_indirect_call, 0
        .protected      k_shiftor_ilv
        .globl  k_shiftor_ilv
        .p2align        8
        .type   k_shiftor_ilv,@function
k_shiftor_ilv:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v3, null, s3, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v5, null, s1, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        global_load_dword v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v4, 8, v2
        v_lshlrev_b32_e32 v2, 16, v2
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v5, 8, v3
        v_and_b32_e32 v4, 0xff00, v4
        v_and_b32_e32 v2, 0xff000000, v2
        v_perm_b32 v3, v5, v3, 0xc060c00
        v_or3_b32 v2, v3, v4, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end7:
        .size   k_shiftor_ilv, .Lfunc_end7-k_shiftor_ilv
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_shiftor_ilv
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

        .set .Lk_shiftor_ilv.num_vgpr, 6
        .set .Lk_shiftor_ilv.num_agpr, 0
        .set .Lk_shiftor_ilv.numbered_sgpr, 7
        .set .Lk_shiftor_ilv.num_named_barrier, 0
        .set .Lk_shiftor_ilv.private_seg_size, 0
        .set .Lk_shiftor_ilv.uses_vcc, 1
        .set .Lk_shiftor_ilv.uses_flat_scratch, 0
        .set .Lk_shiftor_ilv.has_dyn_sized_stack, 0
        .set .Lk_shiftor_ilv.has_recursion, 0
        .set .Lk_shiftor_ilv.has_indirect_call, 0
        .protected      k_andor_mix
        .globl  k_andor_mix
        .p2align        8
        .type   k_andor_mix,@function
k_andor_mix:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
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
        s_waitcnt vmcnt(0)
        v_perm_b32 v2, v3, v2, 0x7020500
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end8:
        .size   k_andor_mix, .Lfunc_end8-k_andor_mix
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_andor_mix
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

        .set .Lk_andor_mix.num_vgpr, 6
        .set .Lk_andor_mix.num_agpr, 0
        .set .Lk_andor_mix.numbered_sgpr, 7
        .set .Lk_andor_mix.num_named_barrier, 0
        .set .Lk_andor_mix.private_seg_size, 0
        .set .Lk_andor_mix.uses_vcc, 1
        .set .Lk_andor_mix.uses_flat_scratch, 0
        .set .Lk_andor_mix.has_dyn_sized_stack, 0
        .set .Lk_andor_mix.has_recursion, 0
        .set .Lk_andor_mix.has_indirect_call, 0
        .protected      k_bswap
        .globl  k_bswap
        .p2align        8
        .type   k_bswap,@function
k_bswap:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(0)
        v_perm_b32 v2, 0, v2, 0x10203
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end9:
        .size   k_bswap, .Lfunc_end9-k_bswap
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bswap
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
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
                .amdhsa_next_free_vgpr 4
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

        .set .Lk_bswap.num_vgpr, 4
        .set .Lk_bswap.num_agpr, 0
        .set .Lk_bswap.numbered_sgpr, 7
        .set .Lk_bswap.num_named_barrier, 0
        .set .Lk_bswap.private_seg_size, 0
        .set .Lk_bswap.uses_vcc, 1
        .set .Lk_bswap.uses_flat_scratch, 0
        .set .Lk_bswap.has_dyn_sized_stack, 0
        .set .Lk_bswap.has_recursion, 0
        .set .Lk_bswap.has_indirect_call, 0
        .protected      k_ubyte_f32
        .globl  k_ubyte_f32
        .p2align        8
        .type   k_ubyte_f32,@function
k_ubyte_f32:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_mov_b32_e32 v4, 2
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        v_mov_b32_e32 v3, 3
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v5, 0xff, v2
        v_bfe_u32 v6, v2, 8, 8
        v_mul_u32_u24_sdwa v3, v2, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:DWORD
        v_lshlrev_b32_sdwa v2, v4, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
        v_lshl_add_u32 v4, v6, 1, v5
        v_add3_u32 v2, v4, v2, v3
        v_cvt_f32_u32_e32 v2, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end10:
        .size   k_ubyte_f32, .Lfunc_end10-k_ubyte_f32
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_ubyte_f32
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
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

        .set .Lk_ubyte_f32.num_vgpr, 7
        .set .Lk_ubyte_f32.num_agpr, 0
        .set .Lk_ubyte_f32.numbered_sgpr, 7
        .set .Lk_ubyte_f32.num_named_barrier, 0
        .set .Lk_ubyte_f32.private_seg_size, 0
        .set .Lk_ubyte_f32.uses_vcc, 1
        .set .Lk_ubyte_f32.uses_flat_scratch, 0
        .set .Lk_ubyte_f32.has_dyn_sized_stack, 0
        .set .Lk_ubyte_f32.has_recursion, 0
        .set .Lk_ubyte_f32.has_indirect_call, 0
        .protected      k_i8_f16_cast
        .globl  k_i8_f16_cast
        .p2align        8
        .type   k_i8_f16_cast,@function
k_i8_f16_cast:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[2:3], 2, v[0:1]
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[0:1], 1, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v2
        v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(0)
        v_lshrrev_b32_e32 v3, 8, v2
        v_lshrrev_b32_e32 v4, 16, v2
        v_lshrrev_b32_e32 v5, 24, v2
        v_cvt_f16_i16_sdwa v2, sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f16_i16_sdwa v6, sext(v3) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f16_i16_sdwa v3, sext(v4) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f16_i16_sdwa v4, sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_pack_b32_f16 v2, v2, v6
        v_pack_b32_f16 v3, v3, v4
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end11:
        .size   k_i8_f16_cast, .Lfunc_end11-k_i8_f16_cast
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_f16_cast
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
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

        .set .Lk_i8_f16_cast.num_vgpr, 7
        .set .Lk_i8_f16_cast.num_agpr, 0
        .set .Lk_i8_f16_cast.numbered_sgpr, 7
        .set .Lk_i8_f16_cast.num_named_barrier, 0
        .set .Lk_i8_f16_cast.private_seg_size, 0
        .set .Lk_i8_f16_cast.uses_vcc, 1
        .set .Lk_i8_f16_cast.uses_flat_scratch, 0
        .set .Lk_i8_f16_cast.has_dyn_sized_stack, 0
        .set .Lk_i8_f16_cast.has_recursion, 0
        .set .Lk_i8_f16_cast.has_indirect_call, 0
        .protected      k_i8_f16_magic
        .globl  k_i8_f16_magic
        .p2align        8
        .type   k_i8_f16_magic,@function
k_i8_f16_magic:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s6, 8, v0
        v_lshlrev_b64 v[2:3], 2, v[0:1]
        v_lshlrev_b32_e32 v0, 1, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v2
        v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
        s_mov_b32 s0, 0x64646464
        s_mov_b32 s1, 0x4030402
        v_add_co_u32 v0, vcc_lo, s2, v0
        global_load_dword v2, v[2:3], off
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_xor_b32_e32 v2, 0x80808080, v2
        v_perm_b32 v3, s0, v2, 0x4010400
        v_perm_b32 v4, 0x64646464, v2, s1
        v_pk_add_f16 v2, 0xe480, v3 op_sel_hi:[0,1]
        v_pk_add_f16 v3, 0xe480, v4 op_sel_hi:[0,1]
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end12:
        .size   k_i8_f16_magic, .Lfunc_end12-k_i8_f16_magic
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_i8_f16_magic
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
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
                .amdhsa_next_free_vgpr 5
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

        .set .Lk_i8_f16_magic.num_vgpr, 5
        .set .Lk_i8_f16_magic.num_agpr, 0
        .set .Lk_i8_f16_magic.numbered_sgpr, 7
        .set .Lk_i8_f16_magic.num_named_barrier, 0
        .set .Lk_i8_f16_magic.private_seg_size, 0
        .set .Lk_i8_f16_magic.uses_vcc, 1
        .set .Lk_i8_f16_magic.uses_flat_scratch, 0
        .set .Lk_i8_f16_magic.has_dyn_sized_stack, 0
        .set .Lk_i8_f16_magic.has_recursion, 0
        .set .Lk_i8_f16_magic.has_indirect_call, 0
        .protected      k_dec_swar
        .globl  k_dec_swar
        .p2align        8
        .type   k_dec_swar,@function
k_dec_swar:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[8:9], s[4:5], 0x10
        v_mov_b32_e32 v5, 0
        v_lshl_or_b32 v4, s6, 8, v0
        v_mov_b32_e32 v7, v5
        v_lshlrev_b64 v[0:1], 4, v[4:5]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_load_dwordx8 s[0:7], s[2:3], 0x0
        global_load_dwordx4 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_lshrrev_b32_e32 v6, 4, v0
        v_and_b32_e32 v0, 0xf0f0f0f, v0
        v_lshrrev_b32_e32 v8, 4, v1
        v_and_b32_e32 v1, 0xf0f0f0f, v1
        v_and_b32_e32 v6, 0xf0f0f0f, v6
        v_add_nc_u32_e32 v0, 0x78787878, v0
        v_and_b32_e32 v8, 0xf0f0f0f, v8
        v_add_nc_u32_e32 v1, 0x78787878, v1
        v_add_nc_u32_e32 v6, 0x78787878, v6
        v_xor_b32_e32 v0, 0x80808080, v0
        v_add_nc_u32_e32 v8, 0x78787878, v8
        v_xor_b32_e32 v1, 0x80808080, v1
        v_xor_b32_e32 v6, 0x80808080, v6
        s_waitcnt lgkmcnt(0)
        v_dot4c_i32_i8 v7, s0, v0
        v_and_b32_e32 v0, 0xf0f0f0f, v2
        v_lshrrev_b32_e32 v2, 4, v2
        v_dot4c_i32_i8 v7, s1, v6
        v_add_nc_u32_e32 v0, 0x78787878, v0
        v_and_b32_e32 v2, 0xf0f0f0f, v2
        v_xor_b32_e32 v6, 0x80808080, v8
        v_dot4c_i32_i8 v7, s2, v1
        v_and_b32_e32 v1, 0xf0f0f0f, v3
        v_lshrrev_b32_e32 v3, 4, v3
        v_xor_b32_e32 v0, 0x80808080, v0
        v_add_nc_u32_e32 v2, 0x78787878, v2
        v_dot4c_i32_i8 v7, s3, v6
        v_add_nc_u32_e32 v1, 0x78787878, v1
        v_and_b32_e32 v3, 0xf0f0f0f, v3
        v_xor_b32_e32 v2, 0x80808080, v2
        v_dot4c_i32_i8 v7, s4, v0
        v_xor_b32_e32 v0, 0x80808080, v1
        v_add_nc_u32_e32 v1, 0x78787878, v3
        v_dot4c_i32_i8 v7, s5, v2
        v_xor_b32_e32 v2, 0x80808080, v1
        v_dot4c_i32_i8 v7, s6, v0
        v_lshlrev_b64 v[0:1], 2, v[4:5]
        v_dot4c_i32_i8 v7, s7, v2
        v_add_co_u32 v0, vcc_lo, s8, v0
        v_add_co_ci_u32_e64 v1, null, s9, v1, vcc_lo
        global_store_dword v[0:1], v7, off
        s_endpgm
.Lfunc_end13:
        .size   k_dec_swar, .Lfunc_end13-k_dec_swar
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_dec_swar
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
                .amdhsa_next_free_sgpr 10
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

        .set .Lk_dec_swar.num_vgpr, 9
        .set .Lk_dec_swar.num_agpr, 0
        .set .Lk_dec_swar.numbered_sgpr, 10
        .set .Lk_dec_swar.num_named_barrier, 0
        .set .Lk_dec_swar.private_seg_size, 0
        .set .Lk_dec_swar.uses_vcc, 1
        .set .Lk_dec_swar.uses_flat_scratch, 0
        .set .Lk_dec_swar.has_dyn_sized_stack, 0
        .set .Lk_dec_swar.has_recursion, 0
        .set .Lk_dec_swar.has_indirect_call, 0
        .protected      k_dec_perm
        .globl  k_dec_perm
        .p2align        8
        .type   k_dec_perm,@function
k_dec_perm:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[8:9], s[4:5], 0x10
        v_mov_b32_e32 v5, 0
        v_lshl_or_b32 v4, s6, 8, v0
        s_mov_b32 s10, 0xa080604
        s_mov_b32 s11, 0xf6f8fafc
        v_mov_b32_e32 v6, v5
        v_lshlrev_b64 v[0:1], 4, v[4:5]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_load_dwordx8 s[0:7], s[2:3], 0x0
        global_load_dwordx4 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_lshrrev_b32_e32 v8, 3, v0
        v_and_b32_e32 v7, 0x7070707, v0
        v_lshrrev_b32_e32 v9, 4, v0
        v_lshrrev_b32_e32 v0, 7, v0
        v_lshrrev_b32_e32 v11, 3, v1
        v_and_b32_e32 v8, 0x1010101, v8
        v_perm_b32 v19, s10, 0x3020100, v7
        v_perm_b32 v7, s11, 0xfdfeff00, v7
        v_and_b32_e32 v0, 0x1010101, v0
        v_and_b32_e32 v9, 0x7070707, v9
        v_mul_lo_u32 v8, 0xff, v8
        v_and_b32_e32 v10, 0x7070707, v1
        v_lshrrev_b32_e32 v12, 4, v1
        v_lshrrev_b32_e32 v1, 7, v1
        v_and_b32_e32 v11, 0x1010101, v11
        v_mul_lo_u32 v0, 0xff, v0
        v_perm_b32 v22, s10, 0x3020100, v9
        v_perm_b32 v9, s11, 0xfdfeff00, v9
        v_bfi_b32 v7, v8, v7, v19
        v_lshrrev_b32_e32 v14, 3, v2
        v_and_b32_e32 v1, 0x1010101, v1
        v_mul_lo_u32 v8, 0xff, v11
        v_perm_b32 v20, s10, 0x3020100, v10
        v_perm_b32 v10, s11, 0xfdfeff00, v10
        v_and_b32_e32 v12, 0x7070707, v12
        v_bfi_b32 v0, v0, v9, v22
        s_waitcnt lgkmcnt(0)
        v_dot4c_i32_i8 v6, s0, v7
        v_and_b32_e32 v13, 0x7070707, v2
        v_lshrrev_b32_e32 v15, 4, v2
        v_lshrrev_b32_e32 v2, 7, v2
        v_and_b32_e32 v14, 0x1010101, v14
        v_mul_lo_u32 v1, 0xff, v1
        v_perm_b32 v7, s10, 0x3020100, v12
        v_perm_b32 v9, s11, 0xfdfeff00, v12
        v_bfi_b32 v8, v8, v10, v20
        v_dot4c_i32_i8 v6, s1, v0
        v_lshrrev_b32_e32 v17, 3, v3
        v_and_b32_e32 v2, 0x1010101, v2
        v_mul_lo_u32 v0, 0xff, v14
        v_perm_b32 v21, s10, 0x3020100, v13
        v_perm_b32 v13, s11, 0xfdfeff00, v13
        v_and_b32_e32 v15, 0x7070707, v15
        v_bfi_b32 v1, v1, v9, v7
        v_dot4c_i32_i8 v6, s2, v8
        v_and_b32_e32 v16, 0x7070707, v3
        v_lshrrev_b32_e32 v18, 4, v3
        v_lshrrev_b32_e32 v3, 7, v3
        v_and_b32_e32 v10, 0x1010101, v17
        v_mul_lo_u32 v2, 0xff, v2
        v_perm_b32 v7, s10, 0x3020100, v15
        v_perm_b32 v8, s11, 0xfdfeff00, v15
        v_bfi_b32 v0, v0, v13, v21
        v_dot4c_i32_i8 v6, s3, v1
        v_and_b32_e32 v3, 0x1010101, v3
        v_mul_lo_u32 v1, 0xff, v10
        v_perm_b32 v11, s10, 0x3020100, v16
        v_and_b32_e32 v9, 0x7070707, v18
        v_perm_b32 v10, s11, 0xfdfeff00, v16
        v_bfi_b32 v2, v2, v8, v7
        v_dot4c_i32_i8 v6, s4, v0
        v_mul_lo_u32 v0, 0xff, v3
        v_perm_b32 v3, s10, 0x3020100, v9
        v_perm_b32 v7, s11, 0xfdfeff00, v9
        v_bfi_b32 v1, v1, v10, v11
        v_dot4c_i32_i8 v6, s5, v2
        v_bfi_b32 v2, v0, v7, v3
        v_dot4c_i32_i8 v6, s6, v1
        v_lshlrev_b64 v[0:1], 2, v[4:5]
        v_dot4c_i32_i8 v6, s7, v2
        v_add_co_u32 v0, vcc_lo, s8, v0
        v_add_co_ci_u32_e64 v1, null, s9, v1, vcc_lo
        global_store_dword v[0:1], v6, off
        s_endpgm
.Lfunc_end14:
        .size   k_dec_perm, .Lfunc_end14-k_dec_perm
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_dec_perm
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
                .amdhsa_next_free_vgpr 23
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

        .set .Lk_dec_perm.num_vgpr, 23
        .set .Lk_dec_perm.num_agpr, 0
        .set .Lk_dec_perm.numbered_sgpr, 12
        .set .Lk_dec_perm.num_named_barrier, 0
        .set .Lk_dec_perm.private_seg_size, 0
        .set .Lk_dec_perm.uses_vcc, 1
        .set .Lk_dec_perm.uses_flat_scratch, 0
        .set .Lk_dec_perm.has_dyn_sized_stack, 0
        .set .Lk_dec_perm.has_recursion, 0
        .set .Lk_dec_perm.has_indirect_call, 0
        .protected      k_dec_bpold
        .globl  k_dec_bpold
        .p2align        8
        .type   k_dec_bpold,@function
k_dec_bpold:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[6:7], 0x0
        s_load_dwordx2 s[10:11], s[6:7], 0x10
        s_load_dwordx2 s[4:5], s[4:5], 0x4
        v_lshl_or_b32 v4, s8, 8, v0
        v_mov_b32_e32 v5, 0
        s_waitcnt lgkmcnt(0)
        s_lshr_b32 s4, s4, 16
        s_mul_i32 s4, s4, s5
        v_mul_lo_u32 v3, s4, v0
        v_mad_u32_u24 v1, v1, s5, v3
        v_add_lshl_u32 v7, v1, v2, 3
        v_lshlrev_b64 v[0:1], 4, v[4:5]
        v_add_nc_u32_e32 v13, 0x800, v7
        v_add_nc_u32_e32 v8, 0x1000, v7
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_mov_b32 s1, 0xa080604
        s_mov_b32 s0, 0x3020100
        v_mov_b32_e32 v10, s1
        global_load_dwordx4 v[0:3], v[0:1], off
        v_mov_b32_e32 v9, s0
        s_mov_b32 s1, 0xf6f8fafc
        s_mov_b32 s0, 0xfdfeff00
        v_add_nc_u32_e32 v6, 0x1800, v7
        ds_write_b64 v7, v[9:10]
        ds_write_b64 v7, v[9:10] offset:4096
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v14, 7, v0
        v_bfe_u32 v15, v0, 8, 3
        v_bfe_u32 v17, v0, 24, 3
        v_bfe_u32 v16, v0, 16, 3
        v_bfe_u32 v20, v0, 28, 3
        v_or_b32_e32 v11, v7, v14
        v_or_b32_e32 v12, v7, v15
        v_or_b32_e32 v18, v7, v17
        v_or_b32_e32 v14, v13, v14
        v_or_b32_e32 v15, v13, v15
        ds_read_u8 v11, v11
        ds_read_u8 v12, v12
        ds_read_u8 v18, v18
        v_or_b32_e32 v21, v8, v20
        ds_read_u8 v21, v21
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v11, v12, 8, v11
        v_or_b32_e32 v12, v7, v16
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v18, 24, v18
        ds_read_u8 v12, v12
        ds_write_b64 v7, v[9:10]
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v21, 24, v21
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v12, 16, v12
        v_or3_b32 v18, v11, v12, v18
        v_mov_b32_e32 v12, s1
        v_mov_b32_e32 v11, s0
        s_load_dwordx8 s[0:7], s[2:3], 0x0
        ds_write_b64 v7, v[11:12] offset:2048
        ds_read_u8 v14, v14
        ds_read_u8 v15, v15
        ds_write_b64 v7, v[11:12] offset:6144
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v14, v15, 8, v14
        v_or_b32_e32 v15, v13, v16
        v_or_b32_e32 v16, v13, v17
        v_bfe_u32 v17, v0, 12, 3
        ds_read_u8 v15, v15
        ds_read_u8 v16, v16
        ds_write_b64 v7, v[11:12] offset:2048
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v15, 16, v15
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v16, 24, v16
        v_or3_b32 v14, v14, v15, v16
        v_lshrrev_b32_e32 v15, 3, v0
        v_and_b32_e32 v15, 0x1010101, v15
        v_mul_lo_u32 v15, 0xff, v15
        v_bfi_b32 v14, v15, v14, v18
        v_bfe_u32 v15, v0, 4, 3
        v_or_b32_e32 v18, v8, v17
        v_or_b32_e32 v17, v6, v17
        v_or_b32_e32 v16, v8, v15
        ds_read_u8 v18, v18
        v_or_b32_e32 v15, v6, v15
        ds_read_u8 v17, v17
        ds_read_u8 v16, v16
        ds_read_u8 v15, v15
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v16, v18, 8, v16
        v_bfe_u32 v18, v0, 20, 3
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v15, v17, 8, v15
        v_lshrrev_b32_e32 v0, 7, v0
        v_or_b32_e32 v19, v8, v18
        v_or_b32_e32 v17, v6, v18
        v_or_b32_e32 v18, v6, v20
        v_and_b32_e32 v0, 0x1010101, v0
        v_bfe_u32 v20, v1, 24, 3
        ds_read_u8 v19, v19
        ds_read_u8 v17, v17
        ds_read_u8 v18, v18
        v_mul_lo_u32 v0, 0xff, v0
        ds_write_b64 v7, v[9:10] offset:4096
        ds_write_b64 v7, v[11:12] offset:6144
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v19, 16, v19
        s_waitcnt lgkmcnt(3)
        v_lshlrev_b32_e32 v17, 16, v17
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v18, 24, v18
        v_or3_b32 v16, v16, v19, v21
        v_or_b32_e32 v21, v7, v20
        v_or3_b32 v15, v15, v17, v18
        v_bfe_u32 v17, v1, 8, 3
        ds_read_u8 v21, v21
        v_bfi_b32 v15, v0, v15, v16
        v_and_b32_e32 v0, 7, v1
        v_or_b32_e32 v18, v7, v17
        v_or_b32_e32 v17, v13, v17
        v_or_b32_e32 v16, v7, v0
        ds_read_u8 v18, v18
        v_or_b32_e32 v0, v13, v0
        ds_read_u8 v17, v17
        ds_read_u8 v16, v16
        ds_read_u8 v0, v0
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v21, 24, v21
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v16, v18, 8, v16
        v_bfe_u32 v18, v1, 16, 3
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v0, v17, 8, v0
        v_or_b32_e32 v19, v7, v18
        v_or_b32_e32 v17, v13, v18
        v_or_b32_e32 v18, v13, v20
        ds_read_u8 v19, v19
        ds_read_u8 v17, v17
        ds_read_u8 v18, v18
        ds_write_b64 v7, v[9:10]
        ds_write_b64 v7, v[11:12] offset:2048
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v19, 16, v19
        s_waitcnt lgkmcnt(3)
        v_lshlrev_b32_e32 v17, 16, v17
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v18, 24, v18
        v_or3_b32 v16, v16, v19, v21
        v_bfe_u32 v21, v1, 28, 3
        v_or3_b32 v0, v0, v17, v18
        v_lshrrev_b32_e32 v17, 3, v1
        v_bfe_u32 v18, v1, 12, 3
        v_or_b32_e32 v22, v8, v21
        v_and_b32_e32 v17, 0x1010101, v17
        v_or_b32_e32 v19, v8, v18
        v_or_b32_e32 v18, v6, v18
        ds_read_u8 v22, v22
        v_mul_lo_u32 v17, 0xff, v17
        ds_read_u8 v19, v19
        ds_read_u8 v18, v18
        v_bfi_b32 v16, v17, v0, v16
        v_bfe_u32 v0, v1, 4, 3
        v_or_b32_e32 v17, v8, v0
        v_or_b32_e32 v0, v6, v0
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v22, 24, v22
        ds_read_u8 v17, v17
        ds_read_u8 v0, v0
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v17, v19, 8, v17
        v_bfe_u32 v19, v1, 20, 3
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v0, v18, 8, v0
        v_lshrrev_b32_e32 v1, 7, v1
        v_or_b32_e32 v20, v8, v19
        v_or_b32_e32 v18, v6, v19
        v_or_b32_e32 v19, v6, v21
        v_and_b32_e32 v1, 0x1010101, v1
        ds_read_u8 v20, v20
        ds_read_u8 v18, v18
        ds_read_u8 v19, v19
        v_mul_lo_u32 v1, 0xff, v1
        ds_write_b64 v7, v[9:10] offset:4096
        ds_write_b64 v7, v[11:12] offset:6144
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v20, 16, v20
        s_waitcnt lgkmcnt(3)
        v_lshlrev_b32_e32 v18, 16, v18
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v19, 24, v19
        v_or3_b32 v17, v17, v20, v22
        v_or3_b32 v0, v0, v18, v19
        v_bfe_u32 v18, v2, 24, 3
        v_bfi_b32 v1, v1, v0, v17
        v_mov_b32_e32 v0, v5
        v_or_b32_e32 v19, v7, v18
        v_dot4c_i32_i8 v0, s0, v14
        ds_read_u8 v19, v19
        v_dot4c_i32_i8 v0, s1, v15
        v_bfe_u32 v15, v2, 8, 3
        v_dot4c_i32_i8 v0, s2, v16
        v_or_b32_e32 v16, v7, v15
        v_or_b32_e32 v15, v13, v15
        v_dot4c_i32_i8 v0, s3, v1
        v_and_b32_e32 v1, 7, v2
        ds_read_u8 v16, v16
        ds_read_u8 v15, v15
        v_or_b32_e32 v14, v7, v1
        v_or_b32_e32 v1, v13, v1
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v19, 24, v19
        ds_read_u8 v14, v14
        ds_read_u8 v1, v1
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v14, v16, 8, v14
        v_bfe_u32 v16, v2, 16, 3
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v1, v15, 8, v1
        v_or_b32_e32 v17, v7, v16
        v_or_b32_e32 v15, v13, v16
        v_or_b32_e32 v16, v13, v18
        ds_read_u8 v17, v17
        ds_read_u8 v15, v15
        ds_read_u8 v16, v16
        ds_write_b64 v7, v[9:10]
        ds_write_b64 v7, v[11:12] offset:2048
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v17, 16, v17
        s_waitcnt lgkmcnt(3)
        v_lshlrev_b32_e32 v15, 16, v15
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v16, 24, v16
        v_or3_b32 v14, v14, v17, v19
        v_bfe_u32 v19, v2, 28, 3
        v_or3_b32 v1, v1, v15, v16
        v_lshrrev_b32_e32 v15, 3, v2
        v_bfe_u32 v16, v2, 12, 3
        v_or_b32_e32 v20, v8, v19
        v_and_b32_e32 v15, 0x1010101, v15
        v_or_b32_e32 v17, v8, v16
        v_or_b32_e32 v16, v6, v16
        ds_read_u8 v20, v20
        v_mul_lo_u32 v15, 0xff, v15
        ds_read_u8 v17, v17
        ds_read_u8 v16, v16
        v_bfi_b32 v1, v15, v1, v14
        v_bfe_u32 v14, v2, 4, 3
        v_dot4c_i32_i8 v0, s4, v1
        v_or_b32_e32 v15, v8, v14
        v_or_b32_e32 v14, v6, v14
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v20, 24, v20
        ds_read_u8 v15, v15
        ds_read_u8 v14, v14
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v15, v17, 8, v15
        v_bfe_u32 v17, v2, 20, 3
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v14, v16, 8, v14
        v_lshrrev_b32_e32 v2, 7, v2
        v_or_b32_e32 v18, v8, v17
        v_or_b32_e32 v16, v6, v17
        v_or_b32_e32 v17, v6, v19
        v_and_b32_e32 v2, 0x1010101, v2
        v_bfe_u32 v19, v3, 24, 3
        ds_read_u8 v18, v18
        ds_read_u8 v16, v16
        ds_read_u8 v17, v17
        v_mul_lo_u32 v2, 0xff, v2
        ds_write_b64 v7, v[9:10] offset:4096
        v_bfe_u32 v10, v3, 12, 3
        ds_write_b64 v7, v[11:12] offset:6144
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v18, 16, v18
        s_waitcnt lgkmcnt(3)
        v_lshlrev_b32_e32 v16, 16, v16
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v17, 24, v17
        v_or3_b32 v15, v15, v18, v20
        v_or_b32_e32 v20, v7, v19
        v_or3_b32 v14, v14, v16, v17
        v_bfe_u32 v16, v3, 8, 3
        ds_read_u8 v20, v20
        v_bfi_b32 v2, v2, v14, v15
        v_and_b32_e32 v14, 7, v3
        v_or_b32_e32 v17, v7, v16
        v_or_b32_e32 v16, v13, v16
        v_dot4c_i32_i8 v0, s5, v2
        v_or_b32_e32 v15, v7, v14
        ds_read_u8 v17, v17
        v_or_b32_e32 v14, v13, v14
        ds_read_u8 v16, v16
        v_lshlrev_b64 v[1:2], 2, v[4:5]
        ds_read_u8 v15, v15
        ds_read_u8 v14, v14
        v_add_co_u32 v1, vcc_lo, s10, v1
        v_add_co_ci_u32_e64 v2, null, s11, v2, vcc_lo
        s_waitcnt lgkmcnt(4)
        v_lshlrev_b32_e32 v20, 24, v20
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v15, v17, 8, v15
        v_bfe_u32 v17, v3, 16, 3
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v14, v16, 8, v14
        v_or_b32_e32 v16, v13, v17
        v_or_b32_e32 v13, v13, v19
        v_or_b32_e32 v18, v7, v17
        v_bfe_u32 v17, v3, 28, 3
        ds_read_u8 v16, v16
        ds_read_u8 v13, v13
        ds_read_u8 v18, v18
        s_waitcnt lgkmcnt(2)
        v_lshlrev_b32_e32 v16, 16, v16
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v13, 24, v13
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v18, 16, v18
        v_or3_b32 v13, v14, v16, v13
        v_lshrrev_b32_e32 v14, 3, v3
        v_or3_b32 v15, v15, v18, v20
        v_and_b32_e32 v14, 0x1010101, v14
        v_mul_lo_u32 v14, 0xff, v14
        v_bfi_b32 v13, v14, v13, v15
        v_bfe_u32 v14, v3, 4, 3
        v_or_b32_e32 v15, v8, v10
        v_dot4c_i32_i8 v0, s6, v13
        v_or_b32_e32 v9, v8, v14
        ds_read_u8 v15, v15
        v_or_b32_e32 v7, v6, v14
        ds_read_u8 v9, v9
        ds_read_u8 v7, v7
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v9, v15, 8, v9
        v_bfe_u32 v15, v3, 20, 3
        v_lshrrev_b32_e32 v3, 7, v3
        v_or_b32_e32 v16, v8, v15
        v_or_b32_e32 v8, v8, v17
        v_and_b32_e32 v3, 0x1010101, v3
        ds_read_u8 v16, v16
        ds_read_u8 v8, v8
        v_mul_lo_u32 v3, 0xff, v3
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v16, 16, v16
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v8, 24, v8
        v_or3_b32 v8, v9, v16, v8
        v_or_b32_e32 v9, v6, v10
        ds_read_u8 v9, v9
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v7, v9, 8, v7
        v_or_b32_e32 v9, v6, v15
        v_or_b32_e32 v6, v6, v17
        ds_read_u8 v9, v9
        ds_read_u8 v6, v6
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v9, 16, v9
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v6, 24, v6
        v_or3_b32 v6, v7, v9, v6
        v_bfi_b32 v3, v3, v6, v8
        v_dot4c_i32_i8 v0, s7, v3
        global_store_dword v[1:2], v0, off
        s_endpgm
.Lfunc_end15:
        .size   k_dec_bpold, .Lfunc_end15-k_dec_bpold
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_dec_bpold
                .amdhsa_group_segment_fixed_size 8192
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 8
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 1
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
                .amdhsa_system_vgpr_workitem_id 2
                .amdhsa_next_free_vgpr 23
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

        .set .Lk_dec_bpold.num_vgpr, 23
        .set .Lk_dec_bpold.num_agpr, 0
        .set .Lk_dec_bpold.numbered_sgpr, 12
        .set .Lk_dec_bpold.num_named_barrier, 0
        .set .Lk_dec_bpold.private_seg_size, 0
        .set .Lk_dec_bpold.uses_vcc, 1
        .set .Lk_dec_bpold.uses_flat_scratch, 0
        .set .Lk_dec_bpold.has_dyn_sized_stack, 0
        .set .Lk_dec_bpold.has_recursion, 0
        .set .Lk_dec_bpold.has_indirect_call, 0
        .protected      k_dec_lds
        .globl  k_dec_lds
        .p2align        8
        .type   k_dec_lds,@function
k_dec_lds:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_mov_b32 s0, exec_lo
        v_cmpx_gt_u32_e32 16, v0
        s_cbranch_execz .LBB16_2
        v_cmp_lt_u32_e32 vcc_lo, 4, v0
        v_cndmask_b32_e64 v1, 0, 1, vcc_lo
        v_cndmask_b32_e64 v2, 0, 0xfc, vcc_lo
        v_cmp_gt_u32_e32 vcc_lo, 8, v0
        v_lshl_add_u32 v1, v0, v1, v2
        v_cndmask_b32_e32 v1, 0, v1, vcc_lo
        ds_write_b8 v0, v1
.LBB16_2:
        s_or_b32 exec_lo, exec_lo, s0
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[8:9], s[4:5], 0x10
        v_lshl_or_b32 v4, s6, 8, v0
        v_mov_b32_e32 v5, 0
        s_barrier
        v_lshlrev_b64 v[0:1], 4, v[4:5]
        v_mov_b32_e32 v6, v5
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_load_dwordx8 s[0:7], s[2:3], 0x0
        global_load_dwordx4 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v7, 15, v0
        v_bfe_u32 v9, v0, 8, 4
        v_bfe_u32 v8, v0, 4, 4
        v_bfe_u32 v10, v0, 12, 4
        v_bfe_u32 v11, v0, 16, 4
        ds_read_u8 v7, v7
        ds_read_u8 v9, v9
        ds_read_u8 v8, v8
        ds_read_u8 v10, v10
        ds_read_u8 v11, v11
        v_and_b32_e32 v14, 15, v1
        v_bfe_u32 v16, v1, 8, 4
        v_bfe_u32 v12, v0, 20, 4
        v_bfe_u32 v13, v0, 24, 4
        v_lshrrev_b32_e32 v0, 28, v0
        ds_read_u8 v14, v14
        ds_read_u8 v16, v16
        ds_read_u8 v12, v12
        ds_read_u8 v13, v13
        ds_read_u8 v0, v0
        v_bfe_u32 v15, v1, 4, 4
        v_bfe_u32 v17, v1, 12, 4
        v_bfe_u32 v18, v1, 16, 4
        v_bfe_u32 v19, v1, 20, 4
        v_bfe_u32 v20, v1, 24, 4
        v_lshrrev_b32_e32 v1, 28, v1
        v_and_b32_e32 v21, 15, v2
        v_bfe_u32 v22, v2, 4, 4
        v_bfe_u32 v23, v2, 8, 4
        v_bfe_u32 v24, v2, 12, 4
        v_bfe_u32 v25, v2, 16, 4
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v7, v9, 8, v7
        ds_read_u8 v9, v15
        ds_read_u8 v15, v17
        ds_read_u8 v17, v18
        ds_read_u8 v18, v19
        ds_read_u8 v19, v20
        ds_read_u8 v1, v1
        v_bfe_u32 v26, v2, 20, 4
        v_bfe_u32 v27, v2, 24, 4
        v_lshrrev_b32_e32 v2, 28, v2
        v_lshl_or_b32 v8, v10, 8, v8
        v_lshl_or_b32 v7, v11, 16, v7
        ds_read_u8 v10, v21
        ds_read_u8 v11, v22
        ds_read_u8 v20, v23
        ds_read_u8 v21, v24
        ds_read_u8 v22, v25
        ds_read_u8 v23, v26
        ds_read_u8 v24, v27
        ds_read_u8 v2, v2
        v_and_b32_e32 v28, 15, v3
        v_bfe_u32 v30, v3, 8, 4
        v_bfe_u32 v29, v3, 4, 4
        v_lshl_or_b32 v14, v16, 8, v14
        v_lshl_or_b32 v8, v12, 16, v8
        v_lshl_or_b32 v7, v13, 24, v7
        v_bfe_u32 v31, v3, 12, 4
        v_bfe_u32 v32, v3, 16, 4
        v_bfe_u32 v33, v3, 20, 4
        ds_read_u8 v12, v28
        ds_read_u8 v13, v30
        ds_read_u8 v16, v29
        ds_read_u8 v25, v31
        ds_read_u8 v26, v32
        v_bfe_u32 v34, v3, 24, 4
        s_waitcnt lgkmcnt(17)
        v_lshl_or_b32 v9, v15, 8, v9
        s_waitcnt lgkmcnt(16)
        v_lshl_or_b32 v14, v17, 16, v14
        v_lshl_or_b32 v0, v0, 24, v8
        v_dot4c_i32_i8 v6, s0, v7
        v_lshrrev_b32_e32 v3, 28, v3
        ds_read_u8 v7, v33
        ds_read_u8 v8, v34
        s_waitcnt lgkmcnt(12)
        v_lshl_or_b32 v10, v20, 8, v10
        v_lshl_or_b32 v9, v18, 16, v9
        v_lshl_or_b32 v14, v19, 24, v14
        v_dot4c_i32_i8 v6, s1, v0
        ds_read_u8 v0, v3
        s_waitcnt lgkmcnt(12)
        v_lshl_or_b32 v3, v21, 8, v11
        s_waitcnt lgkmcnt(11)
        v_lshl_or_b32 v10, v22, 16, v10
        v_lshl_or_b32 v1, v1, 24, v9
        v_dot4c_i32_i8 v6, s2, v14
        s_waitcnt lgkmcnt(6)
        v_lshl_or_b32 v9, v13, 8, v12
        v_lshl_or_b32 v3, v23, 16, v3
        v_lshl_or_b32 v10, v24, 24, v10
        v_dot4c_i32_i8 v6, s3, v1
        s_waitcnt lgkmcnt(4)
        v_lshl_or_b32 v1, v25, 8, v16
        s_waitcnt lgkmcnt(3)
        v_lshl_or_b32 v9, v26, 16, v9
        v_lshl_or_b32 v2, v2, 24, v3
        v_dot4c_i32_i8 v6, s4, v10
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v1, v7, 16, v1
        s_waitcnt lgkmcnt(1)
        v_lshl_or_b32 v3, v8, 24, v9
        v_dot4c_i32_i8 v6, s5, v2
        s_waitcnt lgkmcnt(0)
        v_lshl_or_b32 v2, v0, 24, v1
        v_lshlrev_b64 v[0:1], 2, v[4:5]
        v_dot4c_i32_i8 v6, s6, v3
        v_add_co_u32 v0, vcc_lo, s8, v0
        v_dot4c_i32_i8 v6, s7, v2
        v_add_co_ci_u32_e64 v1, null, s9, v1, vcc_lo
        global_store_dword v[0:1], v6, off
        s_endpgm
.Lfunc_end16:
        .size   k_dec_lds, .Lfunc_end16-k_dec_lds
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_dec_lds
                .amdhsa_group_segment_fixed_size 16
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
                .amdhsa_next_free_vgpr 35
                .amdhsa_next_free_sgpr 10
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

        .set .Lk_dec_lds.num_vgpr, 35
        .set .Lk_dec_lds.num_agpr, 0
        .set .Lk_dec_lds.numbered_sgpr, 10
        .set .Lk_dec_lds.num_named_barrier, 0
        .set .Lk_dec_lds.private_seg_size, 0
        .set .Lk_dec_lds.uses_vcc, 1
        .set .Lk_dec_lds.uses_flat_scratch, 0
        .set .Lk_dec_lds.has_dyn_sized_stack, 0
        .set .Lk_dec_lds.has_recursion, 0
        .set .Lk_dec_lds.has_indirect_call, 0
        .protected      k_bp_old_rt_wg1024
        .globl  k_bp_old_rt_wg1024
        .p2align        8
        .type   k_bp_old_rt_wg1024,@function
k_bp_old_rt_wg1024:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[6:7], 0x0
        v_mov_b32_e32 v4, 0
        v_lshl_add_u32 v3, s8, 8, v0
        s_load_dwordx2 s[8:9], s[6:7], 0x10
        v_lshlrev_b64 v[3:4], 2, v[3:4]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v5, vcc_lo, s0, v3
        v_add_co_ci_u32_e64 v6, null, s1, v4, vcc_lo
        v_add_co_u32 v7, vcc_lo, s2, v3
        v_add_co_ci_u32_e64 v8, null, s3, v4, vcc_lo
        global_load_dword v5, v[5:6], off
        global_load_dword v6, v[7:8], off
        s_load_dwordx2 s[0:1], s[4:5], 0x4
        s_load_dword s2, s[6:7], 0x18
        s_waitcnt lgkmcnt(0)
        s_lshr_b32 s0, s0, 16
        s_lshr_b32 s3, s2, 12
        s_mul_i32 s0, s0, s1
        v_mul_lo_u32 v0, s0, v0
        s_lshr_b32 s0, s2, 8
        v_mad_u32_u24 v0, v1, s1, v0
        s_lshr_b32 s1, s2, 4
        v_add_lshl_u32 v0, v0, v2, 3
        v_and_or_b32 v1, s2, 7, v0
        v_and_or_b32 v2, s1, 7, v0
        v_and_or_b32 v7, s0, 7, v0
        v_and_or_b32 v8, s3, 7, v0
        s_waitcnt vmcnt(0)
        ds_write_b64 v0, v[5:6]
        ds_read_u8 v0, v1
        ds_read_u8 v1, v2
        ds_read_u8 v2, v7
        ds_read_u8 v5, v8
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v0, v1, 8, v0
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v1, 16, v2
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v2, 24, v5
        v_or3_b32 v2, v0, v1, v2
        v_add_co_u32 v0, vcc_lo, s8, v3
        v_add_co_ci_u32_e64 v1, null, s9, v4, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end17:
        .size   k_bp_old_rt_wg1024, .Lfunc_end17-k_bp_old_rt_wg1024
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_old_rt_wg1024
                .amdhsa_group_segment_fixed_size 8192
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 8
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 1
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
                .amdhsa_system_vgpr_workitem_id 2
                .amdhsa_next_free_vgpr 9
                .amdhsa_next_free_sgpr 10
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

        .set .Lk_bp_old_rt_wg1024.num_vgpr, 9
        .set .Lk_bp_old_rt_wg1024.num_agpr, 0
        .set .Lk_bp_old_rt_wg1024.numbered_sgpr, 10
        .set .Lk_bp_old_rt_wg1024.num_named_barrier, 0
        .set .Lk_bp_old_rt_wg1024.private_seg_size, 0
        .set .Lk_bp_old_rt_wg1024.uses_vcc, 1
        .set .Lk_bp_old_rt_wg1024.uses_flat_scratch, 0
        .set .Lk_bp_old_rt_wg1024.has_dyn_sized_stack, 0
        .set .Lk_bp_old_rt_wg1024.has_recursion, 0
        .set .Lk_bp_old_rt_wg1024.has_indirect_call, 0
        .protected      k_bp_old_rt_wg64
        .globl  k_bp_old_rt_wg64
        .p2align        8
        .type   k_bp_old_rt_wg64,@function
k_bp_old_rt_wg64:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_load_dwordx4 s[0:3], s[6:7], 0x0
        v_mov_b32_e32 v4, 0
        v_lshl_or_b32 v3, s8, 8, v0
        s_load_dwordx2 s[8:9], s[6:7], 0x10
        v_lshlrev_b64 v[3:4], 2, v[3:4]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v5, vcc_lo, s0, v3
        v_add_co_ci_u32_e64 v6, null, s1, v4, vcc_lo
        v_add_co_u32 v7, vcc_lo, s2, v3
        v_add_co_ci_u32_e64 v8, null, s3, v4, vcc_lo
        global_load_dword v5, v[5:6], off
        global_load_dword v6, v[7:8], off
        s_load_dwordx2 s[0:1], s[4:5], 0x4
        s_load_dword s2, s[6:7], 0x18
        s_waitcnt lgkmcnt(0)
        v_mul_u32_u24_e32 v1, s1, v1
        s_lshr_b32 s0, s0, 16
        s_lshr_b32 s3, s2, 12
        s_mul_i32 s0, s0, s1
        s_lshr_b32 s1, s2, 4
        v_mad_u32_u24 v0, s0, v0, v1
        s_lshr_b32 s0, s2, 8
        v_add_lshl_u32 v0, v0, v2, 3
        v_and_or_b32 v1, s2, 7, v0
        v_and_or_b32 v2, s1, 7, v0
        v_and_or_b32 v7, s0, 7, v0
        v_and_or_b32 v8, s3, 7, v0
        s_waitcnt vmcnt(0)
        ds_write_b64 v0, v[5:6]
        ds_read_u8 v0, v1
        ds_read_u8 v1, v2
        ds_read_u8 v2, v7
        ds_read_u8 v5, v8
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v0, v1, 8, v0
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v1, 16, v2
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v2, 24, v5
        v_or3_b32 v2, v0, v1, v2
        v_add_co_u32 v0, vcc_lo, s8, v3
        v_add_co_ci_u32_e64 v1, null, s9, v4, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end18:
        .size   k_bp_old_rt_wg64, .Lfunc_end18-k_bp_old_rt_wg64
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_old_rt_wg64
                .amdhsa_group_segment_fixed_size 512
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 8
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 1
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
                .amdhsa_system_vgpr_workitem_id 2
                .amdhsa_next_free_vgpr 9
                .amdhsa_next_free_sgpr 10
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

        .set .Lk_bp_old_rt_wg64.num_vgpr, 9
        .set .Lk_bp_old_rt_wg64.num_agpr, 0
        .set .Lk_bp_old_rt_wg64.numbered_sgpr, 10
        .set .Lk_bp_old_rt_wg64.num_named_barrier, 0
        .set .Lk_bp_old_rt_wg64.private_seg_size, 0
        .set .Lk_bp_old_rt_wg64.uses_vcc, 1
        .set .Lk_bp_old_rt_wg64.uses_flat_scratch, 0
        .set .Lk_bp_old_rt_wg64.has_dyn_sized_stack, 0
        .set .Lk_bp_old_rt_wg64.has_recursion, 0
        .set .Lk_bp_old_rt_wg64.has_indirect_call, 0
        .protected      k_bp_old_rt_tile40k
        .globl  k_bp_old_rt_tile40k
        .p2align        8
        .type   k_bp_old_rt_tile40k,@function
k_bp_old_rt_tile40k:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[12:15], s[6:7], 0x0
        s_load_dwordx2 s[2:3], s[6:7], 0x10
        s_mov_b32 s9, 0
        s_and_saveexec_b32 s1, s9
        s_cbranch_execz .LBB19_4
        v_lshlrev_b32_e32 v5, 2, v0
        v_mov_b32_e32 v6, 0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v3, s0, s12, v5
        v_add_co_ci_u32_e64 v4, null, s13, 0, s0
        .p2align        6
.LBB19_2:
        global_load_dword v7, v[3:4], off
        v_add_nc_u32_e32 v6, -4, v6
        v_add_co_u32 v3, vcc_lo, 0x400, v3
        v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
        v_cmp_eq_u32_e64 s0, 0, v6
        s_or_b32 s9, s0, s9
        s_waitcnt vmcnt(0)
        ds_write_b32 v5, v7
        v_add_nc_u32_e32 v5, 0x400, v5
        s_andn2_b32 exec_lo, exec_lo, s9
        s_cbranch_execnz .LBB19_2
        s_or_b32 exec_lo, exec_lo, s9
.LBB19_4:
        s_or_b32 exec_lo, exec_lo, s1
        v_lshlrev_b32_e32 v5, 2, v0
        v_or_b32_e32 v6, 0xfffff800, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v3, s0, s12, v5
        v_add_co_ci_u32_e64 v4, null, s13, 0, s0
        s_mov_b32 s0, 0
        v_add_co_u32 v3, vcc_lo, 0x1000, v3
        v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB19_5:
        v_add_co_u32 v7, vcc_lo, 0xfffff000, v3
        v_add_co_ci_u32_e64 v8, null, -1, v4, vcc_lo
        v_add_co_u32 v9, vcc_lo, 0xfffff800, v3
        v_add_co_ci_u32_e64 v10, null, -1, v4, vcc_lo
        v_add_co_u32 v11, vcc_lo, 0x800, v3
        v_add_co_ci_u32_e64 v12, null, 0, v4, vcc_lo
        s_clause 0x7
        global_load_dword v13, v[3:4], off offset:-2048
        global_load_dword v14, v[3:4], off offset:-1024
        global_load_dword v15, v[3:4], off
        global_load_dword v16, v[3:4], off offset:1024
        global_load_dword v7, v[7:8], off
        global_load_dword v8, v[9:10], off offset:-1024
        global_load_dword v9, v[11:12], off
        global_load_dword v10, v[11:12], off offset:1024
        v_add_nc_u32_e32 v6, 0x800, v6
        v_add_co_u32 v3, vcc_lo, 0x2000, v3
        v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
        v_cmp_lt_u32_e32 vcc_lo, 0x1fff, v6
        s_waitcnt vmcnt(6)
        ds_write2st64_b32 v5, v13, v14 offset0:8 offset1:12
        s_waitcnt vmcnt(4)
        ds_write2st64_b32 v5, v15, v16 offset0:16 offset1:20
        s_waitcnt vmcnt(2)
        ds_write2st64_b32 v5, v7, v8 offset1:4
        s_waitcnt vmcnt(0)
        ds_write2st64_b32 v5, v9, v10 offset0:24 offset1:28
        v_add_nc_u32_e32 v5, 0x2000, v5
        s_or_b32 s0, vcc_lo, s0
        s_andn2_b32 exec_lo, exec_lo, s0
        s_cbranch_execnz .LBB19_5
        s_or_b32 exec_lo, exec_lo, s0
        v_lshl_or_b32 v3, s8, 8, v0
        v_mov_b32_e32 v4, 0
        s_barrier
        s_load_dwordx2 s[0:1], s[4:5], 0x4
        v_mov_b32_e32 v7, 0xccd
        v_mov_b32_e32 v8, 2
        v_lshlrev_b64 v[3:4], 2, v[3:4]
        s_load_dword s4, s[6:7], 0x18
        v_add_co_u32 v5, vcc_lo, s14, v3
        v_add_co_ci_u32_e64 v6, null, s15, v4, vcc_lo
        global_load_dword v6, v[5:6], off
        v_mul_lo_u16 v5, v0, 37
        s_waitcnt lgkmcnt(0)
        s_lshr_b32 s0, s0, 16
        v_mul_u32_u24_sdwa v7, v5, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
        s_mul_i32 s0, s0, s1
        s_lshr_b32 s5, s4, 12
        v_mul_lo_u32 v0, s0, v0
        s_lshr_b32 s0, s4, 8
        v_lshrrev_b32_e32 v7, 25, v7
        v_mul_lo_u16 v7, 0x2800, v7
        v_mad_u32_u24 v0, v1, s1, v0
        s_lshr_b32 s1, s4, 4
        v_sub_nc_u16 v5, v5, v7
        v_add_lshl_u32 v0, v0, v2, 3
        v_lshlrev_b32_sdwa v5, v8, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
        v_add_nc_u32_e32 v1, 0xa000, v0
        ds_read_b32 v5, v5
        v_and_or_b32 v2, s4, 7, v1
        v_and_or_b32 v7, s1, 7, v1
        v_and_or_b32 v8, s0, 7, v1
        v_and_or_b32 v1, s5, 7, v1
        s_waitcnt vmcnt(0) lgkmcnt(0)
        ds_write_b64 v0, v[5:6] offset:40960
        ds_read_u8 v0, v2
        ds_read_u8 v2, v7
        ds_read_u8 v5, v8
        ds_read_u8 v1, v1
        s_waitcnt lgkmcnt(2)
        v_lshl_or_b32 v0, v2, 8, v0
        s_waitcnt lgkmcnt(1)
        v_lshlrev_b32_e32 v2, 16, v5
        s_waitcnt lgkmcnt(0)
        v_lshlrev_b32_e32 v1, 24, v1
        v_or3_b32 v2, v0, v2, v1
        v_add_co_u32 v0, vcc_lo, s2, v3
        v_add_co_ci_u32_e64 v1, null, s3, v4, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end19:
        .size   k_bp_old_rt_tile40k, .Lfunc_end19-k_bp_old_rt_tile40k
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_old_rt_tile40k
                .amdhsa_group_segment_fixed_size 43008
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 8
                .amdhsa_user_sgpr_private_segment_buffer 1
                .amdhsa_user_sgpr_dispatch_ptr 1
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
                .amdhsa_system_vgpr_workitem_id 2
                .amdhsa_next_free_vgpr 145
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

        .set .Lk_bp_old_rt_tile40k.num_vgpr, 17
        .set .Lk_bp_old_rt_tile40k.num_agpr, 0
        .set .Lk_bp_old_rt_tile40k.numbered_sgpr, 16
        .set .Lk_bp_old_rt_tile40k.num_named_barrier, 0
        .set .Lk_bp_old_rt_tile40k.private_seg_size, 0
        .set .Lk_bp_old_rt_tile40k.uses_vcc, 1
        .set .Lk_bp_old_rt_tile40k.uses_flat_scratch, 0
        .set .Lk_bp_old_rt_tile40k.has_dyn_sized_stack, 0
        .set .Lk_bp_old_rt_tile40k.has_recursion, 0
        .set .Lk_bp_old_rt_tile40k.has_indirect_call, 0
        .protected      k_bp_new_rt_tile40k
        .globl  k_bp_new_rt_tile40k
        .p2align        8
        .type   k_bp_new_rt_tile40k,@function
k_bp_new_rt_tile40k:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[8:11], s[4:5], 0x0
        s_load_dwordx2 s[2:3], s[4:5], 0x10
        s_mov_b32 s7, 0
        s_and_saveexec_b32 s1, s7
        s_cbranch_execz .LBB20_4
        v_lshlrev_b32_e32 v3, 2, v0
        v_mov_b32_e32 v4, 0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, s0, s8, v3
        v_add_co_ci_u32_e64 v2, null, s9, 0, s0
        .p2align        6
.LBB20_2:
        global_load_dword v5, v[1:2], off
        v_add_nc_u32_e32 v4, -4, v4
        v_add_co_u32 v1, vcc_lo, 0x400, v1
        v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
        v_cmp_eq_u32_e64 s0, 0, v4
        s_or_b32 s7, s0, s7
        s_waitcnt vmcnt(0)
        ds_write_b32 v3, v5
        v_add_nc_u32_e32 v3, 0x400, v3
        s_andn2_b32 exec_lo, exec_lo, s7
        s_cbranch_execnz .LBB20_2
        s_or_b32 exec_lo, exec_lo, s7
.LBB20_4:
        s_or_b32 exec_lo, exec_lo, s1
        v_lshlrev_b32_e32 v3, 2, v0
        v_or_b32_e32 v4, 0xfffff800, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, s0, s8, v3
        v_add_co_ci_u32_e64 v2, null, s9, 0, s0
        s_mov_b32 s0, 0
        v_add_co_u32 v1, vcc_lo, 0x1000, v1
        v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
.LBB20_5:
        v_add_co_u32 v5, vcc_lo, 0xfffff000, v1
        v_add_co_ci_u32_e64 v6, null, -1, v2, vcc_lo
        v_add_co_u32 v7, vcc_lo, 0xfffff800, v1
        v_add_co_ci_u32_e64 v8, null, -1, v2, vcc_lo
        v_add_co_u32 v9, vcc_lo, 0x800, v1
        v_add_co_ci_u32_e64 v10, null, 0, v2, vcc_lo
        s_clause 0x7
        global_load_dword v11, v[1:2], off offset:-2048
        global_load_dword v12, v[1:2], off offset:-1024
        global_load_dword v13, v[1:2], off
        global_load_dword v14, v[1:2], off offset:1024
        global_load_dword v5, v[5:6], off
        global_load_dword v6, v[7:8], off offset:-1024
        global_load_dword v7, v[9:10], off
        global_load_dword v8, v[9:10], off offset:1024
        v_add_nc_u32_e32 v4, 0x800, v4
        v_add_co_u32 v1, vcc_lo, 0x2000, v1
        v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
        v_cmp_lt_u32_e32 vcc_lo, 0x1fff, v4
        s_waitcnt vmcnt(6)
        ds_write2st64_b32 v3, v11, v12 offset0:8 offset1:12
        s_waitcnt vmcnt(4)
        ds_write2st64_b32 v3, v13, v14 offset0:16 offset1:20
        s_waitcnt vmcnt(2)
        ds_write2st64_b32 v3, v5, v6 offset1:4
        s_waitcnt vmcnt(0)
        ds_write2st64_b32 v3, v7, v8 offset0:24 offset1:28
        v_add_nc_u32_e32 v3, 0x2000, v3
        s_or_b32 s0, vcc_lo, s0
        s_andn2_b32 exec_lo, exec_lo, s0
        s_cbranch_execnz .LBB20_5
        s_or_b32 exec_lo, exec_lo, s0
        v_lshl_or_b32 v1, s6, 8, v0
        v_mov_b32_e32 v2, 0
        s_barrier
        v_mul_lo_u16 v0, v0, 37
        s_load_dword s0, s[4:5], 0x18
        v_mov_b32_e32 v5, 2
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v3, vcc_lo, s10, v1
        v_add_co_ci_u32_e64 v4, null, s11, v2, vcc_lo
        global_load_dword v3, v[3:4], off
        v_mov_b32_e32 v4, 0xccd
        v_mul_u32_u24_sdwa v4, v0, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
        v_lshrrev_b32_e32 v4, 25, v4
        v_mul_lo_u16 v4, 0x2800, v4
        v_sub_nc_u16 v0, v0, v4
        s_waitcnt lgkmcnt(0)
        v_perm_b32 v4, 0, s0, 0x4010400
        v_lshlrev_b32_sdwa v0, v5, v0 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
        v_lshlrev_b32_e32 v5, 4, v4
        ds_read_b32 v0, v0
        v_or_b32_e32 v4, v5, v4
        v_and_b32_e32 v4, 0x7070707, v4
        s_waitcnt vmcnt(0) lgkmcnt(0)
        v_perm_b32 v3, v3, v0, v4
        v_add_co_u32 v0, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v1, null, s3, v2, vcc_lo
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end20:
        .size   k_bp_new_rt_tile40k, .Lfunc_end20-k_bp_new_rt_tile40k
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bp_new_rt_tile40k
                .amdhsa_group_segment_fixed_size 40960
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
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
                .amdhsa_next_free_vgpr 145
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

        .set .Lk_bp_new_rt_tile40k.num_vgpr, 15
        .set .Lk_bp_new_rt_tile40k.num_agpr, 0
        .set .Lk_bp_new_rt_tile40k.numbered_sgpr, 12
        .set .Lk_bp_new_rt_tile40k.num_named_barrier, 0
        .set .Lk_bp_new_rt_tile40k.private_seg_size, 0
        .set .Lk_bp_new_rt_tile40k.uses_vcc, 1
        .set .Lk_bp_new_rt_tile40k.uses_flat_scratch, 0
        .set .Lk_bp_new_rt_tile40k.has_dyn_sized_stack, 0
        .set .Lk_bp_new_rt_tile40k.has_recursion, 0
        .set .Lk_bp_new_rt_tile40k.has_indirect_call, 0
        .protected      k_dec_perm3
        .globl  k_dec_perm3
        .p2align        8
        .type   k_dec_perm3,@function
k_dec_perm3:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[8:9], s[4:5], 0x10
        v_mov_b32_e32 v5, 0
        v_lshl_or_b32 v4, s6, 8, v0
        s_mov_b32 s10, 0xa080604
        s_mov_b32 s11, 0xf6f8fafc
        s_mov_b32 s12, 0x4040404
        v_mov_b32_e32 v6, v5
        v_lshlrev_b64 v[0:1], 4, v[4:5]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_load_dwordx8 s[0:7], s[2:3], 0x0
        global_load_dwordx4 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v7, 0x7070707, v0
        v_lshrrev_b32_e32 v8, 1, v0
        v_lshrrev_b32_e32 v9, 4, v0
        v_lshrrev_b32_e32 v0, 5, v0
        v_and_b32_e32 v10, 0x7070707, v1
        v_perm_b32 v19, s10, 0x3020100, v7
        v_perm_b32 v7, s11, 0xfdfeff00, v7
        v_and_or_b32 v8, v8, s12, 0x3020100
        v_and_b32_e32 v9, 0x7070707, v9
        v_lshrrev_b32_e32 v11, 1, v1
        v_lshrrev_b32_e32 v12, 4, v1
        v_and_or_b32 v0, v0, s12, 0x3020100
        v_perm_b32 v7, v7, v19, v8
        v_perm_b32 v21, s10, 0x3020100, v9
        v_perm_b32 v9, s11, 0xfdfeff00, v9
        v_lshrrev_b32_e32 v1, 5, v1
        v_perm_b32 v20, s10, 0x3020100, v10
        v_perm_b32 v10, s11, 0xfdfeff00, v10
        v_and_or_b32 v11, v11, s12, 0x3020100
        v_and_b32_e32 v8, 0x7070707, v12
        v_perm_b32 v0, v9, v21, v0
        s_waitcnt lgkmcnt(0)
        v_dot4c_i32_i8 v6, s0, v7
        v_and_b32_e32 v13, 0x7070707, v2
        v_lshrrev_b32_e32 v14, 1, v2
        v_lshrrev_b32_e32 v15, 4, v2
        v_and_or_b32 v1, v1, s12, 0x3020100
        v_perm_b32 v9, v10, v20, v11
        v_perm_b32 v10, s10, 0x3020100, v8
        v_perm_b32 v8, s11, 0xfdfeff00, v8
        v_dot4c_i32_i8 v6, s1, v0
        v_lshrrev_b32_e32 v2, 5, v2
        v_perm_b32 v12, s10, 0x3020100, v13
        v_perm_b32 v7, s11, 0xfdfeff00, v13
        v_and_or_b32 v0, v14, s12, 0x3020100
        v_and_b32_e32 v11, 0x7070707, v15
        v_perm_b32 v1, v8, v10, v1
        v_dot4c_i32_i8 v6, s2, v9
        v_and_b32_e32 v16, 0x7070707, v3
        v_lshrrev_b32_e32 v17, 1, v3
        v_lshrrev_b32_e32 v18, 4, v3
        v_and_or_b32 v2, v2, s12, 0x3020100
        v_perm_b32 v0, v7, v12, v0
        v_perm_b32 v7, s10, 0x3020100, v11
        v_perm_b32 v9, s11, 0xfdfeff00, v11
        v_dot4c_i32_i8 v6, s3, v1
        v_lshrrev_b32_e32 v3, 5, v3
        v_perm_b32 v8, s10, 0x3020100, v16
        v_perm_b32 v1, s11, 0xfdfeff00, v16
        v_and_or_b32 v10, v17, s12, 0x3020100
        v_and_b32_e32 v11, 0x7070707, v18
        v_perm_b32 v2, v9, v7, v2
        v_dot4c_i32_i8 v6, s4, v0
        v_and_or_b32 v0, v3, s12, 0x3020100
        v_perm_b32 v1, v1, v8, v10
        v_perm_b32 v3, s10, 0x3020100, v11
        v_perm_b32 v7, s11, 0xfdfeff00, v11
        v_dot4c_i32_i8 v6, s5, v2
        v_perm_b32 v2, v7, v3, v0
        v_dot4c_i32_i8 v6, s6, v1
        v_lshlrev_b64 v[0:1], 2, v[4:5]
        v_dot4c_i32_i8 v6, s7, v2
        v_add_co_u32 v0, vcc_lo, s8, v0
        v_add_co_ci_u32_e64 v1, null, s9, v1, vcc_lo
        global_store_dword v[0:1], v6, off
        s_endpgm
.Lfunc_end21:
        .size   k_dec_perm3, .Lfunc_end21-k_dec_perm3
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_dec_perm3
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
                .amdhsa_next_free_vgpr 22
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

        .set .Lk_dec_perm3.num_vgpr, 22
        .set .Lk_dec_perm3.num_agpr, 0
        .set .Lk_dec_perm3.numbered_sgpr, 13
        .set .Lk_dec_perm3.num_named_barrier, 0
        .set .Lk_dec_perm3.private_seg_size, 0
        .set .Lk_dec_perm3.uses_vcc, 1
        .set .Lk_dec_perm3.uses_flat_scratch, 0
        .set .Lk_dec_perm3.has_dyn_sized_stack, 0
        .set .Lk_dec_perm3.has_recursion, 0
        .set .Lk_dec_perm3.has_indirect_call, 0
        .protected      k_dec_mux4
        .globl  k_dec_mux4
        .p2align        8
        .type   k_dec_mux4,@function
k_dec_mux4:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[8:9], s[4:5], 0x10
        v_mov_b32_e32 v5, 0
        v_lshl_or_b32 v4, s6, 8, v0
        s_mov_b32 s10, 0xa080604
        s_mov_b32 s11, 0xf6f8fafc
        v_mov_b32_e32 v6, v5
        v_lshlrev_b64 v[0:1], 4, v[4:5]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_load_dwordx8 s[0:7], s[2:3], 0x0
        global_load_dwordx4 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_lshrrev_b32_e32 v8, 3, v0
        v_and_b32_e32 v7, 0x7070707, v0
        v_lshrrev_b32_e32 v9, 4, v0
        v_lshrrev_b32_e32 v0, 7, v0
        v_lshrrev_b32_e32 v11, 3, v1
        v_and_b32_e32 v8, 0x1010101, v8
        v_perm_b32 v19, s10, 0x3020100, v7
        v_perm_b32 v7, s11, 0xfdfeff00, v7
        v_and_b32_e32 v0, 0x1010101, v0
        v_and_b32_e32 v9, 0x7070707, v9
        v_mul_lo_u32 v8, 0xff, v8
        v_and_b32_e32 v10, 0x7070707, v1
        v_lshrrev_b32_e32 v12, 4, v1
        v_lshrrev_b32_e32 v1, 7, v1
        v_and_b32_e32 v11, 0x1010101, v11
        v_mul_lo_u32 v0, 0xff, v0
        v_perm_b32 v22, s10, 0x3020100, v9
        v_perm_b32 v9, s11, 0xfdfeff00, v9
        v_bfi_b32 v7, v8, v7, v19
        v_lshrrev_b32_e32 v14, 3, v2
        v_and_b32_e32 v1, 0x1010101, v1
        v_mul_lo_u32 v8, 0xff, v11
        v_perm_b32 v20, s10, 0x3020100, v10
        v_perm_b32 v10, s11, 0xfdfeff00, v10
        v_and_b32_e32 v12, 0x7070707, v12
        v_bfi_b32 v0, v0, v9, v22
        s_waitcnt lgkmcnt(0)
        v_dot4c_i32_i8 v6, s0, v7
        v_and_b32_e32 v13, 0x7070707, v2
        v_lshrrev_b32_e32 v15, 4, v2
        v_lshrrev_b32_e32 v2, 7, v2
        v_and_b32_e32 v14, 0x1010101, v14
        v_mul_lo_u32 v1, 0xff, v1
        v_perm_b32 v7, s10, 0x3020100, v12
        v_perm_b32 v9, s11, 0xfdfeff00, v12
        v_bfi_b32 v8, v8, v10, v20
        v_dot4c_i32_i8 v6, s1, v0
        v_lshrrev_b32_e32 v17, 3, v3
        v_and_b32_e32 v2, 0x1010101, v2
        v_mul_lo_u32 v0, 0xff, v14
        v_perm_b32 v21, s10, 0x3020100, v13
        v_perm_b32 v13, s11, 0xfdfeff00, v13
        v_and_b32_e32 v15, 0x7070707, v15
        v_bfi_b32 v1, v1, v9, v7
        v_dot4c_i32_i8 v6, s2, v8
        v_and_b32_e32 v16, 0x7070707, v3
        v_lshrrev_b32_e32 v18, 4, v3
        v_lshrrev_b32_e32 v3, 7, v3
        v_and_b32_e32 v10, 0x1010101, v17
        v_mul_lo_u32 v2, 0xff, v2
        v_perm_b32 v7, s10, 0x3020100, v15
        v_perm_b32 v8, s11, 0xfdfeff00, v15
        v_bfi_b32 v0, v0, v13, v21
        v_dot4c_i32_i8 v6, s3, v1
        v_and_b32_e32 v3, 0x1010101, v3
        v_mul_lo_u32 v1, 0xff, v10
        v_perm_b32 v11, s10, 0x3020100, v16
        v_and_b32_e32 v9, 0x7070707, v18
        v_perm_b32 v10, s11, 0xfdfeff00, v16
        v_bfi_b32 v2, v2, v8, v7
        v_dot4c_i32_i8 v6, s4, v0
        v_mul_lo_u32 v0, 0xff, v3
        v_perm_b32 v3, s10, 0x3020100, v9
        v_perm_b32 v7, s11, 0xfdfeff00, v9
        v_bfi_b32 v1, v1, v10, v11
        v_dot4c_i32_i8 v6, s5, v2
        v_bfi_b32 v2, v0, v7, v3
        v_dot4c_i32_i8 v6, s6, v1
        v_lshlrev_b64 v[0:1], 2, v[4:5]
        v_dot4c_i32_i8 v6, s7, v2
        v_add_co_u32 v0, vcc_lo, s8, v0
        v_add_co_ci_u32_e64 v1, null, s9, v1, vcc_lo
        global_store_dword v[0:1], v6, off
        s_endpgm
.Lfunc_end22:
        .size   k_dec_mux4, .Lfunc_end22-k_dec_mux4
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_dec_mux4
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
                .amdhsa_next_free_vgpr 23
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

        .set .Lk_dec_mux4.num_vgpr, 23
        .set .Lk_dec_mux4.num_agpr, 0
        .set .Lk_dec_mux4.numbered_sgpr, 12
        .set .Lk_dec_mux4.num_named_barrier, 0
        .set .Lk_dec_mux4.private_seg_size, 0
        .set .Lk_dec_mux4.uses_vcc, 1
        .set .Lk_dec_mux4.uses_flat_scratch, 0
        .set .Lk_dec_mux4.has_dyn_sized_stack, 0
        .set .Lk_dec_mux4.has_recursion, 0
        .set .Lk_dec_mux4.has_indirect_call, 0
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

        .ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 8f497e0992fb7513f7f78a6f6b6f1056c375e961)"
        .section        ".note.GNU-stack","",@progbits
        .addrsig
        .addrsig_sym __hip_cuid_dffbb6fdaa5f662d
        .amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_bp_old_const
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_bp_old_const.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 2048
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_bp_old_rt
.private_segment_fixed_size: 0
.sgpr_count:     12
.sgpr_spill_count: 0
.symbol:         k_bp_old_rt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_bp_new_const
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_bp_new_const.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_bp_new_rt
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_bp_new_rt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           s.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 2048
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_bp_old_vsel
.private_segment_fixed_size: 0
.sgpr_count:     22
.sgpr_spill_count: 0
.symbol:         k_bp_old_vsel.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     10
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           s.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_bp_new_vsel
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bp_new_vsel.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_amdgcn_perm
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_amdgcn_perm.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_shiftor_ilv
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_shiftor_ilv.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_andor_mix
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_andor_mix.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_bswap
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_bswap.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_ubyte_f32
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_ubyte_f32.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_i8_f16_cast
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_f16_cast.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_i8_f16_magic
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k_i8_f16_magic.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           A.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_dec_swar
.private_segment_fixed_size: 0
.sgpr_count:     12
.sgpr_spill_count: 0
.symbol:         k_dec_swar.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           A.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_dec_perm
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k_dec_perm.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     23
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           A.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 8192
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_dec_bpold
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k_dec_bpold.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     23
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           A.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 16
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_dec_lds
.private_segment_fixed_size: 0
.sgpr_count:     12
.sgpr_spill_count: 0
.symbol:         k_dec_lds.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     35
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 8192
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 1024
.name:           k_bp_old_rt_wg1024
.private_segment_fixed_size: 0
.sgpr_count:     12
.sgpr_spill_count: 0
.symbol:         k_bp_old_rt_wg1024.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 512
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 64
.name:           k_bp_old_rt_wg64
.private_segment_fixed_size: 0
.sgpr_count:     12
.sgpr_spill_count: 0
.symbol:         k_bp_old_rt_wg64.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 43008
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_bp_old_rt_tile40k
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bp_old_rt_tile40k.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     17
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           a.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 40960
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_bp_new_rt_tile40k
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k_bp_new_rt_tile40k.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     15
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           A.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_dec_perm3
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         k_dec_perm3.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     22
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           A.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k_dec_mux4
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k_dec_mux4.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     23
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata