        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      _Z9k_u32_mulPjPKjS1_
        .globl  _Z9k_u32_mulPjPKjS1_
        .p2align        8
        .type   _Z9k_u32_mulPjPKjS1_,@function
_Z9k_u32_mulPjPKjS1_:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x1
        global_load_dword v1, v0, s[2:3]
        global_load_dword v2, v0, s[4:5]
        s_waitcnt vmcnt(0)
        v_mul_lo_u32 v1, v2, v1
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end0:
        .size   _Z9k_u32_mulPjPKjS1_, .Lfunc_end0-_Z9k_u32_mulPjPKjS1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z9k_u32_mulPjPKjS1_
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
                .amdhsa_next_free_vgpr 3
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z9k_u32_mulPjPKjS1_.num_vgpr, 3
        .set .L_Z9k_u32_mulPjPKjS1_.num_agpr, 0
        .set .L_Z9k_u32_mulPjPKjS1_.numbered_sgpr, 6
        .set .L_Z9k_u32_mulPjPKjS1_.num_named_barrier, 0
        .set .L_Z9k_u32_mulPjPKjS1_.private_seg_size, 0
        .set .L_Z9k_u32_mulPjPKjS1_.uses_vcc, 0
        .set .L_Z9k_u32_mulPjPKjS1_.uses_flat_scratch, 0
        .set .L_Z9k_u32_mulPjPKjS1_.has_dyn_sized_stack, 0
        .set .L_Z9k_u32_mulPjPKjS1_.has_recursion, 0
        .set .L_Z9k_u32_mulPjPKjS1_.has_indirect_call, 0
        .protected      _Z9k_u32_madPjPKjS1_S1_
        .globl  _Z9k_u32_madPjPKjS1_S1_
        .p2align        8
        .type   _Z9k_u32_madPjPKjS1_S1_,@function
_Z9k_u32_madPjPKjS1_S1_:
        s_load_dwordx8 s[0:7], s[4:5], 0x0
        v_lshlrev_b32_e32 v2, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x2
        global_load_dword v1, v2, s[2:3]
        global_load_dword v3, v2, s[4:5]
        global_load_dword v0, v2, s[6:7]
        s_waitcnt vmcnt(0)
        v_mad_u64_u32 v[0:1], null, v3, v1, v[0:1]
        global_store_dword v2, v0, s[0:1]
        s_endpgm
.Lfunc_end1:
        .size   _Z9k_u32_madPjPKjS1_S1_, .Lfunc_end1-_Z9k_u32_madPjPKjS1_S1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z9k_u32_madPjPKjS1_S1_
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
                .amdhsa_next_free_vgpr 4
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z9k_u32_madPjPKjS1_S1_.num_vgpr, 4
        .set .L_Z9k_u32_madPjPKjS1_S1_.num_agpr, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.numbered_sgpr, 8
        .set .L_Z9k_u32_madPjPKjS1_S1_.num_named_barrier, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.private_seg_size, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.uses_vcc, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.uses_flat_scratch, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.has_dyn_sized_stack, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.has_recursion, 0
        .set .L_Z9k_u32_madPjPKjS1_S1_.has_indirect_call, 0
        .protected      _Z13k_tid_mul_argPjj
        .globl  _Z13k_tid_mul_argPjj
        .p2align        8
        .type   _Z13k_tid_mul_argPjj,@function
_Z13k_tid_mul_argPjj:
        s_clause 0x1
        s_load_dword s2, s[4:5], 0x8
        s_load_dwordx2 s[0:1], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mul_lo_u32 v1, s2, v0
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end2:
        .size   _Z13k_tid_mul_argPjj, .Lfunc_end2-_Z13k_tid_mul_argPjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z13k_tid_mul_argPjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 12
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z13k_tid_mul_argPjj.num_vgpr, 2
        .set .L_Z13k_tid_mul_argPjj.num_agpr, 0
        .set .L_Z13k_tid_mul_argPjj.numbered_sgpr, 6
        .set .L_Z13k_tid_mul_argPjj.num_named_barrier, 0
        .set .L_Z13k_tid_mul_argPjj.private_seg_size, 0
        .set .L_Z13k_tid_mul_argPjj.uses_vcc, 0
        .set .L_Z13k_tid_mul_argPjj.uses_flat_scratch, 0
        .set .L_Z13k_tid_mul_argPjj.has_dyn_sized_stack, 0
        .set .L_Z13k_tid_mul_argPjj.has_recursion, 0
        .set .L_Z13k_tid_mul_argPjj.has_indirect_call, 0
        .protected      _Z13k_tid_mad_argPjjj
        .globl  _Z13k_tid_mad_argPjjj
        .p2align        8
        .type   _Z13k_tid_mad_argPjjj,@function
_Z13k_tid_mad_argPjjj:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        s_mov_b32 s4, s3
        v_mad_u64_u32 v[1:2], null, s2, v0, s[4:5]
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end3:
        .size   _Z13k_tid_mad_argPjjj, .Lfunc_end3-_Z13k_tid_mad_argPjjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z13k_tid_mad_argPjjj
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
                .amdhsa_next_free_vgpr 3
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z13k_tid_mad_argPjjj.num_vgpr, 3
        .set .L_Z13k_tid_mad_argPjjj.num_agpr, 0
        .set .L_Z13k_tid_mad_argPjjj.numbered_sgpr, 6
        .set .L_Z13k_tid_mad_argPjjj.num_named_barrier, 0
        .set .L_Z13k_tid_mad_argPjjj.private_seg_size, 0
        .set .L_Z13k_tid_mad_argPjjj.uses_vcc, 0
        .set .L_Z13k_tid_mad_argPjjj.uses_flat_scratch, 0
        .set .L_Z13k_tid_mad_argPjjj.has_dyn_sized_stack, 0
        .set .L_Z13k_tid_mad_argPjjj.has_recursion, 0
        .set .L_Z13k_tid_mad_argPjjj.has_indirect_call, 0
        .protected      _Z20k_tid_mad_arg_assumePjjj
        .globl  _Z20k_tid_mad_arg_assumePjjj
        .p2align        8
        .type   _Z20k_tid_mad_arg_assumePjjj,@function
_Z20k_tid_mad_arg_assumePjjj:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, s2, v0, s3
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end4:
        .size   _Z20k_tid_mad_arg_assumePjjj, .Lfunc_end4-_Z20k_tid_mad_arg_assumePjjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z20k_tid_mad_arg_assumePjjj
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z20k_tid_mad_arg_assumePjjj.num_vgpr, 2
        .set .L_Z20k_tid_mad_arg_assumePjjj.num_agpr, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.numbered_sgpr, 6
        .set .L_Z20k_tid_mad_arg_assumePjjj.num_named_barrier, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.private_seg_size, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.uses_vcc, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.uses_flat_scratch, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.has_dyn_sized_stack, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.has_recursion, 0
        .set .L_Z20k_tid_mad_arg_assumePjjj.has_indirect_call, 0
        .protected      _Z20k_tid_mad_arg_mask24Pjjj
        .globl  _Z20k_tid_mad_arg_mask24Pjjj
        .p2align        8
        .type   _Z20k_tid_mad_arg_mask24Pjjj,@function
_Z20k_tid_mad_arg_mask24Pjjj:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, s2, v0, s3
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end5:
        .size   _Z20k_tid_mad_arg_mask24Pjjj, .Lfunc_end5-_Z20k_tid_mad_arg_mask24Pjjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z20k_tid_mad_arg_mask24Pjjj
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z20k_tid_mad_arg_mask24Pjjj.num_vgpr, 2
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.num_agpr, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.numbered_sgpr, 6
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.num_named_barrier, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.private_seg_size, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.uses_vcc, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.uses_flat_scratch, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.has_dyn_sized_stack, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.has_recursion, 0
        .set .L_Z20k_tid_mad_arg_mask24Pjjj.has_indirect_call, 0
        .protected      _Z17k_tid_mad_u16_argPjtj
        .globl  _Z17k_tid_mad_u16_argPjtj
        .p2align        8
        .type   _Z17k_tid_mad_u16_argPjtj,@function
_Z17k_tid_mad_u16_argPjtj:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        s_and_b32 s2, s2, 0xffff
        v_mul_u32_u24_e32 v1, s2, v0
        v_lshlrev_b32_e32 v0, 2, v0
        v_add_nc_u32_e32 v1, s3, v1
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end6:
        .size   _Z17k_tid_mad_u16_argPjtj, .Lfunc_end6-_Z17k_tid_mad_u16_argPjtj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z17k_tid_mad_u16_argPjtj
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z17k_tid_mad_u16_argPjtj.num_vgpr, 2
        .set .L_Z17k_tid_mad_u16_argPjtj.num_agpr, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.numbered_sgpr, 6
        .set .L_Z17k_tid_mad_u16_argPjtj.num_named_barrier, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.private_seg_size, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.uses_vcc, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.uses_flat_scratch, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.has_dyn_sized_stack, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.has_recursion, 0
        .set .L_Z17k_tid_mad_u16_argPjtj.has_indirect_call, 0
        .protected      _Z20k_tid_mad_u24_intrinPjjj
        .globl  _Z20k_tid_mad_u24_intrinPjjj
        .p2align        8
        .type   _Z20k_tid_mad_u24_intrinPjjj,@function
_Z20k_tid_mad_u24_intrinPjjj:
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, v0, s2, s3
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end7:
        .size   _Z20k_tid_mad_u24_intrinPjjj, .Lfunc_end7-_Z20k_tid_mad_u24_intrinPjjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z20k_tid_mad_u24_intrinPjjj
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z20k_tid_mad_u24_intrinPjjj.num_vgpr, 2
        .set .L_Z20k_tid_mad_u24_intrinPjjj.num_agpr, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.numbered_sgpr, 6
        .set .L_Z20k_tid_mad_u24_intrinPjjj.num_named_barrier, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.private_seg_size, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.uses_vcc, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.uses_flat_scratch, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.has_dyn_sized_stack, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.has_recursion, 0
        .set .L_Z20k_tid_mad_u24_intrinPjjj.has_indirect_call, 0
        .protected      _Z17k_tid_mad_const48Pjj
        .globl  _Z17k_tid_mad_const48Pjj
        .p2align        8
        .type   _Z17k_tid_mad_const48Pjj,@function
_Z17k_tid_mad_const48Pjj:
        s_clause 0x1
        s_load_dword s2, s[4:5], 0x8
        s_load_dwordx2 s[0:1], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, v0, 48, s2
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end8:
        .size   _Z17k_tid_mad_const48Pjj, .Lfunc_end8-_Z17k_tid_mad_const48Pjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z17k_tid_mad_const48Pjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 12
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z17k_tid_mad_const48Pjj.num_vgpr, 2
        .set .L_Z17k_tid_mad_const48Pjj.num_agpr, 0
        .set .L_Z17k_tid_mad_const48Pjj.numbered_sgpr, 6
        .set .L_Z17k_tid_mad_const48Pjj.num_named_barrier, 0
        .set .L_Z17k_tid_mad_const48Pjj.private_seg_size, 0
        .set .L_Z17k_tid_mad_const48Pjj.uses_vcc, 0
        .set .L_Z17k_tid_mad_const48Pjj.uses_flat_scratch, 0
        .set .L_Z17k_tid_mad_const48Pjj.has_dyn_sized_stack, 0
        .set .L_Z17k_tid_mad_const48Pjj.has_recursion, 0
        .set .L_Z17k_tid_mad_const48Pjj.has_indirect_call, 0
        .protected      _Z19k_tid_mad_const1000Pjj
        .globl  _Z19k_tid_mad_const1000Pjj
        .p2align        8
        .type   _Z19k_tid_mad_const1000Pjj,@function
_Z19k_tid_mad_const1000Pjj:
        s_clause 0x1
        s_load_dword s2, s[4:5], 0x8
        s_load_dwordx2 s[0:1], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, 0x3e8, v0, s2
        v_lshlrev_b32_e32 v0, 2, v0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end9:
        .size   _Z19k_tid_mad_const1000Pjj, .Lfunc_end9-_Z19k_tid_mad_const1000Pjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z19k_tid_mad_const1000Pjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 12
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z19k_tid_mad_const1000Pjj.num_vgpr, 2
        .set .L_Z19k_tid_mad_const1000Pjj.num_agpr, 0
        .set .L_Z19k_tid_mad_const1000Pjj.numbered_sgpr, 6
        .set .L_Z19k_tid_mad_const1000Pjj.num_named_barrier, 0
        .set .L_Z19k_tid_mad_const1000Pjj.private_seg_size, 0
        .set .L_Z19k_tid_mad_const1000Pjj.uses_vcc, 0
        .set .L_Z19k_tid_mad_const1000Pjj.uses_flat_scratch, 0
        .set .L_Z19k_tid_mad_const1000Pjj.has_dyn_sized_stack, 0
        .set .L_Z19k_tid_mad_const1000Pjj.has_recursion, 0
        .set .L_Z19k_tid_mad_const1000Pjj.has_indirect_call, 0
        .protected      _Z14k_mask_u24_mulPjPKjS1_
        .globl  _Z14k_mask_u24_mulPjPKjS1_
        .p2align        8
        .type   _Z14k_mask_u24_mulPjPKjS1_,@function
_Z14k_mask_u24_mulPjPKjS1_:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x1
        global_load_dword v1, v0, s[2:3]
        global_load_dword v2, v0, s[4:5]
        s_waitcnt vmcnt(0)
        v_mul_u32_u24_e32 v1, v2, v1
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end10:
        .size   _Z14k_mask_u24_mulPjPKjS1_, .Lfunc_end10-_Z14k_mask_u24_mulPjPKjS1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z14k_mask_u24_mulPjPKjS1_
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
                .amdhsa_next_free_vgpr 3
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z14k_mask_u24_mulPjPKjS1_.num_vgpr, 3
        .set .L_Z14k_mask_u24_mulPjPKjS1_.num_agpr, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.numbered_sgpr, 6
        .set .L_Z14k_mask_u24_mulPjPKjS1_.num_named_barrier, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.private_seg_size, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.uses_vcc, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.uses_flat_scratch, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.has_dyn_sized_stack, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.has_recursion, 0
        .set .L_Z14k_mask_u24_mulPjPKjS1_.has_indirect_call, 0
        .protected      _Z14k_mask_u24_madPjPKjS1_S1_
        .globl  _Z14k_mask_u24_madPjPKjS1_S1_
        .p2align        8
        .type   _Z14k_mask_u24_madPjPKjS1_S1_,@function
_Z14k_mask_u24_madPjPKjS1_S1_:
        s_load_dwordx8 s[0:7], s[4:5], 0x0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x2
        global_load_dword v1, v0, s[2:3]
        global_load_dword v2, v0, s[4:5]
        global_load_dword v3, v0, s[6:7]
        s_waitcnt vmcnt(0)
        v_mad_u32_u24 v1, v2, v1, v3
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end11:
        .size   _Z14k_mask_u24_madPjPKjS1_S1_, .Lfunc_end11-_Z14k_mask_u24_madPjPKjS1_S1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z14k_mask_u24_madPjPKjS1_S1_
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
                .amdhsa_next_free_vgpr 4
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.num_vgpr, 4
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.num_agpr, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.numbered_sgpr, 8
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.num_named_barrier, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.private_seg_size, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.uses_vcc, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.uses_flat_scratch, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.has_dyn_sized_stack, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.has_recursion, 0
        .set .L_Z14k_mask_u24_madPjPKjS1_S1_.has_indirect_call, 0
        .protected      _Z16k_intrin_u24_madPjPKjS1_S1_
        .globl  _Z16k_intrin_u24_madPjPKjS1_S1_
        .p2align        8
        .type   _Z16k_intrin_u24_madPjPKjS1_S1_,@function
_Z16k_intrin_u24_madPjPKjS1_S1_:
        s_load_dwordx8 s[0:7], s[4:5], 0x0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x2
        global_load_dword v1, v0, s[2:3]
        global_load_dword v2, v0, s[4:5]
        global_load_dword v3, v0, s[6:7]
        s_waitcnt vmcnt(0)
        v_mad_u32_u24 v1, v1, v2, v3
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end12:
        .size   _Z16k_intrin_u24_madPjPKjS1_S1_, .Lfunc_end12-_Z16k_intrin_u24_madPjPKjS1_S1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z16k_intrin_u24_madPjPKjS1_S1_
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
                .amdhsa_next_free_vgpr 4
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.num_vgpr, 4
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.num_agpr, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.numbered_sgpr, 8
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.num_named_barrier, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.private_seg_size, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.uses_vcc, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.uses_flat_scratch, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.has_dyn_sized_stack, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.has_recursion, 0
        .set .L_Z16k_intrin_u24_madPjPKjS1_S1_.has_indirect_call, 0
        .protected      _Z15k_shift_i24_madPiPKiS1_S1_
        .globl  _Z15k_shift_i24_madPiPKiS1_S1_
        .p2align        8
        .type   _Z15k_shift_i24_madPiPKiS1_S1_,@function
_Z15k_shift_i24_madPiPKiS1_S1_:
        s_load_dwordx8 s[0:7], s[4:5], 0x0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x2
        global_load_dword v1, v0, s[2:3]
        global_load_dword v2, v0, s[4:5]
        global_load_dword v3, v0, s[6:7]
        s_waitcnt vmcnt(0)
        v_mad_i32_i24 v1, v2, v1, v3
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end13:
        .size   _Z15k_shift_i24_madPiPKiS1_S1_, .Lfunc_end13-_Z15k_shift_i24_madPiPKiS1_S1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z15k_shift_i24_madPiPKiS1_S1_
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
                .amdhsa_next_free_vgpr 4
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.num_vgpr, 4
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.num_agpr, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.numbered_sgpr, 8
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.num_named_barrier, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.private_seg_size, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.uses_vcc, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.uses_flat_scratch, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.has_dyn_sized_stack, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.has_recursion, 0
        .set .L_Z15k_shift_i24_madPiPKiS1_S1_.has_indirect_call, 0
        .protected      _Z16k_intrin_i24_madPiPKiS1_S1_
        .globl  _Z16k_intrin_i24_madPiPKiS1_S1_
        .p2align        8
        .type   _Z16k_intrin_i24_madPiPKiS1_S1_,@function
_Z16k_intrin_i24_madPiPKiS1_S1_:
        s_load_dwordx8 s[0:7], s[4:5], 0x0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x2
        global_load_dword v1, v0, s[2:3]
        global_load_dword v2, v0, s[4:5]
        global_load_dword v3, v0, s[6:7]
        s_waitcnt vmcnt(0)
        v_mad_i32_i24 v1, v1, v2, v3
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end14:
        .size   _Z16k_intrin_i24_madPiPKiS1_S1_, .Lfunc_end14-_Z16k_intrin_i24_madPiPKiS1_S1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z16k_intrin_i24_madPiPKiS1_S1_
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
                .amdhsa_next_free_vgpr 4
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.num_vgpr, 4
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.num_agpr, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.numbered_sgpr, 8
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.num_named_barrier, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.private_seg_size, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.uses_vcc, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.uses_flat_scratch, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.has_dyn_sized_stack, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.has_recursion, 0
        .set .L_Z16k_intrin_i24_madPiPKiS1_S1_.has_indirect_call, 0
        .protected      _Z13k_uniform_mulPjj
        .globl  _Z13k_uniform_mulPjj
        .p2align        8
        .type   _Z13k_uniform_mulPjj,@function
_Z13k_uniform_mulPjj:
        s_clause 0x1
        s_load_dword s2, s[4:5], 0x8
        s_load_dwordx2 s[0:1], s[4:5], 0x0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_mul_i32 s2, s2, s6
        s_add_i32 s2, s2, s7
        v_mov_b32_e32 v1, s2
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end15:
        .size   _Z13k_uniform_mulPjj, .Lfunc_end15-_Z13k_uniform_mulPjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z13k_uniform_mulPjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 12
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z13k_uniform_mulPjj.num_vgpr, 2
        .set .L_Z13k_uniform_mulPjj.num_agpr, 0
        .set .L_Z13k_uniform_mulPjj.numbered_sgpr, 8
        .set .L_Z13k_uniform_mulPjj.num_named_barrier, 0
        .set .L_Z13k_uniform_mulPjj.private_seg_size, 0
        .set .L_Z13k_uniform_mulPjj.uses_vcc, 0
        .set .L_Z13k_uniform_mulPjj.uses_flat_scratch, 0
        .set .L_Z13k_uniform_mulPjj.has_dyn_sized_stack, 0
        .set .L_Z13k_uniform_mulPjj.has_recursion, 0
        .set .L_Z13k_uniform_mulPjj.has_indirect_call, 0
        .protected      _Z20k_uniform_u24_intrinPjj
        .globl  _Z20k_uniform_u24_intrinPjj
        .p2align        8
        .type   _Z20k_uniform_u24_intrinPjj,@function
_Z20k_uniform_u24_intrinPjj:
        s_clause 0x1
        s_load_dword s2, s[4:5], 0x8
        s_load_dwordx2 s[0:1], s[4:5], 0x0
        v_mov_b32_e32 v1, s7
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, s6, s2, v1
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end16:
        .size   _Z20k_uniform_u24_intrinPjj, .Lfunc_end16-_Z20k_uniform_u24_intrinPjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z20k_uniform_u24_intrinPjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 12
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
                .amdhsa_next_free_vgpr 2
                .amdhsa_next_free_sgpr 8
                .amdhsa_reserve_vcc 0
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

        .set .L_Z20k_uniform_u24_intrinPjj.num_vgpr, 2
        .set .L_Z20k_uniform_u24_intrinPjj.num_agpr, 0
        .set .L_Z20k_uniform_u24_intrinPjj.numbered_sgpr, 8
        .set .L_Z20k_uniform_u24_intrinPjj.num_named_barrier, 0
        .set .L_Z20k_uniform_u24_intrinPjj.private_seg_size, 0
        .set .L_Z20k_uniform_u24_intrinPjj.uses_vcc, 0
        .set .L_Z20k_uniform_u24_intrinPjj.uses_flat_scratch, 0
        .set .L_Z20k_uniform_u24_intrinPjj.has_dyn_sized_stack, 0
        .set .L_Z20k_uniform_u24_intrinPjj.has_recursion, 0
        .set .L_Z20k_uniform_u24_intrinPjj.has_indirect_call, 0
        .protected      _Z19k_ptr_u64_u32stridePfPKfjj
        .globl  _Z19k_ptr_u64_u32stridePfPKfjj
        .p2align        8
        .type   _Z19k_ptr_u64_u32stridePfPKfjj,@function
_Z19k_ptr_u64_u32stridePfPKfjj:
        s_clause 0x1
        s_load_dwordx2 s[6:7], s[4:5], 0x10
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_mov_b32 s5, 0
        s_waitcnt lgkmcnt(0)
        v_mad_u64_u32 v[1:2], null, s6, v0, 0
        s_mov_b32 s4, s7
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        s_lshl_b64 s[2:3], s[4:5], 2
        v_add_co_u32 v1, vcc_lo, v1, s2
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v1, v[1:2], off
        s_waitcnt vmcnt(0)
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end17:
        .size   _Z19k_ptr_u64_u32stridePfPKfjj, .Lfunc_end17-_Z19k_ptr_u64_u32stridePfPKfjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z19k_ptr_u64_u32stridePfPKfjj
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
                .amdhsa_next_free_vgpr 3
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

        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.num_vgpr, 3
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.num_agpr, 0
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.numbered_sgpr, 8
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.num_named_barrier, 0
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.private_seg_size, 0
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.uses_vcc, 1
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.uses_flat_scratch, 0
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.has_dyn_sized_stack, 0
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.has_recursion, 0
        .set .L_Z19k_ptr_u64_u32stridePfPKfjj.has_indirect_call, 0
        .protected      _Z19k_ptr_i64_i64stridePfPKfll
        .globl  _Z19k_ptr_i64_i64stridePfPKfll
        .p2align        8
        .type   _Z19k_ptr_i64_i64stridePfPKfll,@function
_Z19k_ptr_i64_i64stridePfPKfll:
        s_load_dwordx8 s[0:7], s[4:5], 0x0
        s_waitcnt lgkmcnt(0)
        v_mad_u64_u32 v[1:2], null, s4, v0, 0
        v_mad_u64_u32 v[2:3], null, s5, v0, v[2:3]
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        s_lshl_b64 s[2:3], s[6:7], 2
        v_add_co_u32 v1, vcc_lo, v1, s2
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v1, v[1:2], off
        s_waitcnt vmcnt(0)
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end18:
        .size   _Z19k_ptr_i64_i64stridePfPKfll, .Lfunc_end18-_Z19k_ptr_i64_i64stridePfPKfll
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z19k_ptr_i64_i64stridePfPKfll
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

        .set .L_Z19k_ptr_i64_i64stridePfPKfll.num_vgpr, 4
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.num_agpr, 0
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.numbered_sgpr, 8
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.num_named_barrier, 0
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.private_seg_size, 0
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.uses_vcc, 1
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.uses_flat_scratch, 0
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.has_dyn_sized_stack, 0
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.has_recursion, 0
        .set .L_Z19k_ptr_i64_i64stridePfPKfll.has_indirect_call, 0
        .protected      _Z16k_ptr_u64_mask24PfPKfjj
        .globl  _Z16k_ptr_u64_mask24PfPKfjj
        .p2align        8
        .type   _Z16k_ptr_u64_mask24PfPKfjj,@function
_Z16k_ptr_u64_mask24PfPKfjj:
        s_clause 0x1
        s_load_dwordx2 s[6:7], s[4:5], 0x10
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_mov_b32 s5, 0
        s_waitcnt lgkmcnt(0)
        v_mul_hi_u32_u24_e32 v2, s6, v0
        v_mul_u32_u24_e32 v1, s6, v0
        s_mov_b32 s4, s7
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        s_lshl_b64 s[2:3], s[4:5], 2
        v_add_co_u32 v1, vcc_lo, v1, s2
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v1, v[1:2], off
        s_waitcnt vmcnt(0)
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end19:
        .size   _Z16k_ptr_u64_mask24PfPKfjj, .Lfunc_end19-_Z16k_ptr_u64_mask24PfPKfjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z16k_ptr_u64_mask24PfPKfjj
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
                .amdhsa_next_free_vgpr 3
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

        .set .L_Z16k_ptr_u64_mask24PfPKfjj.num_vgpr, 3
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.num_agpr, 0
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.numbered_sgpr, 8
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.num_named_barrier, 0
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.private_seg_size, 0
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.uses_vcc, 1
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.uses_flat_scratch, 0
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.has_dyn_sized_stack, 0
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.has_recursion, 0
        .set .L_Z16k_ptr_u64_mask24PfPKfjj.has_indirect_call, 0
        .protected      _Z16k_ptr_u32_u24idxPfPKfjj
        .globl  _Z16k_ptr_u32_u24idxPfPKfjj
        .p2align        8
        .type   _Z16k_ptr_u32_u24idxPfPKfjj,@function
_Z16k_ptr_u32_u24idxPfPKfjj:
        s_clause 0x1
        s_load_dwordx2 s[6:7], s[4:5], 0x10
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v2, 0
        s_waitcnt lgkmcnt(0)
        v_mad_u32_u24 v1, v0, s6, s7
        v_lshlrev_b32_e32 v0, 2, v0
        v_lshlrev_b64 v[1:2], 2, v[1:2]
        v_add_co_u32 v1, vcc_lo, s2, v1
        v_add_co_ci_u32_e64 v2, null, s3, v2, vcc_lo
        global_load_dword v1, v[1:2], off
        s_waitcnt vmcnt(0)
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end20:
        .size   _Z16k_ptr_u32_u24idxPfPKfjj, .Lfunc_end20-_Z16k_ptr_u32_u24idxPfPKfjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z16k_ptr_u32_u24idxPfPKfjj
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
                .amdhsa_next_free_vgpr 3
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

        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.num_vgpr, 3
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.num_agpr, 0
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.numbered_sgpr, 8
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.num_named_barrier, 0
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.private_seg_size, 0
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.uses_vcc, 1
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.uses_flat_scratch, 0
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.has_dyn_sized_stack, 0
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.has_recursion, 0
        .set .L_Z16k_ptr_u32_u24idxPfPKfjj.has_indirect_call, 0
        .protected      _Z9k_u16_mulPtPKtS1_
        .globl  _Z9k_u16_mulPtPKtS1_
        .p2align        8
        .type   _Z9k_u16_mulPtPKtS1_,@function
_Z9k_u16_mulPtPKtS1_:
        s_clause 0x1
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        s_load_dwordx2 s[4:5], s[4:5], 0x10
        v_lshlrev_b32_e32 v0, 1, v0
        s_waitcnt lgkmcnt(0)
        s_clause 0x1
        global_load_ushort v1, v0, s[2:3]
        global_load_ushort v2, v0, s[4:5]
        s_waitcnt vmcnt(0)
        v_mul_lo_u16 v1, v2, v1
        global_store_short v0, v1, s[0:1]
        s_endpgm
.Lfunc_end21:
        .size   _Z9k_u16_mulPtPKtS1_, .Lfunc_end21-_Z9k_u16_mulPtPKtS1_
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z9k_u16_mulPtPKtS1_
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
                .amdhsa_next_free_vgpr 3
                .amdhsa_next_free_sgpr 6
                .amdhsa_reserve_vcc 0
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

        .set .L_Z9k_u16_mulPtPKtS1_.num_vgpr, 3
        .set .L_Z9k_u16_mulPtPKtS1_.num_agpr, 0
        .set .L_Z9k_u16_mulPtPKtS1_.numbered_sgpr, 6
        .set .L_Z9k_u16_mulPtPKtS1_.num_named_barrier, 0
        .set .L_Z9k_u16_mulPtPKtS1_.private_seg_size, 0
        .set .L_Z9k_u16_mulPtPKtS1_.uses_vcc, 0
        .set .L_Z9k_u16_mulPtPKtS1_.uses_flat_scratch, 0
        .set .L_Z9k_u16_mulPtPKtS1_.has_dyn_sized_stack, 0
        .set .L_Z9k_u16_mulPtPKtS1_.has_recursion, 0
        .set .L_Z9k_u16_mulPtPKtS1_.has_indirect_call, 0
        .protected      _Z15k_loop_u32_hashPjPKjj
        .globl  _Z15k_loop_u32_hashPjPKjj
        .p2align        8
        .type   _Z15k_loop_u32_hashPjPKjj,@function
_Z15k_loop_u32_hashPjPKjj:
        s_clause 0x1
        s_load_dword s6, s[4:5], 0x10
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshlrev_b32_e32 v2, 2, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_eq_u32 s6, 0
        s_cbranch_scc1 .LBB22_4
        global_load_dword v0, v2, s[2:3]
        s_mov_b32 s2, 0x8ba0d87a
        s_mov_b32 s3, 0xca4bf6ec
        s_mov_b32 s4, 0x3a2b1aa4
        s_mov_b32 s5, 0x2c62cffc
        s_mov_b32 s7, 0x2eda0edc
        s_mov_b32 s8, 0xe1b87b84
        s_mov_b32 s9, 0x9cad0e84
        s_inst_prefetch 0x1
        .p2align        6
.LBB22_2:
        s_waitcnt vmcnt(0)
        v_mad_u64_u32 v[3:4], null, 0x9e3779, v0, 1
        v_mad_u64_u32 v[4:5], null, v0, s2, 0x85ebcc
        v_mad_u64_u32 v[5:6], null, v0, s3, 0x29921cab
        v_mad_u64_u32 v[6:7], null, v0, s4, 0xffffffff86eaecfd
        v_mad_u64_u32 v[7:8], null, v0, s7, 0xffffffffa4920a56
        s_add_i32 s6, s6, -1
        s_cmp_lg_u32 s6, 0
        v_xor3_b32 v1, v3, v1, v4
        v_mad_u64_u32 v[3:4], null, v0, s5, 0xffffffff91e057d0
        v_xor3_b32 v6, v5, v1, v6
        v_mad_u64_u32 v[4:5], null, v0, s8, 0x567c7f21
        v_mad_u64_u32 v[0:1], null, v0, s9, 0xffffffffbae0d3e9
        v_xor3_b32 v1, v3, v6, v7
        v_xor3_b32 v1, v4, v1, v0
        s_cbranch_scc1 .LBB22_2
        s_inst_prefetch 0x2
        global_store_dword v2, v1, s[0:1]
        s_endpgm
.LBB22_4:
        v_mov_b32_e32 v1, 0
        global_store_dword v2, v1, s[0:1]
        s_endpgm
.Lfunc_end22:
        .size   _Z15k_loop_u32_hashPjPKjj, .Lfunc_end22-_Z15k_loop_u32_hashPjPKjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z15k_loop_u32_hashPjPKjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 20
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
                .amdhsa_reserve_vcc 0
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

        .set .L_Z15k_loop_u32_hashPjPKjj.num_vgpr, 9
        .set .L_Z15k_loop_u32_hashPjPKjj.num_agpr, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.numbered_sgpr, 10
        .set .L_Z15k_loop_u32_hashPjPKjj.num_named_barrier, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.private_seg_size, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.uses_vcc, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.uses_flat_scratch, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.has_dyn_sized_stack, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.has_recursion, 0
        .set .L_Z15k_loop_u32_hashPjPKjj.has_indirect_call, 0
        .protected      _Z22k_loop_u24_intrin_hashPjPKjj
        .globl  _Z22k_loop_u24_intrin_hashPjPKjj
        .p2align        8
        .type   _Z22k_loop_u24_intrin_hashPjPKjj,@function
_Z22k_loop_u24_intrin_hashPjPKjj:
        s_clause 0x1
        s_load_dword s6, s[4:5], 0x10
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_eq_u32 s6, 0
        s_cbranch_scc1 .LBB23_4
        global_load_dword v2, v0, s[2:3]
        s_inst_prefetch 0x1
        .p2align        6
.LBB23_2:
        s_waitcnt vmcnt(0)
        v_mad_u32_u24 v2, 0x9e3779, v2, 1
        s_add_i32 s6, s6, -1
        s_cmp_lg_u32 s6, 0
        v_mad_u32_u24 v3, 0x85ebca, v2, 2
        v_mul_u32_u24_e32 v4, 0xc2b2ae, v3
        v_xor3_b32 v1, v2, v1, v3
        v_or_b32_e32 v4, 3, v4
        v_mad_u32_u24 v5, 0x27d4eb, v4, 4
        v_mad_u32_u24 v6, 0x165667, v5, 5
        v_xor3_b32 v1, v4, v1, v5
        v_mad_u32_u24 v2, 0x94d049, v6, 6
        v_mad_u32_u24 v3, 0x6c6227, v2, 7
        v_xor3_b32 v1, v6, v1, v2
        v_mad_u32_u24 v2, 0x517cc1, v3, 8
        v_xor3_b32 v1, v3, v1, v2
        s_cbranch_scc1 .LBB23_2
        s_inst_prefetch 0x2
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.LBB23_4:
        v_mov_b32_e32 v1, 0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end23:
        .size   _Z22k_loop_u24_intrin_hashPjPKjj, .Lfunc_end23-_Z22k_loop_u24_intrin_hashPjPKjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z22k_loop_u24_intrin_hashPjPKjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 20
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
                .amdhsa_reserve_vcc 0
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

        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.num_vgpr, 7
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.num_agpr, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.numbered_sgpr, 7
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.num_named_barrier, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.private_seg_size, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.uses_vcc, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.uses_flat_scratch, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.has_dyn_sized_stack, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.has_recursion, 0
        .set .L_Z22k_loop_u24_intrin_hashPjPKjj.has_indirect_call, 0
        .protected      _Z18k_loop_mask24_hashPjPKjj
        .globl  _Z18k_loop_mask24_hashPjPKjj
        .p2align        8
        .type   _Z18k_loop_mask24_hashPjPKjj,@function
_Z18k_loop_mask24_hashPjPKjj:
        s_clause 0x1
        s_load_dword s6, s[4:5], 0x10
        s_load_dwordx4 s[0:3], s[4:5], 0x0
        v_mov_b32_e32 v1, 0
        v_lshlrev_b32_e32 v0, 2, v0
        s_waitcnt lgkmcnt(0)
        s_cmp_eq_u32 s6, 0
        s_cbranch_scc1 .LBB24_4
        global_load_dword v2, v0, s[2:3]
        s_inst_prefetch 0x1
        .p2align        6
.LBB24_2:
        s_waitcnt vmcnt(0)
        v_mad_u32_u24 v2, 0x9e3779, v2, 1
        s_add_i32 s6, s6, -1
        s_cmp_lg_u32 s6, 0
        v_mad_u32_u24 v3, 0x85ebca, v2, 2
        v_mul_u32_u24_e32 v4, 0xc2b2ae, v3
        v_xor3_b32 v1, v2, v1, v3
        v_or_b32_e32 v4, 3, v4
        v_mad_u32_u24 v5, 0x27d4eb, v4, 4
        v_mad_u32_u24 v6, 0x165667, v5, 5
        v_xor3_b32 v1, v4, v1, v5
        v_mad_u32_u24 v2, 0x94d049, v6, 6
        v_mad_u32_u24 v3, 0x6c6227, v2, 7
        v_xor3_b32 v1, v6, v1, v2
        v_mad_u32_u24 v2, 0x517cc1, v3, 8
        v_xor3_b32 v1, v3, v1, v2
        s_cbranch_scc1 .LBB24_2
        s_inst_prefetch 0x2
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.LBB24_4:
        v_mov_b32_e32 v1, 0
        global_store_dword v0, v1, s[0:1]
        s_endpgm
.Lfunc_end24:
        .size   _Z18k_loop_mask24_hashPjPKjj, .Lfunc_end24-_Z18k_loop_mask24_hashPjPKjj
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel _Z18k_loop_mask24_hashPjPKjj
                .amdhsa_group_segment_fixed_size 0
                .amdhsa_private_segment_fixed_size 0
                .amdhsa_kernarg_size 20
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
                .amdhsa_reserve_vcc 0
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

        .set .L_Z18k_loop_mask24_hashPjPKjj.num_vgpr, 7
        .set .L_Z18k_loop_mask24_hashPjPKjj.num_agpr, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.numbered_sgpr, 7
        .set .L_Z18k_loop_mask24_hashPjPKjj.num_named_barrier, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.private_seg_size, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.uses_vcc, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.uses_flat_scratch, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.has_dyn_sized_stack, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.has_recursion, 0
        .set .L_Z18k_loop_mask24_hashPjPKjj.has_indirect_call, 0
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
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 1024
.name:           _Z9k_u32_mulPjPKjS1_
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z9k_u32_mulPjPKjS1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           c.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 1024
.name:           _Z9k_u32_madPjPKjS1_S1_
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z9k_u32_madPjPKjS1_S1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 12
.max_flat_workgroup_size: 1024
.name:           _Z13k_tid_mul_argPjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z13k_tid_mul_argPjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
      - .name:           base
.offset:         12
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 1024
.name:           _Z13k_tid_mad_argPjjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z13k_tid_mad_argPjjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
      - .name:           base
.offset:         12
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 1024
.name:           _Z20k_tid_mad_arg_assumePjjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z20k_tid_mad_arg_assumePjjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
      - .name:           base
.offset:         12
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 1024
.name:           _Z20k_tid_mad_arg_mask24Pjjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z20k_tid_mad_arg_mask24Pjjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           2
.value_kind:     by_value
      - .name:           base
.offset:         12
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 1024
.name:           _Z17k_tid_mad_u16_argPjtj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z17k_tid_mad_u16_argPjtj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
      - .name:           base
.offset:         12
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 1024
.name:           _Z20k_tid_mad_u24_intrinPjjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z20k_tid_mad_u24_intrinPjjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           base
.offset:         8
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 12
.max_flat_workgroup_size: 1024
.name:           _Z17k_tid_mad_const48Pjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z17k_tid_mad_const48Pjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           base
.offset:         8
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 12
.max_flat_workgroup_size: 1024
.name:           _Z19k_tid_mad_const1000Pjj
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z19k_tid_mad_const1000Pjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 1024
.name:           _Z14k_mask_u24_mulPjPKjS1_
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z14k_mask_u24_mulPjPKjS1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           c.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 1024
.name:           _Z14k_mask_u24_madPjPKjS1_S1_
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z14k_mask_u24_madPjPKjS1_S1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           c.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 1024
.name:           _Z16k_intrin_u24_madPjPKjS1_S1_
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z16k_intrin_u24_madPjPKjS1_S1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           c.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 1024
.name:           _Z15k_shift_i24_madPiPKiS1_S1_
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z15k_shift_i24_madPiPKiS1_S1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           c.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 1024
.name:           _Z16k_intrin_i24_madPiPKiS1_S1_
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z16k_intrin_i24_madPiPKiS1_S1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 12
.max_flat_workgroup_size: 1024
.name:           _Z13k_uniform_mulPjj
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z13k_uniform_mulPjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         8
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 12
.max_flat_workgroup_size: 1024
.name:           _Z20k_uniform_u24_intrinPjj
.private_segment_fixed_size: 0
.sgpr_count:     8
.sgpr_spill_count: 0
.symbol:         _Z20k_uniform_u24_intrinPjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     2
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           src.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           col
.offset:         20
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 1024
.name:           _Z19k_ptr_u64_u32stridePfPKfjj
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         _Z19k_ptr_u64_u32stridePfPKfjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           src.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         16
.size:           8
.value_kind:     by_value
      - .name:           col
.offset:         24
.size:           8
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 32
.max_flat_workgroup_size: 1024
.name:           _Z19k_ptr_i64_i64stridePfPKfll
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         _Z19k_ptr_i64_i64stridePfPKfll.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           src.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           col
.offset:         20
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 1024
.name:           _Z16k_ptr_u64_mask24PfPKfjj
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         _Z16k_ptr_u64_mask24PfPKfjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           src.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           stride
.offset:         16
.size:           4
.value_kind:     by_value
      - .name:           col
.offset:         20
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 1024
.name:           _Z16k_ptr_u32_u24idxPfPKfjj
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         _Z16k_ptr_u32_u24idxPfPKfjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           a.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           b.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 1024
.name:           _Z9k_u16_mulPtPKtS1_
.private_segment_fixed_size: 0
.sgpr_count:     6
.sgpr_spill_count: 0
.symbol:         _Z9k_u16_mulPtPKtS1_.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     3
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           in.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 1024
.name:           _Z15k_loop_u32_hashPjPKjj
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         _Z15k_loop_u32_hashPjPKjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     9
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           in.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 1024
.name:           _Z22k_loop_u24_intrin_hashPjPKjj
.private_segment_fixed_size: 0
.sgpr_count:     7
.sgpr_spill_count: 0
.symbol:         _Z22k_loop_u24_intrin_hashPjPKjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           out.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           in.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           n
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 1024
.name:           _Z18k_loop_mask24_hashPjPKjj
.private_segment_fixed_size: 0
.sgpr_count:     7
.sgpr_spill_count: 0
.symbol:         _Z18k_loop_mask24_hashPjPKjj.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     7
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata