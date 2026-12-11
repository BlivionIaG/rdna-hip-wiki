        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.amdhsa_code_object_version 6
	.text
	.protected      a4_amdgcn               ; -- Begin function a4_amdgcn
	.globl  a4_amdgcn
	.p2align        8
	.type   a4_amdgcn,@function
a4_amdgcn:                              ; @a4_amdgcn
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 1, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v3, 0.15915494, v2
	v_sin_f32_e32 v2, v3
	v_cos_f32_e32 v3, v3
	global_store_dwordx2 v[0:1], v[2:3], off
	s_endpgm
.Lfunc_end0:
	.size   a4_amdgcn, .Lfunc_end0-a4_amdgcn
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel a4_amdgcn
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
	                                ; -- End function
	.set .La4_amdgcn.num_vgpr, 4
	.set .La4_amdgcn.num_agpr, 0
	.set .La4_amdgcn.numbered_sgpr, 7
	.set .La4_amdgcn.num_named_barrier, 0
	.set .La4_amdgcn.private_seg_size, 0
	.set .La4_amdgcn.uses_vcc, 1
	.set .La4_amdgcn.uses_flat_scratch, 0
	.set .La4_amdgcn.has_dyn_sized_stack, 0
	.set .La4_amdgcn.has_recursion, 0
	.set .La4_amdgcn.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 112
; TotalNumSgprs: 9
; NumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 4
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected      a6_llvm_sin             ; -- Begin function a6_llvm_sin
	.globl  a6_llvm_sin
	.p2align        8
	.type   a6_llvm_sin,@function
a6_llvm_sin:                            ; @a6_llvm_sin
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 1, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_load_dword v4, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v4, 0.15915494, v4
	v_sin_f32_e32 v4, v4
	global_store_dword v[0:1], v4, off
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, 0.15915494, v2
	v_cos_f32_e32 v2, v2
	global_store_dword v[0:1], v2, off offset:4
	s_endpgm
.Lfunc_end1:
	.size   a6_llvm_sin, .Lfunc_end1-a6_llvm_sin
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel a6_llvm_sin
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
	                                ; -- End function
	.set .La6_llvm_sin.num_vgpr, 5
	.set .La6_llvm_sin.num_agpr, 0
	.set .La6_llvm_sin.numbered_sgpr, 7
	.set .La6_llvm_sin.num_named_barrier, 0
	.set .La6_llvm_sin.private_seg_size, 0
	.set .La6_llvm_sin.uses_vcc, 1
	.set .La6_llvm_sin.uses_flat_scratch, 0
	.set .La6_llvm_sin.has_dyn_sized_stack, 0
	.set .La6_llvm_sin.has_recursion, 0
	.set .La6_llvm_sin.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 136
; TotalNumSgprs: 9
; NumVgprs: 5
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 5
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected      n2_amdgcn_rsq           ; -- Begin function n2_amdgcn_rsq
	.globl  n2_amdgcn_rsq
	.p2align        8
	.type   n2_amdgcn_rsq,@function
n2_amdgcn_rsq:                          ; @n2_amdgcn_rsq
; %bb.0:                                ; %entry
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
	v_rsq_f32_e32 v2, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end2:
	.size   n2_amdgcn_rsq, .Lfunc_end2-n2_amdgcn_rsq
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel n2_amdgcn_rsq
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
	                                ; -- End function
	.set .Ln2_amdgcn_rsq.num_vgpr, 4
	.set .Ln2_amdgcn_rsq.num_agpr, 0
	.set .Ln2_amdgcn_rsq.numbered_sgpr, 7
	.set .Ln2_amdgcn_rsq.num_named_barrier, 0
	.set .Ln2_amdgcn_rsq.private_seg_size, 0
	.set .Ln2_amdgcn_rsq.uses_vcc, 1
	.set .Ln2_amdgcn_rsq.uses_flat_scratch, 0
	.set .Ln2_amdgcn_rsq.has_dyn_sized_stack, 0
	.set .Ln2_amdgcn_rsq.has_recursion, 0
	.set .Ln2_amdgcn_rsq.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 92
; TotalNumSgprs: 9
; NumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 4
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected      n4_sqrtf                ; -- Begin function n4_sqrtf
	.globl  n4_sqrtf
	.p2align        8
	.type   n4_sqrtf,@function
n4_sqrtf:                               ; @n4_sqrtf
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v3, 0x4f800000, v2
	v_cmp_gt_f32_e32 vcc_lo, 0xf800000, v2
	v_cndmask_b32_e32 v2, v2, v3, vcc_lo
	v_sqrt_f32_e32 v3, v2
	v_add_nc_u32_e32 v4, -1, v3
	v_add_nc_u32_e32 v5, 1, v3
	v_fma_f32 v6, -v4, v3, v2
	v_fma_f32 v7, -v5, v3, v2
	v_cmp_ge_f32_e64 s0, 0, v6
	v_cndmask_b32_e64 v3, v3, v4, s0
	v_cmp_lt_f32_e64 s0, 0, v7
	v_cndmask_b32_e64 v3, v3, v5, s0
	v_mul_f32_e32 v4, 0x37800000, v3
	v_cndmask_b32_e32 v3, v3, v4, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v2, 0x260
	v_cndmask_b32_e32 v2, v3, v2, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end3:
	.size   n4_sqrtf, .Lfunc_end3-n4_sqrtf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel n4_sqrtf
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
	        .amdhsa_next_free_vgpr 8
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
	                                ; -- End function
	.set .Ln4_sqrtf.num_vgpr, 8
	.set .Ln4_sqrtf.num_agpr, 0
	.set .Ln4_sqrtf.numbered_sgpr, 7
	.set .Ln4_sqrtf.num_named_barrier, 0
	.set .Ln4_sqrtf.private_seg_size, 0
	.set .Ln4_sqrtf.uses_vcc, 1
	.set .Ln4_sqrtf.uses_flat_scratch, 0
	.set .Ln4_sqrtf.has_dyn_sized_stack, 0
	.set .Ln4_sqrtf.has_recursion, 0
	.set .Ln4_sqrtf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 196
; TotalNumSgprs: 9
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 8
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected      n5_one_over_sqrt        ; -- Begin function n5_one_over_sqrt
	.globl  n5_one_over_sqrt
	.p2align        8
	.type   n5_one_over_sqrt,@function
n5_one_over_sqrt:                       ; @n5_one_over_sqrt
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v3, 0x4f800000, v2
	v_cmp_gt_f32_e32 vcc_lo, 0xf800000, v2
	v_cndmask_b32_e32 v2, v2, v3, vcc_lo
	v_sqrt_f32_e32 v3, v2
	v_add_nc_u32_e32 v4, -1, v3
	v_add_nc_u32_e32 v5, 1, v3
	v_fma_f32 v6, -v4, v3, v2
	v_fma_f32 v7, -v5, v3, v2
	v_cmp_ge_f32_e64 s0, 0, v6
	v_cndmask_b32_e64 v3, v3, v4, s0
	v_cmp_lt_f32_e64 s0, 0, v7
	v_cndmask_b32_e64 v3, v3, v5, s0
	v_mul_f32_e32 v4, 0x37800000, v3
	v_cndmask_b32_e32 v3, v3, v4, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v2, 0x260
	v_cndmask_b32_e32 v2, v3, v2, vcc_lo
	v_div_scale_f32 v3, null, v2, v2, 1.0
	v_div_scale_f32 v6, vcc_lo, 1.0, v2, 1.0
	v_rcp_f32_e32 v4, v3
	v_fma_f32 v5, -v3, v4, 1.0
	v_fmac_f32_e32 v4, v5, v4
	v_mul_f32_e32 v5, v6, v4
	v_fma_f32 v7, -v3, v5, v6
	v_fmac_f32_e32 v5, v7, v4
	v_fma_f32 v3, -v3, v5, v6
	v_div_fmas_f32 v3, v3, v4, v5
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_div_fixup_f32 v2, v3, v2, 1.0
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end4:
	.size   n5_one_over_sqrt, .Lfunc_end4-n5_one_over_sqrt
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel n5_one_over_sqrt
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
	        .amdhsa_next_free_vgpr 8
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
	                                ; -- End function
	.set .Ln5_one_over_sqrt.num_vgpr, 8
	.set .Ln5_one_over_sqrt.num_agpr, 0
	.set .Ln5_one_over_sqrt.numbered_sgpr, 7
	.set .Ln5_one_over_sqrt.num_named_barrier, 0
	.set .Ln5_one_over_sqrt.private_seg_size, 0
	.set .Ln5_one_over_sqrt.uses_vcc, 1
	.set .Ln5_one_over_sqrt.uses_flat_scratch, 0
	.set .Ln5_one_over_sqrt.has_dyn_sized_stack, 0
	.set .Ln5_one_over_sqrt.has_recursion, 0
	.set .Ln5_one_over_sqrt.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 268
; TotalNumSgprs: 9
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 8
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.p2alignl 6, 3214868480
	.fill 48, 4, 3214868480
	.section        .AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.set amdgpu.max_num_named_barrier, 0
	.text
	.type   __hip_cuid_64489b700d4371ac,@object ; @__hip_cuid_64489b700d4371ac
	.section        .bss,"aw",@nobits
	.globl  __hip_cuid_64489b700d4371ac
__hip_cuid_64489b700d4371ac:
	.byte   0                               ; 0x0
	.size   __hip_cuid_64489b700d4371ac, 1

	.ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
	.section        ".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_64489b700d4371ac
	.amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           a4_amdgcn
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a4_amdgcn.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           a6_llvm_sin
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         a6_llvm_sin.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           n2_amdgcn_rsq
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         n2_amdgcn_rsq.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           n4_sqrtf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         n4_sqrtf.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           x.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           n5_one_over_sqrt
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         n5_one_over_sqrt.kd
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