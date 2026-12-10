; ModuleID = '/app/example.cpp'
source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_c4381ac10fcee25c = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_c4381ac10fcee25c to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @e0_expf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract noundef float @llvm.exp.f32(float %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @e1_fast_expf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %mul.i7 = fmul contract float %2, 0x3FF7154760000000
  %3 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i7)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @e2_exp2f(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract noundef float @llvm.exp2.f32(float %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @e3_amdgcn_exp2(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract float @llvm.amdgcn.exp2.f32(float %2)
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.exp2.f32(float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @l0_logf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract noundef float @llvm.log.f32(float %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @l1_fast_logf(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract noundef float @llvm.log.f32(float %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @l2_log2f(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract noundef float @llvm.log2.f32(float %2)
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @l3_amdgcn_log(ptr addrspace(1) noundef readonly captures(none) %x.coerce, ptr addrspace(1) noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul.i = shl i32 %1, 8
  %add.i = add i32 %mul.i, %0
  %idxprom = zext i32 %add.i to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract float @llvm.amdgcn.log.f32(float %2)
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.log.f32(float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @s0_expf(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef %scale) local_unnamed_addr #0 {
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
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.12
  %4 = load float, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.13
  %5 = load float, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.14
  %6 = load float, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.15
  %7 = load float, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %8 = load <8 x float>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %9 = extractelement <8 x float> %8, i64 0
  %cmp7 = fcmp contract ogt float %9, 0xC7EC363CC0000000
  %.m.0 = select contract i1 %cmp7, float %9, float 0xC7EC363CC0000000
  %10 = extractelement <8 x float> %8, i64 1
  %cmp7.1 = fcmp contract ogt float %10, %.m.0
  %.m.0.1 = select contract i1 %cmp7.1, float %10, float %.m.0
  %11 = extractelement <8 x float> %8, i64 2
  %cmp7.2 = fcmp contract ogt float %11, %.m.0.1
  %.m.0.2 = select contract i1 %cmp7.2, float %11, float %.m.0.1
  %12 = extractelement <8 x float> %8, i64 3
  %cmp7.3 = fcmp contract ogt float %12, %.m.0.2
  %.m.0.3 = select contract i1 %cmp7.3, float %12, float %.m.0.2
  %13 = extractelement <8 x float> %8, i64 4
  %cmp7.4 = fcmp contract ogt float %13, %.m.0.3
  %.m.0.4 = select contract i1 %cmp7.4, float %13, float %.m.0.3
  %14 = extractelement <8 x float> %8, i64 5
  %cmp7.5 = fcmp contract ogt float %14, %.m.0.4
  %.m.0.5 = select contract i1 %cmp7.5, float %14, float %.m.0.4
  %15 = extractelement <8 x float> %8, i64 6
  %cmp7.6 = fcmp contract ogt float %15, %.m.0.5
  %.m.0.6 = select contract i1 %cmp7.6, float %15, float %.m.0.5
  %16 = extractelement <8 x float> %8, i64 7
  %cmp7.7 = fcmp contract ogt float %16, %.m.0.6
  %.m.0.7 = select contract i1 %cmp7.7, float %16, float %.m.0.6
  %17 = insertelement <8 x float> poison, float %scale, i64 0
  %18 = shufflevector <8 x float> %17, <8 x float> poison, <8 x i32> zeroinitializer
  %19 = load <4 x float>, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %20 = extractelement <4 x float> %19, i64 0
  %cmp7.8 = fcmp contract ogt float %20, %.m.0.7
  %.m.0.8 = select contract i1 %cmp7.8, float %20, float %.m.0.7
  %21 = extractelement <4 x float> %19, i64 1
  %cmp7.9 = fcmp contract ogt float %21, %.m.0.8
  %.m.0.9 = select contract i1 %cmp7.9, float %21, float %.m.0.8
  %22 = extractelement <4 x float> %19, i64 2
  %cmp7.10 = fcmp contract ogt float %22, %.m.0.9
  %.m.0.10 = select contract i1 %cmp7.10, float %22, float %.m.0.9
  %23 = extractelement <4 x float> %19, i64 3
  %cmp7.11 = fcmp contract ogt float %23, %.m.0.10
  %.m.0.11 = select contract i1 %cmp7.11, float %23, float %.m.0.10
  %cmp7.12 = fcmp contract ogt float %4, %.m.0.11
  %.m.0.12 = select contract i1 %cmp7.12, float %4, float %.m.0.11
  %cmp7.13 = fcmp contract ogt float %5, %.m.0.12
  %.m.0.13 = select contract i1 %cmp7.13, float %5, float %.m.0.12
  %cmp7.14 = fcmp contract ogt float %6, %.m.0.13
  %.m.0.14 = select contract i1 %cmp7.14, float %6, float %.m.0.13
  %cmp7.15 = fcmp contract ogt float %7, %.m.0.14
  %.m.0.15 = select contract i1 %cmp7.15, float %7, float %.m.0.14
  %24 = insertelement <8 x float> poison, float %.m.0.15, i64 0
  %25 = shufflevector <8 x float> %24, <8 x float> poison, <8 x i32> zeroinitializer
  %26 = fsub contract <8 x float> %8, %25
  %27 = fmul contract <8 x float> %18, %26
  %28 = tail call contract <8 x float> @llvm.exp.v8f32(<8 x float> %27)
  %29 = extractelement <8 x float> %28, i64 0
  %30 = extractelement <8 x float> %28, i64 1
  %add24.1 = fadd contract float %29, %30
  %31 = extractelement <8 x float> %28, i64 2
  %add24.2 = fadd contract float %add24.1, %31
  %32 = extractelement <8 x float> %28, i64 3
  %add24.3 = fadd contract float %add24.2, %32
  %33 = extractelement <8 x float> %28, i64 4
  %add24.4 = fadd contract float %add24.3, %33
  %34 = extractelement <8 x float> %28, i64 5
  %add24.5 = fadd contract float %add24.4, %34
  %35 = extractelement <8 x float> %28, i64 6
  %add24.6 = fadd contract float %add24.5, %35
  %36 = extractelement <8 x float> %28, i64 7
  %add24.7 = fadd contract float %add24.6, %36
  %37 = insertelement <4 x float> poison, float %.m.0.15, i64 0
  %38 = shufflevector <4 x float> %37, <4 x float> poison, <4 x i32> zeroinitializer
  %39 = fsub contract <4 x float> %19, %38
  %40 = insertelement <4 x float> poison, float %scale, i64 0
  %41 = shufflevector <4 x float> %40, <4 x float> poison, <4 x i32> zeroinitializer
  %42 = fmul contract <4 x float> %41, %39
  %43 = tail call contract <4 x float> @llvm.exp.v4f32(<4 x float> %42)
  %44 = extractelement <4 x float> %43, i64 0
  %add24.8 = fadd contract float %add24.7, %44
  %45 = extractelement <4 x float> %43, i64 1
  %add24.9 = fadd contract float %add24.8, %45
  %46 = extractelement <4 x float> %43, i64 2
  %add24.10 = fadd contract float %add24.9, %46
  %47 = extractelement <4 x float> %43, i64 3
  %add24.11 = fadd contract float %add24.10, %47
  %sub.12 = fsub contract float %4, %.m.0.15
  %mul18.12 = fmul contract float %scale, %sub.12
  %48 = tail call contract noundef float @llvm.exp.f32(float %mul18.12)
  %add24.12 = fadd contract float %add24.11, %48
  %sub.13 = fsub contract float %5, %.m.0.15
  %mul18.13 = fmul contract float %scale, %sub.13
  %49 = tail call contract noundef float @llvm.exp.f32(float %mul18.13)
  %add24.13 = fadd contract float %add24.12, %49
  %sub.14 = fsub contract float %6, %.m.0.15
  %mul18.14 = fmul contract float %scale, %sub.14
  %50 = tail call contract noundef float @llvm.exp.f32(float %mul18.14)
  %add24.14 = fadd contract float %add24.13, %50
  %sub.15 = fsub contract float %7, %.m.0.15
  %mul18.15 = fmul contract float %scale, %sub.15
  %51 = tail call contract noundef float @llvm.exp.f32(float %mul18.15)
  %add24.15 = fadd contract float %add24.14, %51
  %52 = tail call contract float @llvm.amdgcn.rcp.f32(float %add24.15)
  %mul36 = fmul contract float %52, %29
  %arrayidx40 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul36, ptr addrspace(1) %arrayidx40, align 4, !tbaa !8
  %mul36.1 = fmul contract float %52, %30
  %arrayidx40.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul36.1, ptr addrspace(1) %arrayidx40.1, align 4, !tbaa !8
  %mul36.2 = fmul contract float %52, %31
  %arrayidx40.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul36.2, ptr addrspace(1) %arrayidx40.2, align 4, !tbaa !8
  %mul36.3 = fmul contract float %52, %32
  %arrayidx40.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul36.3, ptr addrspace(1) %arrayidx40.3, align 4, !tbaa !8
  %mul36.4 = fmul contract float %52, %33
  %arrayidx40.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul36.4, ptr addrspace(1) %arrayidx40.4, align 4, !tbaa !8
  %mul36.5 = fmul contract float %52, %34
  %arrayidx40.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul36.5, ptr addrspace(1) %arrayidx40.5, align 4, !tbaa !8
  %mul36.6 = fmul contract float %52, %35
  %arrayidx40.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul36.6, ptr addrspace(1) %arrayidx40.6, align 4, !tbaa !8
  %mul36.7 = fmul contract float %52, %36
  %arrayidx40.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul36.7, ptr addrspace(1) %arrayidx40.7, align 4, !tbaa !8
  %mul36.8 = fmul contract float %52, %44
  %arrayidx40.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul36.8, ptr addrspace(1) %arrayidx40.8, align 4, !tbaa !8
  %mul36.9 = fmul contract float %52, %45
  %arrayidx40.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul36.9, ptr addrspace(1) %arrayidx40.9, align 4, !tbaa !8
  %mul36.10 = fmul contract float %52, %46
  %arrayidx40.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul36.10, ptr addrspace(1) %arrayidx40.10, align 4, !tbaa !8
  %mul36.11 = fmul contract float %52, %47
  %arrayidx40.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul36.11, ptr addrspace(1) %arrayidx40.11, align 4, !tbaa !8
  %mul36.12 = fmul contract float %52, %48
  %arrayidx40.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul36.12, ptr addrspace(1) %arrayidx40.12, align 4, !tbaa !8
  %mul36.13 = fmul contract float %52, %49
  %arrayidx40.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul36.13, ptr addrspace(1) %arrayidx40.13, align 4, !tbaa !8
  %mul36.14 = fmul contract float %52, %50
  %arrayidx40.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul36.14, ptr addrspace(1) %arrayidx40.14, align 4, !tbaa !8
  %mul36.15 = fmul contract float %52, %51
  %arrayidx40.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul36.15, ptr addrspace(1) %arrayidx40.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.rcp.f32(float) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @s1_fast_expf(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef %scale) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %2 = shl i32 %1, 12
  %3 = shl nuw nsw i32 %0, 4
  %mul = add i32 %2, %3
  %idxprom = zext i32 %mul to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %cmp7 = fcmp contract ogt float %4, 0xC7EC363CC0000000
  %.m.0 = select contract i1 %cmp7, float %4, float 0xC7EC363CC0000000
  %add.1 = or disjoint i32 %mul, 1
  %idxprom.1 = zext i32 %add.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.1
  %5 = load float, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %cmp7.1 = fcmp contract ogt float %5, %.m.0
  %.m.0.1 = select contract i1 %cmp7.1, float %5, float %.m.0
  %add.2 = or disjoint i32 %mul, 2
  %idxprom.2 = zext i32 %add.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.2
  %6 = load float, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %cmp7.2 = fcmp contract ogt float %6, %.m.0.1
  %.m.0.2 = select contract i1 %cmp7.2, float %6, float %.m.0.1
  %add.3 = or disjoint i32 %mul, 3
  %idxprom.3 = zext i32 %add.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.3
  %7 = load float, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %cmp7.3 = fcmp contract ogt float %7, %.m.0.2
  %.m.0.3 = select contract i1 %cmp7.3, float %7, float %.m.0.2
  %add.4 = or disjoint i32 %mul, 4
  %idxprom.4 = zext i32 %add.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.4
  %8 = load float, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %cmp7.4 = fcmp contract ogt float %8, %.m.0.3
  %.m.0.4 = select contract i1 %cmp7.4, float %8, float %.m.0.3
  %add.5 = or disjoint i32 %mul, 5
  %idxprom.5 = zext i32 %add.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.5
  %9 = load float, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %cmp7.5 = fcmp contract ogt float %9, %.m.0.4
  %.m.0.5 = select contract i1 %cmp7.5, float %9, float %.m.0.4
  %add.6 = or disjoint i32 %mul, 6
  %idxprom.6 = zext i32 %add.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.6
  %10 = load float, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %cmp7.6 = fcmp contract ogt float %10, %.m.0.5
  %.m.0.6 = select contract i1 %cmp7.6, float %10, float %.m.0.5
  %add.7 = or disjoint i32 %mul, 7
  %idxprom.7 = zext i32 %add.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.7
  %11 = load float, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %cmp7.7 = fcmp contract ogt float %11, %.m.0.6
  %.m.0.7 = select contract i1 %cmp7.7, float %11, float %.m.0.6
  %add.8 = or disjoint i32 %mul, 8
  %idxprom.8 = zext i32 %add.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.8
  %12 = load float, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %cmp7.8 = fcmp contract ogt float %12, %.m.0.7
  %.m.0.8 = select contract i1 %cmp7.8, float %12, float %.m.0.7
  %add.9 = or disjoint i32 %mul, 9
  %idxprom.9 = zext i32 %add.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.9
  %13 = load float, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !8
  %cmp7.9 = fcmp contract ogt float %13, %.m.0.8
  %.m.0.9 = select contract i1 %cmp7.9, float %13, float %.m.0.8
  %add.10 = or disjoint i32 %mul, 10
  %idxprom.10 = zext i32 %add.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.10
  %14 = load float, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !8
  %cmp7.10 = fcmp contract ogt float %14, %.m.0.9
  %.m.0.10 = select contract i1 %cmp7.10, float %14, float %.m.0.9
  %add.11 = or disjoint i32 %mul, 11
  %idxprom.11 = zext i32 %add.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.11
  %15 = load float, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !8
  %cmp7.11 = fcmp contract ogt float %15, %.m.0.10
  %.m.0.11 = select contract i1 %cmp7.11, float %15, float %.m.0.10
  %add.12 = or disjoint i32 %mul, 12
  %idxprom.12 = zext i32 %add.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.12
  %16 = load float, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %cmp7.12 = fcmp contract ogt float %16, %.m.0.11
  %.m.0.12 = select contract i1 %cmp7.12, float %16, float %.m.0.11
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.13
  %17 = load float, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %cmp7.13 = fcmp contract ogt float %17, %.m.0.12
  %.m.0.13 = select contract i1 %cmp7.13, float %17, float %.m.0.12
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.14
  %18 = load float, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %cmp7.14 = fcmp contract ogt float %18, %.m.0.13
  %.m.0.14 = select contract i1 %cmp7.14, float %18, float %.m.0.13
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.15
  %19 = load float, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %cmp7.15 = fcmp contract ogt float %19, %.m.0.14
  %.m.0.15 = select contract i1 %cmp7.15, float %19, float %.m.0.14
  %sub = fsub contract float %4, %.m.0.15
  %mul18 = fmul contract float %scale, %sub
  %mul.i60 = fmul contract float %mul18, 0x3FF7154760000000
  %20 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60)
  %sub.1 = fsub contract float %5, %.m.0.15
  %mul18.1 = fmul contract float %scale, %sub.1
  %mul.i60.1 = fmul contract float %mul18.1, 0x3FF7154760000000
  %21 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.1)
  %add24.1 = fadd contract float %20, %21
  %sub.2 = fsub contract float %6, %.m.0.15
  %mul18.2 = fmul contract float %scale, %sub.2
  %mul.i60.2 = fmul contract float %mul18.2, 0x3FF7154760000000
  %22 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.2)
  %add24.2 = fadd contract float %add24.1, %22
  %sub.3 = fsub contract float %7, %.m.0.15
  %mul18.3 = fmul contract float %scale, %sub.3
  %mul.i60.3 = fmul contract float %mul18.3, 0x3FF7154760000000
  %23 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.3)
  %add24.3 = fadd contract float %add24.2, %23
  %sub.4 = fsub contract float %8, %.m.0.15
  %mul18.4 = fmul contract float %scale, %sub.4
  %mul.i60.4 = fmul contract float %mul18.4, 0x3FF7154760000000
  %24 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.4)
  %add24.4 = fadd contract float %add24.3, %24
  %sub.5 = fsub contract float %9, %.m.0.15
  %mul18.5 = fmul contract float %scale, %sub.5
  %mul.i60.5 = fmul contract float %mul18.5, 0x3FF7154760000000
  %25 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.5)
  %add24.5 = fadd contract float %add24.4, %25
  %sub.6 = fsub contract float %10, %.m.0.15
  %mul18.6 = fmul contract float %scale, %sub.6
  %mul.i60.6 = fmul contract float %mul18.6, 0x3FF7154760000000
  %26 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.6)
  %add24.6 = fadd contract float %add24.5, %26
  %sub.7 = fsub contract float %11, %.m.0.15
  %mul18.7 = fmul contract float %scale, %sub.7
  %mul.i60.7 = fmul contract float %mul18.7, 0x3FF7154760000000
  %27 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.7)
  %add24.7 = fadd contract float %add24.6, %27
  %sub.8 = fsub contract float %12, %.m.0.15
  %mul18.8 = fmul contract float %scale, %sub.8
  %mul.i60.8 = fmul contract float %mul18.8, 0x3FF7154760000000
  %28 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.8)
  %add24.8 = fadd contract float %add24.7, %28
  %sub.9 = fsub contract float %13, %.m.0.15
  %mul18.9 = fmul contract float %scale, %sub.9
  %mul.i60.9 = fmul contract float %mul18.9, 0x3FF7154760000000
  %29 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.9)
  %add24.9 = fadd contract float %add24.8, %29
  %sub.10 = fsub contract float %14, %.m.0.15
  %mul18.10 = fmul contract float %scale, %sub.10
  %mul.i60.10 = fmul contract float %mul18.10, 0x3FF7154760000000
  %30 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.10)
  %add24.10 = fadd contract float %add24.9, %30
  %sub.11 = fsub contract float %15, %.m.0.15
  %mul18.11 = fmul contract float %scale, %sub.11
  %mul.i60.11 = fmul contract float %mul18.11, 0x3FF7154760000000
  %31 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.11)
  %add24.11 = fadd contract float %add24.10, %31
  %sub.12 = fsub contract float %16, %.m.0.15
  %mul18.12 = fmul contract float %scale, %sub.12
  %mul.i60.12 = fmul contract float %mul18.12, 0x3FF7154760000000
  %32 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.12)
  %add24.12 = fadd contract float %add24.11, %32
  %sub.13 = fsub contract float %17, %.m.0.15
  %mul18.13 = fmul contract float %scale, %sub.13
  %mul.i60.13 = fmul contract float %mul18.13, 0x3FF7154760000000
  %33 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.13)
  %add24.13 = fadd contract float %add24.12, %33
  %sub.14 = fsub contract float %18, %.m.0.15
  %mul18.14 = fmul contract float %scale, %sub.14
  %mul.i60.14 = fmul contract float %mul18.14, 0x3FF7154760000000
  %34 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.14)
  %add24.14 = fadd contract float %add24.13, %34
  %sub.15 = fsub contract float %19, %.m.0.15
  %mul18.15 = fmul contract float %scale, %sub.15
  %mul.i60.15 = fmul contract float %mul18.15, 0x3FF7154760000000
  %35 = tail call contract noundef float @llvm.amdgcn.exp2.f32(float %mul.i60.15)
  %add24.15 = fadd contract float %add24.14, %35
  %36 = tail call contract float @llvm.amdgcn.rcp.f32(float %add24.15)
  %mul36 = fmul contract float %36, %20
  %arrayidx40 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul36, ptr addrspace(1) %arrayidx40, align 4, !tbaa !8
  %mul36.1 = fmul contract float %36, %21
  %arrayidx40.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul36.1, ptr addrspace(1) %arrayidx40.1, align 4, !tbaa !8
  %mul36.2 = fmul contract float %36, %22
  %arrayidx40.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul36.2, ptr addrspace(1) %arrayidx40.2, align 4, !tbaa !8
  %mul36.3 = fmul contract float %36, %23
  %arrayidx40.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul36.3, ptr addrspace(1) %arrayidx40.3, align 4, !tbaa !8
  %mul36.4 = fmul contract float %36, %24
  %arrayidx40.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul36.4, ptr addrspace(1) %arrayidx40.4, align 4, !tbaa !8
  %mul36.5 = fmul contract float %36, %25
  %arrayidx40.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul36.5, ptr addrspace(1) %arrayidx40.5, align 4, !tbaa !8
  %mul36.6 = fmul contract float %36, %26
  %arrayidx40.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul36.6, ptr addrspace(1) %arrayidx40.6, align 4, !tbaa !8
  %mul36.7 = fmul contract float %36, %27
  %arrayidx40.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul36.7, ptr addrspace(1) %arrayidx40.7, align 4, !tbaa !8
  %mul36.8 = fmul contract float %36, %28
  %arrayidx40.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul36.8, ptr addrspace(1) %arrayidx40.8, align 4, !tbaa !8
  %mul36.9 = fmul contract float %36, %29
  %arrayidx40.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul36.9, ptr addrspace(1) %arrayidx40.9, align 4, !tbaa !8
  %mul36.10 = fmul contract float %36, %30
  %arrayidx40.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul36.10, ptr addrspace(1) %arrayidx40.10, align 4, !tbaa !8
  %mul36.11 = fmul contract float %36, %31
  %arrayidx40.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul36.11, ptr addrspace(1) %arrayidx40.11, align 4, !tbaa !8
  %mul36.12 = fmul contract float %36, %32
  %arrayidx40.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul36.12, ptr addrspace(1) %arrayidx40.12, align 4, !tbaa !8
  %mul36.13 = fmul contract float %36, %33
  %arrayidx40.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul36.13, ptr addrspace(1) %arrayidx40.13, align 4, !tbaa !8
  %mul36.14 = fmul contract float %36, %34
  %arrayidx40.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul36.14, ptr addrspace(1) %arrayidx40.14, align 4, !tbaa !8
  %mul36.15 = fmul contract float %36, %35
  %arrayidx40.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul36.15, ptr addrspace(1) %arrayidx40.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @s2_exp2f_log2e(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef %scale) local_unnamed_addr #0 {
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
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.12
  %4 = load float, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.13
  %5 = load float, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.14
  %6 = load float, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.15
  %7 = load float, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %mul18 = fmul contract float %scale, 0x3FF7154760000000
  %8 = load <8 x float>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %9 = extractelement <8 x float> %8, i64 0
  %cmp7 = fcmp contract ogt float %9, 0xC7EC363CC0000000
  %.m.0 = select contract i1 %cmp7, float %9, float 0xC7EC363CC0000000
  %10 = extractelement <8 x float> %8, i64 1
  %cmp7.1 = fcmp contract ogt float %10, %.m.0
  %.m.0.1 = select contract i1 %cmp7.1, float %10, float %.m.0
  %11 = extractelement <8 x float> %8, i64 2
  %cmp7.2 = fcmp contract ogt float %11, %.m.0.1
  %.m.0.2 = select contract i1 %cmp7.2, float %11, float %.m.0.1
  %12 = extractelement <8 x float> %8, i64 3
  %cmp7.3 = fcmp contract ogt float %12, %.m.0.2
  %.m.0.3 = select contract i1 %cmp7.3, float %12, float %.m.0.2
  %13 = extractelement <8 x float> %8, i64 4
  %cmp7.4 = fcmp contract ogt float %13, %.m.0.3
  %.m.0.4 = select contract i1 %cmp7.4, float %13, float %.m.0.3
  %14 = extractelement <8 x float> %8, i64 5
  %cmp7.5 = fcmp contract ogt float %14, %.m.0.4
  %.m.0.5 = select contract i1 %cmp7.5, float %14, float %.m.0.4
  %15 = extractelement <8 x float> %8, i64 6
  %cmp7.6 = fcmp contract ogt float %15, %.m.0.5
  %.m.0.6 = select contract i1 %cmp7.6, float %15, float %.m.0.5
  %16 = extractelement <8 x float> %8, i64 7
  %cmp7.7 = fcmp contract ogt float %16, %.m.0.6
  %.m.0.7 = select contract i1 %cmp7.7, float %16, float %.m.0.6
  %17 = insertelement <8 x float> poison, float %mul18, i64 0
  %18 = shufflevector <8 x float> %17, <8 x float> poison, <8 x i32> zeroinitializer
  %19 = load <4 x float>, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %20 = extractelement <4 x float> %19, i64 0
  %cmp7.8 = fcmp contract ogt float %20, %.m.0.7
  %.m.0.8 = select contract i1 %cmp7.8, float %20, float %.m.0.7
  %21 = extractelement <4 x float> %19, i64 1
  %cmp7.9 = fcmp contract ogt float %21, %.m.0.8
  %.m.0.9 = select contract i1 %cmp7.9, float %21, float %.m.0.8
  %22 = extractelement <4 x float> %19, i64 2
  %cmp7.10 = fcmp contract ogt float %22, %.m.0.9
  %.m.0.10 = select contract i1 %cmp7.10, float %22, float %.m.0.9
  %23 = extractelement <4 x float> %19, i64 3
  %cmp7.11 = fcmp contract ogt float %23, %.m.0.10
  %.m.0.11 = select contract i1 %cmp7.11, float %23, float %.m.0.10
  %cmp7.12 = fcmp contract ogt float %4, %.m.0.11
  %.m.0.12 = select contract i1 %cmp7.12, float %4, float %.m.0.11
  %cmp7.13 = fcmp contract ogt float %5, %.m.0.12
  %.m.0.13 = select contract i1 %cmp7.13, float %5, float %.m.0.12
  %cmp7.14 = fcmp contract ogt float %6, %.m.0.13
  %.m.0.14 = select contract i1 %cmp7.14, float %6, float %.m.0.13
  %cmp7.15 = fcmp contract ogt float %7, %.m.0.14
  %.m.0.15 = select contract i1 %cmp7.15, float %7, float %.m.0.14
  %24 = insertelement <8 x float> poison, float %.m.0.15, i64 0
  %25 = shufflevector <8 x float> %24, <8 x float> poison, <8 x i32> zeroinitializer
  %26 = fsub contract <8 x float> %8, %25
  %27 = fmul contract <8 x float> %18, %26
  %28 = tail call contract <8 x float> @llvm.exp2.v8f32(<8 x float> %27)
  %29 = extractelement <8 x float> %28, i64 0
  %30 = extractelement <8 x float> %28, i64 1
  %add25.1 = fadd contract float %29, %30
  %31 = extractelement <8 x float> %28, i64 2
  %add25.2 = fadd contract float %add25.1, %31
  %32 = extractelement <8 x float> %28, i64 3
  %add25.3 = fadd contract float %add25.2, %32
  %33 = extractelement <8 x float> %28, i64 4
  %add25.4 = fadd contract float %add25.3, %33
  %34 = extractelement <8 x float> %28, i64 5
  %add25.5 = fadd contract float %add25.4, %34
  %35 = extractelement <8 x float> %28, i64 6
  %add25.6 = fadd contract float %add25.5, %35
  %36 = extractelement <8 x float> %28, i64 7
  %add25.7 = fadd contract float %add25.6, %36
  %37 = insertelement <4 x float> poison, float %.m.0.15, i64 0
  %38 = shufflevector <4 x float> %37, <4 x float> poison, <4 x i32> zeroinitializer
  %39 = fsub contract <4 x float> %19, %38
  %40 = insertelement <4 x float> poison, float %mul18, i64 0
  %41 = shufflevector <4 x float> %40, <4 x float> poison, <4 x i32> zeroinitializer
  %42 = fmul contract <4 x float> %41, %39
  %43 = tail call contract <4 x float> @llvm.exp2.v4f32(<4 x float> %42)
  %44 = extractelement <4 x float> %43, i64 0
  %add25.8 = fadd contract float %add25.7, %44
  %45 = extractelement <4 x float> %43, i64 1
  %add25.9 = fadd contract float %add25.8, %45
  %46 = extractelement <4 x float> %43, i64 2
  %add25.10 = fadd contract float %add25.9, %46
  %47 = extractelement <4 x float> %43, i64 3
  %add25.11 = fadd contract float %add25.10, %47
  %sub.12 = fsub contract float %4, %.m.0.15
  %mul19.12 = fmul contract float %mul18, %sub.12
  %48 = tail call contract noundef float @llvm.exp2.f32(float %mul19.12)
  %add25.12 = fadd contract float %add25.11, %48
  %sub.13 = fsub contract float %5, %.m.0.15
  %mul19.13 = fmul contract float %mul18, %sub.13
  %49 = tail call contract noundef float @llvm.exp2.f32(float %mul19.13)
  %add25.13 = fadd contract float %add25.12, %49
  %sub.14 = fsub contract float %6, %.m.0.15
  %mul19.14 = fmul contract float %mul18, %sub.14
  %50 = tail call contract noundef float @llvm.exp2.f32(float %mul19.14)
  %add25.14 = fadd contract float %add25.13, %50
  %sub.15 = fsub contract float %7, %.m.0.15
  %mul19.15 = fmul contract float %mul18, %sub.15
  %51 = tail call contract noundef float @llvm.exp2.f32(float %mul19.15)
  %add25.15 = fadd contract float %add25.14, %51
  %52 = tail call contract float @llvm.amdgcn.rcp.f32(float %add25.15)
  %mul37 = fmul contract float %52, %29
  %arrayidx41 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul37, ptr addrspace(1) %arrayidx41, align 4, !tbaa !8
  %mul37.1 = fmul contract float %52, %30
  %arrayidx41.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul37.1, ptr addrspace(1) %arrayidx41.1, align 4, !tbaa !8
  %mul37.2 = fmul contract float %52, %31
  %arrayidx41.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul37.2, ptr addrspace(1) %arrayidx41.2, align 4, !tbaa !8
  %mul37.3 = fmul contract float %52, %32
  %arrayidx41.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul37.3, ptr addrspace(1) %arrayidx41.3, align 4, !tbaa !8
  %mul37.4 = fmul contract float %52, %33
  %arrayidx41.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul37.4, ptr addrspace(1) %arrayidx41.4, align 4, !tbaa !8
  %mul37.5 = fmul contract float %52, %34
  %arrayidx41.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul37.5, ptr addrspace(1) %arrayidx41.5, align 4, !tbaa !8
  %mul37.6 = fmul contract float %52, %35
  %arrayidx41.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul37.6, ptr addrspace(1) %arrayidx41.6, align 4, !tbaa !8
  %mul37.7 = fmul contract float %52, %36
  %arrayidx41.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul37.7, ptr addrspace(1) %arrayidx41.7, align 4, !tbaa !8
  %mul37.8 = fmul contract float %52, %44
  %arrayidx41.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul37.8, ptr addrspace(1) %arrayidx41.8, align 4, !tbaa !8
  %mul37.9 = fmul contract float %52, %45
  %arrayidx41.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul37.9, ptr addrspace(1) %arrayidx41.9, align 4, !tbaa !8
  %mul37.10 = fmul contract float %52, %46
  %arrayidx41.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul37.10, ptr addrspace(1) %arrayidx41.10, align 4, !tbaa !8
  %mul37.11 = fmul contract float %52, %47
  %arrayidx41.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul37.11, ptr addrspace(1) %arrayidx41.11, align 4, !tbaa !8
  %mul37.12 = fmul contract float %52, %48
  %arrayidx41.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul37.12, ptr addrspace(1) %arrayidx41.12, align 4, !tbaa !8
  %mul37.13 = fmul contract float %52, %49
  %arrayidx41.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul37.13, ptr addrspace(1) %arrayidx41.13, align 4, !tbaa !8
  %mul37.14 = fmul contract float %52, %50
  %arrayidx41.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul37.14, ptr addrspace(1) %arrayidx41.14, align 4, !tbaa !8
  %mul37.15 = fmul contract float %52, %51
  %arrayidx41.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.15
  store float %mul37.15, ptr addrspace(1) %arrayidx41.15, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite)
define protected amdgpu_kernel void @s3_amdgcn_exp2_log2e(ptr addrspace(1) noundef readonly captures(none) %s.coerce, ptr addrspace(1) noundef writeonly captures(none) %p.coerce, float noundef %scale) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %1 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %2 = shl i32 %1, 12
  %3 = shl nuw nsw i32 %0, 4
  %mul = add i32 %2, %3
  %idxprom = zext i32 %mul to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %cmp7 = fcmp contract ogt float %4, 0xC7EC363CC0000000
  %.m.0 = select contract i1 %cmp7, float %4, float 0xC7EC363CC0000000
  %add.1 = or disjoint i32 %mul, 1
  %idxprom.1 = zext i32 %add.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.1
  %5 = load float, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %cmp7.1 = fcmp contract ogt float %5, %.m.0
  %.m.0.1 = select contract i1 %cmp7.1, float %5, float %.m.0
  %add.2 = or disjoint i32 %mul, 2
  %idxprom.2 = zext i32 %add.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.2
  %6 = load float, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %cmp7.2 = fcmp contract ogt float %6, %.m.0.1
  %.m.0.2 = select contract i1 %cmp7.2, float %6, float %.m.0.1
  %add.3 = or disjoint i32 %mul, 3
  %idxprom.3 = zext i32 %add.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.3
  %7 = load float, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %cmp7.3 = fcmp contract ogt float %7, %.m.0.2
  %.m.0.3 = select contract i1 %cmp7.3, float %7, float %.m.0.2
  %add.4 = or disjoint i32 %mul, 4
  %idxprom.4 = zext i32 %add.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.4
  %8 = load float, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %cmp7.4 = fcmp contract ogt float %8, %.m.0.3
  %.m.0.4 = select contract i1 %cmp7.4, float %8, float %.m.0.3
  %add.5 = or disjoint i32 %mul, 5
  %idxprom.5 = zext i32 %add.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.5
  %9 = load float, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %cmp7.5 = fcmp contract ogt float %9, %.m.0.4
  %.m.0.5 = select contract i1 %cmp7.5, float %9, float %.m.0.4
  %add.6 = or disjoint i32 %mul, 6
  %idxprom.6 = zext i32 %add.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.6
  %10 = load float, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %cmp7.6 = fcmp contract ogt float %10, %.m.0.5
  %.m.0.6 = select contract i1 %cmp7.6, float %10, float %.m.0.5
  %add.7 = or disjoint i32 %mul, 7
  %idxprom.7 = zext i32 %add.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.7
  %11 = load float, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %cmp7.7 = fcmp contract ogt float %11, %.m.0.6
  %.m.0.7 = select contract i1 %cmp7.7, float %11, float %.m.0.6
  %add.8 = or disjoint i32 %mul, 8
  %idxprom.8 = zext i32 %add.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.8
  %12 = load float, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %cmp7.8 = fcmp contract ogt float %12, %.m.0.7
  %.m.0.8 = select contract i1 %cmp7.8, float %12, float %.m.0.7
  %add.9 = or disjoint i32 %mul, 9
  %idxprom.9 = zext i32 %add.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.9
  %13 = load float, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !8
  %cmp7.9 = fcmp contract ogt float %13, %.m.0.8
  %.m.0.9 = select contract i1 %cmp7.9, float %13, float %.m.0.8
  %add.10 = or disjoint i32 %mul, 10
  %idxprom.10 = zext i32 %add.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.10
  %14 = load float, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !8
  %cmp7.10 = fcmp contract ogt float %14, %.m.0.9
  %.m.0.10 = select contract i1 %cmp7.10, float %14, float %.m.0.9
  %add.11 = or disjoint i32 %mul, 11
  %idxprom.11 = zext i32 %add.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.11
  %15 = load float, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !8
  %cmp7.11 = fcmp contract ogt float %15, %.m.0.10
  %.m.0.11 = select contract i1 %cmp7.11, float %15, float %.m.0.10
  %add.12 = or disjoint i32 %mul, 12
  %idxprom.12 = zext i32 %add.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.12
  %16 = load float, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %cmp7.12 = fcmp contract ogt float %16, %.m.0.11
  %.m.0.12 = select contract i1 %cmp7.12, float %16, float %.m.0.11
  %add.13 = or disjoint i32 %mul, 13
  %idxprom.13 = zext i32 %add.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.13
  %17 = load float, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %cmp7.13 = fcmp contract ogt float %17, %.m.0.12
  %.m.0.13 = select contract i1 %cmp7.13, float %17, float %.m.0.12
  %add.14 = or disjoint i32 %mul, 14
  %idxprom.14 = zext i32 %add.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.14
  %18 = load float, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %cmp7.14 = fcmp contract ogt float %18, %.m.0.13
  %.m.0.14 = select contract i1 %cmp7.14, float %18, float %.m.0.13
  %add.15 = or disjoint i32 %mul, 15
  %idxprom.15 = zext i32 %add.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %s.coerce, i64 %idxprom.15
  %19 = load float, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %cmp7.15 = fcmp contract ogt float %19, %.m.0.14
  %.m.0.15 = select contract i1 %cmp7.15, float %19, float %.m.0.14
  %mul18 = fmul contract float %scale, 0x3FF7154760000000
  %sub = fsub contract float %4, %.m.0.15
  %mul19 = fmul contract float %mul18, %sub
  %20 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19)
  %sub.1 = fsub contract float %5, %.m.0.15
  %mul19.1 = fmul contract float %mul18, %sub.1
  %21 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.1)
  %add24.1 = fadd contract float %20, %21
  %sub.2 = fsub contract float %6, %.m.0.15
  %mul19.2 = fmul contract float %mul18, %sub.2
  %22 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.2)
  %add24.2 = fadd contract float %add24.1, %22
  %sub.3 = fsub contract float %7, %.m.0.15
  %mul19.3 = fmul contract float %mul18, %sub.3
  %23 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.3)
  %add24.3 = fadd contract float %add24.2, %23
  %sub.4 = fsub contract float %8, %.m.0.15
  %mul19.4 = fmul contract float %mul18, %sub.4
  %24 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.4)
  %add24.4 = fadd contract float %add24.3, %24
  %sub.5 = fsub contract float %9, %.m.0.15
  %mul19.5 = fmul contract float %mul18, %sub.5
  %25 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.5)
  %add24.5 = fadd contract float %add24.4, %25
  %sub.6 = fsub contract float %10, %.m.0.15
  %mul19.6 = fmul contract float %mul18, %sub.6
  %26 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.6)
  %add24.6 = fadd contract float %add24.5, %26
  %sub.7 = fsub contract float %11, %.m.0.15
  %mul19.7 = fmul contract float %mul18, %sub.7
  %27 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.7)
  %add24.7 = fadd contract float %add24.6, %27
  %sub.8 = fsub contract float %12, %.m.0.15
  %mul19.8 = fmul contract float %mul18, %sub.8
  %28 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.8)
  %add24.8 = fadd contract float %add24.7, %28
  %sub.9 = fsub contract float %13, %.m.0.15
  %mul19.9 = fmul contract float %mul18, %sub.9
  %29 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.9)
  %add24.9 = fadd contract float %add24.8, %29
  %sub.10 = fsub contract float %14, %.m.0.15
  %mul19.10 = fmul contract float %mul18, %sub.10
  %30 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.10)
  %add24.10 = fadd contract float %add24.9, %30
  %sub.11 = fsub contract float %15, %.m.0.15
  %mul19.11 = fmul contract float %mul18, %sub.11
  %31 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.11)
  %add24.11 = fadd contract float %add24.10, %31
  %sub.12 = fsub contract float %16, %.m.0.15
  %mul19.12 = fmul contract float %mul18, %sub.12
  %32 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.12)
  %add24.12 = fadd contract float %add24.11, %32
  %sub.13 = fsub contract float %17, %.m.0.15
  %mul19.13 = fmul contract float %mul18, %sub.13
  %33 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.13)
  %add24.13 = fadd contract float %add24.12, %33
  %sub.14 = fsub contract float %18, %.m.0.15
  %mul19.14 = fmul contract float %mul18, %sub.14
  %34 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.14)
  %add24.14 = fadd contract float %add24.13, %34
  %sub.15 = fsub contract float %19, %.m.0.15
  %mul19.15 = fmul contract float %mul18, %sub.15
  %35 = tail call contract float @llvm.amdgcn.exp2.f32(float %mul19.15)
  %add24.15 = fadd contract float %add24.14, %35
  %36 = tail call contract float @llvm.amdgcn.rcp.f32(float %add24.15)
  %mul36 = fmul contract float %36, %20
  %arrayidx40 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom
  store float %mul36, ptr addrspace(1) %arrayidx40, align 4, !tbaa !8
  %mul36.1 = fmul contract float %36, %21
  %arrayidx40.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.1
  store float %mul36.1, ptr addrspace(1) %arrayidx40.1, align 4, !tbaa !8
  %mul36.2 = fmul contract float %36, %22
  %arrayidx40.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.2
  store float %mul36.2, ptr addrspace(1) %arrayidx40.2, align 4, !tbaa !8
  %mul36.3 = fmul contract float %36, %23
  %arrayidx40.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.3
  store float %mul36.3, ptr addrspace(1) %arrayidx40.3, align 4, !tbaa !8
  %mul36.4 = fmul contract float %36, %24
  %arrayidx40.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.4
  store float %mul36.4, ptr addrspace(1) %arrayidx40.4, align 4, !tbaa !8
  %mul36.5 = fmul contract float %36, %25
  %arrayidx40.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.5
  store float %mul36.5, ptr addrspace(1) %arrayidx40.5, align 4, !tbaa !8
  %mul36.6 = fmul contract float %36, %26
  %arrayidx40.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.6
  store float %mul36.6, ptr addrspace(1) %arrayidx40.6, align 4, !tbaa !8
  %mul36.7 = fmul contract float %36, %27
  %arrayidx40.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.7
  store float %mul36.7, ptr addrspace(1) %arrayidx40.7, align 4, !tbaa !8
  %mul36.8 = fmul contract float %36, %28
  %arrayidx40.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.8
  store float %mul36.8, ptr addrspace(1) %arrayidx40.8, align 4, !tbaa !8
  %mul36.9 = fmul contract float %36, %29
  %arrayidx40.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.9
  store float %mul36.9, ptr addrspace(1) %arrayidx40.9, align 4, !tbaa !8
  %mul36.10 = fmul contract float %36, %30
  %arrayidx40.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.10
  store float %mul36.10, ptr addrspace(1) %arrayidx40.10, align 4, !tbaa !8
  %mul36.11 = fmul contract float %36, %31
  %arrayidx40.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.11
  store float %mul36.11, ptr addrspace(1) %arrayidx40.11, align 4, !tbaa !8
  %mul36.12 = fmul contract float %36, %32
  %arrayidx40.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.12
  store float %mul36.12, ptr addrspace(1) %arrayidx40.12, align 4, !tbaa !8
  %mul36.13 = fmul contract float %36, %33
  %arrayidx40.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.13
  store float %mul36.13, ptr addrspace(1) %arrayidx40.13, align 4, !tbaa !8
  %mul36.14 = fmul contract float %36, %34
  %arrayidx40.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %p.coerce, i64 %idxprom.14
  store float %mul36.14, ptr addrspace(1) %arrayidx40.14, align 4, !tbaa !8
  %mul36.15 = fmul contract float %36, %35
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
declare <8 x float> @llvm.exp.v8f32(<8 x float>) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.exp.v4f32(<4 x float>) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.exp2.v8f32(<8 x float>) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.exp2.v4f32(<4 x float>) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn denormal_fpenv(float: preservesign) memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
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