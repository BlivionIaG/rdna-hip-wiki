        .amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.amdhsa_code_object_version 6
	.text
	.protected      k0_cast_rn              ; -- Begin function k0_cast_rn
	.globl  k0_cast_rn
	.p2align        8
	.type   k0_cast_rn,@function
k0_cast_rn:                             ; @k0_cast_rn
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 3, v[0:1]
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_load_dwordx2 v[2:3], v[2:3], off
	s_waitcnt vmcnt(0)
	v_cvt_f16_f32_e32 v2, v2
	v_cvt_f16_f32_e32 v3, v3
	v_pack_b32_f16 v2, v2, v3
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end0:
	.size   k0_cast_rn, .Lfunc_end0-k0_cast_rn
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k0_cast_rn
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
	.set .Lk0_cast_rn.num_vgpr, 4
	.set .Lk0_cast_rn.num_agpr, 0
	.set .Lk0_cast_rn.numbered_sgpr, 7
	.set .Lk0_cast_rn.num_named_barrier, 0
	.set .Lk0_cast_rn.private_seg_size, 0
	.set .Lk0_cast_rn.uses_vcc, 1
	.set .Lk0_cast_rn.uses_flat_scratch, 0
	.set .Lk0_cast_rn.has_dyn_sized_stack, 0
	.set .Lk0_cast_rn.has_recursion, 0
	.set .Lk0_cast_rn.has_indirect_call, 0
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
	.protected      k1_pkrtz                ; -- Begin function k1_pkrtz
	.globl  k1_pkrtz
	.p2align        8
	.type   k1_pkrtz,@function
k1_pkrtz:                               ; @k1_pkrtz
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 3, v[0:1]
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_load_dwordx2 v[2:3], v[2:3], off
	s_waitcnt vmcnt(0)
	v_cvt_pkrtz_f16_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end1:
	.size   k1_pkrtz, .Lfunc_end1-k1_pkrtz
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k1_pkrtz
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
	.set .Lk1_pkrtz.num_vgpr, 4
	.set .Lk1_pkrtz.num_agpr, 0
	.set .Lk1_pkrtz.numbered_sgpr, 7
	.set .Lk1_pkrtz.num_named_barrier, 0
	.set .Lk1_pkrtz.private_seg_size, 0
	.set .Lk1_pkrtz.uses_vcc, 1
	.set .Lk1_pkrtz.uses_flat_scratch, 0
	.set .Lk1_pkrtz.has_dyn_sized_stack, 0
	.set .Lk1_pkrtz.has_recursion, 0
	.set .Lk1_pkrtz.has_indirect_call, 0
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
	.protected      k2_kv8_rn               ; -- Begin function k2_kv8_rn
	.globl  k2_kv8_rn
	.p2align        8
	.type   k2_kv8_rn,@function
k2_kv8_rn:                              ; @k2_kv8_rn
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_lshl_or_b32 v12, s6, 8, v0
	v_mov_b32_e32 v8, 0
	s_load_dword s4, s[4:5], 0x10
	v_lshlrev_b32_e32 v7, 1, v12
	v_mov_b32_e32 v13, v8
	v_lshlrev_b64 v[0:1], 4, v[7:8]
	v_lshlrev_b64 v[12:13], 4, v[12:13]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v4, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v5, null, s1, v1, vcc_lo
	s_clause 0x1
	global_load_dwordx4 v[0:3], v[4:5], off
	global_load_dwordx4 v[4:7], v[4:5], off offset:16
	s_waitcnt vmcnt(1)
	v_fma_mixlo_f16 v8, s4, v0, 0
	v_fma_mixlo_f16 v9, s4, v2, 0
	s_waitcnt vmcnt(0)
	v_fma_mixlo_f16 v10, s4, v4, 0
	v_fma_mixlo_f16 v11, s4, v6, 0
	v_add_co_u32 v0, vcc_lo, s2, v12
	v_fma_mixhi_f16 v8, s4, v1, 0
	v_fma_mixhi_f16 v9, s4, v3, 0
	v_fma_mixhi_f16 v10, s4, v5, 0
	v_fma_mixhi_f16 v11, s4, v7, 0
	v_add_co_ci_u32_e64 v1, null, s3, v13, vcc_lo
	global_store_dwordx4 v[0:1], v[8:11], off
	s_endpgm
.Lfunc_end2:
	.size   k2_kv8_rn, .Lfunc_end2-k2_kv8_rn
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k2_kv8_rn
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
	        .amdhsa_next_free_vgpr 14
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
	.set .Lk2_kv8_rn.num_vgpr, 14
	.set .Lk2_kv8_rn.num_agpr, 0
	.set .Lk2_kv8_rn.numbered_sgpr, 7
	.set .Lk2_kv8_rn.num_named_barrier, 0
	.set .Lk2_kv8_rn.private_seg_size, 0
	.set .Lk2_kv8_rn.uses_vcc, 1
	.set .Lk2_kv8_rn.uses_flat_scratch, 0
	.set .Lk2_kv8_rn.has_dyn_sized_stack, 0
	.set .Lk2_kv8_rn.has_recursion, 0
	.set .Lk2_kv8_rn.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 192
; TotalNumSgprs: 9
; NumVgprs: 14
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 14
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
	.protected      k3_kv8_rtz              ; -- Begin function k3_kv8_rtz
	.globl  k3_kv8_rtz
	.p2align        8
	.type   k3_kv8_rtz,@function
k3_kv8_rtz:                             ; @k3_kv8_rtz
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_lshl_or_b32 v8, s6, 8, v0
	v_mov_b32_e32 v10, 0
	s_load_dword s4, s[4:5], 0x10
	v_lshlrev_b32_e32 v9, 1, v8
	v_lshlrev_b64 v[0:1], 4, v[9:10]
	v_mov_b32_e32 v9, v10
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v4, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v5, null, s1, v1, vcc_lo
	s_clause 0x1
	global_load_dwordx4 v[0:3], v[4:5], off
	global_load_dwordx4 v[4:7], v[4:5], off offset:16
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v3, s4, v3
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v10, s4, v5
	v_mul_f32_e32 v11, s4, v4
	v_lshlrev_b64 v[4:5], 4, v[8:9]
	v_mul_f32_e32 v2, s4, v2
	v_mul_f32_e32 v1, s4, v1
	v_mul_f32_e32 v0, s4, v0
	v_mul_f32_e32 v7, s4, v7
	v_mul_f32_e32 v6, s4, v6
	v_add_co_u32 v4, vcc_lo, s2, v4
	v_cvt_pkrtz_f16_f32_e32 v0, v0, v1
	v_cvt_pkrtz_f16_f32_e32 v1, v2, v3
	v_cvt_pkrtz_f16_f32_e32 v2, v11, v10
	v_cvt_pkrtz_f16_f32_e32 v3, v6, v7
	v_add_co_ci_u32_e64 v5, null, s3, v5, vcc_lo
	global_store_dwordx4 v[4:5], v[0:3], off
	s_endpgm
.Lfunc_end3:
	.size   k3_kv8_rtz, .Lfunc_end3-k3_kv8_rtz
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k3_kv8_rtz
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
	                                ; -- End function
	.set .Lk3_kv8_rtz.num_vgpr, 12
	.set .Lk3_kv8_rtz.num_agpr, 0
	.set .Lk3_kv8_rtz.numbered_sgpr, 7
	.set .Lk3_kv8_rtz.num_named_barrier, 0
	.set .Lk3_kv8_rtz.private_seg_size, 0
	.set .Lk3_kv8_rtz.uses_vcc, 1
	.set .Lk3_kv8_rtz.uses_flat_scratch, 0
	.set .Lk3_kv8_rtz.has_dyn_sized_stack, 0
	.set .Lk3_kv8_rtz.has_recursion, 0
	.set .Lk3_kv8_rtz.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 176
; TotalNumSgprs: 9
; NumVgprs: 12
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 12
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
	.protected      k4_i8_minmax            ; -- Begin function k4_i8_minmax
	.globl  k4_i8_minmax
	.p2align        8
	.type   k4_i8_minmax,@function
k4_i8_minmax:                           ; @k4_i8_minmax
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 8, v0
	s_load_dword s4, s[4:5], 0x10
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
	s_mov_b32 s0, 0xc2fe0000
	global_load_dwordx4 v[0:3], v[0:1], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v1, s4, v1
	v_mul_f32_e32 v0, s4, v0
	v_mul_f32_e32 v3, s4, v3
	v_mul_f32_e32 v2, s4, v2
	v_med3_f32 v1, v1, s0, 0x42fe0000
	v_med3_f32 v0, v0, s0, 0x42fe0000
	v_med3_f32 v3, v3, s0, 0x42fe0000
	v_med3_f32 v2, v2, s0, 0x42fe0000
	v_rndne_f32_e32 v1, v1
	v_rndne_f32_e32 v0, v0
	v_rndne_f32_e32 v3, v3
	v_rndne_f32_e32 v2, v2
	v_cvt_i32_f32_e32 v1, v1
	v_cvt_i32_f32_e32 v0, v0
	v_cvt_i32_f32_e32 v3, v3
	v_cvt_i32_f32_sdwa v2, v2 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
	v_lshlrev_b32_e32 v1, 8, v1
	v_perm_b32 v3, v3, v0, 0x40c0c00
	v_and_b32_e32 v2, 0xff0000, v2
	v_and_b32_e32 v6, 0xff00, v1
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_or3_b32 v2, v3, v6, v2
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end4:
	.size   k4_i8_minmax, .Lfunc_end4-k4_i8_minmax
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k4_i8_minmax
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
	.set .Lk4_i8_minmax.num_vgpr, 7
	.set .Lk4_i8_minmax.num_agpr, 0
	.set .Lk4_i8_minmax.numbered_sgpr, 7
	.set .Lk4_i8_minmax.num_named_barrier, 0
	.set .Lk4_i8_minmax.private_seg_size, 0
	.set .Lk4_i8_minmax.uses_vcc, 1
	.set .Lk4_i8_minmax.uses_flat_scratch, 0
	.set .Lk4_i8_minmax.has_dyn_sized_stack, 0
	.set .Lk4_i8_minmax.has_recursion, 0
	.set .Lk4_i8_minmax.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 252
; TotalNumSgprs: 9
; NumVgprs: 7
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 7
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
	.protected      k5_i8_med3              ; -- Begin function k5_i8_med3
	.globl  k5_i8_med3
	.p2align        8
	.type   k5_i8_med3,@function
k5_i8_med3:                             ; @k5_i8_med3
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 8, v0
	s_load_dword s4, s[4:5], 0x10
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
	s_mov_b32 s0, 0xc2fe0000
	global_load_dwordx4 v[0:3], v[0:1], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v1, s4, v1
	v_mul_f32_e32 v0, s4, v0
	v_mul_f32_e32 v3, s4, v3
	v_mul_f32_e32 v2, s4, v2
	v_med3_f32 v1, v1, s0, 0x42fe0000
	v_med3_f32 v0, v0, s0, 0x42fe0000
	v_med3_f32 v3, v3, s0, 0x42fe0000
	v_med3_f32 v2, v2, s0, 0x42fe0000
	v_rndne_f32_e32 v1, v1
	v_rndne_f32_e32 v0, v0
	v_rndne_f32_e32 v3, v3
	v_rndne_f32_e32 v2, v2
	v_cvt_i32_f32_e32 v1, v1
	v_cvt_i32_f32_e32 v0, v0
	v_cvt_i32_f32_e32 v3, v3
	v_cvt_i32_f32_sdwa v2, v2 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
	v_lshlrev_b32_e32 v1, 8, v1
	v_perm_b32 v3, v3, v0, 0x40c0c00
	v_and_b32_e32 v2, 0xff0000, v2
	v_and_b32_e32 v6, 0xff00, v1
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_or3_b32 v2, v3, v6, v2
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end5:
	.size   k5_i8_med3, .Lfunc_end5-k5_i8_med3
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k5_i8_med3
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
	.set .Lk5_i8_med3.num_vgpr, 7
	.set .Lk5_i8_med3.num_agpr, 0
	.set .Lk5_i8_med3.numbered_sgpr, 7
	.set .Lk5_i8_med3.num_named_barrier, 0
	.set .Lk5_i8_med3.private_seg_size, 0
	.set .Lk5_i8_med3.uses_vcc, 1
	.set .Lk5_i8_med3.uses_flat_scratch, 0
	.set .Lk5_i8_med3.has_dyn_sized_stack, 0
	.set .Lk5_i8_med3.has_recursion, 0
	.set .Lk5_i8_med3.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 252
; TotalNumSgprs: 9
; NumVgprs: 7
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 7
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
	.protected      k6_i8_intclamp          ; -- Begin function k6_i8_intclamp
	.globl  k6_i8_intclamp
	.p2align        8
	.type   k6_i8_intclamp,@function
k6_i8_intclamp:                         ; @k6_i8_intclamp
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 8, v0
	s_load_dword s4, s[4:5], 0x10
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
	s_movk_i32 s0, 0xff81
	global_load_dwordx4 v[0:3], v[0:1], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v1, s4, v1
	v_mul_f32_e32 v2, s4, v2
	v_mul_f32_e32 v0, s4, v0
	v_mul_f32_e32 v3, s4, v3
	v_rndne_f32_e32 v1, v1
	v_rndne_f32_e32 v2, v2
	v_rndne_f32_e32 v0, v0
	v_rndne_f32_e32 v3, v3
	v_cvt_i32_f32_e32 v1, v1
	v_cvt_i32_f32_e32 v2, v2
	v_cvt_i32_f32_e32 v0, v0
	v_cvt_i32_f32_e32 v3, v3
	v_med3_i32 v1, v1, s0, 0x7f
	v_med3_i32 v2, v2, s0, 0x7f
	v_med3_i32 v0, v0, s0, 0x7f
	v_med3_i32 v3, v3, s0, 0x7f
	v_lshlrev_b32_e32 v1, 8, v1
	v_lshlrev_b32_e32 v2, 16, v2
	v_perm_b32 v3, v3, v0, 0x40c0c00
	v_and_b32_e32 v6, 0xff00, v1
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_and_b32_e32 v2, 0xff0000, v2
	v_or3_b32 v2, v3, v6, v2
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end6:
	.size   k6_i8_intclamp, .Lfunc_end6-k6_i8_intclamp
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k6_i8_intclamp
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
	.set .Lk6_i8_intclamp.num_vgpr, 7
	.set .Lk6_i8_intclamp.num_agpr, 0
	.set .Lk6_i8_intclamp.numbered_sgpr, 7
	.set .Lk6_i8_intclamp.num_named_barrier, 0
	.set .Lk6_i8_intclamp.private_seg_size, 0
	.set .Lk6_i8_intclamp.uses_vcc, 1
	.set .Lk6_i8_intclamp.uses_flat_scratch, 0
	.set .Lk6_i8_intclamp.has_dyn_sized_stack, 0
	.set .Lk6_i8_intclamp.has_recursion, 0
	.set .Lk6_i8_intclamp.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 248
; TotalNumSgprs: 9
; NumVgprs: 7
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 7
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
	.protected      k7_bf16_rne             ; -- Begin function k7_bf16_rne
	.globl  k7_bf16_rne
	.p2align        8
	.type   k7_bf16_rne,@function
k7_bf16_rne:                            ; @k7_bf16_rne
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 3, v[0:1]
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_load_dwordx2 v[2:3], v[2:3], off
	s_waitcnt vmcnt(0)
	v_bfe_u32 v4, v2, 16, 1
	v_bfe_u32 v5, v3, 16, 1
	v_add3_u32 v2, v2, v4, 0x7fff
	v_add3_u32 v3, v3, v5, 0x7fff
	v_lshrrev_b32_e32 v2, 16, v2
	v_and_or_b32 v2, 0xffff0000, v3, v2
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end7:
	.size   k7_bf16_rne, .Lfunc_end7-k7_bf16_rne
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k7_bf16_rne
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
	.set .Lk7_bf16_rne.num_vgpr, 6
	.set .Lk7_bf16_rne.num_agpr, 0
	.set .Lk7_bf16_rne.numbered_sgpr, 7
	.set .Lk7_bf16_rne.num_named_barrier, 0
	.set .Lk7_bf16_rne.private_seg_size, 0
	.set .Lk7_bf16_rne.uses_vcc, 1
	.set .Lk7_bf16_rne.uses_flat_scratch, 0
	.set .Lk7_bf16_rne.has_dyn_sized_stack, 0
	.set .Lk7_bf16_rne.has_recursion, 0
	.set .Lk7_bf16_rne.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 152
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
	.protected      k8_bf16_trunc           ; -- Begin function k8_bf16_trunc
	.globl  k8_bf16_trunc
	.p2align        8
	.type   k8_bf16_trunc,@function
k8_bf16_trunc:                          ; @k8_bf16_trunc
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 3, v[0:1]
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e64 v3, null, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_lshrrev_b32_e32 v3, 16, v2
	v_and_or_b32 v2, 0xffff0000, v2, v3
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end8:
	.size   k8_bf16_trunc, .Lfunc_end8-k8_bf16_trunc
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
	.amdhsa_kernel k8_bf16_trunc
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
	.set .Lk8_bf16_trunc.num_vgpr, 4
	.set .Lk8_bf16_trunc.num_agpr, 0
	.set .Lk8_bf16_trunc.numbered_sgpr, 7
	.set .Lk8_bf16_trunc.num_named_barrier, 0
	.set .Lk8_bf16_trunc.private_seg_size, 0
	.set .Lk8_bf16_trunc.uses_vcc, 1
	.set .Lk8_bf16_trunc.uses_flat_scratch, 0
	.set .Lk8_bf16_trunc.has_dyn_sized_stack, 0
	.set .Lk8_bf16_trunc.has_recursion, 0
	.set .Lk8_bf16_trunc.has_indirect_call, 0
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
	.p2alignl 6, 3214868480
	.fill 48, 4, 3214868480
	.section        .AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.set amdgpu.max_num_named_barrier, 0
	.text
	.type   __hip_cuid_e8a3bc35219a5d17,@object ; @__hip_cuid_e8a3bc35219a5d17
	.section        .bss,"aw",@nobits
	.globl  __hip_cuid_e8a3bc35219a5d17
__hip_cuid_e8a3bc35219a5d17:
	.byte   0                               ; 0x0
	.size   __hip_cuid_e8a3bc35219a5d17, 1

	.ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
	.section        ".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_e8a3bc35219a5d17
	.amdgpu_metadata
---
amdhsa.kernels:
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
.name:           k0_cast_rn
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k0_cast_rn.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k1_pkrtz
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k1_pkrtz.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           s
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           k2_kv8_rn
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k2_kv8_rn.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     14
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
      - .name:           s
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           k3_kv8_rtz
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k3_kv8_rtz.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     12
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
      - .name:           inv
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           k4_i8_minmax
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k4_i8_minmax.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           inv
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           k5_i8_med3
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k5_i8_med3.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .name:           inv
.offset:         16
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 20
.max_flat_workgroup_size: 256
.name:           k6_i8_intclamp
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k6_i8_intclamp.kd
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
.name:           y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 256
.name:           k7_bf16_rne
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k7_bf16_rne.kd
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
.name:           k8_bf16_trunc
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         k8_bf16_trunc.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     4
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata