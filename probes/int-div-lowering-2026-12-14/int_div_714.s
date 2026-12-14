        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      k_udiv_rt
        .globl  k_udiv_rt
        .p2align        8
        .type   k_udiv_rt,@function
k_udiv_rt:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dword s4, s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        s_sub_i32 s0, 0, s4
        global_load_dword v2, v[2:3], off
        v_cvt_f32_u32_e32 v3, s4
        v_rcp_iflag_f32_e32 v3, v3
        v_mul_f32_e32 v3, 0x4f7ffffe, v3
        v_cvt_u32_f32_e32 v3, v3
        v_mul_lo_u32 v4, s0, v3
        v_mul_hi_u32 v4, v3, v4
        v_add_nc_u32_e32 v3, v3, v4
        s_waitcnt vmcnt(0)
        v_mul_hi_u32 v3, v2, v3
        v_mul_lo_u32 v4, v3, s4
        v_sub_nc_u32_e32 v2, v2, v4
        v_add_nc_u32_e32 v4, 1, v3
        v_subrev_nc_u32_e32 v5, s4, v2
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_cndmask_b32_e32 v3, v3, v4, vcc_lo
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_add_nc_u32_e32 v4, 1, v3
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_cndmask_b32_e32 v2, v3, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end0:
        .size   k_udiv_rt, .Lfunc_end0-k_udiv_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udiv_rt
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

        .set .Lk_udiv_rt.num_vgpr, 6
        .set .Lk_udiv_rt.num_agpr, 0
        .set .Lk_udiv_rt.numbered_sgpr, 8
        .set .Lk_udiv_rt.num_named_barrier, 0
        .set .Lk_udiv_rt.private_seg_size, 0
        .set .Lk_udiv_rt.uses_vcc, 1
        .set .Lk_udiv_rt.uses_flat_scratch, 0
        .set .Lk_udiv_rt.has_dyn_sized_stack, 0
        .set .Lk_udiv_rt.has_recursion, 0
        .set .Lk_udiv_rt.has_indirect_call, 0
        .protected      k_urem_rt
        .globl  k_urem_rt
        .p2align        8
        .type   k_urem_rt,@function
k_urem_rt:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dword s4, s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        s_sub_i32 s0, 0, s4
        global_load_dword v2, v[2:3], off
        v_cvt_f32_u32_e32 v3, s4
        v_rcp_iflag_f32_e32 v3, v3
        v_mul_f32_e32 v3, 0x4f7ffffe, v3
        v_cvt_u32_f32_e32 v3, v3
        v_mul_lo_u32 v4, s0, v3
        v_mul_hi_u32 v4, v3, v4
        v_add_nc_u32_e32 v3, v3, v4
        s_waitcnt vmcnt(0)
        v_mul_hi_u32 v3, v2, v3
        v_mul_lo_u32 v3, v3, s4
        v_sub_nc_u32_e32 v2, v2, v3
        v_subrev_nc_u32_e32 v3, s4, v2
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_cndmask_b32_e32 v2, v2, v3, vcc_lo
        v_subrev_nc_u32_e32 v3, s4, v2
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_cndmask_b32_e32 v2, v2, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end1:
        .size   k_urem_rt, .Lfunc_end1-k_urem_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_urem_rt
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
                .amdhsa_next_free_vgpr 5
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

        .set .Lk_urem_rt.num_vgpr, 5
        .set .Lk_urem_rt.num_agpr, 0
        .set .Lk_urem_rt.numbered_sgpr, 8
        .set .Lk_urem_rt.num_named_barrier, 0
        .set .Lk_urem_rt.private_seg_size, 0
        .set .Lk_urem_rt.uses_vcc, 1
        .set .Lk_urem_rt.uses_flat_scratch, 0
        .set .Lk_urem_rt.has_dyn_sized_stack, 0
        .set .Lk_urem_rt.has_recursion, 0
        .set .Lk_urem_rt.has_indirect_call, 0
        .protected      k_udivrem_rt
        .globl  k_udivrem_rt
        .p2align        8
        .type   k_udivrem_rt,@function
k_udivrem_rt:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dword s4, s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[2:3], 2, v[0:1]
        v_lshlrev_b32_e32 v0, 1, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v2
        v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
        s_sub_i32 s0, 0, s4
        global_load_dword v3, v[2:3], off
        v_cvt_f32_u32_e32 v2, s4
        v_rcp_iflag_f32_e32 v2, v2
        v_mul_f32_e32 v2, 0x4f7ffffe, v2
        v_cvt_u32_f32_e32 v2, v2
        v_mul_lo_u32 v4, s0, v2
        v_mul_hi_u32 v4, v2, v4
        v_add_nc_u32_e32 v2, v2, v4
        s_waitcnt vmcnt(0)
        v_mul_hi_u32 v2, v3, v2
        v_mul_lo_u32 v4, v2, s4
        v_add_nc_u32_e32 v5, 1, v2
        v_sub_nc_u32_e32 v4, v3, v4
        v_subrev_nc_u32_e32 v6, s4, v4
        v_cmp_le_u32_e32 vcc_lo, s4, v4
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_cndmask_b32_e32 v4, v4, v6, vcc_lo
        v_add_nc_u32_e32 v5, 1, v2
        v_cmp_le_u32_e32 vcc_lo, s4, v4
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        v_mul_lo_u32 v4, v2, s4
        v_sub_nc_u32_e32 v3, v3, v4
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end2:
        .size   k_udivrem_rt, .Lfunc_end2-k_udivrem_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udivrem_rt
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
                .amdhsa_next_free_vgpr 7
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

        .set .Lk_udivrem_rt.num_vgpr, 7
        .set .Lk_udivrem_rt.num_agpr, 0
        .set .Lk_udivrem_rt.numbered_sgpr, 8
        .set .Lk_udivrem_rt.num_named_barrier, 0
        .set .Lk_udivrem_rt.private_seg_size, 0
        .set .Lk_udivrem_rt.uses_vcc, 1
        .set .Lk_udivrem_rt.uses_flat_scratch, 0
        .set .Lk_udivrem_rt.has_dyn_sized_stack, 0
        .set .Lk_udivrem_rt.has_recursion, 0
        .set .Lk_udivrem_rt.has_indirect_call, 0
        .protected      k_sdiv_rt
        .globl  k_sdiv_rt
        .p2align        8
        .type   k_sdiv_rt,@function
k_sdiv_rt:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dword s4, s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        s_abs_i32 s0, s4
        s_sub_i32 s1, 0, s0
        global_load_dword v2, v[2:3], off
        v_cvt_f32_u32_e32 v3, s0
        v_rcp_iflag_f32_e32 v3, v3
        v_mul_f32_e32 v3, 0x4f7ffffe, v3
        v_cvt_u32_f32_e32 v3, v3
        v_mul_lo_u32 v4, s1, v3
        v_mul_hi_u32 v4, v3, v4
        v_add_nc_u32_e32 v3, v3, v4
        s_waitcnt vmcnt(0)
        v_sub_nc_u32_e32 v5, 0, v2
        v_max_i32_e32 v4, v5, v2
        v_xor_b32_e32 v2, s4, v2
        v_mul_hi_u32 v3, v4, v3
        v_ashrrev_i32_e32 v2, 31, v2
        v_mul_lo_u32 v5, v3, s0
        v_sub_nc_u32_e32 v4, v4, v5
        v_add_nc_u32_e32 v5, 1, v3
        v_subrev_nc_u32_e32 v6, s0, v4
        v_cmp_le_u32_e32 vcc_lo, s0, v4
        v_cndmask_b32_e32 v3, v3, v5, vcc_lo
        v_cndmask_b32_e32 v4, v4, v6, vcc_lo
        v_add_nc_u32_e32 v5, 1, v3
        v_cmp_le_u32_e32 vcc_lo, s0, v4
        v_cndmask_b32_e32 v3, v3, v5, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        v_xor_b32_e32 v3, v3, v2
        v_sub_nc_u32_e32 v2, v3, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end3:
        .size   k_sdiv_rt, .Lfunc_end3-k_sdiv_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_sdiv_rt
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
                .amdhsa_next_free_vgpr 7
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

        .set .Lk_sdiv_rt.num_vgpr, 7
        .set .Lk_sdiv_rt.num_agpr, 0
        .set .Lk_sdiv_rt.numbered_sgpr, 8
        .set .Lk_sdiv_rt.num_named_barrier, 0
        .set .Lk_sdiv_rt.private_seg_size, 0
        .set .Lk_sdiv_rt.uses_vcc, 1
        .set .Lk_sdiv_rt.uses_flat_scratch, 0
        .set .Lk_sdiv_rt.has_dyn_sized_stack, 0
        .set .Lk_sdiv_rt.has_recursion, 0
        .set .Lk_sdiv_rt.has_indirect_call, 0
        .protected      k_udiv_const
        .globl  k_udiv_const
        .p2align        8
        .type   k_udiv_const,@function
k_udiv_const:
        s_clause 0x1
        s_load_dword s7, s[4:5], 0x1c
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        s_and_b32 s4, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s4, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(0)
        v_mul_hi_u32 v2, 0xaaaaaaab, v2
        v_lshrrev_b32_e32 v2, 6, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end4:
        .size   k_udiv_const, .Lfunc_end4-k_udiv_const
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udiv_const
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 272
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

        .set .Lk_udiv_const.num_vgpr, 4
        .set .Lk_udiv_const.num_agpr, 0
        .set .Lk_udiv_const.numbered_sgpr, 8
        .set .Lk_udiv_const.num_named_barrier, 0
        .set .Lk_udiv_const.private_seg_size, 0
        .set .Lk_udiv_const.uses_vcc, 1
        .set .Lk_udiv_const.uses_flat_scratch, 0
        .set .Lk_udiv_const.has_dyn_sized_stack, 0
        .set .Lk_udiv_const.has_recursion, 0
        .set .Lk_udiv_const.has_indirect_call, 0
        .protected      k_udiv_vv
        .globl  k_udiv_vv
        .p2align        8
        .type   k_udiv_vv,@function
k_udiv_vv:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v3, null, s3, v1, vcc_lo
        global_load_dword v4, v[2:3], off
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(1)
        v_cvt_f32_u32_e32 v3, v4
        v_sub_nc_u32_e32 v5, 0, v4
        v_rcp_iflag_f32_e32 v3, v3
        v_mul_f32_e32 v3, 0x4f7ffffe, v3
        v_cvt_u32_f32_e32 v3, v3
        v_mul_lo_u32 v5, v5, v3
        v_mul_hi_u32 v5, v3, v5
        v_add_nc_u32_e32 v3, v3, v5
        s_waitcnt vmcnt(0)
        v_mul_hi_u32 v3, v2, v3
        v_mul_lo_u32 v5, v3, v4
        v_sub_nc_u32_e32 v2, v2, v5
        v_add_nc_u32_e32 v5, 1, v3
        v_sub_nc_u32_e32 v6, v2, v4
        v_cmp_ge_u32_e32 vcc_lo, v2, v4
        v_cndmask_b32_e32 v3, v3, v5, vcc_lo
        v_cndmask_b32_e32 v2, v2, v6, vcc_lo
        v_add_nc_u32_e32 v5, 1, v3
        v_cmp_ge_u32_e32 vcc_lo, v2, v4
        v_cndmask_b32_e32 v2, v3, v5, vcc_lo
        v_add_co_u32 v0, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end5:
        .size   k_udiv_vv, .Lfunc_end5-k_udiv_vv
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udiv_vv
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
                .amdhsa_next_free_vgpr 7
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

        .set .Lk_udiv_vv.num_vgpr, 7
        .set .Lk_udiv_vv.num_agpr, 0
        .set .Lk_udiv_vv.numbered_sgpr, 8
        .set .Lk_udiv_vv.num_named_barrier, 0
        .set .Lk_udiv_vv.private_seg_size, 0
        .set .Lk_udiv_vv.uses_vcc, 1
        .set .Lk_udiv_vv.uses_flat_scratch, 0
        .set .Lk_udiv_vv.has_dyn_sized_stack, 0
        .set .Lk_udiv_vv.has_recursion, 0
        .set .Lk_udiv_vv.has_indirect_call, 0
        .protected      k_udiv64_rt
        .globl  k_udiv64_rt
        .p2align        8
        .type   k_udiv64_rt,@function
k_udiv64_rt:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 3, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        global_load_dwordx2 v[2:3], v[2:3], off
        s_waitcnt vmcnt(0)
        v_or_b32_e32 v4, s5, v3
        v_cmp_ne_u32_e32 vcc_lo, 0, v4
        s_and_saveexec_b32 s0, vcc_lo
        s_xor_b32 s1, exec_lo, s0
        s_cbranch_execz .LBB6_2
        v_cvt_f32_u32_e32 v4, s4
        v_cvt_f32_u32_e32 v5, s5
        s_sub_u32 s7, 0, s4
        s_subb_u32 s8, 0, s5
        v_fmamk_f32 v4, v5, 0x4f800000, v4
        v_rcp_f32_e32 v4, v4
        v_mul_f32_e32 v4, 0x5f7ffffc, v4
        v_mul_f32_e32 v5, 0x2f800000, v4
        v_trunc_f32_e32 v5, v5
        v_fmamk_f32 v4, v5, 0xcf800000, v4
        v_cvt_u32_f32_e32 v5, v5
        v_cvt_u32_f32_e32 v4, v4
        v_readfirstlane_b32 s0, v5
        v_readfirstlane_b32 s6, v4
        s_mul_i32 s9, s7, s0
        s_mul_hi_u32 s11, s7, s6
        s_mul_i32 s10, s8, s6
        s_add_i32 s9, s11, s9
        s_mul_i32 s12, s7, s6
        s_add_i32 s9, s9, s10
        s_mul_hi_u32 s11, s6, s12
        s_mul_i32 s14, s6, s9
        s_mul_hi_u32 s13, s0, s12
        s_mul_i32 s10, s0, s12
        s_mul_hi_u32 s12, s6, s9
        s_add_u32 s11, s11, s14
        s_addc_u32 s12, 0, s12
        s_mul_hi_u32 s15, s0, s9
        s_add_u32 s10, s11, s10
        s_mul_i32 s9, s0, s9
        s_addc_u32 s10, s12, s13
        s_addc_u32 s11, s15, 0
        s_add_u32 s9, s10, s9
        s_addc_u32 s10, 0, s11
        s_add_u32 s6, s6, s9
        s_addc_u32 s0, s0, s10
        s_mul_hi_u32 s9, s7, s6
        s_mul_i32 s10, s7, s6
        s_mul_i32 s7, s7, s0
        s_mul_i32 s8, s8, s6
        s_add_i32 s7, s9, s7
        s_mul_i32 s9, s0, s10
        s_add_i32 s7, s7, s8
        s_mul_hi_u32 s8, s6, s10
        s_mul_i32 s13, s6, s7
        s_mul_hi_u32 s12, s6, s7
        s_add_u32 s8, s8, s13
        s_mul_hi_u32 s11, s0, s10
        s_addc_u32 s12, 0, s12
        s_mul_hi_u32 s10, s0, s7
        s_add_u32 s8, s8, s9
        s_mul_i32 s7, s0, s7
        s_addc_u32 s8, s12, s11
        s_addc_u32 s9, s10, 0
        s_add_u32 s7, s8, s7
        s_addc_u32 s8, 0, s9
        s_add_u32 s6, s6, s7
        s_addc_u32 s0, s0, s8
        v_mul_hi_u32 v10, v2, s6
        v_mad_u64_u32 v[4:5], null, v2, s0, 0
        v_mad_u64_u32 v[6:7], null, v3, s6, 0
        v_mad_u64_u32 v[8:9], null, v3, s0, 0
        v_add_co_u32 v4, vcc_lo, v10, v4
        v_add_co_ci_u32_e64 v5, null, 0, v5, vcc_lo
        v_add_co_u32 v4, vcc_lo, v4, v6
        v_add_co_ci_u32_e32 v4, vcc_lo, v5, v7, vcc_lo
        v_add_co_ci_u32_e32 v5, vcc_lo, 0, v9, vcc_lo
        v_add_co_u32 v6, vcc_lo, v4, v8
        v_add_co_ci_u32_e64 v7, null, 0, v5, vcc_lo
        v_mul_lo_u32 v8, s5, v6
        v_mad_u64_u32 v[4:5], null, s4, v6, 0
        v_mul_lo_u32 v9, s4, v7
        v_sub_co_u32 v2, vcc_lo, v2, v4
        v_add3_u32 v5, v5, v9, v8
        v_sub_nc_u32_e32 v8, v3, v5
        v_sub_co_ci_u32_e64 v3, null, v3, v5, vcc_lo
        v_subrev_co_ci_u32_e64 v4, null, s5, v8, vcc_lo
        v_add_co_u32 v8, s0, v6, 2
        v_add_co_ci_u32_e64 v9, null, 0, v7, s0
        v_sub_co_u32 v10, s0, v2, s4
        v_subrev_co_ci_u32_e64 v4, null, 0, v4, s0
        v_cmp_eq_u32_e64 s0, s5, v3
        v_cmp_le_u32_e32 vcc_lo, s4, v10
        v_cndmask_b32_e64 v5, 0, -1, vcc_lo
        v_cmp_le_u32_e32 vcc_lo, s5, v4
        v_cndmask_b32_e64 v10, 0, -1, vcc_lo
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_cndmask_b32_e64 v2, 0, -1, vcc_lo
        v_cmp_le_u32_e32 vcc_lo, s5, v3
        v_cndmask_b32_e64 v11, 0, -1, vcc_lo
        v_cmp_eq_u32_e32 vcc_lo, s5, v4
        v_cndmask_b32_e64 v2, v11, v2, s0
        v_cndmask_b32_e32 v4, v10, v5, vcc_lo
        v_add_co_u32 v5, vcc_lo, v6, 1
        v_add_co_ci_u32_e64 v10, null, 0, v7, vcc_lo
        v_cmp_ne_u32_e32 vcc_lo, 0, v4
        v_cndmask_b32_e32 v3, v10, v9, vcc_lo
        v_cndmask_b32_e32 v4, v5, v8, vcc_lo
        v_cmp_ne_u32_e32 vcc_lo, 0, v2
        v_cndmask_b32_e32 v5, v7, v3, vcc_lo
        v_cndmask_b32_e32 v4, v6, v4, vcc_lo
.LBB6_2:
        s_andn2_saveexec_b32 s0, s1
        s_cbranch_execz .LBB6_4
        v_cvt_f32_u32_e32 v3, s4
        s_sub_i32 s1, 0, s4
        v_rcp_iflag_f32_e32 v3, v3
        v_mul_f32_e32 v3, 0x4f7ffffe, v3
        v_cvt_u32_f32_e32 v3, v3
        v_mul_lo_u32 v4, s1, v3
        v_mul_hi_u32 v4, v3, v4
        v_add_nc_u32_e32 v3, v3, v4
        v_mul_hi_u32 v3, v2, v3
        v_mul_lo_u32 v4, v3, s4
        v_sub_nc_u32_e32 v2, v2, v4
        v_add_nc_u32_e32 v4, 1, v3
        v_subrev_nc_u32_e32 v5, s4, v2
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_cndmask_b32_e32 v3, v3, v4, vcc_lo
        v_mov_b32_e32 v5, 0
        v_cmp_le_u32_e32 vcc_lo, s4, v2
        v_add_nc_u32_e32 v4, 1, v3
        v_cndmask_b32_e32 v4, v3, v4, vcc_lo
.LBB6_4:
        s_or_b32 exec_lo, exec_lo, s0
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_dwordx2 v[0:1], v[4:5], off
        s_endpgm
.Lfunc_end6:
        .size   k_udiv64_rt, .Lfunc_end6-k_udiv64_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udiv64_rt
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
                .amdhsa_next_free_vgpr 12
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

        .set .Lk_udiv64_rt.num_vgpr, 12
        .set .Lk_udiv64_rt.num_agpr, 0
        .set .Lk_udiv64_rt.numbered_sgpr, 16
        .set .Lk_udiv64_rt.num_named_barrier, 0
        .set .Lk_udiv64_rt.private_seg_size, 0
        .set .Lk_udiv64_rt.uses_vcc, 1
        .set .Lk_udiv64_rt.uses_flat_scratch, 0
        .set .Lk_udiv64_rt.has_dyn_sized_stack, 0
        .set .Lk_udiv64_rt.has_recursion, 0
        .set .Lk_udiv64_rt.has_indirect_call, 0
        .protected      k_fastdiv
        .globl  k_fastdiv
        .p2align        8
        .type   k_fastdiv,@function
k_fastdiv:
        s_clause 0x1
        s_load_dword s0, s[4:5], 0x2c
        s_load_dwordx8 s[8:15], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        s_and_b32 s0, s0, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s0, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[2:3], 2, v[0:1]
        v_lshlrev_b32_e32 v0, 1, v0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s8, v2
        v_add_co_ci_u32_e64 v3, null, s9, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s10, v0
        global_load_dword v3, v[2:3], off
        v_add_co_ci_u32_e64 v1, null, s11, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_mul_hi_u32 v2, v3, s12
        v_add_nc_u32_e32 v2, v3, v2
        v_lshrrev_b32_e32 v2, s13, v2
        v_mul_lo_u32 v4, v2, s14
        v_sub_nc_u32_e32 v3, v3, v4
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end7:
        .size   k_fastdiv, .Lfunc_end7-k_fastdiv
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_fastdiv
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
                .amdhsa_next_free_vgpr 5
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

        .set .Lk_fastdiv.num_vgpr, 5
        .set .Lk_fastdiv.num_agpr, 0
        .set .Lk_fastdiv.numbered_sgpr, 16
        .set .Lk_fastdiv.num_named_barrier, 0
        .set .Lk_fastdiv.private_seg_size, 0
        .set .Lk_fastdiv.uses_vcc, 1
        .set .Lk_fastdiv.uses_flat_scratch, 0
        .set .Lk_fastdiv.has_dyn_sized_stack, 0
        .set .Lk_fastdiv.has_recursion, 0
        .set .Lk_fastdiv.has_indirect_call, 0
        .protected      k_fdiv_trick
        .globl  k_fdiv_trick
        .p2align        8
        .type   k_fdiv_trick,@function
k_fdiv_trick:
        s_clause 0x2
        s_load_dword s7, s[4:5], 0x24
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dword s4, s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s7, s7, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s7, v[0:1]
        v_mov_b32_e32 v1, 0
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(0)
        v_cvt_f32_u32_e32 v2, v2
        v_mul_f32_e32 v2, s4, v2
        v_cvt_u32_f32_e32 v2, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end8:
        .size   k_fdiv_trick, .Lfunc_end8-k_fdiv_trick
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_fdiv_trick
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
                .amdhsa_next_free_vgpr 4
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

        .set .Lk_fdiv_trick.num_vgpr, 4
        .set .Lk_fdiv_trick.num_agpr, 0
        .set .Lk_fdiv_trick.numbered_sgpr, 8
        .set .Lk_fdiv_trick.num_named_barrier, 0
        .set .Lk_fdiv_trick.private_seg_size, 0
        .set .Lk_fdiv_trick.uses_vcc, 1
        .set .Lk_fdiv_trick.uses_flat_scratch, 0
        .set .Lk_fdiv_trick.has_dyn_sized_stack, 0
        .set .Lk_fdiv_trick.has_recursion, 0
        .set .Lk_fdiv_trick.has_indirect_call, 0
        .protected      k_decode_rt
        .globl  k_decode_rt
        .p2align        8
        .type   k_decode_rt,@function
k_decode_rt:
        s_clause 0x1
        s_load_dwordx8 s[8:15], s[4:5], 0x0
        s_load_dword s0, s[4:5], 0x2c
        s_waitcnt lgkmcnt(0)
        v_cvt_f32_u32_e32 v1, s13
        s_sub_i32 s1, 0, s13
        s_and_b32 s0, s0, 0xffff
        v_cvt_f32_u32_e32 v3, s12
        v_rcp_iflag_f32_e32 v1, v1
        v_mul_f32_e32 v1, 0x4f7ffffe, v1
        v_cvt_u32_f32_e32 v2, v1
        v_mul_lo_u32 v1, s1, v2
        v_mul_hi_u32 v4, v2, v1
        v_mad_u64_u32 v[0:1], null, s6, s0, v[0:1]
        v_rcp_iflag_f32_e32 v1, v3
        s_sub_i32 s0, 0, s12
        v_add_nc_u32_e32 v2, v2, v4
        v_mul_f32_e32 v1, 0x4f7ffffe, v1
        v_mul_hi_u32 v2, v0, v2
        v_cvt_u32_f32_e32 v1, v1
        v_mul_lo_u32 v3, v2, s13
        v_mul_lo_u32 v4, s0, v1
        v_add_nc_u32_e32 v5, 1, v2
        v_sub_nc_u32_e32 v3, v0, v3
        v_mul_hi_u32 v4, v1, v4
        v_subrev_nc_u32_e32 v6, s13, v3
        v_cmp_le_u32_e32 vcc_lo, s13, v3
        v_add_nc_u32_e32 v1, v1, v4
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_cndmask_b32_e32 v3, v3, v6, vcc_lo
        v_add_nc_u32_e32 v5, 1, v2
        v_cmp_le_u32_e32 vcc_lo, s13, v3
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_mul_hi_u32 v1, v2, v1
        v_mul_lo_u32 v3, v1, s12
        v_add_nc_u32_e32 v4, 1, v1
        v_sub_nc_u32_e32 v3, v2, v3
        v_subrev_nc_u32_e32 v5, s12, v3
        v_cmp_le_u32_e32 vcc_lo, s12, v3
        v_cndmask_b32_e32 v1, v1, v4, vcc_lo
        v_cndmask_b32_e32 v3, v3, v5, vcc_lo
        v_add_nc_u32_e32 v4, 1, v1
        v_cmp_le_u32_e32 vcc_lo, s12, v3
        v_cndmask_b32_e32 v1, v1, v4, vcc_lo
        v_mul_lo_u32 v4, v2, s13
        v_mul_lo_u32 v3, v1, s12
        v_mul_lo_u32 v5, v1, s14
        v_mov_b32_e32 v1, 0
        v_sub_nc_u32_e32 v4, v0, v4
        v_sub_nc_u32_e32 v2, v2, v3
        v_mov_b32_e32 v3, v1
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_mul_lo_u32 v2, v2, s15
        v_add3_u32 v2, v2, v4, v5
        v_lshlrev_b64 v[2:3], 2, v[2:3]
        v_add_co_u32 v2, vcc_lo, s8, v2
        v_add_co_ci_u32_e64 v3, null, s9, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s10, v0
        v_add_co_ci_u32_e64 v1, null, s11, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(0)
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end9:
        .size   k_decode_rt, .Lfunc_end9-k_decode_rt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_decode_rt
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

        .set .Lk_decode_rt.num_vgpr, 7
        .set .Lk_decode_rt.num_agpr, 0
        .set .Lk_decode_rt.numbered_sgpr, 16
        .set .Lk_decode_rt.num_named_barrier, 0
        .set .Lk_decode_rt.private_seg_size, 0
        .set .Lk_decode_rt.uses_vcc, 1
        .set .Lk_decode_rt.uses_flat_scratch, 0
        .set .Lk_decode_rt.has_dyn_sized_stack, 0
        .set .Lk_decode_rt.has_recursion, 0
        .set .Lk_decode_rt.has_indirect_call, 0
        .protected      k_decode_fast
        .globl  k_decode_fast
        .p2align        8
        .type   k_decode_fast,@function
k_decode_fast:
        s_clause 0x1
        s_load_dword s0, s[4:5], 0x3c
        s_load_dwordx8 s[8:15], s[4:5], 0x10
        s_waitcnt lgkmcnt(0)
        s_and_b32 s0, s0, 0xffff
        v_mad_u64_u32 v[0:1], null, s6, s0, v[0:1]
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mul_hi_u32 v1, v0, s12
        v_add_nc_u32_e32 v1, v0, v1
        v_lshrrev_b32_e32 v1, s13, v1
        v_mul_hi_u32 v2, v1, s14
        v_mul_lo_u32 v4, v1, s9
        v_add_nc_u32_e32 v2, v1, v2
        v_sub_nc_u32_e32 v4, v0, v4
        v_lshrrev_b32_e32 v2, s15, v2
        v_mul_lo_u32 v3, v2, s8
        v_mul_lo_u32 v2, v2, s10
        v_sub_nc_u32_e32 v1, v1, v3
        v_mul_lo_u32 v5, v1, s11
        v_mov_b32_e32 v1, 0
        v_mov_b32_e32 v3, v1
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add3_u32 v2, v4, v2, v5
        v_lshlrev_b64 v[2:3], 2, v[2:3]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v2
        v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_load_dword v2, v[2:3], off
        s_waitcnt vmcnt(0)
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end10:
        .size   k_decode_fast, .Lfunc_end10-k_decode_fast
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_decode_fast
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 304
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

        .set .Lk_decode_fast.num_vgpr, 6
        .set .Lk_decode_fast.num_agpr, 0
        .set .Lk_decode_fast.numbered_sgpr, 16
        .set .Lk_decode_fast.num_named_barrier, 0
        .set .Lk_decode_fast.private_seg_size, 0
        .set .Lk_decode_fast.uses_vcc, 1
        .set .Lk_decode_fast.uses_flat_scratch, 0
        .set .Lk_decode_fast.has_dyn_sized_stack, 0
        .set .Lk_decode_fast.has_recursion, 0
        .set .Lk_decode_fast.has_indirect_call, 0
        .protected      k_decode_grid
        .globl  k_decode_grid
        .p2align        8
        .type   k_decode_grid,@function
k_decode_grid:
        s_load_dwordx8 s[8:15], s[4:5], 0x0
        v_mov_b32_e32 v2, 0
        s_waitcnt lgkmcnt(0)
        s_mul_i32 s0, s13, s7
        s_mul_i32 s1, s14, s6
        v_add3_u32 v1, s1, s0, v0
        s_load_dword s0, s[4:5], 0x20
        v_lshlrev_b64 v[3:4], 2, v[1:2]
        v_add_co_u32 v3, vcc_lo, s8, v3
        v_add_co_ci_u32_e64 v4, null, s9, v4, vcc_lo
        global_load_dword v3, v[3:4], off
        s_waitcnt lgkmcnt(0)
        s_mul_i32 s0, s0, s7
        s_add_i32 s0, s0, s6
        v_mad_u64_u32 v[0:1], null, s0, s12, v[0:1]
        v_mov_b32_e32 v1, v2
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s10, v0
        v_add_co_ci_u32_e64 v1, null, s11, v1, vcc_lo
        s_waitcnt vmcnt(0)
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end11:
        .size   k_decode_grid, .Lfunc_end11-k_decode_grid
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_decode_grid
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
                .amdhsa_system_sgpr_workgroup_id_y 1
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 5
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

        .set .Lk_decode_grid.num_vgpr, 5
        .set .Lk_decode_grid.num_agpr, 0
        .set .Lk_decode_grid.numbered_sgpr, 16
        .set .Lk_decode_grid.num_named_barrier, 0
        .set .Lk_decode_grid.private_seg_size, 0
        .set .Lk_decode_grid.uses_vcc, 1
        .set .Lk_decode_grid.uses_flat_scratch, 0
        .set .Lk_decode_grid.has_dyn_sized_stack, 0
        .set .Lk_decode_grid.has_recursion, 0
        .set .Lk_decode_grid.has_indirect_call, 0
        .section        .text._Z12k_decode_tplILj128EEvPKfPfjjj,"axG",@progbits,_Z12k_decode_tplILj128EEvPKfPfjjj,comdat
        .protected      _Z12k_decode_tplILj128EEvPKfPfjjj
        .globl  _Z12k_decode_tplILj128EEvPKfPfjjj
        .p2align        8
        .type   _Z12k_decode_tplILj128EEvPKfPfjjj,@function
_Z12k_decode_tplILj128EEvPKfPfjjj:
        s_clause 0x1
        s_load_dwordx8 s[8:15], s[4:5], 0x0
        s_load_dword s0, s[4:5], 0x2c
        s_waitcnt lgkmcnt(0)
        v_cvt_f32_u32_e32 v1, s12
        s_sub_i32 s1, 0, s12
        s_and_b32 s0, s0, 0xffff
        v_rcp_iflag_f32_e32 v1, v1
        v_mul_f32_e32 v1, 0x4f7ffffe, v1
        v_cvt_u32_f32_e32 v2, v1
        v_mad_u64_u32 v[0:1], null, s6, s0, v[0:1]
        v_mul_lo_u32 v3, s1, v2
        v_mul_hi_u32 v1, v2, v3
        v_lshrrev_b32_e32 v3, 7, v0
        v_add_nc_u32_e32 v1, v2, v1
        v_mul_hi_u32 v1, v3, v1
        v_mul_lo_u32 v2, v1, s12
        v_add_nc_u32_e32 v4, 1, v1
        v_sub_nc_u32_e32 v2, v3, v2
        v_subrev_nc_u32_e32 v5, s12, v2
        v_cmp_le_u32_e32 vcc_lo, s12, v2
        v_cndmask_b32_e32 v1, v1, v4, vcc_lo
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_add_nc_u32_e32 v4, 1, v1
        v_cmp_le_u32_e32 vcc_lo, s12, v2
        v_cndmask_b32_e32 v1, v1, v4, vcc_lo
        v_and_b32_e32 v4, 0x7f, v0
        v_mul_lo_u32 v2, v1, s12
        v_mul_lo_u32 v1, v1, s13
        v_sub_nc_u32_e32 v2, v3, v2
        v_mul_lo_u32 v3, v2, s14
        v_mov_b32_e32 v2, 0
        v_add3_u32 v1, v1, v3, v4
        v_lshlrev_b64 v[3:4], 2, v[1:2]
        v_mov_b32_e32 v1, v2
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v3, vcc_lo, s8, v3
        v_add_co_ci_u32_e64 v4, null, s9, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s10, v0
        global_load_dword v3, v[3:4], off
        v_add_co_ci_u32_e64 v1, null, s11, v1, vcc_lo
        s_waitcnt vmcnt(0)
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end12:
        .size   _Z12k_decode_tplILj128EEvPKfPfjjj, .Lfunc_end12-_Z12k_decode_tplILj128EEvPKfPfjjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z12k_decode_tplILj128EEvPKfPfjjj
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
                .amdhsa_next_free_vgpr 6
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
        .section        .text._Z12k_decode_tplILj128EEvPKfPfjjj,"axG",@progbits,_Z12k_decode_tplILj128EEvPKfPfjjj,comdat

        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.num_vgpr, 6
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.num_agpr, 0
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.numbered_sgpr, 16
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.num_named_barrier, 0
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.private_seg_size, 0
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.uses_vcc, 1
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.uses_flat_scratch, 0
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.has_dyn_sized_stack, 0
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.has_recursion, 0
        .set .L_Z12k_decode_tplILj128EEvPKfPfjjj.has_indirect_call, 0
        .section        .text._Z12k_decode_tplILj80EEvPKfPfjjj,"axG",@progbits,_Z12k_decode_tplILj80EEvPKfPfjjj,comdat
        .protected      _Z12k_decode_tplILj80EEvPKfPfjjj
        .globl  _Z12k_decode_tplILj80EEvPKfPfjjj
        .p2align        8
        .type   _Z12k_decode_tplILj80EEvPKfPfjjj,@function
_Z12k_decode_tplILj80EEvPKfPfjjj:
        s_clause 0x1
        s_load_dwordx8 s[8:15], s[4:5], 0x0
        s_load_dword s0, s[4:5], 0x2c
        s_waitcnt lgkmcnt(0)
        v_cvt_f32_u32_e32 v1, s12
        s_and_b32 s0, s0, 0xffff
        s_sub_i32 s1, 0, s12
        v_rcp_iflag_f32_e32 v1, v1
        v_mul_f32_e32 v1, 0x4f7ffffe, v1
        v_cvt_u32_f32_e32 v2, v1
        v_mad_u64_u32 v[0:1], null, s6, s0, v[0:1]
        v_mul_lo_u32 v1, s1, v2
        v_mul_hi_u32 v3, 0xcccccccd, v0
        v_mul_hi_u32 v1, v2, v1
        v_lshrrev_b32_e32 v3, 6, v3
        v_add_nc_u32_e32 v1, v2, v1
        v_mul_hi_u32 v1, v3, v1
        v_mul_lo_u32 v2, v1, s12
        v_add_nc_u32_e32 v4, 1, v1
        v_sub_nc_u32_e32 v2, v3, v2
        v_subrev_nc_u32_e32 v5, s12, v2
        v_cmp_le_u32_e32 vcc_lo, s12, v2
        v_cndmask_b32_e32 v1, v1, v4, vcc_lo
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_add_nc_u32_e32 v4, 1, v1
        v_cmp_le_u32_e32 vcc_lo, s12, v2
        v_cndmask_b32_e32 v1, v1, v4, vcc_lo
        v_mul_lo_u32 v4, 0x50, v3
        v_mul_lo_u32 v2, v1, s12
        v_mul_lo_u32 v1, v1, s13
        v_sub_nc_u32_e32 v4, v0, v4
        v_sub_nc_u32_e32 v2, v3, v2
        v_mul_lo_u32 v3, v2, s14
        v_mov_b32_e32 v2, 0
        v_add3_u32 v1, v1, v3, v4
        v_lshlrev_b64 v[3:4], 2, v[1:2]
        v_mov_b32_e32 v1, v2
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v3, vcc_lo, s8, v3
        v_add_co_ci_u32_e64 v4, null, s9, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s10, v0
        global_load_dword v3, v[3:4], off
        v_add_co_ci_u32_e64 v1, null, s11, v1, vcc_lo
        s_waitcnt vmcnt(0)
        global_store_dword v[0:1], v3, off
        s_endpgm
.Lfunc_end13:
        .size   _Z12k_decode_tplILj80EEvPKfPfjjj, .Lfunc_end13-_Z12k_decode_tplILj80EEvPKfPfjjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z12k_decode_tplILj80EEvPKfPfjjj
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
                .amdhsa_next_free_vgpr 6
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
        .section        .text._Z12k_decode_tplILj80EEvPKfPfjjj,"axG",@progbits,_Z12k_decode_tplILj80EEvPKfPfjjj,comdat

        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.num_vgpr, 6
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.num_agpr, 0
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.numbered_sgpr, 16
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.num_named_barrier, 0
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.private_seg_size, 0
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.uses_vcc, 1
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.uses_flat_scratch, 0
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.has_dyn_sized_stack, 0
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.has_recursion, 0
        .set .L_Z12k_decode_tplILj80EEvPKfPfjjj.has_indirect_call, 0
        .text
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           d
.offset:         16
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
.name:           k_udiv_rt
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udiv_rt.kd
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           d
.offset:         16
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
.name:           k_urem_rt
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_urem_rt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           d
.offset:         16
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
.name:           k_udivrem_rt
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udivrem_rt.kd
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           d
.offset:         16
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
.name:           k_sdiv_rt
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_sdiv_rt.kd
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .offset:         16
.size:           4
.value_kind:     hidden_block_count_x
      - .offset:         20
.size:           4
.value_kind:     hidden_block_count_y
      - .offset:         24
.size:           4
.value_kind:     hidden_block_count_z
      - .offset:         28
.size:           2
.value_kind:     hidden_group_size_x
      - .offset:         30
.size:           2
.value_kind:     hidden_group_size_y
      - .offset:         32
.size:           2
.value_kind:     hidden_group_size_z
      - .offset:         34
.size:           2
.value_kind:     hidden_remainder_x
      - .offset:         36
.size:           2
.value_kind:     hidden_remainder_y
      - .offset:         38
.size:           2
.value_kind:     hidden_remainder_z
      - .offset:         56
.size:           8
.value_kind:     hidden_global_offset_x
      - .offset:         64
.size:           8
.value_kind:     hidden_global_offset_y
      - .offset:         72
.size:           8
.value_kind:     hidden_global_offset_z
      - .offset:         80
.size:           2
.value_kind:     hidden_grid_dims
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 272
.max_flat_workgroup_size: 1024
.name:           k_udiv_const
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udiv_const.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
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
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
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
.name:           k_udiv_vv
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udiv_vv.kd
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           d
.offset:         16
.size:           8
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
.name:           k_udiv64_rt
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_udiv64_rt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     12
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           mp
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           L
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           d
.offset:         24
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
.name:           k_fastdiv
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_fastdiv.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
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
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           rd
.offset:         16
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
.name:           k_fdiv_trick
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_fdiv_trick.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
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
      - .name:           H
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           D
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           sT
.offset:         24
.size:           4
.value_kind:     by_value
      - .name:           sH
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
.name:           k_decode_rt
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_decode_rt.kd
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
      - .name:           H
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           D
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           sT
.offset:         24
.size:           4
.value_kind:     by_value
      - .name:           sH
.offset:         28
.size:           4
.value_kind:     by_value
      - .name:           mD
.offset:         32
.size:           4
.value_kind:     by_value
      - .name:           LD
.offset:         36
.size:           4
.value_kind:     by_value
      - .name:           mH
.offset:         40
.size:           4
.value_kind:     by_value
      - .name:           LH
.offset:         44
.size:           4
.value_kind:     by_value
      - .offset:         48
.size:           4
.value_kind:     hidden_block_count_x
      - .offset:         52
.size:           4
.value_kind:     hidden_block_count_y
      - .offset:         56
.size:           4
.value_kind:     hidden_block_count_z
      - .offset:         60
.size:           2
.value_kind:     hidden_group_size_x
      - .offset:         62
.size:           2
.value_kind:     hidden_group_size_y
      - .offset:         64
.size:           2
.value_kind:     hidden_group_size_z
      - .offset:         66
.size:           2
.value_kind:     hidden_remainder_x
      - .offset:         68
.size:           2
.value_kind:     hidden_remainder_y
      - .offset:         70
.size:           2
.value_kind:     hidden_remainder_z
      - .offset:         88
.size:           8
.value_kind:     hidden_global_offset_x
      - .offset:         96
.size:           8
.value_kind:     hidden_global_offset_y
      - .offset:         104
.size:           8
.value_kind:     hidden_global_offset_z
      - .offset:         112
.size:           2
.value_kind:     hidden_grid_dims
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 304
.max_flat_workgroup_size: 1024
.name:           k_decode_fast
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_decode_fast.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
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
      - .name:           sT
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           sH
.offset:         24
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
.name:           k_decode_grid
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_decode_grid.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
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
      - .name:           H
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           sT
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           sH
.offset:         24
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
.name:           _Z12k_decode_tplILj128EEvPKfPfjjj
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         _Z12k_decode_tplILj128EEvPKfPfjjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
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
      - .name:           H
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           sT
.offset:         20
.size:           4
.value_kind:     by_value
      - .name:           sH
.offset:         24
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
.name:           _Z12k_decode_tplILj80EEvPKfPfjjj
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         _Z12k_decode_tplILj80EEvPKfPfjjj.kd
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