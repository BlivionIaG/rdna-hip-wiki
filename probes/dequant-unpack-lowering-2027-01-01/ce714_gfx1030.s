        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      a1_nib_cvt
        .globl  a1_nib_cvt
        .p2align        8
        .type   a1_nib_cvt,@function
a1_nib_cvt:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        global_load_dword v3, v[1:2], off
        v_ashrrev_i32_e32 v1, 4, v0
        v_lshlrev_b32_e32 v0, 3, v0
        v_ashrrev_i32_e32 v2, 31, v1
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v7, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v8, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v9, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_and_b32_e32 v0, 15, v3
        v_bfe_u32 v1, v3, 4, 4
        v_bfe_u32 v2, v3, 8, 4
        v_bfe_u32 v4, v3, 12, 4
        v_bfe_u32 v5, v3, 16, 4
        v_bfe_u32 v6, v3, 20, 4
        v_bfe_u32 v10, v3, 24, 4
        v_lshrrev_b32_e32 v3, 28, v3
        v_add_nc_u32_e32 v0, -8, v0
        v_add_nc_u32_e32 v1, -8, v1
        v_add_nc_u32_e32 v2, -8, v2
        v_add_nc_u32_e32 v4, -8, v4
        v_add_nc_u32_e32 v5, -8, v5
        v_add_nc_u32_e32 v6, -8, v6
        v_add_nc_u32_e32 v10, -8, v10
        v_add_nc_u32_e32 v3, -8, v3
        v_cvt_f32_i32_e32 v0, v0
        v_cvt_f32_i32_e32 v1, v1
        v_cvt_f32_i32_e32 v2, v2
        v_cvt_f32_i32_e32 v4, v4
        v_cvt_f32_i32_e32 v5, v5
        v_cvt_f32_i32_e32 v6, v6
        v_cvt_f32_i32_e32 v10, v10
        v_cvt_f32_i32_e32 v11, v3
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v0, v7, v0
        v_mul_f32_e32 v1, v7, v1
        v_mul_f32_e32 v2, v7, v2
        v_mul_f32_e32 v3, v7, v4
        v_mul_f32_e32 v4, v7, v5
        v_mul_f32_e32 v5, v7, v6
        v_mul_f32_e32 v6, v7, v10
        v_mul_f32_e32 v7, v7, v11
        global_store_dwordx4 v[8:9], v[0:3], off
        global_store_dwordx4 v[8:9], v[4:7], off offset:16
        s_endpgm
.Lfunc_end0:
        .size   a1_nib_cvt, .Lfunc_end0-a1_nib_cvt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a1_nib_cvt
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
                .amdhsa_next_free_vgpr 12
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

        .set .La1_nib_cvt.num_vgpr, 12
        .set .La1_nib_cvt.num_agpr, 0
        .set .La1_nib_cvt.numbered_sgpr, 7
        .set .La1_nib_cvt.num_named_barrier, 0
        .set .La1_nib_cvt.private_seg_size, 0
        .set .La1_nib_cvt.uses_vcc, 1
        .set .La1_nib_cvt.uses_flat_scratch, 0
        .set .La1_nib_cvt.has_dyn_sized_stack, 0
        .set .La1_nib_cvt.has_recursion, 0
        .set .La1_nib_cvt.has_indirect_call, 0
        .protected      a2_nib_magic
        .globl  a2_nib_magic
        .p2align        8
        .type   a2_nib_magic,@function
a2_nib_magic:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 4, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        v_ashrrev_i32_e32 v4, 31, v3
        v_lshlrev_b32_e32 v0, 3, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        global_load_dword v5, v[1:2], off
        v_lshlrev_b64 v[1:2], 2, v[3:4]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v7, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v8, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v9, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_lshrrev_b32_e32 v1, 4, v5
        v_lshrrev_b32_e32 v2, 8, v5
        v_lshrrev_b32_e32 v3, 12, v5
        v_and_or_b32 v0, v5, 15, 0x4b000000
        v_lshrrev_b32_e32 v4, 16, v5
        v_lshrrev_b32_e32 v6, 20, v5
        v_lshrrev_b32_e32 v10, 24, v5
        v_lshrrev_b32_e32 v5, 28, v5
        v_and_or_b32 v1, v1, 15, 0x4b000000
        v_and_or_b32 v2, v2, 15, 0x4b000000
        v_and_or_b32 v3, v3, 15, 0x4b000000
        v_and_or_b32 v4, v4, 15, 0x4b000000
        v_and_or_b32 v6, v6, 15, 0x4b000000
        v_and_or_b32 v10, v10, 15, 0x4b000000
        v_or_b32_e32 v5, 0x4b000000, v5
        v_add_f32_e32 v0, 0xcb000008, v0
        v_add_f32_e32 v1, 0xcb000008, v1
        v_add_f32_e32 v2, 0xcb000008, v2
        v_add_f32_e32 v3, 0xcb000008, v3
        v_add_f32_e32 v4, 0xcb000008, v4
        v_add_f32_e32 v6, 0xcb000008, v6
        v_add_f32_e32 v10, 0xcb000008, v10
        v_add_f32_e32 v11, 0xcb000008, v5
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v0, v7, v0
        v_mul_f32_e32 v1, v7, v1
        v_mul_f32_e32 v2, v7, v2
        v_mul_f32_e32 v3, v7, v3
        v_mul_f32_e32 v4, v7, v4
        v_mul_f32_e32 v5, v7, v6
        v_mul_f32_e32 v6, v7, v10
        v_mul_f32_e32 v7, v7, v11
        global_store_dwordx4 v[8:9], v[0:3], off
        global_store_dwordx4 v[8:9], v[4:7], off offset:16
        s_endpgm
.Lfunc_end1:
        .size   a2_nib_magic, .Lfunc_end1-a2_nib_magic
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a2_nib_magic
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
                .amdhsa_next_free_vgpr 12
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

        .set .La2_nib_magic.num_vgpr, 12
        .set .La2_nib_magic.num_agpr, 0
        .set .La2_nib_magic.numbered_sgpr, 7
        .set .La2_nib_magic.num_named_barrier, 0
        .set .La2_nib_magic.private_seg_size, 0
        .set .La2_nib_magic.uses_vcc, 1
        .set .La2_nib_magic.uses_flat_scratch, 0
        .set .La2_nib_magic.has_dyn_sized_stack, 0
        .set .La2_nib_magic.has_recursion, 0
        .set .La2_nib_magic.has_indirect_call, 0
        .protected      a3_byte_cvt
        .globl  a3_byte_cvt
        .p2align        8
        .type   a3_byte_cvt,@function
a3_byte_cvt:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v2, 4, v0
        v_lshlrev_b64 v[4:5], 2, v[0:1]
        v_ashrrev_i32_e32 v3, 31, v2
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v4, vcc_lo, s0, v4
        v_add_co_ci_u32_e64 v5, null, s1, v5, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[4:5], off
        global_load_dword v6, v[1:2], off
        v_mov_b32_e32 v2, 0xffffff80
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt vmcnt(1)
        v_add_nc_u32_sdwa v4, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:DWORD
        v_add_nc_u32_sdwa v5, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
        v_add_nc_u32_sdwa v7, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:DWORD
        v_add_nc_u32_sdwa v2, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:DWORD
        v_cvt_f32_i32_e32 v3, v4
        v_cvt_f32_i32_e32 v8, v5
        v_cvt_f32_i32_e32 v7, v7
        v_cvt_f32_i32_e32 v9, v2
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v0, v6, v3
        v_mul_f32_e32 v1, v6, v8
        v_mul_f32_e32 v2, v6, v7
        v_mul_f32_e32 v3, v6, v9
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end2:
        .size   a3_byte_cvt, .Lfunc_end2-a3_byte_cvt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a3_byte_cvt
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
                .amdhsa_next_free_vgpr 10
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

        .set .La3_byte_cvt.num_vgpr, 10
        .set .La3_byte_cvt.num_agpr, 0
        .set .La3_byte_cvt.numbered_sgpr, 7
        .set .La3_byte_cvt.num_named_barrier, 0
        .set .La3_byte_cvt.private_seg_size, 0
        .set .La3_byte_cvt.uses_vcc, 1
        .set .La3_byte_cvt.uses_flat_scratch, 0
        .set .La3_byte_cvt.has_dyn_sized_stack, 0
        .set .La3_byte_cvt.has_recursion, 0
        .set .La3_byte_cvt.has_indirect_call, 0
        .protected      a4_sbyte_cvt
        .globl  a4_sbyte_cvt
        .p2align        8
        .type   a4_sbyte_cvt,@function
a4_sbyte_cvt:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v2, 4, v0
        v_lshlrev_b64 v[4:5], 2, v[0:1]
        v_ashrrev_i32_e32 v3, 31, v2
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v4, vcc_lo, s0, v4
        v_add_co_ci_u32_e64 v5, null, s1, v5, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[4:5], off
        global_load_dword v6, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_cvt_f32_i32_sdwa v2, sext(v3) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f32_i32_sdwa v7, sext(v3) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1
        v_cvt_f32_i32_sdwa v8, sext(v3) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2
        v_cvt_f32_i32_sdwa v3, sext(v3) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v0, v6, v2
        v_mul_f32_e32 v1, v6, v7
        v_mul_f32_e32 v2, v6, v8
        v_mul_f32_e32 v3, v6, v3
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end3:
        .size   a4_sbyte_cvt, .Lfunc_end3-a4_sbyte_cvt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a4_sbyte_cvt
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

        .set .La4_sbyte_cvt.num_vgpr, 9
        .set .La4_sbyte_cvt.num_agpr, 0
        .set .La4_sbyte_cvt.numbered_sgpr, 7
        .set .La4_sbyte_cvt.num_named_barrier, 0
        .set .La4_sbyte_cvt.private_seg_size, 0
        .set .La4_sbyte_cvt.uses_vcc, 1
        .set .La4_sbyte_cvt.uses_flat_scratch, 0
        .set .La4_sbyte_cvt.has_dyn_sized_stack, 0
        .set .La4_sbyte_cvt.has_recursion, 0
        .set .La4_sbyte_cvt.has_indirect_call, 0
        .protected      b1_nib_h2_cvt
        .globl  b1_nib_h2_cvt
        .p2align        8
        .type   b1_nib_h2_cvt,@function
b1_nib_h2_cvt:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        global_load_dword v3, v[1:2], off
        v_ashrrev_i32_e32 v1, 4, v0
        v_lshlrev_b32_e32 v0, 2, v0
        v_ashrrev_i32_e32 v2, 31, v1
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v6, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt vmcnt(1)
        v_and_b32_e32 v2, 15, v3
        v_bfe_u32 v4, v3, 4, 4
        v_bfe_u32 v5, v3, 8, 4
        v_bfe_u32 v7, v3, 12, 4
        v_bfe_u32 v8, v3, 16, 4
        v_bfe_u32 v9, v3, 20, 4
        v_bfe_u32 v10, v3, 24, 4
        v_lshrrev_b32_e32 v3, 28, v3
        v_add_nc_u32_e32 v2, -8, v2
        v_add_nc_u32_e32 v4, -8, v4
        v_add_nc_u32_e32 v5, -8, v5
        v_add_nc_u32_e32 v7, -8, v7
        v_add_nc_u32_e32 v8, -8, v8
        v_add_nc_u32_e32 v9, -8, v9
        v_add_nc_u32_e32 v10, -8, v10
        v_add_nc_u32_e32 v3, -8, v3
        v_cvt_f32_i32_e32 v2, v2
        v_cvt_f32_i32_e32 v4, v4
        v_cvt_f32_i32_e32 v5, v5
        v_cvt_f32_i32_e32 v7, v7
        v_cvt_f32_i32_e32 v8, v8
        v_cvt_f32_i32_e32 v9, v9
        v_cvt_f32_i32_e32 v10, v10
        v_cvt_f32_i32_e32 v3, v3
        v_cvt_f16_f32_e32 v2, v2
        v_cvt_f16_f32_e32 v4, v4
        v_cvt_f16_f32_e32 v5, v5
        v_cvt_f16_f32_e32 v7, v7
        v_cvt_f16_f32_e32 v8, v8
        v_cvt_f16_f32_e32 v9, v9
        v_cvt_f16_f32_e32 v10, v10
        v_cvt_f16_f32_e32 v3, v3
        v_pack_b32_f16 v2, v2, v4
        v_pack_b32_f16 v7, v5, v7
        v_pack_b32_f16 v8, v8, v9
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_pack_b32_f16 v3, v10, v3
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v0, v6, v2
        v_pk_mul_f16 v1, v6, v7
        v_pk_mul_f16 v2, v6, v8
        v_pk_mul_f16 v3, v6, v3
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end4:
        .size   b1_nib_h2_cvt, .Lfunc_end4-b1_nib_h2_cvt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b1_nib_h2_cvt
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
                .amdhsa_next_free_vgpr 11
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

        .set .Lb1_nib_h2_cvt.num_vgpr, 11
        .set .Lb1_nib_h2_cvt.num_agpr, 0
        .set .Lb1_nib_h2_cvt.numbered_sgpr, 7
        .set .Lb1_nib_h2_cvt.num_named_barrier, 0
        .set .Lb1_nib_h2_cvt.private_seg_size, 0
        .set .Lb1_nib_h2_cvt.uses_vcc, 1
        .set .Lb1_nib_h2_cvt.uses_flat_scratch, 0
        .set .Lb1_nib_h2_cvt.has_dyn_sized_stack, 0
        .set .Lb1_nib_h2_cvt.has_recursion, 0
        .set .Lb1_nib_h2_cvt.has_indirect_call, 0
        .protected      b2_nib_h2_magic
        .globl  b2_nib_h2_magic
        .p2align        8
        .type   b2_nib_h2_magic,@function
b2_nib_h2_magic:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 4, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        v_ashrrev_i32_e32 v4, 31, v3
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        s_mov_b32 s0, 0xf000f
        global_load_dword v5, v[1:2], off
        v_lshlrev_b64 v[1:2], 2, v[3:4]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt vmcnt(1)
        v_lshrrev_b32_e32 v2, 4, v5
        v_lshrrev_b32_e32 v4, 8, v5
        v_lshrrev_b32_e32 v6, 12, v5
        v_and_or_b32 v5, v5, s0, 0x64006400
        v_and_or_b32 v2, v2, s0, 0x64006400
        v_and_or_b32 v4, v4, s0, 0x64006400
        v_and_or_b32 v6, v6, s0, 0x64006400
        v_pk_add_f16 v7, 0xe408, v5 op_sel_hi:[0,1]
        v_pk_add_f16 v2, 0xe408, v2 op_sel_hi:[0,1]
        v_pk_add_f16 v8, 0xe408, v4 op_sel_hi:[0,1]
        v_pk_add_f16 v6, 0xe408, v6 op_sel_hi:[0,1]
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v0, v3, v7
        v_pk_mul_f16 v1, v3, v2
        v_pk_mul_f16 v2, v3, v8
        v_pk_mul_f16 v3, v3, v6
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end5:
        .size   b2_nib_h2_magic, .Lfunc_end5-b2_nib_h2_magic
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b2_nib_h2_magic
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

        .set .Lb2_nib_h2_magic.num_vgpr, 9
        .set .Lb2_nib_h2_magic.num_agpr, 0
        .set .Lb2_nib_h2_magic.numbered_sgpr, 7
        .set .Lb2_nib_h2_magic.num_named_barrier, 0
        .set .Lb2_nib_h2_magic.private_seg_size, 0
        .set .Lb2_nib_h2_magic.uses_vcc, 1
        .set .Lb2_nib_h2_magic.uses_flat_scratch, 0
        .set .Lb2_nib_h2_magic.has_dyn_sized_stack, 0
        .set .Lb2_nib_h2_magic.has_recursion, 0
        .set .Lb2_nib_h2_magic.has_indirect_call, 0
        .protected      b3_nib_h2_magic_fma
        .globl  b3_nib_h2_magic_fma
        .p2align        8
        .type   b3_nib_h2_magic_fma,@function
b3_nib_h2_magic_fma:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v2, 4, v0
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 31, v2
        v_lshlrev_b64 v[4:5], 2, v[0:1]
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v3, vcc_lo, s0, v4
        v_add_co_ci_u32_e64 v4, null, s1, v5, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[3:4], off
        global_load_dword v6, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        s_mov_b32 s0, 0xf000f
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt vmcnt(1)
        v_lshrrev_b32_e32 v2, 4, v3
        v_lshrrev_b32_e32 v4, 8, v3
        v_lshrrev_b32_e32 v5, 12, v3
        v_and_or_b32 v3, v3, s0, 0x64006400
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v7, 0xe408, v6 op_sel_hi:[0,1]
        v_and_or_b32 v2, v2, s0, 0x64006400
        v_and_or_b32 v8, v4, s0, 0x64006400
        v_and_or_b32 v9, v5, s0, 0x64006400
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        v_pk_fma_f16 v0, v3, v6, v7
        v_pk_fma_f16 v1, v2, v6, v7
        v_pk_fma_f16 v2, v8, v6, v7
        v_pk_fma_f16 v3, v9, v6, v7
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end6:
        .size   b3_nib_h2_magic_fma, .Lfunc_end6-b3_nib_h2_magic_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b3_nib_h2_magic_fma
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
                .amdhsa_next_free_vgpr 10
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

        .set .Lb3_nib_h2_magic_fma.num_vgpr, 10
        .set .Lb3_nib_h2_magic_fma.num_agpr, 0
        .set .Lb3_nib_h2_magic_fma.numbered_sgpr, 7
        .set .Lb3_nib_h2_magic_fma.num_named_barrier, 0
        .set .Lb3_nib_h2_magic_fma.private_seg_size, 0
        .set .Lb3_nib_h2_magic_fma.uses_vcc, 1
        .set .Lb3_nib_h2_magic_fma.uses_flat_scratch, 0
        .set .Lb3_nib_h2_magic_fma.has_dyn_sized_stack, 0
        .set .Lb3_nib_h2_magic_fma.has_recursion, 0
        .set .Lb3_nib_h2_magic_fma.has_indirect_call, 0
        .protected      b4_nib_h2_lop
        .globl  b4_nib_h2_lop
        .p2align        8
        .type   b4_nib_h2_lop,@function
b4_nib_h2_lop:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 4, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        v_ashrrev_i32_e32 v4, 31, v3
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        s_mov_b32 s0, 0xf000f
        s_mov_b32 s1, 0xf000f0
        global_load_dword v5, v[1:2], off
        v_lshlrev_b64 v[1:2], 2, v[3:4]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        s_movk_i32 s2, 0x2c00
        global_load_dword v3, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt vmcnt(1)
        v_lshrrev_b32_e32 v2, 8, v5
        v_and_or_b32 v4, v5, s0, 0x64006400
        v_and_or_b32 v5, v5, s1, 0x64006400
        v_and_or_b32 v6, v2, s0, 0x64006400
        v_and_or_b32 v2, v2, s1, 0x64006400
        v_pk_add_f16 v7, 0xe408, v4 op_sel_hi:[0,1]
        v_pk_fma_f16 v8, v5, s2, 0xd480 op_sel_hi:[1,0,0]
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_pk_add_f16 v6, 0xe408, v6 op_sel_hi:[0,1]
        v_pk_fma_f16 v9, v2, s2, 0xd480 op_sel_hi:[1,0,0]
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v0, v3, v7
        v_pk_mul_f16 v1, v3, v8
        v_pk_mul_f16 v2, v3, v6
        v_pk_mul_f16 v3, v3, v9
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end7:
        .size   b4_nib_h2_lop, .Lfunc_end7-b4_nib_h2_lop
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b4_nib_h2_lop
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
                .amdhsa_next_free_vgpr 10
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

        .set .Lb4_nib_h2_lop.num_vgpr, 10
        .set .Lb4_nib_h2_lop.num_agpr, 0
        .set .Lb4_nib_h2_lop.numbered_sgpr, 7
        .set .Lb4_nib_h2_lop.num_named_barrier, 0
        .set .Lb4_nib_h2_lop.private_seg_size, 0
        .set .Lb4_nib_h2_lop.uses_vcc, 1
        .set .Lb4_nib_h2_lop.uses_flat_scratch, 0
        .set .Lb4_nib_h2_lop.has_dyn_sized_stack, 0
        .set .Lb4_nib_h2_lop.has_recursion, 0
        .set .Lb4_nib_h2_lop.has_indirect_call, 0
        .protected      a5_ubyte_fma
        .globl  a5_ubyte_fma
        .p2align        8
        .type   a5_ubyte_fma,@function
a5_ubyte_fma:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v2, 4, v0
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 31, v2
        v_lshlrev_b64 v[4:5], 2, v[0:1]
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v3, vcc_lo, s0, v4
        v_add_co_ci_u32_e64 v4, null, s1, v5, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[3:4], off
        global_load_dword v6, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_cvt_f32_ubyte0_e32 v2, v3
        v_cvt_f32_ubyte1_e32 v7, v3
        v_cvt_f32_ubyte2_e32 v8, v3
        v_cvt_f32_ubyte3_e32 v9, v3
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v3, 0xc3000000, v6
        v_fma_f32 v0, v2, v6, v3
        v_fma_f32 v1, v7, v6, v3
        v_fma_f32 v2, v8, v6, v3
        v_fmac_f32_e32 v3, v9, v6
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end8:
        .size   a5_ubyte_fma, .Lfunc_end8-a5_ubyte_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a5_ubyte_fma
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
                .amdhsa_next_free_vgpr 10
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

        .set .La5_ubyte_fma.num_vgpr, 10
        .set .La5_ubyte_fma.num_agpr, 0
        .set .La5_ubyte_fma.numbered_sgpr, 7
        .set .La5_ubyte_fma.num_named_barrier, 0
        .set .La5_ubyte_fma.private_seg_size, 0
        .set .La5_ubyte_fma.uses_vcc, 1
        .set .La5_ubyte_fma.uses_flat_scratch, 0
        .set .La5_ubyte_fma.has_dyn_sized_stack, 0
        .set .La5_ubyte_fma.has_recursion, 0
        .set .La5_ubyte_fma.has_indirect_call, 0
        .protected      a6_nib_magic_fma
        .globl  a6_nib_magic_fma
        .p2align        8
        .type   a6_nib_magic_fma,@function
a6_nib_magic_fma:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v2, 4, v0
        v_lshlrev_b64 v[4:5], 2, v[0:1]
        v_ashrrev_i32_e32 v3, 31, v2
        v_lshlrev_b32_e32 v0, 3, v0
        v_lshlrev_b64 v[1:2], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v4, vcc_lo, s0, v4
        v_add_co_ci_u32_e64 v5, null, s1, v5, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[4:5], off
        global_load_dword v10, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v8, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v9, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_lshrrev_b32_e32 v1, 4, v3
        v_lshrrev_b32_e32 v2, 8, v3
        v_lshrrev_b32_e32 v4, 12, v3
        v_lshrrev_b32_e32 v5, 16, v3
        v_lshrrev_b32_e32 v6, 20, v3
        v_lshrrev_b32_e32 v7, 24, v3
        v_lshrrev_b32_e32 v11, 28, v3
        v_and_or_b32 v0, v3, 15, 0x4b000000
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v3, 0xcb000008, v10
        v_and_or_b32 v1, v1, 15, 0x4b000000
        v_and_or_b32 v2, v2, 15, 0x4b000000
        v_and_or_b32 v12, v4, 15, 0x4b000000
        v_and_or_b32 v13, v5, 15, 0x4b000000
        v_and_or_b32 v14, v6, 15, 0x4b000000
        v_and_or_b32 v15, v7, 15, 0x4b000000
        v_or_b32_e32 v11, 0x4b000000, v11
        v_fma_f32 v4, v0, v10, v3
        v_fma_f32 v5, v1, v10, v3
        v_fma_f32 v6, v2, v10, v3
        v_fma_f32 v7, v12, v10, v3
        v_fma_f32 v0, v13, v10, v3
        v_fma_f32 v1, v14, v10, v3
        v_fma_f32 v2, v15, v10, v3
        v_fmac_f32_e32 v3, v11, v10
        global_store_dwordx4 v[8:9], v[4:7], off
        global_store_dwordx4 v[8:9], v[0:3], off offset:16
        s_endpgm
.Lfunc_end9:
        .size   a6_nib_magic_fma, .Lfunc_end9-a6_nib_magic_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a6_nib_magic_fma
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
                .amdhsa_next_free_vgpr 16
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

        .set .La6_nib_magic_fma.num_vgpr, 16
        .set .La6_nib_magic_fma.num_agpr, 0
        .set .La6_nib_magic_fma.numbered_sgpr, 7
        .set .La6_nib_magic_fma.num_named_barrier, 0
        .set .La6_nib_magic_fma.private_seg_size, 0
        .set .La6_nib_magic_fma.uses_vcc, 1
        .set .La6_nib_magic_fma.uses_flat_scratch, 0
        .set .La6_nib_magic_fma.has_dyn_sized_stack, 0
        .set .La6_nib_magic_fma.has_recursion, 0
        .set .La6_nib_magic_fma.has_indirect_call, 0
        .protected      a7_nib_cvt_fma
        .globl  a7_nib_cvt_fma
        .p2align        8
        .type   a7_nib_cvt_fma,@function
a7_nib_cvt_fma:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v2, 4, v0
        v_lshlrev_b64 v[4:5], 2, v[0:1]
        v_ashrrev_i32_e32 v3, 31, v2
        v_lshlrev_b32_e32 v0, 3, v0
        v_lshlrev_b64 v[1:2], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v4, vcc_lo, s0, v4
        v_add_co_ci_u32_e64 v5, null, s1, v5, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[4:5], off
        global_load_dword v10, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v8, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v9, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_and_b32_e32 v0, 15, v3
        v_bfe_u32 v1, v3, 4, 4
        v_bfe_u32 v2, v3, 8, 4
        v_bfe_u32 v4, v3, 12, 4
        v_bfe_u32 v5, v3, 16, 4
        v_bfe_u32 v6, v3, 20, 4
        v_bfe_u32 v7, v3, 24, 4
        v_lshrrev_b32_e32 v11, 28, v3
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v3, 0xc1000000, v10
        v_cvt_f32_ubyte0_e32 v0, v0
        v_cvt_f32_ubyte0_e32 v1, v1
        v_cvt_f32_ubyte0_e32 v2, v2
        v_cvt_f32_ubyte0_e32 v12, v4
        v_cvt_f32_ubyte0_e32 v13, v5
        v_cvt_f32_ubyte0_e32 v14, v6
        v_cvt_f32_ubyte0_e32 v15, v7
        v_cvt_f32_ubyte0_e32 v11, v11
        v_fma_f32 v4, v0, v10, v3
        v_fma_f32 v5, v1, v10, v3
        v_fma_f32 v6, v2, v10, v3
        v_fma_f32 v7, v12, v10, v3
        v_fma_f32 v0, v13, v10, v3
        v_fma_f32 v1, v14, v10, v3
        v_fma_f32 v2, v15, v10, v3
        v_fmac_f32_e32 v3, v11, v10
        global_store_dwordx4 v[8:9], v[4:7], off
        global_store_dwordx4 v[8:9], v[0:3], off offset:16
        s_endpgm
.Lfunc_end10:
        .size   a7_nib_cvt_fma, .Lfunc_end10-a7_nib_cvt_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel a7_nib_cvt_fma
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
                .amdhsa_next_free_vgpr 16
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

        .set .La7_nib_cvt_fma.num_vgpr, 16
        .set .La7_nib_cvt_fma.num_agpr, 0
        .set .La7_nib_cvt_fma.numbered_sgpr, 7
        .set .La7_nib_cvt_fma.num_named_barrier, 0
        .set .La7_nib_cvt_fma.private_seg_size, 0
        .set .La7_nib_cvt_fma.uses_vcc, 1
        .set .La7_nib_cvt_fma.uses_flat_scratch, 0
        .set .La7_nib_cvt_fma.has_dyn_sized_stack, 0
        .set .La7_nib_cvt_fma.has_recursion, 0
        .set .La7_nib_cvt_fma.has_indirect_call, 0
        .protected      b5_nib_h2_cvtu16
        .globl  b5_nib_h2_cvtu16
        .p2align        8
        .type   b5_nib_h2_cvtu16,@function
b5_nib_h2_cvtu16:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 4, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        v_ashrrev_i32_e32 v4, 31, v3
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        global_load_dword v5, v[1:2], off
        v_lshlrev_b64 v[1:2], 2, v[3:4]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[1:2], off
        v_mov_b32_e32 v2, 15
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt vmcnt(1)
        v_and_b32_e32 v4, 15, v5
        v_bfe_u32 v6, v5, 4, 4
        v_bfe_u32 v7, v5, 8, 4
        v_lshrrev_b16 v8, 12, v5
        v_and_b32_sdwa v9, v5, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
        v_lshrrev_b32_e32 v10, 20, v5
        v_and_b32_sdwa v2, v5, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:DWORD
        v_lshrrev_b32_e32 v5, 28, v5
        v_cvt_f16_u16_e32 v4, v4
        v_cvt_f16_u16_e32 v6, v6
        v_and_b32_e32 v10, 15, v10
        v_cvt_f16_u16_e32 v7, v7
        v_cvt_f32_ubyte0_e32 v5, v5
        v_cvt_f16_u16_e32 v8, v8
        v_cvt_f16_u16_e32 v9, v9
        v_cvt_f16_u16_e32 v2, v2
        v_cvt_f16_u16_e32 v10, v10
        v_cvt_f16_f32_e32 v5, v5
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v11, 0xc800, v3 op_sel_hi:[0,1]
        v_pack_b32_f16 v6, v4, v6
        v_pack_b32_f16 v7, v7, v8
        v_pack_b32_f16 v8, v9, v10
        v_pack_b32_f16 v9, v2, v5
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        v_pk_fma_f16 v0, v6, v3, v11
        v_pk_fma_f16 v1, v7, v3, v11
        v_pk_fma_f16 v2, v8, v3, v11
        v_pk_fma_f16 v3, v9, v3, v11
        global_store_dwordx4 v[4:5], v[0:3], off
        s_endpgm
.Lfunc_end11:
        .size   b5_nib_h2_cvtu16, .Lfunc_end11-b5_nib_h2_cvtu16
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b5_nib_h2_cvtu16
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
                .amdhsa_next_free_vgpr 12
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

        .set .Lb5_nib_h2_cvtu16.num_vgpr, 12
        .set .Lb5_nib_h2_cvtu16.num_agpr, 0
        .set .Lb5_nib_h2_cvtu16.numbered_sgpr, 7
        .set .Lb5_nib_h2_cvtu16.num_named_barrier, 0
        .set .Lb5_nib_h2_cvtu16.private_seg_size, 0
        .set .Lb5_nib_h2_cvtu16.uses_vcc, 1
        .set .Lb5_nib_h2_cvtu16.uses_flat_scratch, 0
        .set .Lb5_nib_h2_cvtu16.has_dyn_sized_stack, 0
        .set .Lb5_nib_h2_cvtu16.has_recursion, 0
        .set .Lb5_nib_h2_cvtu16.has_indirect_call, 0
        .protected      b6_sbyte_h2
        .globl  b6_sbyte_h2
        .p2align        8
        .type   b6_sbyte_h2,@function
b6_sbyte_h2:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 4, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        v_ashrrev_i32_e32 v4, 31, v3
        v_lshlrev_b32_e32 v0, 1, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        global_load_dword v5, v[1:2], off
        v_lshlrev_b64 v[1:2], 2, v[3:4]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_lshrrev_b32_e32 v2, 8, v5
        v_lshrrev_b32_e32 v4, 16, v5
        v_lshrrev_b32_e32 v6, 24, v5
        v_cvt_f16_i16_sdwa v5, sext(v5) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f16_i16_sdwa v2, sext(v2) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f16_i16_sdwa v4, sext(v4) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_cvt_f16_i16_sdwa v6, sext(v6) dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0
        v_pack_b32_f16 v2, v5, v2
        v_pack_b32_f16 v4, v4, v6
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v2, v3, v2
        v_pk_mul_f16 v3, v3, v4
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end12:
        .size   b6_sbyte_h2, .Lfunc_end12-b6_sbyte_h2
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b6_sbyte_h2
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

        .set .Lb6_sbyte_h2.num_vgpr, 7
        .set .Lb6_sbyte_h2.num_agpr, 0
        .set .Lb6_sbyte_h2.numbered_sgpr, 7
        .set .Lb6_sbyte_h2.num_named_barrier, 0
        .set .Lb6_sbyte_h2.private_seg_size, 0
        .set .Lb6_sbyte_h2.uses_vcc, 1
        .set .Lb6_sbyte_h2.uses_flat_scratch, 0
        .set .Lb6_sbyte_h2.has_dyn_sized_stack, 0
        .set .Lb6_sbyte_h2.has_recursion, 0
        .set .Lb6_sbyte_h2.has_indirect_call, 0
        .protected      b7_sbyte_h2_magic
        .globl  b7_sbyte_h2_magic
        .p2align        8
        .type   b7_sbyte_h2_magic,@function
b7_sbyte_h2_magic:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_lshl_or_b32 v0, s6, 8, v0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_ashrrev_i32_e32 v1, 31, v0
        v_ashrrev_i32_e32 v3, 4, v0
        v_lshlrev_b64 v[1:2], 2, v[0:1]
        v_ashrrev_i32_e32 v4, 31, v3
        v_lshlrev_b32_e32 v0, 1, v0
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v1, vcc_lo, s0, v1
        v_add_co_ci_u32_e64 v2, null, s1, v2, vcc_lo
        s_mov_b32 s0, 0x64646464
        s_mov_b32 s1, 0x7030602
        global_load_dword v5, v[1:2], off
        v_lshlrev_b64 v[1:2], 2, v[3:4]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v3, v[1:2], off
        v_ashrrev_i32_e32 v1, 31, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        s_waitcnt vmcnt(1)
        v_xor_b32_e32 v2, 0x80808080, v5
        v_perm_b32 v4, s0, v2, 0x7010600
        v_perm_b32 v2, 0x64646464, v2, s1
        v_pk_add_f16 v4, 0xe480, v4 op_sel_hi:[0,1]
        v_pk_add_f16 v5, 0xe480, v2 op_sel_hi:[0,1]
        s_waitcnt vmcnt(0)
        v_pk_mul_f16 v2, v3, v4
        v_pk_mul_f16 v3, v3, v5
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end13:
        .size   b7_sbyte_h2_magic, .Lfunc_end13-b7_sbyte_h2_magic
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel b7_sbyte_h2_magic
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

        .set .Lb7_sbyte_h2_magic.num_vgpr, 6
        .set .Lb7_sbyte_h2_magic.num_agpr, 0
        .set .Lb7_sbyte_h2_magic.numbered_sgpr, 7
        .set .Lb7_sbyte_h2_magic.num_named_barrier, 0
        .set .Lb7_sbyte_h2_magic.private_seg_size, 0
        .set .Lb7_sbyte_h2_magic.uses_vcc, 1
        .set .Lb7_sbyte_h2_magic.uses_flat_scratch, 0
        .set .Lb7_sbyte_h2_magic.has_dyn_sized_stack, 0
        .set .Lb7_sbyte_h2_magic.has_recursion, 0
        .set .Lb7_sbyte_h2_magic.has_indirect_call, 0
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
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a1_nib_cvt
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a1_nib_cvt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     12
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a2_nib_magic
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a2_nib_magic.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     12
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a3_byte_cvt
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a3_byte_cvt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     10
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a4_sbyte_cvt
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a4_sbyte_cvt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b1_nib_h2_cvt
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b1_nib_h2_cvt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     11
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b2_nib_h2_magic
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b2_nib_h2_magic.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b3_nib_h2_magic_fma
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b3_nib_h2_magic_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     10
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b4_nib_h2_lop
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b4_nib_h2_lop.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     10
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a5_ubyte_fma
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a5_ubyte_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     10
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a6_nib_magic_fma
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a6_nib_magic_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     16
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           a7_nib_cvt_fma
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a7_nib_cvt_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     16
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b5_nib_h2_cvtu16
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b5_nib_h2_cvtu16.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     12
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b6_sbyte_h2
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b6_sbyte_h2.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           q.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           s.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           b7_sbyte_h2_magic
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         b7_sbyte_h2_magic.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata