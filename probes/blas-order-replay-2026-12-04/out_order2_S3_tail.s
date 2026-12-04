	s_or_b32 s2, vcc_lo, s2
	s_waitcnt lgkmcnt(2)
	v_mul_f32_e32 v12, v1, v12
	s_waitcnt lgkmcnt(1)
	v_mul_f32_e32 v11, v3, v11
	s_waitcnt lgkmcnt(0)
	v_mul_f32_e32 v13, v2, v13
	v_fma_f32 v12, v12, v4, 0
	v_fma_f32 v11, v11, v6, 0
	v_fma_f32 v13, v13, v5, 0
	v_add_f32_e32 v12, 0, v12
	v_add_f32_e32 v11, 0, v11
	v_add_f32_e32 v13, 0, v13
	v_add_f32_e32 v11, v12, v11
	v_add_f32_e32 v11, v11, v13
	global_store_dword v[7:8], v11, off
	v_add_co_u32 v7, s0, 0x1000, v7
