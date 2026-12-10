        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.amdhsa_code_object_version 6
	.text
	.protected      e0_expf                 ; -- Begin function e0_expf
	.globl  e0_expf
	.p2align        8
	.type   e0_expf,@function
e0_expf:                                ; @e0_expf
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
	v_mul_f32_e32 v3, 0x3fb8aa3b, v2
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v2
	v_fma_f32 v4, 0x3fb8aa3b, v2, -v3
	v_rndne_f32_e32 v5, v3
	v_fmamk_f32 v4, v2, 0x32a5705f, v4
	v_sub_f32_e32 v3, v3, v5
	v_add_f32_e32 v3, v3, v4
	v_cvt_i32_f32_e32 v4, v5
	v_exp_f32_e32 v3, v3
	v_ldexp_f32 v3, v3, v4
	v_cndmask_b32_e32 v3, 0, v3, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v2
	v_cndmask_b32_e32 v2, 0x7f800000, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end0:
	.size   e0_expf, .Lfunc_end0-e0_expf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel e0_expf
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
	                                ; -- End function
	.set .Le0_expf.num_vgpr, 6
	.set .Le0_expf.num_agpr, 0
	.set .Le0_expf.numbered_sgpr, 7
	.set .Le0_expf.num_named_barrier, 0
	.set .Le0_expf.private_seg_size, 0
	.set .Le0_expf.uses_vcc, 1
	.set .Le0_expf.uses_flat_scratch, 0
	.set .Le0_expf.has_dyn_sized_stack, 0
	.set .Le0_expf.has_recursion, 0
	.set .Le0_expf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 172
; TotalNumSgprs: 9
; NumVgprs: 6
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 6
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
	.protected      e1_fast_expf            ; -- Begin function e1_fast_expf
	.globl  e1_fast_expf
	.p2align        8
	.type   e1_fast_expf,@function
e1_fast_expf:                           ; @e1_fast_expf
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
	v_mul_f32_e32 v2, 0x3fb8aa3b, v2
	v_exp_f32_e32 v2, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end1:
	.size   e1_fast_expf, .Lfunc_end1-e1_fast_expf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel e1_fast_expf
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
	.set .Le1_fast_expf.num_vgpr, 4
	.set .Le1_fast_expf.num_agpr, 0
	.set .Le1_fast_expf.numbered_sgpr, 7
	.set .Le1_fast_expf.num_named_barrier, 0
	.set .Le1_fast_expf.private_seg_size, 0
	.set .Le1_fast_expf.uses_vcc, 1
	.set .Le1_fast_expf.uses_flat_scratch, 0
	.set .Le1_fast_expf.has_dyn_sized_stack, 0
	.set .Le1_fast_expf.has_recursion, 0
	.set .Le1_fast_expf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 100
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
	.protected      e2_exp2f                ; -- Begin function e2_exp2f
	.globl  e2_exp2f
	.p2align        8
	.type   e2_exp2f,@function
e2_exp2f:                               ; @e2_exp2f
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
	v_cmp_gt_f32_e32 vcc_lo, 0xc2fc0000, v2
	v_cndmask_b32_e64 v3, 0, 0x42800000, vcc_lo
	v_add_f32_e32 v2, v2, v3
	v_cndmask_b32_e64 v3, 0, 0xffffffc0, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_exp_f32_e32 v2, v2
	v_ldexp_f32 v2, v2, v3
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end2:
	.size   e2_exp2f, .Lfunc_end2-e2_exp2f
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel e2_exp2f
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
	.set .Le2_exp2f.num_vgpr, 4
	.set .Le2_exp2f.num_agpr, 0
	.set .Le2_exp2f.numbered_sgpr, 7
	.set .Le2_exp2f.num_named_barrier, 0
	.set .Le2_exp2f.private_seg_size, 0
	.set .Le2_exp2f.uses_vcc, 1
	.set .Le2_exp2f.uses_flat_scratch, 0
	.set .Le2_exp2f.has_dyn_sized_stack, 0
	.set .Le2_exp2f.has_recursion, 0
	.set .Le2_exp2f.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 136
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
	.protected      e3_amdgcn_exp2          ; -- Begin function e3_amdgcn_exp2
	.globl  e3_amdgcn_exp2
	.p2align        8
	.type   e3_amdgcn_exp2,@function
e3_amdgcn_exp2:                         ; @e3_amdgcn_exp2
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
	v_exp_f32_e32 v2, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end3:
	.size   e3_amdgcn_exp2, .Lfunc_end3-e3_amdgcn_exp2
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel e3_amdgcn_exp2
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
	.set .Le3_amdgcn_exp2.num_vgpr, 4
	.set .Le3_amdgcn_exp2.num_agpr, 0
	.set .Le3_amdgcn_exp2.numbered_sgpr, 7
	.set .Le3_amdgcn_exp2.num_named_barrier, 0
	.set .Le3_amdgcn_exp2.private_seg_size, 0
	.set .Le3_amdgcn_exp2.uses_vcc, 1
	.set .Le3_amdgcn_exp2.uses_flat_scratch, 0
	.set .Le3_amdgcn_exp2.has_dyn_sized_stack, 0
	.set .Le3_amdgcn_exp2.has_recursion, 0
	.set .Le3_amdgcn_exp2.has_indirect_call, 0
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
	.protected      l0_logf                 ; -- Begin function l0_logf
	.globl  l0_logf
	.p2align        8
	.type   l0_logf,@function
l0_logf:                                ; @l0_logf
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
	v_cmp_gt_f32_e32 vcc_lo, 0x800000, v2
	v_cndmask_b32_e64 v3, 0, 32, vcc_lo
	v_ldexp_f32 v2, v2, v3
	v_log_f32_e32 v2, v2
	v_mul_f32_e32 v3, 0x3f317217, v2
	v_fma_f32 v4, 0x3f317217, v2, -v3
	v_fmamk_f32 v4, v2, 0x3377d1cf, v4
	v_add_f32_e32 v3, v3, v4
	v_cndmask_b32_e64 v4, 0, 0x41b17218, vcc_lo
	v_cmp_gt_f32_e64 vcc_lo, 0x7f800000, |v2|
	v_cndmask_b32_e32 v2, v2, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_sub_f32_e32 v2, v2, v4
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end4:
	.size   l0_logf, .Lfunc_end4-l0_logf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel l0_logf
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
	.set .Ll0_logf.num_vgpr, 5
	.set .Ll0_logf.num_agpr, 0
	.set .Ll0_logf.numbered_sgpr, 7
	.set .Ll0_logf.num_named_barrier, 0
	.set .Ll0_logf.private_seg_size, 0
	.set .Ll0_logf.uses_vcc, 1
	.set .Ll0_logf.uses_flat_scratch, 0
	.set .Ll0_logf.has_dyn_sized_stack, 0
	.set .Ll0_logf.has_recursion, 0
	.set .Ll0_logf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 180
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
	.protected      l1_fast_logf            ; -- Begin function l1_fast_logf
	.globl  l1_fast_logf
	.p2align        8
	.type   l1_fast_logf,@function
l1_fast_logf:                           ; @l1_fast_logf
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
	v_cmp_gt_f32_e32 vcc_lo, 0x800000, v2
	v_cndmask_b32_e64 v3, 0, 32, vcc_lo
	v_ldexp_f32 v2, v2, v3
	v_log_f32_e32 v2, v2
	v_mul_f32_e32 v3, 0x3f317217, v2
	v_fma_f32 v4, 0x3f317217, v2, -v3
	v_fmamk_f32 v4, v2, 0x3377d1cf, v4
	v_add_f32_e32 v3, v3, v4
	v_cndmask_b32_e64 v4, 0, 0x41b17218, vcc_lo
	v_cmp_gt_f32_e64 vcc_lo, 0x7f800000, |v2|
	v_cndmask_b32_e32 v2, v2, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_sub_f32_e32 v2, v2, v4
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end5:
	.size   l1_fast_logf, .Lfunc_end5-l1_fast_logf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel l1_fast_logf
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
	.set .Ll1_fast_logf.num_vgpr, 5
	.set .Ll1_fast_logf.num_agpr, 0
	.set .Ll1_fast_logf.numbered_sgpr, 7
	.set .Ll1_fast_logf.num_named_barrier, 0
	.set .Ll1_fast_logf.private_seg_size, 0
	.set .Ll1_fast_logf.uses_vcc, 1
	.set .Ll1_fast_logf.uses_flat_scratch, 0
	.set .Ll1_fast_logf.has_dyn_sized_stack, 0
	.set .Ll1_fast_logf.has_recursion, 0
	.set .Ll1_fast_logf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 180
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
	.protected      l2_log2f                ; -- Begin function l2_log2f
	.globl  l2_log2f
	.p2align        8
	.type   l2_log2f,@function
l2_log2f:                               ; @l2_log2f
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
	v_cmp_gt_f32_e32 vcc_lo, 0x800000, v2
	v_cndmask_b32_e64 v3, 0, 32, vcc_lo
	v_ldexp_f32 v2, v2, v3
	v_cndmask_b32_e64 v3, 0, 0x42000000, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_log_f32_e32 v2, v2
	v_sub_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end6:
	.size   l2_log2f, .Lfunc_end6-l2_log2f
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel l2_log2f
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
	.set .Ll2_log2f.num_vgpr, 4
	.set .Ll2_log2f.num_agpr, 0
	.set .Ll2_log2f.numbered_sgpr, 7
	.set .Ll2_log2f.num_named_barrier, 0
	.set .Ll2_log2f.private_seg_size, 0
	.set .Ll2_log2f.uses_vcc, 1
	.set .Ll2_log2f.uses_flat_scratch, 0
	.set .Ll2_log2f.has_dyn_sized_stack, 0
	.set .Ll2_log2f.has_recursion, 0
	.set .Ll2_log2f.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 132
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
	.protected      l3_amdgcn_log           ; -- Begin function l3_amdgcn_log
	.globl  l3_amdgcn_log
	.p2align        8
	.type   l3_amdgcn_log,@function
l3_amdgcn_log:                          ; @l3_amdgcn_log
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
	v_log_f32_e32 v2, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end7:
	.size   l3_amdgcn_log, .Lfunc_end7-l3_amdgcn_log
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel l3_amdgcn_log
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
	.set .Ll3_amdgcn_log.num_vgpr, 4
	.set .Ll3_amdgcn_log.num_agpr, 0
	.set .Ll3_amdgcn_log.numbered_sgpr, 7
	.set .Ll3_amdgcn_log.num_named_barrier, 0
	.set .Ll3_amdgcn_log.private_seg_size, 0
	.set .Ll3_amdgcn_log.uses_vcc, 1
	.set .Ll3_amdgcn_log.uses_flat_scratch, 0
	.set .Ll3_amdgcn_log.has_dyn_sized_stack, 0
	.set .Ll3_amdgcn_log.has_recursion, 0
	.set .Ll3_amdgcn_log.has_indirect_call, 0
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
	.protected      s0_expf                 ; -- Begin function s0_expf
	.globl  s0_expf
	.p2align        8
	.type   s0_expf,@function
s0_expf:                                ; @s0_expf
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_lshlrev_b32_e32 v0, 4, v0
	v_mov_b32_e32 v1, 0
	s_load_dword s4, s[4:5], 0x10
	v_lshl_or_b32 v0, s6, 12, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v14, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v15, null, s1, v1, vcc_lo
	s_clause 0x3
	global_load_dwordx4 v[2:5], v[14:15], off
	global_load_dwordx4 v[6:9], v[14:15], off offset:16
	global_load_dwordx4 v[10:13], v[14:15], off offset:32
	global_load_dwordx4 v[14:17], v[14:15], off offset:48
	s_waitcnt vmcnt(3)
	v_max_f32_e32 v18, v2, v2
	v_max_f32_e32 v18, 0xff61b1e6, v18
	v_cmp_gt_f32_e32 vcc_lo, v3, v18
	v_cndmask_b32_e32 v18, v18, v3, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v4, v18
	v_cndmask_b32_e32 v18, v18, v4, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v5, v18
	v_cndmask_b32_e32 v18, v18, v5, vcc_lo
	s_waitcnt vmcnt(2)
	v_cmp_gt_f32_e32 vcc_lo, v6, v18
	v_cndmask_b32_e32 v18, v18, v6, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v7, v18
	v_cndmask_b32_e32 v18, v18, v7, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v8, v18
	v_cndmask_b32_e32 v18, v18, v8, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v9, v18
	v_cndmask_b32_e32 v18, v18, v9, vcc_lo
	s_waitcnt vmcnt(1)
	v_cmp_gt_f32_e32 vcc_lo, v10, v18
	v_cndmask_b32_e32 v18, v18, v10, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v11, v18
	v_cndmask_b32_e32 v18, v18, v11, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v12, v18
	v_cndmask_b32_e32 v18, v18, v12, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v13, v18
	v_cndmask_b32_e32 v18, v18, v13, vcc_lo
	s_waitcnt vmcnt(0)
	v_cmp_gt_f32_e32 vcc_lo, v14, v18
	v_cndmask_b32_e32 v18, v18, v14, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v15, v18
	v_cndmask_b32_e32 v18, v18, v15, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v16, v18
	v_cndmask_b32_e32 v18, v18, v16, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v17, v18
	v_cndmask_b32_e32 v18, v18, v17, vcc_lo
	v_sub_f32_e32 v3, v3, v18
	v_sub_f32_e32 v2, v2, v18
	v_sub_f32_e32 v4, v4, v18
	v_sub_f32_e32 v5, v5, v18
	v_sub_f32_e32 v6, v6, v18
	v_mul_f32_e32 v3, s4, v3
	v_mul_f32_e32 v2, s4, v2
	v_mul_f32_e32 v4, s4, v4
	v_mul_f32_e32 v5, s4, v5
	v_mul_f32_e32 v6, s4, v6
	v_mul_f32_e32 v24, 0x3fb8aa3b, v3
	v_mul_f32_e32 v25, 0x3fb8aa3b, v2
	v_mul_f32_e32 v23, 0x3fb8aa3b, v4
	v_mul_f32_e32 v22, 0x3fb8aa3b, v5
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v3
	v_fma_f32 v46, 0x3fb8aa3b, v3, -v24
	v_rndne_f32_e32 v47, v24
	v_fma_f32 v48, 0x3fb8aa3b, v2, -v25
	v_rndne_f32_e32 v49, v25
	v_fma_f32 v44, 0x3fb8aa3b, v4, -v23
	v_fmac_f32_e32 v46, 0x32a5705f, v3
	v_sub_f32_e32 v24, v24, v47
	v_rndne_f32_e32 v45, v23
	v_fmac_f32_e32 v48, 0x32a5705f, v2
	v_sub_f32_e32 v25, v25, v49
	v_fmac_f32_e32 v44, 0x32a5705f, v4
	v_add_f32_e32 v24, v24, v46
	v_sub_f32_e32 v23, v23, v45
	v_cvt_i32_f32_e32 v47, v47
	v_add_f32_e32 v25, v25, v48
	v_fma_f32 v42, 0x3fb8aa3b, v5, -v22
	v_exp_f32_e32 v24, v24
	v_add_f32_e32 v23, v23, v44
	v_rndne_f32_e32 v43, v22
	v_exp_f32_e32 v25, v25
	v_cvt_i32_f32_e32 v49, v49
	v_sub_f32_e32 v7, v7, v18
	v_exp_f32_e32 v23, v23
	v_mul_f32_e32 v21, 0x3fb8aa3b, v6
	v_fmac_f32_e32 v42, 0x32a5705f, v5
	v_sub_f32_e32 v22, v22, v43
	v_ldexp_f32 v24, v24, v47
	v_cvt_i32_f32_e32 v45, v45
	v_mul_f32_e32 v7, s4, v7
	v_ldexp_f32 v25, v25, v49
	v_fma_f32 v40, 0x3fb8aa3b, v6, -v21
	v_cndmask_b32_e32 v24, 0, v24, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v2
	v_rndne_f32_e32 v41, v21
	v_add_f32_e32 v22, v22, v42
	v_ldexp_f32 v23, v23, v45
	v_sub_f32_e32 v8, v8, v18
	v_cndmask_b32_e32 v25, 0, v25, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v4
	v_mul_f32_e32 v20, 0x3fb8aa3b, v7
	v_fmac_f32_e32 v40, 0x32a5705f, v6
	v_sub_f32_e32 v21, v21, v41
	v_exp_f32_e32 v22, v22
	v_cndmask_b32_e32 v23, 0, v23, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v3
	v_mul_f32_e32 v8, s4, v8
	v_fma_f32 v38, 0x3fb8aa3b, v7, -v20
	v_rndne_f32_e32 v39, v20
	v_add_f32_e32 v21, v21, v40
	v_cvt_i32_f32_e32 v43, v43
	v_cndmask_b32_e32 v3, 0x7f800000, v24, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v2
	v_sub_f32_e32 v9, v9, v18
	v_mul_f32_e32 v19, 0x3fb8aa3b, v8
	v_fmac_f32_e32 v38, 0x32a5705f, v7
	v_sub_f32_e32 v20, v20, v39
	v_exp_f32_e32 v21, v21
	v_ldexp_f32 v22, v22, v43
	v_cndmask_b32_e32 v2, 0x7f800000, v25, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v5
	v_mul_f32_e32 v9, s4, v9
	v_fma_f32 v36, 0x3fb8aa3b, v8, -v19
	v_rndne_f32_e32 v37, v19
	v_add_f32_e32 v20, v20, v38
	v_cvt_i32_f32_e32 v41, v41
	v_cndmask_b32_e32 v22, 0, v22, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v4
	v_sub_f32_e32 v13, v13, v18
	v_sub_f32_e32 v12, v12, v18
	v_sub_f32_e32 v11, v11, v18
	v_sub_f32_e32 v10, v10, v18
	v_sub_f32_e32 v14, v14, v18
	v_sub_f32_e32 v15, v15, v18
	v_sub_f32_e32 v16, v16, v18
	v_sub_f32_e32 v17, v17, v18
	v_mul_f32_e32 v18, 0x3fb8aa3b, v9
	v_fmac_f32_e32 v36, 0x32a5705f, v8
	v_sub_f32_e32 v19, v19, v37
	v_exp_f32_e32 v20, v20
	v_ldexp_f32 v21, v21, v41
	v_cndmask_b32_e32 v4, 0x7f800000, v23, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v6
	v_mul_f32_e32 v10, s4, v10
	v_fma_f32 v34, 0x3fb8aa3b, v9, -v18
	v_rndne_f32_e32 v35, v18
	v_add_f32_e32 v19, v19, v36
	v_cvt_i32_f32_e32 v39, v39
	v_cndmask_b32_e32 v21, 0, v21, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v5
	v_mul_f32_e32 v29, 0x3fb8aa3b, v10
	v_fmac_f32_e32 v34, 0x32a5705f, v9
	v_sub_f32_e32 v18, v18, v35
	v_exp_f32_e32 v19, v19
	v_ldexp_f32 v20, v20, v39
	v_cndmask_b32_e32 v5, 0x7f800000, v22, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v7
	v_mul_f32_e32 v11, s4, v11
	v_fma_f32 v56, 0x3fb8aa3b, v10, -v29
	v_rndne_f32_e32 v57, v29
	v_add_f32_e32 v18, v18, v34
	v_cvt_i32_f32_e32 v37, v37
	v_cndmask_b32_e32 v20, 0, v20, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v6
	v_mul_f32_e32 v28, 0x3fb8aa3b, v11
	v_fmac_f32_e32 v56, 0x32a5705f, v10
	v_sub_f32_e32 v29, v29, v57
	v_exp_f32_e32 v18, v18
	v_ldexp_f32 v19, v19, v37
	v_cndmask_b32_e32 v6, 0x7f800000, v21, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v8
	v_mul_f32_e32 v12, s4, v12
	v_fma_f32 v54, 0x3fb8aa3b, v11, -v28
	v_rndne_f32_e32 v55, v28
	v_cvt_i32_f32_e32 v35, v35
	v_add_f32_e32 v29, v29, v56
	v_add_f32_e32 v23, v2, v3
	v_cndmask_b32_e32 v19, 0, v19, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v7
	v_mul_f32_e32 v27, 0x3fb8aa3b, v12
	v_fmac_f32_e32 v54, 0x32a5705f, v11
	v_sub_f32_e32 v28, v28, v55
	v_exp_f32_e32 v29, v29
	v_ldexp_f32 v18, v18, v35
	v_add_f32_e32 v22, v23, v4
	v_cndmask_b32_e32 v7, 0x7f800000, v20, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v9
	v_mul_f32_e32 v13, s4, v13
	v_fma_f32 v52, 0x3fb8aa3b, v12, -v27
	v_rndne_f32_e32 v53, v27
	v_cvt_i32_f32_e32 v57, v57
	v_add_f32_e32 v28, v28, v54
	v_add_f32_e32 v21, v22, v5
	v_cndmask_b32_e32 v18, 0, v18, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v8
	v_mul_f32_e32 v26, 0x3fb8aa3b, v13
	v_fmac_f32_e32 v52, 0x32a5705f, v12
	v_sub_f32_e32 v27, v27, v53
	v_exp_f32_e32 v28, v28
	v_ldexp_f32 v29, v29, v57
	v_add_f32_e32 v20, v21, v6
	v_cndmask_b32_e32 v8, 0x7f800000, v19, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v10
	v_mul_f32_e32 v14, s4, v14
	v_fma_f32 v50, 0x3fb8aa3b, v13, -v26
	v_rndne_f32_e32 v51, v26
	v_cvt_i32_f32_e32 v55, v55
	v_add_f32_e32 v27, v27, v52
	v_add_f32_e32 v19, v20, v7
	v_cndmask_b32_e32 v20, 0, v29, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v9
	v_mul_f32_e32 v30, 0x3fb8aa3b, v14
	v_fmac_f32_e32 v50, 0x32a5705f, v13
	v_sub_f32_e32 v26, v26, v51
	v_exp_f32_e32 v27, v27
	v_ldexp_f32 v28, v28, v55
	v_cndmask_b32_e32 v9, 0x7f800000, v18, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v11
	v_mul_f32_e32 v15, s4, v15
	v_fma_f32 v58, 0x3fb8aa3b, v14, -v30
	v_rndne_f32_e32 v59, v30
	v_cvt_i32_f32_e32 v53, v53
	v_add_f32_e32 v26, v26, v50
	v_add_f32_e32 v18, v19, v8
	v_cndmask_b32_e32 v19, 0, v28, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v10
	v_mul_f32_e32 v31, 0x3fb8aa3b, v15
	v_fmac_f32_e32 v58, 0x32a5705f, v14
	v_sub_f32_e32 v30, v30, v59
	v_exp_f32_e32 v26, v26
	v_ldexp_f32 v27, v27, v53
	v_cndmask_b32_e32 v10, 0x7f800000, v20, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v12
	v_mul_f32_e32 v16, s4, v16
	v_fma_f32 v34, 0x3fb8aa3b, v15, -v31
	v_rndne_f32_e32 v36, v31
	v_cvt_i32_f32_e32 v51, v51
	v_add_f32_e32 v30, v30, v58
	v_cndmask_b32_e32 v20, 0, v27, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v11
	v_mul_f32_e32 v32, 0x3fb8aa3b, v16
	v_fmac_f32_e32 v34, 0x32a5705f, v15
	v_sub_f32_e32 v31, v31, v36
	v_exp_f32_e32 v30, v30
	v_ldexp_f32 v26, v26, v51
	v_cndmask_b32_e32 v11, 0x7f800000, v19, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v13
	v_mul_f32_e32 v17, s4, v17
	v_fma_f32 v38, 0x3fb8aa3b, v16, -v32
	v_rndne_f32_e32 v40, v32
	v_cvt_i32_f32_e32 v59, v59
	v_add_f32_e32 v31, v31, v34
	v_cndmask_b32_e32 v19, 0, v26, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v12
	v_mul_f32_e32 v33, 0x3fb8aa3b, v17
	v_fmac_f32_e32 v38, 0x32a5705f, v16
	v_sub_f32_e32 v32, v32, v40
	v_exp_f32_e32 v31, v31
	v_ldexp_f32 v30, v30, v59
	v_cndmask_b32_e32 v12, 0x7f800000, v20, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v14
	v_fma_f32 v42, 0x3fb8aa3b, v17, -v33
	v_rndne_f32_e32 v44, v33
	v_cvt_i32_f32_e32 v36, v36
	v_add_f32_e32 v32, v32, v38
	v_cndmask_b32_e32 v20, 0, v30, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v13
	v_fmac_f32_e32 v42, 0x32a5705f, v17
	v_sub_f32_e32 v33, v33, v44
	v_exp_f32_e32 v32, v32
	v_ldexp_f32 v31, v31, v36
	v_add_f32_e32 v18, v18, v9
	v_cndmask_b32_e32 v13, 0x7f800000, v19, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v15
	v_cvt_i32_f32_e32 v40, v40
	v_add_f32_e32 v33, v33, v42
	v_add_f32_e32 v18, v18, v10
	v_cvt_i32_f32_e32 v44, v44
	v_cndmask_b32_e32 v19, 0, v31, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v14
	v_exp_f32_e32 v33, v33
	v_ldexp_f32 v32, v32, v40
	v_add_f32_e32 v18, v18, v11
	v_cndmask_b32_e32 v14, 0x7f800000, v20, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v16
	v_add_f32_e32 v18, v18, v12
	v_cndmask_b32_e32 v20, 0, v32, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v15
	v_ldexp_f32 v33, v33, v44
	v_add_f32_e32 v18, v18, v13
	v_cndmask_b32_e32 v15, 0x7f800000, v19, vcc_lo
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v17
	v_add_f32_e32 v18, v18, v14
	v_cndmask_b32_e32 v19, 0, v33, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v16
	v_add_f32_e32 v16, v18, v15
	v_cndmask_b32_e32 v20, 0x7f800000, v20, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v17
	v_add_f32_e32 v16, v16, v20
	v_cndmask_b32_e32 v18, 0x7f800000, v19, vcc_lo
	v_add_f32_e32 v16, v16, v18
	v_rcp_f32_e32 v19, v16
	v_add_co_u32 v16, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v17, null, s3, v1, vcc_lo
	v_mul_f32_e32 v0, v19, v2
	v_mul_f32_e32 v1, v19, v3
	v_mul_f32_e32 v2, v19, v4
	v_mul_f32_e32 v3, v19, v5
	v_mul_f32_e32 v4, v19, v6
	v_mul_f32_e32 v5, v19, v7
	v_mul_f32_e32 v6, v19, v8
	v_mul_f32_e32 v7, v19, v9
	v_mul_f32_e32 v8, v19, v10
	v_mul_f32_e32 v9, v19, v11
	v_mul_f32_e32 v10, v19, v12
	v_mul_f32_e32 v11, v19, v13
	v_mul_f32_e32 v12, v19, v14
	v_mul_f32_e32 v13, v19, v15
	v_mul_f32_e32 v14, v19, v20
	v_mul_f32_e32 v15, v19, v18
	global_store_dwordx4 v[16:17], v[0:3], off
	global_store_dwordx4 v[16:17], v[4:7], off offset:16
	global_store_dwordx4 v[16:17], v[8:11], off offset:32
	global_store_dwordx4 v[16:17], v[12:15], off offset:48
	s_endpgm
.Lfunc_end8:
	.size   s0_expf, .Lfunc_end8-s0_expf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel s0_expf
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
	        .amdhsa_next_free_vgpr 60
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
	.set .Ls0_expf.num_vgpr, 60
	.set .Ls0_expf.num_agpr, 0
	.set .Ls0_expf.numbered_sgpr, 7
	.set .Ls0_expf.num_named_barrier, 0
	.set .Ls0_expf.private_seg_size, 0
	.set .Ls0_expf.uses_vcc, 1
	.set .Ls0_expf.uses_flat_scratch, 0
	.set .Ls0_expf.has_dyn_sized_stack, 0
	.set .Ls0_expf.has_recursion, 0
	.set .Ls0_expf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 1896
; TotalNumSgprs: 9
; NumVgprs: 60
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 7
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 60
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
	.protected      s1_fast_expf            ; -- Begin function s1_fast_expf
	.globl  s1_fast_expf
	.p2align        8
	.type   s1_fast_expf,@function
s1_fast_expf:                           ; @s1_fast_expf
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_lshlrev_b32_e32 v0, 4, v0
	v_mov_b32_e32 v1, 0
	s_load_dword s4, s[4:5], 0x10
	v_lshl_or_b32 v0, s6, 12, v0
	v_lshlrev_b64 v[16:17], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v12, vcc_lo, s0, v16
	v_add_co_ci_u32_e64 v13, null, s1, v17, vcc_lo
	s_clause 0x3
	global_load_dwordx4 v[0:3], v[12:13], off
	global_load_dwordx4 v[4:7], v[12:13], off offset:16
	global_load_dwordx4 v[8:11], v[12:13], off offset:32
	global_load_dwordx4 v[12:15], v[12:13], off offset:48
	s_waitcnt vmcnt(3)
	v_max_f32_e32 v18, v0, v0
	v_max_f32_e32 v18, 0xff61b1e6, v18
	v_cmp_gt_f32_e32 vcc_lo, v1, v18
	v_cndmask_b32_e32 v18, v18, v1, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v2, v18
	v_cndmask_b32_e32 v18, v18, v2, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v3, v18
	v_cndmask_b32_e32 v18, v18, v3, vcc_lo
	s_waitcnt vmcnt(2)
	v_cmp_gt_f32_e32 vcc_lo, v4, v18
	v_cndmask_b32_e32 v18, v18, v4, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v5, v18
	v_cndmask_b32_e32 v18, v18, v5, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v6, v18
	v_cndmask_b32_e32 v18, v18, v6, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v7, v18
	v_cndmask_b32_e32 v18, v18, v7, vcc_lo
	s_waitcnt vmcnt(1)
	v_cmp_gt_f32_e32 vcc_lo, v8, v18
	v_cndmask_b32_e32 v18, v18, v8, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v9, v18
	v_cndmask_b32_e32 v18, v18, v9, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v10, v18
	v_cndmask_b32_e32 v18, v18, v10, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v11, v18
	v_cndmask_b32_e32 v18, v18, v11, vcc_lo
	s_waitcnt vmcnt(0)
	v_cmp_gt_f32_e32 vcc_lo, v12, v18
	v_cndmask_b32_e32 v18, v18, v12, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v13, v18
	v_cndmask_b32_e32 v18, v18, v13, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v14, v18
	v_cndmask_b32_e32 v18, v18, v14, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v15, v18
	v_cndmask_b32_e32 v18, v18, v15, vcc_lo
	v_add_co_u32 v16, vcc_lo, s2, v16
	v_add_co_ci_u32_e64 v17, null, s3, v17, vcc_lo
	v_sub_f32_e32 v0, v0, v18
	v_sub_f32_e32 v1, v1, v18
	v_sub_f32_e32 v2, v2, v18
	v_sub_f32_e32 v3, v3, v18
	v_sub_f32_e32 v4, v4, v18
	v_mul_f32_e32 v0, s4, v0
	v_mul_f32_e32 v1, s4, v1
	v_mul_f32_e32 v2, s4, v2
	v_mul_f32_e32 v3, s4, v3
	v_sub_f32_e32 v5, v5, v18
	v_mul_f32_e32 v0, 0x3fb8aa3b, v0
	v_mul_f32_e32 v1, 0x3fb8aa3b, v1
	v_mul_f32_e32 v2, 0x3fb8aa3b, v2
	v_mul_f32_e32 v4, s4, v4
	v_mul_f32_e32 v3, 0x3fb8aa3b, v3
	v_exp_f32_e32 v0, v0
	v_exp_f32_e32 v1, v1
	v_exp_f32_e32 v2, v2
	v_sub_f32_e32 v6, v6, v18
	v_mul_f32_e32 v5, s4, v5
	v_mul_f32_e32 v4, 0x3fb8aa3b, v4
	v_exp_f32_e32 v3, v3
	v_sub_f32_e32 v7, v7, v18
	v_mul_f32_e32 v6, s4, v6
	v_mul_f32_e32 v5, 0x3fb8aa3b, v5
	v_exp_f32_e32 v4, v4
	v_add_f32_e32 v19, v0, v1
	v_sub_f32_e32 v8, v8, v18
	v_mul_f32_e32 v7, s4, v7
	v_mul_f32_e32 v6, 0x3fb8aa3b, v6
	v_exp_f32_e32 v5, v5
	v_add_f32_e32 v19, v19, v2
	v_sub_f32_e32 v9, v9, v18
	v_mul_f32_e32 v8, s4, v8
	v_mul_f32_e32 v7, 0x3fb8aa3b, v7
	v_exp_f32_e32 v6, v6
	v_add_f32_e32 v19, v19, v3
	v_sub_f32_e32 v10, v10, v18
	v_mul_f32_e32 v9, s4, v9
	v_mul_f32_e32 v8, 0x3fb8aa3b, v8
	v_exp_f32_e32 v7, v7
	v_add_f32_e32 v19, v19, v4
	v_sub_f32_e32 v11, v11, v18
	v_mul_f32_e32 v10, s4, v10
	v_mul_f32_e32 v9, 0x3fb8aa3b, v9
	v_exp_f32_e32 v8, v8
	v_add_f32_e32 v19, v19, v5
	v_sub_f32_e32 v12, v12, v18
	v_mul_f32_e32 v11, s4, v11
	v_mul_f32_e32 v10, 0x3fb8aa3b, v10
	v_exp_f32_e32 v9, v9
	v_add_f32_e32 v19, v19, v6
	v_sub_f32_e32 v13, v13, v18
	v_mul_f32_e32 v12, s4, v12
	v_mul_f32_e32 v11, 0x3fb8aa3b, v11
	v_exp_f32_e32 v10, v10
	v_add_f32_e32 v19, v19, v7
	v_sub_f32_e32 v14, v14, v18
	v_mul_f32_e32 v13, s4, v13
	v_mul_f32_e32 v12, 0x3fb8aa3b, v12
	v_exp_f32_e32 v11, v11
	v_add_f32_e32 v19, v19, v8
	v_sub_f32_e32 v15, v15, v18
	v_mul_f32_e32 v14, s4, v14
	v_mul_f32_e32 v13, 0x3fb8aa3b, v13
	v_exp_f32_e32 v12, v12
	v_add_f32_e32 v19, v19, v9
	v_mul_f32_e32 v15, s4, v15
	v_mul_f32_e32 v14, 0x3fb8aa3b, v14
	v_exp_f32_e32 v13, v13
	v_add_f32_e32 v18, v19, v10
	v_mul_f32_e32 v15, 0x3fb8aa3b, v15
	v_exp_f32_e32 v14, v14
	v_add_f32_e32 v18, v18, v11
	v_exp_f32_e32 v15, v15
	v_add_f32_e32 v18, v18, v12
	v_add_f32_e32 v18, v18, v13
	v_add_f32_e32 v18, v18, v14
	v_add_f32_e32 v18, v18, v15
	v_rcp_f32_e32 v18, v18
	v_mul_f32_e32 v0, v18, v0
	v_mul_f32_e32 v1, v18, v1
	v_mul_f32_e32 v2, v18, v2
	v_mul_f32_e32 v3, v18, v3
	v_mul_f32_e32 v4, v18, v4
	v_mul_f32_e32 v5, v18, v5
	v_mul_f32_e32 v6, v18, v6
	v_mul_f32_e32 v7, v18, v7
	v_mul_f32_e32 v8, v18, v8
	v_mul_f32_e32 v9, v18, v9
	v_mul_f32_e32 v10, v18, v10
	v_mul_f32_e32 v11, v18, v11
	v_mul_f32_e32 v12, v18, v12
	v_mul_f32_e32 v13, v18, v13
	v_mul_f32_e32 v14, v18, v14
	v_mul_f32_e32 v15, v18, v15
	global_store_dwordx4 v[16:17], v[0:3], off
	global_store_dwordx4 v[16:17], v[4:7], off offset:16
	global_store_dwordx4 v[16:17], v[8:11], off offset:32
	global_store_dwordx4 v[16:17], v[12:15], off offset:48
	s_endpgm
.Lfunc_end9:
	.size   s1_fast_expf, .Lfunc_end9-s1_fast_expf
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel s1_fast_expf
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
	        .amdhsa_next_free_vgpr 20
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
	.set .Ls1_fast_expf.num_vgpr, 20
	.set .Ls1_fast_expf.num_agpr, 0
	.set .Ls1_fast_expf.numbered_sgpr, 7
	.set .Ls1_fast_expf.num_named_barrier, 0
	.set .Ls1_fast_expf.private_seg_size, 0
	.set .Ls1_fast_expf.uses_vcc, 1
	.set .Ls1_fast_expf.uses_flat_scratch, 0
	.set .Ls1_fast_expf.has_dyn_sized_stack, 0
	.set .Ls1_fast_expf.has_recursion, 0
	.set .Ls1_fast_expf.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 744
; TotalNumSgprs: 9
; NumVgprs: 20
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 20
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
	.protected      s2_exp2f_log2e          ; -- Begin function s2_exp2f_log2e
	.globl  s2_exp2f_log2e
	.p2align        8
	.type   s2_exp2f_log2e,@function
s2_exp2f_log2e:                         ; @s2_exp2f_log2e
; %bb.0:                                ; %entry
	s_clause 0x1
	s_load_dwordx4 s[16:19], s[4:5], 0x0
	s_load_dword s0, s[4:5], 0x10
	v_lshlrev_b32_e32 v0, 4, v0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 12, v0
	v_lshlrev_b64 v[16:17], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v12, vcc_lo, s16, v16
	v_add_co_ci_u32_e64 v13, null, s17, v17, vcc_lo
	v_mul_f32_e64 v19, 0x3fb8aa3b, s0
	s_clause 0x3
	global_load_dwordx4 v[0:3], v[12:13], off
	global_load_dwordx4 v[4:7], v[12:13], off offset:16
	global_load_dwordx4 v[8:11], v[12:13], off offset:32
	global_load_dwordx4 v[12:15], v[12:13], off offset:48
	s_waitcnt vmcnt(3)
	v_max_f32_e32 v18, v0, v0
	v_max_f32_e32 v18, 0xff61b1e6, v18
	v_cmp_gt_f32_e32 vcc_lo, v1, v18
	v_cndmask_b32_e32 v18, v18, v1, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v2, v18
	v_cndmask_b32_e32 v18, v18, v2, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v3, v18
	v_cndmask_b32_e32 v18, v18, v3, vcc_lo
	s_waitcnt vmcnt(2)
	v_cmp_gt_f32_e32 vcc_lo, v4, v18
	v_cndmask_b32_e32 v18, v18, v4, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v5, v18
	v_cndmask_b32_e32 v18, v18, v5, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v6, v18
	v_cndmask_b32_e32 v18, v18, v6, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v7, v18
	v_cndmask_b32_e32 v18, v18, v7, vcc_lo
	s_waitcnt vmcnt(1)
	v_cmp_gt_f32_e32 vcc_lo, v8, v18
	v_cndmask_b32_e32 v18, v18, v8, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v9, v18
	v_cndmask_b32_e32 v18, v18, v9, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v10, v18
	v_cndmask_b32_e32 v18, v18, v10, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v11, v18
	v_cndmask_b32_e32 v18, v18, v11, vcc_lo
	s_waitcnt vmcnt(0)
	v_cmp_gt_f32_e32 vcc_lo, v12, v18
	v_cndmask_b32_e32 v18, v18, v12, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v13, v18
	v_cndmask_b32_e32 v18, v18, v13, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v14, v18
	v_cndmask_b32_e32 v18, v18, v14, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v15, v18
	v_cndmask_b32_e32 v18, v18, v15, vcc_lo
	v_sub_f32_e32 v1, v1, v18
	v_sub_f32_e32 v0, v0, v18
	v_sub_f32_e32 v7, v7, v18
	v_sub_f32_e32 v6, v6, v18
	v_sub_f32_e32 v5, v5, v18
	v_sub_f32_e32 v4, v4, v18
	v_sub_f32_e32 v3, v3, v18
	v_sub_f32_e32 v2, v2, v18
	v_sub_f32_e32 v11, v11, v18
	v_sub_f32_e32 v10, v10, v18
	v_sub_f32_e32 v9, v9, v18
	v_sub_f32_e32 v8, v8, v18
	v_sub_f32_e32 v12, v12, v18
	v_sub_f32_e32 v13, v13, v18
	v_sub_f32_e32 v14, v14, v18
	v_sub_f32_e32 v15, v15, v18
	v_mul_f32_e32 v18, v19, v0
	v_mul_f32_e32 v20, v19, v1
	v_mul_f32_e32 v21, v19, v2
	v_mul_f32_e32 v22, v19, v3
	v_mul_f32_e32 v23, v19, v4
	v_cmp_gt_f32_e64 s6, 0xc2fc0000, v18
	v_cmp_gt_f32_e64 s5, 0xc2fc0000, v20
	v_cmp_gt_f32_e64 s4, 0xc2fc0000, v21
	v_cmp_gt_f32_e64 s3, 0xc2fc0000, v22
	v_mul_f32_e32 v24, v19, v5
	v_cndmask_b32_e64 v18, 0, 0x42800000, s6
	v_cndmask_b32_e64 v20, 0, 0x42800000, s5
	v_cndmask_b32_e64 v21, 0, 0x42800000, s4
	v_cmp_gt_f32_e64 s2, 0xc2fc0000, v23
	v_cndmask_b32_e64 v22, 0, 0x42800000, s3
	v_fmac_f32_e32 v18, v19, v0
	v_fmac_f32_e32 v20, v19, v1
	v_fmac_f32_e32 v21, v19, v2
	v_mul_f32_e32 v25, v19, v6
	v_cmp_gt_f32_e64 s1, 0xc2fc0000, v24
	v_exp_f32_e32 v2, v18
	v_exp_f32_e32 v1, v20
	v_cndmask_b32_e64 v23, 0, 0x42800000, s2
	v_fmac_f32_e32 v22, v19, v3
	v_cndmask_b32_e64 v3, 0, 0xffffffc0, s5
	v_exp_f32_e32 v20, v21
	v_cndmask_b32_e64 v21, 0, 0xffffffc0, s6
	v_mul_f32_e32 v26, v19, v7
	v_cmp_gt_f32_e64 s0, 0xc2fc0000, v25
	v_cndmask_b32_e64 v24, 0, 0x42800000, s1
	v_fmac_f32_e32 v23, v19, v4
	v_cndmask_b32_e64 v4, 0, 0xffffffc0, s4
	v_exp_f32_e32 v22, v22
	v_ldexp_f32 v1, v1, v3
	v_ldexp_f32 v2, v2, v21
	v_mul_f32_e32 v27, v19, v8
	v_cmp_gt_f32_e32 vcc_lo, 0xc2fc0000, v26
	v_cndmask_b32_e64 v25, 0, 0x42800000, s0
	v_fmac_f32_e32 v24, v19, v5
	v_cndmask_b32_e64 v3, 0, 0xffffffc0, s3
	v_exp_f32_e32 v5, v23
	v_ldexp_f32 v4, v20, v4
	v_add_f32_e32 v20, v2, v1
	v_mul_f32_e32 v28, v19, v9
	v_cndmask_b32_e64 v26, 0, 0x42800000, vcc_lo
	v_cmp_gt_f32_e64 s10, 0xc2fc0000, v27
	v_fmac_f32_e32 v25, v19, v6
	v_cndmask_b32_e64 v6, 0, 0xffffffc0, s2
	v_exp_f32_e32 v21, v24
	v_ldexp_f32 v3, v22, v3
	v_add_f32_e32 v20, v20, v4
	v_mul_f32_e32 v29, v19, v10
	v_cmp_gt_f32_e64 s9, 0xc2fc0000, v28
	v_cndmask_b32_e64 v27, 0, 0x42800000, s10
	v_fmac_f32_e32 v26, v19, v7
	v_cndmask_b32_e64 v7, 0, 0xffffffc0, s1
	v_exp_f32_e32 v22, v25
	v_ldexp_f32 v5, v5, v6
	v_add_f32_e32 v6, v20, v3
	v_mul_f32_e32 v30, v19, v11
	v_cmp_gt_f32_e64 s8, 0xc2fc0000, v29
	v_cndmask_b32_e64 v28, 0, 0x42800000, s9
	v_cndmask_b32_e64 v20, 0, 0xffffffc0, s0
	v_fmac_f32_e32 v27, v19, v8
	v_exp_f32_e32 v8, v26
	v_ldexp_f32 v7, v21, v7
	v_add_f32_e32 v6, v6, v5
	v_mul_f32_e32 v31, v19, v12
	v_cmp_gt_f32_e64 s7, 0xc2fc0000, v30
	v_cndmask_b32_e64 v29, 0, 0x42800000, s8
	v_cndmask_b32_e64 v21, 0, 0xffffffc0, vcc_lo
	v_fmac_f32_e32 v28, v19, v9
	v_exp_f32_e32 v9, v27
	v_ldexp_f32 v20, v22, v20
	v_add_f32_e32 v6, v6, v7
	v_mul_f32_e32 v32, v19, v13
	v_cndmask_b32_e64 v30, 0, 0x42800000, s7
	v_cmp_gt_f32_e64 s11, 0xc2fc0000, v31
	v_fmac_f32_e32 v29, v19, v10
	v_cndmask_b32_e64 v10, 0, 0xffffffc0, s10
	v_exp_f32_e32 v22, v28
	v_ldexp_f32 v8, v8, v21
	v_add_f32_e32 v6, v6, v20
	v_mul_f32_e32 v33, v19, v14
	v_cndmask_b32_e64 v31, 0, 0x42800000, s11
	v_cmp_gt_f32_e64 s12, 0xc2fc0000, v32
	v_fmac_f32_e32 v30, v19, v11
	v_cndmask_b32_e64 v11, 0, 0xffffffc0, s9
	v_exp_f32_e32 v21, v29
	v_ldexp_f32 v9, v9, v10
	v_add_f32_e32 v6, v6, v8
	v_mul_f32_e32 v34, v19, v15
	v_cndmask_b32_e64 v32, 0, 0x42800000, s12
	v_cmp_gt_f32_e64 s13, 0xc2fc0000, v33
	v_cndmask_b32_e64 v10, 0, 0xffffffc0, s8
	v_fmac_f32_e32 v31, v19, v12
	v_exp_f32_e32 v12, v30
	v_ldexp_f32 v11, v22, v11
	v_add_f32_e32 v6, v6, v9
	v_cndmask_b32_e64 v0, 0, 0x42800000, s13
	v_cmp_gt_f32_e64 s14, 0xc2fc0000, v34
	v_cndmask_b32_e64 v22, 0, 0xffffffc0, s7
	v_fmac_f32_e32 v32, v19, v13
	v_exp_f32_e32 v13, v31
	v_ldexp_f32 v10, v21, v10
	v_add_f32_e32 v6, v6, v11
	v_cndmask_b32_e64 v18, 0, 0x42800000, s14
	v_cndmask_b32_e64 v21, 0, 0xffffffc0, s11
	v_fmac_f32_e32 v0, v19, v14
	v_exp_f32_e32 v14, v32
	v_ldexp_f32 v12, v12, v22
	v_add_f32_e32 v6, v6, v10
	v_cndmask_b32_e64 v22, 0, 0xffffffc0, s12
	v_fmac_f32_e32 v18, v19, v15
	v_exp_f32_e32 v0, v0
	v_ldexp_f32 v13, v13, v21
	v_add_f32_e32 v6, v6, v12
	v_cndmask_b32_e64 v15, 0, 0xffffffc0, s13
	v_exp_f32_e32 v18, v18
	v_ldexp_f32 v14, v14, v22
	v_cndmask_b32_e64 v19, 0, 0xffffffc0, s14
	v_add_f32_e32 v6, v6, v13
	v_add_co_u32 v16, vcc_lo, s18, v16
	v_ldexp_f32 v15, v0, v15
	v_add_co_ci_u32_e64 v17, null, s19, v17, vcc_lo
	v_add_f32_e32 v0, v6, v14
	v_ldexp_f32 v18, v18, v19
	v_add_f32_e32 v0, v0, v15
	v_add_f32_e32 v0, v0, v18
	v_rcp_f32_e32 v19, v0
	v_mul_f32_e32 v0, v19, v2
	v_mul_f32_e32 v1, v19, v1
	v_mul_f32_e32 v2, v19, v4
	v_mul_f32_e32 v3, v19, v3
	v_mul_f32_e32 v4, v19, v5
	v_mul_f32_e32 v5, v19, v7
	v_mul_f32_e32 v6, v19, v20
	v_mul_f32_e32 v7, v19, v8
	v_mul_f32_e32 v8, v19, v9
	v_mul_f32_e32 v9, v19, v11
	v_mul_f32_e32 v10, v19, v10
	v_mul_f32_e32 v11, v19, v12
	v_mul_f32_e32 v12, v19, v13
	v_mul_f32_e32 v13, v19, v14
	v_mul_f32_e32 v14, v19, v15
	v_mul_f32_e32 v15, v19, v18
	global_store_dwordx4 v[16:17], v[0:3], off
	global_store_dwordx4 v[16:17], v[4:7], off offset:16
	global_store_dwordx4 v[16:17], v[8:11], off offset:32
	global_store_dwordx4 v[16:17], v[12:15], off offset:48
	s_endpgm
.Lfunc_end10:
	.size   s2_exp2f_log2e, .Lfunc_end10-s2_exp2f_log2e
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel s2_exp2f_log2e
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
	        .amdhsa_next_free_vgpr 35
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
	                                ; -- End function
	.set .Ls2_exp2f_log2e.num_vgpr, 35
	.set .Ls2_exp2f_log2e.num_agpr, 0
	.set .Ls2_exp2f_log2e.numbered_sgpr, 20
	.set .Ls2_exp2f_log2e.num_named_barrier, 0
	.set .Ls2_exp2f_log2e.private_seg_size, 0
	.set .Ls2_exp2f_log2e.uses_vcc, 1
	.set .Ls2_exp2f_log2e.uses_flat_scratch, 0
	.set .Ls2_exp2f_log2e.has_dyn_sized_stack, 0
	.set .Ls2_exp2f_log2e.has_recursion, 0
	.set .Ls2_exp2f_log2e.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 1396
; TotalNumSgprs: 22
; NumVgprs: 35
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 4
; NumSGPRsForWavesPerEU: 22
; NumVGPRsForWavesPerEU: 35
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
	.protected      s3_amdgcn_exp2_log2e    ; -- Begin function s3_amdgcn_exp2_log2e
	.globl  s3_amdgcn_exp2_log2e
	.p2align        8
	.type   s3_amdgcn_exp2_log2e,@function
s3_amdgcn_exp2_log2e:                   ; @s3_amdgcn_exp2_log2e
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_lshlrev_b32_e32 v0, 4, v0
	v_mov_b32_e32 v1, 0
	s_load_dword s4, s[4:5], 0x10
	v_lshl_or_b32 v0, s6, 12, v0
	v_lshlrev_b64 v[16:17], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v12, vcc_lo, s0, v16
	v_add_co_ci_u32_e64 v13, null, s1, v17, vcc_lo
	v_mul_f32_e64 v19, 0x3fb8aa3b, s4
	s_clause 0x3
	global_load_dwordx4 v[0:3], v[12:13], off
	global_load_dwordx4 v[4:7], v[12:13], off offset:16
	global_load_dwordx4 v[8:11], v[12:13], off offset:32
	global_load_dwordx4 v[12:15], v[12:13], off offset:48
	s_waitcnt vmcnt(3)
	v_max_f32_e32 v18, v0, v0
	v_max_f32_e32 v18, 0xff61b1e6, v18
	v_cmp_gt_f32_e32 vcc_lo, v1, v18
	v_cndmask_b32_e32 v18, v18, v1, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v2, v18
	v_cndmask_b32_e32 v18, v18, v2, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v3, v18
	v_cndmask_b32_e32 v18, v18, v3, vcc_lo
	s_waitcnt vmcnt(2)
	v_cmp_gt_f32_e32 vcc_lo, v4, v18
	v_cndmask_b32_e32 v18, v18, v4, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v5, v18
	v_cndmask_b32_e32 v18, v18, v5, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v6, v18
	v_cndmask_b32_e32 v18, v18, v6, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v7, v18
	v_cndmask_b32_e32 v18, v18, v7, vcc_lo
	s_waitcnt vmcnt(1)
	v_cmp_gt_f32_e32 vcc_lo, v8, v18
	v_cndmask_b32_e32 v18, v18, v8, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v9, v18
	v_cndmask_b32_e32 v18, v18, v9, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v10, v18
	v_cndmask_b32_e32 v18, v18, v10, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v11, v18
	v_cndmask_b32_e32 v18, v18, v11, vcc_lo
	s_waitcnt vmcnt(0)
	v_cmp_gt_f32_e32 vcc_lo, v12, v18
	v_cndmask_b32_e32 v18, v18, v12, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v13, v18
	v_cndmask_b32_e32 v18, v18, v13, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v14, v18
	v_cndmask_b32_e32 v18, v18, v14, vcc_lo
	v_cmp_gt_f32_e32 vcc_lo, v15, v18
	v_cndmask_b32_e32 v18, v18, v15, vcc_lo
	v_add_co_u32 v16, vcc_lo, s2, v16
	v_add_co_ci_u32_e64 v17, null, s3, v17, vcc_lo
	v_sub_f32_e32 v0, v0, v18
	v_sub_f32_e32 v1, v1, v18
	v_sub_f32_e32 v2, v2, v18
	v_sub_f32_e32 v3, v3, v18
	v_sub_f32_e32 v4, v4, v18
	v_mul_f32_e32 v0, v19, v0
	v_mul_f32_e32 v1, v19, v1
	v_mul_f32_e32 v2, v19, v2
	v_mul_f32_e32 v3, v19, v3
	v_sub_f32_e32 v5, v5, v18
	v_exp_f32_e32 v0, v0
	v_exp_f32_e32 v1, v1
	v_exp_f32_e32 v2, v2
	v_mul_f32_e32 v4, v19, v4
	v_exp_f32_e32 v3, v3
	v_sub_f32_e32 v6, v6, v18
	v_mul_f32_e32 v5, v19, v5
	v_sub_f32_e32 v7, v7, v18
	v_exp_f32_e32 v4, v4
	v_sub_f32_e32 v8, v8, v18
	v_mul_f32_e32 v6, v19, v6
	v_add_f32_e32 v20, v0, v1
	v_exp_f32_e32 v5, v5
	v_mul_f32_e32 v7, v19, v7
	v_sub_f32_e32 v9, v9, v18
	v_exp_f32_e32 v6, v6
	v_add_f32_e32 v20, v20, v2
	v_mul_f32_e32 v8, v19, v8
	v_exp_f32_e32 v7, v7
	v_sub_f32_e32 v10, v10, v18
	v_mul_f32_e32 v9, v19, v9
	v_add_f32_e32 v20, v20, v3
	v_exp_f32_e32 v8, v8
	v_sub_f32_e32 v11, v11, v18
	v_mul_f32_e32 v10, v19, v10
	v_exp_f32_e32 v9, v9
	v_add_f32_e32 v20, v20, v4
	v_sub_f32_e32 v12, v12, v18
	v_mul_f32_e32 v11, v19, v11
	v_exp_f32_e32 v10, v10
	v_sub_f32_e32 v13, v13, v18
	v_add_f32_e32 v20, v20, v5
	v_mul_f32_e32 v12, v19, v12
	v_exp_f32_e32 v11, v11
	v_sub_f32_e32 v14, v14, v18
	v_mul_f32_e32 v13, v19, v13
	v_add_f32_e32 v20, v20, v6
	v_exp_f32_e32 v12, v12
	v_sub_f32_e32 v15, v15, v18
	v_mul_f32_e32 v14, v19, v14
	v_exp_f32_e32 v13, v13
	v_add_f32_e32 v20, v20, v7
	v_mul_f32_e32 v15, v19, v15
	v_exp_f32_e32 v14, v14
	v_add_f32_e32 v20, v20, v8
	v_exp_f32_e32 v15, v15
	v_add_f32_e32 v20, v20, v9
	v_add_f32_e32 v20, v20, v10
	v_add_f32_e32 v18, v20, v11
	v_add_f32_e32 v18, v18, v12
	v_add_f32_e32 v18, v18, v13
	v_add_f32_e32 v18, v18, v14
	v_add_f32_e32 v18, v18, v15
	v_rcp_f32_e32 v18, v18
	v_mul_f32_e32 v0, v18, v0
	v_mul_f32_e32 v1, v18, v1
	v_mul_f32_e32 v2, v18, v2
	v_mul_f32_e32 v3, v18, v3
	v_mul_f32_e32 v4, v18, v4
	v_mul_f32_e32 v5, v18, v5
	v_mul_f32_e32 v6, v18, v6
	v_mul_f32_e32 v7, v18, v7
	v_mul_f32_e32 v8, v18, v8
	v_mul_f32_e32 v9, v18, v9
	v_mul_f32_e32 v10, v18, v10
	v_mul_f32_e32 v11, v18, v11
	v_mul_f32_e32 v12, v18, v12
	v_mul_f32_e32 v13, v18, v13
	v_mul_f32_e32 v14, v18, v14
	v_mul_f32_e32 v15, v18, v15
	global_store_dwordx4 v[16:17], v[0:3], off
	global_store_dwordx4 v[16:17], v[4:7], off offset:16
	global_store_dwordx4 v[16:17], v[8:11], off offset:32
	global_store_dwordx4 v[16:17], v[12:15], off offset:48
	s_endpgm
.Lfunc_end11:
	.size   s3_amdgcn_exp2_log2e, .Lfunc_end11-s3_amdgcn_exp2_log2e
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel s3_amdgcn_exp2_log2e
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
	        .amdhsa_next_free_vgpr 21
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
	.set .Ls3_amdgcn_exp2_log2e.num_vgpr, 21
	.set .Ls3_amdgcn_exp2_log2e.num_agpr, 0
	.set .Ls3_amdgcn_exp2_log2e.numbered_sgpr, 7
	.set .Ls3_amdgcn_exp2_log2e.num_named_barrier, 0
	.set .Ls3_amdgcn_exp2_log2e.private_seg_size, 0
	.set .Ls3_amdgcn_exp2_log2e.uses_vcc, 1
	.set .Ls3_amdgcn_exp2_log2e.uses_flat_scratch, 0
	.set .Ls3_amdgcn_exp2_log2e.has_dyn_sized_stack, 0
	.set .Ls3_amdgcn_exp2_log2e.has_recursion, 0
	.set .Ls3_amdgcn_exp2_log2e.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 628
; TotalNumSgprs: 9
; NumVgprs: 21
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 21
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
	.type   __hip_cuid_2ea39bc9bba9bd,@object ; @__hip_cuid_2ea39bc9bba9bd
	.section        .bss,"aw",@nobits
	.globl  __hip_cuid_2ea39bc9bba9bd
__hip_cuid_2ea39bc9bba9bd:
	.byte   0                               ; 0x0
	.size   __hip_cuid_2ea39bc9bba9bd, 1

	.ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
	.section        ".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_2ea39bc9bba9bd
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
.name:           e0_expf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         e0_expf.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     6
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
.name:           e1_fast_expf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         e1_fast_expf.kd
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
.name:           e2_exp2f
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         e2_exp2f.kd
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
.name:           e3_amdgcn_exp2
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         e3_amdgcn_exp2.kd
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
.name:           l0_logf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         l0_logf.kd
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
.name:           l1_fast_logf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         l1_fast_logf.kd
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
.name:           l2_log2f
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         l2_log2f.kd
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
.name:           l3_amdgcn_log
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         l3_amdgcn_log.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           s.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           p.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           scale
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           s0_expf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         s0_expf.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     60
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           s.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           p.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           scale
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           s1_fast_expf
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         s1_fast_expf.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     20
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           s.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           p.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           scale
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           s2_exp2f_log2e
.private_segment_fixed_size: 0
.sgpr_count:     22
.sgpr_spill_count: 0
.symbol:         s2_exp2f_log2e.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     35
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .address_space:  global
.name:           s.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .address_space:  global
.name:           p.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           scale
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           s3_amdgcn_exp2_log2e
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         s3_amdgcn_exp2_log2e.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     21
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata