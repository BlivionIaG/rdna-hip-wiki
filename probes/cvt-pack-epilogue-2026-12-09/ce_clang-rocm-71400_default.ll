; ModuleID = '/app/example.cpp'
source_filename = "/app/example.cpp"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_60bfecb8e06c3c0e = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_60bfecb8e06c3c0e to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k0_cast_rn(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [8 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <2 x float>, ptr addrspace(1) %arrayidx, align 8, !tbaa !8
  %3 = extractelement <2 x float> %2, i64 0
  %conv = fptrunc contract float %3 to half
  %vecinit = insertelement <2 x half> poison, half %conv, i64 0
  %4 = extractelement <2 x float> %2, i64 1
  %conv3 = fptrunc contract float %4 to half
  %vecinit4 = insertelement <2 x half> %vecinit, half %conv3, i64 1
  %arrayidx6 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store <2 x half> %vecinit4, ptr addrspace(1) %arrayidx6, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k1_pkrtz(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [8 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <2 x float>, ptr addrspace(1) %arrayidx, align 8, !tbaa !8
  %3 = extractelement <2 x float> %2, i64 0
  %4 = extractelement <2 x float> %2, i64 1
  %5 = tail call contract <2 x half> @llvm.amdgcn.cvt.pkrtz(float %3, float %4)
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store <2 x half> %5, ptr addrspace(1) %arrayidx4, align 4, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x half> @llvm.amdgcn.cvt.pkrtz(float, float) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k2_kv8_rn(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce, float noundef %s) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul3 = shl i32 %add, 1
  %idxprom = zext i32 %mul3 to i64
  %arrayidx = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <4 x float>, ptr addrspace(1) %arrayidx, align 16, !tbaa !8
  %splat.splatinsert = insertelement <4 x float> poison, float %s, i64 0
  %splat.splat = shufflevector <4 x float> %splat.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %mul4 = fmul contract <4 x float> %splat.splat, %2
  %add6 = or disjoint i32 %mul3, 1
  %idxprom7 = zext i32 %add6 to i64
  %arrayidx8 = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom7
  %3 = load <4 x float>, ptr addrspace(1) %arrayidx8, align 16, !tbaa !8
  %mul11 = fmul contract <4 x float> %splat.splat, %3
  %4 = extractelement <4 x float> %mul4, i64 0
  %conv = fptrunc contract float %4 to half
  %vecinit = insertelement <2 x half> poison, half %conv, i64 0
  %5 = extractelement <4 x float> %mul4, i64 1
  %conv12 = fptrunc contract float %5 to half
  %vecinit13 = insertelement <2 x half> %vecinit, half %conv12, i64 1
  %6 = extractelement <4 x float> %mul4, i64 2
  %conv14 = fptrunc contract float %6 to half
  %vecinit15 = insertelement <2 x half> poison, half %conv14, i64 0
  %7 = extractelement <4 x float> %mul4, i64 3
  %conv16 = fptrunc contract float %7 to half
  %vecinit17 = insertelement <2 x half> %vecinit15, half %conv16, i64 1
  %8 = extractelement <4 x float> %mul11, i64 0
  %conv18 = fptrunc contract float %8 to half
  %vecinit19 = insertelement <2 x half> poison, half %conv18, i64 0
  %9 = extractelement <4 x float> %mul11, i64 1
  %conv20 = fptrunc contract float %9 to half
  %vecinit21 = insertelement <2 x half> %vecinit19, half %conv20, i64 1
  %10 = extractelement <4 x float> %mul11, i64 2
  %conv22 = fptrunc contract float %10 to half
  %vecinit23 = insertelement <2 x half> poison, half %conv22, i64 0
  %11 = extractelement <4 x float> %mul11, i64 3
  %conv24 = fptrunc contract float %11 to half
  %vecinit25 = insertelement <2 x half> %vecinit23, half %conv24, i64 1
  %12 = bitcast <2 x half> %vecinit13 to i32
  %vecinit26 = insertelement <4 x i32> poison, i32 %12, i64 0
  %13 = bitcast <2 x half> %vecinit17 to i32
  %vecinit27 = insertelement <4 x i32> %vecinit26, i32 %13, i64 1
  %14 = bitcast <2 x half> %vecinit21 to i32
  %vecinit28 = insertelement <4 x i32> %vecinit27, i32 %14, i64 2
  %15 = bitcast <2 x half> %vecinit25 to i32
  %vecinit29 = insertelement <4 x i32> %vecinit28, i32 %15, i64 3
  %idxprom30 = zext i32 %add to i64
  %arrayidx31 = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom30
  store <4 x i32> %vecinit29, ptr addrspace(1) %arrayidx31, align 16, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k3_kv8_rtz(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce, float noundef %s) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %mul3 = shl i32 %add, 1
  %idxprom = zext i32 %mul3 to i64
  %arrayidx = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <4 x float>, ptr addrspace(1) %arrayidx, align 16, !tbaa !8
  %splat.splatinsert = insertelement <4 x float> poison, float %s, i64 0
  %splat.splat = shufflevector <4 x float> %splat.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %mul4 = fmul contract <4 x float> %splat.splat, %2
  %add6 = or disjoint i32 %mul3, 1
  %idxprom7 = zext i32 %add6 to i64
  %arrayidx8 = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom7
  %3 = load <4 x float>, ptr addrspace(1) %arrayidx8, align 16, !tbaa !8
  %mul11 = fmul contract <4 x float> %splat.splat, %3
  %4 = extractelement <4 x float> %mul4, i64 0
  %5 = extractelement <4 x float> %mul4, i64 1
  %6 = tail call contract <2 x half> @llvm.amdgcn.cvt.pkrtz(float %4, float %5)
  %7 = bitcast <2 x half> %6 to i32
  %vecinit = insertelement <4 x i32> poison, i32 %7, i64 0
  %8 = extractelement <4 x float> %mul4, i64 2
  %9 = extractelement <4 x float> %mul4, i64 3
  %10 = tail call contract <2 x half> @llvm.amdgcn.cvt.pkrtz(float %8, float %9)
  %11 = bitcast <2 x half> %10 to i32
  %vecinit13 = insertelement <4 x i32> %vecinit, i32 %11, i64 1
  %12 = extractelement <4 x float> %mul11, i64 0
  %13 = extractelement <4 x float> %mul11, i64 1
  %14 = tail call contract <2 x half> @llvm.amdgcn.cvt.pkrtz(float %12, float %13)
  %15 = bitcast <2 x half> %14 to i32
  %vecinit15 = insertelement <4 x i32> %vecinit13, i32 %15, i64 2
  %16 = extractelement <4 x float> %mul11, i64 2
  %17 = extractelement <4 x float> %mul11, i64 3
  %18 = tail call contract <2 x half> @llvm.amdgcn.cvt.pkrtz(float %16, float %17)
  %19 = bitcast <2 x half> %18 to i32
  %vecinit17 = insertelement <4 x i32> %vecinit15, i32 %19, i64 3
  %idxprom18 = zext i32 %add to i64
  %arrayidx19 = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom18
  store <4 x i32> %vecinit17, ptr addrspace(1) %arrayidx19, align 16, !tbaa !8
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k4_i8_minmax(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce, float noundef %inv) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <4 x float>, ptr addrspace(1) %arrayidx, align 16, !tbaa !8
  %3 = extractelement <4 x float> %2, i64 0
  %mul3 = fmul contract float %inv, %3
  %4 = tail call nsz contract noundef float @llvm.maxnum.f32(float %mul3, float -1.270000e+02)
  %5 = tail call nsz contract noundef float @llvm.minnum.f32(float %4, float 1.270000e+02)
  %6 = tail call contract float @llvm.rint.f32(float %5)
  %conv = fptosi float %6 to i32
  %and = and i32 %conv, 255
  %7 = extractelement <4 x float> %2, i64 1
  %mul5 = fmul contract float %inv, %7
  %8 = tail call nsz contract noundef float @llvm.maxnum.f32(float %mul5, float -1.270000e+02)
  %9 = tail call nsz contract noundef float @llvm.minnum.f32(float %8, float 1.270000e+02)
  %10 = tail call contract float @llvm.rint.f32(float %9)
  %conv8 = fptosi float %10 to i32
  %and9 = shl i32 %conv8, 8
  %shl = and i32 %and9, 65280
  %11 = extractelement <4 x float> %2, i64 2
  %mul10 = fmul contract float %inv, %11
  %12 = tail call nsz contract noundef float @llvm.maxnum.f32(float %mul10, float -1.270000e+02)
  %13 = tail call nsz contract noundef float @llvm.minnum.f32(float %12, float 1.270000e+02)
  %14 = tail call contract float @llvm.rint.f32(float %13)
  %conv13 = fptosi float %14 to i32
  %and14 = shl i32 %conv13, 16
  %shl15 = and i32 %and14, 16711680
  %15 = extractelement <4 x float> %2, i64 3
  %mul17 = fmul contract float %inv, %15
  %16 = tail call nsz contract noundef float @llvm.maxnum.f32(float %mul17, float -1.270000e+02)
  %17 = tail call nsz contract noundef float @llvm.minnum.f32(float %16, float 1.270000e+02)
  %18 = tail call contract float @llvm.rint.f32(float %17)
  %conv20 = fptosi float %18 to i32
  %and21 = shl i32 %conv20, 24
  %or16 = or disjoint i32 %and21, %and
  %or = or disjoint i32 %or16, %shl
  %or23 = or disjoint i32 %or, %shl15
  %arrayidx25 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store i32 %or23, ptr addrspace(1) %arrayidx25, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.rint.f32(float) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k5_i8_med3(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce, float noundef %inv) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <4 x float>, ptr addrspace(1) %arrayidx, align 16, !tbaa !8
  %3 = extractelement <4 x float> %2, i64 0
  %mul3 = fmul contract float %inv, %3
  %4 = tail call contract float @llvm.amdgcn.fmed3.f32(float %mul3, float -1.270000e+02, float 1.270000e+02)
  %5 = tail call contract float @llvm.rint.f32(float %4)
  %conv = fptosi float %5 to i32
  %and = and i32 %conv, 255
  %6 = extractelement <4 x float> %2, i64 1
  %mul4 = fmul contract float %inv, %6
  %7 = tail call contract float @llvm.amdgcn.fmed3.f32(float %mul4, float -1.270000e+02, float 1.270000e+02)
  %8 = tail call contract float @llvm.rint.f32(float %7)
  %conv5 = fptosi float %8 to i32
  %and6 = shl i32 %conv5, 8
  %shl = and i32 %and6, 65280
  %9 = extractelement <4 x float> %2, i64 2
  %mul7 = fmul contract float %inv, %9
  %10 = tail call contract float @llvm.amdgcn.fmed3.f32(float %mul7, float -1.270000e+02, float 1.270000e+02)
  %11 = tail call contract float @llvm.rint.f32(float %10)
  %conv8 = fptosi float %11 to i32
  %and9 = shl i32 %conv8, 16
  %shl10 = and i32 %and9, 16711680
  %12 = extractelement <4 x float> %2, i64 3
  %mul12 = fmul contract float %inv, %12
  %13 = tail call contract float @llvm.amdgcn.fmed3.f32(float %mul12, float -1.270000e+02, float 1.270000e+02)
  %14 = tail call contract float @llvm.rint.f32(float %13)
  %conv13 = fptosi float %14 to i32
  %and14 = shl i32 %conv13, 24
  %or11 = or disjoint i32 %and14, %and
  %or = or disjoint i32 %or11, %shl
  %or16 = or disjoint i32 %or, %shl10
  %arrayidx18 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store i32 %or16, ptr addrspace(1) %arrayidx18, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.amdgcn.fmed3.f32(float, float, float) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k6_i8_intclamp(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce, float noundef %inv) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [16 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <4 x float>, ptr addrspace(1) %arrayidx, align 16, !tbaa !8
  %3 = extractelement <4 x float> %2, i64 0
  %mul3 = fmul contract float %inv, %3
  %4 = tail call contract float @llvm.rint.f32(float %mul3)
  %conv = fptosi float %4 to i32
  %elt.max = tail call i32 @llvm.smax.i32(i32 %conv, i32 -127)
  %elt.min = tail call i32 @llvm.smin.i32(i32 %elt.max, i32 127)
  %and = and i32 %elt.min, 255
  %5 = extractelement <4 x float> %2, i64 1
  %mul4 = fmul contract float %inv, %5
  %6 = tail call contract float @llvm.rint.f32(float %mul4)
  %conv5 = fptosi float %6 to i32
  %elt.max6 = tail call i32 @llvm.smax.i32(i32 %conv5, i32 -127)
  %elt.min7 = tail call i32 @llvm.smin.i32(i32 %elt.max6, i32 127)
  %and8 = shl nsw i32 %elt.min7, 8
  %shl = and i32 %and8, 65280
  %7 = extractelement <4 x float> %2, i64 2
  %mul9 = fmul contract float %inv, %7
  %8 = tail call contract float @llvm.rint.f32(float %mul9)
  %conv10 = fptosi float %8 to i32
  %elt.max11 = tail call i32 @llvm.smax.i32(i32 %conv10, i32 -127)
  %elt.min12 = tail call i32 @llvm.smin.i32(i32 %elt.max11, i32 127)
  %and13 = shl nsw i32 %elt.min12, 16
  %shl14 = and i32 %and13, 16711680
  %9 = extractelement <4 x float> %2, i64 3
  %mul16 = fmul contract float %inv, %9
  %10 = tail call contract float @llvm.rint.f32(float %mul16)
  %conv17 = fptosi float %10 to i32
  %elt.max18 = tail call i32 @llvm.smax.i32(i32 %conv17, i32 -127)
  %elt.min19 = tail call i32 @llvm.smin.i32(i32 %elt.max18, i32 127)
  %and20 = shl nsw i32 %elt.min19, 24
  %or15 = or disjoint i32 %and20, %and
  %or = or disjoint i32 %or15, %shl
  %or22 = or disjoint i32 %or, %shl14
  %arrayidx24 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store i32 %or22, ptr addrspace(1) %arrayidx24, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k7_bf16_rne(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [8 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <2 x i32>, ptr addrspace(1) %arrayidx, align 8, !tbaa !8
  %3 = extractelement <2 x i32> %2, i64 0
  %add.i = add i32 %3, 32767
  %shr.i = lshr i32 %3, 16
  %and.i = and i32 %shr.i, 1
  %add1.i = add i32 %add.i, %and.i
  %shr2.i = lshr i32 %add1.i, 16
  %4 = extractelement <2 x i32> %2, i64 1
  %add.i8 = add i32 %4, 32767
  %shr.i9 = lshr i32 %4, 16
  %and.i10 = and i32 %shr.i9, 1
  %add1.i11 = add i32 %add.i8, %and.i10
  %shr2.i12 = and i32 %add1.i11, -65536
  %or = or disjoint i32 %shr2.i, %shr2.i12
  %arrayidx5 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store i32 %or, ptr addrspace(1) %arrayidx5, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define protected amdgpu_kernel void @k8_bf16_trunc(ptr addrspace(1) noalias noundef readonly captures(none) %x.coerce, ptr addrspace(1) noalias noundef writeonly captures(none) %y.coerce) local_unnamed_addr #0 {
entry:
  %0 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %mul = shl i32 %0, 8
  %1 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %add = add i32 %mul, %1
  %idxprom = zext i32 %add to i64
  %arrayidx = getelementptr inbounds nuw [8 x i8], ptr addrspace(1) %x.coerce, i64 %idxprom
  %2 = load <2 x i32>, ptr addrspace(1) %arrayidx, align 8, !tbaa !8
  %3 = extractelement <2 x i32> %2, i64 0
  %shr = lshr i32 %3, 16
  %and = and i32 %3, -65536
  %or = or disjoint i32 %shr, %and
  %arrayidx4 = getelementptr inbounds nuw [4 x i8], ptr addrspace(1) %y.coerce, i64 %idxprom
  store i32 %or, ptr addrspace(1) %arrayidx4, align 4, !tbaa !4
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.minnum.f32(float, float) #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "amdgpu-flat-work-group-size"="256,256" "amdgpu-no-cluster-id-x" "amdgpu-no-cluster-id-y" "amdgpu-no-cluster-id-z" "amdgpu-no-completion-action" "amdgpu-no-default-queue" "amdgpu-no-dispatch-id" "amdgpu-no-dispatch-ptr" "amdgpu-no-flat-scratch-init" "amdgpu-no-heap-ptr" "amdgpu-no-hostcall-ptr" "amdgpu-no-implicitarg-ptr" "amdgpu-no-lds-kernel-id" "amdgpu-no-multigrid-sync-arg" "amdgpu-no-queue-ptr" "amdgpu-no-workgroup-id-x" "amdgpu-no-workgroup-id-y" "amdgpu-no-workgroup-id-z" "amdgpu-no-workitem-id-x" "amdgpu-no-workitem-id-y" "amdgpu-no-workitem-id-z" "amdgpu-no-wwm" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx1030" "uniform-work-group-size" }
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
!8 = !{!6, !6, i64 0}