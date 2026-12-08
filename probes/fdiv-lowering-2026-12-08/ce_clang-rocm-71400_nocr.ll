; ModuleID = '/app/example.cpp'
source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_6a3f6f6aa502c0d3 = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_6a3f6f6aa502c0d3 to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k0_div(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load float, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %div = fdiv contract float %2, %3, !fpmath !10
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom
  store float %div, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k1_fdividef(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load float, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %div.i = fdiv contract float %2, %3, !fpmath !10
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom
  store float %div.i, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k2_rcp_builtin(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load float, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %4 = tail call contract float @llvm.amdgcn.rcp.f32(float %3)
  %mul6 = fmul contract float %2, %4
  %arrayidx8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom
  store float %mul6, ptr addrspace(1) %arrayidx8, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.rcp.f32(float) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k3_recip(ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %div = fdiv contract float 1.000000e+00, %2, !fpmath !10
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom
  store float %div, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k4_inv_sqrt(ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract noundef float @llvm.sqrt.f32(float %2), !fpmath !11
  %div = fdiv contract float 1.000000e+00, %3, !fpmath !10
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom
  store float %div, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k5_rsq_builtin(ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %3 = tail call contract float @llvm.amdgcn.rsq.f32(float %2)
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom
  store float %3, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.rsq.f32(float) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k6_epi_div8(ptr addrspace(1) noalias noundef readonly captures(none) %acc.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %l.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %l.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %mul4 = shl i32 %add, 3
  %idxprom6 = zext i32 %mul4 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6
  %3 = load float, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %div = fdiv contract float %3, %2, !fpmath !10
  %arrayidx11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6
  store float %div, ptr addrspace(1) %arrayidx11, align 4, !tbaa !8
  %add5.1 = or disjoint i32 %mul4, 1
  %idxprom6.1 = zext i32 %add5.1 to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.1
  %4 = load float, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %div.1 = fdiv contract float %4, %2, !fpmath !10
  %arrayidx11.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.1
  store float %div.1, ptr addrspace(1) %arrayidx11.1, align 4, !tbaa !8
  %add5.2 = or disjoint i32 %mul4, 2
  %idxprom6.2 = zext i32 %add5.2 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.2
  %5 = load float, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %div.2 = fdiv contract float %5, %2, !fpmath !10
  %arrayidx11.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.2
  store float %div.2, ptr addrspace(1) %arrayidx11.2, align 4, !tbaa !8
  %add5.3 = or disjoint i32 %mul4, 3
  %idxprom6.3 = zext i32 %add5.3 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.3
  %6 = load float, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %div.3 = fdiv contract float %6, %2, !fpmath !10
  %arrayidx11.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.3
  store float %div.3, ptr addrspace(1) %arrayidx11.3, align 4, !tbaa !8
  %add5.4 = or disjoint i32 %mul4, 4
  %idxprom6.4 = zext i32 %add5.4 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.4
  %7 = load float, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %div.4 = fdiv contract float %7, %2, !fpmath !10
  %arrayidx11.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.4
  store float %div.4, ptr addrspace(1) %arrayidx11.4, align 4, !tbaa !8
  %add5.5 = or disjoint i32 %mul4, 5
  %idxprom6.5 = zext i32 %add5.5 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.5
  %8 = load float, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %div.5 = fdiv contract float %8, %2, !fpmath !10
  %arrayidx11.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.5
  store float %div.5, ptr addrspace(1) %arrayidx11.5, align 4, !tbaa !8
  %add5.6 = or disjoint i32 %mul4, 6
  %idxprom6.6 = zext i32 %add5.6 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.6
  %9 = load float, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %div.6 = fdiv contract float %9, %2, !fpmath !10
  %arrayidx11.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.6
  store float %div.6, ptr addrspace(1) %arrayidx11.6, align 4, !tbaa !8
  %add5.7 = or disjoint i32 %mul4, 7
  %idxprom6.7 = zext i32 %add5.7 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.7
  %10 = load float, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %div.7 = fdiv contract float %10, %2, !fpmath !10
  %arrayidx11.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.7
  store float %div.7, ptr addrspace(1) %arrayidx11.7, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k7_epi_rcp8(ptr addrspace(1) noalias noundef readonly captures(none) %acc.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %l.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %o.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %l.coerce, i64 %idxprom
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %div = fdiv contract float 1.000000e+00, %2, !fpmath !10
  %mul4 = shl i32 %add, 3
  %idxprom6 = zext i32 %mul4 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6
  %3 = load float, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %mul8 = fmul contract float %div, %3
  %arrayidx12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6
  store float %mul8, ptr addrspace(1) %arrayidx12, align 4, !tbaa !8
  %add5.1 = or disjoint i32 %mul4, 1
  %idxprom6.1 = zext i32 %add5.1 to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.1
  %4 = load float, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %mul8.1 = fmul contract float %div, %4
  %arrayidx12.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.1
  store float %mul8.1, ptr addrspace(1) %arrayidx12.1, align 4, !tbaa !8
  %add5.2 = or disjoint i32 %mul4, 2
  %idxprom6.2 = zext i32 %add5.2 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.2
  %5 = load float, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %mul8.2 = fmul contract float %div, %5
  %arrayidx12.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.2
  store float %mul8.2, ptr addrspace(1) %arrayidx12.2, align 4, !tbaa !8
  %add5.3 = or disjoint i32 %mul4, 3
  %idxprom6.3 = zext i32 %add5.3 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.3
  %6 = load float, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %mul8.3 = fmul contract float %div, %6
  %arrayidx12.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.3
  store float %mul8.3, ptr addrspace(1) %arrayidx12.3, align 4, !tbaa !8
  %add5.4 = or disjoint i32 %mul4, 4
  %idxprom6.4 = zext i32 %add5.4 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.4
  %7 = load float, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %mul8.4 = fmul contract float %div, %7
  %arrayidx12.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.4
  store float %mul8.4, ptr addrspace(1) %arrayidx12.4, align 4, !tbaa !8
  %add5.5 = or disjoint i32 %mul4, 5
  %idxprom6.5 = zext i32 %add5.5 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.5
  %8 = load float, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %mul8.5 = fmul contract float %div, %8
  %arrayidx12.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.5
  store float %mul8.5, ptr addrspace(1) %arrayidx12.5, align 4, !tbaa !8
  %add5.6 = or disjoint i32 %mul4, 6
  %idxprom6.6 = zext i32 %add5.6 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.6
  %9 = load float, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %mul8.6 = fmul contract float %div, %9
  %arrayidx12.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.6
  store float %mul8.6, ptr addrspace(1) %arrayidx12.6, align 4, !tbaa !8
  %add5.7 = or disjoint i32 %mul4, 7
  %idxprom6.7 = zext i32 %add5.7 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %acc.coerce, i64 %idxprom6.7
  %10 = load float, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %mul8.7 = fmul contract float %div, %10
  %arrayidx12.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %o.coerce, i64 %idxprom6.7
  store float %mul8.7, ptr addrspace(1) %arrayidx12.7, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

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
!10 = !{float 2.500000e+00}
!11 = !{float 3.000000e+00}