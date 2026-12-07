	.amdgcn_target "amdgcn-amd-amdhsa--gfx1030"
	.amdhsa_code_object_version 6
	.section        .text._Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB0_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	s_mov_b32 s8, 0xc1000000
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 14
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB0_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x1
	global_load_dwordx4 v[7:10], v[3:4], off offset:-12
	global_load_ushort v19, v[3:4], off offset:-14
	s_clause 0x2
	global_load_dwordx4 v[11:14], v[1:2], off offset:-32
	global_load_dwordx4 v[15:18], v[1:2], off offset:-16
	global_load_dword v20, v[1:2], off
	v_mov_b32_e32 v21, 0
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_and_b32_e32 v22, 0xf0f0f0f, v7
	v_lshrrev_b32_e32 v7, 4, v7
	s_waitcnt vmcnt(2)
	v_dot4c_i32_i8 v21, v22, v12
	v_and_b32_e32 v7, 0xf0f0f0f, v7
	v_and_b32_e32 v12, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	s_waitcnt vmcnt(1)
	v_dot4c_i32_i8 v21, v7, v16
	v_and_b32_e32 v7, 0xf0f0f0f, v8
	v_and_b32_e32 v8, 0xf0f0f0f, v9
	v_lshrrev_b32_e32 v9, 4, v9
	v_dot4c_i32_i8 v21, v12, v13
	v_dot4c_i32_i8 v21, v7, v17
	v_and_b32_e32 v7, 0xf0f0f0f, v9
	v_lshrrev_b32_e32 v9, 4, v10
	v_dot4c_i32_i8 v21, v8, v14
	v_and_b32_e32 v8, 0xf0f0f0f, v10
	v_dot4c_i32_i8 v21, v7, v18
	v_and_b32_e32 v7, 0xf0f0f0f, v9
	v_dot4c_i32_i8 v21, v8, v15
	s_waitcnt vmcnt(0)
	v_dot4c_i32_i8 v21, v7, v20
	v_fma_mix_f32 v7, v11, s8, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_cvt_f32_i32_e32 v8, v21
	v_fma_mix_f32 v7, v8, v11, v7 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB0_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB0_4:                                ; %Flow113
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB0_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB0_6:                                ; %if.end
	s_endpgm
.Lfunc_end0:
	.size   _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end0-_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 23
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 23
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 600
; TotalNumSgprs: 15
; NumVgprs: 23
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 23
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section        .text._Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB1_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	s_mov_b32 s8, 0xc1000000
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 2
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB1_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x1
	global_load_dwordx4 v[7:10], v[1:2], off offset:-32
	global_load_dwordx4 v[11:14], v[1:2], off offset:-16
	s_clause 0x1
	global_load_dwordx4 v[15:18], v[3:4], off
	global_load_ushort v19, v[3:4], off offset:-2
	global_load_dword v20, v[1:2], off
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_lshrrev_b32_e32 v21, 4, v8
	s_waitcnt vmcnt(3)
	v_lshlrev_b32_e32 v22, 4, v12
	v_lshrrev_b32_e32 v23, 4, v9
	v_lshlrev_b32_e32 v24, 4, v13
	v_lshrrev_b32_e32 v25, 4, v10
	v_bfi_b32 v12, 0xf0f0f0f0, v12, v21
	v_bfi_b32 v8, 0xf0f0f0f0, v22, v8
	v_bfi_b32 v13, 0xf0f0f0f0, v13, v23
	v_lshlrev_b32_e32 v26, 4, v14
	s_waitcnt vmcnt(2)
	v_dot8_u32_u4 v27, v15, 0x11111111, 0
	v_xor_b32_e32 v12, 0x88888888, v12
	v_lshrrev_b32_e32 v28, 4, v11
	v_bfi_b32 v9, 0xf0f0f0f0, v24, v9
	v_bfi_b32 v14, 0xf0f0f0f0, v14, v25
	v_xor_b32_e32 v13, 0x88888888, v13
	v_dot8_u32_u4 v8, v15, v8, 0
	v_dot8_u32_u4 v12, v15, v12, 0
	s_waitcnt vmcnt(0)
	v_lshlrev_b32_e32 v29, 4, v20
	v_bfi_b32 v10, 0xf0f0f0f0, v26, v10
	v_dot8_u32_u4 v21, v16, 0x11111111, v27
	v_bfi_b32 v20, 0xf0f0f0f0, v20, v28
	v_xor_b32_e32 v14, 0x88888888, v14
	v_dot8_u32_u4 v8, v16, v9, v8
	v_dot8_u32_u4 v9, v16, v13, v12
	v_bfi_b32 v11, 0xf0f0f0f0, v29, v11
	v_dot8_u32_u4 v12, v17, 0x11111111, v21
	v_xor_b32_e32 v13, 0x88888888, v20
	v_dot8_u32_u4 v8, v17, v10, v8
	v_dot8_u32_u4 v9, v17, v14, v9
	v_dot8_u32_u4 v10, v18, 0x11111111, v12
	v_dot8_u32_u4 v8, v18, v11, v8
	v_dot8_u32_u4 v9, v18, v13, v9
	v_lshlrev_b32_e32 v10, 7, v10
	v_lshl_add_u32 v8, v9, 4, v8
	v_fma_mix_f32 v9, v7, s8, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_sub_nc_u32_e32 v8, v8, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v7, v8, v7, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB1_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB1_4:                                ; %Flow116
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB1_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB1_6:                                ; %if.end
	s_endpgm
.Lfunc_end1:
	.size   _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end1-_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 30
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 30
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 772
; TotalNumSgprs: 15
; NumVgprs: 30
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 30
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section        .text._Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_clause 0x1
	s_load_dword s8, s[4:5], 0x20
	s_load_dwordx4 s[0:3], s[4:5], 0x10
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s9, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s8, v0
	s_cbranch_execz .LBB2_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx2 s[4:5], s[4:5], 0x0
	s_ashr_i32 s10, s8, 31
	s_mul_hi_u32 s11, s8, s6
	s_mul_i32 s10, s10, s6
	s_mul_i32 s12, s8, s6
	v_mad_u64_u32 v[1:2], null, v0, 36, s[0:1]
	s_add_i32 s0, s11, s10
	s_mul_hi_u32 s1, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s1, s1, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_waitcnt lgkmcnt(0)
	s_add_u32 s0, s4, s12
	s_addc_u32 s1, s5, s1
	s_mov_b32 s4, 0xc1000000
	v_mad_u64_u32 v[3:4], null, v0, 18, s[0:1]
	s_mov_b32 s1, s7
	v_add_co_u32 v3, vcc_lo, v3, 2
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB2_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[3:4], off
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[1:2], off offset:-32
	global_load_dwordx4 v[15:18], v[1:2], off offset:-16
	global_load_ushort v19, v[3:4], off offset:-2
	global_load_dword v20, v[1:2], off
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s8, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s1, s0, s1
	s_waitcnt vmcnt(3)
	v_dot8_u32_u4 v12, v7, v12, 0
	s_waitcnt vmcnt(2)
	v_dot8_u32_u4 v16, v7, v16, 0
	v_dot8_u32_u4 v7, v7, 0x11111111, 0
	v_dot8_u32_u4 v12, v8, v13, v12
	v_dot8_u32_u4 v13, v8, v17, v16
	v_dot8_u32_u4 v7, v8, 0x11111111, v7
	v_dot8_u32_u4 v8, v9, v14, v12
	v_dot8_u32_u4 v12, v9, v18, v13
	v_dot8_u32_u4 v7, v9, 0x11111111, v7
	v_dot8_u32_u4 v8, v10, v15, v8
	s_waitcnt vmcnt(0)
	v_dot8_u32_u4 v9, v10, v20, v12
	v_dot8_u32_u4 v7, v10, 0x11111111, v7
	v_lshl_add_u32 v8, v8, 4, v9
	v_lshlrev_b32_e32 v7, 7, v7
	v_sub_nc_u32_e32 v7, v8, v7
	v_fma_mix_f32 v8, v11, s4, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_cvt_f32_i32_e32 v7, v7
	v_fma_mix_f32 v7, v7, v11, v8 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s1
	s_cbranch_execnz .LBB2_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s1
.LBB2_4:                                ; %Flow109
	s_or_b32 exec_lo, exec_lo, s9
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB2_6
; %bb.5:                                ; %if.then
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[0:1], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s3, s1
	global_store_dword v1, v0, s[0:1]
.LBB2_6:                                ; %if.end
	s_endpgm
.Lfunc_end2:
	.size   _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end2-_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 21
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 21
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 608
; TotalNumSgprs: 15
; NumVgprs: 21
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 15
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
	.section        .text._Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB3_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 14
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB3_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	global_load_dwordx4 v[7:10], v[3:4], off offset:-12
	s_clause 0x1
	global_load_dwordx4 v[11:14], v[1:2], off offset:-32
	global_load_dwordx4 v[15:18], v[1:2], off offset:-16
	global_load_ushort v19, v[3:4], off offset:-14
	global_load_dword v20, v[1:2], off
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_xor_b32_e32 v7, 0x88888888, v7
	s_waitcnt vmcnt(3)
	v_lshrrev_b32_e32 v21, 4, v12
	s_waitcnt vmcnt(2)
	v_lshlrev_b32_e32 v22, 4, v16
	v_lshlrev_b32_e32 v24, 4, v17
	v_lshrrev_b32_e32 v23, 4, v13
	v_lshlrev_b32_e32 v26, 4, v18
	v_xor_b32_e32 v8, 0x88888888, v8
	v_bfi_b32 v12, 0xf0f0f0f0, v22, v12
	v_bfi_b32 v13, 0xf0f0f0f0, v24, v13
	v_lshrrev_b32_e32 v25, 4, v14
	s_waitcnt vmcnt(0)
	v_lshlrev_b32_e32 v28, 4, v20
	v_bfi_b32 v16, 0xf0f0f0f, v21, v16
	v_xor_b32_e32 v12, 0x88888888, v12
	v_dot8_i32_i4 v21, v7, 0x11111111, 0
	v_bfi_b32 v14, 0xf0f0f0f0, v26, v14
	v_xor_b32_e32 v13, 0x88888888, v13
	v_xor_b32_e32 v9, 0x88888888, v9
	v_dot8_i32_i4 v12, v7, v12, 0
	v_lshrrev_b32_e32 v27, 4, v15
	v_bfi_b32 v17, 0xf0f0f0f, v23, v17
	v_bfi_b32 v15, 0xf0f0f0f0, v28, v15
	v_dot8_i32_i4 v7, v7, v16, 0
	v_dot8_i32_i4 v16, v8, 0x11111111, v21
	v_xor_b32_e32 v14, 0x88888888, v14
	v_dot8_i32_i4 v12, v8, v13, v12
	v_xor_b32_e32 v10, 0x88888888, v10
	v_bfi_b32 v18, 0xf0f0f0f, v25, v18
	v_xor_b32_e32 v13, 0x88888888, v15
	v_dot8_i32_i4 v7, v8, v17, v7
	v_dot8_i32_i4 v8, v9, 0x11111111, v16
	v_dot8_i32_i4 v12, v9, v14, v12
	v_bfi_b32 v14, 0xf0f0f0f, v27, v20
	v_dot8_i32_i4 v7, v9, v18, v7
	v_dot8_i32_i4 v8, v10, 0x11111111, v8
	v_dot8_i32_i4 v9, v10, v13, v12
	v_dot8_i32_i4 v7, v10, v14, v7
	v_lshl_add_u32 v8, v8, 3, v9
	v_lshl_add_u32 v7, v7, 4, v8
	v_fma_mix_f32 v8, v19, v11, neg(0) op_sel_hi:[1,1,0]
	v_cvt_f32_i32_e32 v7, v7
	v_fmac_f32_e32 v5, v8, v7
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB3_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB3_4:                                ; %Flow121
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB3_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB3_6:                                ; %if.end
	s_endpgm
.Lfunc_end3:
	.size   _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end3-_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 29
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 29
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 780
; TotalNumSgprs: 15
; NumVgprs: 29
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 15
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
	.section        .text._Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB4_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 14
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB4_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x2
	global_load_dword v19, v[1:2], off
	global_load_dwordx4 v[7:10], v[1:2], off offset:-32
	global_load_dwordx4 v[11:14], v[1:2], off offset:-16
	s_clause 0x1
	global_load_dwordx4 v[15:18], v[3:4], off offset:-12
	global_load_ushort v20, v[3:4], off offset:-14
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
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
	v_fma_mix_f32 v7, v20, v7, neg(0) op_sel_hi:[1,1,0]
	v_dot8_i32_i4 v8, v18, v11, v8
	v_dot8_i32_i4 v9, v18, v12, v9
	v_lshl_add_u32 v8, v8, 4, v9
	v_cvt_f32_i32_e32 v8, v8
	v_fmac_f32_e32 v5, v7, v8
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB4_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB4_4:                                ; %Flow115
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB4_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB4_6:                                ; %if.end
	s_endpgm
.Lfunc_end4:
	.size   _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end4-_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 33
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 33
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 988
; TotalNumSgprs: 15
; NumVgprs: 33
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 4
; NumSGPRsForWavesPerEU: 15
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
	.section        .text._Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB5_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	s_mov_b32 s8, 0xc1000000
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 14
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB5_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x1
	global_load_dwordx4 v[7:10], v[3:4], off offset:-12
	global_load_ushort v19, v[3:4], off offset:-14
	s_clause 0x2
	global_load_dwordx4 v[11:14], v[1:2], off offset:-32
	global_load_dwordx4 v[15:18], v[1:2], off offset:-16
	global_load_dword v20, v[1:2], off
	v_mov_b32_e32 v21, 0
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_and_b32_e32 v22, 0xf0f0f0f, v7
	v_lshrrev_b32_e32 v7, 4, v7
	s_waitcnt vmcnt(2)
	v_dot4c_i32_i8 v21, v22, v12
	v_and_b32_e32 v7, 0xf0f0f0f, v7
	v_and_b32_e32 v12, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	s_waitcnt vmcnt(1)
	v_dot4c_i32_i8 v21, v7, v16
	v_and_b32_e32 v7, 0xf0f0f0f, v8
	v_and_b32_e32 v8, 0xf0f0f0f, v9
	v_lshrrev_b32_e32 v9, 4, v9
	v_dot4c_i32_i8 v21, v12, v13
	v_dot4c_i32_i8 v21, v7, v17
	v_and_b32_e32 v7, 0xf0f0f0f, v9
	v_lshrrev_b32_e32 v9, 4, v10
	v_dot4c_i32_i8 v21, v8, v14
	v_and_b32_e32 v8, 0xf0f0f0f, v10
	v_dot4c_i32_i8 v21, v7, v18
	v_and_b32_e32 v7, 0xf0f0f0f, v9
	v_dot4c_i32_i8 v21, v8, v15
	s_waitcnt vmcnt(0)
	v_dot4c_i32_i8 v21, v7, v20
	v_fma_mix_f32 v7, v11, s8, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_cvt_f32_i32_e32 v8, v21
	v_fma_mix_f32 v7, v8, v11, v7 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB5_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB5_4:                                ; %Flow114
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB5_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB5_6:                                ; %if.end
	s_endpgm
.Lfunc_end5:
	.size   _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end5-_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 23
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 23
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 600
; TotalNumSgprs: 15
; NumVgprs: 23
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 23
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section        .text._Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB6_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	s_mov_b32 s8, 0xc1000000
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 2
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB6_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x1
	global_load_dwordx4 v[7:10], v[1:2], off offset:-32
	global_load_dwordx4 v[11:14], v[1:2], off offset:-16
	s_clause 0x1
	global_load_dwordx4 v[15:18], v[3:4], off
	global_load_ushort v19, v[3:4], off offset:-2
	global_load_dword v20, v[1:2], off
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_lshrrev_b32_e32 v21, 4, v8
	s_waitcnt vmcnt(3)
	v_lshlrev_b32_e32 v22, 4, v12
	v_lshrrev_b32_e32 v23, 4, v9
	v_lshlrev_b32_e32 v24, 4, v13
	v_lshrrev_b32_e32 v25, 4, v10
	v_bfi_b32 v12, 0xf0f0f0f0, v12, v21
	v_bfi_b32 v8, 0xf0f0f0f0, v22, v8
	v_bfi_b32 v13, 0xf0f0f0f0, v13, v23
	v_lshlrev_b32_e32 v26, 4, v14
	s_waitcnt vmcnt(2)
	v_dot8_u32_u4 v27, v15, 0x11111111, 0
	v_xor_b32_e32 v12, 0x88888888, v12
	v_lshrrev_b32_e32 v28, 4, v11
	v_bfi_b32 v9, 0xf0f0f0f0, v24, v9
	v_bfi_b32 v14, 0xf0f0f0f0, v14, v25
	v_xor_b32_e32 v13, 0x88888888, v13
	v_dot8_u32_u4 v8, v15, v8, 0
	v_dot8_u32_u4 v12, v15, v12, 0
	s_waitcnt vmcnt(0)
	v_lshlrev_b32_e32 v29, 4, v20
	v_bfi_b32 v10, 0xf0f0f0f0, v26, v10
	v_dot8_u32_u4 v21, v16, 0x11111111, v27
	v_bfi_b32 v20, 0xf0f0f0f0, v20, v28
	v_xor_b32_e32 v14, 0x88888888, v14
	v_dot8_u32_u4 v8, v16, v9, v8
	v_dot8_u32_u4 v9, v16, v13, v12
	v_bfi_b32 v11, 0xf0f0f0f0, v29, v11
	v_dot8_u32_u4 v12, v17, 0x11111111, v21
	v_xor_b32_e32 v13, 0x88888888, v20
	v_dot8_u32_u4 v8, v17, v10, v8
	v_dot8_u32_u4 v9, v17, v14, v9
	v_dot8_u32_u4 v10, v18, 0x11111111, v12
	v_dot8_u32_u4 v8, v18, v11, v8
	v_dot8_u32_u4 v9, v18, v13, v9
	v_lshlrev_b32_e32 v10, 7, v10
	v_lshl_add_u32 v8, v9, 4, v8
	v_fma_mix_f32 v9, v7, s8, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_sub_nc_u32_e32 v8, v8, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v7, v8, v7, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB6_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB6_4:                                ; %Flow118
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB6_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB6_6:                                ; %if.end
	s_endpgm
.Lfunc_end6:
	.size   _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end6-_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 30
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 30
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 772
; TotalNumSgprs: 15
; NumVgprs: 30
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 30
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section        .text._Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB7_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	s_mov_b32 s8, 0xc1000000
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 14
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB7_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x1
	global_load_dwordx4 v[7:10], v[3:4], off offset:-12
	global_load_ushort v19, v[3:4], off offset:-14 slc
	s_clause 0x2
	global_load_dwordx4 v[11:14], v[1:2], off offset:-32
	global_load_dwordx4 v[15:18], v[1:2], off offset:-16
	global_load_dword v20, v[1:2], off
	v_mov_b32_e32 v21, 0
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_and_b32_e32 v22, 0xf0f0f0f, v7
	v_lshrrev_b32_e32 v7, 4, v7
	s_waitcnt vmcnt(2)
	v_dot4c_i32_i8 v21, v22, v12
	v_and_b32_e32 v7, 0xf0f0f0f, v7
	v_and_b32_e32 v12, 0xf0f0f0f, v8
	v_lshrrev_b32_e32 v8, 4, v8
	s_waitcnt vmcnt(1)
	v_dot4c_i32_i8 v21, v7, v16
	v_and_b32_e32 v7, 0xf0f0f0f, v8
	v_and_b32_e32 v8, 0xf0f0f0f, v9
	v_lshrrev_b32_e32 v9, 4, v9
	v_dot4c_i32_i8 v21, v12, v13
	v_dot4c_i32_i8 v21, v7, v17
	v_and_b32_e32 v7, 0xf0f0f0f, v9
	v_lshrrev_b32_e32 v9, 4, v10
	v_dot4c_i32_i8 v21, v8, v14
	v_and_b32_e32 v8, 0xf0f0f0f, v10
	v_dot4c_i32_i8 v21, v7, v18
	v_and_b32_e32 v7, 0xf0f0f0f, v9
	v_dot4c_i32_i8 v21, v8, v15
	s_waitcnt vmcnt(0)
	v_dot4c_i32_i8 v21, v7, v20
	v_fma_mix_f32 v7, v11, s8, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_cvt_f32_i32_e32 v8, v21
	v_fma_mix_f32 v7, v8, v11, v7 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB7_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB7_4:                                ; %Flow115
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB7_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB7_6:                                ; %if.end
	s_endpgm
.Lfunc_end7:
	.size   _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end7-_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 23
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 23
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 600
; TotalNumSgprs: 15
; NumVgprs: 23
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 23
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section        .text._Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	.protected      _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi ; -- Begin function _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.globl  _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.p2align        8
	.type   _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,@function
_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi: ; @_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
; %bb.0:                                ; %entry
	s_load_dword s1, s[4:5], 0x20
	v_mov_b32_e32 v5, 0
	s_mov_b32 s7, 0
	s_mov_b32 s2, exec_lo
	s_waitcnt lgkmcnt(0)
	v_cmpx_gt_i32_e64 s1, v0
	s_cbranch_execz .LBB8_4
; %bb.1:                                ; %for.body.preheader
	s_load_dwordx4 s[8:11], s[4:5], 0x0
	s_ashr_i32 s0, s1, 31
	s_mul_hi_u32 s3, s1, s6
	s_mul_i32 s0, s0, s6
	s_mul_i32 s12, s1, s6
	s_add_i32 s0, s3, s0
	s_mul_hi_u32 s3, s12, 18
	s_mul_i32 s0, s0, 18
	s_mul_i32 s12, s12, 18
	s_add_i32 s3, s3, s0
	v_mov_b32_e32 v5, 0
	v_mov_b32_e32 v6, v0
	s_waitcnt lgkmcnt(0)
	s_add_u32 s8, s8, s12
	v_mad_u64_u32 v[1:2], null, v0, 36, s[10:11]
	s_addc_u32 s9, s9, s3
	s_mov_b32 s3, s7
	v_mad_u64_u32 v[3:4], null, v0, 18, s[8:9]
	s_mov_b32 s8, 0xc1000000
	v_add_co_u32 v1, vcc_lo, v1, 32
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	v_add_co_u32 v3, vcc_lo, v3, 2
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
.LBB8_2:                                ; %for.body
	                                ; =>This Inner Loop Header: Depth=1
	s_clause 0x1
	global_load_dwordx4 v[7:10], v[1:2], off offset:-32
	global_load_dwordx4 v[11:14], v[1:2], off offset:-16
	s_clause 0x1
	global_load_dwordx4 v[15:18], v[3:4], off
	global_load_ushort v19, v[3:4], off offset:-2 slc
	global_load_dword v20, v[1:2], off
	v_add_nc_u32_e32 v6, 32, v6
	v_add_co_u32 v3, vcc_lo, 0x240, v3
	v_add_co_ci_u32_e64 v4, null, 0, v4, vcc_lo
	v_add_co_u32 v1, vcc_lo, 0x480, v1
	v_cmp_le_i32_e64 s0, s1, v6
	v_add_co_ci_u32_e64 v2, null, 0, v2, vcc_lo
	s_or_b32 s3, s0, s3
	s_waitcnt vmcnt(4)
	v_lshrrev_b32_e32 v21, 4, v8
	s_waitcnt vmcnt(3)
	v_lshlrev_b32_e32 v22, 4, v12
	v_lshrrev_b32_e32 v23, 4, v9
	v_lshlrev_b32_e32 v24, 4, v13
	v_lshrrev_b32_e32 v25, 4, v10
	v_bfi_b32 v12, 0xf0f0f0f0, v12, v21
	v_bfi_b32 v8, 0xf0f0f0f0, v22, v8
	v_bfi_b32 v13, 0xf0f0f0f0, v13, v23
	v_lshlrev_b32_e32 v26, 4, v14
	s_waitcnt vmcnt(2)
	v_dot8_u32_u4 v27, v15, 0x11111111, 0
	v_xor_b32_e32 v12, 0x88888888, v12
	v_lshrrev_b32_e32 v28, 4, v11
	v_bfi_b32 v9, 0xf0f0f0f0, v24, v9
	v_bfi_b32 v14, 0xf0f0f0f0, v14, v25
	v_xor_b32_e32 v13, 0x88888888, v13
	v_dot8_u32_u4 v8, v15, v8, 0
	v_dot8_u32_u4 v12, v15, v12, 0
	s_waitcnt vmcnt(0)
	v_lshlrev_b32_e32 v29, 4, v20
	v_bfi_b32 v10, 0xf0f0f0f0, v26, v10
	v_dot8_u32_u4 v21, v16, 0x11111111, v27
	v_bfi_b32 v20, 0xf0f0f0f0, v20, v28
	v_xor_b32_e32 v14, 0x88888888, v14
	v_dot8_u32_u4 v8, v16, v9, v8
	v_dot8_u32_u4 v9, v16, v13, v12
	v_bfi_b32 v11, 0xf0f0f0f0, v29, v11
	v_dot8_u32_u4 v12, v17, 0x11111111, v21
	v_xor_b32_e32 v13, 0x88888888, v20
	v_dot8_u32_u4 v8, v17, v10, v8
	v_dot8_u32_u4 v9, v17, v14, v9
	v_dot8_u32_u4 v10, v18, 0x11111111, v12
	v_dot8_u32_u4 v8, v18, v11, v8
	v_dot8_u32_u4 v9, v18, v13, v9
	v_lshlrev_b32_e32 v10, 7, v10
	v_lshl_add_u32 v8, v9, 4, v8
	v_fma_mix_f32 v9, v7, s8, neg(0) op_sel:[1,0,0] op_sel_hi:[1,0,0]
	v_sub_nc_u32_e32 v8, v8, v10
	v_cvt_f32_i32_e32 v8, v8
	v_fma_mix_f32 v7, v8, v7, v9 op_sel_hi:[0,1,0]
	v_fma_mix_f32 v5, v7, v19, v5 op_sel_hi:[0,1,0]
	s_andn2_b32 exec_lo, exec_lo, s3
	s_cbranch_execnz .LBB8_2
; %bb.3:                                ; %Flow
	s_or_b32 exec_lo, exec_lo, s3
.LBB8_4:                                ; %Flow119
	s_or_b32 exec_lo, exec_lo, s2
	v_mbcnt_lo_u32_b32 v1, -1, 0
	s_mov_b32 s0, exec_lo
	v_lshlrev_b32_e32 v2, 2, v1
	v_xor_b32_e32 v1, 64, v2
	v_xor_b32_e32 v3, 32, v2
	v_xor_b32_e32 v4, 16, v2
	ds_bpermute_b32 v1, v1, v5
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v5, v1
	ds_bpermute_b32 v3, v3, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	v_xor_b32_e32 v4, 8, v2
	v_xor_b32_e32 v2, 4, v2
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v3, v4, v1
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v1, v1, v3
	ds_bpermute_b32 v2, v2, v1
	v_cmpx_eq_u32_e32 0, v0
	s_cbranch_execz .LBB8_6
; %bb.5:                                ; %if.then
	s_load_dwordx2 s[0:1], s[4:5], 0x18
	s_waitcnt lgkmcnt(0)
	v_add_f32_e32 v0, v1, v2
	s_lshl_b64 s[2:3], s[6:7], 2
	v_mov_b32_e32 v1, 0
	s_add_u32 s0, s0, s2
	s_addc_u32 s1, s1, s3
	global_store_dword v1, v0, s[0:1]
.LBB8_6:                                ; %if.end
	s_endpgm
.Lfunc_end8:
	.size   _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi, .Lfunc_end8-_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	        .amdhsa_uses_dynamic_stack 0
	        .amdhsa_system_sgpr_private_segment_wavefront_offset 0
	        .amdhsa_system_sgpr_workgroup_id_x 1
	        .amdhsa_system_sgpr_workgroup_id_y 0
	        .amdhsa_system_sgpr_workgroup_id_z 0
	        .amdhsa_system_sgpr_workgroup_info 0
	        .amdhsa_system_vgpr_workitem_id 0
	        .amdhsa_next_free_vgpr 30
	        .amdhsa_next_free_sgpr 13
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
	.section        .text._Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,"axG",@progbits,_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi,comdat
	                                ; -- End function
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.num_vgpr, 30
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.num_agpr, 0
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.numbered_sgpr, 13
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.num_named_barrier, 0
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.private_seg_size, 0
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.uses_vcc, 1
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.uses_flat_scratch, 0
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.has_dyn_sized_stack, 0
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.has_recursion, 0
	.set .L_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 772
; TotalNumSgprs: 15
; NumVgprs: 30
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 0
; VGPRBlocks: 3
; NumSGPRsForWavesPerEU: 15
; NumVGPRsForWavesPerEU: 30
; Occupancy: 16
; WaveLimiterHint : 0
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 6
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
	.section        .text._Z8nt_widthILi0EEvPKhPj,"axG",@progbits,_Z8nt_widthILi0EEvPKhPj,comdat
	.protected      _Z8nt_widthILi0EEvPKhPj ; -- Begin function _Z8nt_widthILi0EEvPKhPj
	.globl  _Z8nt_widthILi0EEvPKhPj
	.p2align        8
	.type   _Z8nt_widthILi0EEvPKhPj,@function
_Z8nt_widthILi0EEvPKhPj:                ; @_Z8nt_widthILi0EEvPKhPj
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 5, v0
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
	global_load_dwordx4 v[0:3], v[0:1], off
	s_waitcnt vmcnt(0)
	v_add_nc_u32_e32 v6, v1, v0
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_add3_u32 v2, v2, v6, v3
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end9:
	.size   _Z8nt_widthILi0EEvPKhPj, .Lfunc_end9-_Z8nt_widthILi0EEvPKhPj
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	.section        .text._Z8nt_widthILi0EEvPKhPj,"axG",@progbits,_Z8nt_widthILi0EEvPKhPj,comdat
	                                ; -- End function
	.set .L_Z8nt_widthILi0EEvPKhPj.num_vgpr, 7
	.set .L_Z8nt_widthILi0EEvPKhPj.num_agpr, 0
	.set .L_Z8nt_widthILi0EEvPKhPj.numbered_sgpr, 7
	.set .L_Z8nt_widthILi0EEvPKhPj.num_named_barrier, 0
	.set .L_Z8nt_widthILi0EEvPKhPj.private_seg_size, 0
	.set .L_Z8nt_widthILi0EEvPKhPj.uses_vcc, 1
	.set .L_Z8nt_widthILi0EEvPKhPj.uses_flat_scratch, 0
	.set .L_Z8nt_widthILi0EEvPKhPj.has_dyn_sized_stack, 0
	.set .L_Z8nt_widthILi0EEvPKhPj.has_recursion, 0
	.set .L_Z8nt_widthILi0EEvPKhPj.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 108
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
	.section        .text._Z8nt_widthILi1EEvPKhPj,"axG",@progbits,_Z8nt_widthILi1EEvPKhPj,comdat
	.protected      _Z8nt_widthILi1EEvPKhPj ; -- Begin function _Z8nt_widthILi1EEvPKhPj
	.globl  _Z8nt_widthILi1EEvPKhPj
	.p2align        8
	.type   _Z8nt_widthILi1EEvPKhPj,@function
_Z8nt_widthILi1EEvPKhPj:                ; @_Z8nt_widthILi1EEvPKhPj
; %bb.0:                                ; %entry
	s_load_dwordx4 s[0:3], s[4:5], 0x0
	v_mov_b32_e32 v5, 0
	v_lshl_or_b32 v4, s6, 5, v0
	v_lshlrev_b64 v[0:1], 4, v[4:5]
	s_waitcnt lgkmcnt(0)
	v_add_co_u32 v0, vcc_lo, s0, v0
	v_add_co_ci_u32_e64 v1, null, s1, v1, vcc_lo
	global_load_dwordx4 v[0:3], v[0:1], off slc
	s_waitcnt vmcnt(0)
	v_add_nc_u32_e32 v6, v1, v0
	v_lshlrev_b64 v[0:1], 2, v[4:5]
	v_add3_u32 v2, v2, v6, v3
	v_add_co_u32 v0, vcc_lo, s2, v0
	v_add_co_ci_u32_e64 v1, null, s3, v1, vcc_lo
	global_store_dword v[0:1], v2, off
	s_endpgm
.Lfunc_end10:
	.size   _Z8nt_widthILi1EEvPKhPj, .Lfunc_end10-_Z8nt_widthILi1EEvPKhPj
	.section        .rodata,"a",@progbits
	.p2align        6, 0x0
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
	.section        .text._Z8nt_widthILi1EEvPKhPj,"axG",@progbits,_Z8nt_widthILi1EEvPKhPj,comdat
	                                ; -- End function
	.set .L_Z8nt_widthILi1EEvPKhPj.num_vgpr, 7
	.set .L_Z8nt_widthILi1EEvPKhPj.num_agpr, 0
	.set .L_Z8nt_widthILi1EEvPKhPj.numbered_sgpr, 7
	.set .L_Z8nt_widthILi1EEvPKhPj.num_named_barrier, 0
	.set .L_Z8nt_widthILi1EEvPKhPj.private_seg_size, 0
	.set .L_Z8nt_widthILi1EEvPKhPj.uses_vcc, 1
	.set .L_Z8nt_widthILi1EEvPKhPj.uses_flat_scratch, 0
	.set .L_Z8nt_widthILi1EEvPKhPj.has_dyn_sized_stack, 0
	.set .L_Z8nt_widthILi1EEvPKhPj.has_recursion, 0
	.set .L_Z8nt_widthILi1EEvPKhPj.has_indirect_call, 0
	.section        .AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 108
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
	.section        .AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.set amdgpu.max_num_named_barrier, 0
	.section        .AMDGPU.csdata,"",@progbits
	.type   __hip_cuid_68b7df7250ea62f8,@object ; @__hip_cuid_68b7df7250ea62f8
	.section        .bss,"aw",@nobits
	.globl  __hip_cuid_68b7df7250ea62f8
__hip_cuid_68b7df7250ea62f8:
	.byte   0                               ; 0x0
	.size   __hip_cuid_68b7df7250ea62f8, 1

	.ident  "clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"
	.section        ".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_68b7df7250ea62f8
	.amdgpu_metadata
---
amdhsa.kernels:
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     23
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     30
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     21
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     29
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     33
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     23
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     30
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     23
.vgpr_spill_count: 0
.wavefront_size: 32
.workgroup_processor_mode: 1
  - .args:
      - .actual_access:  read_only
.address_space:  global
.name:           W.coerce
.offset:         0
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           Y.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
      - .actual_access:  read_only
.address_space:  global
.name:           YP.coerce
.offset:         16
.size:           8
.value_kind:     global_buffer
      - .actual_access:  write_only
.address_space:  global
.name:           out.coerce
.offset:         24
.size:           8
.value_kind:     global_buffer
      - .name:           nb
.offset:         32
.size:           4
.value_kind:     by_value
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 36
.max_flat_workgroup_size: 32
.name:           _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi
.private_segment_fixed_size: 0
.sgpr_count:     15
.sgpr_spill_count: 0
.symbol:         _Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi.kd
.uniform_work_group_size: 1
.uses_dynamic_stack: false
.vgpr_count:     30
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
.name:           out.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 32
.name:           _Z8nt_widthILi0EEvPKhPj
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         _Z8nt_widthILi0EEvPKhPj.kd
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
.name:           out.coerce
.offset:         8
.size:           8
.value_kind:     global_buffer
.gfx1250_revision: B0
.group_segment_fixed_size: 0
.kernarg_segment_align: 8
.kernarg_segment_size: 16
.max_flat_workgroup_size: 32
.name:           _Z8nt_widthILi1EEvPKhPj
.private_segment_fixed_size: 0
.sgpr_count:     9
.sgpr_spill_count: 0
.symbol:         _Z8nt_widthILi1EEvPKhPj.kd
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