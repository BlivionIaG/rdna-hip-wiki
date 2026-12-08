        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.amdhsa_code_object_version 6
	.text
	.protected      k0_div                  ; -- Begin function k0_div
	.globl  k0_div
	.p2align        8
	.type   k0_div,@function
k0_div:                                 ; @k0_div
; %bb.0:                                ; %entry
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
	s_waitcnt vmcnt(0)
	v_div_scale_f32 v4, null, v3, v3, v2
	v_div_scale_f32 v6, vcc_lo, v2, v3, v2
	v_rcp_f32_e32 v5, v4
	s_denorm_mode 15
	v_fma_f32 v7, -v4, v5, 1.0
	v_fmac_f32_e32 v5, v7, v5
	v_mul_f32_e32 v7, v6, v5
	v_fma_f32 v8, -v4, v7, v6
	v_fmac_f32_e32 v7, v8, v5
	v_fma_f32 v4, -v4, v7, v6
	s_denorm_mode 12
	v_div_fmas_f32 v4, v4, v5, v7
	v_add_co_u32 v0, vcc_lo, s4, v0
	v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
	v_div_fixup_f32 v2, v4, v3, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end0:
	.size   k0_div, .Lfunc_end0-k0_div
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k0_div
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
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk0_div.num_vgpr, 9
	.set .Lk0_div.num_agpr, 0
	.set .Lk0_div.numbered_sgpr, 7
	.set .Lk0_div.num_named_barrier, 0
	.set .Lk0_div.private_seg_size, 0
	.set .Lk0_div.uses_vcc, 1
	.set .Lk0_div.uses_flat_scratch, 0
	.set .Lk0_div.has_dyn_sized_stack, 0
	.set .Lk0_div.has_recursion, 0
	.set .Lk0_div.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 200
; TotalNumSgprs: 9
; NumVgprs: 9
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 9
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
	.protected      k1_fdividef             ; -- Begin function k1_fdividef
	.globl  k1_fdividef
	.p2align        8
	.type   k1_fdividef,@function
k1_fdividef:                            ; @k1_fdividef
; %bb.0:                                ; %entry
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
	s_waitcnt vmcnt(0)
	v_div_scale_f32 v4, null, v3, v3, v2
	v_div_scale_f32 v6, vcc_lo, v2, v3, v2
	v_rcp_f32_e32 v5, v4
	s_denorm_mode 15
	v_fma_f32 v7, -v4, v5, 1.0
	v_fmac_f32_e32 v5, v7, v5
	v_mul_f32_e32 v7, v6, v5
	v_fma_f32 v8, -v4, v7, v6
	v_fmac_f32_e32 v7, v8, v5
	v_fma_f32 v4, -v4, v7, v6
	s_denorm_mode 12
	v_div_fmas_f32 v4, v4, v5, v7
	v_add_co_u32 v0, vcc_lo, s4, v0
	v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
	v_div_fixup_f32 v2, v4, v3, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end1:
	.size   k1_fdividef, .Lfunc_end1-k1_fdividef
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k1_fdividef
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
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk1_fdividef.num_vgpr, 9
	.set .Lk1_fdividef.num_agpr, 0
	.set .Lk1_fdividef.numbered_sgpr, 7
	.set .Lk1_fdividef.num_named_barrier, 0
	.set .Lk1_fdividef.private_seg_size, 0
	.set .Lk1_fdividef.uses_vcc, 1
	.set .Lk1_fdividef.uses_flat_scratch, 0
	.set .Lk1_fdividef.has_dyn_sized_stack, 0
	.set .Lk1_fdividef.has_recursion, 0
	.set .Lk1_fdividef.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 200
; TotalNumSgprs: 9
; NumVgprs: 9
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 9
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
	.protected      k2_rcp_builtin          ; -- Begin function k2_rcp_builtin
	.globl  k2_rcp_builtin
	.p2align        8
	.type   k2_rcp_builtin,@function
k2_rcp_builtin:                         ; @k2_rcp_builtin
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	s_load_dwordx2 s[4:5], s[4:5], 0x10
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v3, null, s3, v1, vcc_lo
	global_load_dword v4, v[2:3], off
	v_add_co_u32 v2, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v3, null, s1, v1, vcc_lo
	v_add_co_u32 v0, vcc_lo, s4, v0
	v_add_co_ci_u32_e64 v1, null, s5, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(1)
	v_rcp_f32_e32 v3, v4
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end2:
	.size   k2_rcp_builtin, .Lfunc_end2-k2_rcp_builtin
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k2_rcp_builtin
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
	        .amdhsa_next_free_vgpr 5
	        .amdhsa_next_free_sgpr 7
	        .amdhsa_reserve_vcc 1
	        .amdhsa_reserve_flat_scratch 0
	        .amdhsa_float_round_mode_32 0
	        .amdhsa_float_round_mode_16_64 0
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk2_rcp_builtin.num_vgpr, 5
	.set .Lk2_rcp_builtin.num_agpr, 0
	.set .Lk2_rcp_builtin.numbered_sgpr, 7
	.set .Lk2_rcp_builtin.num_named_barrier, 0
	.set .Lk2_rcp_builtin.private_seg_size, 0
	.set .Lk2_rcp_builtin.uses_vcc, 1
	.set .Lk2_rcp_builtin.uses_flat_scratch, 0
	.set .Lk2_rcp_builtin.has_dyn_sized_stack, 0
	.set .Lk2_rcp_builtin.has_recursion, 0
	.set .Lk2_rcp_builtin.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 132
; TotalNumSgprs: 9
; NumVgprs: 5
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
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
	.protected      k3_recip                ; -- Begin function k3_recip
	.globl  k3_recip
	.p2align        8
	.type   k3_recip,@function
k3_recip:                               ; @k3_recip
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
	v_div_scale_f32 v3, null, v2, v2, 1.0
	v_div_scale_f32 v5, vcc_lo, 1.0, v2, 1.0
	v_rcp_f32_e32 v4, v3
	s_denorm_mode 15
	v_fma_f32 v6, -v3, v4, 1.0
	v_fmac_f32_e32 v4, v6, v4
	v_mul_f32_e32 v6, v5, v4
	v_fma_f32 v7, -v3, v6, v5
	v_fmac_f32_e32 v6, v7, v4
	v_fma_f32 v3, -v3, v6, v5
	s_denorm_mode 12
	v_div_fmas_f32 v3, v3, v4, v6
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_div_fixup_f32 v2, v3, v2, 1.0
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end3:
	.size   k3_recip, .Lfunc_end3-k3_recip
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k3_recip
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
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk3_recip.num_vgpr, 8
	.set .Lk3_recip.num_agpr, 0
	.set .Lk3_recip.numbered_sgpr, 7
	.set .Lk3_recip.num_named_barrier, 0
	.set .Lk3_recip.private_seg_size, 0
	.set .Lk3_recip.uses_vcc, 1
	.set .Lk3_recip.uses_flat_scratch, 0
	.set .Lk3_recip.has_dyn_sized_stack, 0
	.set .Lk3_recip.has_recursion, 0
	.set .Lk3_recip.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 168
; TotalNumSgprs: 9
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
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
	.protected      k4_inv_sqrt             ; -- Begin function k4_inv_sqrt
	.globl  k4_inv_sqrt
	.p2align        8
	.type   k4_inv_sqrt,@function
k4_inv_sqrt:                            ; @k4_inv_sqrt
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
	v_rsq_f32_e32 v3, v2
	v_mul_f32_e32 v4, v2, v3
	v_mul_f32_e32 v3, 0.5, v3
	v_fma_f32 v5, -v3, v4, 0.5
	v_fmac_f32_e32 v4, v4, v5
	v_fmac_f32_e32 v3, v3, v5
	v_fma_f32 v5, -v4, v4, v2
	v_fmac_f32_e32 v4, v5, v3
	v_mul_f32_e32 v3, 0x37800000, v4
	v_cndmask_b32_e32 v3, v4, v3, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v2, 0x260
	v_cndmask_b32_e32 v2, v3, v2, vcc_lo
	v_div_scale_f32 v3, null, v2, v2, 1.0
	v_div_scale_f32 v5, vcc_lo, 1.0, v2, 1.0
	v_rcp_f32_e32 v4, v3
	s_denorm_mode 15
	v_fma_f32 v6, -v3, v4, 1.0
	v_fmac_f32_e32 v4, v6, v4
	v_mul_f32_e32 v6, v5, v4
	v_fma_f32 v7, -v3, v6, v5
	v_fmac_f32_e32 v6, v7, v4
	v_fma_f32 v3, -v3, v6, v5
	s_denorm_mode 12
	v_div_fmas_f32 v3, v3, v4, v6
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	v_div_fixup_f32 v2, v3, v2, 1.0
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end4:
	.size   k4_inv_sqrt, .Lfunc_end4-k4_inv_sqrt
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k4_inv_sqrt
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
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk4_inv_sqrt.num_vgpr, 8
	.set .Lk4_inv_sqrt.num_agpr, 0
	.set .Lk4_inv_sqrt.numbered_sgpr, 7
	.set .Lk4_inv_sqrt.num_named_barrier, 0
	.set .Lk4_inv_sqrt.private_seg_size, 0
	.set .Lk4_inv_sqrt.uses_vcc, 1
	.set .Lk4_inv_sqrt.uses_flat_scratch, 0
	.set .Lk4_inv_sqrt.has_dyn_sized_stack, 0
	.set .Lk4_inv_sqrt.has_recursion, 0
	.set .Lk4_inv_sqrt.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 256
; TotalNumSgprs: 9
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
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
	.protected      k5_rsq_builtin          ; -- Begin function k5_rsq_builtin
	.globl  k5_rsq_builtin
	.p2align        8
	.type   k5_rsq_builtin,@function
k5_rsq_builtin:                         ; @k5_rsq_builtin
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
.Lfunc_end5:
	.size   k5_rsq_builtin, .Lfunc_end5-k5_rsq_builtin
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k5_rsq_builtin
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
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk5_rsq_builtin.num_vgpr, 4
	.set .Lk5_rsq_builtin.num_agpr, 0
	.set .Lk5_rsq_builtin.numbered_sgpr, 7
	.set .Lk5_rsq_builtin.num_named_barrier, 0
	.set .Lk5_rsq_builtin.private_seg_size, 0
	.set .Lk5_rsq_builtin.uses_vcc, 1
	.set .Lk5_rsq_builtin.uses_flat_scratch, 0
	.set .Lk5_rsq_builtin.has_dyn_sized_stack, 0
	.set .Lk5_rsq_builtin.has_recursion, 0
	.set .Lk5_rsq_builtin.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 92
; TotalNumSgprs: 9
; NumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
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
	.protected      k6_epi_div8             ; -- Begin function k6_epi_div8
	.globl  k6_epi_div8
	.p2align        8
	.type   k6_epi_div8,@function
k6_epi_div8:                            ; @k6_epi_div8
; %bb.0:                                ; %entry
	s_clause 0x1
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_load_dwordx2 s[0:1], s[4:5], 0x10
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 3, v0
	v_lshlrev_b64 v[8:9], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s10, v2
	v_add_co_ci_u32_e64 v1, null, s11, v3, vcc_lo
	v_add_co_u32 v4, vcc_lo, s8, v8
	v_add_co_ci_u32_e64 v5, null, s9, v9, vcc_lo
	global_load_dword v10, v[0:1], off
	s_clause 0x1
	global_load_dwordx4 v[0:3], v[4:5], off
	global_load_dwordx4 v[4:7], v[4:5], off offset:16
	s_waitcnt vmcnt(1)
	v_div_scale_f32 v11, null, v10, v10, v0
	v_div_scale_f32 v13, vcc_lo, v0, v10, v0
	v_rcp_f32_e32 v12, v11
	s_denorm_mode 15
	v_fma_f32 v14, -v11, v12, 1.0
	v_fmac_f32_e32 v12, v14, v12
	v_mul_f32_e32 v14, v13, v12
	v_fma_f32 v15, -v11, v14, v13
	v_fmac_f32_e32 v14, v15, v12
	v_fma_f32 v11, -v11, v14, v13
	s_denorm_mode 12
	v_div_scale_f32 v13, null, v10, v10, v1
	v_div_fmas_f32 v11, v11, v12, v14
	v_div_scale_f32 v12, vcc_lo, v1, v10, v1
	v_rcp_f32_e32 v15, v13
	v_div_fixup_f32 v0, v11, v10, v0
	s_denorm_mode 15
	v_fma_f32 v11, -v13, v15, 1.0
	v_fmac_f32_e32 v15, v11, v15
	v_mul_f32_e32 v11, v12, v15
	v_fma_f32 v14, -v13, v11, v12
	v_fmac_f32_e32 v11, v14, v15
	v_fma_f32 v12, -v13, v11, v12
	s_denorm_mode 12
	v_div_scale_f32 v13, null, v10, v10, v2
	v_div_fmas_f32 v11, v12, v15, v11
	v_div_scale_f32 v12, vcc_lo, v2, v10, v2
	v_rcp_f32_e32 v14, v13
	v_div_fixup_f32 v1, v11, v10, v1
	s_denorm_mode 15
	v_fma_f32 v11, -v13, v14, 1.0
	v_fmac_f32_e32 v14, v11, v14
	v_mul_f32_e32 v11, v12, v14
	v_fma_f32 v15, -v13, v11, v12
	v_fmac_f32_e32 v11, v15, v14
	v_fma_f32 v12, -v13, v11, v12
	s_denorm_mode 12
	v_div_scale_f32 v13, null, v10, v10, v3
	v_div_fmas_f32 v11, v12, v14, v11
	v_div_scale_f32 v12, vcc_lo, v3, v10, v3
	v_rcp_f32_e32 v15, v13
	v_div_fixup_f32 v2, v11, v10, v2
	s_denorm_mode 15
	v_fma_f32 v11, -v13, v15, 1.0
	v_fmac_f32_e32 v15, v11, v15
	v_mul_f32_e32 v11, v12, v15
	v_fma_f32 v14, -v13, v11, v12
	v_fmac_f32_e32 v11, v14, v15
	v_fma_f32 v12, -v13, v11, v12
	s_denorm_mode 12
	s_waitcnt vmcnt(0)
	v_div_scale_f32 v13, null, v10, v10, v4
	v_div_fmas_f32 v11, v12, v15, v11
	v_div_scale_f32 v12, vcc_lo, v4, v10, v4
	v_rcp_f32_e32 v14, v13
	v_div_fixup_f32 v3, v11, v10, v3
	s_denorm_mode 15
	v_fma_f32 v11, -v13, v14, 1.0
	v_fmac_f32_e32 v14, v11, v14
	v_mul_f32_e32 v11, v12, v14
	v_fma_f32 v15, -v13, v11, v12
	v_fmac_f32_e32 v11, v15, v14
	v_fma_f32 v12, -v13, v11, v12
	s_denorm_mode 12
	v_div_scale_f32 v13, null, v10, v10, v5
	v_div_fmas_f32 v11, v12, v14, v11
	v_div_scale_f32 v12, vcc_lo, v5, v10, v5
	v_rcp_f32_e32 v15, v13
	v_div_fixup_f32 v4, v11, v10, v4
	s_denorm_mode 15
	v_fma_f32 v11, -v13, v15, 1.0
	v_fmac_f32_e32 v15, v11, v15
	v_mul_f32_e32 v11, v12, v15
	v_fma_f32 v14, -v13, v11, v12
	v_fmac_f32_e32 v11, v14, v15
	v_fma_f32 v12, -v13, v11, v12
	s_denorm_mode 12
	v_div_scale_f32 v13, null, v10, v10, v6
	v_div_fmas_f32 v11, v12, v15, v11
	v_div_scale_f32 v12, vcc_lo, v6, v10, v6
	v_rcp_f32_e32 v14, v13
	v_div_fixup_f32 v5, v11, v10, v5
	s_denorm_mode 15
	v_fma_f32 v11, -v13, v14, 1.0
	v_fmac_f32_e32 v14, v11, v14
	v_mul_f32_e32 v11, v12, v14
	v_fma_f32 v15, -v13, v11, v12
	v_fmac_f32_e32 v11, v15, v14
	v_fma_f32 v12, -v13, v11, v12
	s_denorm_mode 12
	v_div_scale_f32 v13, null, v10, v10, v7
	v_div_fmas_f32 v11, v12, v14, v11
	v_rcp_f32_e32 v15, v13
	v_div_fixup_f32 v6, v11, v10, v6
	v_div_scale_f32 v11, vcc_lo, v7, v10, v7
	s_denorm_mode 15
	v_fma_f32 v12, -v13, v15, 1.0
	v_fmac_f32_e32 v15, v12, v15
	v_mul_f32_e32 v12, v11, v15
	v_fma_f32 v14, -v13, v12, v11
	v_fmac_f32_e32 v12, v14, v15
	v_fma_f32 v11, -v13, v12, v11
	s_denorm_mode 12
	v_div_fmas_f32 v11, v11, v15, v12
	v_add_co_u32 v8, vcc_lo, s0, v8
	v_add_co_ci_u32_e64 v9, null, s1, v9, vcc_lo
	v_div_fixup_f32 v7, v11, v10, v7
	global_store_dwordx4 v[8:9], v[0:3], off
	global_store_dwordx4 v[8:9], v[4:7], off offset:16
	s_endpgm
.Lfunc_end6:
	.size   k6_epi_div8, .Lfunc_end6-k6_epi_div8
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k6_epi_div8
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
	        .amdhsa_next_free_sgpr 12
	        .amdhsa_reserve_vcc 1
	        .amdhsa_reserve_flat_scratch 0
	        .amdhsa_float_round_mode_32 0
	        .amdhsa_float_round_mode_16_64 0
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk6_epi_div8.num_vgpr, 16
	.set .Lk6_epi_div8.num_agpr, 0
	.set .Lk6_epi_div8.numbered_sgpr, 12
	.set .Lk6_epi_div8.num_named_barrier, 0
	.set .Lk6_epi_div8.private_seg_size, 0
	.set .Lk6_epi_div8.uses_vcc, 1
	.set .Lk6_epi_div8.uses_flat_scratch, 0
	.set .Lk6_epi_div8.has_dyn_sized_stack, 0
	.set .Lk6_epi_div8.has_recursion, 0
	.set .Lk6_epi_div8.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 800
; TotalNumSgprs: 14
; NumVgprs: 16
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 14
; NumVGPRsForWavesPerEU: 16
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
	.protected      k7_epi_rcp8             ; -- Begin function k7_epi_rcp8
	.globl  k7_epi_rcp8
	.p2align        8
	.type   k7_epi_rcp8,@function
k7_epi_rcp8:                            ; @k7_epi_rcp8
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	s_load_dwordx2 s[4:5], s[4:5], 0x10
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 3, v0
	v_lshlrev_b64 v[8:9], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s2, v2
	v_add_co_ci_u32_e64 v3, null, s3, v3, vcc_lo
	v_add_co_u32 v4, vcc_lo, s0, v8
	v_add_co_ci_u32_e64 v5, null, s1, v9, vcc_lo
	global_load_dword v10, v[2:3], off
	s_clause 0x1
	global_load_dwordx4 v[0:3], v[4:5], off
	global_load_dwordx4 v[4:7], v[4:5], off offset:16
	s_waitcnt vmcnt(2)
	v_div_scale_f32 v11, null, v10, v10, 1.0
	v_div_scale_f32 v13, vcc_lo, 1.0, v10, 1.0
	v_rcp_f32_e32 v12, v11
	s_denorm_mode 15
	v_fma_f32 v14, -v11, v12, 1.0
	v_fmac_f32_e32 v12, v14, v12
	v_mul_f32_e32 v14, v13, v12
	v_fma_f32 v15, -v11, v14, v13
	v_fmac_f32_e32 v14, v15, v12
	v_fma_f32 v11, -v11, v14, v13
	s_denorm_mode 12
	v_div_fmas_f32 v11, v11, v12, v14
	v_add_co_u32 v8, vcc_lo, s4, v8
	v_add_co_ci_u32_e64 v9, null, s5, v9, vcc_lo
	v_div_fixup_f32 v10, v11, v10, 1.0
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v0, v10, v0
	v_mul_f32_e32 v1, v10, v1
	v_mul_f32_e32 v2, v10, v2
	v_mul_f32_e32 v3, v10, v3
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v4, v10, v4
	v_mul_f32_e32 v5, v10, v5
	v_mul_f32_e32 v6, v10, v6
	v_mul_f32_e32 v7, v10, v7
	global_store_dwordx4 v[8:9], v[0:3], off
	global_store_dwordx4 v[8:9], v[4:7], off offset:16
	s_endpgm
.Lfunc_end7:
	.size   k7_epi_rcp8, .Lfunc_end7-k7_epi_rcp8
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k7_epi_rcp8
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
	        .amdhsa_float_denorm_mode_32 0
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
	.set .Lk7_epi_rcp8.num_vgpr, 16
	.set .Lk7_epi_rcp8.num_agpr, 0
	.set .Lk7_epi_rcp8.numbered_sgpr, 7
	.set .Lk7_epi_rcp8.num_named_barrier, 0
	.set .Lk7_epi_rcp8.private_seg_size, 0
	.set .Lk7_epi_rcp8.uses_vcc, 1
	.set .Lk7_epi_rcp8.uses_flat_scratch, 0
	.set .Lk7_epi_rcp8.has_dyn_sized_stack, 0
	.set .Lk7_epi_rcp8.has_recursion, 0
	.set .Lk7_epi_rcp8.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 272
; TotalNumSgprs: 9
; NumVgprs: 16
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 192
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 16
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
	.type   __hip_cuid_f09e3c55142b59e5,@object ; @__hip_cuid_f09e3c55142b59e5
	.section        .bss,"aw",@nobits
	.globl  __hip_cuid_f09e3c55142b59e5
__hip_cuid_f09e3c55142b59e5:
	.byte   0                               ; 0x0
	.size   __hip_cuid_f09e3c55142b59e5, 1

	.ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
	.section        ".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_f09e3c55142b59e5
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
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k0_div
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k0_div.kd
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
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k1_fdividef
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k1_fdividef.kd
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
.name:           o.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 24
.max_flat_workgroup_size: 256
.name:           k2_rcp_builtin
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k2_rcp_builtin.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     5
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k3_recip
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k3_recip.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k4_inv_sqrt
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k4_inv_sqrt.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     8
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           b.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           o.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k5_rsq_builtin
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k5_rsq_builtin.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           acc.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           l.coerce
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
.name:           k6_epi_div8
.private_segment_fixed_size: 0
.sgpr_count:     14
.sgpr_spill_count: 0
.symbol:         k6_epi_div8.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     16
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           acc.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           l.coerce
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
.name:           k7_epi_rcp8
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k7_epi_rcp8.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     16
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata