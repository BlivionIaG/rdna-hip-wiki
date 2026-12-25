source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_acd3ba8cae109de7 = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_acd3ba8cae109de7 to ptr)], section "llvm.metadata"

define protected amdgpu_kernel void @_Z9k_u32_mulPjPKjS1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %mul = mul i32 %2, %1
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %mul, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z9k_u32_madPjPKjS1_S1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce, ptr addrspace(1) noundef readonly captures(none) %c.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx6, align 4, !tbaa !4
  %mul = mul i32 %2, %1
  %arrayidx8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %c.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx8, align 4, !tbaa !4
  %add = add i32 %mul, %3
  %arrayidx10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx10, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z13k_tid_mul_argPjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride) local_unnamed_addr #1 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %mul = mul i32 %stride, %0
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %mul, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z13k_tid_mad_argPjjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride, i32 noundef %base) local_unnamed_addr #1 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %mul = mul i32 %stride, %0
  %add = add i32 %mul, %base
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z20k_tid_mad_arg_assumePjjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride, i32 noundef %base) local_unnamed_addr #2 {
entry:
  %cmp = icmp ult i32 %stride, 16777216
  tail call void @llvm.assume(i1 %cmp)
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %mul = mul i32 %stride, %0
  %add = add i32 %mul, %base
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

declare void @llvm.assume(i1 noundef) #3

define protected amdgpu_kernel void @_Z20k_tid_mad_arg_mask24Pjjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride, i32 noundef %base) local_unnamed_addr #1 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %and = and i32 %stride, 16777215
  %mul = mul i32 %and, %0
  %add = add i32 %mul, %base
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z17k_tid_mad_u16_argPjtj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i16 noundef %stride, i32 noundef %base) local_unnamed_addr #1 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %conv = zext i16 %stride to i32
  %mul = mul nuw nsw i32 %0, %conv
  %add = add i32 %mul, %base
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z20k_tid_mad_u24_intrinPjjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride, i32 noundef %base) local_unnamed_addr #4 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %call2 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %0, i32 noundef %stride) #12
  %add = add i32 %call2, %base
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

declare i32 @llvm.amdgcn.mul.u24.i32(i32, i32) #5

define protected amdgpu_kernel void @_Z17k_tid_mad_const48Pjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %base) local_unnamed_addr #1 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %mul = mul nuw nsw i32 %0, 48
  %add = add i32 %base, %mul
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z19k_tid_mad_const1000Pjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %base) local_unnamed_addr #1 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %mul = mul nuw nsw i32 %0, 1000
  %add = add i32 %base, %mul
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z14k_mask_u24_mulPjPKjS1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %and.i = and i32 %1, 16777215
  %and1.i = and i32 %2, 16777215
  %mul.i = mul i32 %and1.i, %and.i
  %arrayidx8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %mul.i, ptr addrspace(1) %arrayidx8, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z14k_mask_u24_madPjPKjS1_S1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce, ptr addrspace(1) noundef readonly captures(none) %c.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx6, align 4, !tbaa !4
  %and.i = and i32 %1, 16777215
  %and1.i = and i32 %2, 16777215
  %mul.i = mul i32 %and1.i, %and.i
  %arrayidx9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %c.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx9, align 4, !tbaa !4
  %add = add i32 %mul.i, %3
  %arrayidx11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx11, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z16k_intrin_u24_madPjPKjS1_S1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce, ptr addrspace(1) noundef readonly captures(none) %c.coerce) local_unnamed_addr #6 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx6, align 4, !tbaa !4
  %call7 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %1, i32 noundef %2) #12
  %arrayidx9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %c.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx9, align 4, !tbaa !4
  %add = add i32 %call7, %3
  %arrayidx11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx11, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z15k_shift_i24_madPiPKiS1_S1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce, ptr addrspace(1) noundef readonly captures(none) %c.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx6, align 4, !tbaa !4
  %shl.i = shl i32 %1, 8
  %shr.i = ashr exact i32 %shl.i, 8
  %shl1.i = shl i32 %2, 8
  %shr2.i = ashr exact i32 %shl1.i, 8
  %mul.i = mul nsw i32 %shr2.i, %shr.i
  %arrayidx9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %c.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx9, align 4, !tbaa !4
  %add = add nsw i32 %mul.i, %3
  %arrayidx11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx11, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z16k_intrin_i24_madPiPKiS1_S1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce, ptr addrspace(1) noundef readonly captures(none) %c.coerce) local_unnamed_addr #6 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx6, align 4, !tbaa !4
  %call7 = tail call i32 @llvm.amdgcn.mul.i24.i32(i32 noundef %1, i32 noundef %2) #12
  %arrayidx9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %c.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx9, align 4, !tbaa !4
  %add = add nsw i32 %call7, %3
  %arrayidx11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx11, align 4, !tbaa !4
  ret void
}

declare i32 @llvm.amdgcn.mul.i24.i32(i32, i32) #5

define protected amdgpu_kernel void @_Z13k_uniform_mulPjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride) local_unnamed_addr #7 {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %mul = mul i32 %stride, %0
  %1 = tail call noundef i32 @llvm.amdgcn.workgroup.id.y()
  %add = add i32 %mul, %1
  %2 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %2 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z20k_uniform_u24_intrinPjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, i32 noundef %stride) local_unnamed_addr #8 {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %call2 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %0, i32 noundef %stride) #12
  %1 = tail call noundef i32 @llvm.amdgcn.workgroup.id.y()
  %add = add i32 %call2, %1
  %2 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %2 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %add, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z19k_ptr_u64_u32stridePfPKfjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %src.coerce, i32 noundef %stride, i32 noundef %col) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %conv = zext nneg i32 %0 to i64
  %conv3 = zext i32 %stride to i64
  %mul = mul nuw nsw i64 %conv3, %conv
  %conv4 = zext i32 %col to i64
  %1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %src.coerce, i64 %mul
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %1, i64 %conv4
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %2, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

define protected amdgpu_kernel void @_Z19k_ptr_i64_i64stridePfPKfll(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %src.coerce, i64 noundef %stride, i64 noundef %col) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %conv = zext nneg i32 %0 to i64
  %mul = mul nsw i64 %stride, %conv
  %1 = getelementptr [4 x i8], ptr addrspace(1) %src.coerce, i64 %mul
  %arrayidx = getelementptr [4 x i8], ptr addrspace(1) %1, i64 %col
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %2, ptr addrspace(1) %arrayidx3, align 4, !tbaa !8
  ret void
}

define protected amdgpu_kernel void @_Z16k_ptr_u64_mask24PfPKfjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %src.coerce, i32 noundef %stride, i32 noundef %col) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %conv = zext nneg i32 %0 to i64
  %and = and i32 %stride, 16777215
  %conv3 = zext nneg i32 %and to i64
  %mul = mul nuw nsw i64 %conv3, %conv
  %conv4 = zext i32 %col to i64
  %1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %src.coerce, i64 %mul
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %1, i64 %conv4
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %2, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

define protected amdgpu_kernel void @_Z16k_ptr_u32_u24idxPfPKfjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %src.coerce, i32 noundef %stride, i32 noundef %col) local_unnamed_addr #6 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %call3 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %0, i32 noundef %stride) #12
  %add = add i32 %call3, %col
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %src.coerce, i64 %idxprom
  %1 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom4 = zext nneg i32 %0 to i64
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom4
  store float %1, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

define protected amdgpu_kernel void @_Z9k_u16_mulPtPKtS1_(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %a.coerce, ptr addrspace(1) noundef readonly captures(none) %b.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %arrayidx = getelementptr inbounds nuw [2 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %1 = load i16, ptr addrspace(1) %arrayidx, align 2, !tbaa !10
  %arrayidx5 = getelementptr inbounds nuw [2 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load i16, ptr addrspace(1) %arrayidx5, align 2, !tbaa !10
  %mul = mul i16 %2, %1
  %arrayidx9 = getelementptr inbounds nuw [2 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i16 %mul, ptr addrspace(1) %arrayidx9, align 2, !tbaa !10
  ret void
}

define protected amdgpu_kernel void @_Z15k_loop_u32_hashPjPKjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %in.coerce, i32 noundef %n) local_unnamed_addr #9 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %cmp25.not = icmp eq i32 %n, 0
  br i1 %cmp25.not, label %for.cond.cleanup, label %for.cond3.preheader.preheader

for.cond3.preheader.preheader:
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %in.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  br label %for.cond3.preheader

for.cond3.preheader:
  %k.028 = phi i32 [ %inc11, %for.cond3.preheader ], [ 0, %for.cond3.preheader.preheader ]
  %acc.027 = phi i32 [ %xor.7, %for.cond3.preheader ], [ 0, %for.cond3.preheader.preheader ]
  %x.026 = phi i32 [ %add9.7, %for.cond3.preheader ], [ %1, %for.cond3.preheader.preheader ]
  %mul = mul i32 %x.026, 10368889
  %add9 = add i32 %mul, 1
  %xor = xor i32 %add9, %acc.027
  %mul.1 = mul i32 %add9, 8776650
  %add9.1 = add i32 %mul.1, 2
  %xor.1 = xor i32 %add9.1, %xor
  %mul.2 = mul i32 %add9.1, 12759726
  %add9.2 = or disjoint i32 %mul.2, 3
  %xor.2 = xor i32 %add9.2, %xor.1
  %mul.3 = mul i32 %add9.2, 2610411
  %add9.3 = add i32 %mul.3, 4
  %xor.3 = xor i32 %add9.3, %xor.2
  %mul.4 = mul i32 %add9.3, 1463911
  %add9.4 = add i32 %mul.4, 5
  %xor.4 = xor i32 %add9.4, %xor.3
  %mul.5 = mul i32 %add9.4, 9752649
  %add9.5 = add i32 %mul.5, 6
  %xor.5 = xor i32 %add9.5, %xor.4
  %mul.6 = mul i32 %add9.5, 7103015
  %add9.6 = add i32 %mul.6, 7
  %xor.6 = xor i32 %add9.6, %xor.5
  %mul.7 = mul i32 %add9.6, 5340353
  %add9.7 = add i32 %mul.7, 8
  %xor.7 = xor i32 %add9.7, %xor.6
  %inc11 = add nuw i32 %k.028, 1
  %exitcond.not = icmp eq i32 %inc11, %n
  br i1 %exitcond.not, label %for.cond.cleanup, label %for.cond3.preheader, !llvm.loop !12

for.cond.cleanup:
  %acc.0.lcssa = phi i32 [ 0, %entry ], [ %xor.7, %for.cond3.preheader ]
  %arrayidx14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %acc.0.lcssa, ptr addrspace(1) %arrayidx14, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z22k_loop_u24_intrin_hashPjPKjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %in.coerce, i32 noundef %n) local_unnamed_addr #10 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %cmp26.not = icmp eq i32 %n, 0
  br i1 %cmp26.not, label %for.cond.cleanup, label %for.cond3.preheader.preheader

for.cond3.preheader.preheader:
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %in.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  br label %for.cond3.preheader

for.cond3.preheader:
  %k.029 = phi i32 [ %inc12, %for.cond3.preheader ], [ 0, %for.cond3.preheader.preheader ]
  %acc.028 = phi i32 [ %xor.7, %for.cond3.preheader ], [ 0, %for.cond3.preheader.preheader ]
  %x.027 = phi i32 [ %add10.7, %for.cond3.preheader ], [ %1, %for.cond3.preheader.preheader ]
  %call9 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %x.027, i32 noundef 10368889) #12
  %add10 = add i32 %call9, 1
  %xor = xor i32 %add10, %acc.028
  %call9.1 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10, i32 noundef 8776650) #12
  %add10.1 = add i32 %call9.1, 2
  %xor.1 = xor i32 %add10.1, %xor
  %call9.2 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10.1, i32 noundef 12759726) #12
  %add10.2 = add i32 %call9.2, 3
  %xor.2 = xor i32 %add10.2, %xor.1
  %call9.3 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10.2, i32 noundef 2610411) #12
  %add10.3 = add i32 %call9.3, 4
  %xor.3 = xor i32 %add10.3, %xor.2
  %call9.4 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10.3, i32 noundef 1463911) #12
  %add10.4 = add i32 %call9.4, 5
  %xor.4 = xor i32 %add10.4, %xor.3
  %call9.5 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10.4, i32 noundef 9752649) #12
  %add10.5 = add i32 %call9.5, 6
  %xor.5 = xor i32 %add10.5, %xor.4
  %call9.6 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10.5, i32 noundef 7103015) #12
  %add10.6 = add i32 %call9.6, 7
  %xor.6 = xor i32 %add10.6, %xor.5
  %call9.7 = tail call i32 @llvm.amdgcn.mul.u24.i32(i32 noundef %add10.6, i32 noundef 5340353) #12
  %add10.7 = add i32 %call9.7, 8
  %xor.7 = xor i32 %add10.7, %xor.6
  %inc12 = add nuw i32 %k.029, 1
  %exitcond.not = icmp eq i32 %inc12, %n
  br i1 %exitcond.not, label %for.cond.cleanup, label %for.cond3.preheader, !llvm.loop !14

for.cond.cleanup:
  %acc.0.lcssa = phi i32 [ 0, %entry ], [ %xor.7, %for.cond3.preheader ]
  %arrayidx15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %acc.0.lcssa, ptr addrspace(1) %arrayidx15, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @_Z18k_loop_mask24_hashPjPKjj(ptr addrspace(1) noundef writeonly captures(none) %out.coerce, ptr addrspace(1) noundef readonly captures(none) %in.coerce, i32 noundef %n) local_unnamed_addr #9 {
entry:
  %0 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %idxprom = zext nneg i32 %0 to i64
  %cmp25.not = icmp eq i32 %n, 0
  br i1 %cmp25.not, label %for.cond.cleanup, label %for.cond3.preheader.preheader

for.cond3.preheader.preheader:
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %in.coerce, i64 %idxprom
  %1 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  br label %for.cond3.preheader

for.cond3.preheader:
  %k.028 = phi i32 [ %inc11, %for.cond3.preheader ], [ 0, %for.cond3.preheader.preheader ]
  %acc.027 = phi i32 [ %xor.7, %for.cond3.preheader ], [ 0, %for.cond3.preheader.preheader ]
  %x.026 = phi i32 [ %add9.7, %for.cond3.preheader ], [ %1, %for.cond3.preheader.preheader ]
  %and = and i32 %x.026, 16777215
  %mul = mul i32 %and, 10368889
  %add9 = add i32 %mul, 1
  %xor = xor i32 %add9, %acc.027
  %and.1 = and i32 %add9, 16777215
  %mul.1 = mul i32 %and.1, 8776650
  %add9.1 = add i32 %mul.1, 2
  %xor.1 = xor i32 %add9.1, %xor
  %and.2 = and i32 %add9.1, 16777214
  %mul.2 = mul i32 %and.2, 12759726
  %add9.2 = or disjoint i32 %mul.2, 3
  %xor.2 = xor i32 %add9.2, %xor.1
  %and.3 = and i32 %add9.2, 16777215
  %mul.3 = mul i32 %and.3, 2610411
  %add9.3 = add i32 %mul.3, 4
  %xor.3 = xor i32 %add9.3, %xor.2
  %and.4 = and i32 %add9.3, 16777213
  %mul.4 = mul i32 %and.4, 1463911
  %add9.4 = add i32 %mul.4, 5
  %xor.4 = xor i32 %add9.4, %xor.3
  %and.5 = and i32 %add9.4, 16777215
  %mul.5 = mul i32 %and.5, 9752649
  %add9.5 = add i32 %mul.5, 6
  %xor.5 = xor i32 %add9.5, %xor.4
  %and.6 = and i32 %add9.5, 16777215
  %mul.6 = mul i32 %and.6, 7103015
  %add9.6 = add i32 %mul.6, 7
  %xor.6 = xor i32 %add9.6, %xor.5
  %and.7 = and i32 %add9.6, 16777215
  %mul.7 = mul i32 %and.7, 5340353
  %add9.7 = add i32 %mul.7, 8
  %xor.7 = xor i32 %add9.7, %xor.6
  %inc11 = add nuw i32 %k.028, 1
  %exitcond.not = icmp eq i32 %inc11, %n
  br i1 %exitcond.not, label %for.cond.cleanup, label %for.cond3.preheader, !llvm.loop !15

for.cond.cleanup:
  %acc.0.lcssa = phi i32 [ 0, %entry ], [ %xor.7, %for.cond3.preheader ]
  %arrayidx14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %idxprom
  store i32 %acc.0.lcssa, ptr addrspace(1) %arrayidx14, align 4, !tbaa !4
  ret void
}

declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #11

declare noundef i32 @llvm.amdgcn.workgroup.id.x() #11

declare noundef i32 @llvm.amdgcn.workgroup.id.y() #11

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #1 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #2 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write, inaccessiblemem: write) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #4 = { convergent mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #5 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { convergent mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #7 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #8 = { convergent mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: write) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #9 = { mustprogress nofree noinline norecurse nosync nounwind memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #10 = { convergent mustprogress nofree noinline norecurse nosync nounwind memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,1024" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { convergent nounwind "uniform-work-group-size" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}
!llvm.errno.tbaa = !{!4}

!0 = !{i32 1, !"amdhsa_code_object_version", i32 600}
!1 = !{i32 1, !"amdgpu_printf_kind", !"hostcall"}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{!"clang version 23.0.0git (https://github.com/ROCm/llvm-project.git 46fcb339fb61119b337f973c7ca9e710a319fdd0)"}
!4 = !{!5, !5, i64 0}
!5 = !{!"int", !6, i64 0}
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C++ TBAA"}
!8 = !{!9, !9, i64 0}
!9 = !{!"float", !6, i64 0}
!10 = !{!11, !11, i64 0}
!11 = !{!"short", !6, i64 0}
!12 = distinct !{!12, !13}
!13 = !{!"llvm.loop.mustprogress"}
!14 = distinct !{!14, !13}
!15 = distinct !{!15, !13}