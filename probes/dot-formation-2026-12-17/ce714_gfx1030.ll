source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_acd3ba8cae109de7 = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_acd3ba8cae109de7 to ptr)], section "llvm.metadata"

define protected amdgpu_kernel void @k_i8_vec(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <4 x i8>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <4 x i8>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = sext <4 x i8> %2 to <4 x i32>
  %6 = sext <4 x i8> %3 to <4 x i32>
  %7 = mul nsw <4 x i32> %6, %5
  %8 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %7)
  %op.rdx = add i32 %8, %4
  store i32 %op.rdx, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

declare noundef i32 @llvm.amdgcn.workgroup.id.x() #1

declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #1

define protected amdgpu_kernel void @k_u8_vec(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <4 x i8>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <4 x i8>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = zext <4 x i8> %2 to <4 x i32>
  %6 = zext <4 x i8> %3 to <4 x i32>
  %7 = mul nuw nsw <4 x i32> %6, %5
  %8 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %7)
  %op.rdx = add i32 %8, %4
  store i32 %op.rdx, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_i8_shift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %sext = shl i32 %2, 24
  %conv8 = ashr exact i32 %sext, 24
  %sext48 = shl i32 %3, 24
  %conv10 = ashr exact i32 %sext48, 24
  %mul11 = mul nsw i32 %conv10, %conv8
  %5 = shl i32 %2, 16
  %conv14 = ashr i32 %5, 24
  %6 = shl i32 %3, 16
  %conv17 = ashr i32 %6, 24
  %mul18 = mul nsw i32 %conv17, %conv14
  %7 = shl i32 %2, 8
  %conv22 = ashr i32 %7, 24
  %8 = shl i32 %3, 8
  %conv25 = ashr i32 %8, 24
  %mul26 = mul nsw i32 %conv25, %conv22
  %shr28 = ashr i32 %2, 24
  %shr29 = ashr i32 %3, 24
  %mul30 = mul nsw i32 %shr29, %shr28
  %add12 = add i32 %mul30, %4
  %add19 = add i32 %add12, %mul11
  %add27 = add i32 %add19, %mul18
  %add31 = add i32 %add27, %mul26
  store i32 %add31, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_u8_shift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %and = and i32 %2, 255
  %and8 = and i32 %3, 255
  %mul9 = mul nuw nsw i32 %and8, %and
  %add10 = add i32 %mul9, %4
  %shr = lshr i32 %2, 8
  %and11 = and i32 %shr, 255
  %shr12 = lshr i32 %3, 8
  %and13 = and i32 %shr12, 255
  %mul14 = mul nuw nsw i32 %and13, %and11
  %shr16 = lshr i32 %2, 16
  %and17 = and i32 %shr16, 255
  %shr18 = lshr i32 %3, 16
  %and19 = and i32 %shr18, 255
  %mul20 = mul nuw nsw i32 %and19, %and17
  %shr22 = lshr i32 %2, 24
  %shr23 = lshr i32 %3, 24
  %mul24 = mul nuw nsw i32 %shr23, %shr22
  %add15 = add i32 %add10, %mul24
  %add21 = add i32 %add15, %mul14
  %add25 = add i32 %add21, %mul20
  store i32 %add25, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_su8_vec(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <4 x i8>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <4 x i8>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = sext <4 x i8> %2 to <4 x i32>
  %6 = zext <4 x i8> %3 to <4 x i32>
  %7 = mul nsw <4 x i32> %6, %5
  %8 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %7)
  %op.rdx = add i32 %8, %4
  store i32 %op.rdx, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_i8_bi(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = tail call i32 @llvm.amdgcn.sdot4(i32 %2, i32 %3, i32 %4, i1 false)
  store i32 %5, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

declare i32 @llvm.amdgcn.sdot4(i32, i32, i32, i1 immarg) #2

define protected amdgpu_kernel void @k_u8_bi(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = tail call i32 @llvm.amdgcn.udot4(i32 %2, i32 %3, i32 %4, i1 false)
  store i32 %5, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

declare i32 @llvm.amdgcn.udot4(i32, i32, i32, i1 immarg) #2

define protected amdgpu_kernel void @k_i8_loop_vec(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom23 = zext i32 %add to i64
  %arrayidx24 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom23
  store i32 %op.rdx.3, ptr addrspace(1) %arrayidx24, align 4, !tbaa !4
  ret void

for.body:
  %s.037 = phi i32 [ 0, %entry ], [ %op.rdx.3, %for.body ]
  %k.036 = phi i32 [ 0, %entry ], [ %inc.3, %for.body ]
  %add5 = add nuw nsw i32 %k.036, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <4 x i8>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom6 = zext nneg i32 %k.036 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load <4 x i8>, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %4 = sext <4 x i8> %2 to <4 x i32>
  %5 = sext <4 x i8> %3 to <4 x i32>
  %6 = mul nsw <4 x i32> %5, %4
  %7 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %6)
  %op.rdx = add i32 %7, %s.037
  %inc = or disjoint i32 %k.036, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %8 = load <4 x i8>, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %9 = load <4 x i8>, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %10 = sext <4 x i8> %8 to <4 x i32>
  %11 = sext <4 x i8> %9 to <4 x i32>
  %12 = mul nsw <4 x i32> %11, %10
  %13 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %12)
  %op.rdx.1 = add i32 %13, %op.rdx
  %inc.1 = or disjoint i32 %k.036, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %14 = load <4 x i8>, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %15 = load <4 x i8>, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %16 = sext <4 x i8> %14 to <4 x i32>
  %17 = sext <4 x i8> %15 to <4 x i32>
  %18 = mul nsw <4 x i32> %17, %16
  %19 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %18)
  %op.rdx.2 = add i32 %19, %op.rdx.1
  %inc.2 = or disjoint i32 %k.036, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %20 = load <4 x i8>, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %21 = load <4 x i8>, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %22 = sext <4 x i8> %20 to <4 x i32>
  %23 = sext <4 x i8> %21 to <4 x i32>
  %24 = mul nsw <4 x i32> %23, %22
  %25 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %24)
  %op.rdx.3 = add i32 %25, %op.rdx.2
  %inc.3 = add nuw nsw i32 %k.036, 4
  %exitcond.not.3 = icmp eq i32 %inc.3, 64
  br i1 %exitcond.not.3, label %for.cond.cleanup, label %for.body, !llvm.loop !9
}

define protected amdgpu_kernel void @k_i8_loop_shift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom32 = zext i32 %add to i64
  %arrayidx33 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom32
  store i32 %add31.3, ptr addrspace(1) %arrayidx33, align 4, !tbaa !4
  ret void

for.body:
  %s.051 = phi i32 [ 0, %entry ], [ %add31.3, %for.body ]
  %k.050 = phi i32 [ 0, %entry ], [ %inc.3, %for.body ]
  %add5 = add nuw nsw i32 %k.050, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %idxprom6 = zext nneg i32 %k.050 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %sext = shl i32 %2, 24
  %conv8 = ashr exact i32 %sext, 24
  %sext45 = shl i32 %3, 24
  %conv10 = ashr exact i32 %sext45, 24
  %mul11 = mul nsw i32 %conv10, %conv8
  %4 = shl i32 %2, 16
  %conv13 = ashr i32 %4, 24
  %5 = shl i32 %3, 16
  %conv16 = ashr i32 %5, 24
  %mul17 = mul nsw i32 %conv16, %conv13
  %6 = shl i32 %2, 8
  %conv21 = ashr i32 %6, 24
  %7 = shl i32 %3, 8
  %conv24 = ashr i32 %7, 24
  %mul25 = mul nsw i32 %conv24, %conv21
  %shr27 = ashr i32 %2, 24
  %shr28 = ashr i32 %3, 24
  %mul29 = mul nsw i32 %shr28, %shr27
  %add18 = add i32 %mul29, %s.051
  %add26 = add i32 %add18, %mul17
  %add30 = add i32 %add26, %mul11
  %add31 = add i32 %add30, %mul25
  %inc = or disjoint i32 %k.050, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %8 = load i32, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !4
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %9 = load i32, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !4
  %sext.1 = shl i32 %8, 24
  %conv8.1 = ashr exact i32 %sext.1, 24
  %sext45.1 = shl i32 %9, 24
  %conv10.1 = ashr exact i32 %sext45.1, 24
  %mul11.1 = mul nsw i32 %conv10.1, %conv8.1
  %10 = shl i32 %8, 16
  %conv13.1 = ashr i32 %10, 24
  %11 = shl i32 %9, 16
  %conv16.1 = ashr i32 %11, 24
  %mul17.1 = mul nsw i32 %conv16.1, %conv13.1
  %12 = shl i32 %8, 8
  %conv21.1 = ashr i32 %12, 24
  %13 = shl i32 %9, 8
  %conv24.1 = ashr i32 %13, 24
  %mul25.1 = mul nsw i32 %conv24.1, %conv21.1
  %shr27.1 = ashr i32 %8, 24
  %shr28.1 = ashr i32 %9, 24
  %mul29.1 = mul nsw i32 %shr28.1, %shr27.1
  %add18.1 = add i32 %mul29.1, %add31
  %add26.1 = add i32 %add18.1, %mul17.1
  %add30.1 = add i32 %add26.1, %mul11.1
  %add31.1 = add i32 %add30.1, %mul25.1
  %inc.1 = or disjoint i32 %k.050, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %14 = load i32, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !4
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %15 = load i32, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !4
  %sext.2 = shl i32 %14, 24
  %conv8.2 = ashr exact i32 %sext.2, 24
  %sext45.2 = shl i32 %15, 24
  %conv10.2 = ashr exact i32 %sext45.2, 24
  %mul11.2 = mul nsw i32 %conv10.2, %conv8.2
  %16 = shl i32 %14, 16
  %conv13.2 = ashr i32 %16, 24
  %17 = shl i32 %15, 16
  %conv16.2 = ashr i32 %17, 24
  %mul17.2 = mul nsw i32 %conv16.2, %conv13.2
  %18 = shl i32 %14, 8
  %conv21.2 = ashr i32 %18, 24
  %19 = shl i32 %15, 8
  %conv24.2 = ashr i32 %19, 24
  %mul25.2 = mul nsw i32 %conv24.2, %conv21.2
  %shr27.2 = ashr i32 %14, 24
  %shr28.2 = ashr i32 %15, 24
  %mul29.2 = mul nsw i32 %shr28.2, %shr27.2
  %add18.2 = add i32 %mul29.2, %add31.1
  %add26.2 = add i32 %add18.2, %mul17.2
  %add30.2 = add i32 %add26.2, %mul11.2
  %add31.2 = add i32 %add30.2, %mul25.2
  %inc.2 = or disjoint i32 %k.050, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %20 = load i32, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !4
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %21 = load i32, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !4
  %sext.3 = shl i32 %20, 24
  %conv8.3 = ashr exact i32 %sext.3, 24
  %sext45.3 = shl i32 %21, 24
  %conv10.3 = ashr exact i32 %sext45.3, 24
  %mul11.3 = mul nsw i32 %conv10.3, %conv8.3
  %22 = shl i32 %20, 16
  %conv13.3 = ashr i32 %22, 24
  %23 = shl i32 %21, 16
  %conv16.3 = ashr i32 %23, 24
  %mul17.3 = mul nsw i32 %conv16.3, %conv13.3
  %24 = shl i32 %20, 8
  %conv21.3 = ashr i32 %24, 24
  %25 = shl i32 %21, 8
  %conv24.3 = ashr i32 %25, 24
  %mul25.3 = mul nsw i32 %conv24.3, %conv21.3
  %shr27.3 = ashr i32 %20, 24
  %shr28.3 = ashr i32 %21, 24
  %mul29.3 = mul nsw i32 %shr28.3, %shr27.3
  %add18.3 = add i32 %mul29.3, %add31.2
  %add26.3 = add i32 %add18.3, %mul17.3
  %add30.3 = add i32 %add26.3, %mul11.3
  %add31.3 = add i32 %add30.3, %mul25.3
  %inc.3 = add nuw nsw i32 %k.050, 4
  %exitcond.not.3 = icmp eq i32 %inc.3, 64
  br i1 %exitcond.not.3, label %for.cond.cleanup, label %for.body, !llvm.loop !11
}

define protected amdgpu_kernel void @k_i8_loop_bytes(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul5 = shl i32 %add, 8
  br label %for.body

for.cond.cleanup:
  %idxprom12 = zext i32 %add to i64
  %arrayidx13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom12
  store i32 %add11.7, ptr addrspace(1) %arrayidx13, align 4, !tbaa !4
  ret void

for.body:
  %k.020 = phi i32 [ 0, %entry ], [ %inc.7, %for.body ]
  %s.019 = phi i32 [ 0, %entry ], [ %add11.7, %for.body ]
  %add6 = add nuw nsw i32 %k.020, %mul5
  %idxprom = zext i32 %add6 to i64
  %arrayidx = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i8, ptr addrspace(1) %arrayidx, align 1, !tbaa !8
  %conv = sext i8 %2 to i32
  %idxprom7 = zext nneg i32 %k.020 to i64
  %arrayidx8 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7
  %3 = load i8, ptr addrspace(1) %arrayidx8, align 1, !tbaa !8
  %conv9 = sext i8 %3 to i32
  %mul10 = mul nsw i32 %conv9, %conv
  %add11 = add nsw i32 %mul10, %s.019
  %inc = or disjoint i32 %k.020, 1
  %add6.1 = add nuw nsw i32 %inc, %mul5
  %idxprom.1 = zext i32 %add6.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %4 = load i8, ptr addrspace(1) %arrayidx.1, align 1, !tbaa !8
  %conv.1 = sext i8 %4 to i32
  %idxprom7.1 = zext nneg i32 %inc to i64
  %arrayidx8.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.1
  %5 = load i8, ptr addrspace(1) %arrayidx8.1, align 1, !tbaa !8
  %conv9.1 = sext i8 %5 to i32
  %mul10.1 = mul nsw i32 %conv9.1, %conv.1
  %add11.1 = add nsw i32 %mul10.1, %add11
  %inc.1 = or disjoint i32 %k.020, 2
  %add6.2 = add nuw nsw i32 %inc.1, %mul5
  %idxprom.2 = zext i32 %add6.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %6 = load i8, ptr addrspace(1) %arrayidx.2, align 1, !tbaa !8
  %conv.2 = sext i8 %6 to i32
  %idxprom7.2 = zext nneg i32 %inc.1 to i64
  %arrayidx8.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.2
  %7 = load i8, ptr addrspace(1) %arrayidx8.2, align 1, !tbaa !8
  %conv9.2 = sext i8 %7 to i32
  %mul10.2 = mul nsw i32 %conv9.2, %conv.2
  %add11.2 = add nsw i32 %mul10.2, %add11.1
  %inc.2 = or disjoint i32 %k.020, 3
  %add6.3 = add nuw nsw i32 %inc.2, %mul5
  %idxprom.3 = zext i32 %add6.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %8 = load i8, ptr addrspace(1) %arrayidx.3, align 1, !tbaa !8
  %conv.3 = sext i8 %8 to i32
  %idxprom7.3 = zext nneg i32 %inc.2 to i64
  %arrayidx8.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.3
  %9 = load i8, ptr addrspace(1) %arrayidx8.3, align 1, !tbaa !8
  %conv9.3 = sext i8 %9 to i32
  %mul10.3 = mul nsw i32 %conv9.3, %conv.3
  %add11.3 = add nsw i32 %mul10.3, %add11.2
  %inc.3 = or disjoint i32 %k.020, 4
  %add6.4 = add nuw nsw i32 %inc.3, %mul5
  %idxprom.4 = zext i32 %add6.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %10 = load i8, ptr addrspace(1) %arrayidx.4, align 1, !tbaa !8
  %conv.4 = sext i8 %10 to i32
  %idxprom7.4 = zext nneg i32 %inc.3 to i64
  %arrayidx8.4 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.4
  %11 = load i8, ptr addrspace(1) %arrayidx8.4, align 1, !tbaa !8
  %conv9.4 = sext i8 %11 to i32
  %mul10.4 = mul nsw i32 %conv9.4, %conv.4
  %add11.4 = add nsw i32 %mul10.4, %add11.3
  %inc.4 = or disjoint i32 %k.020, 5
  %add6.5 = add nuw nsw i32 %inc.4, %mul5
  %idxprom.5 = zext i32 %add6.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %12 = load i8, ptr addrspace(1) %arrayidx.5, align 1, !tbaa !8
  %conv.5 = sext i8 %12 to i32
  %idxprom7.5 = zext nneg i32 %inc.4 to i64
  %arrayidx8.5 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.5
  %13 = load i8, ptr addrspace(1) %arrayidx8.5, align 1, !tbaa !8
  %conv9.5 = sext i8 %13 to i32
  %mul10.5 = mul nsw i32 %conv9.5, %conv.5
  %add11.5 = add nsw i32 %mul10.5, %add11.4
  %inc.5 = or disjoint i32 %k.020, 6
  %add6.6 = add nuw nsw i32 %inc.5, %mul5
  %idxprom.6 = zext i32 %add6.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %14 = load i8, ptr addrspace(1) %arrayidx.6, align 1, !tbaa !8
  %conv.6 = sext i8 %14 to i32
  %idxprom7.6 = zext nneg i32 %inc.5 to i64
  %arrayidx8.6 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.6
  %15 = load i8, ptr addrspace(1) %arrayidx8.6, align 1, !tbaa !8
  %conv9.6 = sext i8 %15 to i32
  %mul10.6 = mul nsw i32 %conv9.6, %conv.6
  %add11.6 = add nsw i32 %mul10.6, %add11.5
  %inc.6 = or disjoint i32 %k.020, 7
  %add6.7 = add nuw nsw i32 %inc.6, %mul5
  %idxprom.7 = zext i32 %add6.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw i8, ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %16 = load i8, ptr addrspace(1) %arrayidx.7, align 1, !tbaa !8
  %conv.7 = sext i8 %16 to i32
  %idxprom7.7 = zext nneg i32 %inc.6 to i64
  %arrayidx8.7 = getelementptr inbounds nuw i8, ptr addrspace(1) %b.coerce, i64 %idxprom7.7
  %17 = load i8, ptr addrspace(1) %arrayidx8.7, align 1, !tbaa !8
  %conv9.7 = sext i8 %17 to i32
  %mul10.7 = mul nsw i32 %conv9.7, %conv.7
  %add11.7 = add nsw i32 %mul10.7, %add11.6
  %inc.7 = add nuw nsw i32 %k.020, 8
  %exitcond.not.7 = icmp eq i32 %inc.7, 256
  br i1 %exitcond.not.7, label %for.cond.cleanup, label %for.body, !llvm.loop !12
}

define protected amdgpu_kernel void @k_i8_loop_bi(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom8 = zext i32 %add to i64
  %arrayidx9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom8
  store i32 %49, ptr addrspace(1) %arrayidx9, align 4, !tbaa !4
  ret void

for.body:
  %k.016 = phi i32 [ 0, %entry ], [ %inc.15, %for.body ]
  %s.015 = phi i32 [ 0, %entry ], [ %49, %for.body ]
  %add5 = add nuw nsw i32 %k.016, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %idxprom6 = zext nneg i32 %k.016 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %4 = tail call i32 @llvm.amdgcn.sdot4(i32 %2, i32 %3, i32 %s.015, i1 false)
  %inc = or disjoint i32 %k.016, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %5 = load i32, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !4
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %6 = load i32, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !4
  %7 = tail call i32 @llvm.amdgcn.sdot4(i32 %5, i32 %6, i32 %4, i1 false)
  %inc.1 = or disjoint i32 %k.016, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %8 = load i32, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !4
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %9 = load i32, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !4
  %10 = tail call i32 @llvm.amdgcn.sdot4(i32 %8, i32 %9, i32 %7, i1 false)
  %inc.2 = or disjoint i32 %k.016, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %11 = load i32, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !4
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %12 = load i32, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !4
  %13 = tail call i32 @llvm.amdgcn.sdot4(i32 %11, i32 %12, i32 %10, i1 false)
  %inc.3 = or disjoint i32 %k.016, 4
  %add5.4 = add nuw nsw i32 %inc.3, %mul4
  %idxprom.4 = zext i32 %add5.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %14 = load i32, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !4
  %idxprom6.4 = zext nneg i32 %inc.3 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.4
  %15 = load i32, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !4
  %16 = tail call i32 @llvm.amdgcn.sdot4(i32 %14, i32 %15, i32 %13, i1 false)
  %inc.4 = or disjoint i32 %k.016, 5
  %add5.5 = add nuw nsw i32 %inc.4, %mul4
  %idxprom.5 = zext i32 %add5.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %17 = load i32, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !4
  %idxprom6.5 = zext nneg i32 %inc.4 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.5
  %18 = load i32, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !4
  %19 = tail call i32 @llvm.amdgcn.sdot4(i32 %17, i32 %18, i32 %16, i1 false)
  %inc.5 = or disjoint i32 %k.016, 6
  %add5.6 = add nuw nsw i32 %inc.5, %mul4
  %idxprom.6 = zext i32 %add5.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %20 = load i32, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !4
  %idxprom6.6 = zext nneg i32 %inc.5 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.6
  %21 = load i32, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !4
  %22 = tail call i32 @llvm.amdgcn.sdot4(i32 %20, i32 %21, i32 %19, i1 false)
  %inc.6 = or disjoint i32 %k.016, 7
  %add5.7 = add nuw nsw i32 %inc.6, %mul4
  %idxprom.7 = zext i32 %add5.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %23 = load i32, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !4
  %idxprom6.7 = zext nneg i32 %inc.6 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.7
  %24 = load i32, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !4
  %25 = tail call i32 @llvm.amdgcn.sdot4(i32 %23, i32 %24, i32 %22, i1 false)
  %inc.7 = or disjoint i32 %k.016, 8
  %add5.8 = add nuw nsw i32 %inc.7, %mul4
  %idxprom.8 = zext i32 %add5.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.8
  %26 = load i32, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !4
  %idxprom6.8 = zext nneg i32 %inc.7 to i64
  %arrayidx7.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.8
  %27 = load i32, ptr addrspace(1) %arrayidx7.8, align 4, !tbaa !4
  %28 = tail call i32 @llvm.amdgcn.sdot4(i32 %26, i32 %27, i32 %25, i1 false)
  %inc.8 = or disjoint i32 %k.016, 9
  %add5.9 = add nuw nsw i32 %inc.8, %mul4
  %idxprom.9 = zext i32 %add5.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.9
  %29 = load i32, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !4
  %idxprom6.9 = zext nneg i32 %inc.8 to i64
  %arrayidx7.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.9
  %30 = load i32, ptr addrspace(1) %arrayidx7.9, align 4, !tbaa !4
  %31 = tail call i32 @llvm.amdgcn.sdot4(i32 %29, i32 %30, i32 %28, i1 false)
  %inc.9 = or disjoint i32 %k.016, 10
  %add5.10 = add nuw nsw i32 %inc.9, %mul4
  %idxprom.10 = zext i32 %add5.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.10
  %32 = load i32, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !4
  %idxprom6.10 = zext nneg i32 %inc.9 to i64
  %arrayidx7.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.10
  %33 = load i32, ptr addrspace(1) %arrayidx7.10, align 4, !tbaa !4
  %34 = tail call i32 @llvm.amdgcn.sdot4(i32 %32, i32 %33, i32 %31, i1 false)
  %inc.10 = or disjoint i32 %k.016, 11
  %add5.11 = add nuw nsw i32 %inc.10, %mul4
  %idxprom.11 = zext i32 %add5.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.11
  %35 = load i32, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !4
  %idxprom6.11 = zext nneg i32 %inc.10 to i64
  %arrayidx7.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.11
  %36 = load i32, ptr addrspace(1) %arrayidx7.11, align 4, !tbaa !4
  %37 = tail call i32 @llvm.amdgcn.sdot4(i32 %35, i32 %36, i32 %34, i1 false)
  %inc.11 = or disjoint i32 %k.016, 12
  %add5.12 = add nuw nsw i32 %inc.11, %mul4
  %idxprom.12 = zext i32 %add5.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.12
  %38 = load i32, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !4
  %idxprom6.12 = zext nneg i32 %inc.11 to i64
  %arrayidx7.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.12
  %39 = load i32, ptr addrspace(1) %arrayidx7.12, align 4, !tbaa !4
  %40 = tail call i32 @llvm.amdgcn.sdot4(i32 %38, i32 %39, i32 %37, i1 false)
  %inc.12 = or disjoint i32 %k.016, 13
  %add5.13 = add nuw nsw i32 %inc.12, %mul4
  %idxprom.13 = zext i32 %add5.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.13
  %41 = load i32, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !4
  %idxprom6.13 = zext nneg i32 %inc.12 to i64
  %arrayidx7.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.13
  %42 = load i32, ptr addrspace(1) %arrayidx7.13, align 4, !tbaa !4
  %43 = tail call i32 @llvm.amdgcn.sdot4(i32 %41, i32 %42, i32 %40, i1 false)
  %inc.13 = or disjoint i32 %k.016, 14
  %add5.14 = add nuw nsw i32 %inc.13, %mul4
  %idxprom.14 = zext i32 %add5.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.14
  %44 = load i32, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !4
  %idxprom6.14 = zext nneg i32 %inc.13 to i64
  %arrayidx7.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.14
  %45 = load i32, ptr addrspace(1) %arrayidx7.14, align 4, !tbaa !4
  %46 = tail call i32 @llvm.amdgcn.sdot4(i32 %44, i32 %45, i32 %43, i1 false)
  %inc.14 = or disjoint i32 %k.016, 15
  %add5.15 = add nuw nsw i32 %inc.14, %mul4
  %idxprom.15 = zext i32 %add5.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.15
  %47 = load i32, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !4
  %idxprom6.15 = zext nneg i32 %inc.14 to i64
  %arrayidx7.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.15
  %48 = load i32, ptr addrspace(1) %arrayidx7.15, align 4, !tbaa !4
  %49 = tail call i32 @llvm.amdgcn.sdot4(i32 %47, i32 %48, i32 %46, i1 false)
  %inc.15 = add nuw nsw i32 %k.016, 16
  %exitcond.not.15 = icmp eq i32 %inc.15, 64
  br i1 %exitcond.not.15, label %for.cond.cleanup, label %for.body, !llvm.loop !13
}

define protected amdgpu_kernel void @k_i4_shift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %shl = shl i32 %2, 28
  %shr = ashr exact i32 %shl, 28
  %shl11 = shl i32 %3, 28
  %shr12 = ashr exact i32 %shl11, 28
  %mul13 = mul nsw i32 %shr, %shr12
  %add14 = add nsw i32 %mul13, %4
  %shl.1 = shl i32 %2, 24
  %shr.1 = ashr i32 %shl.1, 28
  %shl11.1 = shl i32 %3, 24
  %shr12.1 = ashr i32 %shl11.1, 28
  %mul13.1 = mul nsw i32 %shr.1, %shr12.1
  %add14.1 = add nsw i32 %mul13.1, %add14
  %shl.2 = shl i32 %2, 20
  %shr.2 = ashr i32 %shl.2, 28
  %shl11.2 = shl i32 %3, 20
  %shr12.2 = ashr i32 %shl11.2, 28
  %mul13.2 = mul nsw i32 %shr.2, %shr12.2
  %add14.2 = add nsw i32 %mul13.2, %add14.1
  %shl.3 = shl i32 %2, 16
  %shr.3 = ashr i32 %shl.3, 28
  %shl11.3 = shl i32 %3, 16
  %shr12.3 = ashr i32 %shl11.3, 28
  %mul13.3 = mul nsw i32 %shr.3, %shr12.3
  %add14.3 = add nsw i32 %mul13.3, %add14.2
  %shl.4 = shl i32 %2, 12
  %shr.4 = ashr i32 %shl.4, 28
  %shl11.4 = shl i32 %3, 12
  %shr12.4 = ashr i32 %shl11.4, 28
  %mul13.4 = mul nsw i32 %shr.4, %shr12.4
  %add14.4 = add nsw i32 %mul13.4, %add14.3
  %shl.5 = shl i32 %2, 8
  %shr.5 = ashr i32 %shl.5, 28
  %shl11.5 = shl i32 %3, 8
  %shr12.5 = ashr i32 %shl11.5, 28
  %mul13.5 = mul nsw i32 %shr.5, %shr12.5
  %add14.5 = add nsw i32 %mul13.5, %add14.4
  %shl.6 = shl i32 %2, 4
  %shr.6 = ashr i32 %shl.6, 28
  %shl11.6 = shl i32 %3, 4
  %shr12.6 = ashr i32 %shl11.6, 28
  %mul13.6 = mul nsw i32 %shr.6, %shr12.6
  %add14.6 = add nsw i32 %mul13.6, %add14.5
  %shr.7 = ashr i32 %2, 28
  %shr12.7 = ashr i32 %3, 28
  %mul13.7 = mul nsw i32 %shr.7, %shr12.7
  %add14.7 = add nsw i32 %mul13.7, %add14.6
  store i32 %add14.7, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_i4_bi(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = tail call i32 @llvm.amdgcn.sdot8(i32 %2, i32 %3, i32 %4, i1 false)
  store i32 %5, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

declare i32 @llvm.amdgcn.sdot8(i32, i32, i32, i1 immarg) #2

define protected amdgpu_kernel void @k_h2_f32(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx7, align 4, !tbaa !14
  %5 = fpext <2 x half> %2 to <2 x float>
  %6 = fpext <2 x half> %3 to <2 x float>
  %7 = fmul contract <2 x float> %5, %6
  %8 = extractelement <2 x float> %7, i64 0
  %add10 = fadd contract float %4, %8
  %9 = extractelement <2 x float> %7, i64 1
  %add14 = fadd contract float %9, %add10
  store float %add14, ptr addrspace(1) %arrayidx7, align 4, !tbaa !14
  ret void
}

define protected amdgpu_kernel void @k_h2_f32_fma(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %4 = extractelement <2 x half> %2, i64 1
  %conv = fpext contract half %4 to float
  %5 = extractelement <2 x half> %3, i64 1
  %conv6 = fpext contract half %5 to float
  %6 = extractelement <2 x half> %2, i64 0
  %conv7 = fpext contract half %6 to float
  %7 = extractelement <2 x half> %3, i64 0
  %conv8 = fpext contract half %7 to float
  %arrayidx10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %8 = load float, ptr addrspace(1) %arrayidx10, align 4, !tbaa !14
  %9 = tail call contract float @llvm.fma.f32(float %conv7, float %conv8, float %8)
  %10 = tail call contract float @llvm.fma.f32(float %conv, float %conv6, float %9)
  store float %10, ptr addrspace(1) %arrayidx10, align 4, !tbaa !14
  ret void
}

declare float @llvm.fma.f32(float, float, float) #2

define protected amdgpu_kernel void @k_h2_hacc(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %mul6 = fmul contract <2 x half> %2, %3
  %arrayidx8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx8, align 4, !tbaa !14
  %shift = shufflevector <2 x half> %mul6, <2 x half> poison, <2 x i32> <i32 1, i32 poison>
  %foldExtExtBinop = fadd contract <2 x half> %mul6, %shift
  %add9 = extractelement <2 x half> %foldExtExtBinop, i64 0
  %conv = fpext contract half %add9 to float
  %add10 = fadd contract float %4, %conv
  store float %add10, ptr addrspace(1) %arrayidx8, align 4, !tbaa !14
  ret void
}

define protected amdgpu_kernel void @k_h2_bi(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx7, align 4, !tbaa !14
  %5 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %2, <2 x half> %3, float %4, i1 false)
  store float %5, ptr addrspace(1) %arrayidx7, align 4, !tbaa !14
  ret void
}

declare float @llvm.amdgcn.fdot2(<2 x half>, <2 x half>, float, i1 immarg) #2

define protected amdgpu_kernel void @k_h2_loop_f32(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom15 = zext i32 %add to i64
  %arrayidx16 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom15
  store float %add14.7, ptr addrspace(1) %arrayidx16, align 4, !tbaa !14
  ret void

for.body:
  %s.025 = phi float [ 0.000000e+00, %entry ], [ %add14.7, %for.body ]
  %k.024 = phi i32 [ 0, %entry ], [ %inc.7, %for.body ]
  %add5 = add nuw nsw i32 %k.024, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom6 = zext nneg i32 %k.024 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %4 = fpext <2 x half> %2 to <2 x float>
  %5 = fpext <2 x half> %3 to <2 x float>
  %6 = fmul contract <2 x float> %4, %5
  %7 = extractelement <2 x float> %6, i64 0
  %8 = extractelement <2 x float> %6, i64 1
  %add13 = fadd contract float %7, %8
  %add14 = fadd contract float %s.025, %add13
  %inc = or disjoint i32 %k.024, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %9 = load <2 x half>, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %10 = load <2 x half>, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %11 = fpext <2 x half> %9 to <2 x float>
  %12 = fpext <2 x half> %10 to <2 x float>
  %13 = fmul contract <2 x float> %11, %12
  %14 = extractelement <2 x float> %13, i64 0
  %15 = extractelement <2 x float> %13, i64 1
  %add13.1 = fadd contract float %14, %15
  %add14.1 = fadd contract float %add14, %add13.1
  %inc.1 = or disjoint i32 %k.024, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %16 = load <2 x half>, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %17 = load <2 x half>, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %18 = fpext <2 x half> %16 to <2 x float>
  %19 = fpext <2 x half> %17 to <2 x float>
  %20 = fmul contract <2 x float> %18, %19
  %21 = extractelement <2 x float> %20, i64 0
  %22 = extractelement <2 x float> %20, i64 1
  %add13.2 = fadd contract float %21, %22
  %add14.2 = fadd contract float %add14.1, %add13.2
  %inc.2 = or disjoint i32 %k.024, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %23 = load <2 x half>, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %24 = load <2 x half>, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %25 = fpext <2 x half> %23 to <2 x float>
  %26 = fpext <2 x half> %24 to <2 x float>
  %27 = fmul contract <2 x float> %25, %26
  %28 = extractelement <2 x float> %27, i64 0
  %29 = extractelement <2 x float> %27, i64 1
  %add13.3 = fadd contract float %28, %29
  %add14.3 = fadd contract float %add14.2, %add13.3
  %inc.3 = or disjoint i32 %k.024, 4
  %add5.4 = add nuw nsw i32 %inc.3, %mul4
  %idxprom.4 = zext i32 %add5.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %30 = load <2 x half>, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %idxprom6.4 = zext nneg i32 %inc.3 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.4
  %31 = load <2 x half>, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %32 = fpext <2 x half> %30 to <2 x float>
  %33 = fpext <2 x half> %31 to <2 x float>
  %34 = fmul contract <2 x float> %32, %33
  %35 = extractelement <2 x float> %34, i64 0
  %36 = extractelement <2 x float> %34, i64 1
  %add13.4 = fadd contract float %35, %36
  %add14.4 = fadd contract float %add14.3, %add13.4
  %inc.4 = or disjoint i32 %k.024, 5
  %add5.5 = add nuw nsw i32 %inc.4, %mul4
  %idxprom.5 = zext i32 %add5.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %37 = load <2 x half>, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %idxprom6.5 = zext nneg i32 %inc.4 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.5
  %38 = load <2 x half>, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %39 = fpext <2 x half> %37 to <2 x float>
  %40 = fpext <2 x half> %38 to <2 x float>
  %41 = fmul contract <2 x float> %39, %40
  %42 = extractelement <2 x float> %41, i64 0
  %43 = extractelement <2 x float> %41, i64 1
  %add13.5 = fadd contract float %42, %43
  %add14.5 = fadd contract float %add14.4, %add13.5
  %inc.5 = or disjoint i32 %k.024, 6
  %add5.6 = add nuw nsw i32 %inc.5, %mul4
  %idxprom.6 = zext i32 %add5.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %44 = load <2 x half>, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %idxprom6.6 = zext nneg i32 %inc.5 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.6
  %45 = load <2 x half>, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %46 = fpext <2 x half> %44 to <2 x float>
  %47 = fpext <2 x half> %45 to <2 x float>
  %48 = fmul contract <2 x float> %46, %47
  %49 = extractelement <2 x float> %48, i64 0
  %50 = extractelement <2 x float> %48, i64 1
  %add13.6 = fadd contract float %49, %50
  %add14.6 = fadd contract float %add14.5, %add13.6
  %inc.6 = or disjoint i32 %k.024, 7
  %add5.7 = add nuw nsw i32 %inc.6, %mul4
  %idxprom.7 = zext i32 %add5.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %51 = load <2 x half>, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %idxprom6.7 = zext nneg i32 %inc.6 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.7
  %52 = load <2 x half>, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %53 = fpext <2 x half> %51 to <2 x float>
  %54 = fpext <2 x half> %52 to <2 x float>
  %55 = fmul contract <2 x float> %53, %54
  %56 = extractelement <2 x float> %55, i64 0
  %57 = extractelement <2 x float> %55, i64 1
  %add13.7 = fadd contract float %56, %57
  %add14.7 = fadd contract float %add14.6, %add13.7
  %inc.7 = add nuw nsw i32 %k.024, 8
  %exitcond.not.7 = icmp eq i32 %inc.7, 64
  br i1 %exitcond.not.7, label %for.cond.cleanup, label %for.body, !llvm.loop !16
}

define protected amdgpu_kernel void @k_h2_loop_hacc(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %2 = fpext <2 x half> %52 to <2 x float>
  %3 = extractelement <2 x float> %2, i64 0
  %4 = extractelement <2 x float> %2, i64 1
  %add9 = fadd contract float %3, %4
  %idxprom10 = zext i32 %add to i64
  %arrayidx11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom10
  store float %add9, ptr addrspace(1) %arrayidx11, align 4, !tbaa !14
  ret void

for.body:
  %k.019 = phi i32 [ 0, %entry ], [ %inc.15, %for.body ]
  %s.018 = phi <2 x half> [ zeroinitializer, %entry ], [ %52, %for.body ]
  %add5 = add nuw nsw i32 %k.019, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %5 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom6 = zext nneg i32 %k.019 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %6 = load <2 x half>, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %7 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %5, <2 x half> %6, <2 x half> %s.018)
  %inc = or disjoint i32 %k.019, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %8 = load <2 x half>, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %9 = load <2 x half>, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %10 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %8, <2 x half> %9, <2 x half> %7)
  %inc.1 = or disjoint i32 %k.019, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %11 = load <2 x half>, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %12 = load <2 x half>, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %13 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %11, <2 x half> %12, <2 x half> %10)
  %inc.2 = or disjoint i32 %k.019, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %14 = load <2 x half>, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %15 = load <2 x half>, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %16 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %14, <2 x half> %15, <2 x half> %13)
  %inc.3 = or disjoint i32 %k.019, 4
  %add5.4 = add nuw nsw i32 %inc.3, %mul4
  %idxprom.4 = zext i32 %add5.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %17 = load <2 x half>, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %idxprom6.4 = zext nneg i32 %inc.3 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.4
  %18 = load <2 x half>, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %19 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %17, <2 x half> %18, <2 x half> %16)
  %inc.4 = or disjoint i32 %k.019, 5
  %add5.5 = add nuw nsw i32 %inc.4, %mul4
  %idxprom.5 = zext i32 %add5.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %20 = load <2 x half>, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %idxprom6.5 = zext nneg i32 %inc.4 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.5
  %21 = load <2 x half>, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %22 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %20, <2 x half> %21, <2 x half> %19)
  %inc.5 = or disjoint i32 %k.019, 6
  %add5.6 = add nuw nsw i32 %inc.5, %mul4
  %idxprom.6 = zext i32 %add5.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %23 = load <2 x half>, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %idxprom6.6 = zext nneg i32 %inc.5 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.6
  %24 = load <2 x half>, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %25 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %23, <2 x half> %24, <2 x half> %22)
  %inc.6 = or disjoint i32 %k.019, 7
  %add5.7 = add nuw nsw i32 %inc.6, %mul4
  %idxprom.7 = zext i32 %add5.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %26 = load <2 x half>, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %idxprom6.7 = zext nneg i32 %inc.6 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.7
  %27 = load <2 x half>, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %28 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %26, <2 x half> %27, <2 x half> %25)
  %inc.7 = or disjoint i32 %k.019, 8
  %add5.8 = add nuw nsw i32 %inc.7, %mul4
  %idxprom.8 = zext i32 %add5.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.8
  %29 = load <2 x half>, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %idxprom6.8 = zext nneg i32 %inc.7 to i64
  %arrayidx7.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.8
  %30 = load <2 x half>, ptr addrspace(1) %arrayidx7.8, align 4, !tbaa !8
  %31 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %29, <2 x half> %30, <2 x half> %28)
  %inc.8 = or disjoint i32 %k.019, 9
  %add5.9 = add nuw nsw i32 %inc.8, %mul4
  %idxprom.9 = zext i32 %add5.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.9
  %32 = load <2 x half>, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !8
  %idxprom6.9 = zext nneg i32 %inc.8 to i64
  %arrayidx7.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.9
  %33 = load <2 x half>, ptr addrspace(1) %arrayidx7.9, align 4, !tbaa !8
  %34 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %32, <2 x half> %33, <2 x half> %31)
  %inc.9 = or disjoint i32 %k.019, 10
  %add5.10 = add nuw nsw i32 %inc.9, %mul4
  %idxprom.10 = zext i32 %add5.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.10
  %35 = load <2 x half>, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !8
  %idxprom6.10 = zext nneg i32 %inc.9 to i64
  %arrayidx7.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.10
  %36 = load <2 x half>, ptr addrspace(1) %arrayidx7.10, align 4, !tbaa !8
  %37 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %35, <2 x half> %36, <2 x half> %34)
  %inc.10 = or disjoint i32 %k.019, 11
  %add5.11 = add nuw nsw i32 %inc.10, %mul4
  %idxprom.11 = zext i32 %add5.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.11
  %38 = load <2 x half>, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !8
  %idxprom6.11 = zext nneg i32 %inc.10 to i64
  %arrayidx7.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.11
  %39 = load <2 x half>, ptr addrspace(1) %arrayidx7.11, align 4, !tbaa !8
  %40 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %38, <2 x half> %39, <2 x half> %37)
  %inc.11 = or disjoint i32 %k.019, 12
  %add5.12 = add nuw nsw i32 %inc.11, %mul4
  %idxprom.12 = zext i32 %add5.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.12
  %41 = load <2 x half>, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %idxprom6.12 = zext nneg i32 %inc.11 to i64
  %arrayidx7.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.12
  %42 = load <2 x half>, ptr addrspace(1) %arrayidx7.12, align 4, !tbaa !8
  %43 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %41, <2 x half> %42, <2 x half> %40)
  %inc.12 = or disjoint i32 %k.019, 13
  %add5.13 = add nuw nsw i32 %inc.12, %mul4
  %idxprom.13 = zext i32 %add5.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.13
  %44 = load <2 x half>, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %idxprom6.13 = zext nneg i32 %inc.12 to i64
  %arrayidx7.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.13
  %45 = load <2 x half>, ptr addrspace(1) %arrayidx7.13, align 4, !tbaa !8
  %46 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %44, <2 x half> %45, <2 x half> %43)
  %inc.13 = or disjoint i32 %k.019, 14
  %add5.14 = add nuw nsw i32 %inc.13, %mul4
  %idxprom.14 = zext i32 %add5.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.14
  %47 = load <2 x half>, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %idxprom6.14 = zext nneg i32 %inc.13 to i64
  %arrayidx7.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.14
  %48 = load <2 x half>, ptr addrspace(1) %arrayidx7.14, align 4, !tbaa !8
  %49 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %47, <2 x half> %48, <2 x half> %46)
  %inc.14 = or disjoint i32 %k.019, 15
  %add5.15 = add nuw nsw i32 %inc.14, %mul4
  %idxprom.15 = zext i32 %add5.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.15
  %50 = load <2 x half>, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %idxprom6.15 = zext nneg i32 %inc.14 to i64
  %arrayidx7.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.15
  %51 = load <2 x half>, ptr addrspace(1) %arrayidx7.15, align 4, !tbaa !8
  %52 = tail call contract <2 x half> @llvm.fma.v2f16(<2 x half> %50, <2 x half> %51, <2 x half> %49)
  %inc.15 = add nuw nsw i32 %k.019, 16
  %exitcond.not.15 = icmp eq i32 %inc.15, 64
  br i1 %exitcond.not.15, label %for.cond.cleanup, label %for.body, !llvm.loop !17
}

declare <2 x half> @llvm.fma.v2f16(<2 x half>, <2 x half>, <2 x half>) #2

define protected amdgpu_kernel void @k_h2_loop_bi(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom8 = zext i32 %add to i64
  %arrayidx9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom8
  store float %49, ptr addrspace(1) %arrayidx9, align 4, !tbaa !14
  ret void

for.body:
  %k.016 = phi i32 [ 0, %entry ], [ %inc.15, %for.body ]
  %s.015 = phi float [ 0.000000e+00, %entry ], [ %49, %for.body ]
  %add5 = add nuw nsw i32 %k.016, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom6 = zext nneg i32 %k.016 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %4 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %2, <2 x half> %3, float %s.015, i1 false)
  %inc = or disjoint i32 %k.016, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %5 = load <2 x half>, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %6 = load <2 x half>, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %7 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %5, <2 x half> %6, float %4, i1 false)
  %inc.1 = or disjoint i32 %k.016, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %8 = load <2 x half>, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %9 = load <2 x half>, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %10 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %8, <2 x half> %9, float %7, i1 false)
  %inc.2 = or disjoint i32 %k.016, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %11 = load <2 x half>, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %12 = load <2 x half>, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %13 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %11, <2 x half> %12, float %10, i1 false)
  %inc.3 = or disjoint i32 %k.016, 4
  %add5.4 = add nuw nsw i32 %inc.3, %mul4
  %idxprom.4 = zext i32 %add5.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %14 = load <2 x half>, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %idxprom6.4 = zext nneg i32 %inc.3 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.4
  %15 = load <2 x half>, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %16 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %14, <2 x half> %15, float %13, i1 false)
  %inc.4 = or disjoint i32 %k.016, 5
  %add5.5 = add nuw nsw i32 %inc.4, %mul4
  %idxprom.5 = zext i32 %add5.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %17 = load <2 x half>, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %idxprom6.5 = zext nneg i32 %inc.4 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.5
  %18 = load <2 x half>, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %19 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %17, <2 x half> %18, float %16, i1 false)
  %inc.5 = or disjoint i32 %k.016, 6
  %add5.6 = add nuw nsw i32 %inc.5, %mul4
  %idxprom.6 = zext i32 %add5.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %20 = load <2 x half>, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %idxprom6.6 = zext nneg i32 %inc.5 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.6
  %21 = load <2 x half>, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %22 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %20, <2 x half> %21, float %19, i1 false)
  %inc.6 = or disjoint i32 %k.016, 7
  %add5.7 = add nuw nsw i32 %inc.6, %mul4
  %idxprom.7 = zext i32 %add5.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %23 = load <2 x half>, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %idxprom6.7 = zext nneg i32 %inc.6 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.7
  %24 = load <2 x half>, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %25 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %23, <2 x half> %24, float %22, i1 false)
  %inc.7 = or disjoint i32 %k.016, 8
  %add5.8 = add nuw nsw i32 %inc.7, %mul4
  %idxprom.8 = zext i32 %add5.8 to i64
  %arrayidx.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.8
  %26 = load <2 x half>, ptr addrspace(1) %arrayidx.8, align 4, !tbaa !8
  %idxprom6.8 = zext nneg i32 %inc.7 to i64
  %arrayidx7.8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.8
  %27 = load <2 x half>, ptr addrspace(1) %arrayidx7.8, align 4, !tbaa !8
  %28 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %26, <2 x half> %27, float %25, i1 false)
  %inc.8 = or disjoint i32 %k.016, 9
  %add5.9 = add nuw nsw i32 %inc.8, %mul4
  %idxprom.9 = zext i32 %add5.9 to i64
  %arrayidx.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.9
  %29 = load <2 x half>, ptr addrspace(1) %arrayidx.9, align 4, !tbaa !8
  %idxprom6.9 = zext nneg i32 %inc.8 to i64
  %arrayidx7.9 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.9
  %30 = load <2 x half>, ptr addrspace(1) %arrayidx7.9, align 4, !tbaa !8
  %31 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %29, <2 x half> %30, float %28, i1 false)
  %inc.9 = or disjoint i32 %k.016, 10
  %add5.10 = add nuw nsw i32 %inc.9, %mul4
  %idxprom.10 = zext i32 %add5.10 to i64
  %arrayidx.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.10
  %32 = load <2 x half>, ptr addrspace(1) %arrayidx.10, align 4, !tbaa !8
  %idxprom6.10 = zext nneg i32 %inc.9 to i64
  %arrayidx7.10 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.10
  %33 = load <2 x half>, ptr addrspace(1) %arrayidx7.10, align 4, !tbaa !8
  %34 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %32, <2 x half> %33, float %31, i1 false)
  %inc.10 = or disjoint i32 %k.016, 11
  %add5.11 = add nuw nsw i32 %inc.10, %mul4
  %idxprom.11 = zext i32 %add5.11 to i64
  %arrayidx.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.11
  %35 = load <2 x half>, ptr addrspace(1) %arrayidx.11, align 4, !tbaa !8
  %idxprom6.11 = zext nneg i32 %inc.10 to i64
  %arrayidx7.11 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.11
  %36 = load <2 x half>, ptr addrspace(1) %arrayidx7.11, align 4, !tbaa !8
  %37 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %35, <2 x half> %36, float %34, i1 false)
  %inc.11 = or disjoint i32 %k.016, 12
  %add5.12 = add nuw nsw i32 %inc.11, %mul4
  %idxprom.12 = zext i32 %add5.12 to i64
  %arrayidx.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.12
  %38 = load <2 x half>, ptr addrspace(1) %arrayidx.12, align 4, !tbaa !8
  %idxprom6.12 = zext nneg i32 %inc.11 to i64
  %arrayidx7.12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.12
  %39 = load <2 x half>, ptr addrspace(1) %arrayidx7.12, align 4, !tbaa !8
  %40 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %38, <2 x half> %39, float %37, i1 false)
  %inc.12 = or disjoint i32 %k.016, 13
  %add5.13 = add nuw nsw i32 %inc.12, %mul4
  %idxprom.13 = zext i32 %add5.13 to i64
  %arrayidx.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.13
  %41 = load <2 x half>, ptr addrspace(1) %arrayidx.13, align 4, !tbaa !8
  %idxprom6.13 = zext nneg i32 %inc.12 to i64
  %arrayidx7.13 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.13
  %42 = load <2 x half>, ptr addrspace(1) %arrayidx7.13, align 4, !tbaa !8
  %43 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %41, <2 x half> %42, float %40, i1 false)
  %inc.13 = or disjoint i32 %k.016, 14
  %add5.14 = add nuw nsw i32 %inc.13, %mul4
  %idxprom.14 = zext i32 %add5.14 to i64
  %arrayidx.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.14
  %44 = load <2 x half>, ptr addrspace(1) %arrayidx.14, align 4, !tbaa !8
  %idxprom6.14 = zext nneg i32 %inc.13 to i64
  %arrayidx7.14 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.14
  %45 = load <2 x half>, ptr addrspace(1) %arrayidx7.14, align 4, !tbaa !8
  %46 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %44, <2 x half> %45, float %43, i1 false)
  %inc.14 = or disjoint i32 %k.016, 15
  %add5.15 = add nuw nsw i32 %inc.14, %mul4
  %idxprom.15 = zext i32 %add5.15 to i64
  %arrayidx.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.15
  %47 = load <2 x half>, ptr addrspace(1) %arrayidx.15, align 4, !tbaa !8
  %idxprom6.15 = zext nneg i32 %inc.14 to i64
  %arrayidx7.15 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.15
  %48 = load <2 x half>, ptr addrspace(1) %arrayidx7.15, align 4, !tbaa !8
  %49 = tail call contract float @llvm.amdgcn.fdot2(<2 x half> %47, <2 x half> %48, float %46, i1 false)
  %inc.15 = add nuw nsw i32 %k.016, 16
  %exitcond.not.15 = icmp eq i32 %inc.15, 64
  br i1 %exitcond.not.15, label %for.cond.cleanup, label %for.body, !llvm.loop !18
}

define protected amdgpu_kernel void @k_i8_cast_chain(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <4 x i8>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <4 x i8>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %5 = sext <4 x i8> %2 to <4 x i32>
  %6 = sext <4 x i8> %3 to <4 x i32>
  %7 = mul nsw <4 x i32> %6, %5
  %8 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %7)
  %op.rdx = add i32 %8, %4
  store i32 %op.rdx, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_i8_ushift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %sext = shl i32 %2, 24
  %conv8 = ashr exact i32 %sext, 24
  %sext52 = shl i32 %3, 24
  %conv10 = ashr exact i32 %sext52, 24
  %mul11 = mul nsw i32 %conv10, %conv8
  %5 = shl i32 %2, 16
  %conv14 = ashr i32 %5, 24
  %6 = shl i32 %3, 16
  %conv17 = ashr i32 %6, 24
  %mul18 = mul nsw i32 %conv17, %conv14
  %7 = shl i32 %2, 8
  %conv22 = ashr i32 %7, 24
  %8 = shl i32 %3, 8
  %conv25 = ashr i32 %8, 24
  %mul26 = mul nsw i32 %conv25, %conv22
  %conv30 = ashr i32 %2, 24
  %conv33 = ashr i32 %3, 24
  %mul34 = mul nsw i32 %conv33, %conv30
  %add12 = add i32 %mul34, %4
  %add19 = add i32 %add12, %mul11
  %add27 = add i32 %add19, %mul18
  %add35 = add i32 %add27, %mul26
  store i32 %add35, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_i8_loop_ushift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom36 = zext i32 %add to i64
  %arrayidx37 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom36
  store i32 %add35.3, ptr addrspace(1) %arrayidx37, align 4, !tbaa !4
  ret void

for.body:
  %s.060 = phi i32 [ 0, %entry ], [ %add35.3, %for.body ]
  %k.059 = phi i32 [ 0, %entry ], [ %inc.3, %for.body ]
  %add5 = add nuw nsw i32 %k.059, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %idxprom6 = zext nneg i32 %k.059 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %sext = shl i32 %2, 24
  %conv8 = ashr exact i32 %sext, 24
  %sext52 = shl i32 %3, 24
  %conv10 = ashr exact i32 %sext52, 24
  %mul11 = mul nsw i32 %conv10, %conv8
  %4 = shl i32 %2, 16
  %conv14 = ashr i32 %4, 24
  %5 = shl i32 %3, 16
  %conv17 = ashr i32 %5, 24
  %mul18 = mul nsw i32 %conv17, %conv14
  %6 = shl i32 %2, 8
  %conv22 = ashr i32 %6, 24
  %7 = shl i32 %3, 8
  %conv25 = ashr i32 %7, 24
  %mul26 = mul nsw i32 %conv25, %conv22
  %conv30 = ashr i32 %2, 24
  %conv33 = ashr i32 %3, 24
  %mul34 = mul nsw i32 %conv33, %conv30
  %add12 = add i32 %mul34, %s.060
  %add19 = add i32 %add12, %mul11
  %add27 = add i32 %add19, %mul18
  %add35 = add i32 %add27, %mul26
  %inc = or disjoint i32 %k.059, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %8 = load i32, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !4
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %9 = load i32, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !4
  %sext.1 = shl i32 %8, 24
  %conv8.1 = ashr exact i32 %sext.1, 24
  %sext52.1 = shl i32 %9, 24
  %conv10.1 = ashr exact i32 %sext52.1, 24
  %mul11.1 = mul nsw i32 %conv10.1, %conv8.1
  %10 = shl i32 %8, 16
  %conv14.1 = ashr i32 %10, 24
  %11 = shl i32 %9, 16
  %conv17.1 = ashr i32 %11, 24
  %mul18.1 = mul nsw i32 %conv17.1, %conv14.1
  %12 = shl i32 %8, 8
  %conv22.1 = ashr i32 %12, 24
  %13 = shl i32 %9, 8
  %conv25.1 = ashr i32 %13, 24
  %mul26.1 = mul nsw i32 %conv25.1, %conv22.1
  %conv30.1 = ashr i32 %8, 24
  %conv33.1 = ashr i32 %9, 24
  %mul34.1 = mul nsw i32 %conv33.1, %conv30.1
  %add12.1 = add i32 %mul34.1, %add35
  %add19.1 = add i32 %add12.1, %mul11.1
  %add27.1 = add i32 %add19.1, %mul18.1
  %add35.1 = add i32 %add27.1, %mul26.1
  %inc.1 = or disjoint i32 %k.059, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %14 = load i32, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !4
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %15 = load i32, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !4
  %sext.2 = shl i32 %14, 24
  %conv8.2 = ashr exact i32 %sext.2, 24
  %sext52.2 = shl i32 %15, 24
  %conv10.2 = ashr exact i32 %sext52.2, 24
  %mul11.2 = mul nsw i32 %conv10.2, %conv8.2
  %16 = shl i32 %14, 16
  %conv14.2 = ashr i32 %16, 24
  %17 = shl i32 %15, 16
  %conv17.2 = ashr i32 %17, 24
  %mul18.2 = mul nsw i32 %conv17.2, %conv14.2
  %18 = shl i32 %14, 8
  %conv22.2 = ashr i32 %18, 24
  %19 = shl i32 %15, 8
  %conv25.2 = ashr i32 %19, 24
  %mul26.2 = mul nsw i32 %conv25.2, %conv22.2
  %conv30.2 = ashr i32 %14, 24
  %conv33.2 = ashr i32 %15, 24
  %mul34.2 = mul nsw i32 %conv33.2, %conv30.2
  %add12.2 = add i32 %mul34.2, %add35.1
  %add19.2 = add i32 %add12.2, %mul11.2
  %add27.2 = add i32 %add19.2, %mul18.2
  %add35.2 = add i32 %add27.2, %mul26.2
  %inc.2 = or disjoint i32 %k.059, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %20 = load i32, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !4
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %21 = load i32, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !4
  %sext.3 = shl i32 %20, 24
  %conv8.3 = ashr exact i32 %sext.3, 24
  %sext52.3 = shl i32 %21, 24
  %conv10.3 = ashr exact i32 %sext52.3, 24
  %mul11.3 = mul nsw i32 %conv10.3, %conv8.3
  %22 = shl i32 %20, 16
  %conv14.3 = ashr i32 %22, 24
  %23 = shl i32 %21, 16
  %conv17.3 = ashr i32 %23, 24
  %mul18.3 = mul nsw i32 %conv17.3, %conv14.3
  %24 = shl i32 %20, 8
  %conv22.3 = ashr i32 %24, 24
  %25 = shl i32 %21, 8
  %conv25.3 = ashr i32 %25, 24
  %mul26.3 = mul nsw i32 %conv25.3, %conv22.3
  %conv30.3 = ashr i32 %20, 24
  %conv33.3 = ashr i32 %21, 24
  %mul34.3 = mul nsw i32 %conv33.3, %conv30.3
  %add12.3 = add i32 %mul34.3, %add35.2
  %add19.3 = add i32 %add12.3, %mul11.3
  %add27.3 = add i32 %add19.3, %mul18.3
  %add35.3 = add i32 %add27.3, %mul26.3
  %inc.3 = add nuw nsw i32 %k.059, 4
  %exitcond.not.3 = icmp eq i32 %inc.3, 64
  br i1 %exitcond.not.3, label %for.cond.cleanup, label %for.body, !llvm.loop !19
}

define protected amdgpu_kernel void @k_u8_loop_shift(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom26 = zext i32 %add to i64
  %arrayidx27 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom26
  store i32 %add25.3, ptr addrspace(1) %arrayidx27, align 4, !tbaa !4
  ret void

for.body:
  %s.043 = phi i32 [ 0, %entry ], [ %add25.3, %for.body ]
  %k.042 = phi i32 [ 0, %entry ], [ %inc.3, %for.body ]
  %add5 = add nuw nsw i32 %k.042, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %idxprom6 = zext nneg i32 %k.042 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %and = and i32 %2, 255
  %and8 = and i32 %3, 255
  %mul9 = mul nuw nsw i32 %and8, %and
  %add10 = add i32 %mul9, %s.043
  %shr = lshr i32 %2, 8
  %and11 = and i32 %shr, 255
  %shr12 = lshr i32 %3, 8
  %and13 = and i32 %shr12, 255
  %mul14 = mul nuw nsw i32 %and13, %and11
  %shr16 = lshr i32 %2, 16
  %and17 = and i32 %shr16, 255
  %shr18 = lshr i32 %3, 16
  %and19 = and i32 %shr18, 255
  %mul20 = mul nuw nsw i32 %and19, %and17
  %shr22 = lshr i32 %2, 24
  %shr23 = lshr i32 %3, 24
  %mul24 = mul nuw nsw i32 %shr23, %shr22
  %add15 = add i32 %add10, %mul24
  %add21 = add i32 %add15, %mul14
  %add25 = add i32 %add21, %mul20
  %inc = or disjoint i32 %k.042, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %4 = load i32, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !4
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %5 = load i32, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !4
  %and.1 = and i32 %4, 255
  %and8.1 = and i32 %5, 255
  %mul9.1 = mul nuw nsw i32 %and8.1, %and.1
  %add10.1 = add i32 %mul9.1, %add25
  %shr.1 = lshr i32 %4, 8
  %and11.1 = and i32 %shr.1, 255
  %shr12.1 = lshr i32 %5, 8
  %and13.1 = and i32 %shr12.1, 255
  %mul14.1 = mul nuw nsw i32 %and13.1, %and11.1
  %shr16.1 = lshr i32 %4, 16
  %and17.1 = and i32 %shr16.1, 255
  %shr18.1 = lshr i32 %5, 16
  %and19.1 = and i32 %shr18.1, 255
  %mul20.1 = mul nuw nsw i32 %and19.1, %and17.1
  %shr22.1 = lshr i32 %4, 24
  %shr23.1 = lshr i32 %5, 24
  %mul24.1 = mul nuw nsw i32 %shr23.1, %shr22.1
  %add15.1 = add i32 %add10.1, %mul24.1
  %add21.1 = add i32 %add15.1, %mul14.1
  %add25.1 = add i32 %add21.1, %mul20.1
  %inc.1 = or disjoint i32 %k.042, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %6 = load i32, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !4
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %7 = load i32, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !4
  %and.2 = and i32 %6, 255
  %and8.2 = and i32 %7, 255
  %mul9.2 = mul nuw nsw i32 %and8.2, %and.2
  %add10.2 = add i32 %mul9.2, %add25.1
  %shr.2 = lshr i32 %6, 8
  %and11.2 = and i32 %shr.2, 255
  %shr12.2 = lshr i32 %7, 8
  %and13.2 = and i32 %shr12.2, 255
  %mul14.2 = mul nuw nsw i32 %and13.2, %and11.2
  %shr16.2 = lshr i32 %6, 16
  %and17.2 = and i32 %shr16.2, 255
  %shr18.2 = lshr i32 %7, 16
  %and19.2 = and i32 %shr18.2, 255
  %mul20.2 = mul nuw nsw i32 %and19.2, %and17.2
  %shr22.2 = lshr i32 %6, 24
  %shr23.2 = lshr i32 %7, 24
  %mul24.2 = mul nuw nsw i32 %shr23.2, %shr22.2
  %add15.2 = add i32 %add10.2, %mul24.2
  %add21.2 = add i32 %add15.2, %mul14.2
  %add25.2 = add i32 %add21.2, %mul20.2
  %inc.2 = or disjoint i32 %k.042, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %8 = load i32, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !4
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %9 = load i32, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !4
  %and.3 = and i32 %8, 255
  %and8.3 = and i32 %9, 255
  %mul9.3 = mul nuw nsw i32 %and8.3, %and.3
  %add10.3 = add i32 %mul9.3, %add25.2
  %shr.3 = lshr i32 %8, 8
  %and11.3 = and i32 %shr.3, 255
  %shr12.3 = lshr i32 %9, 8
  %and13.3 = and i32 %shr12.3, 255
  %mul14.3 = mul nuw nsw i32 %and13.3, %and11.3
  %shr16.3 = lshr i32 %8, 16
  %and17.3 = and i32 %shr16.3, 255
  %shr18.3 = lshr i32 %9, 16
  %and19.3 = and i32 %shr18.3, 255
  %mul20.3 = mul nuw nsw i32 %and19.3, %and17.3
  %shr22.3 = lshr i32 %8, 24
  %shr23.3 = lshr i32 %9, 24
  %mul24.3 = mul nuw nsw i32 %shr23.3, %shr22.3
  %add15.3 = add i32 %add10.3, %mul24.3
  %add21.3 = add i32 %add15.3, %mul14.3
  %add25.3 = add i32 %add21.3, %mul20.3
  %inc.3 = add nuw nsw i32 %k.042, 4
  %exitcond.not.3 = icmp eq i32 %inc.3, 64
  br i1 %exitcond.not.3, label %for.cond.cleanup, label %for.body, !llvm.loop !20
}

define protected amdgpu_kernel void @k_h2_loop_chain(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom15 = zext i32 %add to i64
  %arrayidx16 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom15
  store float %add14.7, ptr addrspace(1) %arrayidx16, align 4, !tbaa !14
  ret void

for.body:
  %s.025 = phi float [ 0.000000e+00, %entry ], [ %add14.7, %for.body ]
  %k.024 = phi i32 [ 0, %entry ], [ %inc.7, %for.body ]
  %add5 = add nuw nsw i32 %k.024, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom6 = zext nneg i32 %k.024 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %4 = extractelement <2 x half> %2, i64 0
  %conv = fpext contract half %4 to float
  %5 = extractelement <2 x half> %3, i64 0
  %conv8 = fpext contract half %5 to float
  %mul9 = fmul contract float %conv, %conv8
  %add10 = fadd contract float %s.025, %mul9
  %6 = shufflevector <2 x half> %2, <2 x half> %3, <2 x i32> <i32 1, i32 3>
  %7 = fpext <2 x half> %6 to <2 x float>
  %8 = extractelement <2 x float> %7, i64 0
  %9 = extractelement <2 x float> %7, i64 1
  %mul13 = fmul contract float %8, %9
  %add14 = fadd contract float %mul13, %add10
  %inc = or disjoint i32 %k.024, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %10 = load <2 x half>, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %11 = load <2 x half>, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %12 = extractelement <2 x half> %10, i64 0
  %conv.1 = fpext contract half %12 to float
  %13 = extractelement <2 x half> %11, i64 0
  %conv8.1 = fpext contract half %13 to float
  %mul9.1 = fmul contract float %conv.1, %conv8.1
  %add10.1 = fadd contract float %add14, %mul9.1
  %14 = shufflevector <2 x half> %10, <2 x half> %11, <2 x i32> <i32 1, i32 3>
  %15 = fpext <2 x half> %14 to <2 x float>
  %16 = extractelement <2 x float> %15, i64 0
  %17 = extractelement <2 x float> %15, i64 1
  %mul13.1 = fmul contract float %16, %17
  %add14.1 = fadd contract float %mul13.1, %add10.1
  %inc.1 = or disjoint i32 %k.024, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %18 = load <2 x half>, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %19 = load <2 x half>, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %20 = extractelement <2 x half> %18, i64 0
  %conv.2 = fpext contract half %20 to float
  %21 = extractelement <2 x half> %19, i64 0
  %conv8.2 = fpext contract half %21 to float
  %mul9.2 = fmul contract float %conv.2, %conv8.2
  %add10.2 = fadd contract float %add14.1, %mul9.2
  %22 = shufflevector <2 x half> %18, <2 x half> %19, <2 x i32> <i32 1, i32 3>
  %23 = fpext <2 x half> %22 to <2 x float>
  %24 = extractelement <2 x float> %23, i64 0
  %25 = extractelement <2 x float> %23, i64 1
  %mul13.2 = fmul contract float %24, %25
  %add14.2 = fadd contract float %mul13.2, %add10.2
  %inc.2 = or disjoint i32 %k.024, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %26 = load <2 x half>, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %27 = load <2 x half>, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %28 = extractelement <2 x half> %26, i64 0
  %conv.3 = fpext contract half %28 to float
  %29 = extractelement <2 x half> %27, i64 0
  %conv8.3 = fpext contract half %29 to float
  %mul9.3 = fmul contract float %conv.3, %conv8.3
  %add10.3 = fadd contract float %add14.2, %mul9.3
  %30 = shufflevector <2 x half> %26, <2 x half> %27, <2 x i32> <i32 1, i32 3>
  %31 = fpext <2 x half> %30 to <2 x float>
  %32 = extractelement <2 x float> %31, i64 0
  %33 = extractelement <2 x float> %31, i64 1
  %mul13.3 = fmul contract float %32, %33
  %add14.3 = fadd contract float %mul13.3, %add10.3
  %inc.3 = or disjoint i32 %k.024, 4
  %add5.4 = add nuw nsw i32 %inc.3, %mul4
  %idxprom.4 = zext i32 %add5.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %34 = load <2 x half>, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %idxprom6.4 = zext nneg i32 %inc.3 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.4
  %35 = load <2 x half>, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %36 = extractelement <2 x half> %34, i64 0
  %conv.4 = fpext contract half %36 to float
  %37 = extractelement <2 x half> %35, i64 0
  %conv8.4 = fpext contract half %37 to float
  %mul9.4 = fmul contract float %conv.4, %conv8.4
  %add10.4 = fadd contract float %add14.3, %mul9.4
  %38 = shufflevector <2 x half> %34, <2 x half> %35, <2 x i32> <i32 1, i32 3>
  %39 = fpext <2 x half> %38 to <2 x float>
  %40 = extractelement <2 x float> %39, i64 0
  %41 = extractelement <2 x float> %39, i64 1
  %mul13.4 = fmul contract float %40, %41
  %add14.4 = fadd contract float %mul13.4, %add10.4
  %inc.4 = or disjoint i32 %k.024, 5
  %add5.5 = add nuw nsw i32 %inc.4, %mul4
  %idxprom.5 = zext i32 %add5.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %42 = load <2 x half>, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %idxprom6.5 = zext nneg i32 %inc.4 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.5
  %43 = load <2 x half>, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %44 = extractelement <2 x half> %42, i64 0
  %conv.5 = fpext contract half %44 to float
  %45 = extractelement <2 x half> %43, i64 0
  %conv8.5 = fpext contract half %45 to float
  %mul9.5 = fmul contract float %conv.5, %conv8.5
  %add10.5 = fadd contract float %add14.4, %mul9.5
  %46 = shufflevector <2 x half> %42, <2 x half> %43, <2 x i32> <i32 1, i32 3>
  %47 = fpext <2 x half> %46 to <2 x float>
  %48 = extractelement <2 x float> %47, i64 0
  %49 = extractelement <2 x float> %47, i64 1
  %mul13.5 = fmul contract float %48, %49
  %add14.5 = fadd contract float %mul13.5, %add10.5
  %inc.5 = or disjoint i32 %k.024, 6
  %add5.6 = add nuw nsw i32 %inc.5, %mul4
  %idxprom.6 = zext i32 %add5.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %50 = load <2 x half>, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %idxprom6.6 = zext nneg i32 %inc.5 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.6
  %51 = load <2 x half>, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %52 = extractelement <2 x half> %50, i64 0
  %conv.6 = fpext contract half %52 to float
  %53 = extractelement <2 x half> %51, i64 0
  %conv8.6 = fpext contract half %53 to float
  %mul9.6 = fmul contract float %conv.6, %conv8.6
  %add10.6 = fadd contract float %add14.5, %mul9.6
  %54 = shufflevector <2 x half> %50, <2 x half> %51, <2 x i32> <i32 1, i32 3>
  %55 = fpext <2 x half> %54 to <2 x float>
  %56 = extractelement <2 x float> %55, i64 0
  %57 = extractelement <2 x float> %55, i64 1
  %mul13.6 = fmul contract float %56, %57
  %add14.6 = fadd contract float %mul13.6, %add10.6
  %inc.6 = or disjoint i32 %k.024, 7
  %add5.7 = add nuw nsw i32 %inc.6, %mul4
  %idxprom.7 = zext i32 %add5.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %58 = load <2 x half>, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %idxprom6.7 = zext nneg i32 %inc.6 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.7
  %59 = load <2 x half>, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %60 = extractelement <2 x half> %58, i64 0
  %conv.7 = fpext contract half %60 to float
  %61 = extractelement <2 x half> %59, i64 0
  %conv8.7 = fpext contract half %61 to float
  %mul9.7 = fmul contract float %conv.7, %conv8.7
  %add10.7 = fadd contract float %add14.6, %mul9.7
  %62 = shufflevector <2 x half> %58, <2 x half> %59, <2 x i32> <i32 1, i32 3>
  %63 = fpext <2 x half> %62 to <2 x float>
  %64 = extractelement <2 x float> %63, i64 0
  %65 = extractelement <2 x float> %63, i64 1
  %mul13.7 = fmul contract float %64, %65
  %add14.7 = fadd contract float %mul13.7, %add10.7
  %inc.7 = add nuw nsw i32 %k.024, 8
  %exitcond.not.7 = icmp eq i32 %inc.7, 64
  br i1 %exitcond.not.7, label %for.cond.cleanup, label %for.body, !llvm.loop !21
}

define protected amdgpu_kernel void @k_h2_loop_fmaf(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  br label %for.body

for.cond.cleanup:
  %idxprom11 = zext i32 %add to i64
  %arrayidx12 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom11
  store float %65, ptr addrspace(1) %arrayidx12, align 4, !tbaa !14
  ret void

for.body:
  %s.021 = phi float [ 0.000000e+00, %entry ], [ %65, %for.body ]
  %k.020 = phi i32 [ 0, %entry ], [ %inc.7, %for.body ]
  %add5 = add nuw nsw i32 %k.020, %mul4
  %idxprom = zext i32 %add5 to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %idxprom6 = zext nneg i32 %k.020 to i64
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx7, align 4, !tbaa !8
  %4 = extractelement <2 x half> %2, i64 1
  %conv = fpext contract half %4 to float
  %5 = extractelement <2 x half> %3, i64 1
  %conv8 = fpext contract half %5 to float
  %6 = extractelement <2 x half> %2, i64 0
  %conv9 = fpext contract half %6 to float
  %7 = extractelement <2 x half> %3, i64 0
  %conv10 = fpext contract half %7 to float
  %8 = tail call contract float @llvm.fma.f32(float %conv9, float %conv10, float %s.021)
  %9 = tail call contract float @llvm.fma.f32(float %conv, float %conv8, float %8)
  %inc = or disjoint i32 %k.020, 1
  %add5.1 = add nuw nsw i32 %inc, %mul4
  %idxprom.1 = zext i32 %add5.1 to i64
  %arrayidx.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.1
  %10 = load <2 x half>, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !8
  %idxprom6.1 = zext nneg i32 %inc to i64
  %arrayidx7.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.1
  %11 = load <2 x half>, ptr addrspace(1) %arrayidx7.1, align 4, !tbaa !8
  %12 = extractelement <2 x half> %10, i64 1
  %conv.1 = fpext contract half %12 to float
  %13 = extractelement <2 x half> %11, i64 1
  %conv8.1 = fpext contract half %13 to float
  %14 = extractelement <2 x half> %10, i64 0
  %conv9.1 = fpext contract half %14 to float
  %15 = extractelement <2 x half> %11, i64 0
  %conv10.1 = fpext contract half %15 to float
  %16 = tail call contract float @llvm.fma.f32(float %conv9.1, float %conv10.1, float %9)
  %17 = tail call contract float @llvm.fma.f32(float %conv.1, float %conv8.1, float %16)
  %inc.1 = or disjoint i32 %k.020, 2
  %add5.2 = add nuw nsw i32 %inc.1, %mul4
  %idxprom.2 = zext i32 %add5.2 to i64
  %arrayidx.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.2
  %18 = load <2 x half>, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !8
  %idxprom6.2 = zext nneg i32 %inc.1 to i64
  %arrayidx7.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.2
  %19 = load <2 x half>, ptr addrspace(1) %arrayidx7.2, align 4, !tbaa !8
  %20 = extractelement <2 x half> %18, i64 1
  %conv.2 = fpext contract half %20 to float
  %21 = extractelement <2 x half> %19, i64 1
  %conv8.2 = fpext contract half %21 to float
  %22 = extractelement <2 x half> %18, i64 0
  %conv9.2 = fpext contract half %22 to float
  %23 = extractelement <2 x half> %19, i64 0
  %conv10.2 = fpext contract half %23 to float
  %24 = tail call contract float @llvm.fma.f32(float %conv9.2, float %conv10.2, float %17)
  %25 = tail call contract float @llvm.fma.f32(float %conv.2, float %conv8.2, float %24)
  %inc.2 = or disjoint i32 %k.020, 3
  %add5.3 = add nuw nsw i32 %inc.2, %mul4
  %idxprom.3 = zext i32 %add5.3 to i64
  %arrayidx.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.3
  %26 = load <2 x half>, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !8
  %idxprom6.3 = zext nneg i32 %inc.2 to i64
  %arrayidx7.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.3
  %27 = load <2 x half>, ptr addrspace(1) %arrayidx7.3, align 4, !tbaa !8
  %28 = extractelement <2 x half> %26, i64 1
  %conv.3 = fpext contract half %28 to float
  %29 = extractelement <2 x half> %27, i64 1
  %conv8.3 = fpext contract half %29 to float
  %30 = extractelement <2 x half> %26, i64 0
  %conv9.3 = fpext contract half %30 to float
  %31 = extractelement <2 x half> %27, i64 0
  %conv10.3 = fpext contract half %31 to float
  %32 = tail call contract float @llvm.fma.f32(float %conv9.3, float %conv10.3, float %25)
  %33 = tail call contract float @llvm.fma.f32(float %conv.3, float %conv8.3, float %32)
  %inc.3 = or disjoint i32 %k.020, 4
  %add5.4 = add nuw nsw i32 %inc.3, %mul4
  %idxprom.4 = zext i32 %add5.4 to i64
  %arrayidx.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.4
  %34 = load <2 x half>, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !8
  %idxprom6.4 = zext nneg i32 %inc.3 to i64
  %arrayidx7.4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.4
  %35 = load <2 x half>, ptr addrspace(1) %arrayidx7.4, align 4, !tbaa !8
  %36 = extractelement <2 x half> %34, i64 1
  %conv.4 = fpext contract half %36 to float
  %37 = extractelement <2 x half> %35, i64 1
  %conv8.4 = fpext contract half %37 to float
  %38 = extractelement <2 x half> %34, i64 0
  %conv9.4 = fpext contract half %38 to float
  %39 = extractelement <2 x half> %35, i64 0
  %conv10.4 = fpext contract half %39 to float
  %40 = tail call contract float @llvm.fma.f32(float %conv9.4, float %conv10.4, float %33)
  %41 = tail call contract float @llvm.fma.f32(float %conv.4, float %conv8.4, float %40)
  %inc.4 = or disjoint i32 %k.020, 5
  %add5.5 = add nuw nsw i32 %inc.4, %mul4
  %idxprom.5 = zext i32 %add5.5 to i64
  %arrayidx.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.5
  %42 = load <2 x half>, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !8
  %idxprom6.5 = zext nneg i32 %inc.4 to i64
  %arrayidx7.5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.5
  %43 = load <2 x half>, ptr addrspace(1) %arrayidx7.5, align 4, !tbaa !8
  %44 = extractelement <2 x half> %42, i64 1
  %conv.5 = fpext contract half %44 to float
  %45 = extractelement <2 x half> %43, i64 1
  %conv8.5 = fpext contract half %45 to float
  %46 = extractelement <2 x half> %42, i64 0
  %conv9.5 = fpext contract half %46 to float
  %47 = extractelement <2 x half> %43, i64 0
  %conv10.5 = fpext contract half %47 to float
  %48 = tail call contract float @llvm.fma.f32(float %conv9.5, float %conv10.5, float %41)
  %49 = tail call contract float @llvm.fma.f32(float %conv.5, float %conv8.5, float %48)
  %inc.5 = or disjoint i32 %k.020, 6
  %add5.6 = add nuw nsw i32 %inc.5, %mul4
  %idxprom.6 = zext i32 %add5.6 to i64
  %arrayidx.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.6
  %50 = load <2 x half>, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !8
  %idxprom6.6 = zext nneg i32 %inc.5 to i64
  %arrayidx7.6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.6
  %51 = load <2 x half>, ptr addrspace(1) %arrayidx7.6, align 4, !tbaa !8
  %52 = extractelement <2 x half> %50, i64 1
  %conv.6 = fpext contract half %52 to float
  %53 = extractelement <2 x half> %51, i64 1
  %conv8.6 = fpext contract half %53 to float
  %54 = extractelement <2 x half> %50, i64 0
  %conv9.6 = fpext contract half %54 to float
  %55 = extractelement <2 x half> %51, i64 0
  %conv10.6 = fpext contract half %55 to float
  %56 = tail call contract float @llvm.fma.f32(float %conv9.6, float %conv10.6, float %49)
  %57 = tail call contract float @llvm.fma.f32(float %conv.6, float %conv8.6, float %56)
  %inc.6 = or disjoint i32 %k.020, 7
  %add5.7 = add nuw nsw i32 %inc.6, %mul4
  %idxprom.7 = zext i32 %add5.7 to i64
  %arrayidx.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom.7
  %58 = load <2 x half>, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !8
  %idxprom6.7 = zext nneg i32 %inc.6 to i64
  %arrayidx7.7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom6.7
  %59 = load <2 x half>, ptr addrspace(1) %arrayidx7.7, align 4, !tbaa !8
  %60 = extractelement <2 x half> %58, i64 1
  %conv.7 = fpext contract half %60 to float
  %61 = extractelement <2 x half> %59, i64 1
  %conv8.7 = fpext contract half %61 to float
  %62 = extractelement <2 x half> %58, i64 0
  %conv9.7 = fpext contract half %62 to float
  %63 = extractelement <2 x half> %59, i64 0
  %conv10.7 = fpext contract half %63 to float
  %64 = tail call contract float @llvm.fma.f32(float %conv9.7, float %conv10.7, float %57)
  %65 = tail call contract float @llvm.fma.f32(float %conv.7, float %conv8.7, float %64)
  %inc.7 = add nuw nsw i32 %k.020, 8
  %exitcond.not.7 = icmp eq i32 %inc.7, 64
  br i1 %exitcond.not.7, label %for.cond.cleanup, label %for.body, !llvm.loop !22
}

define protected amdgpu_kernel void @k_h2_chain_nocontract(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load <2 x half>, ptr addrspace(1) %arrayidx, align 4, !tbaa !8
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load <2 x half>, ptr addrspace(1) %arrayidx5, align 4, !tbaa !8
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load float, ptr addrspace(1) %arrayidx7, align 4, !tbaa !14
  %5 = fpext <2 x half> %2 to <2 x float>
  %6 = fpext <2 x half> %3 to <2 x float>
  %7 = fmul <2 x float> %5, %6
  %8 = extractelement <2 x float> %7, i64 0
  %add10 = fadd float %4, %8
  %9 = extractelement <2 x float> %7, i64 1
  %add14 = fadd float %9, %add10
  store float %add14, ptr addrspace(1) %arrayidx7, align 4, !tbaa !14
  ret void
}

define protected amdgpu_kernel void @k_i8_ptr(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idx.ext = zext i32 %add to i64
  %add.ptr = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idx.ext
  %add.ptr5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idx.ext
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idx.ext
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %3 = load <4 x i8>, ptr addrspace(1) %add.ptr, align 1, !tbaa !8
  %4 = sext <4 x i8> %3 to <4 x i32>
  %5 = load <4 x i8>, ptr addrspace(1) %add.ptr5, align 1, !tbaa !8
  %6 = sext <4 x i8> %5 to <4 x i32>
  %7 = mul nsw <4 x i32> %6, %4
  %8 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %7)
  %op.rdx = add i32 %8, %2
  store i32 %op.rdx, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

define protected amdgpu_kernel void @k_i8_loop_ptr(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #3 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul4 = shl i32 %add, 6
  %idx.ext = zext i32 %mul4 to i64
  %add.ptr = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idx.ext
  br label %for.body

for.cond.cleanup:
  %idxprom = zext i32 %add to i64
  %arrayidx31 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store i32 %op.rdx.3, ptr addrspace(1) %arrayidx31, align 4, !tbaa !4
  ret void

for.body:
  %s.047 = phi i32 [ 0, %entry ], [ %op.rdx.3, %for.body ]
  %k.046 = phi i32 [ 0, %entry ], [ %inc.3, %for.body ]
  %idx.ext5 = zext nneg i32 %k.046 to i64
  %add.ptr6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %add.ptr, i64 %idx.ext5
  %add.ptr8 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idx.ext5
  %2 = load <4 x i8>, ptr addrspace(1) %add.ptr6, align 1, !tbaa !8
  %3 = sext <4 x i8> %2 to <4 x i32>
  %4 = load <4 x i8>, ptr addrspace(1) %add.ptr8, align 1, !tbaa !8
  %5 = sext <4 x i8> %4 to <4 x i32>
  %6 = mul nsw <4 x i32> %5, %3
  %7 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %6)
  %op.rdx = add i32 %7, %s.047
  %inc = or disjoint i32 %k.046, 1
  %idx.ext5.1 = zext nneg i32 %inc to i64
  %add.ptr6.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %add.ptr, i64 %idx.ext5.1
  %add.ptr8.1 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idx.ext5.1
  %8 = load <4 x i8>, ptr addrspace(1) %add.ptr6.1, align 1, !tbaa !8
  %9 = sext <4 x i8> %8 to <4 x i32>
  %10 = load <4 x i8>, ptr addrspace(1) %add.ptr8.1, align 1, !tbaa !8
  %11 = sext <4 x i8> %10 to <4 x i32>
  %12 = mul nsw <4 x i32> %11, %9
  %13 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %12)
  %op.rdx.1 = add i32 %13, %op.rdx
  %inc.1 = or disjoint i32 %k.046, 2
  %idx.ext5.2 = zext nneg i32 %inc.1 to i64
  %add.ptr6.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %add.ptr, i64 %idx.ext5.2
  %add.ptr8.2 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idx.ext5.2
  %14 = load <4 x i8>, ptr addrspace(1) %add.ptr6.2, align 1, !tbaa !8
  %15 = sext <4 x i8> %14 to <4 x i32>
  %16 = load <4 x i8>, ptr addrspace(1) %add.ptr8.2, align 1, !tbaa !8
  %17 = sext <4 x i8> %16 to <4 x i32>
  %18 = mul nsw <4 x i32> %17, %15
  %19 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %18)
  %op.rdx.2 = add i32 %19, %op.rdx.1
  %inc.2 = or disjoint i32 %k.046, 3
  %idx.ext5.3 = zext nneg i32 %inc.2 to i64
  %add.ptr6.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %add.ptr, i64 %idx.ext5.3
  %add.ptr8.3 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idx.ext5.3
  %20 = load <4 x i8>, ptr addrspace(1) %add.ptr6.3, align 1, !tbaa !8
  %21 = sext <4 x i8> %20 to <4 x i32>
  %22 = load <4 x i8>, ptr addrspace(1) %add.ptr8.3, align 1, !tbaa !8
  %23 = sext <4 x i8> %22 to <4 x i32>
  %24 = mul nsw <4 x i32> %23, %21
  %25 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %24)
  %op.rdx.3 = add i32 %25, %op.rdx.2
  %inc.3 = add nuw nsw i32 %k.046, 4
  %exitcond.not.3 = icmp eq i32 %inc.3, 64
  br i1 %exitcond.not.3, label %for.cond.cleanup, label %for.body, !llvm.loop !23
}

define protected amdgpu_kernel void @k_i8_maskcast(ptr addrspace(1) noalias noundef readonly captures(none) %a.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %b.coerce, ptr addrspace(1) noalias noundef captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %a.coerce, i64 %idxprom
  %2 = load i32, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %b.coerce, i64 %idxprom
  %3 = load i32, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  %arrayidx7 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  %4 = load i32, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  %sext = shl i32 %2, 24
  %conv8 = ashr exact i32 %sext, 24
  %sext59 = shl i32 %3, 24
  %conv11 = ashr exact i32 %sext59, 24
  %mul12 = mul nsw i32 %conv11, %conv8
  %5 = shl i32 %2, 16
  %conv16 = ashr i32 %5, 24
  %6 = shl i32 %3, 16
  %conv20 = ashr i32 %6, 24
  %mul21 = mul nsw i32 %conv20, %conv16
  %7 = shl i32 %2, 8
  %conv26 = ashr i32 %7, 24
  %8 = shl i32 %3, 8
  %conv30 = ashr i32 %8, 24
  %mul31 = mul nsw i32 %conv30, %conv26
  %conv36 = ashr i32 %2, 24
  %conv40 = ashr i32 %3, 24
  %mul41 = mul nsw i32 %conv40, %conv36
  %add13 = add i32 %mul41, %4
  %add22 = add i32 %add13, %mul12
  %add32 = add i32 %add22, %mul21
  %add42 = add i32 %add32, %mul31
  store i32 %add42, ptr addrspace(1) %arrayidx7, align 4, !tbaa !4
  ret void
}

declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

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
!8 = !{!6, !6, i64 0}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
!13 = distinct !{!13, !10}
!14 = !{!15, !15, i64 0}
!15 = !{!"float", !6, i64 0}
!16 = distinct !{!16, !10}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !10}
!19 = distinct !{!19, !10}
!20 = distinct !{!20, !10}
!21 = distinct !{!21, !10}
!22 = distinct !{!22, !10}
!23 = distinct !{!23, !10}