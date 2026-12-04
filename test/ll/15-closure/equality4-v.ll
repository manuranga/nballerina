@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare zeroext i1 @_bal_exact_eq(ptr addrspace(1) readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %base = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %f2 = alloca ptr addrspace(1)
  %3 = alloca i1
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %f3 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i1
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %f4 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i1
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca i8
  %16 = load ptr, ptr @_bal_stack_guard
  %17 = icmp ult ptr %15, %16
  br i1 %17, label %82, label %18
18:
  store i64 10, ptr addrspace(1) %base
  %19 = load i64, ptr addrspace(1) %base
  %20 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %21, i32 0, i32 3
  %23 = getelementptr inbounds {i64}, ptr %22, i32 0, i32 0
  store i64 %19, ptr %23
  %24 = bitcast ptr @_Bi04root0 to ptr
  %25 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %21, i32 0, i32 0
  store ptr %24, ptr %25
  %26 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %21, i32 0, i32 1
  store ptr @.anonFunction1, ptr %26
  %27 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %21, i32 0, i32 2
  store i64 1, ptr %27
  %28 = addrspacecast ptr %21 to ptr addrspace(1)
  %29 = getelementptr i8, ptr addrspace(1) %28, i64 648518346341351429
  store ptr addrspace(1) %29, ptr %2
  %30 = load ptr addrspace(1), ptr %2
  %31 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %30), !dbg !15
  store ptr addrspace(1) %31, ptr %f1
  %32 = load ptr addrspace(1), ptr %f1
  store ptr addrspace(1) %32, ptr %f2
  %33 = load ptr addrspace(1), ptr %f1
  %34 = load ptr addrspace(1), ptr %f2
  %35 = call i1 @_bal_exact_eq(ptr addrspace(1) %33, ptr addrspace(1) %34), !dbg !16
  store i1 %35, ptr %3
  %36 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !17
  %37 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %36, i64 0, i32 3
  %38 = load ptr addrspace(1), ptr addrspace(1) %37, align 8
  %39 = bitcast ptr addrspace(1) %38 to ptr addrspace(1)
  %40 = load i1, ptr %3
  %41 = zext i1 %40 to i64
  %42 = or i64 %41, 72057594037927936
  %43 = getelementptr i8, ptr addrspace(1) null, i64 %42
  %44 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %39, i64 0, i64 0
  store ptr addrspace(1) %43, ptr addrspace(1) %44
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %36, i64 0, i32 1
  store i64 1, ptr addrspace(1) %45
  %46 = bitcast ptr addrspace(1) %36 to ptr addrspace(1)
  %47 = getelementptr i8, ptr addrspace(1) %46, i64 864691128455135236
  store ptr addrspace(1) %47, ptr %4
  %48 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %48), !dbg !18
  store ptr addrspace(1) null, ptr %5
  %49 = load i64, ptr addrspace(1) %base
  %50 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !19
  %51 = addrspacecast ptr addrspace(1) %50 to ptr
  %52 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %51, i32 0, i32 3
  %53 = getelementptr inbounds {i64}, ptr %52, i32 0, i32 0
  store i64 %49, ptr %53
  %54 = bitcast ptr @_Bi04root0 to ptr
  %55 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %51, i32 0, i32 0
  store ptr %54, ptr %55
  %56 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %51, i32 0, i32 1
  store ptr @.anonFunction2, ptr %56
  %57 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %51, i32 0, i32 2
  store i64 1, ptr %57
  %58 = addrspacecast ptr %51 to ptr addrspace(1)
  %59 = getelementptr i8, ptr addrspace(1) %58, i64 648518346341351429
  store ptr addrspace(1) %59, ptr %6
  %60 = load ptr addrspace(1), ptr %6
  %61 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %60), !dbg !20
  store ptr addrspace(1) %61, ptr %f3
  %62 = load ptr addrspace(1), ptr %f1
  %63 = load ptr addrspace(1), ptr %f3
  %64 = call i1 @_bal_exact_eq(ptr addrspace(1) %62, ptr addrspace(1) %63), !dbg !21
  store i1 %64, ptr %7
  %65 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 3
  %67 = load ptr addrspace(1), ptr addrspace(1) %66, align 8
  %68 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %69 = load i1, ptr %7
  %70 = zext i1 %69 to i64
  %71 = or i64 %70, 72057594037927936
  %72 = getelementptr i8, ptr addrspace(1) null, i64 %71
  %73 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %68, i64 0, i64 0
  store ptr addrspace(1) %72, ptr addrspace(1) %73
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 1
  store i64 1, ptr addrspace(1) %74
  %75 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %76 = getelementptr i8, ptr addrspace(1) %75, i64 864691128455135236
  store ptr addrspace(1) %76, ptr %8
  %77 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %77), !dbg !23
  store ptr addrspace(1) null, ptr %9
  %78 = load ptr addrspace(1), ptr %f1
  %79 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %78), !dbg !24
  br i1 %79, label %84, label %102
80:
  %81 = load ptr addrspace(1), ptr %14
  call void @_bal_panic(ptr addrspace(1) %81), !dbg !28
  unreachable
82:
  %83 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %83), !dbg !13
  unreachable
84:
  store ptr addrspace(1) %78, ptr %10
  %85 = load ptr addrspace(1), ptr %10
  store ptr addrspace(1) %85, ptr %f4
  %86 = load ptr addrspace(1), ptr %f1
  %87 = load ptr addrspace(1), ptr %f4
  %88 = call i1 @_bal_exact_eq(ptr addrspace(1) %86, ptr addrspace(1) %87), !dbg !25
  store i1 %88, ptr %11
  %89 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !26
  %90 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %89, i64 0, i32 3
  %91 = load ptr addrspace(1), ptr addrspace(1) %90, align 8
  %92 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %93 = load i1, ptr %11
  %94 = zext i1 %93 to i64
  %95 = or i64 %94, 72057594037927936
  %96 = getelementptr i8, ptr addrspace(1) null, i64 %95
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %92, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %89, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %89 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %12
  %101 = load ptr addrspace(1), ptr %12
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !27
  store ptr addrspace(1) null, ptr %13
  ret void
102:
  %103 = call ptr addrspace(1) @_bal_panic_construct(i64 6147), !dbg !12
  store ptr addrspace(1) %103, ptr %14
  br label %80
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !7 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %base = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %42, label %13
13:
  store ptr addrspace(1) %1, ptr %vals
  %14 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %base
  %16 = load i64, ptr %base
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  store i64 %17, ptr %sum
  %18 = load ptr addrspace(1), ptr %vals
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %18), !dbg !31
  %20 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %19), !dbg !32
  store i64 %20, ptr %4
  store i64 0, ptr %i
  br label %21
21:
  %22 = load i64, ptr %i
  %23 = load i64, ptr %4
  %24 = icmp slt i64 %22, %23
  store i1 %24, ptr %5
  %25 = load i1, ptr %5
  br i1 %25, label %28, label %26
26:
  %27 = load i64, ptr %sum
  ret i64 %27
28:
  %29 = load ptr addrspace(1), ptr %vals
  %30 = load i64, ptr %i
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 1
  %34 = load i64, ptr addrspace(1) %33, align 8
  %35 = icmp ult i64 %30, %34
  br i1 %35, label %44, label %47
36:
  %37 = load i64, ptr %i
  %38 = add nsw i64 %37, 1
  store i64 %38, ptr %8
  %39 = load i64, ptr %8
  store i64 %39, ptr %i
  br label %21
40:
  %41 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !33
  unreachable
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !29
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !30
  unreachable
44:
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %55
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !29
  store ptr addrspace(1) %48, ptr %9
  br label %40
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = getelementptr inbounds [0 x i64], ptr addrspace(1) %52, i64 0, i64 %30
  %54 = load i64, ptr addrspace(1) %53, align 8
  store i64 %54, ptr %6
  br label %61
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 0
  %57 = load ptr, ptr addrspace(1) %56, align 8
  %58 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %57, i64 0, i32 6
  %59 = load ptr, ptr %58, align 8
  %60 = call i64 %59(ptr addrspace(1) %29, i64 %30)
  store i64 %60, ptr %6
  br label %61
61:
  %62 = load i64, ptr %sum
  %63 = load i64, ptr %6
  %64 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %62, i64 %63)
  %65 = extractvalue {i64, i1} %64, 1
  br i1 %65, label %69, label %66
66:
  %67 = extractvalue {i64, i1} %64, 0
  store i64 %67, ptr %7
  %68 = load i64, ptr %7
  store i64 %68, ptr %sum
  br label %36
69:
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !29
  store ptr addrspace(1) %70, ptr %9
  br label %40
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !9 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %base = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %42, label %13
13:
  store ptr addrspace(1) %1, ptr %vals
  %14 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %base
  %16 = load i64, ptr %base
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  store i64 %17, ptr %sum
  %18 = load ptr addrspace(1), ptr %vals
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %18), !dbg !36
  %20 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %19), !dbg !37
  store i64 %20, ptr %4
  store i64 0, ptr %i
  br label %21
21:
  %22 = load i64, ptr %i
  %23 = load i64, ptr %4
  %24 = icmp slt i64 %22, %23
  store i1 %24, ptr %5
  %25 = load i1, ptr %5
  br i1 %25, label %28, label %26
26:
  %27 = load i64, ptr %sum
  ret i64 %27
28:
  %29 = load ptr addrspace(1), ptr %vals
  %30 = load i64, ptr %i
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 1
  %34 = load i64, ptr addrspace(1) %33, align 8
  %35 = icmp ult i64 %30, %34
  br i1 %35, label %44, label %47
36:
  %37 = load i64, ptr %i
  %38 = add nsw i64 %37, 1
  store i64 %38, ptr %8
  %39 = load i64, ptr %8
  store i64 %39, ptr %i
  br label %21
40:
  %41 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !38
  unreachable
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 4100), !dbg !34
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !35
  unreachable
44:
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %55
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 4869), !dbg !34
  store ptr addrspace(1) %48, ptr %9
  br label %40
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = getelementptr inbounds [0 x i64], ptr addrspace(1) %52, i64 0, i64 %30
  %54 = load i64, ptr addrspace(1) %53, align 8
  store i64 %54, ptr %6
  br label %61
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 0
  %57 = load ptr, ptr addrspace(1) %56, align 8
  %58 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %57, i64 0, i32 6
  %59 = load ptr, ptr %58, align 8
  %60 = call i64 %59(ptr addrspace(1) %29, i64 %30)
  store i64 %60, ptr %6
  br label %61
61:
  %62 = load i64, ptr %sum
  %63 = load i64, ptr %6
  %64 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %62, i64 %63)
  %65 = extractvalue {i64, i1} %64, 1
  br i1 %65, label %69, label %66
66:
  %67 = extractvalue {i64, i1} %64, 0
  store i64 %67, ptr %7
  %68 = load i64, ptr %7
  store i64 %68, ptr %sum
  br label %36
69:
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 4865), !dbg !34
  store ptr addrspace(1) %70, ptr %9
  br label %40
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/equality4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 16, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 5, column: 16, scope: !5)
!14 = !DILocation(line: 7, column: 12, scope: !5)
!15 = !DILocation(line: 7, column: 10, scope: !5)
!16 = !DILocation(line: 15, column: 18, scope: !5)
!17 = !DILocation(line: 15, column: 15, scope: !5)
!18 = !DILocation(line: 15, column: 4, scope: !5)
!19 = !DILocation(line: 16, column: 12, scope: !5)
!20 = !DILocation(line: 16, column: 10, scope: !5)
!21 = !DILocation(line: 23, column: 18, scope: !5)
!22 = !DILocation(line: 23, column: 15, scope: !5)
!23 = !DILocation(line: 23, column: 4, scope: !5)
!24 = !DILocation(line: 24, column: 11, scope: !5)
!25 = !DILocation(line: 25, column: 18, scope: !5)
!26 = !DILocation(line: 25, column: 15, scope: !5)
!27 = !DILocation(line: 25, column: 4, scope: !5)
!28 = !DILocation(line: 26, column: 0, scope: !5)
!29 = !DILocation(line: 0, column: 0, scope: !7)
!30 = !DILocation(line: 7, column: 12, scope: !7)
!31 = !DILocation(line: 9, column: 35, scope: !7)
!32 = !DILocation(line: 9, column: 35, scope: !7)
!33 = !DILocation(line: 13, column: 4, scope: !7)
!34 = !DILocation(line: 0, column: 0, scope: !9)
!35 = !DILocation(line: 16, column: 12, scope: !9)
!36 = !DILocation(line: 18, column: 35, scope: !9)
!37 = !DILocation(line: 18, column: 35, scope: !9)
!38 = !DILocation(line: 22, column: 4, scope: !9)
