        .amdgcn_target "amdgcn-amd-amdhsa--gfx1100"
        .amdhsa_code_object_version 6
        .text
        .protected      k_bf16_add
        .globl  k_bf16_add
        .p2align        8
        .type   k_bf16_add,@function
k_bf16_add:
        s_load_b128 s[4:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        v_mov_b16_e32 v6.l, 0
        s_load_b64 s[0:1], s[0:1], 0x10
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_lshlrev_b64 v[0:1], 1, v[0:1]
        v_mov_b32_e32 v7, v6
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v2, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v3, null, s5, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s6, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s7, v1, vcc_lo
        global_load_d16_hi_b16 v7, v[2:3], off
        global_load_d16_hi_b16 v6, v[4:5], off
        s_waitcnt vmcnt(0)
        v_add_f32_e32 v2, v7, v6
        v_bfe_u32 v3, v2, 16, 1
        v_or_b32_e32 v4, 0x400000, v2
        v_cmp_u_f32_e32 vcc_lo, v2, v2
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v3, v3, v2, 0x7fff
        v_cndmask_b32_e32 v2, v3, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_d16_hi_b16 v[0:1], v2, off
        s_endpgm
.Lfunc_end0:
        .size   k_bf16_add, .Lfunc_end0-k_bf16_add
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_add
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_add.num_vgpr, 8
        .set .Lk_bf16_add.num_agpr, 0
        .set .Lk_bf16_add.numbered_sgpr, 16
        .set .Lk_bf16_add.num_named_barrier, 0
        .set .Lk_bf16_add.private_seg_size, 0
        .set .Lk_bf16_add.uses_vcc, 1
        .set .Lk_bf16_add.uses_flat_scratch, 0
        .set .Lk_bf16_add.has_dyn_sized_stack, 0
        .set .Lk_bf16_add.has_recursion, 0
        .set .Lk_bf16_add.has_indirect_call, 0
        .protected      k_bf16_mul
        .globl  k_bf16_mul
        .p2align        8
        .type   k_bf16_mul,@function
k_bf16_mul:
        s_load_b128 s[4:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        v_mov_b16_e32 v6.l, 0
        s_load_b64 s[0:1], s[0:1], 0x10
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_lshlrev_b64 v[0:1], 1, v[0:1]
        v_mov_b32_e32 v7, v6
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v2, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v3, null, s5, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s6, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s7, v1, vcc_lo
        global_load_d16_hi_b16 v7, v[2:3], off
        global_load_d16_hi_b16 v6, v[4:5], off
        s_waitcnt vmcnt(0)
        v_mul_f32_e32 v2, v7, v6
        v_bfe_u32 v3, v2, 16, 1
        v_or_b32_e32 v4, 0x400000, v2
        v_cmp_u_f32_e32 vcc_lo, v2, v2
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v3, v3, v2, 0x7fff
        v_cndmask_b32_e32 v2, v3, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_d16_hi_b16 v[0:1], v2, off
        s_endpgm
.Lfunc_end1:
        .size   k_bf16_mul, .Lfunc_end1-k_bf16_mul
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_mul
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_mul.num_vgpr, 8
        .set .Lk_bf16_mul.num_agpr, 0
        .set .Lk_bf16_mul.numbered_sgpr, 16
        .set .Lk_bf16_mul.num_named_barrier, 0
        .set .Lk_bf16_mul.private_seg_size, 0
        .set .Lk_bf16_mul.uses_vcc, 1
        .set .Lk_bf16_mul.uses_flat_scratch, 0
        .set .Lk_bf16_mul.has_dyn_sized_stack, 0
        .set .Lk_bf16_mul.has_recursion, 0
        .set .Lk_bf16_mul.has_indirect_call, 0
        .protected      k_bf16_fma
        .globl  k_bf16_fma
        .p2align        8
        .type   k_bf16_fma,@function
k_bf16_fma:
        s_load_b256 s[0:7], s[0:1], 0x0
        v_lshl_or_b32 v0, s15, 8, v0
        v_mov_b16_e32 v8.l, 0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_mov_b32 v1, 0 :: v_dual_mov_b32 v10, v8
        v_lshlrev_b64 v[0:1], 1, v[0:1]
        v_mov_b32_e32 v9, v8
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v2, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v6, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v7, null, s5, v1, vcc_lo
        global_load_d16_hi_b16 v9, v[2:3], off
        global_load_d16_hi_b16 v10, v[4:5], off
        global_load_d16_hi_b16 v8, v[6:7], off
        s_waitcnt vmcnt(0)
        v_fmac_f32_e32 v8, v9, v10
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_3)
        v_bfe_u32 v2, v8, 16, 1
        v_or_b32_e32 v3, 0x400000, v8
        v_cmp_u_f32_e32 vcc_lo, v8, v8
        v_add3_u32 v2, v2, v8, 0x7fff
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_cndmask_b32_e32 v2, v2, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s6, v0
        v_add_co_ci_u32_e64 v1, null, s7, v1, vcc_lo
        global_store_d16_hi_b16 v[0:1], v2, off
        s_endpgm
.Lfunc_end2:
        .size   k_bf16_fma, .Lfunc_end2-k_bf16_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_fma
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 11
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_fma.num_vgpr, 11
        .set .Lk_bf16_fma.num_agpr, 0
        .set .Lk_bf16_fma.numbered_sgpr, 16
        .set .Lk_bf16_fma.num_named_barrier, 0
        .set .Lk_bf16_fma.private_seg_size, 0
        .set .Lk_bf16_fma.uses_vcc, 1
        .set .Lk_bf16_fma.uses_flat_scratch, 0
        .set .Lk_bf16_fma.has_dyn_sized_stack, 0
        .set .Lk_bf16_fma.has_recursion, 0
        .set .Lk_bf16_fma.has_indirect_call, 0
        .protected      k_f16_fma
        .globl  k_f16_fma
        .p2align        8
        .type   k_f16_fma,@function
k_f16_fma:
        s_load_b256 s[0:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[2:3], 1, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v0, vcc_lo, s0, v2
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v3, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v2
        v_add_co_ci_u32_e64 v5, null, s3, v3, vcc_lo
        v_add_co_u32 v6, vcc_lo, s4, v2
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v7, null, s5, v3, vcc_lo
        global_load_d16_b16 v0, v[0:1], off
        global_load_d16_hi_b16 v0, v[4:5], off
        global_load_d16_b16 v1, v[6:7], off
        v_add_co_u32 v2, vcc_lo, s6, v2
        v_add_co_ci_u32_e64 v3, null, s7, v3, vcc_lo
        s_waitcnt vmcnt(0)
        v_fmac_f16_e32 v1.l, v0.l, v0.h
        global_store_b16 v[2:3], v1, off
        s_endpgm
.Lfunc_end3:
        .size   k_f16_fma, .Lfunc_end3-k_f16_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_f16_fma
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_f16_fma.num_vgpr, 8
        .set .Lk_f16_fma.num_agpr, 0
        .set .Lk_f16_fma.numbered_sgpr, 16
        .set .Lk_f16_fma.num_named_barrier, 0
        .set .Lk_f16_fma.private_seg_size, 0
        .set .Lk_f16_fma.uses_vcc, 1
        .set .Lk_f16_fma.uses_flat_scratch, 0
        .set .Lk_f16_fma.has_dyn_sized_stack, 0
        .set .Lk_f16_fma.has_recursion, 0
        .set .Lk_f16_fma.has_indirect_call, 0
        .protected      k_f32_fma
        .globl  k_f32_fma
        .p2align        8
        .type   k_f32_fma,@function
k_f32_fma:
        s_load_b256 s[0:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v6, vcc_lo, s4, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v7, null, s5, v1, vcc_lo
        global_load_b32 v2, v[2:3], off
        global_load_b32 v3, v[4:5], off
        global_load_b32 v4, v[6:7], off
        v_add_co_u32 v0, vcc_lo, s6, v0
        v_add_co_ci_u32_e64 v1, null, s7, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_fmac_f32_e32 v4, v2, v3
        global_store_b32 v[0:1], v4, off
        s_endpgm
.Lfunc_end4:
        .size   k_f32_fma, .Lfunc_end4-k_f32_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_f32_fma
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_f32_fma.num_vgpr, 8
        .set .Lk_f32_fma.num_agpr, 0
        .set .Lk_f32_fma.numbered_sgpr, 16
        .set .Lk_f32_fma.num_named_barrier, 0
        .set .Lk_f32_fma.private_seg_size, 0
        .set .Lk_f32_fma.uses_vcc, 1
        .set .Lk_f32_fma.uses_flat_scratch, 0
        .set .Lk_f32_fma.has_dyn_sized_stack, 0
        .set .Lk_f32_fma.has_recursion, 0
        .set .Lk_f32_fma.has_indirect_call, 0
        .protected      k_bf16_max
        .globl  k_bf16_max
        .p2align        8
        .type   k_bf16_max,@function
k_bf16_max:
        s_load_b128 s[4:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        v_mov_b16_e32 v6.l, 0
        s_load_b64 s[0:1], s[0:1], 0x10
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_lshlrev_b64 v[0:1], 1, v[0:1]
        v_mov_b32_e32 v7, v6
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v2, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v3, null, s5, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s6, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s7, v1, vcc_lo
        global_load_d16_hi_b16 v7, v[2:3], off
        global_load_d16_hi_b16 v6, v[4:5], off
        s_waitcnt vmcnt(0)
        v_max_f32_e32 v2, v7, v6
        v_bfe_u32 v3, v2, 16, 1
        v_or_b32_e32 v4, 0x400000, v2
        v_cmp_u_f32_e32 vcc_lo, v2, v2
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v3, v3, v2, 0x7fff
        v_cndmask_b32_e32 v2, v3, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_d16_hi_b16 v[0:1], v2, off
        s_endpgm
.Lfunc_end5:
        .size   k_bf16_max, .Lfunc_end5-k_bf16_max
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_max
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_max.num_vgpr, 8
        .set .Lk_bf16_max.num_agpr, 0
        .set .Lk_bf16_max.numbered_sgpr, 16
        .set .Lk_bf16_max.num_named_barrier, 0
        .set .Lk_bf16_max.private_seg_size, 0
        .set .Lk_bf16_max.uses_vcc, 1
        .set .Lk_bf16_max.uses_flat_scratch, 0
        .set .Lk_bf16_max.has_dyn_sized_stack, 0
        .set .Lk_bf16_max.has_recursion, 0
        .set .Lk_bf16_max.has_indirect_call, 0
        .protected      k_bf16_lt
        .globl  k_bf16_lt
        .p2align        8
        .type   k_bf16_lt,@function
k_bf16_lt:
        s_load_b128 s[4:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        v_mov_b16_e32 v6.l, 0
        s_load_b64 s[0:1], s[0:1], 0x10
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_lshlrev_b64 v[2:3], 1, v[0:1]
        v_mov_b32_e32 v7, v6
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v4, vcc_lo, s4, v2
        v_add_co_ci_u32_e64 v5, null, s5, v3, vcc_lo
        v_add_co_u32 v2, vcc_lo, s6, v2
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s7, v3, vcc_lo
        global_load_d16_hi_b16 v7, v[4:5], off
        global_load_d16_hi_b16 v6, v[2:3], off
        s_waitcnt vmcnt(0)
        v_cmp_lt_f32_e32 vcc_lo, v7, v6
        v_cndmask_b32_e64 v2, 0, 1, vcc_lo
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_b32 v[0:1], v2, off
        s_endpgm
.Lfunc_end6:
        .size   k_bf16_lt, .Lfunc_end6-k_bf16_lt
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_lt
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_lt.num_vgpr, 8
        .set .Lk_bf16_lt.num_agpr, 0
        .set .Lk_bf16_lt.numbered_sgpr, 16
        .set .Lk_bf16_lt.num_named_barrier, 0
        .set .Lk_bf16_lt.private_seg_size, 0
        .set .Lk_bf16_lt.uses_vcc, 1
        .set .Lk_bf16_lt.uses_flat_scratch, 0
        .set .Lk_bf16_lt.has_dyn_sized_stack, 0
        .set .Lk_bf16_lt.has_recursion, 0
        .set .Lk_bf16_lt.has_indirect_call, 0
        .protected      k_bf16_neg
        .globl  k_bf16_neg
        .p2align        8
        .type   k_bf16_neg,@function
k_bf16_neg:
        s_load_b128 s[0:3], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[1:2], 1, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v3, vcc_lo, s0, v1
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v4, null, s1, v2, vcc_lo
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_d16_b16 v0, v[3:4], off
        s_waitcnt vmcnt(0)
        v_xor_b16 v0.l, 0x8000, v0.l
        global_store_b16 v[1:2], v0, off
        s_endpgm
.Lfunc_end7:
        .size   k_bf16_neg, .Lfunc_end7-k_bf16_neg
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_neg
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 5
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 1
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_neg.num_vgpr, 5
        .set .Lk_bf16_neg.num_agpr, 0
        .set .Lk_bf16_neg.numbered_sgpr, 16
        .set .Lk_bf16_neg.num_named_barrier, 0
        .set .Lk_bf16_neg.private_seg_size, 0
        .set .Lk_bf16_neg.uses_vcc, 1
        .set .Lk_bf16_neg.uses_flat_scratch, 0
        .set .Lk_bf16_neg.has_dyn_sized_stack, 0
        .set .Lk_bf16_neg.has_recursion, 0
        .set .Lk_bf16_neg.has_indirect_call, 0
        .protected      k_bf16_to_f32
        .globl  k_bf16_to_f32
        .p2align        8
        .type   k_bf16_to_f32,@function
k_bf16_to_f32:
        s_load_b128 s[0:3], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[2:3], 1, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v2
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
        global_load_u16 v2, v[2:3], off
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v2, 16, v2
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s2, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_b32 v[0:1], v2, off
        s_endpgm
.Lfunc_end8:
        .size   k_bf16_to_f32, .Lfunc_end8-k_bf16_to_f32
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_to_f32
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 4
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 1
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_to_f32.num_vgpr, 4
        .set .Lk_bf16_to_f32.num_agpr, 0
        .set .Lk_bf16_to_f32.numbered_sgpr, 16
        .set .Lk_bf16_to_f32.num_named_barrier, 0
        .set .Lk_bf16_to_f32.private_seg_size, 0
        .set .Lk_bf16_to_f32.uses_vcc, 1
        .set .Lk_bf16_to_f32.uses_flat_scratch, 0
        .set .Lk_bf16_to_f32.has_dyn_sized_stack, 0
        .set .Lk_bf16_to_f32.has_recursion, 0
        .set .Lk_bf16_to_f32.has_indirect_call, 0
        .protected      k_bf162_fma
        .globl  k_bf162_fma
        .p2align        8
        .type   k_bf162_fma,@function
k_bf162_fma:
        s_load_b256 s[0:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s2, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s3, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        v_add_co_u32 v6, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v7, null, s1, v1, vcc_lo
        global_load_b32 v4, v[4:5], off
        global_load_b32 v2, v[2:3], off
        global_load_b32 v3, v[6:7], off
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v6, 16, v2
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v7, 16, v3
        v_and_b32_e32 v2, 0xffff0000, v2
        v_and_b32_e32 v3, 0xffff0000, v3
        v_lshlrev_b32_e32 v5, 16, v4
        v_and_b32_e32 v4, 0xffff0000, v4
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_3)
        v_fmac_f32_e32 v4, v3, v2
        v_fmac_f32_e32 v5, v7, v6
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_bfe_u32 v3, v4, 16, 1
        v_bfe_u32 v2, v5, 16, 1
        v_or_b32_e32 v6, 0x400000, v5
        v_cmp_u_f32_e32 vcc_lo, v5, v5
        v_or_b32_e32 v7, 0x400000, v4
        v_add3_u32 v3, v3, v4, 0x7fff
        v_add3_u32 v2, v2, v5, 0x7fff
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_4)
        v_cndmask_b32_e32 v2, v2, v6, vcc_lo
        v_cmp_u_f32_e32 vcc_lo, v4, v4
        v_cndmask_b32_e32 v3, v3, v7, vcc_lo
        v_add_co_u32 v0, vcc_lo, s6, v0
        s_delay_alu instid0(VALU_DEP_4)
        v_mov_b16_e32 v3.l, v2.h
        v_add_co_ci_u32_e64 v1, null, s7, v1, vcc_lo
        global_store_b32 v[0:1], v3, off
        s_endpgm
.Lfunc_end9:
        .size   k_bf162_fma, .Lfunc_end9-k_bf162_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf162_fma
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 3
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf162_fma.num_vgpr, 8
        .set .Lk_bf162_fma.num_agpr, 0
        .set .Lk_bf162_fma.numbered_sgpr, 16
        .set .Lk_bf162_fma.num_named_barrier, 0
        .set .Lk_bf162_fma.private_seg_size, 0
        .set .Lk_bf162_fma.uses_vcc, 1
        .set .Lk_bf162_fma.uses_flat_scratch, 0
        .set .Lk_bf162_fma.has_dyn_sized_stack, 0
        .set .Lk_bf162_fma.has_recursion, 0
        .set .Lk_bf162_fma.has_indirect_call, 0
        .protected      k_bf162_add
        .globl  k_bf162_add
        .p2align        8
        .type   k_bf162_add,@function
k_bf162_add:
        s_load_b128 s[4:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_load_b64 s[0:1], s[0:1], 0x10
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s6, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s7, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s4, v0
        v_add_co_ci_u32_e64 v5, null, s5, v1, vcc_lo
        global_load_b32 v2, v[2:3], off
        global_load_b32 v3, v[4:5], off
        s_waitcnt vmcnt(1)
        v_lshlrev_b32_e32 v4, 16, v2
        v_and_b32_e32 v2, 0xffff0000, v2
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v5, 16, v3
        v_and_b32_e32 v3, 0xffff0000, v3
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_3)
        v_add_f32_e32 v2, v3, v2
        v_add_f32_e32 v4, v5, v4
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_bfe_u32 v5, v2, 16, 1
        v_bfe_u32 v3, v4, 16, 1
        v_or_b32_e32 v6, 0x400000, v4
        v_cmp_u_f32_e32 vcc_lo, v4, v4
        v_or_b32_e32 v7, 0x400000, v2
        v_add3_u32 v5, v5, v2, 0x7fff
        v_add3_u32 v3, v3, v4, 0x7fff
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_4)
        v_cndmask_b32_e32 v3, v3, v6, vcc_lo
        v_cmp_u_f32_e32 vcc_lo, v2, v2
        v_cndmask_b32_e32 v2, v5, v7, vcc_lo
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_4)
        v_mov_b16_e32 v2.l, v3.h
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_b32 v[0:1], v2, off
        s_endpgm
.Lfunc_end10:
        .size   k_bf162_add, .Lfunc_end10-k_bf162_add
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf162_add
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf162_add.num_vgpr, 8
        .set .Lk_bf162_add.num_agpr, 0
        .set .Lk_bf162_add.numbered_sgpr, 16
        .set .Lk_bf162_add.num_named_barrier, 0
        .set .Lk_bf162_add.private_seg_size, 0
        .set .Lk_bf162_add.uses_vcc, 1
        .set .Lk_bf162_add.uses_flat_scratch, 0
        .set .Lk_bf162_add.has_dyn_sized_stack, 0
        .set .Lk_bf162_add.has_recursion, 0
        .set .Lk_bf162_add.has_indirect_call, 0
        .protected      k_h2_fma
        .globl  k_h2_fma
        .p2align        8
        .type   k_h2_fma,@function
k_h2_fma:
        s_load_b256 s[0:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v5, null, s3, v1, vcc_lo
        v_add_co_u32 v6, vcc_lo, s4, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_4) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v7, null, s5, v1, vcc_lo
        global_load_b32 v2, v[2:3], off
        global_load_b32 v3, v[4:5], off
        global_load_b32 v4, v[6:7], off
        v_add_co_u32 v0, vcc_lo, s6, v0
        v_add_co_ci_u32_e64 v1, null, s7, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_pk_fma_f16 v2, v2, v3, v4
        global_store_b32 v[0:1], v2, off
        s_endpgm
.Lfunc_end11:
        .size   k_h2_fma, .Lfunc_end11-k_h2_fma
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_fma
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 32
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_h2_fma.num_vgpr, 8
        .set .Lk_h2_fma.num_agpr, 0
        .set .Lk_h2_fma.numbered_sgpr, 16
        .set .Lk_h2_fma.num_named_barrier, 0
        .set .Lk_h2_fma.private_seg_size, 0
        .set .Lk_h2_fma.uses_vcc, 1
        .set .Lk_h2_fma.uses_flat_scratch, 0
        .set .Lk_h2_fma.has_dyn_sized_stack, 0
        .set .Lk_h2_fma.has_recursion, 0
        .set .Lk_h2_fma.has_indirect_call, 0
        .protected      k_h2_add
        .globl  k_h2_add
        .p2align        8
        .type   k_h2_add,@function
k_h2_add:
        s_load_b128 s[4:7], s[0:1], 0x0
        v_mov_b32_e32 v1, 0
        v_lshl_or_b32 v0, s15, 8, v0
        s_load_b64 s[0:1], s[0:1], 0x10
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_waitcnt lgkmcnt(0)
        v_add_co_u32 v2, vcc_lo, s4, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_add_co_ci_u32_e64 v3, null, s5, v1, vcc_lo
        v_add_co_u32 v4, vcc_lo, s6, v0
        v_add_co_ci_u32_e64 v5, null, s7, v1, vcc_lo
        global_load_b32 v2, v[2:3], off
        global_load_b32 v3, v[4:5], off
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        s_waitcnt vmcnt(0)
        v_pk_add_f16 v2, v2, v3
        global_store_b32 v[0:1], v2, off
        s_endpgm
.Lfunc_end12:
        .size   k_h2_add, .Lfunc_end12-k_h2_add
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_h2_add
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 24
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 6
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_h2_add.num_vgpr, 6
        .set .Lk_h2_add.num_agpr, 0
        .set .Lk_h2_add.numbered_sgpr, 16
        .set .Lk_h2_add.num_named_barrier, 0
        .set .Lk_h2_add.private_seg_size, 0
        .set .Lk_h2_add.uses_vcc, 1
        .set .Lk_h2_add.uses_flat_scratch, 0
        .set .Lk_h2_add.has_dyn_sized_stack, 0
        .set .Lk_h2_add.has_recursion, 0
        .set .Lk_h2_add.has_indirect_call, 0
        .protected      k_bf16_acc8
        .globl  k_bf16_acc8
        .p2align        8
        .type   k_bf16_acc8,@function
k_bf16_acc8:
        s_load_b128 s[0:3], s[0:1], 0x0
        v_lshl_or_b32 v4, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_mov_b32 v6, 0 :: v_dual_lshlrev_b32 v5, 3, v4
        v_lshlrev_b64 v[0:1], 1, v[5:6]
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_load_b128 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v5, 0xffff0000, v0
        v_lshlrev_b32_e32 v0, 16, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f32_e32 v0, v0, v5
        v_bfe_u32 v5, v0, 16, 1
        v_or_b32_e32 v7, 0x400000, v0
        v_cmp_u_f32_e32 vcc_lo, v0, v0
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v5, v5, v0, 0x7fff
        v_dual_cndmask_b32 v0, v5, v7 :: v_dual_lshlrev_b32 v5, 16, v1
        v_and_b32_e32 v1, 0xffff0000, v1
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_and_b32_e32 v0, 0xffff0000, v0
        v_add_f32_e32 v0, v0, v5
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_3)
        v_bfe_u32 v5, v0, 16, 1
        v_or_b32_e32 v7, 0x400000, v0
        v_cmp_u_f32_e32 vcc_lo, v0, v0
        v_add3_u32 v5, v5, v0, 0x7fff
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_cndmask_b32_e32 v0, v5, v7, vcc_lo
        v_and_b32_e32 v0, 0xffff0000, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f32_e32 v0, v0, v1
        v_bfe_u32 v1, v0, 16, 1
        v_or_b32_e32 v5, 0x400000, v0
        v_cmp_u_f32_e32 vcc_lo, v0, v0
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v1, v1, v0, 0x7fff
        v_dual_cndmask_b32 v0, v1, v5 :: v_dual_lshlrev_b32 v1, 16, v2
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_and_b32_e32 v0, 0xffff0000, v0
        v_add_f32_e32 v0, v0, v1
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_3)
        v_bfe_u32 v1, v0, 16, 1
        v_or_b32_e32 v5, 0x400000, v0
        v_cmp_u_f32_e32 vcc_lo, v0, v0
        v_add3_u32 v1, v1, v0, 0x7fff
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_cndmask_b32 v0, v1, v5 :: v_dual_and_b32 v1, 0xffff0000, v2
        v_dual_mov_b32 v5, v6 :: v_dual_and_b32 v0, 0xffff0000, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f32_e32 v0, v0, v1
        v_bfe_u32 v1, v0, 16, 1
        v_or_b32_e32 v2, 0x400000, v0
        v_cmp_u_f32_e32 vcc_lo, v0, v0
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v1, v1, v0, 0x7fff
        v_dual_cndmask_b32 v0, v1, v2 :: v_dual_lshlrev_b32 v1, 16, v3
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_and_b32_e32 v0, 0xffff0000, v0
        v_add_f32_e32 v0, v0, v1
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_3)
        v_bfe_u32 v1, v0, 16, 1
        v_or_b32_e32 v2, 0x400000, v0
        v_cmp_u_f32_e32 vcc_lo, v0, v0
        v_add3_u32 v1, v1, v0, 0x7fff
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_cndmask_b32 v0, v1, v2 :: v_dual_and_b32 v1, 0xffff0000, v3
        v_and_b32_e32 v0, 0xffff0000, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f32_e32 v2, v0, v1
        v_bfe_u32 v0, v2, 16, 1
        v_or_b32_e32 v3, 0x400000, v2
        v_cmp_u_f32_e32 vcc_lo, v2, v2
        s_delay_alu instid0(VALU_DEP_3) | instskip(SKIP_1) | instid1(VALU_DEP_2)
        v_add3_u32 v6, v0, v2, 0x7fff
        v_lshlrev_b64 v[0:1], 1, v[4:5]
        v_cndmask_b32_e32 v2, v6, v3, vcc_lo
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_d16_hi_b16 v[0:1], v2, off
        s_endpgm
.Lfunc_end13:
        .size   k_bf16_acc8, .Lfunc_end13-k_bf16_acc8
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_bf16_acc8
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 5
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_bf16_acc8.num_vgpr, 8
        .set .Lk_bf16_acc8.num_agpr, 0
        .set .Lk_bf16_acc8.numbered_sgpr, 16
        .set .Lk_bf16_acc8.num_named_barrier, 0
        .set .Lk_bf16_acc8.private_seg_size, 0
        .set .Lk_bf16_acc8.uses_vcc, 1
        .set .Lk_bf16_acc8.uses_flat_scratch, 0
        .set .Lk_bf16_acc8.has_dyn_sized_stack, 0
        .set .Lk_bf16_acc8.has_recursion, 0
        .set .Lk_bf16_acc8.has_indirect_call, 0
        .protected      k_f32acc8_bf16in
        .globl  k_f32acc8_bf16in
        .p2align        8
        .type   k_f32acc8_bf16in,@function
k_f32acc8_bf16in:
        s_load_b128 s[0:3], s[0:1], 0x0
        v_lshl_or_b32 v4, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_mov_b32 v6, 0 :: v_dual_lshlrev_b32 v5, 3, v4
        v_lshlrev_b64 v[0:1], 1, v[5:6]
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_load_b128 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v7, 16, v1
        v_lshlrev_b32_e32 v5, 16, v0
        v_and_b32_e32 v0, 0xffff0000, v0
        v_and_b32_e32 v1, 0xffff0000, v1
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f32_e32 v5, 0, v5
        v_add_f32_e32 v0, v5, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_add_f32 v0, v0, v7 :: v_dual_lshlrev_b32 v5, 16, v2
        v_dual_add_f32 v0, v0, v1 :: v_dual_and_b32 v1, 0xffff0000, v2
        v_lshlrev_b32_e32 v2, 16, v3
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_add_f32 v0, v0, v5 :: v_dual_mov_b32 v5, v6
        v_dual_add_f32 v0, v0, v1 :: v_dual_and_b32 v1, 0xffff0000, v3
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f32_e32 v0, v0, v2
        v_add_f32_e32 v2, v0, v1
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_3)
        v_bfe_u32 v0, v2, 16, 1
        v_or_b32_e32 v3, 0x400000, v2
        v_cmp_u_f32_e32 vcc_lo, v2, v2
        v_add3_u32 v6, v0, v2, 0x7fff
        v_lshlrev_b64 v[0:1], 1, v[4:5]
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_cndmask_b32_e32 v2, v6, v3, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        global_store_d16_hi_b16 v[0:1], v2, off
        s_endpgm
.Lfunc_end14:
        .size   k_f32acc8_bf16in, .Lfunc_end14-k_f32acc8_bf16in
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_f32acc8_bf16in
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_f32acc8_bf16in.num_vgpr, 8
        .set .Lk_f32acc8_bf16in.num_agpr, 0
        .set .Lk_f32acc8_bf16in.numbered_sgpr, 16
        .set .Lk_f32acc8_bf16in.num_named_barrier, 0
        .set .Lk_f32acc8_bf16in.private_seg_size, 0
        .set .Lk_f32acc8_bf16in.uses_vcc, 1
        .set .Lk_f32acc8_bf16in.uses_flat_scratch, 0
        .set .Lk_f32acc8_bf16in.has_dyn_sized_stack, 0
        .set .Lk_f32acc8_bf16in.has_recursion, 0
        .set .Lk_f32acc8_bf16in.has_indirect_call, 0
        .protected      k_f16_acc8
        .globl  k_f16_acc8
        .p2align        8
        .type   k_f16_acc8,@function
k_f16_acc8:
        s_load_b128 s[0:3], s[0:1], 0x0
        v_lshl_or_b32 v4, s15, 8, v0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_mov_b32 v6, 0 :: v_dual_lshlrev_b32 v5, 3, v4
        v_lshlrev_b64 v[0:1], 1, v[5:6]
        v_mov_b32_e32 v5, v6
        s_waitcnt lgkmcnt(0)
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v0, vcc_lo, s0, v0
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_load_b128 v[0:3], v[0:1], off
        s_waitcnt vmcnt(0)
        v_add_f16_e32 v0.l, v0.l, v0.h
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f16_e32 v0.l, v0.l, v1.l
        v_add_f16_e32 v0.l, v0.l, v1.h
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_f16_e32 v0.l, v0.l, v2.l
        v_add_f16_e32 v0.l, v0.l, v2.h
        v_lshlrev_b64 v[1:2], 1, v[4:5]
        s_delay_alu instid0(VALU_DEP_2) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_add_f16_e32 v0.l, v0.l, v3.l
        v_add_co_u32 v1, vcc_lo, s2, v1
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_3)
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        v_add_f16_e32 v0.l, v0.l, v3.h
        global_store_b16 v[1:2], v0, off
        s_endpgm
.Lfunc_end15:
        .size   k_f16_acc8, .Lfunc_end15-k_f16_acc8
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_f16_acc8
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 16
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 7
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_f16_acc8.num_vgpr, 7
        .set .Lk_f16_acc8.num_agpr, 0
        .set .Lk_f16_acc8.numbered_sgpr, 16
        .set .Lk_f16_acc8.num_named_barrier, 0
        .set .Lk_f16_acc8.private_seg_size, 0
        .set .Lk_f16_acc8.uses_vcc, 1
        .set .Lk_f16_acc8.uses_flat_scratch, 0
        .set .Lk_f16_acc8.has_dyn_sized_stack, 0
        .set .Lk_f16_acc8.has_recursion, 0
        .set .Lk_f16_acc8.has_indirect_call, 0
        .protected      k_gemv_bf16
        .globl  k_gemv_bf16
        .p2align        8
        .type   k_gemv_bf16,@function
k_gemv_bf16:
        s_clause 0x2
        s_load_b32 s2, s[0:1], 0x18
        s_load_b128 s[4:7], s[0:1], 0x0
        s_load_b64 s[0:1], s[0:1], 0x10
        v_lshl_or_b32 v0, s15, 8, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_lt_i32 s2, 1
        s_cbranch_scc1 .LBB16_3
        v_mov_b32_e32 v2, 0
        v_mul_lo_u32 v1, s2, v0
        s_add_u32 s3, s6, 8
        s_addc_u32 s6, s7, 0
        s_delay_alu instid0(VALU_DEP_2)
        v_mov_b32_e32 v3, v2
.LBB16_2:
        s_delay_alu instid0(VALU_DEP_2)
        v_lshlrev_b64 v[4:5], 4, v[1:2]
        s_add_u32 s8, s3, -8
        s_addc_u32 s9, s6, -1
        v_add_nc_u32_e32 v1, 1, v1
        s_load_b128 s[8:11], s[8:9], 0x0
        s_add_i32 s2, s2, -1
        v_add_co_u32 v4, vcc_lo, s4, v4
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s5, v5, vcc_lo
        global_load_b128 v[4:7], v[4:5], off
        s_waitcnt lgkmcnt(0)
        s_lshl_b32 s7, s8, 16
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v8, 16, v4
        v_and_b32_e32 v4, 0xffff0000, v4
        s_delay_alu instid0(VALU_DEP_2)
        v_dual_fmac_f32 v3, s7, v8 :: v_dual_lshlrev_b32 v8, 16, v5
        s_and_b32 s7, s8, 0xffff0000
        s_delay_alu instid0(VALU_DEP_1) | instid1(SALU_CYCLE_1)
        v_dual_fmac_f32 v3, s7, v4 :: v_dual_and_b32 v4, 0xffff0000, v5
        s_lshl_b32 s7, s9, 16
        v_lshlrev_b32_e32 v5, 16, v6
        s_delay_alu instid0(VALU_DEP_2)
        v_fmac_f32_e32 v3, s7, v8
        s_and_b32 s7, s9, 0xffff0000
        s_delay_alu instid0(VALU_DEP_1) | instid1(SALU_CYCLE_1)
        v_fmac_f32_e32 v3, s7, v4
        s_lshl_b32 s7, s10, 16
        s_delay_alu instid0(VALU_DEP_1) | instid1(SALU_CYCLE_1)
        v_dual_fmac_f32 v3, s7, v5 :: v_dual_and_b32 v4, 0xffff0000, v6
        s_and_b32 s7, s10, 0xffff0000
        v_lshlrev_b32_e32 v5, 16, v7
        s_delay_alu instid0(VALU_DEP_2)
        v_fmac_f32_e32 v3, s7, v4
        s_lshl_b32 s7, s11, 16
        s_delay_alu instid0(VALU_DEP_1) | instid1(SALU_CYCLE_1)
        v_dual_fmac_f32 v3, s7, v5 :: v_dual_and_b32 v4, 0xffff0000, v7
        s_and_b32 s7, s11, 0xffff0000
        s_add_u32 s3, s3, 16
        s_addc_u32 s6, s6, 0
        s_cmp_eq_u32 s2, 0
        v_fmac_f32_e32 v3, s7, v4
        s_cbranch_scc0 .LBB16_2
        s_branch .LBB16_4
.LBB16_3:
        v_mov_b32_e32 v3, 0
.LBB16_4:
        v_mov_b32_e32 v1, 0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_b32 v[0:1], v3, off
        s_endpgm
.Lfunc_end16:
        .size   k_gemv_bf16, .Lfunc_end16-k_gemv_bf16
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_gemv_bf16
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 9
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 3
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_gemv_bf16.num_vgpr, 9
        .set .Lk_gemv_bf16.num_agpr, 0
        .set .Lk_gemv_bf16.numbered_sgpr, 16
        .set .Lk_gemv_bf16.num_named_barrier, 0
        .set .Lk_gemv_bf16.private_seg_size, 0
        .set .Lk_gemv_bf16.uses_vcc, 1
        .set .Lk_gemv_bf16.uses_flat_scratch, 0
        .set .Lk_gemv_bf16.has_dyn_sized_stack, 0
        .set .Lk_gemv_bf16.has_recursion, 0
        .set .Lk_gemv_bf16.has_indirect_call, 0
        .protected      k_gemv_f16_dot2
        .globl  k_gemv_f16_dot2
        .p2align        8
        .type   k_gemv_f16_dot2,@function
k_gemv_f16_dot2:
        s_clause 0x2
        s_load_b32 s2, s[0:1], 0x18
        s_load_b128 s[4:7], s[0:1], 0x0
        s_load_b64 s[0:1], s[0:1], 0x10
        v_lshl_or_b32 v0, s15, 8, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_lt_i32 s2, 1
        s_cbranch_scc1 .LBB17_3
        v_mov_b32_e32 v2, 0
        v_mul_lo_u32 v1, s2, v0
        s_add_u32 s3, s6, 8
        s_addc_u32 s6, s7, 0
        s_delay_alu instid0(VALU_DEP_2)
        v_mov_b32_e32 v3, v2
        .p2align        6
.LBB17_2:
        s_delay_alu instid0(VALU_DEP_2)
        v_lshlrev_b64 v[4:5], 4, v[1:2]
        s_add_u32 s8, s3, -8
        s_addc_u32 s9, s6, -1
        v_add_nc_u32_e32 v1, 1, v1
        s_load_b128 s[8:11], s[8:9], 0x0
        s_add_i32 s2, s2, -1
        v_add_co_u32 v4, vcc_lo, s4, v4
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s5, v5, vcc_lo
        s_add_u32 s3, s3, 16
        s_addc_u32 s6, s6, 0
        s_cmp_eq_u32 s2, 0
        global_load_b128 v[4:7], v[4:5], off
        s_waitcnt vmcnt(0) lgkmcnt(0)
        v_dot2acc_f32_f16 v3, s8, v4
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dot2acc_f32_f16 v3, s9, v5
        v_dot2acc_f32_f16 v3, s10, v6
        s_delay_alu instid0(VALU_DEP_1)
        v_dot2acc_f32_f16 v3, s11, v7
        s_cbranch_scc0 .LBB17_2
        s_branch .LBB17_4
.LBB17_3:
        v_mov_b32_e32 v3, 0
.LBB17_4:
        v_mov_b32_e32 v1, 0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_b32 v[0:1], v3, off
        s_endpgm
.Lfunc_end17:
        .size   k_gemv_f16_dot2, .Lfunc_end17-k_gemv_f16_dot2
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_gemv_f16_dot2
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_gemv_f16_dot2.num_vgpr, 8
        .set .Lk_gemv_f16_dot2.num_agpr, 0
        .set .Lk_gemv_f16_dot2.numbered_sgpr, 16
        .set .Lk_gemv_f16_dot2.num_named_barrier, 0
        .set .Lk_gemv_f16_dot2.private_seg_size, 0
        .set .Lk_gemv_f16_dot2.uses_vcc, 1
        .set .Lk_gemv_f16_dot2.uses_flat_scratch, 0
        .set .Lk_gemv_f16_dot2.has_dyn_sized_stack, 0
        .set .Lk_gemv_f16_dot2.has_recursion, 0
        .set .Lk_gemv_f16_dot2.has_indirect_call, 0
        .protected      k_gemv_f16_c
        .globl  k_gemv_f16_c
        .p2align        8
        .type   k_gemv_f16_c,@function
k_gemv_f16_c:
        s_clause 0x2
        s_load_b32 s2, s[0:1], 0x18
        s_load_b128 s[4:7], s[0:1], 0x0
        s_load_b64 s[0:1], s[0:1], 0x10
        v_lshl_or_b32 v0, s15, 8, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_lt_i32 s2, 1
        s_cbranch_scc1 .LBB18_3
        v_mov_b32_e32 v2, 0
        v_mul_lo_u32 v1, s2, v0
        s_add_u32 s3, s6, 8
        s_addc_u32 s6, s7, 0
        s_delay_alu instid0(VALU_DEP_2)
        v_mov_b32_e32 v3, v2
        .p2align        6
.LBB18_2:
        s_delay_alu instid0(VALU_DEP_2)
        v_lshlrev_b64 v[4:5], 4, v[1:2]
        s_add_u32 s8, s3, -8
        s_addc_u32 s9, s6, -1
        v_add_nc_u32_e32 v1, 1, v1
        s_load_b128 s[8:11], s[8:9], 0x0
        s_add_i32 s2, s2, -1
        v_add_co_u32 v4, vcc_lo, s4, v4
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s5, v5, vcc_lo
        s_add_u32 s3, s3, 16
        s_addc_u32 s6, s6, 0
        s_cmp_eq_u32 s2, 0
        global_load_b128 v[4:7], v[4:5], off
        s_waitcnt vmcnt(0) lgkmcnt(0)
        v_dot2acc_f32_f16 v3, s8, v4
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dot2acc_f32_f16 v3, s9, v5
        v_dot2acc_f32_f16 v3, s10, v6
        s_delay_alu instid0(VALU_DEP_1)
        v_dot2acc_f32_f16 v3, s11, v7
        s_cbranch_scc0 .LBB18_2
        s_branch .LBB18_4
.LBB18_3:
        v_mov_b32_e32 v3, 0
.LBB18_4:
        v_mov_b32_e32 v1, 0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_b32 v[0:1], v3, off
        s_endpgm
.Lfunc_end18:
        .size   k_gemv_f16_c, .Lfunc_end18-k_gemv_f16_c
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_gemv_f16_c
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_gemv_f16_c.num_vgpr, 8
        .set .Lk_gemv_f16_c.num_agpr, 0
        .set .Lk_gemv_f16_c.numbered_sgpr, 16
        .set .Lk_gemv_f16_c.num_named_barrier, 0
        .set .Lk_gemv_f16_c.private_seg_size, 0
        .set .Lk_gemv_f16_c.uses_vcc, 1
        .set .Lk_gemv_f16_c.uses_flat_scratch, 0
        .set .Lk_gemv_f16_c.has_dyn_sized_stack, 0
        .set .Lk_gemv_f16_c.has_recursion, 0
        .set .Lk_gemv_f16_c.has_indirect_call, 0
        .protected      k_gemv_bf16_bfacc
        .globl  k_gemv_bf16_bfacc
        .p2align        8
        .type   k_gemv_bf16_bfacc,@function
k_gemv_bf16_bfacc:
        s_clause 0x2
        s_load_b32 s10, s[0:1], 0x18
        s_load_b128 s[4:7], s[0:1], 0x0
        s_load_b64 s[8:9], s[0:1], 0x10
        v_lshl_or_b32 v0, s15, 8, v0
        v_mov_b32_e32 v2, 0
        s_waitcnt lgkmcnt(0)
        s_cmp_lt_i32 s10, 1
        s_cbranch_scc1 .LBB19_4
        v_mul_lo_u32 v1, s10, v0
        v_mov_b32_e32 v3, v2
        s_add_u32 s6, s6, 8
        s_addc_u32 s7, s7, 0
.LBB19_2:
        s_delay_alu instid0(VALU_DEP_2)
        v_lshlrev_b64 v[4:5], 4, v[1:2]
        s_add_u32 s0, s6, -8
        s_addc_u32 s1, s7, -1
        v_add_nc_u32_e32 v1, 1, v1
        s_load_b128 s[0:3], s[0:1], 0x0
        s_add_i32 s10, s10, -1
        v_add_co_u32 v4, vcc_lo, s4, v4
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s5, v5, vcc_lo
        global_load_b128 v[4:7], v[4:5], off
        s_waitcnt lgkmcnt(0)
        s_lshl_b32 s11, s0, 16
        s_and_b32 s0, s0, 0xffff0000
        s_waitcnt vmcnt(0)
        v_lshlrev_b32_e32 v9, 16, v4
        v_and_b32_e32 v4, 0xffff0000, v4
        v_lshlrev_b32_e32 v8, 16, v3
        v_and_b32_e32 v3, 0xffff0000, v3
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_1) | instid1(VALU_DEP_1)
        v_dual_fmac_f32 v3, s0, v4 :: v_dual_fmac_f32 v8, s11, v9
        s_lshl_b32 s0, s1, 16
        v_bfe_u32 v9, v3, 16, 1
        s_delay_alu instid0(VALU_DEP_2)
        v_bfe_u32 v4, v8, 16, 1
        v_or_b32_e32 v10, 0x400000, v8
        v_cmp_u_f32_e32 vcc_lo, v8, v8
        v_or_b32_e32 v11, 0x400000, v3
        v_add3_u32 v9, v9, v3, 0x7fff
        v_add3_u32 v4, v4, v8, 0x7fff
        v_lshlrev_b32_e32 v8, 16, v5
        s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_2) | instid1(VALU_DEP_1)
        v_dual_cndmask_b32 v4, v4, v10 :: v_dual_and_b32 v5, 0xffff0000, v5
        v_cmp_u_f32_e32 vcc_lo, v3, v3
        v_cndmask_b32_e32 v3, v9, v11, vcc_lo
        v_and_b32_e32 v3, 0xffff0000, v3
        s_delay_alu instid0(VALU_DEP_4) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_and_b32_e32 v4, 0xffff0000, v4
        v_fmac_f32_e32 v4, s0, v8
        s_and_b32 s0, s1, 0xffff0000
        s_delay_alu instid0(VALU_DEP_3) | instid1(SALU_CYCLE_1)
        v_fmac_f32_e32 v3, s0, v5
        s_lshl_b32 s0, s2, 16
        s_delay_alu instid0(VALU_DEP_2)
        v_bfe_u32 v5, v4, 16, 1
        v_or_b32_e32 v9, 0x400000, v4
        v_cmp_u_f32_e32 vcc_lo, v4, v4
        v_bfe_u32 v8, v3, 16, 1
        v_or_b32_e32 v10, 0x400000, v3
        v_add3_u32 v5, v5, v4, 0x7fff
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_add3_u32 v8, v8, v3, 0x7fff
        v_cndmask_b32_e32 v4, v5, v9, vcc_lo
        v_cmp_u_f32_e32 vcc_lo, v3, v3
        v_lshlrev_b32_e32 v5, 16, v6
        v_and_b32_e32 v6, 0xffff0000, v6
        s_delay_alu instid0(VALU_DEP_4) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_cndmask_b32 v3, v8, v10 :: v_dual_and_b32 v4, 0xffff0000, v4
        v_dual_fmac_f32 v4, s0, v5 :: v_dual_and_b32 v3, 0xffff0000, v3
        s_and_b32 s0, s2, 0xffff0000
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_2)
        v_bfe_u32 v5, v4, 16, 1
        v_fmac_f32_e32 v3, s0, v6
        v_or_b32_e32 v8, 0x400000, v4
        v_cmp_u_f32_e32 vcc_lo, v4, v4
        s_lshl_b32 s0, s3, 16
        v_add3_u32 v5, v5, v4, 0x7fff
        v_bfe_u32 v6, v3, 16, 1
        v_or_b32_e32 v9, 0x400000, v3
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_3)
        v_dual_cndmask_b32 v4, v5, v8 :: v_dual_lshlrev_b32 v5, 16, v7
        v_add3_u32 v6, v6, v3, 0x7fff
        v_cmp_u_f32_e32 vcc_lo, v3, v3
        s_delay_alu instid0(VALU_DEP_2) | instskip(SKIP_1) | instid1(VALU_DEP_2)
        v_dual_cndmask_b32 v3, v6, v9 :: v_dual_and_b32 v4, 0xffff0000, v4
        v_and_b32_e32 v6, 0xffff0000, v7
        v_fmac_f32_e32 v4, s0, v5
        s_and_b32 s0, s3, 0xffff0000
        s_add_u32 s6, s6, 16
        v_and_b32_e32 v3, 0xffff0000, v3
        s_addc_u32 s7, s7, 0
        v_bfe_u32 v5, v4, 16, 1
        v_or_b32_e32 v7, 0x400000, v4
        v_cmp_u_f32_e32 vcc_lo, v4, v4
        s_cmp_eq_u32 s10, 0
        s_delay_alu instid0(VALU_DEP_3) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add3_u32 v5, v5, v4, 0x7fff
        v_dual_fmac_f32 v3, s0, v6 :: v_dual_cndmask_b32 v4, v5, v7
        s_delay_alu instid0(VALU_DEP_1) | instskip(SKIP_2) | instid1(VALU_DEP_3)
        v_bfe_u32 v6, v3, 16, 1
        v_or_b32_e32 v8, 0x400000, v3
        v_cmp_u_f32_e32 vcc_lo, v3, v3
        v_add3_u32 v6, v6, v3, 0x7fff
        s_delay_alu instid0(VALU_DEP_1)
        v_cndmask_b32_e32 v3, v6, v8, vcc_lo
        v_mov_b16_e32 v3.l, v4.h
        s_cbranch_scc0 .LBB19_2
        s_delay_alu instid0(VALU_DEP_1)
        v_lshlrev_b32_e32 v4, 16, v3
        v_and_b32_e32 v2, 0xffff0000, v3
        s_branch .LBB19_5
.LBB19_4:
        v_mov_b32_e32 v4, 0
.LBB19_5:
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dual_mov_b32 v1, 0 :: v_dual_add_f32 v2, v4, v2
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_add_co_u32 v0, vcc_lo, s8, v0
        v_add_co_ci_u32_e64 v1, null, s9, v1, vcc_lo
        global_store_b32 v[0:1], v2, off
        s_endpgm
.Lfunc_end19:
        .size   k_gemv_bf16_bfacc, .Lfunc_end19-k_gemv_bf16_bfacc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_gemv_bf16_bfacc
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 12
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 7
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_gemv_bf16_bfacc.num_vgpr, 12
        .set .Lk_gemv_bf16_bfacc.num_agpr, 0
        .set .Lk_gemv_bf16_bfacc.numbered_sgpr, 16
        .set .Lk_gemv_bf16_bfacc.num_named_barrier, 0
        .set .Lk_gemv_bf16_bfacc.private_seg_size, 0
        .set .Lk_gemv_bf16_bfacc.uses_vcc, 1
        .set .Lk_gemv_bf16_bfacc.uses_flat_scratch, 0
        .set .Lk_gemv_bf16_bfacc.has_dyn_sized_stack, 0
        .set .Lk_gemv_bf16_bfacc.has_recursion, 0
        .set .Lk_gemv_bf16_bfacc.has_indirect_call, 0
        .protected      k_gemv_bf16_dot2
        .globl  k_gemv_bf16_dot2
        .p2align        8
        .type   k_gemv_bf16_dot2,@function
k_gemv_bf16_dot2:
        s_clause 0x2
        s_load_b32 s2, s[0:1], 0x18
        s_load_b128 s[4:7], s[0:1], 0x0
        s_load_b64 s[0:1], s[0:1], 0x10
        v_lshl_or_b32 v0, s15, 8, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_lt_i32 s2, 1
        s_cbranch_scc1 .LBB20_3
        v_mov_b32_e32 v2, 0
        v_mul_lo_u32 v1, s2, v0
        s_add_u32 s3, s6, 8
        s_addc_u32 s6, s7, 0
        s_delay_alu instid0(VALU_DEP_2)
        v_mov_b32_e32 v3, v2
        .p2align        6
.LBB20_2:
        s_delay_alu instid0(VALU_DEP_2)
        v_lshlrev_b64 v[4:5], 4, v[1:2]
        s_add_u32 s8, s3, -8
        s_addc_u32 s9, s6, -1
        v_add_nc_u32_e32 v1, 1, v1
        s_load_b128 s[8:11], s[8:9], 0x0
        s_add_i32 s2, s2, -1
        v_add_co_u32 v4, vcc_lo, s4, v4
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v5, null, s5, v5, vcc_lo
        s_add_u32 s3, s3, 16
        s_addc_u32 s6, s6, 0
        s_cmp_eq_u32 s2, 0
        global_load_b128 v[4:7], v[4:5], off
        s_waitcnt vmcnt(0) lgkmcnt(0)
        v_dot2_f32_bf16 v3, v4, s8, v3
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_dot2_f32_bf16 v3, v5, s9, v3
        v_dot2_f32_bf16 v3, v6, s10, v3
        s_delay_alu instid0(VALU_DEP_1)
        v_dot2_f32_bf16 v3, v7, s11, v3
        s_cbranch_scc0 .LBB20_2
        s_branch .LBB20_4
.LBB20_3:
        v_mov_b32_e32 v3, 0
.LBB20_4:
        v_mov_b32_e32 v1, 0
        s_delay_alu instid0(VALU_DEP_1) | instskip(NEXT) | instid1(VALU_DEP_1)
        v_lshlrev_b64 v[0:1], 2, v[0:1]
        v_add_co_u32 v0, vcc_lo, s0, v0
        s_delay_alu instid0(VALU_DEP_1)
        v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
        global_store_b32 v[0:1], v3, off
        s_endpgm
.Lfunc_end20:
        .size   k_gemv_bf16_dot2, .Lfunc_end20-k_gemv_bf16_dot2
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_gemv_bf16_dot2
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 28
                .amdhsa_user_sgpr_count 15
                .amdhsa_user_sgpr_dispatch_ptr 0
                .amdhsa_user_sgpr_queue_ptr 0
                .amdhsa_user_sgpr_kernarg_segment_ptr 1
                .amdhsa_user_sgpr_dispatch_id 0
                .amdhsa_user_sgpr_private_segment_size 0
                .amdhsa_wavefront_size32 1
                .amdhsa_uses_dynamic_stack 0
                .amdhsa_enable_private_segment 0
                .amdhsa_system_sgpr_workgroup_id_x 1
                .amdhsa_system_sgpr_workgroup_id_y 0
                .amdhsa_system_sgpr_workgroup_id_z 0
                .amdhsa_system_sgpr_workgroup_info 0
                .amdhsa_system_vgpr_workitem_id 0
                .amdhsa_next_free_vgpr 8
                .amdhsa_next_free_sgpr 16
                .amdhsa_reserve_vcc 1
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
                .amdhsa_inst_pref_size 2
                .amdhsa_exception_fp_ieee_invalid_op 0
                .amdhsa_exception_fp_denorm_src 0
                .amdhsa_exception_fp_ieee_div_zero 0
                .amdhsa_exception_fp_ieee_overflow 0
                .amdhsa_exception_fp_ieee_underflow 0
                .amdhsa_exception_fp_ieee_inexact 0
                .amdhsa_exception_int_div_zero 0
        .end_amdhsa_kernel
        .text

        .set .Lk_gemv_bf16_dot2.num_vgpr, 8
        .set .Lk_gemv_bf16_dot2.num_agpr, 0
        .set .Lk_gemv_bf16_dot2.numbered_sgpr, 16
        .set .Lk_gemv_bf16_dot2.num_named_barrier, 0
        .set .Lk_gemv_bf16_dot2.private_seg_size, 0
        .set .Lk_gemv_bf16_dot2.uses_vcc, 1
        .set .Lk_gemv_bf16_dot2.uses_flat_scratch, 0
        .set .Lk_gemv_bf16_dot2.has_dyn_sized_stack, 0
        .set .Lk_gemv_bf16_dot2.has_recursion, 0
        .set .Lk_gemv_bf16_dot2.has_indirect_call, 0
        .p2alignl 7, 3214868480
        .fill 96, 4, 3214868480
        .section        .AMDGPU.gpr_maximums,"",@progbits
        .set amdgpu.max_num_vgpr, 0
        .set amdgpu.max_num_agpr, 0
        .set amdgpu.max_num_sgpr, 0
        .set amdgpu.max_num_named_barrier, 0
        .text
        .type   __hip_cuid_296e06bc19a7813d,@object
        .section        .bss,"aw",@nobits
        .globl  __hip_cuid_296e06bc19a7813d
__hip_cuid_296e06bc19a7813d:
        .byte   0
        .size   __hip_cuid_296e06bc19a7813d, 1

        .ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
        .section        ".note.GNU-stack","",@progbits
        .addrsig
        .addrsig_sym __hip_cuid_296e06bc19a7813d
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
.name:           k_bf16_add
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_add.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           k_bf16_mul
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_mul.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
      - .actual_access:  read_only
.address_space:  global
.name:           c.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_bf16_fma
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     11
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
      - .actual_access:  read_only
.address_space:  global
.name:           c.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_f16_fma
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_f16_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
      - .actual_access:  read_only
.address_space:  global
.name:           c.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_f32_fma
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_f32_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           k_bf16_max
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_max.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           k_bf16_lt
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_lt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_bf16_neg
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_neg.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_bf16_to_f32
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_to_f32.kd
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
      - .actual_access:  read_only
.address_space:  global
.name:           c.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_bf162_fma
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf162_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           k_bf162_add
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf162_add.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
      - .actual_access:  read_only
.address_space:  global
.name:           c.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 256
.name:           k_h2_fma
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_h2_fma.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           k_h2_add
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_h2_add.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_bf16_acc8
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_bf16_acc8.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_f32acc8_bf16in
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_f32acc8_bf16in.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k_f16_acc8
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_f16_acc8.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           w.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_gemv_bf16
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_gemv_bf16.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           w.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_gemv_f16_dot2
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_gemv_f16_dot2.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           w.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_gemv_f16_c
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_gemv_f16_c.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           w.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_gemv_bf16_bfacc
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_gemv_bf16_bfacc.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     12
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           w.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           x.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           y.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         24
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 28
.max_flat_workgroup_size: 256
.name:           k_gemv_bf16_dot2
.private_segment_fixed_size: 0
.sgpr_count:     18
.sgpr_spill_count: 0
.symbol:         k_gemv_bf16_dot2.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1100
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata