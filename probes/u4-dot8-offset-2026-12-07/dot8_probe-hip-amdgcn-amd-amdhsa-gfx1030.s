	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.section	.text._Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB0_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB0_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_ushort v19, v[1:2], off offset:16
	global_load_dword v20, v[3:4], off offset:32
	v_mov_b32_e32 v22, 0
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	v_and_b32_e32 v23, 0xf0f0f0f, v21
	v_lshrrev_b32_e32 v21, 4, v21
	s_waitcnt vmcnt(3)
	v_dot4c_i32_i8_e32 v22, v23, v12
	v_and_b32_e32 v12, 0xf0f0f0f, v21
	v_and_b32_e32 v21, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	s_waitcnt vmcnt(2)
	v_dot4c_i32_i8_e32 v22, v12, v16
	v_and_b32_e32 v12, 0xf0f0f0f, v9
	v_and_b32_e32 v8, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v9, 4, v9
	v_dot4c_i32_i8_e32 v22, v21, v13
	v_and_b32_e32 v9, 0xf0f0f0f, v9
	v_dot4c_i32_i8_e32 v22, v8, v17
	s_waitcnt vmcnt(1)
	v_alignbit_b32 v8, v19, v10, 16
	v_dot4c_i32_i8_e32 v22, v12, v14
	v_and_b32_e32 v10, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	v_dot4c_i32_i8_e32 v22, v9, v18
	v_cvt_f32_f16_sdwa v9, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_and_b32_e32 v8, 0xf0f0f0f, v8
	v_dot4c_i32_i8_e32 v22, v10, v15
	s_waitcnt vmcnt(0)
	v_dot4c_i32_i8_e32 v22, v8, v20
	v_mul_f32_e32 v8, 0xc1000000, v9
	v_cvt_f32_i32_e32 v9, v22
	v_fma_mix_f32 v8, v9, v11, v8 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB0_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB0_4:                                ; %Flow82
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB0_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB0_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 24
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
	.section	.text._Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end0:
	.size	_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end0-_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 672
; NumSgprs: 18
; NumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 24
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB1_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB1_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off
	s_clause 0x2
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_dword v19, v[3:4], off offset:32
	global_load_ushort v20, v[1:2], off offset:16
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	s_waitcnt vmcnt(3)
	v_lshrrev_b32_e32 v22, 4, v12
	s_waitcnt vmcnt(2)
	v_lshlrev_b32_e32 v23, 4, v16
	v_lshrrev_b32_e32 v24, 4, v13
	v_lshlrev_b32_e32 v25, 4, v17
	v_lshrrev_b32_e32 v26, 4, v14
	v_bfi_b32 v16, 0xf0f0f0f0, v16, v22
	v_bfi_b32 v12, 0xf0f0f0f0, v23, v12
	v_bfi_b32 v17, 0xf0f0f0f0, v17, v24
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	v_xor_b32_e32 v16, 0x88888888, v16
	v_lshlrev_b32_e32 v27, 4, v18
	s_waitcnt vmcnt(0)
	v_alignbit_b32 v10, v20, v10, 16
	v_lshrrev_b32_e32 v20, 4, v15
	v_dot8_u32_u4 v22, v21, 0x11111111, 0
	v_bfi_b32 v13, 0xf0f0f0f0, v25, v13
	v_bfi_b32 v18, 0xf0f0f0f0, v18, v26
	v_dot8_u32_u4 v12, v21, v12, 0
	v_xor_b32_e32 v17, 0x88888888, v17
	v_dot8_u32_u4 v16, v21, v16, 0
	v_lshlrev_b32_e32 v28, 4, v19
	v_bfi_b32 v14, 0xf0f0f0f0, v27, v14
	v_bfi_b32 v19, 0xf0f0f0f0, v19, v20
	v_dot8_u32_u4 v20, v8, 0x11111111, v22
	v_xor_b32_e32 v18, 0x88888888, v18
	v_dot8_u32_u4 v12, v8, v13, v12
	v_dot8_u32_u4 v8, v8, v17, v16
	v_bfi_b32 v15, 0xf0f0f0f0, v28, v15
	v_xor_b32_e32 v13, 0x88888888, v19
	v_dot8_u32_u4 v16, v9, 0x11111111, v20
	v_dot8_u32_u4 v12, v9, v14, v12
	v_dot8_u32_u4 v8, v9, v18, v8
	v_dot8_u32_u4 v9, v10, 0x11111111, v16
	v_dot8_u32_u4 v12, v10, v15, v12
	v_dot8_u32_u4 v8, v10, v13, v8
	v_cvt_f32_f16_sdwa v10, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_lshlrev_b32_e32 v9, 7, v9
	v_lshl_add_u32 v8, v8, 4, v12
	v_sub_nc_u32_e32 v8, v8, v9
	v_mul_f32_e32 v9, 0xc1000000, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v8, v8, v11, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB1_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB1_4:                                ; %Flow95
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB1_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB1_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 29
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
	.section	.text._Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end1:
	.size	_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end1-_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 872
; NumSgprs: 18
; NumVgprs: 29
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 29
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB2_4
; %bb.1:                                ; %.lr.ph.preheader
	s_clause 0x1
	s_load_dwordx2 s[10:11], s[4:5], 0x0
	s_load_dwordx2 s[4:5], s[4:5], 0x10
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s9, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s8, s6
	s_add_i32 s0, s9, s0
	s_mul_hi_u32 s9, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s9, s9, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s10, s10, s12
	s_addc_u32 s11, s11, s9
	v_mad_u64_u32 v[3:4], null, v0, 36, s[4:5]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[10:11]
	s_mov_b32 s4, s7
.LBB2_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_ushort v19, v[1:2], off offset:16
	global_load_dword v20, v[3:4], off offset:32
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	s_waitcnt vmcnt(1)
	v_alignbit_b32 v10, v19, v10, 16
	v_dot8_u32_u4 v12, v21, v12, 0
	v_dot8_u32_u4 v16, v21, v16, 0
	v_dot8_u32_u4 v21, v21, 0x11111111, 0
	v_dot8_u32_u4 v12, v8, v13, v12
	v_dot8_u32_u4 v13, v8, v17, v16
	v_dot8_u32_u4 v8, v8, 0x11111111, v21
	v_dot8_u32_u4 v12, v9, v14, v12
	v_dot8_u32_u4 v13, v9, v18, v13
	v_dot8_u32_u4 v8, v9, 0x11111111, v8
	v_dot8_u32_u4 v9, v10, v15, v12
	s_waitcnt vmcnt(0)
	v_dot8_u32_u4 v12, v10, v20, v13
	v_dot8_u32_u4 v8, v10, 0x11111111, v8
	v_cvt_f32_f16_sdwa v10, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_lshl_add_u32 v9, v9, 4, v12
	v_lshlrev_b32_e32 v8, 7, v8
	v_sub_nc_u32_e32 v8, v9, v8
	v_mul_f32_e32 v9, 0xc1000000, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v8, v8, v11, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB2_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB2_4:                                ; %Flow96
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB2_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB2_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 22
		.amdhsa_next_free_sgpr 13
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
	.section	.text._Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end2:
	.size	_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end2-_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 720
; NumSgprs: 15
; NumVgprs: 22
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 22
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB3_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB3_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off offset:2
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_ushort v19, v[1:2], off
	global_load_dword v20, v[3:4], off offset:32
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_xor_b32_e32 v7, 0x88888888, v7
	s_waitcnt vmcnt(3)
	v_lshrrev_b32_e32 v21, 4, v12
	s_waitcnt vmcnt(2)
	v_lshlrev_b32_e32 v22, 4, v16
	v_lshrrev_b32_e32 v23, 4, v13
	v_lshlrev_b32_e32 v24, 4, v17
	v_xor_b32_e32 v8, 0x88888888, v8
	v_bfi_b32 v16, 0xf0f0f0f, v21, v16
	v_bfi_b32 v12, 0xf0f0f0f0, v22, v12
	v_lshrrev_b32_e32 v25, 4, v14
	v_lshlrev_b32_e32 v26, 4, v18
	v_dot8_i32_i4 v21, v7, 0x11111111, 0
	v_bfi_b32 v17, 0xf0f0f0f, v23, v17
	v_bfi_b32 v13, 0xf0f0f0f0, v24, v13
	v_xor_b32_e32 v12, 0x88888888, v12
	v_dot8_i32_i4 v16, v7, v16, 0
	v_xor_b32_e32 v9, 0x88888888, v9
	v_lshrrev_b32_e32 v27, 4, v15
	s_waitcnt vmcnt(0)
	v_lshlrev_b32_e32 v28, 4, v20
	v_bfi_b32 v18, 0xf0f0f0f, v25, v18
	v_bfi_b32 v14, 0xf0f0f0f0, v26, v14
	v_xor_b32_e32 v13, 0x88888888, v13
	v_dot8_i32_i4 v21, v8, 0x11111111, v21
	v_dot8_i32_i4 v7, v7, v12, 0
	v_dot8_i32_i4 v12, v8, v17, v16
	v_xor_b32_e32 v10, 0x88888888, v10
	v_bfi_b32 v20, 0xf0f0f0f, v27, v20
	v_bfi_b32 v15, 0xf0f0f0f0, v28, v15
	v_xor_b32_e32 v14, 0x88888888, v14
	v_dot8_i32_i4 v16, v9, 0x11111111, v21
	v_dot8_i32_i4 v7, v8, v13, v7
	v_dot8_i32_i4 v8, v9, v18, v12
	v_xor_b32_e32 v12, 0x88888888, v15
	v_cvt_f32_f16_e32 v11, v11
	v_dot8_i32_i4 v13, v10, 0x11111111, v16
	v_dot8_i32_i4 v7, v9, v14, v7
	v_dot8_i32_i4 v8, v10, v20, v8
	v_lshlrev_b32_e32 v9, 3, v13
	v_dot8_i32_i4 v7, v10, v12, v7
	v_lshlrev_b32_e32 v8, 4, v8
	v_cvt_f32_f16_e32 v10, v19
	v_add3_u32 v7, v7, v9, v8
	v_mul_f32_e32 v8, v10, v11
	v_cvt_f32_i32_e32 v7, v7
	v_fmac_f32_e32 v5, v8, v7
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB3_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB3_4:                                ; %Flow87
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB3_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB3_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 29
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
	.section	.text._Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end3:
	.size	_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end3-_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 844
; NumSgprs: 18
; NumVgprs: 29
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 29
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB4_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB4_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	s_clause 0x2
	global_load_dword v19, v[3:4], off offset:32
	global_load_dwordx4 v[7:10], v[3:4], off
	global_load_dwordx4 v[11:14], v[3:4], off offset:16
	s_clause 0x1
	global_load_dwordx4 v[15:18], v[1:2], off offset:2
	global_load_ushort v20, v[1:2], off
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_and_b32_e32 v28, 0x7f7f7f7f, v19
	s_waitcnt vmcnt(3)
	v_and_b32_e32 v21, 0x7f7f7f7f, v8
	s_waitcnt vmcnt(2)
	v_and_b32_e32 v22, 0x7f7f7f7f, v12
	v_and_b32_e32 v8, 0x80808080, v8
	v_and_b32_e32 v23, 0x7f7f7f7f, v9
	v_and_b32_e32 v24, 0x7f7f7f7f, v13
	v_add_nc_u32_e32 v21, 0x8080808, v21
	v_add_nc_u32_e32 v22, 0x8080808, v22
	v_and_b32_e32 v12, 0x80808080, v12
	v_and_b32_e32 v9, 0x80808080, v9
	v_and_b32_e32 v25, 0x7f7f7f7f, v10
	v_and_b32_e32 v26, 0x7f7f7f7f, v14
	v_add_nc_u32_e32 v23, 0x8080808, v23
	v_add_nc_u32_e32 v24, 0x8080808, v24
	v_xor_b32_e32 v8, v21, v8
	v_and_b32_e32 v29, 0xf0f0f0f0, v22
	v_lshlrev_b32_e32 v22, 4, v22
	v_and_b32_e32 v13, 0x80808080, v13
	v_and_b32_e32 v10, 0x80808080, v10
	v_and_b32_e32 v27, 0x7f7f7f7f, v11
	v_add_nc_u32_e32 v25, 0x8080808, v25
	v_add_nc_u32_e32 v26, 0x8080808, v26
	v_xor_b32_e32 v9, v23, v9
	v_and_b32_e32 v30, 0xf0f0f0f0, v24
	v_lshlrev_b32_e32 v24, 4, v24
	v_lshrrev_b32_e32 v8, 4, v8
	v_xor_b32_e32 v12, v29, v12
	v_bfi_b32 v21, 0xf0f0f0f0, v22, v21
	s_waitcnt vmcnt(1)
	v_xor_b32_e32 v15, 0x88888888, v15
	v_and_b32_e32 v14, 0x80808080, v14
	v_and_b32_e32 v11, 0x80808080, v11
	v_add_nc_u32_e32 v27, 0x8080808, v27
	v_add_nc_u32_e32 v28, 0x8080808, v28
	v_xor_b32_e32 v10, v25, v10
	v_and_b32_e32 v31, 0xf0f0f0f0, v26
	v_lshlrev_b32_e32 v26, 4, v26
	v_lshrrev_b32_e32 v9, 4, v9
	v_xor_b32_e32 v13, v30, v13
	v_bfi_b32 v22, 0xf0f0f0f0, v24, v23
	v_and_or_b32 v8, 0xf0f0f0f, v8, v12
	v_xor_b32_e32 v12, 0x88888888, v21
	v_xor_b32_e32 v16, 0x88888888, v16
	v_and_b32_e32 v19, 0x80808080, v19
	v_xor_b32_e32 v11, v27, v11
	v_and_b32_e32 v32, 0xf0f0f0f0, v28
	v_lshlrev_b32_e32 v28, 4, v28
	v_lshrrev_b32_e32 v10, 4, v10
	v_xor_b32_e32 v14, v31, v14
	v_bfi_b32 v23, 0xf0f0f0f0, v26, v25
	v_and_or_b32 v9, 0xf0f0f0f, v9, v13
	v_xor_b32_e32 v13, 0x88888888, v22
	v_dot8_i32_i4 v8, v15, v8, 0
	v_dot8_i32_i4 v12, v15, v12, 0
	v_xor_b32_e32 v17, 0x88888888, v17
	v_lshrrev_b32_e32 v11, 4, v11
	v_xor_b32_e32 v19, v32, v19
	v_bfi_b32 v24, 0xf0f0f0f0, v28, v27
	v_and_or_b32 v10, 0xf0f0f0f, v10, v14
	v_xor_b32_e32 v14, 0x88888888, v23
	v_dot8_i32_i4 v8, v16, v9, v8
	v_dot8_i32_i4 v9, v16, v13, v12
	v_xor_b32_e32 v18, 0x88888888, v18
	v_and_or_b32 v11, 0xf0f0f0f, v11, v19
	v_xor_b32_e32 v12, 0x88888888, v24
	v_dot8_i32_i4 v8, v17, v10, v8
	v_dot8_i32_i4 v9, v17, v14, v9
	s_waitcnt vmcnt(0)
	v_cvt_f32_f16_e32 v10, v20
	v_cvt_f32_f16_e32 v7, v7
	v_dot8_i32_i4 v8, v18, v11, v8
	v_dot8_i32_i4 v9, v18, v12, v9
	v_mul_f32_e32 v7, v10, v7
	v_lshl_add_u32 v8, v8, 4, v9
	v_cvt_f32_i32_e32 v8, v8
	v_fmac_f32_e32 v5, v7, v8
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB4_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB4_4:                                ; %Flow78
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB4_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB4_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 33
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
	.section	.text._Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end4:
	.size	_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end4-_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 1052
; NumSgprs: 18
; NumVgprs: 33
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 4
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 33
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB5_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB5_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_ushort v19, v[1:2], off offset:16 slc
	global_load_dword v20, v[3:4], off offset:32
	v_mov_b32_e32 v22, 0
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	v_and_b32_e32 v23, 0xf0f0f0f, v21
	v_lshrrev_b32_e32 v21, 4, v21
	s_waitcnt vmcnt(3)
	v_dot4c_i32_i8_e32 v22, v23, v12
	v_and_b32_e32 v12, 0xf0f0f0f, v21
	v_and_b32_e32 v21, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	s_waitcnt vmcnt(2)
	v_dot4c_i32_i8_e32 v22, v12, v16
	v_and_b32_e32 v12, 0xf0f0f0f, v9
	v_and_b32_e32 v8, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v9, 4, v9
	v_dot4c_i32_i8_e32 v22, v21, v13
	v_and_b32_e32 v9, 0xf0f0f0f, v9
	v_dot4c_i32_i8_e32 v22, v8, v17
	s_waitcnt vmcnt(1)
	v_alignbit_b32 v8, v19, v10, 16
	v_dot4c_i32_i8_e32 v22, v12, v14
	v_and_b32_e32 v10, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	v_dot4c_i32_i8_e32 v22, v9, v18
	v_cvt_f32_f16_sdwa v9, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_and_b32_e32 v8, 0xf0f0f0f, v8
	v_dot4c_i32_i8_e32 v22, v10, v15
	s_waitcnt vmcnt(0)
	v_dot4c_i32_i8_e32 v22, v8, v20
	v_mul_f32_e32 v8, 0xc1000000, v9
	v_cvt_f32_i32_e32 v9, v22
	v_fma_mix_f32 v8, v9, v11, v8 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB5_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB5_4:                                ; %Flow82
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB5_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB5_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 24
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
	.section	.text._Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end5:
	.size	_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end5-_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 672
; NumSgprs: 18
; NumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 24
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB6_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB6_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off
	s_clause 0x2
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_dword v19, v[3:4], off offset:32
	global_load_ushort v20, v[1:2], off offset:16 slc
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	s_waitcnt vmcnt(3)
	v_lshrrev_b32_e32 v22, 4, v12
	s_waitcnt vmcnt(2)
	v_lshlrev_b32_e32 v23, 4, v16
	v_lshrrev_b32_e32 v24, 4, v13
	v_lshlrev_b32_e32 v25, 4, v17
	v_lshrrev_b32_e32 v26, 4, v14
	v_bfi_b32 v16, 0xf0f0f0f0, v16, v22
	v_bfi_b32 v12, 0xf0f0f0f0, v23, v12
	v_bfi_b32 v17, 0xf0f0f0f0, v17, v24
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	v_xor_b32_e32 v16, 0x88888888, v16
	v_lshlrev_b32_e32 v27, 4, v18
	s_waitcnt vmcnt(0)
	v_alignbit_b32 v10, v20, v10, 16
	v_lshrrev_b32_e32 v20, 4, v15
	v_dot8_u32_u4 v22, v21, 0x11111111, 0
	v_bfi_b32 v13, 0xf0f0f0f0, v25, v13
	v_bfi_b32 v18, 0xf0f0f0f0, v18, v26
	v_dot8_u32_u4 v12, v21, v12, 0
	v_xor_b32_e32 v17, 0x88888888, v17
	v_dot8_u32_u4 v16, v21, v16, 0
	v_lshlrev_b32_e32 v28, 4, v19
	v_bfi_b32 v14, 0xf0f0f0f0, v27, v14
	v_bfi_b32 v19, 0xf0f0f0f0, v19, v20
	v_dot8_u32_u4 v20, v8, 0x11111111, v22
	v_xor_b32_e32 v18, 0x88888888, v18
	v_dot8_u32_u4 v12, v8, v13, v12
	v_dot8_u32_u4 v8, v8, v17, v16
	v_bfi_b32 v15, 0xf0f0f0f0, v28, v15
	v_xor_b32_e32 v13, 0x88888888, v19
	v_dot8_u32_u4 v16, v9, 0x11111111, v20
	v_dot8_u32_u4 v12, v9, v14, v12
	v_dot8_u32_u4 v8, v9, v18, v8
	v_dot8_u32_u4 v9, v10, 0x11111111, v16
	v_dot8_u32_u4 v12, v10, v15, v12
	v_dot8_u32_u4 v8, v10, v13, v8
	v_cvt_f32_f16_sdwa v10, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_lshlrev_b32_e32 v9, 7, v9
	v_lshl_add_u32 v8, v8, 4, v12
	v_sub_nc_u32_e32 v8, v8, v9
	v_mul_f32_e32 v9, 0xc1000000, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v8, v8, v11, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB6_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB6_4:                                ; %Flow95
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB6_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB6_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 29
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
	.section	.text._Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end6:
	.size	_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end6-_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 872
; NumSgprs: 18
; NumVgprs: 29
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 29
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB7_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB7_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off slc
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_ushort v19, v[1:2], off offset:16 slc
	global_load_dword v20, v[3:4], off offset:32
	v_mov_b32_e32 v22, 0
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	v_and_b32_e32 v23, 0xf0f0f0f, v21
	v_lshrrev_b32_e32 v21, 4, v21
	s_waitcnt vmcnt(3)
	v_dot4c_i32_i8_e32 v22, v23, v12
	v_and_b32_e32 v12, 0xf0f0f0f, v21
	v_and_b32_e32 v21, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	s_waitcnt vmcnt(2)
	v_dot4c_i32_i8_e32 v22, v12, v16
	v_and_b32_e32 v12, 0xf0f0f0f, v9
	v_and_b32_e32 v8, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v9, 4, v9
	v_dot4c_i32_i8_e32 v22, v21, v13
	v_and_b32_e32 v9, 0xf0f0f0f, v9
	v_dot4c_i32_i8_e32 v22, v8, v17
	s_waitcnt vmcnt(1)
	v_alignbit_b32 v8, v19, v10, 16
	v_dot4c_i32_i8_e32 v22, v12, v14
	v_and_b32_e32 v10, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	v_dot4c_i32_i8_e32 v22, v9, v18
	v_cvt_f32_f16_sdwa v9, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_and_b32_e32 v8, 0xf0f0f0f, v8
	v_dot4c_i32_i8_e32 v22, v10, v15
	s_waitcnt vmcnt(0)
	v_dot4c_i32_i8_e32 v22, v8, v20
	v_mul_f32_e32 v8, 0xc1000000, v9
	v_cvt_f32_i32_e32 v9, v22
	v_fma_mix_f32 v8, v9, v11, v8 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB7_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB7_4:                                ; %Flow81
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB7_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB7_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 24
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
	.section	.text._Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end7:
	.size	_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end7-_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 672
; NumSgprs: 18
; NumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 24
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
	.protected	_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl	_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align	8
	.type	_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx2 s[2:3], s[4:5], 0x18
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s1, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB8_4
; %bb.1:                                ; %.lr.ph.preheader
	s_load_dwordx4 s[12:15], s[4:5], 0x0
	s_ashr_i32 s0, s8, 31
	s_mul_hi_u32 s4, s8, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s5, s8, s6
	s_add_i32 s0, s4, s0
	s_mul_hi_u32 s4, s5, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s5, s5, 18
	s_add_i32 s0, s4, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s12, s5
	s_addc_u32 s5, s13, s0
	v_mad_u64_u32 v[3:4], null, v0, 36, s[14:15]
	v_mad_u64_u32 v[1:2], null, v0, 18, s[4:5]
	s_mov_b32 s4, s7
.LBB8_2:                                ; %.lr.ph
                                        ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[1:2], off slc
	s_clause 0x2
	global_load_dwordx4 v[11:14], v[3:4], off
	global_load_dwordx4 v[15:18], v[3:4], off offset:16
	global_load_dword v19, v[3:4], off offset:32
	global_load_ushort v20, v[1:2], off offset:16 slc
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v1, vcc_lo, 0x240, v1
	v_add_co_ci_u32_e32 v2, vcc_lo, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, 0x480, v3
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e32 v4, vcc_lo, 0, v4, vcc_lo
	s_or_b32 s4, s0, s4
	s_waitcnt vmcnt(4)
	v_alignbit_b32 v21, v8, v7, 16
	s_waitcnt vmcnt(3)
	v_lshrrev_b32_e32 v22, 4, v12
	s_waitcnt vmcnt(2)
	v_lshlrev_b32_e32 v23, 4, v16
	v_lshrrev_b32_e32 v24, 4, v13
	v_lshlrev_b32_e32 v25, 4, v17
	v_lshrrev_b32_e32 v26, 4, v14
	v_bfi_b32 v16, 0xf0f0f0f0, v16, v22
	v_bfi_b32 v12, 0xf0f0f0f0, v23, v12
	v_bfi_b32 v17, 0xf0f0f0f0, v17, v24
	v_alignbit_b32 v8, v9, v8, 16
	v_alignbit_b32 v9, v10, v9, 16
	v_xor_b32_e32 v16, 0x88888888, v16
	v_lshlrev_b32_e32 v27, 4, v18
	s_waitcnt vmcnt(0)
	v_alignbit_b32 v10, v20, v10, 16
	v_lshrrev_b32_e32 v20, 4, v15
	v_dot8_u32_u4 v22, v21, 0x11111111, 0
	v_bfi_b32 v13, 0xf0f0f0f0, v25, v13
	v_bfi_b32 v18, 0xf0f0f0f0, v18, v26
	v_dot8_u32_u4 v12, v21, v12, 0
	v_xor_b32_e32 v17, 0x88888888, v17
	v_dot8_u32_u4 v16, v21, v16, 0
	v_lshlrev_b32_e32 v28, 4, v19
	v_bfi_b32 v14, 0xf0f0f0f0, v27, v14
	v_bfi_b32 v19, 0xf0f0f0f0, v19, v20
	v_dot8_u32_u4 v20, v8, 0x11111111, v22
	v_xor_b32_e32 v18, 0x88888888, v18
	v_dot8_u32_u4 v12, v8, v13, v12
	v_dot8_u32_u4 v8, v8, v17, v16
	v_bfi_b32 v15, 0xf0f0f0f0, v28, v15
	v_xor_b32_e32 v13, 0x88888888, v19
	v_dot8_u32_u4 v16, v9, 0x11111111, v20
	v_dot8_u32_u4 v12, v9, v14, v12
	v_dot8_u32_u4 v8, v9, v18, v8
	v_dot8_u32_u4 v9, v10, 0x11111111, v16
	v_dot8_u32_u4 v12, v10, v15, v12
	v_dot8_u32_u4 v8, v10, v13, v8
	v_cvt_f32_f16_sdwa v10, v11 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
	v_lshlrev_b32_e32 v9, 7, v9
	v_lshl_add_u32 v8, v8, 4, v12
	v_sub_nc_u32_e32 v8, v8, v9
	v_mul_f32_e32 v9, 0xc1000000, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v8, v8, v11, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v8, v7, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s4
	s_cbranch_execnz .LBB8_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s4
.LBB8_4:                                ; %Flow94
	s_or_b32 exec_lo, exec_lo, s1
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_xor_b32_e32 v2, 16, v1
	v_xor_b32_e32 v3, 8, v1
	v_xor_b32_e32 v4, 4, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v2
	v_cndmask_b32_e32 v2, v1, v2, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v3
	v_lshlrev_b32_e32 v2, 2, v2
	v_cndmask_b32_e32 v3, v1, v3, vcc_lo
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	ds_bpermute_b32 v2, v2, v5
	v_lshlrev_b32_e32 v3, 2, v3
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v5, v2
	ds_bpermute_b32 v3, v3, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 2, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	v_lshlrev_b32_e32 v4, 2, v4
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v2, v2, v3
	ds_bpermute_b32 v3, v4, v2
	v_xor_b32_e32 v4, 1, v1
	v_cmp_gt_i32_e32 vcc_lo, 32, v4
	v_cndmask_b32_e32 v4, v1, v4, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v2, v3
	v_lshlrev_b32_e32 v2, 2, v4
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB8_6
; %bb.5:
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB8_6:
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 36
		.amdhsa_user_sgpr_count 6
		.amdhsa_user_sgpr_private_segment_buffer 1
		.amdhsa_user_sgpr_dispatch_ptr 0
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
		.amdhsa_next_free_vgpr 29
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
	.section	.text._Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,#alloc,#execinstr
.Lfunc_end8:
	.size	_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end8-_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 872
; NumSgprs: 18
; NumVgprs: 29
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 29
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section	.text._Z8nt_widthILi0EEvPKhPj,#alloc,#execinstr
	.protected	_Z8nt_widthILi0EEvPKhPj ; -- Begin function _Z8nt_widthILi0EEvPKhPj
	.globl	_Z8nt_widthILi0EEvPKhPj
	.p2align	8
	.type	_Z8nt_widthILi0EEvPKhPj,@function
_Z8nt_widthILi0EEvPKhPj:                ; @_Z8nt_widthILi0EEvPKhPj
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 5, v0
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s1, v1, vcc_lo
	global_load_dwordx4 v[0:3], v[0:1], off
	s_waitcnt vmcnt(0)
	v_add_nc_u32_e32 v6, v1, v0
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_add3_u32 v2, v2, v6, v3
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z8nt_widthILi0EEvPKhPj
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 7
		.amdhsa_next_free_sgpr 7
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
	.section	.text._Z8nt_widthILi0EEvPKhPj,#alloc,#execinstr
.Lfunc_end9:
	.size	_Z8nt_widthILi0EEvPKhPj, .Lfunc_end9-_Z8nt_widthILi0EEvPKhPj
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 108
; NumSgprs: 9
; NumVgprs: 7
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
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
	.section	.text._Z8nt_widthILi1EEvPKhPj,#alloc,#execinstr
	.protected	_Z8nt_widthILi1EEvPKhPj ; -- Begin function _Z8nt_widthILi1EEvPKhPj
	.globl	_Z8nt_widthILi1EEvPKhPj
	.p2align	8
	.type	_Z8nt_widthILi1EEvPKhPj,@function
_Z8nt_widthILi1EEvPKhPj:                ; @_Z8nt_widthILi1EEvPKhPj
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 5, v0
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s1, v1, vcc_lo
	global_load_dwordx4 v[0:3], v[0:1], off slc
	s_waitcnt vmcnt(0)
	v_add_nc_u32_e32 v6, v1, v0
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_add3_u32 v2, v2, v6, v3
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel _Z8nt_widthILi1EEvPKhPj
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 7
		.amdhsa_next_free_sgpr 7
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
	.section	.text._Z8nt_widthILi1EEvPKhPj,#alloc,#execinstr
.Lfunc_end10:
	.size	_Z8nt_widthILi1EEvPKhPj, .Lfunc_end10-_Z8nt_widthILi1EEvPKhPj
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 108
; NumSgprs: 9
; NumVgprs: 7
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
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
	.p2alignl 6, 3214868480
	.fill 48, 4, 3214868480
	.ident	"Debian clang version 17.0.6 (22+b2)"
	.ident	"Debian clang version 17.0.6 (5)"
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
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     24
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     29
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     15
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     22
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     29
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     33
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     24
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     29
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     24
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .access:         read_only
        .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .access:         read_only
        .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .offset:         32
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 36
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.kd
    .vgpr_count:     29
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
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 16
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z8nt_widthILi0EEvPKhPj
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         _Z8nt_widthILi0EEvPKhPj.kd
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
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 16
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 32
    .name:           _Z8nt_widthILi1EEvPKhPj
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         _Z8nt_widthILi1EEvPKhPj.kd
    .vgpr_count:     7
    .vgpr_spill_count: 0
    .wavefront_size: 32
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 1
...

	.end_amdgpu_metadata
