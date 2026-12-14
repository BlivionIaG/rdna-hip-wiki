        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
        .amdhsa_code_object_version 6
        .text
        .protected      k_udiv_rt
        .globl  k_udiv_rt
        .p2align        8
        .type   k_udiv_rt,@function
k_udiv_rt:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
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
        v_rcp_f32_e32 v3, v3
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
        .cfi_endproc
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
        .protected      k_udiv_24
        .globl  k_udiv_24
        .p2align        8
        .type   k_udiv_24,@function
k_udiv_24:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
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
        s_and_b32 s0, s4, 0xffffff
        global_load_dword v2, v[2:3], off
        v_cvt_f32_u32_e32 v3, s0
        v_rcp_f32_e32 v4, v3
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v2, 0xffffff, v2
        v_cvt_f32_u32_e32 v2, v2
        v_mul_f32_e32 v4, v2, v4
        v_trunc_f32_e32 v4, v4
        v_fma_f32 v2, -v4, v3, v2
        v_cvt_u32_f32_e32 v4, v4
        v_cmp_ge_f32_e64 vcc_lo, |v2|, v3
        v_add_co_ci_u32_e64 v2, null, 0, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        v_and_b32_e32 v2, 0xffffff, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end1:
        .size   k_udiv_24, .Lfunc_end1-k_udiv_24
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udiv_24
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

        .set .Lk_udiv_24.num_vgpr, 5
        .set .Lk_udiv_24.num_agpr, 0
        .set .Lk_udiv_24.numbered_sgpr, 8
        .set .Lk_udiv_24.num_named_barrier, 0
        .set .Lk_udiv_24.private_seg_size, 0
        .set .Lk_udiv_24.uses_vcc, 1
        .set .Lk_udiv_24.uses_flat_scratch, 0
        .set .Lk_udiv_24.has_dyn_sized_stack, 0
        .set .Lk_udiv_24.has_recursion, 0
        .set .Lk_udiv_24.has_indirect_call, 0
        .protected      k_udivrem_24
        .globl  k_udivrem_24
        .p2align        8
        .type   k_udivrem_24,@function
k_udivrem_24:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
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
        s_and_b32 s0, s4, 0xffffff
        s_sub_i32 s1, 0, s0
        global_load_dword v2, v[2:3], off
        v_cvt_f32_u32_e32 v3, s0
        v_rcp_f32_e32 v3, v3
        v_mul_f32_e32 v3, 0x4f7ffffe, v3
        v_cvt_u32_f32_e32 v3, v3
        v_mul_lo_u32 v4, s1, v3
        v_mul_hi_u32 v4, v3, v4
        v_add_nc_u32_e32 v3, v3, v4
        s_waitcnt vmcnt(0)
        v_and_b32_e32 v4, 0xffffff, v2
        v_mul_hi_u32 v2, v4, v3
        v_mul_u32_u24_e32 v3, s4, v2
        v_add_nc_u32_e32 v5, 1, v2
        v_sub_nc_u32_e32 v3, v4, v3
        v_subrev_nc_u32_e32 v6, s0, v3
        v_cmp_le_u32_e32 vcc_lo, s0, v3
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_cndmask_b32_e32 v3, v3, v6, vcc_lo
        v_add_nc_u32_e32 v5, 1, v2
        v_cmp_le_u32_e32 vcc_lo, s0, v3
        v_cndmask_b32_e32 v2, v2, v5, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        v_mul_lo_u32 v3, v2, s0
        v_sub_nc_u32_e32 v3, v4, v3
        global_store_dwordx2 v[0:1], v[2:3], off
        s_endpgm
.Lfunc_end2:
        .size   k_udivrem_24, .Lfunc_end2-k_udivrem_24
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udivrem_24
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

        .set .Lk_udivrem_24.num_vgpr, 7
        .set .Lk_udivrem_24.num_agpr, 0
        .set .Lk_udivrem_24.numbered_sgpr, 8
        .set .Lk_udivrem_24.num_named_barrier, 0
        .set .Lk_udivrem_24.private_seg_size, 0
        .set .Lk_udivrem_24.uses_vcc, 1
        .set .Lk_udivrem_24.uses_flat_scratch, 0
        .set .Lk_udivrem_24.has_dyn_sized_stack, 0
        .set .Lk_udivrem_24.has_recursion, 0
        .set .Lk_udivrem_24.has_indirect_call, 0
        .protected      k_udiv_16
        .globl  k_udiv_16
        .p2align        8
        .type   k_udiv_16,@function
k_udiv_16:
        .cfi_startproc
        .cfi_escape 0x0f, 0x04, 0x30, 0x36, 0xe9, 0x02
        .cfi_undefined 16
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
        s_and_b32 s0, s4, 0xffff
        global_load_dword v2, v[2:3], off
        v_cvt_f32_u32_e32 v3, s0
        v_rcp_f32_e32 v4, v3
        s_waitcnt vmcnt(0)
        v_cvt_f32_u32_sdwa v2, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
        v_mul_f32_e32 v4, v2, v4
        v_trunc_f32_e32 v4, v4
        v_fma_f32 v2, -v4, v3, v2
        v_cvt_u32_f32_e32 v4, v4
        v_cmp_ge_f32_e64 vcc_lo, |v2|, v3
        v_add_co_ci_u32_e64 v2, null, 0, v4, vcc_lo
        v_add_co_u32 v0, vcc_lo, s2, v0
        v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
        v_and_b32_e32 v2, 0xffff, v2
        global_store_dword v[0:1], v2, off
        s_endpgm
.Lfunc_end3:
        .size   k_udiv_16, .Lfunc_end3-k_udiv_16
        .cfi_endproc
        .section        .rodata,"a",@progbits
        .p2align        6, 0x0
        .amdhsa_kernel k_udiv_16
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

        .set .Lk_udiv_16.num_vgpr, 5
        .set .Lk_udiv_16.num_agpr, 0
        .set .Lk_udiv_16.numbered_sgpr, 8
        .set .Lk_udiv_16.num_named_barrier, 0
        .set .Lk_udiv_16.private_seg_size, 0
        .set .Lk_udiv_16.uses_vcc, 1
        .set .Lk_udiv_16.uses_flat_scratch, 0
        .set .Lk_udiv_16.has_dyn_sized_stack, 0
        .set .Lk_udiv_16.has_recursion, 0
        .set .Lk_udiv_16.has_indirect_call, 0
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
.name:           k_udiv_24
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udiv_24.kd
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
.name:           k_udivrem_24
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udivrem_24.kd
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
.name:           k_udiv_16
.private_segment_fixed_size: 0
.sgpr_count:     10
.sgpr_spill_count: 0
.symbol:         k_udiv_16.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

        .end_amdgpu_metadata