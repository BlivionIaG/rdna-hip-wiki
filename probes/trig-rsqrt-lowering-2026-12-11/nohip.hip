#define LB __attribute__((global)) __attribute__((amdgpu_flat_work_group_size(1, 256)))
#define TID (__builtin_amdgcn_workitem_id_x() + __builtin_amdgcn_workgroup_id_x() * 256u)
extern "C" {
LB void a4_amdgcn(const float* x, float* y) { unsigned i = TID; float r = x[i] * 0.15915494309189535f; y[2*i] = __builtin_amdgcn_sinf(r); y[2*i+1] = __builtin_amdgcn_cosf(r); }
LB void a6_llvm_sin(const float* x, float* y) { unsigned i = TID; y[2*i] = __builtin_sinf(x[i]); y[2*i+1] = __builtin_cosf(x[i]); }
LB void n2_amdgcn_rsq(const float* x, float* y) { unsigned i = TID; y[i] = __builtin_amdgcn_rsqf(x[i]); }
LB void n4_sqrtf(const float* x, float* y) { unsigned i = TID; y[i] = __builtin_sqrtf(x[i]); }
LB void n5_one_over_sqrt(const float* x, float* y) { unsigned i = TID; y[i] = 1.f / __builtin_sqrtf(x[i]); }
}
