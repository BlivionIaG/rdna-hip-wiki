	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.protected	k_loop_rt               ; -- Begin function k_loop_rt
	.globl	k_loop_rt
	.p2align	8
	.type	k_loop_rt,@function
k_loop_rt:                              ; @k_loop_rt
; %bb.0:
	s_load_dwordx2 s[2:3], s[6:7], 0x10
	s_mov_b32 s0, exec_lo
                                        ; implicit-def: $sgpr11
                                        ; implicit-def: $sgpr10
	s_waitcnt lgkmcnt(0)
	v_cmpx_le_u32_e64 s3, v0
	s_xor_b32 s0, exec_lo, s0
	s_cbranch_execz .LBB0_2
; %bb.1:
	s_load_dword s1, s[4:5], 0x4
	s_mov_b32 s11, 0
	s_waitcnt lgkmcnt(0)
	s_and_b32 s10, s1, 0xffff
.LBB0_2:
	s_or_saveexec_b32 s9, s0
	s_load_dwordx2 s[0:1], s[6:7], 0x8
	v_mov_b32_e32 v4, s11
	v_mov_b32_e32 v1, s10
	s_xor_b32 exec_lo, exec_lo, s9
	s_cbranch_execz .LBB0_6
; %bb.3:
	v_cvt_f32_u32_e32 v1, s2
	s_sub_i32 s10, 0, s2
	s_load_dword s11, s[4:5], 0x4
	s_load_dwordx2 s[4:5], s[6:7], 0x0
	v_mov_b32_e32 v4, 0
	v_rcp_iflag_f32_e32 v1, v1
	s_mov_b32 s7, 0
	v_mul_f32_e32 v1, 0x4f7ffffe, v1
	v_cvt_u32_f32_e32 v1, v1
	s_waitcnt lgkmcnt(0)
	s_and_b32 s6, s11, 0xffff
	v_mul_lo_u32 v2, s10, v1
	v_mul_hi_u32 v3, v1, v2
	v_mov_b32_e32 v2, 0
	v_add_nc_u32_e32 v5, v1, v3
	v_mov_b32_e32 v3, v0
	.p2align	6
.LBB0_4:                                ; =>This Inner Loop Header: Depth=1
	v_mul_hi_u32 v1, v5, v3
	v_mul_lo_u32 v6, s2, v1
	v_not_b32_e32 v7, v1
	v_add_nc_u32_e32 v8, 1, v1
	v_sub_nc_u32_e32 v9, v3, v6
	v_mad_u64_u32 v[6:7], null, s2, v7, v[3:4]
	v_cmp_le_u32_e32 vcc_lo, s2, v9
	v_cndmask_b32_e32 v1, v1, v8, vcc_lo
	v_cndmask_b32_e32 v6, v9, v6, vcc_lo
	v_add_nc_u32_e32 v7, 1, v1
	v_cmp_le_u32_e32 vcc_lo, s2, v6
	v_cndmask_b32_e32 v1, v1, v7, vcc_lo
	v_lshl_add_u32 v1, v1, 3, v3
	v_add_nc_u32_e32 v3, s6, v3
	v_lshlrev_b64 v[6:7], 2, v[1:2]
	v_add_co_u32 v6, vcc_lo, s4, v6
	v_add_co_ci_u32_e32 v7, vcc_lo, s5, v7, vcc_lo
	v_cmp_le_u32_e32 vcc_lo, s3, v3
	global_load_dword v1, v[6:7], off
	s_or_b32 s7, vcc_lo, s7
	s_waitcnt vmcnt(0)
	v_add_f32_e32 v4, v4, v1
	s_andn2_b32 exec_lo, exec_lo, s7
	s_cbranch_execnz .LBB0_4
; %bb.5:
	s_or_b32 exec_lo, exec_lo, s7
	v_mov_b32_e32 v1, s6
.LBB0_6:
	s_or_b32 exec_lo, exec_lo, s9
	v_mad_u64_u32 v[0:1], null, s8, v1, v[0:1]
	v_mov_b32_e32 v1, 0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s1, v1, vcc_lo
	global_store_dword v[0:1], v4, off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel k_loop_rt
		.amdhsa_group_segment_fixed_size 0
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 10
		.amdhsa_next_free_sgpr 12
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
		.amdhsa_forward_progress 0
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
.Lfunc_end0:
	.size	k_loop_rt, .Lfunc_end0-k_loop_rt
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 372
; NumSgprs: 14
; NumVgprs: 10
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 14
; NumVGPRsForWavesPerEU: 10
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 8
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	k_loop_fast             ; -- Begin function k_loop_fast
	.globl	k_loop_fast
	.p2align	8
	.type	k_loop_fast,@function
k_loop_fast:                            ; @k_loop_fast
; %bb.0:
	s_load_dwordx2 s[0:1], s[6:7], 0x14
	s_mov_b32 s2, exec_lo
                                        ; implicit-def: $sgpr11
                                        ; implicit-def: $sgpr10
	s_waitcnt lgkmcnt(0)
	v_cmpx_le_u32_e64 s0, v0
	s_xor_b32 s2, exec_lo, s2
	s_cbranch_execz .LBB1_2
; %bb.1:
	s_load_dword s3, s[4:5], 0x4
	s_mov_b32 s11, 0
	s_waitcnt lgkmcnt(0)
	s_and_b32 s10, s3, 0xffff
.LBB1_2:
	s_or_saveexec_b32 s9, s2
	s_load_dwordx2 s[2:3], s[6:7], 0x8
	v_mov_b32_e32 v3, s11
	v_mov_b32_e32 v1, s10
	s_xor_b32 exec_lo, exec_lo, s9
	s_cbranch_execz .LBB1_6
; %bb.3:
	s_load_dword s11, s[4:5], 0x4
	s_clause 0x1
	s_load_dwordx2 s[4:5], s[6:7], 0x0
	s_load_dword s7, s[6:7], 0x1c
	v_mov_b32_e32 v2, 0
	v_mov_b32_e32 v3, 0
	v_mov_b32_e32 v4, v0
	s_mov_b32 s10, 0
	s_mov_b32 s6, s1
	s_waitcnt lgkmcnt(0)
	s_and_b32 s1, s11, 0xffff
	.p2align	6
.LBB1_4:                                ; =>This Inner Loop Header: Depth=1
	v_mul_hi_u32 v1, s6, v4
	v_add_nc_u32_e32 v1, v4, v1
	v_lshrrev_b32_e32 v1, s7, v1
	v_lshl_add_u32 v1, v1, 3, v4
	v_add_nc_u32_e32 v4, s1, v4
	v_lshlrev_b64 v[5:6], 2, v[1:2]
	v_add_co_u32 v5, vcc_lo, s4, v5
	v_add_co_ci_u32_e32 v6, vcc_lo, s5, v6, vcc_lo
	v_cmp_le_u32_e32 vcc_lo, s0, v4
	global_load_dword v1, v[5:6], off
	s_or_b32 s10, vcc_lo, s10
	s_waitcnt vmcnt(0)
	v_add_f32_e32 v3, v3, v1
	s_andn2_b32 exec_lo, exec_lo, s10
	s_cbranch_execnz .LBB1_4
; %bb.5:
	s_or_b32 exec_lo, exec_lo, s10
	v_mov_b32_e32 v1, s1
.LBB1_6:
	s_or_b32 exec_lo, exec_lo, s9
	v_mad_u64_u32 v[0:1], null, s8, v1, v[0:1]
	v_mov_b32_e32 v1, 0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_store_dword v[0:1], v3, off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel k_loop_fast
		.amdhsa_group_segment_fixed_size 0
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 7
		.amdhsa_next_free_sgpr 12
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
		.amdhsa_forward_progress 0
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
.Lfunc_end1:
	.size	k_loop_fast, .Lfunc_end1-k_loop_fast
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 296
; NumSgprs: 14
; NumVgprs: 7
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 14
; NumVGPRsForWavesPerEU: 7
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 8
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	k_loop_carry            ; -- Begin function k_loop_carry
	.globl	k_loop_carry
	.p2align	8
	.type	k_loop_carry,@function
k_loop_carry:                           ; @k_loop_carry
; %bb.0:
	s_load_dwordx4 s[12:15], s[6:7], 0x8
	s_load_dword s1, s[4:5], 0x4
	v_mov_b32_e32 v2, 0
	s_mov_b32 s4, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_u32_e32 v1, s14
	s_and_b32 s1, s1, 0xffff
	v_rcp_iflag_f32_e32 v1, v1
	v_mul_f32_e32 v1, 0x4f7ffffe, v1
	v_cvt_u32_f32_e32 v1, v1
	v_readfirstlane_b32 s0, v1
	v_cmpx_gt_u32_e64 s15, v0
	s_cbranch_execz .LBB2_4
; %bb.1:
	s_sub_i32 s2, 0, s14
	v_mov_b32_e32 v5, v0
	s_mul_i32 s2, s2, s0
	s_mul_hi_u32 s2, s0, s2
	s_add_i32 s0, s0, s2
	s_load_dwordx2 s[2:3], s[6:7], 0x0
	v_mul_hi_u32 v1, v0, s0
	s_mul_hi_u32 s0, s1, s0
	s_mul_i32 s5, s0, s14
	s_add_i32 s6, s0, 1
	s_sub_i32 s5, s1, s5
	s_sub_i32 s7, s5, s14
	v_mul_lo_u32 v2, v1, s14
	v_add_nc_u32_e32 v3, 1, v1
	s_cmp_ge_u32 s5, s14
	s_cselect_b32 s0, s6, s0
	s_cselect_b32 s5, s7, s5
	s_add_i32 s6, s0, 1
	s_cmp_ge_u32 s5, s14
	v_sub_nc_u32_e32 v2, v0, v2
	s_cselect_b32 s5, s6, s0
	s_mov_b32 s6, 0
	s_mul_i32 s0, s5, s14
	s_add_i32 s9, s14, 8
	v_subrev_nc_u32_e32 v4, s14, v2
	v_cmp_le_u32_e32 vcc_lo, s14, v2
	s_sub_i32 s7, s1, s0
	v_cndmask_b32_e32 v1, v1, v3, vcc_lo
	v_cndmask_b32_e32 v2, v2, v4, vcc_lo
	v_mov_b32_e32 v4, 0
	v_add_nc_u32_e32 v3, 1, v1
	v_cmp_le_u32_e32 vcc_lo, s14, v2
	v_mov_b32_e32 v2, 0
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_mul_lo_u32 v1, v3, s14
	v_sub_nc_u32_e32 v1, v0, v1
	.p2align	6
.LBB2_2:                                ; =>This Inner Loop Header: Depth=1
	v_mad_u64_u32 v[6:7], null, v3, s9, v[1:2]
	v_mov_b32_e32 v7, v4
	v_add_nc_u32_e32 v1, s7, v1
	v_add_nc_u32_e32 v5, s1, v5
	v_lshlrev_b64 v[6:7], 2, v[6:7]
	v_cmp_le_u32_e64 s0, s15, v5
	s_or_b32 s6, s0, s6
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v6, vcc_lo, s2, v6
	v_add_co_ci_u32_e32 v7, vcc_lo, s3, v7, vcc_lo
	v_cmp_le_u32_e32 vcc_lo, s14, v1
	global_load_dword v6, v[6:7], off
	v_cndmask_b32_e64 v7, 0, s14, vcc_lo
	v_add_co_ci_u32_e32 v3, vcc_lo, s5, v3, vcc_lo
	v_sub_nc_u32_e32 v1, v1, v7
	s_waitcnt vmcnt(0)
	v_add_f32_e32 v2, v2, v6
	s_andn2_b32 exec_lo, exec_lo, s6
	s_cbranch_execnz .LBB2_2
; %bb.3:
	s_or_b32 exec_lo, exec_lo, s6
.LBB2_4:
	s_or_b32 exec_lo, exec_lo, s4
	v_mad_u64_u32 v[0:1], null, s8, s1, v[0:1]
	v_mov_b32_e32 v1, 0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_add_co_u32 v0, vcc_lo, s12, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s13, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel k_loop_carry
		.amdhsa_group_segment_fixed_size 0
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 8
		.amdhsa_next_free_sgpr 16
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
		.amdhsa_forward_progress 0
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
.Lfunc_end2:
	.size	k_loop_carry, .Lfunc_end2-k_loop_carry
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 404
; NumSgprs: 18
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 8
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 8
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.p2alignl 6, 3214868480
	.fill 48, 4, 3214868480
	.ident	"Debian clang version 17.0.6 (22+b2)"
	.section	".note.GNU-stack"
	.addrsig
	.amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .offset:         16
        .size:           4
        .value_kind:     by_value
      - .offset:         20
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 24
    .max_flat_workgroup_size: 1024
    .name:           k_loop_rt
    .private_segment_fixed_size: 0
    .sgpr_count:     14
    .sgpr_spill_count: 0
    .symbol:         k_loop_rt.kd
    .vgpr_count:     10
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .offset:         16
        .size:           4
        .value_kind:     by_value
      - .offset:         20
        .size:           4
        .value_kind:     by_value
      - .offset:         24
        .size:           4
        .value_kind:     by_value
      - .offset:         28
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 32
    .max_flat_workgroup_size: 1024
    .name:           k_loop_fast
    .private_segment_fixed_size: 0
    .sgpr_count:     14
    .sgpr_spill_count: 0
    .symbol:         k_loop_fast.kd
    .vgpr_count:     7
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .offset:         16
        .size:           4
        .value_kind:     by_value
      - .offset:         20
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 24
    .max_flat_workgroup_size: 1024
    .name:           k_loop_carry
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         k_loop_carry.kd
    .vgpr_count:     8
    .vgpr_spill_count: 0
    .wavefront_size: 32
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 1
...

	.end_amdgpu_metadata
