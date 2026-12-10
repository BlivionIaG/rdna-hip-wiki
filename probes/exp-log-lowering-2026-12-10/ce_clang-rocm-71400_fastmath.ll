; ModuleID = '/app/example.cpp'
source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_15ec52d6a7e78416 = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_15ec52d6a7e78416 to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @e0_expf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast noundef nofpclass(nan inf) float @llvm.exp.f32(float nofpclass(nan inf) %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @e1_fast_expf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %mul.i7 = fmul fast float %2, 0x3FF7154760000000
  %3 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i7)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @e2_exp2f(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast noundef nofpclass(nan inf) float @llvm.exp2.f32(float nofpclass(nan inf) %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @e3_amdgcn_exp2(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast float @llvm.amdgcn.exp2.f32(float %2)
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.exp2.f32(float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @l0_logf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast noundef nofpclass(nan inf) float @llvm.log.f32(float nofpclass(nan inf) %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @l1_fast_logf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast noundef nofpclass(nan inf) float @llvm.log.f32(float nofpclass(nan inf) %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @l2_log2f(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast noundef nofpclass(nan inf) float @llvm.log2.f32(float nofpclass(nan inf) %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @l3_amdgcn_log(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call fast float @llvm.amdgcn.log.f32(float %2)
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.log.f32(float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @s0_expf(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef nofpclass(nan inf) %scale) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %2 = shl i32 %1, 12
  %3 = shl nuw nsw i32 %0, 4
  %mul = add i32 %2, %3
  %idxprom = zext i32 %mul to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom
  %add.1 = or disjoint i32 %mul, 1
  %idxprom.1 = zext i32 %add.1 to i64
  %add.2 = or disjoint i32 %mul, 2
  %idxprom.2 = zext i32 %add.2 to i64
  %add.3 = or disjoint i32 %mul, 3
  %idxprom.3 = zext i32 %add.3 to i64
  %add.4 = or disjoint i32 %mul, 4
  %idxprom.4 = zext i32 %add.4 to i64
  %add.5 = or disjoint i32 %mul, 5
  %idxprom.5 = zext i32 %add.5 to i64
  %add.6 = or disjoint i32 %mul, 6
  %idxprom.6 = zext i32 %add.6 to i64
  %add.7 = or disjoint i32 %mul, 7
  %idxprom.7 = zext i32 %add.7 to i64
  %add.8 = or disjoint i32 %mul, 8
  %idxprom.8 = zext i32 %add.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.8
  %add.9 = or disjoint i32 %mul, 9
  %idxprom.9 = zext i32 %add.9 to i64
  %add.10 = or disjoint i32 %mul, 10
  %idxprom.10 = zext i32 %add.10 to i64
  %add.11 = or disjoint i32 %mul, 11
  %idxprom.11 = zext i32 %add.11 to i64
  %add.12 = or disjoint i32 %mul, 12
  %idxprom.12 = zext i32 %add.12 to i64
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %4 = load <8 x float>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %5 = extractelement <8 x float> %4, i64 0
  %.m.0 = tail call fast float @llvm.maxnum.f32(float %5, float 0xC7EC363CC0000000)
  %6 = extractelement <8 x float> %4, i64 1
  %.m.0.1 = tail call fast float @llvm.maxnum.f32(float %6, float %.m.0)
  %7 = extractelement <8 x float> %4, i64 2
  %.m.0.2 = tail call fast float @llvm.maxnum.f32(float %7, float %.m.0.1)
  %8 = extractelement <8 x float> %4, i64 3
  %.m.0.3 = tail call fast float @llvm.maxnum.f32(float %8, float %.m.0.2)
  %9 = extractelement <8 x float> %4, i64 4
  %.m.0.4 = tail call fast float @llvm.maxnum.f32(float %9, float %.m.0.3)
  %10 = extractelement <8 x float> %4, i64 5
  %.m.0.5 = tail call fast float @llvm.maxnum.f32(float %10, float %.m.0.4)
  %11 = extractelement <8 x float> %4, i64 6
  %.m.0.6 = tail call fast float @llvm.maxnum.f32(float %11, float %.m.0.5)
  %12 = extractelement <8 x float> %4, i64 7
  %.m.0.7 = tail call fast float @llvm.maxnum.f32(float %12, float %.m.0.6)
  %13 = insertelement <8 x float> poison, float %scale, i64 0
  %14 = shufflevector <8 x float> %13, <8 x float> poison, <8 x i32> zeroinitializer
  %15 = load <8 x float>, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %16 = extractelement <8 x float> %15, i64 0
  %.m.0.8 = tail call fast float @llvm.maxnum.f32(float %16, float %.m.0.7)
  %17 = extractelement <8 x float> %15, i64 1
  %.m.0.9 = tail call fast float @llvm.maxnum.f32(float %17, float %.m.0.8)
  %18 = extractelement <8 x float> %15, i64 2
  %.m.0.10 = tail call fast float @llvm.maxnum.f32(float %18, float %.m.0.9)
  %19 = extractelement <8 x float> %15, i64 3
  %.m.0.11 = tail call fast float @llvm.maxnum.f32(float %19, float %.m.0.10)
  %20 = extractelement <8 x float> %15, i64 4
  %.m.0.12 = tail call fast float @llvm.maxnum.f32(float %20, float %.m.0.11)
  %21 = extractelement <8 x float> %15, i64 5
  %.m.0.13 = tail call fast float @llvm.maxnum.f32(float %21, float %.m.0.12)
  %22 = extractelement <8 x float> %15, i64 6
  %.m.0.14 = tail call fast float @llvm.maxnum.f32(float %22, float %.m.0.13)
  %23 = extractelement <8 x float> %15, i64 7
  %.m.0.15 = tail call fast float @llvm.maxnum.f32(float %23, float %.m.0.14)
  %24 = insertelement <8 x float> poison, float %.m.0.15, i64 0
  %25 = shufflevector <8 x float> %24, <8 x float> poison, <8 x i32> zeroinitializer
  %26 = fsub fast <8 x float> %4, %25
  %27 = fmul fast <8 x float> %26, %14
  %28 = tail call fast <8 x float> @llvm.exp.v8f32(<8 x float> %27)
  %29 = fsub fast <8 x float> %15, %25
  %30 = fmul fast <8 x float> %29, %14
  %31 = tail call fast <8 x float> @llvm.exp.v8f32(<8 x float> %30)
  %rdx.op = fadd fast <8 x float> %28, %31
  %32 = tail call fast float @llvm.vector.reduce.fadd.v8f32(float 0.000000e+00, <8 x float> %rdx.op)
  %33 = tail call fast float @llvm.amdgcn.rcp.f32(float %32)
  %34 = extractelement <8 x float> %28, i64 0
  %mul36 = fmul fast float %34, %33
  %arrayidx40 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul36, ptr addrspace(1) %arrayidx40, align 4, !tbaa !8
  %35 = extractelement <8 x float> %28, i64 1
  %mul36.1 = fmul fast float %35, %33
  %arrayidx40.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul36.1, ptr addrspace(1) %arrayidx40.1, align 4, !tbaa !8
  %36 = extractelement <8 x float> %28, i64 2
  %mul36.2 = fmul fast float %36, %33
  %arrayidx40.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul36.2, ptr addrspace(1) %arrayidx40.2, align 4, !tbaa !8
  %37 = extractelement <8 x float> %28, i64 3
  %mul36.3 = fmul fast float %37, %33
  %arrayidx40.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul36.3, ptr addrspace(1) %arrayidx40.3, align 4, !tbaa !8
  %38 = extractelement <8 x float> %28, i64 4
  %mul36.4 = fmul fast float %38, %33
  %arrayidx40.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul36.4, ptr addrspace(1) %arrayidx40.4, align 4, !tbaa !8
  %39 = extractelement <8 x float> %28, i64 5
  %mul36.5 = fmul fast float %39, %33
  %arrayidx40.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul36.5, ptr addrspace(1) %arrayidx40.5, align 4, !tbaa !8
  %40 = extractelement <8 x float> %28, i64 6
  %mul36.6 = fmul fast float %40, %33
  %arrayidx40.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul36.6, ptr addrspace(1) %arrayidx40.6, align 4, !tbaa !8
  %41 = extractelement <8 x float> %28, i64 7
  %mul36.7 = fmul fast float %41, %33
  %arrayidx40.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul36.7, ptr addrspace(1) %arrayidx40.7, align 4, !tbaa !8
  %42 = extractelement <8 x float> %31, i64 0
  %mul36.8 = fmul fast float %42, %33
  %arrayidx40.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul36.8, ptr addrspace(1) %arrayidx40.8, align 4, !tbaa !8
  %43 = extractelement <8 x float> %31, i64 1
  %mul36.9 = fmul fast float %43, %33
  %arrayidx40.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul36.9, ptr addrspace(1) %arrayidx40.9, align 4, !tbaa !8
  %44 = extractelement <8 x float> %31, i64 2
  %mul36.10 = fmul fast float %44, %33
  %arrayidx40.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul36.10, ptr addrspace(1) %arrayidx40.10, align 4, !tbaa !8
  %45 = extractelement <8 x float> %31, i64 3
  %mul36.11 = fmul fast float %45, %33
  %arrayidx40.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul36.11, ptr addrspace(1) %arrayidx40.11, align 4, !tbaa !8
  %46 = extractelement <8 x float> %31, i64 4
  %mul36.12 = fmul fast float %46, %33
  %arrayidx40.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul36.12, ptr addrspace(1) %arrayidx40.12, align 4, !tbaa !8
  %47 = extractelement <8 x float> %31, i64 5
  %mul36.13 = fmul fast float %47, %33
  %arrayidx40.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul36.13, ptr addrspace(1) %arrayidx40.13, align 4, !tbaa !8
  %48 = extractelement <8 x float> %31, i64 6
  %mul36.14 = fmul fast float %48, %33
  %arrayidx40.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul36.14, ptr addrspace(1) %arrayidx40.14, align 4, !tbaa !8
  %49 = extractelement <8 x float> %31, i64 7
  %mul36.15 = fmul fast float %49, %33
  %arrayidx40.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul36.15, ptr addrspace(1) %arrayidx40.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.rcp.f32(float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @s1_fast_expf(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef nofpclass(nan inf) %scale) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %2 = shl i32 %1, 12
  %3 = shl nuw nsw i32 %0, 4
  %mul = add i32 %2, %3
  %idxprom = zext i32 %mul to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %.m.0 = tail call fast float @llvm.maxnum.f32(float %4, float 0xC7EC363CC0000000)
  %add.1 = or disjoint i32 %mul, 1
  %idxprom.1 = zext i32 %add.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.1
  %5 = load float, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %.m.0.1 = tail call fast float @llvm.maxnum.f32(float %5, float %.m.0)
  %add.2 = or disjoint i32 %mul, 2
  %idxprom.2 = zext i32 %add.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.2
  %6 = load float, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %.m.0.2 = tail call fast float @llvm.maxnum.f32(float %6, float %.m.0.1)
  %add.3 = or disjoint i32 %mul, 3
  %idxprom.3 = zext i32 %add.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.3
  %7 = load float, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %.m.0.3 = tail call fast float @llvm.maxnum.f32(float %7, float %.m.0.2)
  %add.4 = or disjoint i32 %mul, 4
  %idxprom.4 = zext i32 %add.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.4
  %8 = load float, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %.m.0.4 = tail call fast float @llvm.maxnum.f32(float %8, float %.m.0.3)
  %add.5 = or disjoint i32 %mul, 5
  %idxprom.5 = zext i32 %add.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.5
  %9 = load float, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %.m.0.5 = tail call fast float @llvm.maxnum.f32(float %9, float %.m.0.4)
  %add.6 = or disjoint i32 %mul, 6
  %idxprom.6 = zext i32 %add.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.6
  %10 = load float, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %.m.0.6 = tail call fast float @llvm.maxnum.f32(float %10, float %.m.0.5)
  %add.7 = or disjoint i32 %mul, 7
  %idxprom.7 = zext i32 %add.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.7
  %11 = load float, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %.m.0.7 = tail call fast float @llvm.maxnum.f32(float %11, float %.m.0.6)
  %add.8 = or disjoint i32 %mul, 8
  %idxprom.8 = zext i32 %add.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.8
  %12 = load float, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %.m.0.8 = tail call fast float @llvm.maxnum.f32(float %12, float %.m.0.7)
  %add.9 = or disjoint i32 %mul, 9
  %idxprom.9 = zext i32 %add.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.9
  %13 = load float, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !8
  %.m.0.9 = tail call fast float @llvm.maxnum.f32(float %13, float %.m.0.8)
  %add.10 = or disjoint i32 %mul, 10
  %idxprom.10 = zext i32 %add.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.10
  %14 = load float, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !8
  %.m.0.10 = tail call fast float @llvm.maxnum.f32(float %14, float %.m.0.9)
  %add.11 = or disjoint i32 %mul, 11
  %idxprom.11 = zext i32 %add.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.11
  %15 = load float, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !8
  %.m.0.11 = tail call fast float @llvm.maxnum.f32(float %15, float %.m.0.10)
  %add.12 = or disjoint i32 %mul, 12
  %idxprom.12 = zext i32 %add.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.12
  %16 = load float, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %.m.0.12 = tail call fast float @llvm.maxnum.f32(float %16, float %.m.0.11)
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.13
  %17 = load float, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %.m.0.13 = tail call fast float @llvm.maxnum.f32(float %17, float %.m.0.12)
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.14
  %18 = load float, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %.m.0.14 = tail call fast float @llvm.maxnum.f32(float %18, float %.m.0.13)
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.15
  %19 = load float, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %.m.0.15 = tail call fast float @llvm.maxnum.f32(float %19, float %.m.0.14)
  %mul18 = fmul fast float %scale, 0x3FF7154760000000
  %sub = fsub fast float %4, %.m.0.15
  %mul.i60 = fmul fast float %mul18, %sub
  %20 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60)
  %sub.1 = fsub fast float %5, %.m.0.15
  %mul.i60.1 = fmul fast float %mul18, %sub.1
  %21 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.1)
  %add24.1 = fadd fast float %21, %20
  %sub.2 = fsub fast float %6, %.m.0.15
  %mul.i60.2 = fmul fast float %mul18, %sub.2
  %22 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.2)
  %add24.2 = fadd fast float %22, %add24.1
  %sub.3 = fsub fast float %7, %.m.0.15
  %mul.i60.3 = fmul fast float %mul18, %sub.3
  %23 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.3)
  %add24.3 = fadd fast float %23, %add24.2
  %sub.4 = fsub fast float %8, %.m.0.15
  %mul.i60.4 = fmul fast float %mul18, %sub.4
  %24 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.4)
  %add24.4 = fadd fast float %24, %add24.3
  %sub.5 = fsub fast float %9, %.m.0.15
  %mul.i60.5 = fmul fast float %mul18, %sub.5
  %25 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.5)
  %add24.5 = fadd fast float %25, %add24.4
  %sub.6 = fsub fast float %10, %.m.0.15
  %mul.i60.6 = fmul fast float %mul18, %sub.6
  %26 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.6)
  %add24.6 = fadd fast float %26, %add24.5
  %sub.7 = fsub fast float %11, %.m.0.15
  %mul.i60.7 = fmul fast float %mul18, %sub.7
  %27 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.7)
  %add24.7 = fadd fast float %27, %add24.6
  %sub.8 = fsub fast float %12, %.m.0.15
  %mul.i60.8 = fmul fast float %mul18, %sub.8
  %28 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.8)
  %add24.8 = fadd fast float %28, %add24.7
  %sub.9 = fsub fast float %13, %.m.0.15
  %mul.i60.9 = fmul fast float %mul18, %sub.9
  %29 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.9)
  %add24.9 = fadd fast float %29, %add24.8
  %sub.10 = fsub fast float %14, %.m.0.15
  %mul.i60.10 = fmul fast float %mul18, %sub.10
  %30 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.10)
  %add24.10 = fadd fast float %30, %add24.9
  %sub.11 = fsub fast float %15, %.m.0.15
  %mul.i60.11 = fmul fast float %mul18, %sub.11
  %31 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.11)
  %add24.11 = fadd fast float %31, %add24.10
  %sub.12 = fsub fast float %16, %.m.0.15
  %mul.i60.12 = fmul fast float %mul18, %sub.12
  %32 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.12)
  %add24.12 = fadd fast float %32, %add24.11
  %sub.13 = fsub fast float %17, %.m.0.15
  %mul.i60.13 = fmul fast float %mul18, %sub.13
  %33 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.13)
  %add24.13 = fadd fast float %33, %add24.12
  %sub.14 = fsub fast float %18, %.m.0.15
  %mul.i60.14 = fmul fast float %mul18, %sub.14
  %34 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.14)
  %add24.14 = fadd fast float %34, %add24.13
  %sub.15 = fsub fast float %19, %.m.0.15
  %mul.i60.15 = fmul fast float %mul18, %sub.15
  %35 = tail call fast noundef nofpclass(nan inf) float @llvm.amdgcn.exp2.f32(float %mul.i60.15)
  %add24.15 = fadd fast float %35, %add24.14
  %36 = tail call fast float @llvm.amdgcn.rcp.f32(float %add24.15)
  %mul36 = fmul fast float %20, %36
  %arrayidx40 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul36, ptr addrspace(1) %arrayidx40, align 4, !tbaa !8
  %mul36.1 = fmul fast float %21, %36
  %arrayidx40.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul36.1, ptr addrspace(1) %arrayidx40.1, align 4, !tbaa !8
  %mul36.2 = fmul fast float %22, %36
  %arrayidx40.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul36.2, ptr addrspace(1) %arrayidx40.2, align 4, !tbaa !8
  %mul36.3 = fmul fast float %23, %36
  %arrayidx40.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul36.3, ptr addrspace(1) %arrayidx40.3, align 4, !tbaa !8
  %mul36.4 = fmul fast float %24, %36
  %arrayidx40.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul36.4, ptr addrspace(1) %arrayidx40.4, align 4, !tbaa !8
  %mul36.5 = fmul fast float %25, %36
  %arrayidx40.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul36.5, ptr addrspace(1) %arrayidx40.5, align 4, !tbaa !8
  %mul36.6 = fmul fast float %26, %36
  %arrayidx40.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul36.6, ptr addrspace(1) %arrayidx40.6, align 4, !tbaa !8
  %mul36.7 = fmul fast float %27, %36
  %arrayidx40.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul36.7, ptr addrspace(1) %arrayidx40.7, align 4, !tbaa !8
  %mul36.8 = fmul fast float %28, %36
  %arrayidx40.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul36.8, ptr addrspace(1) %arrayidx40.8, align 4, !tbaa !8
  %mul36.9 = fmul fast float %29, %36
  %arrayidx40.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul36.9, ptr addrspace(1) %arrayidx40.9, align 4, !tbaa !8
  %mul36.10 = fmul fast float %30, %36
  %arrayidx40.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul36.10, ptr addrspace(1) %arrayidx40.10, align 4, !tbaa !8
  %mul36.11 = fmul fast float %31, %36
  %arrayidx40.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul36.11, ptr addrspace(1) %arrayidx40.11, align 4, !tbaa !8
  %mul36.12 = fmul fast float %32, %36
  %arrayidx40.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul36.12, ptr addrspace(1) %arrayidx40.12, align 4, !tbaa !8
  %mul36.13 = fmul fast float %33, %36
  %arrayidx40.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul36.13, ptr addrspace(1) %arrayidx40.13, align 4, !tbaa !8
  %mul36.14 = fmul fast float %34, %36
  %arrayidx40.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul36.14, ptr addrspace(1) %arrayidx40.14, align 4, !tbaa !8
  %mul36.15 = fmul fast float %35, %36
  %arrayidx40.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul36.15, ptr addrspace(1) %arrayidx40.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @s2_exp2f_log2e(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef nofpclass(nan inf) %scale) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %2 = shl i32 %1, 12
  %3 = shl nuw nsw i32 %0, 4
  %mul = add i32 %2, %3
  %idxprom = zext i32 %mul to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom
  %add.1 = or disjoint i32 %mul, 1
  %idxprom.1 = zext i32 %add.1 to i64
  %add.2 = or disjoint i32 %mul, 2
  %idxprom.2 = zext i32 %add.2 to i64
  %add.3 = or disjoint i32 %mul, 3
  %idxprom.3 = zext i32 %add.3 to i64
  %add.4 = or disjoint i32 %mul, 4
  %idxprom.4 = zext i32 %add.4 to i64
  %add.5 = or disjoint i32 %mul, 5
  %idxprom.5 = zext i32 %add.5 to i64
  %add.6 = or disjoint i32 %mul, 6
  %idxprom.6 = zext i32 %add.6 to i64
  %add.7 = or disjoint i32 %mul, 7
  %idxprom.7 = zext i32 %add.7 to i64
  %add.8 = or disjoint i32 %mul, 8
  %idxprom.8 = zext i32 %add.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.8
  %add.9 = or disjoint i32 %mul, 9
  %idxprom.9 = zext i32 %add.9 to i64
  %add.10 = or disjoint i32 %mul, 10
  %idxprom.10 = zext i32 %add.10 to i64
  %add.11 = or disjoint i32 %mul, 11
  %idxprom.11 = zext i32 %add.11 to i64
  %add.12 = or disjoint i32 %mul, 12
  %idxprom.12 = zext i32 %add.12 to i64
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %mul18 = fmul fast float %scale, 0x3FF7154760000000
  %4 = load <8 x float>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %5 = extractelement <8 x float> %4, i64 0
  %.m.0 = tail call fast float @llvm.maxnum.f32(float %5, float 0xC7EC363CC0000000)
  %6 = extractelement <8 x float> %4, i64 1
  %.m.0.1 = tail call fast float @llvm.maxnum.f32(float %6, float %.m.0)
  %7 = extractelement <8 x float> %4, i64 2
  %.m.0.2 = tail call fast float @llvm.maxnum.f32(float %7, float %.m.0.1)
  %8 = extractelement <8 x float> %4, i64 3
  %.m.0.3 = tail call fast float @llvm.maxnum.f32(float %8, float %.m.0.2)
  %9 = extractelement <8 x float> %4, i64 4
  %.m.0.4 = tail call fast float @llvm.maxnum.f32(float %9, float %.m.0.3)
  %10 = extractelement <8 x float> %4, i64 5
  %.m.0.5 = tail call fast float @llvm.maxnum.f32(float %10, float %.m.0.4)
  %11 = extractelement <8 x float> %4, i64 6
  %.m.0.6 = tail call fast float @llvm.maxnum.f32(float %11, float %.m.0.5)
  %12 = extractelement <8 x float> %4, i64 7
  %.m.0.7 = tail call fast float @llvm.maxnum.f32(float %12, float %.m.0.6)
  %13 = insertelement <8 x float> poison, float %mul18, i64 0
  %14 = shufflevector <8 x float> %13, <8 x float> poison, <8 x i32> zeroinitializer
  %15 = load <8 x float>, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %16 = extractelement <8 x float> %15, i64 0
  %.m.0.8 = tail call fast float @llvm.maxnum.f32(float %16, float %.m.0.7)
  %17 = extractelement <8 x float> %15, i64 1
  %.m.0.9 = tail call fast float @llvm.maxnum.f32(float %17, float %.m.0.8)
  %18 = extractelement <8 x float> %15, i64 2
  %.m.0.10 = tail call fast float @llvm.maxnum.f32(float %18, float %.m.0.9)
  %19 = extractelement <8 x float> %15, i64 3
  %.m.0.11 = tail call fast float @llvm.maxnum.f32(float %19, float %.m.0.10)
  %20 = extractelement <8 x float> %15, i64 4
  %.m.0.12 = tail call fast float @llvm.maxnum.f32(float %20, float %.m.0.11)
  %21 = extractelement <8 x float> %15, i64 5
  %.m.0.13 = tail call fast float @llvm.maxnum.f32(float %21, float %.m.0.12)
  %22 = extractelement <8 x float> %15, i64 6
  %.m.0.14 = tail call fast float @llvm.maxnum.f32(float %22, float %.m.0.13)
  %23 = extractelement <8 x float> %15, i64 7
  %.m.0.15 = tail call fast float @llvm.maxnum.f32(float %23, float %.m.0.14)
  %24 = insertelement <8 x float> poison, float %.m.0.15, i64 0
  %25 = shufflevector <8 x float> %24, <8 x float> poison, <8 x i32> zeroinitializer
  %26 = fsub fast <8 x float> %4, %25
  %27 = fmul fast <8 x float> %14, %26
  %28 = tail call fast <8 x float> @llvm.exp2.v8f32(<8 x float> %27)
  %29 = fsub fast <8 x float> %15, %25
  %30 = fmul fast <8 x float> %14, %29
  %31 = tail call fast <8 x float> @llvm.exp2.v8f32(<8 x float> %30)
  %rdx.op = fadd fast <8 x float> %28, %31
  %32 = tail call fast float @llvm.vector.reduce.fadd.v8f32(float 0.000000e+00, <8 x float> %rdx.op)
  %33 = tail call fast float @llvm.amdgcn.rcp.f32(float %32)
  %34 = extractelement <8 x float> %28, i64 0
  %mul37 = fmul fast float %34, %33
  %arrayidx41 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul37, ptr addrspace(1) %arrayidx41, align 4, !tbaa !8
  %35 = extractelement <8 x float> %28, i64 1
  %mul37.1 = fmul fast float %35, %33
  %arrayidx41.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul37.1, ptr addrspace(1) %arrayidx41.1, align 4, !tbaa !8
  %36 = extractelement <8 x float> %28, i64 2
  %mul37.2 = fmul fast float %36, %33
  %arrayidx41.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul37.2, ptr addrspace(1) %arrayidx41.2, align 4, !tbaa !8
  %37 = extractelement <8 x float> %28, i64 3
  %mul37.3 = fmul fast float %37, %33
  %arrayidx41.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul37.3, ptr addrspace(1) %arrayidx41.3, align 4, !tbaa !8
  %38 = extractelement <8 x float> %28, i64 4
  %mul37.4 = fmul fast float %38, %33
  %arrayidx41.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul37.4, ptr addrspace(1) %arrayidx41.4, align 4, !tbaa !8
  %39 = extractelement <8 x float> %28, i64 5
  %mul37.5 = fmul fast float %39, %33
  %arrayidx41.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul37.5, ptr addrspace(1) %arrayidx41.5, align 4, !tbaa !8
  %40 = extractelement <8 x float> %28, i64 6
  %mul37.6 = fmul fast float %40, %33
  %arrayidx41.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul37.6, ptr addrspace(1) %arrayidx41.6, align 4, !tbaa !8
  %41 = extractelement <8 x float> %28, i64 7
  %mul37.7 = fmul fast float %41, %33
  %arrayidx41.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul37.7, ptr addrspace(1) %arrayidx41.7, align 4, !tbaa !8
  %42 = extractelement <8 x float> %31, i64 0
  %mul37.8 = fmul fast float %42, %33
  %arrayidx41.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul37.8, ptr addrspace(1) %arrayidx41.8, align 4, !tbaa !8
  %43 = extractelement <8 x float> %31, i64 1
  %mul37.9 = fmul fast float %43, %33
  %arrayidx41.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul37.9, ptr addrspace(1) %arrayidx41.9, align 4, !tbaa !8
  %44 = extractelement <8 x float> %31, i64 2
  %mul37.10 = fmul fast float %44, %33
  %arrayidx41.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul37.10, ptr addrspace(1) %arrayidx41.10, align 4, !tbaa !8
  %45 = extractelement <8 x float> %31, i64 3
  %mul37.11 = fmul fast float %45, %33
  %arrayidx41.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul37.11, ptr addrspace(1) %arrayidx41.11, align 4, !tbaa !8
  %46 = extractelement <8 x float> %31, i64 4
  %mul37.12 = fmul fast float %46, %33
  %arrayidx41.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul37.12, ptr addrspace(1) %arrayidx41.12, align 4, !tbaa !8
  %47 = extractelement <8 x float> %31, i64 5
  %mul37.13 = fmul fast float %47, %33
  %arrayidx41.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul37.13, ptr addrspace(1) %arrayidx41.13, align 4, !tbaa !8
  %48 = extractelement <8 x float> %31, i64 6
  %mul37.14 = fmul fast float %48, %33
  %arrayidx41.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul37.14, ptr addrspace(1) %arrayidx41.14, align 4, !tbaa !8
  %49 = extractelement <8 x float> %31, i64 7
  %mul37.15 = fmul fast float %49, %33
  %arrayidx41.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul37.15, ptr addrspace(1) %arrayidx41.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @s3_amdgcn_exp2_log2e(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef nofpclass(nan inf) %scale) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %2 = shl i32 %1, 12
  %3 = shl nuw nsw i32 %0, 4
  %mul = add i32 %2, %3
  %idxprom = zext i32 %mul to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %.m.0 = tail call fast float @llvm.maxnum.f32(float %4, float 0xC7EC363CC0000000)
  %add.1 = or disjoint i32 %mul, 1
  %idxprom.1 = zext i32 %add.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.1
  %5 = load float, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %.m.0.1 = tail call fast float @llvm.maxnum.f32(float %5, float %.m.0)
  %add.2 = or disjoint i32 %mul, 2
  %idxprom.2 = zext i32 %add.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.2
  %6 = load float, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %.m.0.2 = tail call fast float @llvm.maxnum.f32(float %6, float %.m.0.1)
  %add.3 = or disjoint i32 %mul, 3
  %idxprom.3 = zext i32 %add.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.3
  %7 = load float, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %.m.0.3 = tail call fast float @llvm.maxnum.f32(float %7, float %.m.0.2)
  %add.4 = or disjoint i32 %mul, 4
  %idxprom.4 = zext i32 %add.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.4
  %8 = load float, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %.m.0.4 = tail call fast float @llvm.maxnum.f32(float %8, float %.m.0.3)
  %add.5 = or disjoint i32 %mul, 5
  %idxprom.5 = zext i32 %add.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.5
  %9 = load float, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %.m.0.5 = tail call fast float @llvm.maxnum.f32(float %9, float %.m.0.4)
  %add.6 = or disjoint i32 %mul, 6
  %idxprom.6 = zext i32 %add.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.6
  %10 = load float, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %.m.0.6 = tail call fast float @llvm.maxnum.f32(float %10, float %.m.0.5)
  %add.7 = or disjoint i32 %mul, 7
  %idxprom.7 = zext i32 %add.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.7
  %11 = load float, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %.m.0.7 = tail call fast float @llvm.maxnum.f32(float %11, float %.m.0.6)
  %add.8 = or disjoint i32 %mul, 8
  %idxprom.8 = zext i32 %add.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.8
  %12 = load float, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %.m.0.8 = tail call fast float @llvm.maxnum.f32(float %12, float %.m.0.7)
  %add.9 = or disjoint i32 %mul, 9
  %idxprom.9 = zext i32 %add.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.9
  %13 = load float, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !8
  %.m.0.9 = tail call fast float @llvm.maxnum.f32(float %13, float %.m.0.8)
  %add.10 = or disjoint i32 %mul, 10
  %idxprom.10 = zext i32 %add.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.10
  %14 = load float, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !8
  %.m.0.10 = tail call fast float @llvm.maxnum.f32(float %14, float %.m.0.9)
  %add.11 = or disjoint i32 %mul, 11
  %idxprom.11 = zext i32 %add.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.11
  %15 = load float, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !8
  %.m.0.11 = tail call fast float @llvm.maxnum.f32(float %15, float %.m.0.10)
  %add.12 = or disjoint i32 %mul, 12
  %idxprom.12 = zext i32 %add.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.12
  %16 = load float, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %.m.0.12 = tail call fast float @llvm.maxnum.f32(float %16, float %.m.0.11)
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.13
  %17 = load float, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %.m.0.13 = tail call fast float @llvm.maxnum.f32(float %17, float %.m.0.12)
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.14
  %18 = load float, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %.m.0.14 = tail call fast float @llvm.maxnum.f32(float %18, float %.m.0.13)
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.15
  %19 = load float, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %.m.0.15 = tail call fast float @llvm.maxnum.f32(float %19, float %.m.0.14)
  %mul18 = fmul fast float %scale, 0x3FF7154760000000
  %sub = fsub fast float %4, %.m.0.15
  %mul19 = fmul fast float %mul18, %sub
  %20 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19)
  %sub.1 = fsub fast float %5, %.m.0.15
  %mul19.1 = fmul fast float %mul18, %sub.1
  %21 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.1)
  %add24.1 = fadd fast float %21, %20
  %sub.2 = fsub fast float %6, %.m.0.15
  %mul19.2 = fmul fast float %mul18, %sub.2
  %22 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.2)
  %add24.2 = fadd fast float %22, %add24.1
  %sub.3 = fsub fast float %7, %.m.0.15
  %mul19.3 = fmul fast float %mul18, %sub.3
  %23 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.3)
  %add24.3 = fadd fast float %23, %add24.2
  %sub.4 = fsub fast float %8, %.m.0.15
  %mul19.4 = fmul fast float %mul18, %sub.4
  %24 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.4)
  %add24.4 = fadd fast float %24, %add24.3
  %sub.5 = fsub fast float %9, %.m.0.15
  %mul19.5 = fmul fast float %mul18, %sub.5
  %25 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.5)
  %add24.5 = fadd fast float %25, %add24.4
  %sub.6 = fsub fast float %10, %.m.0.15
  %mul19.6 = fmul fast float %mul18, %sub.6
  %26 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.6)
  %add24.6 = fadd fast float %26, %add24.5
  %sub.7 = fsub fast float %11, %.m.0.15
  %mul19.7 = fmul fast float %mul18, %sub.7
  %27 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.7)
  %add24.7 = fadd fast float %27, %add24.6
  %sub.8 = fsub fast float %12, %.m.0.15
  %mul19.8 = fmul fast float %mul18, %sub.8
  %28 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.8)
  %add24.8 = fadd fast float %28, %add24.7
  %sub.9 = fsub fast float %13, %.m.0.15
  %mul19.9 = fmul fast float %mul18, %sub.9
  %29 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.9)
  %add24.9 = fadd fast float %29, %add24.8
  %sub.10 = fsub fast float %14, %.m.0.15
  %mul19.10 = fmul fast float %mul18, %sub.10
  %30 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.10)
  %add24.10 = fadd fast float %30, %add24.9
  %sub.11 = fsub fast float %15, %.m.0.15
  %mul19.11 = fmul fast float %mul18, %sub.11
  %31 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.11)
  %add24.11 = fadd fast float %31, %add24.10
  %sub.12 = fsub fast float %16, %.m.0.15
  %mul19.12 = fmul fast float %mul18, %sub.12
  %32 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.12)
  %add24.12 = fadd fast float %32, %add24.11
  %sub.13 = fsub fast float %17, %.m.0.15
  %mul19.13 = fmul fast float %mul18, %sub.13
  %33 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.13)
  %add24.13 = fadd fast float %33, %add24.12
  %sub.14 = fsub fast float %18, %.m.0.15
  %mul19.14 = fmul fast float %mul18, %sub.14
  %34 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.14)
  %add24.14 = fadd fast float %34, %add24.13
  %sub.15 = fsub fast float %19, %.m.0.15
  %mul19.15 = fmul fast float %mul18, %sub.15
  %35 = tail call fast float @llvm.amdgcn.exp2.f32(float %mul19.15)
  %add24.15 = fadd fast float %35, %add24.14
  %36 = tail call fast float @llvm.amdgcn.rcp.f32(float %add24.15)
  %mul36 = fmul fast float %20, %36
  %arrayidx40 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul36, ptr addrspace(1) %arrayidx40, align 4, !tbaa !8
  %mul36.1 = fmul fast float %21, %36
  %arrayidx40.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul36.1, ptr addrspace(1) %arrayidx40.1, align 4, !tbaa !8
  %mul36.2 = fmul fast float %22, %36
  %arrayidx40.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul36.2, ptr addrspace(1) %arrayidx40.2, align 4, !tbaa !8
  %mul36.3 = fmul fast float %23, %36
  %arrayidx40.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul36.3, ptr addrspace(1) %arrayidx40.3, align 4, !tbaa !8
  %mul36.4 = fmul fast float %24, %36
  %arrayidx40.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul36.4, ptr addrspace(1) %arrayidx40.4, align 4, !tbaa !8
  %mul36.5 = fmul fast float %25, %36
  %arrayidx40.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul36.5, ptr addrspace(1) %arrayidx40.5, align 4, !tbaa !8
  %mul36.6 = fmul fast float %26, %36
  %arrayidx40.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul36.6, ptr addrspace(1) %arrayidx40.6, align 4, !tbaa !8
  %mul36.7 = fmul fast float %27, %36
  %arrayidx40.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul36.7, ptr addrspace(1) %arrayidx40.7, align 4, !tbaa !8
  %mul36.8 = fmul fast float %28, %36
  %arrayidx40.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul36.8, ptr addrspace(1) %arrayidx40.8, align 4, !tbaa !8
  %mul36.9 = fmul fast float %29, %36
  %arrayidx40.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul36.9, ptr addrspace(1) %arrayidx40.9, align 4, !tbaa !8
  %mul36.10 = fmul fast float %30, %36
  %arrayidx40.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul36.10, ptr addrspace(1) %arrayidx40.10, align 4, !tbaa !8
  %mul36.11 = fmul fast float %31, %36
  %arrayidx40.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul36.11, ptr addrspace(1) %arrayidx40.11, align 4, !tbaa !8
  %mul36.12 = fmul fast float %32, %36
  %arrayidx40.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul36.12, ptr addrspace(1) %arrayidx40.12, align 4, !tbaa !8
  %mul36.13 = fmul fast float %33, %36
  %arrayidx40.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul36.13, ptr addrspace(1) %arrayidx40.13, align 4, !tbaa !8
  %mul36.14 = fmul fast float %34, %36
  %arrayidx40.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul36.14, ptr addrspace(1) %arrayidx40.14, align 4, !tbaa !8
  %mul36.15 = fmul fast float %35, %36
  %arrayidx40.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul36.15, ptr addrspace(1) %arrayidx40.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp2.f32(float) #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.log.f32(float) #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.log2.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.exp.v8f32(<8 x float>) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.v8f32(float, <8 x float>) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.exp2.v8f32(<8 x float>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #1 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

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