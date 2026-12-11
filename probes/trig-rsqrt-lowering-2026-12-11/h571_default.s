	.text
	.amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.protected	a0_sincosf              ; -- Begin function a0_sincosf
	.globl	a0_sincosf
	.p2align	8
	.type	a0_sincosf,@function
a0_sincosf:                             ; @a0_sincosf
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
                                        ; implicit-def: $vgpr5
                                        ; implicit-def: $vgpr4
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s1, v3, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_and_b32_e32 v3, 0x7fffffff, v2
	v_cmp_ngt_f32_e64 s0, 0x48000000, |v2|
	s_and_saveexec_b32 s1, s0
	s_xor_b32 s4, exec_lo, s1
	s_cbranch_execz .LBB0_2
; %bb.1:
	s_mov_b32 s0, 0x7fffff
	v_mov_b32_e32 v6, v1
	v_and_or_b32 v12, v3, s0, 0x800000
	v_mov_b32_e32 v7, v1
	v_lshrrev_b32_e32 v10, 23, v3
	v_mov_b32_e32 v8, v1
	v_mov_b32_e32 v9, v1
	v_mad_u64_u32 v[4:5], null, 0xfe5163ab, v12, 0
	v_add_nc_u32_e32 v11, 0xffffff88, v10
	v_mov_b32_e32 v10, v1
	v_cmp_lt_u32_e32 vcc_lo, 63, v11
	v_mad_u64_u32 v[5:6], null, 0x3c439041, v12, v[5:6]
	v_cndmask_b32_e64 v13, 0, 0xffffffc0, vcc_lo
	v_mad_u64_u32 v[6:7], null, 0xdb629599, v12, v[6:7]
	v_add_nc_u32_e32 v13, v13, v11
	v_mov_b32_e32 v11, v1
	v_cmp_lt_u32_e64 s0, 31, v13
	v_mad_u64_u32 v[7:8], null, 0xf534ddc0, v12, v[7:8]
	v_cndmask_b32_e32 v4, v6, v4, vcc_lo
	v_cndmask_b32_e64 v14, 0, 0xffffffe0, s0
	v_mad_u64_u32 v[8:9], null, 0xfc2757d1, v12, v[8:9]
	v_add_nc_u32_e32 v1, v14, v13
	v_cndmask_b32_e32 v5, v7, v5, vcc_lo
	v_cmp_lt_u32_e64 s1, 31, v1
	v_mad_u64_u32 v[9:10], null, 0x4e441529, v12, v[9:10]
	v_cndmask_b32_e64 v4, v5, v4, s0
	v_mad_u64_u32 v[10:11], null, 0xa2f9836e, v12, v[10:11]
	v_cndmask_b32_e64 v12, 0, 0xffffffe0, s1
	v_cndmask_b32_e32 v13, v9, v7, vcc_lo
	v_add_nc_u32_e32 v1, v12, v1
	v_cndmask_b32_e32 v10, v10, v8, vcc_lo
	v_cndmask_b32_e32 v9, v11, v9, vcc_lo
	v_cndmask_b32_e32 v8, v8, v6, vcc_lo
	v_sub_nc_u32_e32 v11, 32, v1
	v_cndmask_b32_e64 v7, v10, v13, s0
	v_cndmask_b32_e64 v9, v9, v10, s0
	v_cndmask_b32_e64 v10, v13, v8, s0
	v_cndmask_b32_e64 v8, v8, v5, s0
	v_cmp_eq_u32_e32 vcc_lo, 0, v1
	v_cndmask_b32_e64 v9, v9, v7, s1
	v_cndmask_b32_e64 v7, v7, v10, s1
	v_cndmask_b32_e64 v10, v10, v8, s1
	v_cndmask_b32_e64 v4, v8, v4, s1
	v_alignbit_b32 v12, v9, v7, v11
	v_alignbit_b32 v6, v7, v10, v11
	v_cndmask_b32_e32 v1, v12, v9, vcc_lo
	v_cndmask_b32_e32 v5, v6, v7, vcc_lo
	v_alignbit_b32 v9, v10, v4, v11
	v_bfe_u32 v6, v1, 29, 1
	v_alignbit_b32 v7, v1, v5, 30
	v_cndmask_b32_e32 v9, v9, v10, vcc_lo
	v_sub_nc_u32_e32 v8, 0, v6
	v_alignbit_b32 v5, v5, v9, 30
	v_alignbit_b32 v4, v9, v4, 30
	v_xor_b32_e32 v7, v7, v8
	v_xor_b32_e32 v5, v5, v8
	v_xor_b32_e32 v4, v4, v8
	v_lshrrev_b32_e32 v8, 29, v1
	v_ffbh_u32_e32 v10, v7
	v_lshrrev_b32_e32 v1, 30, v1
	v_lshlrev_b32_e32 v8, 31, v8
	v_min_u32_e32 v10, 32, v10
	v_or_b32_e32 v11, 0.5, v8
	v_sub_nc_u32_e32 v9, 31, v10
	v_lshlrev_b32_e32 v12, 23, v10
	v_alignbit_b32 v7, v7, v5, v9
	v_alignbit_b32 v4, v5, v4, v9
	v_sub_nc_u32_e32 v11, v11, v12
	v_alignbit_b32 v5, v7, v4, 9
	v_lshrrev_b32_e32 v7, 9, v7
	v_ffbh_u32_e32 v9, v5
	v_min_u32_e32 v9, 32, v9
	v_sub_nc_u32_e32 v13, 31, v9
	v_alignbit_b32 v4, v5, v4, v13
	v_or_b32_e32 v5, v7, v11
	v_add_lshl_u32 v7, v9, v10, 23
	v_lshrrev_b32_e32 v4, 9, v4
	v_mul_f32_e32 v9, 0x3fc90fda, v5
	v_sub_nc_u32_e32 v4, v4, v7
	v_fma_f32 v7, 0x3fc90fda, v5, -v9
	v_add_nc_u32_e32 v4, 0x33000000, v4
	v_fmac_f32_e32 v7, 0x33a22168, v5
	v_add_nc_u32_e32 v5, v6, v1
	v_or_b32_e32 v4, v4, v8
	v_fmac_f32_e32 v7, 0x3fc90fda, v4
	v_add_f32_e32 v4, v9, v7
.LBB0_2:
	s_andn2_saveexec_b32 s0, s4
; %bb.3:
	v_mul_f32_e64 v1, 0x3f22f983, |v2|
	v_rndne_f32_e32 v1, v1
	v_fma_f32 v4, 0xbfc90fda, v1, |v2|
	v_cvt_i32_f32_e32 v5, v1
	v_fmac_f32_e32 v4, 0xb3a22168, v1
	v_fmac_f32_e32 v4, 0xa7c234c4, v1
; %bb.4:
	s_or_b32 exec_lo, exec_lo, s0
	v_mul_f32_e32 v1, v4, v4
	s_mov_b32 s0, 0xb94c1982
	s_mov_b32 s1, 0x37d75334
	v_and_b32_e32 v8, 1, v5
	v_lshlrev_b32_e32 v5, 30, v5
	v_fmaak_f32 v6, s0, v1, 0x3c0881c4
	v_fmaak_f32 v7, s1, v1, 0xbab64f3b
	v_lshlrev_b32_e32 v0, 1, v0
	v_cmp_eq_u32_e32 vcc_lo, 0, v8
	v_xor_b32_e32 v3, v3, v2
	v_fmaak_f32 v6, v1, v6, 0xbe2aaa9d
	v_fmaak_f32 v7, v1, v7, 0x3d2aabf7
	v_and_b32_e32 v5, 0x80000000, v5
	v_mul_f32_e32 v6, v1, v6
	v_fmaak_f32 v7, v1, v7, 0xbf000004
	v_fmac_f32_e32 v4, v4, v6
	v_fma_f32 v1, v1, v7, 1.0
	v_cndmask_b32_e32 v6, v1, v4, vcc_lo
	v_cndmask_b32_e64 v4, -v4, v1, vcc_lo
	v_mov_b32_e32 v1, 0
	v_cmp_class_f32_e64 vcc_lo, v2, 0x1f8
	v_xor3_b32 v6, v3, v6, v5
	v_xor_b32_e32 v3, v5, v4
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_cndmask_b32_e32 v2, 0x7fc00000, v6, vcc_lo
	v_cndmask_b32_e32 v3, 0x7fc00000, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_store_dwordx2 v[0:1], v[2:3], off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel a0_sincosf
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
		.amdhsa_next_free_vgpr 15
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
	.text
.Lfunc_end0:
	.size	a0_sincosf, .Lfunc_end0-a0_sincosf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 964
; NumSgprs: 9
; NumVgprs: 15
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 15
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
	.protected	a1_sinf_cosf            ; -- Begin function a1_sinf_cosf
	.globl	a1_sinf_cosf
	.p2align	8
	.type	a1_sinf_cosf,@function
a1_sinf_cosf:                           ; @a1_sinf_cosf
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v3, 0
	v_lshl_or_b32 v2, s6, 8, v0
                                        ; implicit-def: $vgpr7
                                        ; implicit-def: $vgpr5
	v_lshlrev_b64 v[0:1], 2, v[2:3]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s1, v1, vcc_lo
	global_load_dword v6, v[0:1], off
	s_waitcnt vmcnt(0)
	v_and_b32_e32 v4, 0x7fffffff, v6
	v_cmp_ngt_f32_e64 s0, 0x48000000, |v6|
	s_and_saveexec_b32 s1, s0
	s_xor_b32 s4, exec_lo, s1
	s_cbranch_execz .LBB1_2
; %bb.1:
	s_mov_b32 s0, 0x7fffff
	v_mov_b32_e32 v9, v3
	v_and_or_b32 v5, v4, s0, 0x800000
	v_mov_b32_e32 v10, v3
	v_lshrrev_b32_e32 v13, 23, v4
	v_mov_b32_e32 v11, v3
	v_mov_b32_e32 v12, v3
	v_mad_u64_u32 v[7:8], null, 0xfe5163ab, v5, 0
	v_add_nc_u32_e32 v14, 0xffffff88, v13
	v_mov_b32_e32 v13, v3
	v_cmp_lt_u32_e32 vcc_lo, 63, v14
	v_mad_u64_u32 v[8:9], null, 0x3c439041, v5, v[8:9]
	v_cndmask_b32_e64 v15, 0, 0xffffffc0, vcc_lo
	v_mad_u64_u32 v[9:10], null, 0xdb629599, v5, v[9:10]
	v_add_nc_u32_e32 v15, v15, v14
	v_mov_b32_e32 v14, v3
	v_cmp_lt_u32_e64 s0, 31, v15
	v_mad_u64_u32 v[10:11], null, 0xf534ddc0, v5, v[10:11]
	v_cndmask_b32_e32 v7, v9, v7, vcc_lo
	v_cndmask_b32_e64 v16, 0, 0xffffffe0, s0
	v_mad_u64_u32 v[11:12], null, 0xfc2757d1, v5, v[11:12]
	v_add_nc_u32_e32 v3, v16, v15
	v_cmp_lt_u32_e64 s1, 31, v3
	v_mad_u64_u32 v[12:13], null, 0x4e441529, v5, v[12:13]
	v_mad_u64_u32 v[13:14], null, 0xa2f9836e, v5, v[13:14]
	v_cndmask_b32_e64 v5, 0, 0xffffffe0, s1
	v_cndmask_b32_e32 v15, v12, v10, vcc_lo
	v_add_nc_u32_e32 v3, v5, v3
	v_cndmask_b32_e32 v13, v13, v11, vcc_lo
	v_cndmask_b32_e32 v12, v14, v12, vcc_lo
	v_cndmask_b32_e32 v11, v11, v9, vcc_lo
	v_cndmask_b32_e32 v5, v10, v8, vcc_lo
	v_cmp_eq_u32_e32 vcc_lo, 0, v3
	v_cndmask_b32_e64 v8, v13, v15, s0
	v_cndmask_b32_e64 v10, v12, v13, s0
	v_cndmask_b32_e64 v12, v15, v11, s0
	v_sub_nc_u32_e32 v13, 32, v3
	v_cndmask_b32_e64 v11, v11, v5, s0
	v_cndmask_b32_e64 v5, v5, v7, s0
	v_cndmask_b32_e64 v10, v10, v8, s1
	v_cndmask_b32_e64 v8, v8, v12, s1
	v_cndmask_b32_e64 v12, v12, v11, s1
	v_cndmask_b32_e64 v5, v11, v5, s1
	v_alignbit_b32 v14, v10, v8, v13
	v_alignbit_b32 v9, v8, v12, v13
	v_alignbit_b32 v11, v12, v5, v13
	v_cndmask_b32_e32 v3, v14, v10, vcc_lo
	v_cndmask_b32_e32 v7, v9, v8, vcc_lo
	v_cndmask_b32_e32 v11, v11, v12, vcc_lo
	v_bfe_u32 v8, v3, 29, 1
	v_alignbit_b32 v9, v3, v7, 30
	v_alignbit_b32 v7, v7, v11, 30
	v_alignbit_b32 v5, v11, v5, 30
	v_sub_nc_u32_e32 v10, 0, v8
	v_xor_b32_e32 v9, v9, v10
	v_xor_b32_e32 v7, v7, v10
	v_xor_b32_e32 v5, v5, v10
	v_lshrrev_b32_e32 v10, 29, v3
	v_lshrrev_b32_e32 v3, 30, v3
	v_ffbh_u32_e32 v12, v9
	v_lshlrev_b32_e32 v10, 31, v10
	v_min_u32_e32 v12, 32, v12
	v_or_b32_e32 v13, 0.5, v10
	v_sub_nc_u32_e32 v11, 31, v12
	v_lshlrev_b32_e32 v14, 23, v12
	v_alignbit_b32 v9, v9, v7, v11
	v_alignbit_b32 v5, v7, v5, v11
	v_sub_nc_u32_e32 v13, v13, v14
	v_alignbit_b32 v7, v9, v5, 9
	v_lshrrev_b32_e32 v9, 9, v9
	v_ffbh_u32_e32 v11, v7
	v_min_u32_e32 v11, 32, v11
	v_sub_nc_u32_e32 v15, 31, v11
	v_alignbit_b32 v5, v7, v5, v15
	v_or_b32_e32 v7, v9, v13
	v_add_lshl_u32 v9, v11, v12, 23
	v_lshrrev_b32_e32 v5, 9, v5
	v_mul_f32_e32 v11, 0x3fc90fda, v7
	v_sub_nc_u32_e32 v5, v5, v9
	v_fma_f32 v9, 0x3fc90fda, v7, -v11
	v_add_nc_u32_e32 v5, 0x33000000, v5
	v_fmac_f32_e32 v9, 0x33a22168, v7
	v_add_nc_u32_e32 v7, v8, v3
	v_or_b32_e32 v5, v5, v10
	v_fmac_f32_e32 v9, 0x3fc90fda, v5
	v_add_f32_e32 v5, v11, v9
.LBB1_2:
	s_andn2_saveexec_b32 s0, s4
; %bb.3:
	v_mul_f32_e64 v3, 0x3f22f983, |v6|
	v_rndne_f32_e32 v3, v3
	v_fma_f32 v5, 0xbfc90fda, v3, |v6|
	v_cvt_i32_f32_e32 v7, v3
	v_fmac_f32_e32 v5, 0xb3a22168, v3
	v_fmac_f32_e32 v5, 0xa7c234c4, v3
; %bb.4:
	s_or_b32 exec_lo, exec_lo, s0
	v_mul_f32_e32 v3, v5, v5
	s_mov_b32 s0, 0xb94c1982
	s_mov_b32 s1, 0x37d75334
	v_and_b32_e32 v10, 1, v7
	v_lshlrev_b32_e32 v7, 30, v7
	v_fmaak_f32 v8, s0, v3, 0x3c0881c4
	v_fmaak_f32 v9, s1, v3, 0xbab64f3b
	s_mov_b32 s1, exec_lo
	v_cmp_eq_u32_e32 vcc_lo, 0, v10
	v_fmaak_f32 v8, v3, v8, 0xbe2aaa9d
	v_fmaak_f32 v9, v3, v9, 0x3d2aabf7
	v_mul_f32_e32 v8, v3, v8
	v_fmaak_f32 v9, v3, v9, 0xbf000004
	v_fmac_f32_e32 v5, v5, v8
	v_fma_f32 v3, v3, v9, 1.0
	v_xor_b32_e32 v8, v4, v6
	v_lshlrev_b32_e32 v4, 1, v2
	v_and_b32_e32 v2, 0x80000000, v7
	v_cndmask_b32_e32 v3, v3, v5, vcc_lo
	v_mov_b32_e32 v5, 0
	v_cmp_class_f32_e64 vcc_lo, v6, 0x1f8
	v_xor3_b32 v7, v8, v2, v3
	v_lshlrev_b64 v[2:3], 2, v[4:5]
	v_cndmask_b32_e32 v4, 0x7fc00000, v7, vcc_lo
	v_add_co_u32 v2, vcc_lo, s2, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s3, v3, vcc_lo
	global_store_dword v[2:3], v4, off
	global_load_dword v0, v[0:1], off
                                        ; implicit-def: $vgpr4
                                        ; implicit-def: $vgpr1
	s_waitcnt vmcnt(0)
	v_cmpx_ngt_f32_e64 0x48000000, |v0|
	s_xor_b32 s2, exec_lo, s1
	s_cbranch_execz .LBB1_6
; %bb.5:
	v_and_b32_e32 v1, 0x7fffffff, v0
	s_mov_b32 s0, 0x7fffff
	v_and_or_b32 v13, v1, s0, 0x800000
	v_lshrrev_b32_e32 v1, 23, v1
	v_mad_u64_u32 v[6:7], null, 0xfe5163ab, v13, 0
	v_add_nc_u32_e32 v1, 0xffffff88, v1
	v_cmp_lt_u32_e32 vcc_lo, 63, v1
	v_mov_b32_e32 v4, v7
	v_cndmask_b32_e64 v12, 0, 0xffffffc0, vcc_lo
	v_mad_u64_u32 v[7:8], null, 0x3c439041, v13, v[4:5]
	v_add_nc_u32_e32 v1, v12, v1
	v_mov_b32_e32 v4, v8
	v_cmp_lt_u32_e64 s0, 31, v1
	v_mad_u64_u32 v[8:9], null, 0xdb629599, v13, v[4:5]
	v_cndmask_b32_e64 v14, 0, 0xffffffe0, s0
	v_add_nc_u32_e32 v1, v14, v1
	v_mov_b32_e32 v4, v9
	v_cndmask_b32_e32 v6, v8, v6, vcc_lo
	v_cmp_lt_u32_e64 s1, 31, v1
	v_mad_u64_u32 v[9:10], null, 0xf534ddc0, v13, v[4:5]
	v_mov_b32_e32 v4, v10
	v_cndmask_b32_e32 v7, v9, v7, vcc_lo
	v_mad_u64_u32 v[10:11], null, 0xfc2757d1, v13, v[4:5]
	v_mov_b32_e32 v4, v11
	v_mad_u64_u32 v[11:12], null, 0x4e441529, v13, v[4:5]
	v_mov_b32_e32 v4, v12
	v_cndmask_b32_e64 v12, 0, 0xffffffe0, s1
	v_mad_u64_u32 v[4:5], null, 0xa2f9836e, v13, v[4:5]
	v_cndmask_b32_e32 v13, v11, v9, vcc_lo
	v_add_nc_u32_e32 v1, v12, v1
	v_cndmask_b32_e32 v4, v4, v10, vcc_lo
	v_cndmask_b32_e32 v5, v5, v11, vcc_lo
	v_cndmask_b32_e32 v10, v10, v8, vcc_lo
	v_sub_nc_u32_e32 v11, 32, v1
	v_cmp_eq_u32_e32 vcc_lo, 0, v1
	v_cndmask_b32_e64 v9, v4, v13, s0
	v_cndmask_b32_e64 v4, v5, v4, s0
	v_cndmask_b32_e64 v5, v13, v10, s0
	v_cndmask_b32_e64 v10, v10, v7, s0
	v_cndmask_b32_e64 v4, v4, v9, s1
	v_cndmask_b32_e64 v9, v9, v5, s1
	v_cndmask_b32_e64 v5, v5, v10, s1
	v_alignbit_b32 v12, v4, v9, v11
	v_alignbit_b32 v8, v9, v5, v11
	v_cndmask_b32_e32 v1, v12, v4, vcc_lo
	v_cndmask_b32_e64 v4, v7, v6, s0
	v_cndmask_b32_e32 v6, v8, v9, vcc_lo
	v_bfe_u32 v7, v1, 29, 1
	v_cndmask_b32_e64 v4, v10, v4, s1
	v_alignbit_b32 v8, v1, v6, 30
	v_sub_nc_u32_e32 v9, 0, v7
	v_alignbit_b32 v10, v5, v4, v11
	v_xor_b32_e32 v8, v8, v9
	v_cndmask_b32_e32 v5, v10, v5, vcc_lo
	v_ffbh_u32_e32 v10, v8
	v_alignbit_b32 v6, v6, v5, 30
	v_alignbit_b32 v4, v5, v4, 30
	v_min_u32_e32 v10, 32, v10
	v_xor_b32_e32 v5, v6, v9
	v_xor_b32_e32 v4, v4, v9
	v_sub_nc_u32_e32 v6, 31, v10
	v_lshlrev_b32_e32 v12, 23, v10
	v_alignbit_b32 v8, v8, v5, v6
	v_alignbit_b32 v4, v5, v4, v6
	v_lshrrev_b32_e32 v6, 29, v1
	v_alignbit_b32 v5, v8, v4, 9
	v_lshlrev_b32_e32 v6, 31, v6
	v_lshrrev_b32_e32 v8, 9, v8
	v_ffbh_u32_e32 v9, v5
	v_or_b32_e32 v11, 0.5, v6
	v_min_u32_e32 v9, 32, v9
	v_sub_nc_u32_e32 v11, v11, v12
	v_sub_nc_u32_e32 v13, 31, v9
	v_alignbit_b32 v4, v5, v4, v13
	v_or_b32_e32 v5, v8, v11
	v_add_lshl_u32 v8, v9, v10, 23
	v_lshrrev_b32_e32 v4, 9, v4
	v_mul_f32_e32 v9, 0x3fc90fda, v5
	v_sub_nc_u32_e32 v4, v4, v8
	v_fma_f32 v8, 0x3fc90fda, v5, -v9
	v_add_nc_u32_e32 v4, 0x33000000, v4
	v_fmac_f32_e32 v8, 0x33a22168, v5
	v_or_b32_e32 v4, v4, v6
	v_fmac_f32_e32 v8, 0x3fc90fda, v4
	v_lshrrev_b32_e32 v4, 30, v1
	v_add_f32_e32 v1, v9, v8
	v_add_nc_u32_e32 v4, v7, v4
.LBB1_6:
	s_andn2_saveexec_b32 s0, s2
; %bb.7:
	v_mul_f32_e64 v1, 0x3f22f983, |v0|
	v_rndne_f32_e32 v4, v1
	v_fma_f32 v1, 0xbfc90fda, v4, |v0|
	v_fmac_f32_e32 v1, 0xb3a22168, v4
	v_fmac_f32_e32 v1, 0xa7c234c4, v4
	v_cvt_i32_f32_e32 v4, v4
; %bb.8:
	s_or_b32 exec_lo, exec_lo, s0
	v_mul_f32_e32 v5, v1, v1
	s_mov_b32 s0, 0xb94c1982
	s_mov_b32 s1, 0x37d75334
	v_and_b32_e32 v8, 1, v4
	v_lshlrev_b32_e32 v4, 30, v4
	v_fmaak_f32 v6, s0, v5, 0x3c0881c4
	v_fmaak_f32 v7, s1, v5, 0xbab64f3b
	v_cmp_eq_u32_e32 vcc_lo, 0, v8
	v_and_b32_e32 v4, 0x80000000, v4
	v_fmaak_f32 v6, v5, v6, 0xbe2aaa9d
	v_fmaak_f32 v7, v5, v7, 0x3d2aabf7
	v_mul_f32_e32 v6, v5, v6
	v_fmaak_f32 v7, v5, v7, 0xbf000004
	v_fmac_f32_e32 v1, v1, v6
	v_fma_f32 v5, v5, v7, 1.0
	v_cndmask_b32_e64 v1, -v1, v5, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v0, 0x1f8
	v_xor_b32_e32 v1, v4, v1
	v_cndmask_b32_e32 v0, 0x7fc00000, v1, vcc_lo
	global_store_dword v[2:3], v0, off offset:4
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel a1_sinf_cosf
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
		.amdhsa_next_free_vgpr 17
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
	.text
.Lfunc_end1:
	.size	a1_sinf_cosf, .Lfunc_end1-a1_sinf_cosf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 1796
; NumSgprs: 9
; NumVgprs: 17
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 17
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
	.protected	a2_fast                 ; -- Begin function a2_fast
	.globl	a2_fast
	.p2align	8
	.type	a2_fast,@function
a2_fast:                                ; @a2_fast
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 1, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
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
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel a2_fast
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
		.amdhsa_next_free_vgpr 5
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
	.text
.Lfunc_end2:
	.size	a2_fast, .Lfunc_end2-a2_fast
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 136
; NumSgprs: 9
; NumVgprs: 5
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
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
	.protected	a3_fsincos              ; -- Begin function a3_fsincos
	.globl	a3_fsincos
	.p2align	8
	.type	a3_fsincos,@function
a3_fsincos:                             ; @a3_fsincos
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 1, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v3, 0.15915494, v2
	v_sin_f32_e32 v2, v3
	v_cos_f32_e32 v3, v3
	global_store_dwordx2 v[0:1], v[2:3], off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel a3_fsincos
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
		.amdhsa_next_free_vgpr 4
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
	.text
.Lfunc_end3:
	.size	a3_fsincos, .Lfunc_end3-a3_fsincos
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 112
; NumSgprs: 9
; NumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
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
	.protected	a4_amdgcn               ; -- Begin function a4_amdgcn
	.globl	a4_amdgcn
	.p2align	8
	.type	a4_amdgcn,@function
a4_amdgcn:                              ; @a4_amdgcn
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 1, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s1, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v3, 0.15915494, v2
	v_sin_f32_e32 v2, v3
	v_cos_f32_e32 v3, v3
	global_store_dwordx2 v[0:1], v[2:3], off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 4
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
	.text
.Lfunc_end4:
	.size	a4_amdgcn, .Lfunc_end4-a4_amdgcn
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 112
; NumSgprs: 9
; NumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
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
	.protected	a5_sincospif            ; -- Begin function a5_sincospif
	.globl	a5_sincospif
	.p2align	8
	.type	a5_sincospif,@function
a5_sincospif:                           ; @a5_sincospif
; %bb.0:
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v1, 0
	v_lshl_or_b32 v0, s6, 8, v0
	v_lshlrev_b64 v[2:3], 2, v[0:1]
	v_lshlrev_b32_e32 v0, 1, v0
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v2, vcc_lo, s0, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s1, v3, vcc_lo
	s_mov_b32 s1, 0x3d4be544
	global_load_dword v2, v[2:3], off
	s_waitcnt vmcnt(0)
	v_mul_f32_e64 v3, |v2|, 0.5
	v_and_b32_e32 v9, 0x7fffffff, v2
	v_fract_f32_e32 v4, v3
	v_cmp_class_f32_e64 s0, v3, 0x204
	v_add_f32_e32 v4, v4, v4
	v_cndmask_b32_e64 v3, v4, 0, s0
	v_cmp_gt_f32_e64 s0, |v2|, 1.0
	v_cndmask_b32_e64 v3, |v2|, v3, s0
	s_mov_b32 s0, 0x3e75aa41
	v_add_f32_e32 v4, v3, v3
	v_rndne_f32_e32 v4, v4
	v_fmac_f32_e32 v3, -0.5, v4
	v_cvt_i32_f32_e32 v4, v4
	v_mul_f32_e32 v5, v3, v3
	v_fmaak_f32 v6, s0, v5, 0xbf1f24be
	v_fmaak_f32 v7, s1, v5, 0x3e642e9d
	v_mul_f32_e32 v8, v3, v5
	v_fmaak_f32 v6, v5, v6, 0x40234736
	v_fmaak_f32 v7, v5, v7, 0xbfaad1da
	v_fmaak_f32 v6, v5, v6, 0xc0a55e0e
	v_fmaak_f32 v7, v5, v7, 0x4081e0d3
	v_mul_f32_e32 v6, v8, v6
	v_fmaak_f32 v7, v5, v7, 0xc09de9e6
	v_and_b32_e32 v8, 1, v4
	v_lshlrev_b32_e32 v4, 30, v4
	v_fmac_f32_e32 v6, 0x40490fdb, v3
	v_fma_f32 v3, v5, v7, 1.0
	v_cmp_eq_u32_e32 vcc_lo, 0, v8
	v_xor_b32_e32 v5, v9, v2
	v_and_b32_e32 v4, 0x80000000, v4
	v_cndmask_b32_e32 v7, v3, v6, vcc_lo
	v_cndmask_b32_e64 v3, -v6, v3, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v2, 0x1f8
	v_xor3_b32 v5, v5, v7, v4
	v_xor_b32_e32 v3, v4, v3
	v_cndmask_b32_e32 v2, 0x7fc00000, v5, vcc_lo
	v_cndmask_b32_e32 v3, 0x7fc00000, v3, vcc_lo
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	global_store_dwordx2 v[0:1], v[2:3], off
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel a5_sincospif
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
		.amdhsa_next_free_vgpr 10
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
	.text
.Lfunc_end5:
	.size	a5_sincospif, .Lfunc_end5-a5_sincospif
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 404
; NumSgprs: 9
; NumVgprs: 10
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 9
; NumVGPRsForWavesPerEU: 10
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
	.protected	f0_powf                 ; -- Begin function f0_powf
	.globl	f0_powf
	.p2align	8
	.type	f0_powf,@function
f0_powf:                                ; @f0_powf
; %bb.0:
	v_ldexp_f32 v1, 0x3f1c4000, 1
	s_mov_b32 s0, 0x3e76c4e1
	v_add_f32_e32 v2, 1.0, v1
	v_add_f32_e32 v4, -1.0, v1
	v_rcp_f32_e32 v3, v2
	v_add_f32_e32 v6, -1.0, v2
	v_sub_f32_e32 v1, v1, v6
	v_mul_f32_e32 v5, v4, v3
	v_mul_f32_e32 v7, v2, v5
	v_fma_f32 v2, v5, v2, -v7
	v_fmac_f32_e32 v2, v5, v1
	v_add_f32_e32 v1, v7, v2
	v_sub_f32_e32 v6, v4, v1
	v_sub_f32_e32 v7, v1, v7
	v_sub_f32_e32 v4, v4, v6
	v_sub_f32_e32 v2, v7, v2
	v_sub_f32_e32 v1, v4, v1
	v_add_f32_e32 v1, v2, v1
	v_add_f32_e32 v1, v6, v1
	v_mul_f32_e32 v1, v3, v1
	v_add_f32_e32 v2, v5, v1
	v_sub_f32_e32 v3, v2, v5
	v_mul_f32_e32 v4, v2, v2
	v_sub_f32_e32 v1, v1, v3
	v_fma_f32 v3, v2, v2, -v4
	v_add_f32_e32 v5, v1, v1
	v_fmac_f32_e32 v3, v2, v5
	v_add_f32_e32 v5, v4, v3
	v_fmaak_f32 v6, s0, v5, 0x3e91f4c4
	v_sub_f32_e32 v4, v5, v4
	v_mul_f32_e32 v9, v2, v5
	s_load_dword s0, s[4:5], 0x8
	v_fmaak_f32 v6, v5, v6, 0x3ecccdef
	v_sub_f32_e32 v3, v3, v4
	v_fma_f32 v10, v5, v2, -v9
	v_mul_f32_e32 v7, v5, v6
	v_fmac_f32_e32 v10, v5, v1
	v_ldexp_f32 v1, v1, 1
	v_fma_f32 v4, v5, v6, -v7
	v_fmac_f32_e32 v10, v3, v2
	v_ldexp_f32 v2, v2, 1
	v_fmac_f32_e32 v4, v3, v6
	v_add_f32_e32 v5, v9, v10
	v_add_f32_e32 v6, v7, v4
	v_sub_f32_e32 v7, v6, v7
	v_add_f32_e32 v8, 0x3f2aaaaa, v6
	v_sub_f32_e32 v4, v4, v7
	v_add_f32_e32 v7, 0xbf2aaaaa, v8
	v_add_f32_e32 v4, 0x31739010, v4
	v_sub_f32_e32 v6, v6, v7
	v_add_f32_e32 v4, v4, v6
	v_add_f32_e32 v3, v8, v4
	v_sub_f32_e32 v6, v8, v3
	v_mul_f32_e32 v7, v5, v3
	v_sub_f32_e32 v8, v5, v9
	v_add_f32_e32 v4, v4, v6
	v_fma_f32 v6, v5, v3, -v7
	v_sub_f32_e32 v8, v10, v8
	v_fmac_f32_e32 v6, v5, v4
	v_fmac_f32_e32 v6, v8, v3
	v_add_f32_e32 v3, v7, v6
	v_add_f32_e32 v4, v2, v3
	v_sub_f32_e32 v5, v3, v7
	v_sub_f32_e32 v2, v4, v2
	v_sub_f32_e32 v5, v6, v5
	v_sub_f32_e32 v2, v3, v2
	v_add_f32_e32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v5, s0
	v_add_f32_e32 v1, v1, v2
	v_cvt_f32_ubyte0_e32 v2, v0
	v_lshlrev_b32_e32 v0, 2, v0
	v_add_f32_e32 v3, v4, v1
	v_mul_f32_e32 v2, -2.0, v2
	v_add_f32_e32 v6, 0x41102cb3, v3
	v_div_scale_f32 v7, null, v5, v5, v2
	v_sub_f32_e32 v4, v3, v4
	v_add_f32_e32 v8, 0xc1102cb3, v6
	v_rcp_f32_e32 v9, v7
	v_sub_f32_e32 v1, v1, v4
	v_sub_f32_e32 v10, v8, v6
	v_sub_f32_e32 v3, v3, v8
	v_add_f32_e32 v4, 0x41102cb3, v10
	v_fma_f32 v8, -v7, v9, 1.0
	v_add_f32_e32 v10, 0x34f2b4f2, v1
	v_add_f32_e32 v3, v3, v4
	v_div_scale_f32 v4, vcc_lo, v2, v5, v2
	v_fmac_f32_e32 v9, v8, v9
	v_add_f32_e32 v8, 0xb4f2b4f2, v10
	v_add_f32_e32 v3, v10, v3
	v_mul_f32_e32 v11, v4, v9
	v_sub_f32_e32 v10, v8, v10
	v_add_f32_e32 v12, v6, v3
	v_sub_f32_e32 v1, v1, v8
	v_fma_f32 v13, -v7, v11, v4
	v_add_f32_e32 v8, 0x34f2b4f2, v10
	v_sub_f32_e32 v6, v6, v12
	v_fmac_f32_e32 v11, v13, v9
	v_add_f32_e32 v1, v1, v8
	v_add_f32_e32 v3, v3, v6
	v_fma_f32 v4, -v7, v11, v4
	v_add_f32_e32 v1, v1, v3
	v_div_fmas_f32 v3, v4, v9, v11
	v_add_f32_e32 v4, v12, v1
	v_div_fixup_f32 v2, v3, v5, v2
	v_sub_f32_e32 v3, v12, v4
	v_mul_f32_e32 v5, v2, v4
	v_cmp_class_f32_e64 s2, v2, 0x204
	v_add_f32_e32 v1, v1, v3
	v_fma_f32 v3, v2, v4, -v5
	v_cmp_class_f32_e64 vcc_lo, v5, 0x204
	v_fmac_f32_e32 v3, v2, v1
	v_add_f32_e32 v1, v5, v3
	v_cndmask_b32_e32 v4, v1, v5, vcc_lo
	v_sub_f32_e32 v1, v1, v5
	v_cmp_eq_f32_e32 vcc_lo, 0x42b17218, v4
	v_sub_f32_e32 v1, v3, v1
	v_cmp_class_f32_e64 s0, v4, 0x204
	v_cndmask_b32_e64 v6, 0, 0x37000000, vcc_lo
	v_cndmask_b32_e64 v1, v1, 0, s0
	s_load_dwordx2 s[0:1], s[4:5], 0x0
	v_sub_f32_e32 v7, v4, v6
	v_add_f32_e32 v1, v1, v6
	v_mul_f32_e32 v8, 0x3fb8aa3b, v7
	v_cmp_ngt_f32_e32 vcc_lo, 0xc2ce8ed0, v7
	v_fma_f32 v9, 0x3fb8aa3b, v7, -v8
	v_rndne_f32_e32 v10, v8
	v_fmac_f32_e32 v9, 0x32a5705f, v7
	v_sub_f32_e32 v8, v8, v10
	v_cvt_i32_f32_e32 v5, v10
	v_add_f32_e32 v8, v8, v9
	v_exp_f32_e32 v8, v8
	v_ldexp_f32 v3, v8, v5
	v_cndmask_b32_e32 v3, 0, v3, vcc_lo
	v_cmp_nlt_f32_e32 vcc_lo, 0x42b17218, v7
	v_cndmask_b32_e32 v3, 0x7f800000, v3, vcc_lo
	v_cmp_lt_i32_e32 vcc_lo, -1, v2
	v_fma_f32 v1, v3, v1, v3
	v_cndmask_b32_e64 v4, 0, |v2|, vcc_lo
	v_cmp_eq_f32_e32 vcc_lo, 0x7f800000, v3
	v_cndmask_b32_e32 v1, v1, v3, vcc_lo
	v_cmp_o_f32_e32 vcc_lo, v2, v2
	v_cndmask_b32_e64 v1, |v1|, v4, s2
	v_cndmask_b32_e32 v1, 0x7fc00000, v1, vcc_lo
	v_cmp_neq_f32_e32 vcc_lo, 0, v2
	v_cndmask_b32_e32 v1, 1.0, v1, vcc_lo
	s_waitcnt lgkmcnt(0)
	global_store_dword v0, v1, s[0:1]
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel f0_powf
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 14
		.amdhsa_next_free_sgpr 6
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
.Lfunc_end6:
	.size	f0_powf, .Lfunc_end6-f0_powf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 904
; NumSgprs: 8
; NumVgprs: 14
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 8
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
	.protected	f1_exp2f                ; -- Begin function f1_exp2f
	.globl	f1_exp2f
	.p2align	8
	.type	f1_exp2f,@function
f1_exp2f:                               ; @f1_exp2f
; %bb.0:
	s_load_dword s0, s[4:5], 0x8
	v_cvt_f32_ubyte0_e32 v1, v0
	v_lshlrev_b32_e32 v0, 2, v0
	v_mul_f32_e32 v1, -2.0, v1
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v2, s0
	s_load_dwordx2 s[0:1], s[4:5], 0x0
	v_div_scale_f32 v3, null, v2, v2, v1
	v_div_scale_f32 v6, vcc_lo, v1, v2, v1
	v_rcp_f32_e32 v4, v3
	v_fma_f32 v5, -v3, v4, 1.0
	v_fmac_f32_e32 v4, v5, v4
	v_mul_f32_e32 v5, v6, v4
	v_fma_f32 v7, -v3, v5, v6
	v_fmac_f32_e32 v5, v7, v4
	v_fma_f32 v3, -v3, v5, v6
	v_div_fmas_f32 v3, v3, v4, v5
	v_div_fixup_f32 v1, v3, v2, v1
	v_mul_f32_e32 v2, 0x41549a78, v1
	v_cmp_gt_f32_e32 vcc_lo, 0xc2fc0000, v2
	v_cndmask_b32_e64 v2, 0, 0x42800000, vcc_lo
	v_fmac_f32_e32 v2, 0x41549a78, v1
	v_exp_f32_e32 v1, v2
	v_cndmask_b32_e64 v2, 1.0, 0x1f800000, vcc_lo
	v_mul_f32_e32 v1, v1, v2
	s_waitcnt lgkmcnt(0)
	global_store_dword v0, v1, s[0:1]
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel f1_exp2f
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 8
		.amdhsa_next_free_sgpr 6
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
.Lfunc_end7:
	.size	f1_exp2f, .Lfunc_end7-f1_exp2f
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 208
; NumSgprs: 8
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 8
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
	.protected	f2_amdgcn_exp2          ; -- Begin function f2_amdgcn_exp2
	.globl	f2_amdgcn_exp2
	.p2align	8
	.type	f2_amdgcn_exp2,@function
f2_amdgcn_exp2:                         ; @f2_amdgcn_exp2
; %bb.0:
	s_load_dword s0, s[4:5], 0x8
	v_cvt_f32_ubyte0_e32 v1, v0
	v_lshlrev_b32_e32 v0, 2, v0
	v_mul_f32_e32 v1, -2.0, v1
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v2, s0
	s_load_dwordx2 s[0:1], s[4:5], 0x0
	v_div_scale_f32 v3, null, v2, v2, v1
	v_rcp_f32_e32 v4, v3
	v_fma_f32 v5, -v3, v4, 1.0
	v_fmac_f32_e32 v4, v5, v4
	v_div_scale_f32 v5, vcc_lo, v1, v2, v1
	v_mul_f32_e32 v6, v5, v4
	v_fma_f32 v7, -v3, v6, v5
	v_fmac_f32_e32 v6, v7, v4
	v_fma_f32 v3, -v3, v6, v5
	v_div_fmas_f32 v3, v3, v4, v6
	v_div_fixup_f32 v1, v3, v2, v1
	v_mul_f32_e32 v1, 0x41549a78, v1
	v_exp_f32_e32 v1, v1
	s_waitcnt lgkmcnt(0)
	global_store_dword v0, v1, s[0:1]
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel f2_amdgcn_exp2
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
		.amdhsa_system_sgpr_private_segment_wavefront_offset 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 8
		.amdhsa_next_free_sgpr 6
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
.Lfunc_end8:
	.size	f2_amdgcn_exp2, .Lfunc_end8-f2_amdgcn_exp2
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 164
; NumSgprs: 8
; NumVgprs: 8
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 0
; NumSGPRsForWavesPerEU: 8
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
	.protected	r0_cache                ; -- Begin function r0_cache
	.globl	r0_cache
	.p2align	8
	.type	r0_cache,@function
r0_cache:                               ; @r0_cache
; %bb.0:
	s_load_dwordx2 s[0:1], s[4:5], 0x10
	s_and_b32 s2, s6, 0xffffff
	v_lshlrev_b32_e32 v1, 2, v0
	s_lshl_b32 s2, s2, 2
	v_and_b32_e32 v2, 31, v0
	v_lshl_or_b32 v1, s6, 10, v1
	v_and_b32_e32 v10, 0xffffff80, v1
	v_or_b32_e32 v0, v2, v10
	s_waitcnt lgkmcnt(0)
	s_load_dword s7, s[0:1], s2 offset:0x0
	s_clause 0x1
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	s_load_dwordx2 s[4:5], s[4:5], 0x20
	v_ashrrev_i32_e32 v1, 31, v0
	v_lshlrev_b64 v[4:5], 2, v[0:1]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v8, vcc_lo, s0, v4
	s_lshl_b32 s6, s7, 7
	v_add_co_ci_u32_e32 v9, vcc_lo, s1, v5, vcc_lo
	v_or_b32_e32 v2, s6, v2
	s_ashr_i32 s6, s6, 31
	v_ashrrev_i32_e32 v3, 31, v2
	v_lshlrev_b64 v[6:7], 2, v[2:3]
	v_add_co_u32 v6, vcc_lo, s4, v6
	v_add_co_ci_u32_e32 v7, vcc_lo, s5, v7, vcc_lo
	global_load_dword v1, v[8:9], off offset:256
	s_clause 0x1
	global_load_dword v11, v[6:7], off offset:256
	global_load_dword v12, v[6:7], off
	global_load_dword v3, v[8:9], off
	v_add_co_u32 v4, vcc_lo, s2, v4
	v_add_co_ci_u32_e32 v5, vcc_lo, s3, v5, vcc_lo
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v13, v11, v1
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v1, v12, v1
	s_waitcnt vmcnt(0)
	v_fma_f32 v13, v12, v3, -v13
	v_fmac_f32_e32 v1, v11, v3
	global_store_dword v[8:9], v13, off
	global_store_dword v[8:9], v1, off offset:256
	s_clause 0x1
	global_load_dword v8, v[4:5], off offset:256
	global_load_dword v13, v[4:5], off
	v_ashrrev_i32_e32 v1, 31, v10
	v_mov_b32_e32 v3, s6
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_lshlrev_b64 v[2:3], 2, v[2:3]
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v10, v11, v8
	v_mul_f32_e32 v14, v12, v8
	v_add_co_u32 v8, vcc_lo, s0, v0
	v_add_co_ci_u32_e32 v9, vcc_lo, s1, v1, vcc_lo
	s_waitcnt vmcnt(0)
	v_fma_f32 v10, v12, v13, -v10
	v_fmac_f32_e32 v14, v11, v13
	v_add_co_u32 v2, vcc_lo, s4, v2
	v_add_co_ci_u32_e32 v3, vcc_lo, s5, v3, vcc_lo
	global_store_dword v[4:5], v10, off
	global_store_dword v[4:5], v14, off offset:256
	global_load_dword v4, v[6:7], off offset:384
	global_load_dword v5, v[8:9], off offset:384
	global_load_dword v2, v[2:3], off offset:128
	global_load_dword v3, v[8:9], off offset:128
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e32 v1, vcc_lo, s3, v1, vcc_lo
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v6, v4, v5
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v5, v2, v5
	s_waitcnt vmcnt(0)
	v_fma_f32 v6, v2, v3, -v6
	v_fmac_f32_e32 v5, v4, v3
	global_store_dword v[8:9], v6, off offset:128
	global_store_dword v[8:9], v5, off offset:384
	s_clause 0x1
	global_load_dword v3, v[0:1], off offset:384
	global_load_dword v5, v[0:1], off offset:128
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v6, v4, v3
	v_mul_f32_e32 v3, v2, v3
	s_waitcnt vmcnt(0)
	v_fma_f32 v2, v2, v5, -v6
	v_fmac_f32_e32 v3, v4, v5
	global_store_dword v[0:1], v2, off offset:128
	global_store_dword v[0:1], v3, off offset:384
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel r0_cache
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 40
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
		.amdhsa_next_free_vgpr 15
		.amdhsa_next_free_sgpr 8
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
.Lfunc_end9:
	.size	r0_cache, .Lfunc_end9-r0_cache
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 552
; NumSgprs: 10
; NumVgprs: 15
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 10
; NumVGPRsForWavesPerEU: 15
; Occupancy: 16
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	r1_sincosf              ; -- Begin function r1_sincosf
	.globl	r1_sincosf
	.p2align	8
	.type	r1_sincosf,@function
r1_sincosf:                             ; @r1_sincosf
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_and_b32_e32 v3, 31, v0
	s_and_b32 s0, s6, 0xffffff
                                        ; implicit-def: $vgpr8
                                        ; implicit-def: $vgpr7
	s_mov_b32 s1, exec_lo
	s_lshl_b32 s0, s0, 2
	v_lshlrev_b32_e32 v1, 2, v3
	s_waitcnt lgkmcnt(0)
	global_load_dword v2, v1, s[14:15]
	s_load_dword s0, s[12:13], s0 offset:0x0
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v4, s0
	v_add_co_u32 v1, s0, s14, v1
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v5, v2, v4
	v_add_co_ci_u32_e64 v2, null, s15, 0, s0
	v_and_b32_e32 v6, 0x7fffffff, v5
	v_cmpx_ngt_f32_e64 0x48000000, |v5|
	s_xor_b32 s2, exec_lo, s1
	s_cbranch_execz .LBB10_2
; %bb.1:
	s_mov_b32 s0, 0x7fffff
	v_mov_b32_e32 v9, 0
	v_and_or_b32 v16, v6, s0, 0x800000
	v_lshrrev_b32_e32 v14, 23, v6
	v_mad_u64_u32 v[7:8], null, 0xfe5163ab, v16, 0
	v_add_nc_u32_e32 v15, 0xffffff88, v14
	v_cmp_lt_u32_e32 vcc_lo, 63, v15
	v_mad_u64_u32 v[10:11], null, 0x3c439041, v16, v[8:9]
	v_cndmask_b32_e64 v17, 0, 0xffffffc0, vcc_lo
	v_mov_b32_e32 v8, v11
	v_add_nc_u32_e32 v17, v17, v15
	v_mad_u64_u32 v[11:12], null, 0xdb629599, v16, v[8:9]
	v_cmp_lt_u32_e64 s0, 31, v17
	v_cndmask_b32_e64 v18, 0, 0xffffffe0, s0
	v_mov_b32_e32 v8, v12
	v_cndmask_b32_e32 v7, v11, v7, vcc_lo
	v_mad_u64_u32 v[12:13], null, 0xf534ddc0, v16, v[8:9]
	v_mov_b32_e32 v8, v13
	v_cndmask_b32_e32 v10, v12, v10, vcc_lo
	v_mad_u64_u32 v[13:14], null, 0xfc2757d1, v16, v[8:9]
	v_cndmask_b32_e64 v7, v10, v7, s0
	v_mov_b32_e32 v8, v14
	v_mad_u64_u32 v[14:15], null, 0x4e441529, v16, v[8:9]
	v_mov_b32_e32 v8, v15
	v_add_nc_u32_e32 v15, v18, v17
	v_cndmask_b32_e32 v17, v14, v12, vcc_lo
	v_mad_u64_u32 v[8:9], null, 0xa2f9836e, v16, v[8:9]
	v_cmp_lt_u32_e64 s1, 31, v15
	v_cndmask_b32_e64 v16, 0, 0xffffffe0, s1
	v_cndmask_b32_e32 v8, v8, v13, vcc_lo
	v_cndmask_b32_e32 v9, v9, v14, vcc_lo
	v_cndmask_b32_e32 v13, v13, v11, vcc_lo
	v_add_nc_u32_e32 v14, v16, v15
	v_cndmask_b32_e64 v12, v8, v17, s0
	v_cndmask_b32_e64 v8, v9, v8, s0
	v_cndmask_b32_e64 v9, v17, v13, s0
	v_cndmask_b32_e64 v13, v13, v10, s0
	v_sub_nc_u32_e32 v15, 32, v14
	v_cmp_eq_u32_e32 vcc_lo, 0, v14
	v_cndmask_b32_e64 v8, v8, v12, s1
	v_cndmask_b32_e64 v12, v12, v9, s1
	v_cndmask_b32_e64 v9, v9, v13, s1
	v_cndmask_b32_e64 v7, v13, v7, s1
	v_alignbit_b32 v16, v8, v12, v15
	v_alignbit_b32 v11, v12, v9, v15
	v_alignbit_b32 v14, v9, v7, v15
	v_cndmask_b32_e32 v8, v16, v8, vcc_lo
	v_cndmask_b32_e32 v10, v11, v12, vcc_lo
	v_cndmask_b32_e32 v9, v14, v9, vcc_lo
	v_bfe_u32 v11, v8, 29, 1
	v_alignbit_b32 v12, v8, v10, 30
	v_alignbit_b32 v10, v10, v9, 30
	v_alignbit_b32 v7, v9, v7, 30
	v_sub_nc_u32_e32 v13, 0, v11
	v_xor_b32_e32 v12, v12, v13
	v_xor_b32_e32 v9, v10, v13
	v_xor_b32_e32 v7, v7, v13
	v_ffbh_u32_e32 v14, v12
	v_min_u32_e32 v14, 32, v14
	v_sub_nc_u32_e32 v10, 31, v14
	v_lshlrev_b32_e32 v16, 23, v14
	v_alignbit_b32 v12, v12, v9, v10
	v_alignbit_b32 v7, v9, v7, v10
	v_lshrrev_b32_e32 v10, 29, v8
	v_lshrrev_b32_e32 v8, 30, v8
	v_alignbit_b32 v9, v12, v7, 9
	v_lshlrev_b32_e32 v10, 31, v10
	v_lshrrev_b32_e32 v12, 9, v12
	v_add_nc_u32_e32 v8, v11, v8
	v_ffbh_u32_e32 v13, v9
	v_or_b32_e32 v15, 0.5, v10
	v_min_u32_e32 v13, 32, v13
	v_sub_nc_u32_e32 v15, v15, v16
	v_sub_nc_u32_e32 v17, 31, v13
	v_alignbit_b32 v7, v9, v7, v17
	v_or_b32_e32 v9, v12, v15
	v_add_lshl_u32 v12, v13, v14, 23
	v_lshrrev_b32_e32 v7, 9, v7
	v_mul_f32_e32 v13, 0x3fc90fda, v9
	v_sub_nc_u32_e32 v7, v7, v12
	v_fma_f32 v12, 0x3fc90fda, v9, -v13
	v_add_nc_u32_e32 v7, 0x33000000, v7
	v_fmac_f32_e32 v12, 0x33a22168, v9
	v_or_b32_e32 v7, v7, v10
	v_fmac_f32_e32 v12, 0x3fc90fda, v7
	v_add_f32_e32 v7, v13, v12
.LBB10_2:
	s_or_saveexec_b32 s0, s2
	v_lshl_or_b32 v0, s6, 8, v0
	s_xor_b32 exec_lo, exec_lo, s0
; %bb.3:
	v_mul_f32_e64 v7, 0x3f22f983, |v5|
	v_rndne_f32_e32 v8, v7
	v_fma_f32 v7, 0xbfc90fda, v8, |v5|
	v_fmac_f32_e32 v7, 0xb3a22168, v8
	v_fmac_f32_e32 v7, 0xa7c234c4, v8
	v_cvt_i32_f32_e32 v8, v8
; %bb.4:
	s_or_b32 exec_lo, exec_lo, s0
	v_lshlrev_b32_e32 v0, 2, v0
	v_mul_f32_e32 v15, v7, v7
	s_mov_b32 s0, 0xb94c1982
	s_mov_b32 s1, 0x37d75334
	v_and_b32_e32 v18, 1, v8
	v_and_b32_e32 v0, 0xffffff80, v0
	v_fmaak_f32 v16, s0, v15, 0x3c0881c4
	v_fmaak_f32 v17, s1, v15, 0xbab64f3b
	v_lshlrev_b32_e32 v8, 30, v8
	v_xor_b32_e32 v6, v6, v5
	v_or_b32_e32 v9, v3, v0
	v_fmaak_f32 v16, v15, v16, 0xbe2aaa9d
	v_fmaak_f32 v17, v15, v17, 0x3d2aabf7
	v_and_b32_e32 v8, 0x80000000, v8
	s_mov_b32 s1, exec_lo
	v_ashrrev_i32_e32 v10, 31, v9
	v_mul_f32_e32 v16, v15, v16
	v_fmaak_f32 v17, v15, v17, 0xbf000004
	v_lshlrev_b64 v[9:10], 2, v[9:10]
	v_fmac_f32_e32 v7, v7, v16
	v_fma_f32 v15, v15, v17, 1.0
	v_add_co_u32 v11, vcc_lo, s8, v9
	v_add_co_ci_u32_e32 v12, vcc_lo, s9, v10, vcc_lo
	v_cmp_eq_u32_e32 vcc_lo, 0, v18
	s_clause 0x1
	global_load_dword v13, v[11:12], off offset:256
	global_load_dword v14, v[11:12], off
	v_cndmask_b32_e32 v16, v15, v7, vcc_lo
	v_cndmask_b32_e64 v7, -v7, v15, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v5, 0x1f8
	v_xor3_b32 v6, v6, v16, v8
	v_xor_b32_e32 v7, v8, v7
	v_cndmask_b32_e32 v8, 0x7fc00000, v6, vcc_lo
	v_cndmask_b32_e32 v7, 0x7fc00000, v7, vcc_lo
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v5, v13, v8
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v15, v14, v8
	v_fma_f32 v14, v14, v7, -v5
	v_add_co_u32 v5, vcc_lo, s10, v9
	v_fmac_f32_e32 v15, v13, v7
	v_add_co_ci_u32_e32 v6, vcc_lo, s11, v10, vcc_lo
	global_store_dword v[11:12], v14, off
	global_store_dword v[11:12], v15, off offset:256
	s_clause 0x1
	global_load_dword v9, v[5:6], off offset:256
	global_load_dword v10, v[5:6], off
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v11, v9, v8
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v8, v10, v8
	v_fma_f32 v10, v10, v7, -v11
	v_fmac_f32_e32 v8, v9, v7
	global_store_dword v[5:6], v10, off
	global_store_dword v[5:6], v8, off offset:256
	global_load_dword v1, v[1:2], off offset:128
                                        ; implicit-def: $vgpr5
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v1, v1, v4
                                        ; implicit-def: $vgpr4
	v_and_b32_e32 v2, 0x7fffffff, v1
	v_cmpx_ngt_f32_e64 0x48000000, |v1|
	s_xor_b32 s2, exec_lo, s1
	s_cbranch_execz .LBB10_6
; %bb.5:
	s_mov_b32 s0, 0x7fffff
	v_mov_b32_e32 v6, 0
	v_and_or_b32 v13, v2, s0, 0x800000
	v_lshrrev_b32_e32 v11, 23, v2
	v_mad_u64_u32 v[4:5], null, 0xfe5163ab, v13, 0
	v_add_nc_u32_e32 v12, 0xffffff88, v11
	v_cmp_lt_u32_e32 vcc_lo, 63, v12
	v_mad_u64_u32 v[7:8], null, 0x3c439041, v13, v[5:6]
	v_cndmask_b32_e64 v14, 0, 0xffffffc0, vcc_lo
	v_mov_b32_e32 v5, v8
	v_add_nc_u32_e32 v14, v14, v12
	v_mad_u64_u32 v[8:9], null, 0xdb629599, v13, v[5:6]
	v_cmp_lt_u32_e64 s0, 31, v14
	v_cndmask_b32_e64 v15, 0, 0xffffffe0, s0
	v_mov_b32_e32 v5, v9
	v_cndmask_b32_e32 v4, v8, v4, vcc_lo
	v_mad_u64_u32 v[9:10], null, 0xf534ddc0, v13, v[5:6]
	v_mov_b32_e32 v5, v10
	v_cndmask_b32_e32 v7, v9, v7, vcc_lo
	v_mad_u64_u32 v[10:11], null, 0xfc2757d1, v13, v[5:6]
	v_cndmask_b32_e64 v4, v7, v4, s0
	v_mov_b32_e32 v5, v11
	v_mad_u64_u32 v[11:12], null, 0x4e441529, v13, v[5:6]
	v_mov_b32_e32 v5, v12
	v_add_nc_u32_e32 v12, v15, v14
	v_cndmask_b32_e32 v14, v11, v9, vcc_lo
	v_mad_u64_u32 v[5:6], null, 0xa2f9836e, v13, v[5:6]
	v_cmp_lt_u32_e64 s1, 31, v12
	v_cndmask_b32_e64 v13, 0, 0xffffffe0, s1
	v_cndmask_b32_e32 v5, v5, v10, vcc_lo
	v_cndmask_b32_e32 v6, v6, v11, vcc_lo
	v_cndmask_b32_e32 v10, v10, v8, vcc_lo
	v_add_nc_u32_e32 v11, v13, v12
	v_cndmask_b32_e64 v9, v5, v14, s0
	v_cndmask_b32_e64 v5, v6, v5, s0
	v_cndmask_b32_e64 v6, v14, v10, s0
	v_cndmask_b32_e64 v10, v10, v7, s0
	v_sub_nc_u32_e32 v12, 32, v11
	v_cmp_eq_u32_e32 vcc_lo, 0, v11
	v_cndmask_b32_e64 v5, v5, v9, s1
	v_cndmask_b32_e64 v9, v9, v6, s1
	v_cndmask_b32_e64 v6, v6, v10, s1
	v_cndmask_b32_e64 v4, v10, v4, s1
	v_alignbit_b32 v13, v5, v9, v12
	v_alignbit_b32 v8, v9, v6, v12
	v_alignbit_b32 v11, v6, v4, v12
	v_cndmask_b32_e32 v5, v13, v5, vcc_lo
	v_cndmask_b32_e32 v7, v8, v9, vcc_lo
	v_cndmask_b32_e32 v6, v11, v6, vcc_lo
	v_bfe_u32 v8, v5, 29, 1
	v_alignbit_b32 v9, v5, v7, 30
	v_alignbit_b32 v7, v7, v6, 30
	v_alignbit_b32 v4, v6, v4, 30
	v_sub_nc_u32_e32 v10, 0, v8
	v_xor_b32_e32 v9, v9, v10
	v_xor_b32_e32 v6, v7, v10
	v_xor_b32_e32 v4, v4, v10
	v_ffbh_u32_e32 v11, v9
	v_min_u32_e32 v11, 32, v11
	v_sub_nc_u32_e32 v7, 31, v11
	v_lshlrev_b32_e32 v13, 23, v11
	v_alignbit_b32 v9, v9, v6, v7
	v_alignbit_b32 v4, v6, v4, v7
	v_lshrrev_b32_e32 v7, 29, v5
	v_lshrrev_b32_e32 v5, 30, v5
	v_alignbit_b32 v6, v9, v4, 9
	v_lshlrev_b32_e32 v7, 31, v7
	v_lshrrev_b32_e32 v9, 9, v9
	v_add_nc_u32_e32 v5, v8, v5
	v_ffbh_u32_e32 v10, v6
	v_or_b32_e32 v12, 0.5, v7
	v_min_u32_e32 v10, 32, v10
	v_sub_nc_u32_e32 v12, v12, v13
	v_sub_nc_u32_e32 v14, 31, v10
	v_alignbit_b32 v4, v6, v4, v14
	v_or_b32_e32 v6, v9, v12
	v_add_lshl_u32 v9, v10, v11, 23
	v_lshrrev_b32_e32 v4, 9, v4
	v_mul_f32_e32 v10, 0x3fc90fda, v6
	v_sub_nc_u32_e32 v4, v4, v9
	v_fma_f32 v9, 0x3fc90fda, v6, -v10
	v_add_nc_u32_e32 v4, 0x33000000, v4
	v_fmac_f32_e32 v9, 0x33a22168, v6
	v_or_b32_e32 v4, v4, v7
	v_fmac_f32_e32 v9, 0x3fc90fda, v4
	v_add_f32_e32 v4, v10, v9
.LBB10_6:
	s_andn2_saveexec_b32 s0, s2
; %bb.7:
	v_mul_f32_e64 v4, 0x3f22f983, |v1|
	v_rndne_f32_e32 v5, v4
	v_fma_f32 v4, 0xbfc90fda, v5, |v1|
	v_fmac_f32_e32 v4, 0xb3a22168, v5
	v_fmac_f32_e32 v4, 0xa7c234c4, v5
	v_cvt_i32_f32_e32 v5, v5
; %bb.8:
	s_or_b32 exec_lo, exec_lo, s0
	v_ashrrev_i32_e32 v7, 31, v0
	v_add_co_u32 v6, vcc_lo, v3, v0
	v_mul_f32_e32 v10, v4, v4
	s_mov_b32 s0, 0xb94c1982
	v_add_co_ci_u32_e32 v7, vcc_lo, 0, v7, vcc_lo
	s_mov_b32 s1, 0x37d75334
	v_fmaak_f32 v11, s0, v10, 0x3c0881c4
	v_fmaak_f32 v12, s1, v10, 0xbab64f3b
	v_lshlrev_b64 v[6:7], 2, v[6:7]
	v_and_b32_e32 v13, 1, v5
	v_lshlrev_b32_e32 v5, 30, v5
	v_fmaak_f32 v11, v10, v11, 0xbe2aaa9d
	v_fmaak_f32 v12, v10, v12, 0x3d2aabf7
	v_xor_b32_e32 v2, v2, v1
	v_add_co_u32 v8, vcc_lo, s8, v6
	v_add_co_ci_u32_e32 v9, vcc_lo, s9, v7, vcc_lo
	v_mul_f32_e32 v11, v10, v11
	v_fmaak_f32 v12, v10, v12, 0xbf000004
	v_cmp_eq_u32_e32 vcc_lo, 0, v13
	s_clause 0x1
	global_load_dword v0, v[8:9], off offset:384
	global_load_dword v3, v[8:9], off offset:128
	v_and_b32_e32 v5, 0x80000000, v5
	v_fmac_f32_e32 v4, v4, v11
	v_fma_f32 v10, v10, v12, 1.0
	v_cndmask_b32_e32 v11, v10, v4, vcc_lo
	v_cndmask_b32_e64 v4, -v4, v10, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v1, 0x1f8
	v_xor3_b32 v2, v2, v11, v5
	v_xor_b32_e32 v4, v5, v4
	v_cndmask_b32_e32 v2, 0x7fc00000, v2, vcc_lo
	v_cndmask_b32_e32 v4, 0x7fc00000, v4, vcc_lo
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v1, v0, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v5, v3, v2
	v_fma_f32 v3, v3, v4, -v1
	v_fmac_f32_e32 v5, v0, v4
	v_add_co_u32 v0, vcc_lo, s10, v6
	v_add_co_ci_u32_e32 v1, vcc_lo, s11, v7, vcc_lo
	global_store_dword v[8:9], v3, off offset:128
	global_store_dword v[8:9], v5, off offset:384
	s_clause 0x1
	global_load_dword v3, v[0:1], off offset:384
	global_load_dword v5, v[0:1], off offset:128
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v6, v3, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v5, v2
	v_fma_f32 v5, v5, v4, -v6
	v_fmac_f32_e32 v2, v3, v4
	global_store_dword v[0:1], v5, off offset:128
	global_store_dword v[0:1], v2, off offset:384
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel r1_sincosf
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 40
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
		.amdhsa_next_free_vgpr 19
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
.Lfunc_end10:
	.size	r1_sincosf, .Lfunc_end10-r1_sincosf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 2232
; NumSgprs: 18
; NumVgprs: 19
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 19
; Occupancy: 16
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	r2_fast                 ; -- Begin function r2_fast
	.globl	r2_fast
	.p2align	8
	.type	r2_fast,@function
r2_fast:                                ; @r2_fast
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshlrev_b32_e32 v1, 2, v0
	v_and_b32_e32 v0, 31, v0
	s_and_b32 s0, s6, 0xffffff
	s_lshl_b32 s0, s0, 2
	v_lshl_or_b32 v1, s6, 10, v1
	v_lshlrev_b32_e32 v6, 2, v0
	v_and_b32_e32 v5, 0xffffff80, v1
	v_or_b32_e32 v0, v0, v5
	s_waitcnt lgkmcnt(0)
	global_load_dword v7, v6, s[14:15]
	v_ashrrev_i32_e32 v1, 31, v0
	v_lshlrev_b64 v[1:2], 2, v[0:1]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	v_add_co_u32 v1, vcc_lo, s10, v1
	s_clause 0x1
	global_load_dword v8, v[3:4], off offset:256
	global_load_dword v9, v[3:4], off
	s_load_dword s0, s[12:13], s0 offset:0x0
	v_add_co_ci_u32_e32 v2, vcc_lo, s11, v2, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v10, s0
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v7, v7, v10
	v_mul_f32_e32 v7, 0.15915494, v7
	v_sin_f32_e32 v11, v7
	v_cos_f32_e32 v7, v7
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v12, v8, v11
	v_mul_f32_e32 v8, v8, v7
	s_waitcnt vmcnt(0)
	v_fma_f32 v12, v9, v7, -v12
	v_fmac_f32_e32 v8, v9, v11
	global_store_dword v[3:4], v12, off
	global_store_dword v[3:4], v8, off offset:256
	s_clause 0x1
	global_load_dword v3, v[1:2], off offset:256
	global_load_dword v4, v[1:2], off
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v8, v11, v3
	v_mul_f32_e32 v3, v7, v3
	s_waitcnt vmcnt(0)
	v_fma_f32 v7, v7, v4, -v8
	v_fmac_f32_e32 v3, v11, v4
	global_store_dword v[1:2], v7, off
	global_store_dword v[1:2], v3, off offset:256
	global_load_dword v4, v6, s[14:15] offset:128
	v_ashrrev_i32_e32 v1, 31, v5
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_add_co_u32 v2, vcc_lo, s8, v0
	v_add_co_ci_u32_e32 v3, vcc_lo, s9, v1, vcc_lo
	v_add_co_u32 v0, vcc_lo, s10, v0
	s_clause 0x1
	global_load_dword v5, v[2:3], off offset:384
	global_load_dword v6, v[2:3], off offset:128
	v_add_co_ci_u32_e32 v1, vcc_lo, s11, v1, vcc_lo
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v4, v4, v10
	v_mul_f32_e32 v4, 0.15915494, v4
	v_sin_f32_e32 v7, v4
	v_cos_f32_e32 v4, v4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v8, v5, v7
	v_mul_f32_e32 v5, v5, v4
	s_waitcnt vmcnt(0)
	v_fma_f32 v8, v6, v4, -v8
	v_fmac_f32_e32 v5, v6, v7
	global_store_dword v[2:3], v8, off offset:128
	global_store_dword v[2:3], v5, off offset:384
	s_clause 0x1
	global_load_dword v2, v[0:1], off offset:384
	global_load_dword v3, v[0:1], off offset:128
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v5, v7, v2
	v_mul_f32_e32 v2, v4, v2
	s_waitcnt vmcnt(0)
	v_fma_f32 v4, v4, v3, -v5
	v_fmac_f32_e32 v2, v7, v3
	global_store_dword v[0:1], v4, off offset:128
	global_store_dword v[0:1], v2, off offset:384
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel r2_fast
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 40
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
		.amdhsa_next_free_vgpr 13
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
.Lfunc_end11:
	.size	r2_fast, .Lfunc_end11-r2_fast
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 492
; NumSgprs: 18
; NumVgprs: 13
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 13
; Occupancy: 16
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	r3_amdgcn               ; -- Begin function r3_amdgcn
	.globl	r3_amdgcn
	.p2align	8
	.type	r3_amdgcn,@function
r3_amdgcn:                              ; @r3_amdgcn
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshlrev_b32_e32 v1, 2, v0
	v_and_b32_e32 v0, 31, v0
	s_and_b32 s0, s6, 0xffffff
	s_lshl_b32 s0, s0, 2
	v_lshl_or_b32 v1, s6, 10, v1
	v_lshlrev_b32_e32 v6, 2, v0
	v_and_b32_e32 v5, 0xffffff80, v1
	v_or_b32_e32 v0, v0, v5
	s_waitcnt lgkmcnt(0)
	global_load_dword v7, v6, s[14:15]
	v_ashrrev_i32_e32 v1, 31, v0
	v_lshlrev_b64 v[1:2], 2, v[0:1]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	v_add_co_u32 v1, vcc_lo, s10, v1
	s_clause 0x1
	global_load_dword v8, v[3:4], off offset:256
	global_load_dword v9, v[3:4], off
	s_load_dword s0, s[12:13], s0 offset:0x0
	v_add_co_ci_u32_e32 v2, vcc_lo, s11, v2, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v10, s0
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v7, v7, v10
	v_mul_f32_e32 v7, 0.15915494, v7
	v_sin_f32_e32 v11, v7
	v_cos_f32_e32 v7, v7
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v12, v8, v11
	v_mul_f32_e32 v8, v8, v7
	s_waitcnt vmcnt(0)
	v_fma_f32 v12, v9, v7, -v12
	v_fmac_f32_e32 v8, v9, v11
	global_store_dword v[3:4], v12, off
	global_store_dword v[3:4], v8, off offset:256
	s_clause 0x1
	global_load_dword v3, v[1:2], off offset:256
	global_load_dword v4, v[1:2], off
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v8, v11, v3
	v_mul_f32_e32 v3, v7, v3
	s_waitcnt vmcnt(0)
	v_fma_f32 v7, v7, v4, -v8
	v_fmac_f32_e32 v3, v11, v4
	global_store_dword v[1:2], v7, off
	global_store_dword v[1:2], v3, off offset:256
	global_load_dword v4, v6, s[14:15] offset:128
	v_ashrrev_i32_e32 v1, 31, v5
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_add_co_u32 v2, vcc_lo, s8, v0
	v_add_co_ci_u32_e32 v3, vcc_lo, s9, v1, vcc_lo
	v_add_co_u32 v0, vcc_lo, s10, v0
	s_clause 0x1
	global_load_dword v5, v[2:3], off offset:384
	global_load_dword v6, v[2:3], off offset:128
	v_add_co_ci_u32_e32 v1, vcc_lo, s11, v1, vcc_lo
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v4, v4, v10
	v_mul_f32_e32 v4, 0.15915494, v4
	v_sin_f32_e32 v7, v4
	v_cos_f32_e32 v4, v4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v8, v5, v7
	v_mul_f32_e32 v5, v5, v4
	s_waitcnt vmcnt(0)
	v_fma_f32 v8, v6, v4, -v8
	v_fmac_f32_e32 v5, v6, v7
	global_store_dword v[2:3], v8, off offset:128
	global_store_dword v[2:3], v5, off offset:384
	s_clause 0x1
	global_load_dword v2, v[0:1], off offset:384
	global_load_dword v3, v[0:1], off offset:128
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v5, v7, v2
	v_mul_f32_e32 v2, v4, v2
	s_waitcnt vmcnt(0)
	v_fma_f32 v4, v4, v3, -v5
	v_fmac_f32_e32 v2, v7, v3
	global_store_dword v[0:1], v4, off offset:128
	global_store_dword v[0:1], v2, off offset:384
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel r3_amdgcn
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 40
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
		.amdhsa_next_free_vgpr 13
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
.Lfunc_end12:
	.size	r3_amdgcn, .Lfunc_end12-r3_amdgcn
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 492
; NumSgprs: 18
; NumVgprs: 13
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 13
; Occupancy: 16
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	r4_rev_fract            ; -- Begin function r4_rev_fract
	.globl	r4_rev_fract
	.p2align	8
	.type	r4_rev_fract,@function
r4_rev_fract:                           ; @r4_rev_fract
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_and_b32_e32 v1, 31, v0
	v_lshlrev_b32_e32 v0, 2, v0
	s_and_b32 s0, s6, 0xffffff
	s_lshl_b32 s0, s0, 2
	v_lshlrev_b32_e32 v5, 2, v1
	v_lshl_or_b32 v0, s6, 10, v0
	v_and_b32_e32 v7, 0xffffff80, v0
	v_or_b32_e32 v0, v1, v7
	s_waitcnt lgkmcnt(0)
	global_load_dword v6, v5, s[14:15]
	v_ashrrev_i32_e32 v1, 31, v0
	v_lshlrev_b64 v[1:2], 2, v[0:1]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	v_add_co_u32 v1, vcc_lo, s10, v1
	s_clause 0x1
	global_load_dword v8, v[3:4], off offset:256
	global_load_dword v9, v[3:4], off
	s_load_dword s0, s[12:13], s0 offset:0x0
	v_add_co_ci_u32_e32 v2, vcc_lo, s11, v2, vcc_lo
	s_waitcnt lgkmcnt(0)
	v_cvt_f32_i32_e32 v10, s0
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v6, 0.15915494, v6
	v_mul_f32_e32 v11, v6, v10
	v_floor_f32_e32 v11, v11
	v_fma_f32 v6, v6, v10, -v11
	v_sin_f32_e32 v11, v6
	v_cos_f32_e32 v6, v6
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v12, v8, v11
	v_mul_f32_e32 v8, v8, v6
	s_waitcnt vmcnt(0)
	v_fma_f32 v12, v9, v6, -v12
	v_fmac_f32_e32 v8, v9, v11
	global_store_dword v[3:4], v12, off
	global_store_dword v[3:4], v8, off offset:256
	s_clause 0x1
	global_load_dword v3, v[1:2], off offset:256
	global_load_dword v4, v[1:2], off
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v8, v11, v3
	v_mul_f32_e32 v3, v6, v3
	s_waitcnt vmcnt(0)
	v_fma_f32 v6, v4, v6, -v8
	v_fmac_f32_e32 v3, v4, v11
	global_store_dword v[1:2], v6, off
	global_store_dword v[1:2], v3, off offset:256
	global_load_dword v4, v5, s[14:15] offset:128
	v_ashrrev_i32_e32 v1, 31, v7
	v_lshlrev_b64 v[0:1], 2, v[0:1]
	v_add_co_u32 v2, vcc_lo, s8, v0
	v_add_co_ci_u32_e32 v3, vcc_lo, s9, v1, vcc_lo
	v_add_co_u32 v0, vcc_lo, s10, v0
	s_clause 0x1
	global_load_dword v5, v[2:3], off offset:384
	global_load_dword v6, v[2:3], off offset:128
	v_add_co_ci_u32_e32 v1, vcc_lo, s11, v1, vcc_lo
	s_waitcnt vmcnt(2)
	v_mul_f32_e32 v4, 0.15915494, v4
	v_mul_f32_e32 v7, v4, v10
	v_floor_f32_e32 v7, v7
	v_fma_f32 v4, v4, v10, -v7
	v_sin_f32_e32 v7, v4
	v_cos_f32_e32 v4, v4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v8, v5, v7
	v_mul_f32_e32 v5, v5, v4
	s_waitcnt vmcnt(0)
	v_fma_f32 v8, v6, v4, -v8
	v_fmac_f32_e32 v5, v6, v7
	global_store_dword v[2:3], v8, off offset:128
	global_store_dword v[2:3], v5, off offset:384
	s_clause 0x1
	global_load_dword v2, v[0:1], off offset:384
	global_load_dword v3, v[0:1], off offset:128
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v5, v7, v2
	v_mul_f32_e32 v2, v4, v2
	s_waitcnt vmcnt(0)
	v_fma_f32 v4, v3, v4, -v5
	v_fmac_f32_e32 v2, v3, v7
	global_store_dword v[0:1], v4, off offset:128
	global_store_dword v[0:1], v2, off offset:384
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel r4_rev_fract
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 40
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
		.amdhsa_next_free_vgpr 13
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
.Lfunc_end13:
	.size	r4_rev_fract, .Lfunc_end13-r4_rev_fract
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 524
; NumSgprs: 18
; NumVgprs: 13
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 13
; Occupancy: 16
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	n0_rsqrtf               ; -- Begin function n0_rsqrtf
	.globl	n0_rsqrtf
	.p2align	8
	.type	n0_rsqrtf,@function
n0_rsqrtf:                              ; @n0_rsqrtf
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshl_or_b32 v1, s6, 8, v0
	v_lshlrev_b32_e32 v0, 4, v0
	s_load_dword s0, s[4:5], 0x20
	v_lshrrev_b32_e32 v2, 3, v1
	v_lshlrev_b32_e32 v1, 2, v1
	v_and_b32_e32 v6, 0x1f0, v0
	v_and_b32_e32 v2, 0x1ffffffc, v2
	s_waitcnt lgkmcnt(0)
	global_load_dword v5, v2, s[10:11]
	v_mov_b32_e32 v2, 0
	v_lshlrev_b64 v[1:2], 2, v[1:2]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	global_load_dword v0, v[3:4], off
	global_load_dword v7, v6, s[12:13]
	s_waitcnt vmcnt(2)
	v_fma_f32 v5, 0x3c000000, v5, s0
	v_cmp_gt_f32_e32 vcc_lo, 0x800000, v5
	v_cndmask_b32_e64 v9, 1.0, 0x4b800000, vcc_lo
	v_cndmask_b32_e64 v8, 1.0, 0x45800000, vcc_lo
	v_mul_f32_e32 v5, v5, v9
	v_rsq_f32_e32 v5, v5
	v_mul_f32_e32 v5, v8, v5
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v0, v5, v0
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v7, v0, v7
	v_add_co_u32 v0, vcc_lo, s14, v1
	v_add_co_ci_u32_e32 v1, vcc_lo, s15, v2, vcc_lo
	global_store_dword v[0:1], v7, off
	global_load_dword v2, v[3:4], off offset:4
	global_load_dword v7, v6, s[12:13] offset:4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:4
	global_load_dword v2, v[3:4], off offset:8
	global_load_dword v7, v6, s[12:13] offset:8
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:8
	global_load_dword v2, v[3:4], off offset:12
	global_load_dword v3, v6, s[12:13] offset:12
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off offset:12
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel n0_rsqrtf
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
		.amdhsa_next_free_vgpr 10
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
.Lfunc_end14:
	.size	n0_rsqrtf, .Lfunc_end14-n0_rsqrtf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 332
; NumSgprs: 18
; NumVgprs: 10
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 10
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
	.protected	n1_one_over_sqrtf       ; -- Begin function n1_one_over_sqrtf
	.globl	n1_one_over_sqrtf
	.p2align	8
	.type	n1_one_over_sqrtf,@function
n1_one_over_sqrtf:                      ; @n1_one_over_sqrtf
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshl_or_b32 v1, s6, 8, v0
	v_lshlrev_b32_e32 v0, 4, v0
	s_load_dword s0, s[4:5], 0x20
	v_lshrrev_b32_e32 v2, 3, v1
	v_lshlrev_b32_e32 v1, 2, v1
	v_and_b32_e32 v6, 0x1f0, v0
	v_and_b32_e32 v2, 0x1ffffffc, v2
	s_waitcnt lgkmcnt(0)
	global_load_dword v5, v2, s[10:11]
	v_mov_b32_e32 v2, 0
	v_lshlrev_b64 v[1:2], 2, v[1:2]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	global_load_dword v0, v[3:4], off
	global_load_dword v7, v6, s[12:13]
	s_waitcnt vmcnt(2)
	v_fma_f32 v5, 0x3c000000, v5, s0
	v_cmp_gt_f32_e32 vcc_lo, 0xf800000, v5
	v_cndmask_b32_e64 v8, 1.0, 0x4f800000, vcc_lo
	v_mul_f32_e32 v5, v5, v8
	v_sqrt_f32_e32 v8, v5
	v_add_nc_u32_e32 v9, -1, v8
	v_add_nc_u32_e32 v10, 1, v8
	v_fma_f32 v11, -v9, v8, v5
	v_fma_f32 v12, -v10, v8, v5
	v_cmp_ge_f32_e64 s0, 0, v11
	v_cndmask_b32_e64 v8, v8, v9, s0
	v_cndmask_b32_e64 v9, 1.0, 0x37800000, vcc_lo
	v_cmp_lt_f32_e32 vcc_lo, 0, v12
	v_cndmask_b32_e32 v8, v8, v10, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v5, 0x260
	v_mul_f32_e32 v8, v9, v8
	v_cndmask_b32_e32 v5, v8, v5, vcc_lo
	v_div_scale_f32 v8, null, v5, v5, 1.0
	v_div_scale_f32 v11, vcc_lo, 1.0, v5, 1.0
	v_rcp_f32_e32 v9, v8
	v_fma_f32 v10, -v8, v9, 1.0
	v_fmac_f32_e32 v9, v10, v9
	v_mul_f32_e32 v10, v11, v9
	v_fma_f32 v12, -v8, v10, v11
	v_fmac_f32_e32 v10, v12, v9
	v_fma_f32 v8, -v8, v10, v11
	v_div_fmas_f32 v8, v8, v9, v10
	v_div_fixup_f32 v5, v8, v5, 1.0
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v0, v5, v0
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v7, v0, v7
	v_add_co_u32 v0, vcc_lo, s14, v1
	v_add_co_ci_u32_e32 v1, vcc_lo, s15, v2, vcc_lo
	global_store_dword v[0:1], v7, off
	global_load_dword v2, v[3:4], off offset:4
	global_load_dword v7, v6, s[12:13] offset:4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:4
	global_load_dword v2, v[3:4], off offset:8
	global_load_dword v7, v6, s[12:13] offset:8
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:8
	global_load_dword v2, v[3:4], off offset:12
	global_load_dword v3, v6, s[12:13] offset:12
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off offset:12
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel n1_one_over_sqrtf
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
		.amdhsa_next_free_vgpr 13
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
.Lfunc_end15:
	.size	n1_one_over_sqrtf, .Lfunc_end15-n1_one_over_sqrtf
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 512
; NumSgprs: 18
; NumVgprs: 13
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 13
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
	.protected	n2_amdgcn_rsq           ; -- Begin function n2_amdgcn_rsq
	.globl	n2_amdgcn_rsq
	.p2align	8
	.type	n2_amdgcn_rsq,@function
n2_amdgcn_rsq:                          ; @n2_amdgcn_rsq
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshl_or_b32 v1, s6, 8, v0
	v_lshlrev_b32_e32 v0, 4, v0
	s_load_dword s0, s[4:5], 0x20
	v_lshrrev_b32_e32 v2, 3, v1
	v_lshlrev_b32_e32 v1, 2, v1
	v_and_b32_e32 v6, 0x1f0, v0
	v_and_b32_e32 v3, 0x1ffffffc, v2
	v_mov_b32_e32 v2, 0
	v_lshlrev_b64 v[1:2], 2, v[1:2]
	s_waitcnt lgkmcnt(0)
	global_load_dword v5, v3, s[10:11]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	global_load_dword v0, v[3:4], off
	global_load_dword v7, v6, s[12:13]
	s_waitcnt vmcnt(2)
	v_fma_f32 v5, 0x3c000000, v5, s0
	v_rsq_f32_e32 v5, v5
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v0, v5, v0
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v7, v0, v7
	v_add_co_u32 v0, vcc_lo, s14, v1
	v_add_co_ci_u32_e32 v1, vcc_lo, s15, v2, vcc_lo
	global_store_dword v[0:1], v7, off
	global_load_dword v2, v[3:4], off offset:4
	global_load_dword v7, v6, s[12:13] offset:4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:4
	global_load_dword v2, v[3:4], off offset:8
	global_load_dword v7, v6, s[12:13] offset:8
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:8
	global_load_dword v2, v[3:4], off offset:12
	global_load_dword v3, v6, s[12:13] offset:12
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off offset:12
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel n2_amdgcn_rsq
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
.Lfunc_end16:
	.size	n2_amdgcn_rsq, .Lfunc_end16-n2_amdgcn_rsq
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 292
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
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	n3_frsqrt_rn            ; -- Begin function n3_frsqrt_rn
	.globl	n3_frsqrt_rn
	.p2align	8
	.type	n3_frsqrt_rn,@function
n3_frsqrt_rn:                           ; @n3_frsqrt_rn
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshl_or_b32 v1, s6, 8, v0
	v_lshlrev_b32_e32 v0, 4, v0
	s_load_dword s0, s[4:5], 0x20
	v_lshrrev_b32_e32 v2, 3, v1
	v_lshlrev_b32_e32 v1, 2, v1
	v_and_b32_e32 v6, 0x1f0, v0
	v_and_b32_e32 v3, 0x1ffffffc, v2
	v_mov_b32_e32 v2, 0
	v_lshlrev_b64 v[1:2], 2, v[1:2]
	s_waitcnt lgkmcnt(0)
	global_load_dword v5, v3, s[10:11]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	global_load_dword v0, v[3:4], off
	global_load_dword v7, v6, s[12:13]
	s_waitcnt vmcnt(2)
	v_fma_f32 v5, 0x3c000000, v5, s0
	v_rsq_f32_e32 v5, v5
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v0, v5, v0
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v7, v0, v7
	v_add_co_u32 v0, vcc_lo, s14, v1
	v_add_co_ci_u32_e32 v1, vcc_lo, s15, v2, vcc_lo
	global_store_dword v[0:1], v7, off
	global_load_dword v2, v[3:4], off offset:4
	global_load_dword v7, v6, s[12:13] offset:4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:4
	global_load_dword v2, v[3:4], off offset:8
	global_load_dword v7, v6, s[12:13] offset:8
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:8
	global_load_dword v2, v[3:4], off offset:12
	global_load_dword v3, v6, s[12:13] offset:12
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off offset:12
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel n3_frsqrt_rn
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
.Lfunc_end17:
	.size	n3_frsqrt_rn, .Lfunc_end17-n3_frsqrt_rn
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 292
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
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.text
	.protected	n4_sqrtf_only           ; -- Begin function n4_sqrtf_only
	.globl	n4_sqrtf_only
	.p2align	8
	.type	n4_sqrtf_only,@function
n4_sqrtf_only:                          ; @n4_sqrtf_only
; %bb.0:
	s_load_dwordx8 s[8:15], s[4:5], 0x0
	v_lshl_or_b32 v1, s6, 8, v0
	v_lshlrev_b32_e32 v0, 4, v0
	s_load_dword s0, s[4:5], 0x20
	v_lshrrev_b32_e32 v2, 3, v1
	v_lshlrev_b32_e32 v1, 2, v1
	v_and_b32_e32 v6, 0x1f0, v0
	v_and_b32_e32 v2, 0x1ffffffc, v2
	s_waitcnt lgkmcnt(0)
	global_load_dword v5, v2, s[10:11]
	v_mov_b32_e32 v2, 0
	v_lshlrev_b64 v[1:2], 2, v[1:2]
	v_add_co_u32 v3, vcc_lo, s8, v1
	v_add_co_ci_u32_e32 v4, vcc_lo, s9, v2, vcc_lo
	global_load_dword v0, v[3:4], off
	global_load_dword v7, v6, s[12:13]
	s_waitcnt vmcnt(2)
	v_fma_f32 v5, 0x3c000000, v5, s0
	v_cmp_gt_f32_e32 vcc_lo, 0xf800000, v5
	v_cndmask_b32_e64 v8, 1.0, 0x4f800000, vcc_lo
	v_mul_f32_e32 v5, v5, v8
	v_sqrt_f32_e32 v8, v5
	v_add_nc_u32_e32 v9, -1, v8
	v_add_nc_u32_e32 v10, 1, v8
	v_fma_f32 v11, -v9, v8, v5
	v_fma_f32 v12, -v10, v8, v5
	v_cmp_ge_f32_e64 s0, 0, v11
	v_cndmask_b32_e64 v8, v8, v9, s0
	v_cndmask_b32_e64 v9, 1.0, 0x37800000, vcc_lo
	v_cmp_lt_f32_e32 vcc_lo, 0, v12
	v_cndmask_b32_e32 v8, v8, v10, vcc_lo
	v_cmp_class_f32_e64 vcc_lo, v5, 0x260
	v_mul_f32_e32 v8, v9, v8
	v_cndmask_b32_e32 v5, v8, v5, vcc_lo
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v0, v5, v0
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v7, v0, v7
	v_add_co_u32 v0, vcc_lo, s14, v1
	v_add_co_ci_u32_e32 v1, vcc_lo, s15, v2, vcc_lo
	global_store_dword v[0:1], v7, off
	global_load_dword v2, v[3:4], off offset:4
	global_load_dword v7, v6, s[12:13] offset:4
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:4
	global_load_dword v2, v[3:4], off offset:8
	global_load_dword v7, v6, s[12:13] offset:8
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v7
	global_store_dword v[0:1], v2, off offset:8
	global_load_dword v2, v[3:4], off offset:12
	global_load_dword v3, v6, s[12:13] offset:12
	s_waitcnt vmcnt(1)
	v_mul_f32_e32 v2, v5, v2
	s_waitcnt vmcnt(0)
	v_mul_f32_e32 v2, v2, v3
	global_store_dword v[0:1], v2, off offset:12
	s_endpgm
	.section	.rodata,#alloc
	.p2align	6, 0x0
	.amdhsa_kernel n4_sqrtf_only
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
		.amdhsa_next_free_vgpr 13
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
.Lfunc_end18:
	.size	n4_sqrtf_only, .Lfunc_end18-n4_sqrtf_only
                                        ; -- End function
	.section	.AMDGPU.csdata
; Kernel info:
; codeLenInByte = 412
; NumSgprs: 18
; NumVgprs: 13
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 2
; VGPRBlocks: 1
; NumSGPRsForWavesPerEU: 18
; NumVGPRsForWavesPerEU: 13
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
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           a0_sincosf
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         a0_sincosf.kd
    .vgpr_count:     15
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           a1_sinf_cosf
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         a1_sinf_cosf.kd
    .vgpr_count:     17
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           a2_fast
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         a2_fast.kd
    .vgpr_count:     5
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           a3_fsincos
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         a3_fsincos.kd
    .vgpr_count:     4
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           a4_amdgcn
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         a4_amdgcn.kd
    .vgpr_count:     4
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           a5_sincospif
    .private_segment_fixed_size: 0
    .sgpr_count:     9
    .sgpr_spill_count: 0
    .symbol:         a5_sincospif.kd
    .vgpr_count:     10
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .offset:         8
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 12
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           f0_powf
    .private_segment_fixed_size: 0
    .sgpr_count:     8
    .sgpr_spill_count: 0
    .symbol:         f0_powf.kd
    .vgpr_count:     14
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .offset:         8
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 12
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           f1_exp2f
    .private_segment_fixed_size: 0
    .sgpr_count:     8
    .sgpr_spill_count: 0
    .symbol:         f1_exp2f.kd
    .vgpr_count:     8
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .offset:         8
        .size:           4
        .value_kind:     by_value
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 12
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           f2_amdgcn_exp2
    .private_segment_fixed_size: 0
    .sgpr_count:     8
    .sgpr_spill_count: 0
    .symbol:         f2_amdgcn_exp2.kd
    .vgpr_count:     8
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         32
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 40
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           r0_cache
    .private_segment_fixed_size: 0
    .sgpr_count:     10
    .sgpr_spill_count: 0
    .symbol:         r0_cache.kd
    .vgpr_count:     15
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         32
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 40
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           r1_sincosf
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         r1_sincosf.kd
    .vgpr_count:     19
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         32
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 40
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           r2_fast
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         r2_fast.kd
    .vgpr_count:     13
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         32
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 40
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           r3_amdgcn
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         r3_amdgcn.kd
    .vgpr_count:     13
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         24
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         32
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 40
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 256
    .name:           r4_rev_fract
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         r4_rev_fract.kd
    .vgpr_count:     13
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           n0_rsqrtf
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         n0_rsqrtf.kd
    .vgpr_count:     10
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           n1_one_over_sqrtf
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         n1_one_over_sqrtf.kd
    .vgpr_count:     13
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           n2_amdgcn_rsq
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         n2_amdgcn_rsq.kd
    .vgpr_count:     8
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           n3_frsqrt_rn
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         n3_frsqrt_rn.kd
    .vgpr_count:     8
    .vgpr_spill_count: 0
    .wavefront_size: 32
  - .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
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
    .max_flat_workgroup_size: 256
    .name:           n4_sqrtf_only
    .private_segment_fixed_size: 0
    .sgpr_count:     18
    .sgpr_spill_count: 0
    .symbol:         n4_sqrtf_only.kd
    .vgpr_count:     13
    .vgpr_spill_count: 0
    .wavefront_size: 32
amdhsa.target:   amdgcn-amd-amdhsa--gfx1030
amdhsa.version:
  - 1
  - 1
...

	.end_amdgpu_metadata
