; ModuleID = '/app/example.cpp'
source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

$_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi = comdat any

$_Z8nt_widthILi0EEvPKhPj = comdat any

$_Z8nt_widthILi1EEvPKhPj = comdat any

@__hip_cuid_6fffc25c5b392e3b = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_6fffc25c5b392e3b to ptr)], section "llvm.metadata"

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi0ELi0EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp84 = icmp slt i32 %1, %nb
  br i1 %cmp84, label %for.body, label %for.cond44.preheader

for.cond44.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i = shl nuw nsw i32 %2, 2
  %shl.i = xor i32 %xor.i, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i, i32 %3)
  %5 = bitcast i32 %4 to float
  %add49 = fadd contract float %acc.0.lcssa, %5
  %xor.i.1 = shl nuw nsw i32 %2, 2
  %shl.i.1 = xor i32 %xor.i.1, 32
  %6 = bitcast float %add49 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add49.1 = fadd contract float %add49, %8
  %xor.i.2 = shl nuw nsw i32 %2, 2
  %shl.i.2 = xor i32 %xor.i.2, 16
  %9 = bitcast float %add49.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add49.2 = fadd contract float %add49.1, %11
  %xor.i.3 = shl nuw nsw i32 %2, 2
  %shl.i.3 = xor i32 %xor.i.3, 8
  %12 = bitcast float %add49.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add49.3 = fadd contract float %add49.2, %14
  %xor.i.4 = shl nuw nsw i32 %2, 2
  %shl.i.4 = xor i32 %xor.i.4, 4
  %15 = bitcast float %add49.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.4, i32 %15)
  %cmp54 = icmp eq i32 %1, 0
  br i1 %cmp54, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.086 = phi float [ %add, %for.body ], [ 0.000000e+00, %entry ]
  %ib.085 = phi i32 [ %add42, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.085 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr29 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %add.ptr15.val = load i32, ptr addrspace(1) %qs, align 2
  %and = and i32 %add.ptr15.val, 252645135
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = tail call i32 @llvm.amdgcn.sdot4(i32 %and, i32 %17, i32 0, i1 false)
  %shr = lshr i32 %add.ptr15.val, 4
  %and24 = and i32 %shr, 252645135
  %19 = load i32, ptr addrspace(1) %add.ptr29, align 1, !tbaa !4
  %20 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24, i32 %19, i32 %18, i1 false)
  %add.ptr15.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 6
  %add.ptr15.val.1 = load i32, ptr addrspace(1) %add.ptr15.1, align 2
  %and.1 = and i32 %add.ptr15.val.1, 252645135
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %21 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %22 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.1, i32 %21, i32 %20, i1 false)
  %shr.1 = lshr i32 %add.ptr15.val.1, 4
  %and24.1 = and i32 %shr.1, 252645135
  %add.ptr32.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %23 = load i32, ptr addrspace(1) %add.ptr32.1, align 1, !tbaa !4
  %24 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.1, i32 %23, i32 %22, i1 false)
  %add.ptr15.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 10
  %add.ptr15.val.2 = load i32, ptr addrspace(1) %add.ptr15.2, align 2
  %and.2 = and i32 %add.ptr15.val.2, 252645135
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %25 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %26 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.2, i32 %25, i32 %24, i1 false)
  %shr.2 = lshr i32 %add.ptr15.val.2, 4
  %and24.2 = and i32 %shr.2, 252645135
  %add.ptr32.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %27 = load i32, ptr addrspace(1) %add.ptr32.2, align 1, !tbaa !4
  %28 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.2, i32 %27, i32 %26, i1 false)
  %add.ptr15.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 14
  %add.ptr15.val.3 = load i32, ptr addrspace(1) %add.ptr15.3, align 2
  %and.3 = and i32 %add.ptr15.val.3, 252645135
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %29 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %30 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.3, i32 %29, i32 %28, i1 false)
  %shr.3 = lshr i32 %add.ptr15.val.3, 4
  %and24.3 = and i32 %shr.3, 252645135
  %add.ptr32.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %31 = load i32, ptr addrspace(1) %add.ptr32.3, align 1, !tbaa !4
  %32 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.3, i32 %31, i32 %30, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %33 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %34 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i = fpext contract half %33 to float
  %conv4.i = fpext contract half %34 to float
  %conv37 = sitofp i32 %32 to float
  %mul38 = fmul contract float %conv37, %conv.i
  %mul39 = fmul contract float %conv4.i, 8.000000e+00
  %sub = fsub contract float %mul38, %mul39
  %mul40 = fmul contract float %sub, %conv.i.i
  %add = fadd contract float %acc.086, %mul40
  %add42 = add nuw nsw i32 %ib.085, 32
  %cmp = icmp slt i32 %add42, %nb
  br i1 %cmp, label %for.body, label %for.cond44.preheader, !llvm.loop !10

if.then:                                          ; preds = %for.cond44.preheader
  %35 = bitcast i32 %16 to float
  %add49.4 = fadd contract float %add49.3, %35
  %arrayidx57 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add49.4, ptr addrspace(1) %arrayidx57, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond44.preheader
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.amdgcn.sdot4(i32, i32, i32, i1 immarg) #1

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi1ELi0EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp91 = icmp slt i32 %1, %nb
  br i1 %cmp91, label %for.body, label %for.cond46.preheader

for.cond46.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add42, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i85 = shl nuw nsw i32 %2, 2
  %shl.i86 = xor i32 %xor.i85, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i86, i32 %3)
  %5 = bitcast i32 %4 to float
  %add51 = fadd contract float %acc.0.lcssa, %5
  %xor.i85.1 = shl nuw nsw i32 %2, 2
  %shl.i86.1 = xor i32 %xor.i85.1, 32
  %6 = bitcast float %add51 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i86.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add51.1 = fadd contract float %add51, %8
  %xor.i85.2 = shl nuw nsw i32 %2, 2
  %shl.i86.2 = xor i32 %xor.i85.2, 16
  %9 = bitcast float %add51.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i86.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add51.2 = fadd contract float %add51.1, %11
  %xor.i85.3 = shl nuw nsw i32 %2, 2
  %shl.i86.3 = xor i32 %xor.i85.3, 8
  %12 = bitcast float %add51.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i86.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add51.3 = fadd contract float %add51.2, %14
  %xor.i85.4 = shl nuw nsw i32 %2, 2
  %shl.i86.4 = xor i32 %xor.i85.4, 4
  %15 = bitcast float %add51.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i86.4, i32 %15)
  %cmp55 = icmp eq i32 %1, 0
  br i1 %cmp55, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.093 = phi float [ %add42, %for.body ], [ 0.000000e+00, %entry ]
  %ib.092 = phi i32 [ %add44, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.092 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr28 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = load i32, ptr addrspace(1) %add.ptr28, align 1, !tbaa !4
  %xor.i = lshr i32 %17, 4
  %shr.i = and i32 %xor.i, 252645135
  %xor1.i = and i32 %18, -252645136
  %19 = or disjoint i32 %xor1.i, %shr.i
  %or.i = xor i32 %19, -2004318072
  %and3.i = and i32 %17, 252645135
  %and4.i = shl i32 %18, 4
  %shl.i = and i32 %and4.i, -252645136
  %or5.i = or disjoint i32 %shl.i, %and3.i
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %20 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %add.ptr31.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %21 = load i32, ptr addrspace(1) %add.ptr31.1, align 1, !tbaa !4
  %xor.i.1 = lshr i32 %20, 4
  %shr.i.1 = and i32 %xor.i.1, 252645135
  %xor1.i.1 = and i32 %21, -252645136
  %22 = or disjoint i32 %xor1.i.1, %shr.i.1
  %or.i.1 = xor i32 %22, -2004318072
  %and3.i.1 = and i32 %20, 252645135
  %and4.i.1 = shl i32 %21, 4
  %shl.i.1 = and i32 %and4.i.1, -252645136
  %or5.i.1 = or disjoint i32 %shl.i.1, %and3.i.1
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %23 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %add.ptr31.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %24 = load i32, ptr addrspace(1) %add.ptr31.2, align 1, !tbaa !4
  %xor.i.2 = lshr i32 %23, 4
  %shr.i.2 = and i32 %xor.i.2, 252645135
  %xor1.i.2 = and i32 %24, -252645136
  %25 = or disjoint i32 %xor1.i.2, %shr.i.2
  %or.i.2 = xor i32 %25, -2004318072
  %and3.i.2 = and i32 %23, 252645135
  %and4.i.2 = shl i32 %24, 4
  %shl.i.2 = and i32 %and4.i.2, -252645136
  %or5.i.2 = or disjoint i32 %shl.i.2, %and3.i.2
  %26 = load <4 x i32>, ptr addrspace(1) %qs, align 2
  %27 = extractelement <4 x i32> %26, i64 0
  %28 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 286331153, i32 0, i1 false)
  %29 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 %or.i, i32 0, i1 false)
  %30 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 %or5.i, i32 0, i1 false)
  %31 = extractelement <4 x i32> %26, i64 1
  %32 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 286331153, i32 %28, i1 false)
  %33 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 %or.i.1, i32 %29, i1 false)
  %34 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 %or5.i.1, i32 %30, i1 false)
  %35 = extractelement <4 x i32> %26, i64 2
  %36 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 286331153, i32 %32, i1 false)
  %37 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 %or.i.2, i32 %33, i1 false)
  %38 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 %or5.i.2, i32 %34, i1 false)
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %39 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %add.ptr31.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %40 = load i32, ptr addrspace(1) %add.ptr31.3, align 1, !tbaa !4
  %xor.i.3 = lshr i32 %39, 4
  %shr.i.3 = and i32 %xor.i.3, 252645135
  %xor1.i.3 = and i32 %40, -252645136
  %41 = or disjoint i32 %xor1.i.3, %shr.i.3
  %or.i.3 = xor i32 %41, -2004318072
  %and3.i.3 = and i32 %39, 252645135
  %and4.i.3 = shl i32 %40, 4
  %shl.i.3 = and i32 %and4.i.3, -252645136
  %or5.i.3 = or disjoint i32 %shl.i.3, %and3.i.3
  %42 = extractelement <4 x i32> %26, i64 3
  %43 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 286331153, i32 %36, i1 false)
  %44 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 %or.i.3, i32 %37, i1 false)
  %45 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 %or5.i.3, i32 %38, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %shl = shl i32 %44, 4
  %add = add i32 %shl, %45
  %46 = shl i32 %43, 7
  %sub = sub i32 %add, %46
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %47 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %48 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i = fpext contract half %47 to float
  %conv4.i = fpext contract half %48 to float
  %conv37 = sitofp i32 %sub to float
  %mul38 = fmul contract float %conv37, %conv.i
  %mul39 = fmul contract float %conv4.i, 8.000000e+00
  %sub40 = fsub contract float %mul38, %mul39
  %mul41 = fmul contract float %sub40, %conv.i.i
  %add42 = fadd contract float %acc.093, %mul41
  %add44 = add nuw nsw i32 %ib.092, 32
  %cmp = icmp slt i32 %add44, %nb
  br i1 %cmp, label %for.body, label %for.cond46.preheader, !llvm.loop !14

if.then:                                          ; preds = %for.cond46.preheader
  %49 = bitcast i32 %16 to float
  %add51.4 = fadd contract float %add51.3, %49
  %arrayidx58 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add51.4, ptr addrspace(1) %arrayidx58, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond46.preheader
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.amdgcn.udot8(i32, i32, i32, i1 immarg) #1

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi2ELi0EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp84 = icmp slt i32 %1, %nb
  br i1 %cmp84, label %for.body, label %for.cond41.preheader

for.cond41.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add37, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i = shl nuw nsw i32 %2, 2
  %shl.i = xor i32 %xor.i, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i, i32 %3)
  %5 = bitcast i32 %4 to float
  %add46 = fadd contract float %acc.0.lcssa, %5
  %xor.i.1 = shl nuw nsw i32 %2, 2
  %shl.i.1 = xor i32 %xor.i.1, 32
  %6 = bitcast float %add46 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add46.1 = fadd contract float %add46, %8
  %xor.i.2 = shl nuw nsw i32 %2, 2
  %shl.i.2 = xor i32 %xor.i.2, 16
  %9 = bitcast float %add46.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add46.2 = fadd contract float %add46.1, %11
  %xor.i.3 = shl nuw nsw i32 %2, 2
  %shl.i.3 = xor i32 %xor.i.3, 8
  %12 = bitcast float %add46.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add46.3 = fadd contract float %add46.2, %14
  %xor.i.4 = shl nuw nsw i32 %2, 2
  %shl.i.4 = xor i32 %xor.i.4, 4
  %15 = bitcast float %add46.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i.4, i32 %15)
  %cmp50 = icmp eq i32 %1, 0
  br i1 %cmp50, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.086 = phi float [ %add37, %for.body ], [ 0.000000e+00, %entry ]
  %ib.085 = phi i32 [ %add39, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.085 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %YP.coerce, i64 %idxprom
  %yh19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %yl24 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %17 = load i32, ptr addrspace(1) %yh19, align 4, !tbaa !4
  %18 = load i32, ptr addrspace(1) %yl24, align 4, !tbaa !4
  %arrayidx21.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %19 = load i32, ptr addrspace(1) %arrayidx21.1, align 4, !tbaa !4
  %arrayidx26.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %20 = load i32, ptr addrspace(1) %arrayidx26.1, align 4, !tbaa !4
  %arrayidx21.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %21 = load i32, ptr addrspace(1) %arrayidx21.2, align 4, !tbaa !4
  %arrayidx26.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %22 = load i32, ptr addrspace(1) %arrayidx26.2, align 4, !tbaa !4
  %23 = load <4 x i32>, ptr addrspace(1) %qs, align 2
  %24 = extractelement <4 x i32> %23, i64 0
  %25 = tail call i32 @llvm.amdgcn.udot8(i32 %24, i32 286331153, i32 0, i1 false)
  %26 = tail call i32 @llvm.amdgcn.udot8(i32 %24, i32 %17, i32 0, i1 false)
  %27 = tail call i32 @llvm.amdgcn.udot8(i32 %24, i32 %18, i32 0, i1 false)
  %28 = extractelement <4 x i32> %23, i64 1
  %29 = tail call i32 @llvm.amdgcn.udot8(i32 %28, i32 286331153, i32 %25, i1 false)
  %30 = tail call i32 @llvm.amdgcn.udot8(i32 %28, i32 %19, i32 %26, i1 false)
  %31 = tail call i32 @llvm.amdgcn.udot8(i32 %28, i32 %20, i32 %27, i1 false)
  %32 = extractelement <4 x i32> %23, i64 2
  %33 = tail call i32 @llvm.amdgcn.udot8(i32 %32, i32 286331153, i32 %29, i1 false)
  %34 = tail call i32 @llvm.amdgcn.udot8(i32 %32, i32 %21, i32 %30, i1 false)
  %35 = tail call i32 @llvm.amdgcn.udot8(i32 %32, i32 %22, i32 %31, i1 false)
  %arrayidx21.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %36 = load i32, ptr addrspace(1) %arrayidx21.3, align 4, !tbaa !4
  %arrayidx26.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %37 = load i32, ptr addrspace(1) %arrayidx26.3, align 4, !tbaa !4
  %38 = extractelement <4 x i32> %23, i64 3
  %39 = tail call i32 @llvm.amdgcn.udot8(i32 %38, i32 286331153, i32 %33, i1 false)
  %40 = tail call i32 @llvm.amdgcn.udot8(i32 %38, i32 %36, i32 %34, i1 false)
  %41 = tail call i32 @llvm.amdgcn.udot8(i32 %38, i32 %37, i32 %35, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %shl = shl i32 %40, 4
  %add = add i32 %shl, %41
  %42 = shl i32 %39, 7
  %sub = sub i32 %add, %42
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 4
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %43 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %44 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i = fpext contract half %43 to float
  %conv4.i = fpext contract half %44 to float
  %conv32 = sitofp i32 %sub to float
  %mul33 = fmul contract float %conv32, %conv.i
  %mul34 = fmul contract float %conv4.i, 8.000000e+00
  %sub35 = fsub contract float %mul33, %mul34
  %mul36 = fmul contract float %sub35, %conv.i.i
  %add37 = fadd contract float %acc.086, %mul36
  %add39 = add nuw nsw i32 %ib.085, 32
  %cmp = icmp slt i32 %add39, %nb
  br i1 %cmp, label %for.body, label %for.cond41.preheader, !llvm.loop !15

if.then:                                          ; preds = %for.cond41.preheader
  %45 = bitcast i32 %16 to float
  %add46.4 = fadd contract float %add46.3, %45
  %arrayidx53 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add46.4, ptr addrspace(1) %arrayidx53, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond41.preheader
  ret void
}

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi3ELi0EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp90 = icmp slt i32 %1, %nb
  br i1 %cmp90, label %for.body, label %for.cond45.preheader

for.cond45.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add41, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i84 = shl nuw nsw i32 %2, 2
  %shl.i85 = xor i32 %xor.i84, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i85, i32 %3)
  %5 = bitcast i32 %4 to float
  %add50 = fadd contract float %acc.0.lcssa, %5
  %xor.i84.1 = shl nuw nsw i32 %2, 2
  %shl.i85.1 = xor i32 %xor.i84.1, 32
  %6 = bitcast float %add50 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i85.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add50.1 = fadd contract float %add50, %8
  %xor.i84.2 = shl nuw nsw i32 %2, 2
  %shl.i85.2 = xor i32 %xor.i84.2, 16
  %9 = bitcast float %add50.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i85.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add50.2 = fadd contract float %add50.1, %11
  %xor.i84.3 = shl nuw nsw i32 %2, 2
  %shl.i85.3 = xor i32 %xor.i84.3, 8
  %12 = bitcast float %add50.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i85.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add50.3 = fadd contract float %add50.2, %14
  %xor.i84.4 = shl nuw nsw i32 %2, 2
  %shl.i85.4 = xor i32 %xor.i84.4, 4
  %15 = bitcast float %add50.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i85.4, i32 %15)
  %cmp54 = icmp eq i32 %1, 0
  br i1 %cmp54, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.092 = phi float [ %add41, %for.body ], [ 0.000000e+00, %entry ]
  %ib.091 = phi i32 [ %add43, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.091 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr28 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %add.ptr15.val = load i32, ptr addrspace(1) %qs, align 2
  %xor = xor i32 %add.ptr15.val, -2004318072
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = load i32, ptr addrspace(1) %add.ptr28, align 1, !tbaa !4
  %shr.i = lshr i32 %17, 4
  %and.i = and i32 %shr.i, 252645135
  %and1.i = and i32 %18, -252645136
  %or.i = or disjoint i32 %and.i, %and1.i
  %and2.i = and i32 %17, 252645135
  %and3.i = shl i32 %18, 4
  %shl.i = and i32 %and3.i, -252645136
  %or4.i = or disjoint i32 %shl.i, %and2.i
  %xor.i = xor i32 %or4.i, -2004318072
  %19 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor, i32 286331153, i32 0, i1 false)
  %20 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor, i32 %or.i, i32 0, i1 false)
  %21 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor, i32 %xor.i, i32 0, i1 false)
  %add.ptr15.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 6
  %add.ptr15.val.1 = load i32, ptr addrspace(1) %add.ptr15.1, align 2
  %xor.1 = xor i32 %add.ptr15.val.1, -2004318072
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %22 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %add.ptr31.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %23 = load i32, ptr addrspace(1) %add.ptr31.1, align 1, !tbaa !4
  %shr.i.1 = lshr i32 %22, 4
  %and.i.1 = and i32 %shr.i.1, 252645135
  %and1.i.1 = and i32 %23, -252645136
  %or.i.1 = or disjoint i32 %and.i.1, %and1.i.1
  %and2.i.1 = and i32 %22, 252645135
  %and3.i.1 = shl i32 %23, 4
  %shl.i.1 = and i32 %and3.i.1, -252645136
  %or4.i.1 = or disjoint i32 %shl.i.1, %and2.i.1
  %xor.i.1 = xor i32 %or4.i.1, -2004318072
  %24 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.1, i32 286331153, i32 %19, i1 false)
  %25 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.1, i32 %or.i.1, i32 %20, i1 false)
  %26 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.1, i32 %xor.i.1, i32 %21, i1 false)
  %add.ptr15.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 10
  %add.ptr15.val.2 = load i32, ptr addrspace(1) %add.ptr15.2, align 2
  %xor.2 = xor i32 %add.ptr15.val.2, -2004318072
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %27 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %add.ptr31.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %28 = load i32, ptr addrspace(1) %add.ptr31.2, align 1, !tbaa !4
  %shr.i.2 = lshr i32 %27, 4
  %and.i.2 = and i32 %shr.i.2, 252645135
  %and1.i.2 = and i32 %28, -252645136
  %or.i.2 = or disjoint i32 %and.i.2, %and1.i.2
  %and2.i.2 = and i32 %27, 252645135
  %and3.i.2 = shl i32 %28, 4
  %shl.i.2 = and i32 %and3.i.2, -252645136
  %or4.i.2 = or disjoint i32 %shl.i.2, %and2.i.2
  %xor.i.2 = xor i32 %or4.i.2, -2004318072
  %29 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.2, i32 286331153, i32 %24, i1 false)
  %30 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.2, i32 %or.i.2, i32 %25, i1 false)
  %31 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.2, i32 %xor.i.2, i32 %26, i1 false)
  %add.ptr15.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 14
  %add.ptr15.val.3 = load i32, ptr addrspace(1) %add.ptr15.3, align 2
  %xor.3 = xor i32 %add.ptr15.val.3, -2004318072
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %32 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %add.ptr31.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %33 = load i32, ptr addrspace(1) %add.ptr31.3, align 1, !tbaa !4
  %shr.i.3 = lshr i32 %32, 4
  %and.i.3 = and i32 %shr.i.3, 252645135
  %and1.i.3 = and i32 %33, -252645136
  %or.i.3 = or disjoint i32 %and.i.3, %and1.i.3
  %and2.i.3 = and i32 %32, 252645135
  %and3.i.3 = shl i32 %33, 4
  %shl.i.3 = and i32 %and3.i.3, -252645136
  %or4.i.3 = or disjoint i32 %shl.i.3, %and2.i.3
  %xor.i.3 = xor i32 %or4.i.3, -2004318072
  %34 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.3, i32 286331153, i32 %29, i1 false)
  %35 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.3, i32 %or.i.3, i32 %30, i1 false)
  %36 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.3, i32 %xor.i.3, i32 %31, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %mul32 = shl nsw i32 %35, 4
  %mul33 = shl nsw i32 %34, 3
  %add = add i32 %36, %mul33
  %add34 = add i32 %add, %mul32
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %37 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %conv.i = fpext contract half %37 to float
  %mul38 = fmul contract float %conv.i.i, %conv.i
  %conv39 = sitofp i32 %add34 to float
  %mul40 = fmul contract float %mul38, %conv39
  %add41 = fadd contract float %acc.092, %mul40
  %add43 = add nuw nsw i32 %ib.091, 32
  %cmp = icmp slt i32 %add43, %nb
  br i1 %cmp, label %for.body, label %for.cond45.preheader, !llvm.loop !16

if.then:                                          ; preds = %for.cond45.preheader
  %38 = bitcast i32 %16 to float
  %add50.4 = fadd contract float %add50.3, %38
  %arrayidx57 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add50.4, ptr addrspace(1) %arrayidx57, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond45.preheader
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.amdgcn.sdot8(i32, i32, i32, i1 immarg) #1

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi4ELi0EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp85 = icmp slt i32 %1, %nb
  br i1 %cmp85, label %for.body, label %for.cond43.preheader

for.cond43.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add39, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i80 = shl nuw nsw i32 %2, 2
  %shl.i81 = xor i32 %xor.i80, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i81, i32 %3)
  %5 = bitcast i32 %4 to float
  %add48 = fadd contract float %acc.0.lcssa, %5
  %xor.i80.1 = shl nuw nsw i32 %2, 2
  %shl.i81.1 = xor i32 %xor.i80.1, 32
  %6 = bitcast float %add48 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i81.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add48.1 = fadd contract float %add48, %8
  %xor.i80.2 = shl nuw nsw i32 %2, 2
  %shl.i81.2 = xor i32 %xor.i80.2, 16
  %9 = bitcast float %add48.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i81.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add48.2 = fadd contract float %add48.1, %11
  %xor.i80.3 = shl nuw nsw i32 %2, 2
  %shl.i81.3 = xor i32 %xor.i80.3, 8
  %12 = bitcast float %add48.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i81.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add48.3 = fadd contract float %add48.2, %14
  %xor.i80.4 = shl nuw nsw i32 %2, 2
  %shl.i81.4 = xor i32 %xor.i80.4, 4
  %15 = bitcast float %add48.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i81.4, i32 %15)
  %cmp52 = icmp eq i32 %1, 0
  br i1 %cmp52, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.087 = phi float [ %add39, %for.body ], [ 0.000000e+00, %entry ]
  %ib.086 = phi i32 [ %add41, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.086 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr28 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %add.ptr15.val = load i32, ptr addrspace(1) %qs, align 2
  %xor = xor i32 %add.ptr15.val, -2004318072
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = load i32, ptr addrspace(1) %add.ptr28, align 1, !tbaa !4
  %and.i.i = and i32 %17, 2139062143
  %add.i.i = add nuw i32 %and.i.i, 134744072
  %and1.i.i = and i32 %17, -2139062144
  %xor.i.i = xor i32 %add.i.i, %and1.i.i
  %and.i8.i = and i32 %18, 2139062143
  %add.i9.i = add nuw i32 %and.i8.i, 134744072
  %and1.i10.i = and i32 %18, -2139062144
  %shr.i = lshr i32 %xor.i.i, 4
  %and.i = and i32 %shr.i, 252645135
  %add.i9.masked.i = and i32 %add.i9.i, -252645136
  %and2.i = xor i32 %add.i9.masked.i, %and1.i10.i
  %or.i = or disjoint i32 %and.i, %and2.i
  %and3.i = and i32 %add.i.i, 252645135
  %and4.i = shl i32 %add.i9.i, 4
  %shl.i = and i32 %and4.i, -252645136
  %or5.i = or disjoint i32 %shl.i, %and3.i
  %xor.i = xor i32 %or5.i, -2004318072
  %19 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor, i32 %or.i, i32 0, i1 false)
  %20 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor, i32 %xor.i, i32 0, i1 false)
  %add.ptr15.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 6
  %add.ptr15.val.1 = load i32, ptr addrspace(1) %add.ptr15.1, align 2
  %xor.1 = xor i32 %add.ptr15.val.1, -2004318072
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %21 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %add.ptr31.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %22 = load i32, ptr addrspace(1) %add.ptr31.1, align 1, !tbaa !4
  %and.i.i.1 = and i32 %21, 2139062143
  %add.i.i.1 = add nuw i32 %and.i.i.1, 134744072
  %and1.i.i.1 = and i32 %21, -2139062144
  %xor.i.i.1 = xor i32 %add.i.i.1, %and1.i.i.1
  %and.i8.i.1 = and i32 %22, 2139062143
  %add.i9.i.1 = add nuw i32 %and.i8.i.1, 134744072
  %and1.i10.i.1 = and i32 %22, -2139062144
  %shr.i.1 = lshr i32 %xor.i.i.1, 4
  %and.i.1 = and i32 %shr.i.1, 252645135
  %add.i9.masked.i.1 = and i32 %add.i9.i.1, -252645136
  %and2.i.1 = xor i32 %add.i9.masked.i.1, %and1.i10.i.1
  %or.i.1 = or disjoint i32 %and.i.1, %and2.i.1
  %and3.i.1 = and i32 %add.i.i.1, 252645135
  %and4.i.1 = shl i32 %add.i9.i.1, 4
  %shl.i.1 = and i32 %and4.i.1, -252645136
  %or5.i.1 = or disjoint i32 %shl.i.1, %and3.i.1
  %xor.i.1 = xor i32 %or5.i.1, -2004318072
  %23 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.1, i32 %or.i.1, i32 %19, i1 false)
  %24 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.1, i32 %xor.i.1, i32 %20, i1 false)
  %add.ptr15.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 10
  %add.ptr15.val.2 = load i32, ptr addrspace(1) %add.ptr15.2, align 2
  %xor.2 = xor i32 %add.ptr15.val.2, -2004318072
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %25 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %add.ptr31.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %26 = load i32, ptr addrspace(1) %add.ptr31.2, align 1, !tbaa !4
  %and.i.i.2 = and i32 %25, 2139062143
  %add.i.i.2 = add nuw i32 %and.i.i.2, 134744072
  %and1.i.i.2 = and i32 %25, -2139062144
  %xor.i.i.2 = xor i32 %add.i.i.2, %and1.i.i.2
  %and.i8.i.2 = and i32 %26, 2139062143
  %add.i9.i.2 = add nuw i32 %and.i8.i.2, 134744072
  %and1.i10.i.2 = and i32 %26, -2139062144
  %shr.i.2 = lshr i32 %xor.i.i.2, 4
  %and.i.2 = and i32 %shr.i.2, 252645135
  %add.i9.masked.i.2 = and i32 %add.i9.i.2, -252645136
  %and2.i.2 = xor i32 %add.i9.masked.i.2, %and1.i10.i.2
  %or.i.2 = or disjoint i32 %and.i.2, %and2.i.2
  %and3.i.2 = and i32 %add.i.i.2, 252645135
  %and4.i.2 = shl i32 %add.i9.i.2, 4
  %shl.i.2 = and i32 %and4.i.2, -252645136
  %or5.i.2 = or disjoint i32 %shl.i.2, %and3.i.2
  %xor.i.2 = xor i32 %or5.i.2, -2004318072
  %27 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.2, i32 %or.i.2, i32 %23, i1 false)
  %28 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.2, i32 %xor.i.2, i32 %24, i1 false)
  %add.ptr15.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 14
  %add.ptr15.val.3 = load i32, ptr addrspace(1) %add.ptr15.3, align 2
  %xor.3 = xor i32 %add.ptr15.val.3, -2004318072
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %29 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %add.ptr31.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %30 = load i32, ptr addrspace(1) %add.ptr31.3, align 1, !tbaa !4
  %and.i.i.3 = and i32 %29, 2139062143
  %add.i.i.3 = add nuw i32 %and.i.i.3, 134744072
  %and1.i.i.3 = and i32 %29, -2139062144
  %xor.i.i.3 = xor i32 %add.i.i.3, %and1.i.i.3
  %and.i8.i.3 = and i32 %30, 2139062143
  %add.i9.i.3 = add nuw i32 %and.i8.i.3, 134744072
  %and1.i10.i.3 = and i32 %30, -2139062144
  %shr.i.3 = lshr i32 %xor.i.i.3, 4
  %and.i.3 = and i32 %shr.i.3, 252645135
  %add.i9.masked.i.3 = and i32 %add.i9.i.3, -252645136
  %and2.i.3 = xor i32 %add.i9.masked.i.3, %and1.i10.i.3
  %or.i.3 = or disjoint i32 %and.i.3, %and2.i.3
  %and3.i.3 = and i32 %add.i.i.3, 252645135
  %and4.i.3 = shl i32 %add.i9.i.3, 4
  %shl.i.3 = and i32 %and4.i.3, -252645136
  %or5.i.3 = or disjoint i32 %shl.i.3, %and3.i.3
  %xor.i.3 = xor i32 %or5.i.3, -2004318072
  %31 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.3, i32 %or.i.3, i32 %27, i1 false)
  %32 = tail call i32 @llvm.amdgcn.sdot8(i32 %xor.3, i32 %xor.i.3, i32 %28, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %33 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %conv.i = fpext contract half %33 to float
  %mul35 = fmul contract float %conv.i.i, %conv.i
  %mul36 = shl nsw i32 %31, 4
  %add = add nsw i32 %mul36, %32
  %conv37 = sitofp i32 %add to float
  %mul38 = fmul contract float %mul35, %conv37
  %add39 = fadd contract float %acc.087, %mul38
  %add41 = add nuw nsw i32 %ib.086, 32
  %cmp = icmp slt i32 %add41, %nb
  br i1 %cmp, label %for.body, label %for.cond43.preheader, !llvm.loop !17

if.then:                                          ; preds = %for.cond43.preheader
  %34 = bitcast i32 %16 to float
  %add48.4 = fadd contract float %add48.3, %34
  %arrayidx55 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add48.4, ptr addrspace(1) %arrayidx55, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond43.preheader
  ret void
}

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi0ELi1EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp85 = icmp slt i32 %1, %nb
  br i1 %cmp85, label %for.body, label %for.cond44.preheader

for.cond44.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i = shl nuw nsw i32 %2, 2
  %shl.i82 = xor i32 %xor.i, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i82, i32 %3)
  %5 = bitcast i32 %4 to float
  %add49 = fadd contract float %acc.0.lcssa, %5
  %xor.i.1 = shl nuw nsw i32 %2, 2
  %shl.i82.1 = xor i32 %xor.i.1, 32
  %6 = bitcast float %add49 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i82.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add49.1 = fadd contract float %add49, %8
  %xor.i.2 = shl nuw nsw i32 %2, 2
  %shl.i82.2 = xor i32 %xor.i.2, 16
  %9 = bitcast float %add49.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i82.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add49.2 = fadd contract float %add49.1, %11
  %xor.i.3 = shl nuw nsw i32 %2, 2
  %shl.i82.3 = xor i32 %xor.i.3, 8
  %12 = bitcast float %add49.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i82.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add49.3 = fadd contract float %add49.2, %14
  %xor.i.4 = shl nuw nsw i32 %2, 2
  %shl.i82.4 = xor i32 %xor.i.4, 4
  %15 = bitcast float %add49.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i82.4, i32 %15)
  %cmp54 = icmp eq i32 %1, 0
  br i1 %cmp54, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.087 = phi float [ %add, %for.body ], [ 0.000000e+00, %entry ]
  %ib.086 = phi i32 [ %add42, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.086 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr29 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %add.ptr15.val = load i32, ptr addrspace(1) %qs, align 2
  %and = and i32 %add.ptr15.val, 252645135
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = tail call i32 @llvm.amdgcn.sdot4(i32 %and, i32 %17, i32 0, i1 false)
  %shr = lshr i32 %add.ptr15.val, 4
  %and24 = and i32 %shr, 252645135
  %19 = load i32, ptr addrspace(1) %add.ptr29, align 1, !tbaa !4
  %20 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24, i32 %19, i32 %18, i1 false)
  %add.ptr15.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 6
  %add.ptr15.val.1 = load i32, ptr addrspace(1) %add.ptr15.1, align 2
  %and.1 = and i32 %add.ptr15.val.1, 252645135
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %21 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %22 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.1, i32 %21, i32 %20, i1 false)
  %shr.1 = lshr i32 %add.ptr15.val.1, 4
  %and24.1 = and i32 %shr.1, 252645135
  %add.ptr32.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %23 = load i32, ptr addrspace(1) %add.ptr32.1, align 1, !tbaa !4
  %24 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.1, i32 %23, i32 %22, i1 false)
  %add.ptr15.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 10
  %add.ptr15.val.2 = load i32, ptr addrspace(1) %add.ptr15.2, align 2
  %and.2 = and i32 %add.ptr15.val.2, 252645135
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %25 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %26 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.2, i32 %25, i32 %24, i1 false)
  %shr.2 = lshr i32 %add.ptr15.val.2, 4
  %and24.2 = and i32 %shr.2, 252645135
  %add.ptr32.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %27 = load i32, ptr addrspace(1) %add.ptr32.2, align 1, !tbaa !4
  %28 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.2, i32 %27, i32 %26, i1 false)
  %add.ptr15.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 14
  %add.ptr15.val.3 = load i32, ptr addrspace(1) %add.ptr15.3, align 2
  %and.3 = and i32 %add.ptr15.val.3, 252645135
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %29 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %30 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.3, i32 %29, i32 %28, i1 false)
  %shr.3 = lshr i32 %add.ptr15.val.3, 4
  %and24.3 = and i32 %shr.3, 252645135
  %add.ptr32.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %31 = load i32, ptr addrspace(1) %add.ptr32.3, align 1, !tbaa !4
  %32 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.3, i32 %31, i32 %30, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %33 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %34 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i = fpext contract half %33 to float
  %conv4.i = fpext contract half %34 to float
  %conv37 = sitofp i32 %32 to float
  %mul38 = fmul contract float %conv37, %conv.i
  %mul39 = fmul contract float %conv4.i, 8.000000e+00
  %sub = fsub contract float %mul38, %mul39
  %mul40 = fmul contract float %sub, %conv.i.i
  %add = fadd contract float %acc.087, %mul40
  %add42 = add nuw nsw i32 %ib.086, 32
  %cmp = icmp slt i32 %add42, %nb
  br i1 %cmp, label %for.body, label %for.cond44.preheader, !llvm.loop !18

if.then:                                          ; preds = %for.cond44.preheader
  %35 = bitcast i32 %16 to float
  %add49.4 = fadd contract float %add49.3, %35
  %arrayidx57 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add49.4, ptr addrspace(1) %arrayidx57, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond44.preheader
  ret void
}

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi1ELi1EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp93 = icmp slt i32 %1, %nb
  br i1 %cmp93, label %for.body, label %for.cond46.preheader

for.cond46.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add42, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i87 = shl nuw nsw i32 %2, 2
  %shl.i88 = xor i32 %xor.i87, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i88, i32 %3)
  %5 = bitcast i32 %4 to float
  %add51 = fadd contract float %acc.0.lcssa, %5
  %xor.i87.1 = shl nuw nsw i32 %2, 2
  %shl.i88.1 = xor i32 %xor.i87.1, 32
  %6 = bitcast float %add51 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i88.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add51.1 = fadd contract float %add51, %8
  %xor.i87.2 = shl nuw nsw i32 %2, 2
  %shl.i88.2 = xor i32 %xor.i87.2, 16
  %9 = bitcast float %add51.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i88.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add51.2 = fadd contract float %add51.1, %11
  %xor.i87.3 = shl nuw nsw i32 %2, 2
  %shl.i88.3 = xor i32 %xor.i87.3, 8
  %12 = bitcast float %add51.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i88.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add51.3 = fadd contract float %add51.2, %14
  %xor.i87.4 = shl nuw nsw i32 %2, 2
  %shl.i88.4 = xor i32 %xor.i87.4, 4
  %15 = bitcast float %add51.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i88.4, i32 %15)
  %cmp55 = icmp eq i32 %1, 0
  br i1 %cmp55, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.095 = phi float [ %add42, %for.body ], [ 0.000000e+00, %entry ]
  %ib.094 = phi i32 [ %add44, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.094 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !8
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr28 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = load i32, ptr addrspace(1) %add.ptr28, align 1, !tbaa !4
  %xor.i = lshr i32 %17, 4
  %shr.i = and i32 %xor.i, 252645135
  %xor1.i = and i32 %18, -252645136
  %19 = or disjoint i32 %xor1.i, %shr.i
  %or.i85 = xor i32 %19, -2004318072
  %and3.i = and i32 %17, 252645135
  %and4.i = shl i32 %18, 4
  %shl.i86 = and i32 %and4.i, -252645136
  %or5.i = or disjoint i32 %shl.i86, %and3.i
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %20 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %add.ptr31.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %21 = load i32, ptr addrspace(1) %add.ptr31.1, align 1, !tbaa !4
  %xor.i.1 = lshr i32 %20, 4
  %shr.i.1 = and i32 %xor.i.1, 252645135
  %xor1.i.1 = and i32 %21, -252645136
  %22 = or disjoint i32 %xor1.i.1, %shr.i.1
  %or.i85.1 = xor i32 %22, -2004318072
  %and3.i.1 = and i32 %20, 252645135
  %and4.i.1 = shl i32 %21, 4
  %shl.i86.1 = and i32 %and4.i.1, -252645136
  %or5.i.1 = or disjoint i32 %shl.i86.1, %and3.i.1
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %23 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %add.ptr31.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %24 = load i32, ptr addrspace(1) %add.ptr31.2, align 1, !tbaa !4
  %xor.i.2 = lshr i32 %23, 4
  %shr.i.2 = and i32 %xor.i.2, 252645135
  %xor1.i.2 = and i32 %24, -252645136
  %25 = or disjoint i32 %xor1.i.2, %shr.i.2
  %or.i85.2 = xor i32 %25, -2004318072
  %and3.i.2 = and i32 %23, 252645135
  %and4.i.2 = shl i32 %24, 4
  %shl.i86.2 = and i32 %and4.i.2, -252645136
  %or5.i.2 = or disjoint i32 %shl.i86.2, %and3.i.2
  %26 = load <4 x i32>, ptr addrspace(1) %qs, align 2
  %27 = extractelement <4 x i32> %26, i64 0
  %28 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 286331153, i32 0, i1 false)
  %29 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 %or.i85, i32 0, i1 false)
  %30 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 %or5.i, i32 0, i1 false)
  %31 = extractelement <4 x i32> %26, i64 1
  %32 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 286331153, i32 %28, i1 false)
  %33 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 %or.i85.1, i32 %29, i1 false)
  %34 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 %or5.i.1, i32 %30, i1 false)
  %35 = extractelement <4 x i32> %26, i64 2
  %36 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 286331153, i32 %32, i1 false)
  %37 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 %or.i85.2, i32 %33, i1 false)
  %38 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 %or5.i.2, i32 %34, i1 false)
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %39 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %add.ptr31.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %40 = load i32, ptr addrspace(1) %add.ptr31.3, align 1, !tbaa !4
  %xor.i.3 = lshr i32 %39, 4
  %shr.i.3 = and i32 %xor.i.3, 252645135
  %xor1.i.3 = and i32 %40, -252645136
  %41 = or disjoint i32 %xor1.i.3, %shr.i.3
  %or.i85.3 = xor i32 %41, -2004318072
  %and3.i.3 = and i32 %39, 252645135
  %and4.i.3 = shl i32 %40, 4
  %shl.i86.3 = and i32 %and4.i.3, -252645136
  %or5.i.3 = or disjoint i32 %shl.i86.3, %and3.i.3
  %42 = extractelement <4 x i32> %26, i64 3
  %43 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 286331153, i32 %36, i1 false)
  %44 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 %or.i85.3, i32 %37, i1 false)
  %45 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 %or5.i.3, i32 %38, i1 false)
  %conv.i.i = fpext contract half %arrayidx.val to float
  %shl = shl i32 %44, 4
  %add = add i32 %shl, %45
  %46 = shl i32 %43, 7
  %sub = sub i32 %add, %46
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %47 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %48 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i = fpext contract half %47 to float
  %conv4.i = fpext contract half %48 to float
  %conv37 = sitofp i32 %sub to float
  %mul38 = fmul contract float %conv37, %conv.i
  %mul39 = fmul contract float %conv4.i, 8.000000e+00
  %sub40 = fsub contract float %mul38, %mul39
  %mul41 = fmul contract float %sub40, %conv.i.i
  %add42 = fadd contract float %acc.095, %mul41
  %add44 = add nuw nsw i32 %ib.094, 32
  %cmp = icmp slt i32 %add44, %nb
  br i1 %cmp, label %for.body, label %for.cond46.preheader, !llvm.loop !19

if.then:                                          ; preds = %for.cond46.preheader
  %49 = bitcast i32 %16 to float
  %add51.4 = fadd contract float %add51.3, %49
  %arrayidx58 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add51.4, ptr addrspace(1) %arrayidx58, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond46.preheader
  ret void
}

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi0ELi2EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp86 = icmp slt i32 %1, %nb
  br i1 %cmp86, label %for.body, label %for.cond44.preheader

for.cond44.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i = shl nuw nsw i32 %2, 2
  %shl.i83 = xor i32 %xor.i, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i83, i32 %3)
  %5 = bitcast i32 %4 to float
  %add49 = fadd contract float %acc.0.lcssa, %5
  %xor.i.1 = shl nuw nsw i32 %2, 2
  %shl.i83.1 = xor i32 %xor.i.1, 32
  %6 = bitcast float %add49 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i83.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add49.1 = fadd contract float %add49, %8
  %xor.i.2 = shl nuw nsw i32 %2, 2
  %shl.i83.2 = xor i32 %xor.i.2, 16
  %9 = bitcast float %add49.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i83.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add49.2 = fadd contract float %add49.1, %11
  %xor.i.3 = shl nuw nsw i32 %2, 2
  %shl.i83.3 = xor i32 %xor.i.3, 8
  %12 = bitcast float %add49.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i83.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add49.3 = fadd contract float %add49.2, %14
  %xor.i.4 = shl nuw nsw i32 %2, 2
  %shl.i83.4 = xor i32 %xor.i.4, 4
  %15 = bitcast float %add49.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i83.4, i32 %15)
  %cmp54 = icmp eq i32 %1, 0
  br i1 %cmp54, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.088 = phi float [ %add, %for.body ], [ 0.000000e+00, %entry ]
  %ib.087 = phi i32 [ %add42, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.087 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !20, !nontemporal !22
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr29 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %add.ptr15.val = load i32, ptr addrspace(1) %qs, align 2
  %and = and i32 %add.ptr15.val, 252645135
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = tail call i32 @llvm.amdgcn.sdot4(i32 %and, i32 %17, i32 0, i1 false)
  %shr = lshr i32 %add.ptr15.val, 4
  %and24 = and i32 %shr, 252645135
  %19 = load i32, ptr addrspace(1) %add.ptr29, align 1, !tbaa !4
  %20 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24, i32 %19, i32 %18, i1 false)
  %add.ptr15.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 6
  %add.ptr15.val.1 = load i32, ptr addrspace(1) %add.ptr15.1, align 2
  %and.1 = and i32 %add.ptr15.val.1, 252645135
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %21 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %22 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.1, i32 %21, i32 %20, i1 false)
  %shr.1 = lshr i32 %add.ptr15.val.1, 4
  %and24.1 = and i32 %shr.1, 252645135
  %add.ptr32.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %23 = load i32, ptr addrspace(1) %add.ptr32.1, align 1, !tbaa !4
  %24 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.1, i32 %23, i32 %22, i1 false)
  %add.ptr15.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 10
  %add.ptr15.val.2 = load i32, ptr addrspace(1) %add.ptr15.2, align 2
  %and.2 = and i32 %add.ptr15.val.2, 252645135
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %25 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %26 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.2, i32 %25, i32 %24, i1 false)
  %shr.2 = lshr i32 %add.ptr15.val.2, 4
  %and24.2 = and i32 %shr.2, 252645135
  %add.ptr32.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %27 = load i32, ptr addrspace(1) %add.ptr32.2, align 1, !tbaa !4
  %28 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.2, i32 %27, i32 %26, i1 false)
  %add.ptr15.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 14
  %add.ptr15.val.3 = load i32, ptr addrspace(1) %add.ptr15.3, align 2
  %and.3 = and i32 %add.ptr15.val.3, 252645135
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %29 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %30 = tail call i32 @llvm.amdgcn.sdot4(i32 %and.3, i32 %29, i32 %28, i1 false)
  %shr.3 = lshr i32 %add.ptr15.val.3, 4
  %and24.3 = and i32 %shr.3, 252645135
  %add.ptr32.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %31 = load i32, ptr addrspace(1) %add.ptr32.3, align 1, !tbaa !4
  %32 = tail call i32 @llvm.amdgcn.sdot4(i32 %and24.3, i32 %31, i32 %30, i1 false)
  %conv.i = fpext contract half %arrayidx.val to float
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %33 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %34 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i81 = fpext contract half %33 to float
  %conv4.i = fpext contract half %34 to float
  %conv37 = sitofp i32 %32 to float
  %mul38 = fmul contract float %conv37, %conv.i81
  %mul39 = fmul contract float %conv4.i, 8.000000e+00
  %sub = fsub contract float %mul38, %mul39
  %mul40 = fmul contract float %sub, %conv.i
  %add = fadd contract float %acc.088, %mul40
  %add42 = add nuw nsw i32 %ib.087, 32
  %cmp = icmp slt i32 %add42, %nb
  br i1 %cmp, label %for.body, label %for.cond44.preheader, !llvm.loop !23

if.then:                                          ; preds = %for.cond44.preheader
  %35 = bitcast i32 %16 to float
  %add49.4 = fadd contract float %add49.3, %35
  %arrayidx57 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add49.4, ptr addrspace(1) %arrayidx57, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond44.preheader
  ret void
}

; Function Attrs: convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z7row_dotILi1ELi2EEvPK3bq4PK3bq8PK4bq8pPfi(ptr addrspace(1) noalias noundef readonly captures(none) %W.coerce, ptr addrspace(1) noalias noundef readonly captures(none) %Y.coerce, ptr addrspace(1) noalias noundef readnone captures(none) %YP.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce, i32 noundef %nb) local_unnamed_addr #0 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %conv = zext i32 %0 to i64
  %conv5 = sext i32 %nb to i64
  %mul = mul nsw i64 %conv5, %conv
  %add.ptr = getelementptr inbounds [18 x i8], ptr addrspace(1) %W.coerce, i64 %mul
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %cmp94 = icmp slt i32 %1, %nb
  br i1 %cmp94, label %for.body, label %for.cond46.preheader

for.cond46.preheader:                             ; preds = %for.body, %entry
  %acc.0.lcssa = phi float [ 0.000000e+00, %entry ], [ %add42, %for.body ]
  %2 = tail call range(i32 0, 33) i32 @llvm.amdgcn.mbcnt.lo(i32 -1, i32 0)
  %xor.i88 = shl nuw nsw i32 %2, 2
  %shl.i89 = xor i32 %xor.i88, 64
  %3 = bitcast float %acc.0.lcssa to i32
  %4 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i89, i32 %3)
  %5 = bitcast i32 %4 to float
  %add51 = fadd contract float %acc.0.lcssa, %5
  %xor.i88.1 = shl nuw nsw i32 %2, 2
  %shl.i89.1 = xor i32 %xor.i88.1, 32
  %6 = bitcast float %add51 to i32
  %7 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i89.1, i32 %6)
  %8 = bitcast i32 %7 to float
  %add51.1 = fadd contract float %add51, %8
  %xor.i88.2 = shl nuw nsw i32 %2, 2
  %shl.i89.2 = xor i32 %xor.i88.2, 16
  %9 = bitcast float %add51.1 to i32
  %10 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i89.2, i32 %9)
  %11 = bitcast i32 %10 to float
  %add51.2 = fadd contract float %add51.1, %11
  %xor.i88.3 = shl nuw nsw i32 %2, 2
  %shl.i89.3 = xor i32 %xor.i88.3, 8
  %12 = bitcast float %add51.2 to i32
  %13 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i89.3, i32 %12)
  %14 = bitcast i32 %13 to float
  %add51.3 = fadd contract float %add51.2, %14
  %xor.i88.4 = shl nuw nsw i32 %2, 2
  %shl.i89.4 = xor i32 %xor.i88.4, 4
  %15 = bitcast float %add51.3 to i32
  %16 = tail call i32 @llvm.amdgcn.ds.bpermute(i32 %shl.i89.4, i32 %15)
  %cmp55 = icmp eq i32 %1, 0
  br i1 %cmp55, label %if.then, label %if.end

for.body:                                         ; preds = %entry, %for.body
  %acc.096 = phi float [ %add42, %for.body ], [ 0.000000e+00, %entry ]
  %ib.095 = phi i32 [ %add44, %for.body ], [ %1, %entry ]
  %idxprom = zext nneg i32 %ib.095 to i64
  %arrayidx = getelementptr inbounds nuw [18 x i8], ptr addrspace(1) %add.ptr, i64 %idxprom
  %arrayidx.val = load half, ptr addrspace(1) %arrayidx, align 2, !tbaa !20, !nontemporal !22
  %qs = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx, i64 2
  %arrayidx18 = getelementptr inbounds nuw [36 x i8], ptr addrspace(1) %Y.coerce, i64 %idxprom
  %qs19 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 4
  %add.ptr28 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 20
  %17 = load i32, ptr addrspace(1) %qs19, align 1, !tbaa !4
  %18 = load i32, ptr addrspace(1) %add.ptr28, align 1, !tbaa !4
  %xor.i = lshr i32 %17, 4
  %shr.i = and i32 %xor.i, 252645135
  %xor1.i = and i32 %18, -252645136
  %19 = or disjoint i32 %xor1.i, %shr.i
  %or.i86 = xor i32 %19, -2004318072
  %and3.i = and i32 %17, 252645135
  %and4.i = shl i32 %18, 4
  %shl.i87 = and i32 %and4.i, -252645136
  %or5.i = or disjoint i32 %shl.i87, %and3.i
  %add.ptr23.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 8
  %20 = load i32, ptr addrspace(1) %add.ptr23.1, align 1, !tbaa !4
  %add.ptr31.1 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 24
  %21 = load i32, ptr addrspace(1) %add.ptr31.1, align 1, !tbaa !4
  %xor.i.1 = lshr i32 %20, 4
  %shr.i.1 = and i32 %xor.i.1, 252645135
  %xor1.i.1 = and i32 %21, -252645136
  %22 = or disjoint i32 %xor1.i.1, %shr.i.1
  %or.i86.1 = xor i32 %22, -2004318072
  %and3.i.1 = and i32 %20, 252645135
  %and4.i.1 = shl i32 %21, 4
  %shl.i87.1 = and i32 %and4.i.1, -252645136
  %or5.i.1 = or disjoint i32 %shl.i87.1, %and3.i.1
  %add.ptr23.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 12
  %23 = load i32, ptr addrspace(1) %add.ptr23.2, align 1, !tbaa !4
  %add.ptr31.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 28
  %24 = load i32, ptr addrspace(1) %add.ptr31.2, align 1, !tbaa !4
  %xor.i.2 = lshr i32 %23, 4
  %shr.i.2 = and i32 %xor.i.2, 252645135
  %xor1.i.2 = and i32 %24, -252645136
  %25 = or disjoint i32 %xor1.i.2, %shr.i.2
  %or.i86.2 = xor i32 %25, -2004318072
  %and3.i.2 = and i32 %23, 252645135
  %and4.i.2 = shl i32 %24, 4
  %shl.i87.2 = and i32 %and4.i.2, -252645136
  %or5.i.2 = or disjoint i32 %shl.i87.2, %and3.i.2
  %26 = load <4 x i32>, ptr addrspace(1) %qs, align 2
  %27 = extractelement <4 x i32> %26, i64 0
  %28 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 286331153, i32 0, i1 false)
  %29 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 %or.i86, i32 0, i1 false)
  %30 = tail call i32 @llvm.amdgcn.udot8(i32 %27, i32 %or5.i, i32 0, i1 false)
  %31 = extractelement <4 x i32> %26, i64 1
  %32 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 286331153, i32 %28, i1 false)
  %33 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 %or.i86.1, i32 %29, i1 false)
  %34 = tail call i32 @llvm.amdgcn.udot8(i32 %31, i32 %or5.i.1, i32 %30, i1 false)
  %35 = extractelement <4 x i32> %26, i64 2
  %36 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 286331153, i32 %32, i1 false)
  %37 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 %or.i86.2, i32 %33, i1 false)
  %38 = tail call i32 @llvm.amdgcn.udot8(i32 %35, i32 %or5.i.2, i32 %34, i1 false)
  %add.ptr23.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 16
  %39 = load i32, ptr addrspace(1) %add.ptr23.3, align 1, !tbaa !4
  %add.ptr31.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %arrayidx18, i64 32
  %40 = load i32, ptr addrspace(1) %add.ptr31.3, align 1, !tbaa !4
  %xor.i.3 = lshr i32 %39, 4
  %shr.i.3 = and i32 %xor.i.3, 252645135
  %xor1.i.3 = and i32 %40, -252645136
  %41 = or disjoint i32 %xor1.i.3, %shr.i.3
  %or.i86.3 = xor i32 %41, -2004318072
  %and3.i.3 = and i32 %39, 252645135
  %and4.i.3 = shl i32 %40, 4
  %shl.i87.3 = and i32 %and4.i.3, -252645136
  %or5.i.3 = or disjoint i32 %shl.i87.3, %and3.i.3
  %42 = extractelement <4 x i32> %26, i64 3
  %43 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 286331153, i32 %36, i1 false)
  %44 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 %or.i86.3, i32 %37, i1 false)
  %45 = tail call i32 @llvm.amdgcn.udot8(i32 %42, i32 %or5.i.3, i32 %38, i1 false)
  %conv.i = fpext contract half %arrayidx.val to float
  %shl = shl i32 %44, 4
  %add = add i32 %shl, %45
  %46 = shl i32 %43, 7
  %sub = sub i32 %add, %46
  %agg.tmp.sroa.0.0.copyload = load i32, ptr addrspace(1) %arrayidx18, align 2
  %h.sroa.0.0.extract.trunc.i = trunc i32 %agg.tmp.sroa.0.0.copyload to i16
  %47 = bitcast i16 %h.sroa.0.0.extract.trunc.i to half
  %h.sroa.2.0.extract.shift.i = lshr i32 %agg.tmp.sroa.0.0.copyload, 16
  %h.sroa.2.0.extract.trunc.i = trunc nuw i32 %h.sroa.2.0.extract.shift.i to i16
  %48 = bitcast i16 %h.sroa.2.0.extract.trunc.i to half
  %conv.i84 = fpext contract half %47 to float
  %conv4.i = fpext contract half %48 to float
  %conv37 = sitofp i32 %sub to float
  %mul38 = fmul contract float %conv37, %conv.i84
  %mul39 = fmul contract float %conv4.i, 8.000000e+00
  %sub40 = fsub contract float %mul38, %mul39
  %mul41 = fmul contract float %sub40, %conv.i
  %add42 = fadd contract float %acc.096, %mul41
  %add44 = add nuw nsw i32 %ib.095, 32
  %cmp = icmp slt i32 %add44, %nb
  br i1 %cmp, label %for.body, label %for.cond46.preheader, !llvm.loop !24

if.then:                                          ; preds = %for.cond46.preheader
  %49 = bitcast i32 %16 to float
  %add51.4 = fadd contract float %add51.3, %49
  %arrayidx58 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store float %add51.4, ptr addrspace(1) %arrayidx58, align 4, !tbaa !12
  br label %if.end

if.end:                                           ; preds = %if.then, %for.cond46.preheader
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z8nt_widthILi0EEvPKhPj(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce) local_unnamed_addr #2 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 5
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %conv = zext i32 %add to i64
  %mul4 = shl nuw nsw i64 %conv, 4
  %add.ptr = getelementptr inbounds nuw i8, ptr addrspace(1) %x.coerce, i64 %mul4
  %2 = load <2 x i32>, ptr addrspace(1) %add.ptr, align 2
  %3 = extractelement <2 x i32> %2, i64 0
  %4 = extractelement <2 x i32> %2, i64 1
  %add13.1 = add i32 %4, %3
  %add.ptr6.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %add.ptr, i64 8
  %5 = load i32, ptr addrspace(1) %add.ptr6.2, align 2
  %add13.2 = add i32 %5, %add13.1
  %add.ptr6.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %add.ptr, i64 12
  %6 = load i32, ptr addrspace(1) %add.ptr6.3, align 2
  %add13.3 = add i32 %6, %add13.2
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store i32 %add13.3, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @_Z8nt_widthILi1EEvPKhPj(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %out.coerce) local_unnamed_addr #2 comdat {
entry:
  %0 = tail call noundef i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 5
  %1 = tail call noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %conv = zext i32 %add to i64
  %mul4 = shl nuw nsw i64 %conv, 4
  %add.ptr = getelementptr inbounds nuw i8, ptr addrspace(1) %x.coerce, i64 %mul4
  %2 = load <2 x i32>, ptr addrspace(1) %add.ptr, align 4, !tbaa !4, !nontemporal !22
  %3 = extractelement <2 x i32> %2, i64 0
  %4 = extractelement <2 x i32> %2, i64 1
  %add6.1 = add i32 %4, %3
  %add.ptr5.2 = getelementptr inbounds nuw i8, ptr addrspace(1) %add.ptr, i64 8
  %5 = load i32, ptr addrspace(1) %add.ptr5.2, align 4, !tbaa !4, !nontemporal !22
  %add6.2 = add i32 %5, %add6.1
  %add.ptr5.3 = getelementptr inbounds nuw i8, ptr addrspace(1) %add.ptr, i64 12
  %6 = load i32, ptr addrspace(1) %add.ptr5.3, align 4, !tbaa !4, !nontemporal !22
  %add6.3 = add i32 %6, %add6.2
  %arrayidx = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %out.coerce, i64 %conv
  store i32 %add6.3, ptr addrspace(1) %arrayidx, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind willreturn memory(none)
declare i32 @llvm.amdgcn.mbcnt.lo(i32, i32) #4

; Function Attrs: convergent mustprogress nocallback nofree nounwind willreturn memory(none)
declare i32 @llvm.amdgcn.ds.bpermute(i32, i32) #5

attributes #0 = { convergent mustprogress nofree norecurse nounwind memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,32" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #1 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="1,32" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind willreturn memory(none) }
attributes #5 = { convergent mustprogress nocallback nofree nounwind willreturn memory(none) }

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
!9 = !{!"_Float16", !6, i64 0}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.mustprogress"}
!12 = !{!13, !13, i64 0}
!13 = !{!"float", !6, i64 0}
!14 = distinct !{!14, !11}
!15 = distinct !{!15, !11}
!16 = distinct !{!16, !11}
!17 = distinct !{!17, !11}
!18 = distinct !{!18, !11}
!19 = distinct !{!19, !11}
!20 = !{!21, !21, i64 0}
!21 = !{!"short", !6, i64 0}
!22 = !{i32 1}
!23 = distinct !{!23, !11}
!24 = distinct !{!24, !11}