@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !13
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %f0 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %34, label %10
10:
  store i64 10, ptr addrspace(1) %a
  %11 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !16
  %12 = addrspacecast ptr addrspace(1) %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 3
  %14 = getelementptr inbounds {ptr addrspace(1)}, ptr %13, i32 0, i32 0
  store ptr addrspace(1) %a, ptr %14
  %15 = bitcast ptr @_Bi04root0 to ptr
  %16 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 0
  store ptr %15, ptr %16
  %17 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 1
  store ptr @.anonFunction1, ptr %17
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 2
  store i64 1, ptr %18
  %19 = addrspacecast ptr %12 to ptr addrspace(1)
  %20 = getelementptr i8, ptr addrspace(1) %19, i64 648518346341351429
  store ptr addrspace(1) %20, ptr %2
  %21 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %21, ptr %f
  %22 = load ptr addrspace(1), ptr %f
  %23 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %22, i64 72057594037927928)
  %24 = addrspacecast ptr addrspace(1) %23 to ptr
  %25 = bitcast ptr %24 to ptr
  %26 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26
  %28 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 1
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr addrspace(1), ptr %f
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 4)
  %33 = icmp ne ptr addrspace(1) %32, null
  br i1 %33, label %36, label %40
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !14
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !15
  unreachable
36:
  %37 = load ptr addrspace(1), ptr %f
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !17
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %59, label %64
40:
  %41 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !20
  %42 = load ptr addrspace(1), ptr %f
  %43 = call i1 @_bal_function_is_closure(ptr addrspace(1) %42), !dbg !21
  %44 = call i1 @llvm.expect.i1(i1 %43, i1 0)
  br i1 %44, label %67, label %72
45:
  %46 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %46, ptr %f0
  %47 = load ptr addrspace(1), ptr %f0
  %48 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 72057594037927928)
  %49 = addrspacecast ptr addrspace(1) %48 to ptr
  %50 = bitcast ptr %49 to ptr
  %51 = getelementptr inbounds {ptr, ptr}, ptr %50, i32 0, i32 0
  %52 = load ptr, ptr %51
  %53 = getelementptr inbounds {ptr, ptr}, ptr %50, i32 0, i32 1
  %54 = load ptr, ptr %53
  %55 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %52, i32 0, i32 1
  %56 = load ptr addrspace(1), ptr %f0
  %57 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %56, i64 4)
  %58 = icmp ne ptr addrspace(1) %57, null
  br i1 %58, label %77, label %81
59:
  %60 = bitcast ptr %25 to ptr
  %61 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %60, i32 0, i32 3
  %62 = bitcast ptr %29 to ptr
  %63 = call ptr addrspace(1) %62(ptr %61), !dbg !18
  store ptr addrspace(1) %63, ptr %3
  br label %66
64:
  %65 = call ptr addrspace(1) %29(), !dbg !19
  store ptr addrspace(1) %65, ptr %3
  br label %66
66:
  br label %45
67:
  %68 = bitcast ptr %25 to ptr
  %69 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %68, i32 0, i32 3
  %70 = load ptr, ptr %30
  %71 = call ptr addrspace(1) %70(ptr %29, ptr %41, i64 0, i1 1, ptr %69), !dbg !22
  store ptr addrspace(1) %71, ptr %3
  br label %76
72:
  %73 = addrspacecast ptr addrspace(1) null to ptr
  %74 = load ptr, ptr %30
  %75 = call ptr addrspace(1) %74(ptr %29, ptr %41, i64 0, i1 0, ptr %73), !dbg !23
  store ptr addrspace(1) %75, ptr %3
  br label %76
76:
  br label %45
77:
  %78 = load ptr addrspace(1), ptr %f0
  %79 = call i1 @_bal_function_is_closure(ptr addrspace(1) %78), !dbg !24
  %80 = call i1 @llvm.expect.i1(i1 %79, i1 0)
  br i1 %80, label %98, label %103
81:
  %82 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !27
  %83 = load ptr addrspace(1), ptr %f0
  %84 = call i1 @_bal_function_is_closure(ptr addrspace(1) %83), !dbg !28
  %85 = call i1 @llvm.expect.i1(i1 %84, i1 0)
  br i1 %85, label %106, label %112
86:
  %87 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %88 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %87, i64 0, i32 3
  %89 = load ptr addrspace(1), ptr addrspace(1) %88, align 8
  %90 = bitcast ptr addrspace(1) %89 to ptr addrspace(1)
  %91 = load i64, ptr %4
  %92 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %91), !dbg !34
  %93 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %90, i64 0, i64 0
  store ptr addrspace(1) %92, ptr addrspace(1) %93
  %94 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %87, i64 0, i32 1
  store i64 1, ptr addrspace(1) %94
  %95 = bitcast ptr addrspace(1) %87 to ptr addrspace(1)
  %96 = getelementptr i8, ptr addrspace(1) %95, i64 864691128455135236
  store ptr addrspace(1) %96, ptr %5
  %97 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %97), !dbg !35
  store ptr addrspace(1) null, ptr %6
  ret void
98:
  %99 = bitcast ptr %50 to ptr
  %100 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %99, i32 0, i32 3
  %101 = bitcast ptr %54 to ptr
  %102 = call i64 %101(ptr %100), !dbg !25
  store i64 %102, ptr %4
  br label %105
103:
  %104 = call i64 %54(), !dbg !26
  store i64 %104, ptr %4
  br label %105
105:
  br label %86
106:
  %107 = bitcast ptr %50 to ptr
  %108 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %107, i32 0, i32 3
  %109 = load ptr, ptr %55
  %110 = call ptr addrspace(1) %109(ptr %54, ptr %82, i64 0, i1 1, ptr %108), !dbg !29
  %111 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %110), !dbg !30
  store i64 %111, ptr %4
  br label %117
112:
  %113 = addrspacecast ptr addrspace(1) null to ptr
  %114 = load ptr, ptr %55
  %115 = call ptr addrspace(1) %114(ptr %54, ptr %82, i64 0, i1 0, ptr %113), !dbg !31
  %116 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %115), !dbg !32
  store i64 %116, ptr %4
  br label %117
117:
  br label %86
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %2 = alloca i64
  %3 = alloca i1
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %42, label %9
9:
  %10 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load ptr addrspace(1), ptr addrspace(1) %10
  %12 = load i64, ptr addrspace(1) %11
  store i64 %12, ptr %2
  %13 = load i64, ptr %2
  %14 = icmp sle i64 0, %13
  %15 = icmp sge i64 255, %13
  %16 = and i1 %14, %15
  store i1 %16, ptr %3
  %17 = load i1, ptr %3
  br i1 %17, label %18, label %30
18:
  %19 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !39
  %20 = addrspacecast ptr addrspace(1) %19 to ptr
  %21 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %20, i32 0, i32 3
  %22 = getelementptr inbounds {ptr addrspace(1)}, ptr %21, i32 0, i32 0
  store ptr addrspace(1) %11, ptr %22
  %23 = bitcast ptr @_Bi04root2 to ptr
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %20, i32 0, i32 0
  store ptr %23, ptr %24
  %25 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %20, i32 0, i32 1
  store ptr @.anonFunction2, ptr %25
  %26 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %20, i32 0, i32 2
  store i64 1, ptr %26
  %27 = addrspacecast ptr %20 to ptr addrspace(1)
  %28 = getelementptr i8, ptr addrspace(1) %27, i64 648518346341351429
  store ptr addrspace(1) %28, ptr %4
  %29 = load ptr addrspace(1), ptr %4
  ret ptr addrspace(1) %29
30:
  %31 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !38
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %32, i32 0, i32 3
  %34 = getelementptr inbounds {ptr addrspace(1)}, ptr %33, i32 0, i32 0
  store ptr addrspace(1) %11, ptr %34
  %35 = bitcast ptr @_Bi04root2 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %32, i32 0, i32 0
  store ptr %35, ptr %36
  %37 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %32, i32 0, i32 1
  store ptr @.anonFunction3, ptr %37
  %38 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %32, i32 0, i32 2
  store i64 1, ptr %38
  %39 = addrspacecast ptr %32 to ptr addrspace(1)
  %40 = getelementptr i8, ptr addrspace(1) %39, i64 648518346341351429
  store ptr addrspace(1) %40, ptr %5
  %41 = load ptr addrspace(1), ptr %5
  ret ptr addrspace(1) %41
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !36
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !37
  unreachable
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0) !dbg !9 {
  %2 = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %17, label %8
8:
  %9 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %2
  %12 = load i64, ptr %2
  %13 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %12, i64 -1)
  %14 = extractvalue {i64, i1} %13, 1
  br i1 %14, label %22, label %19
15:
  %16 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !42
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !40
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !41
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  ret i64 %21
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !40
  store ptr addrspace(1) %23, ptr %4
  br label %15
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0) !dbg !11 {
  %2 = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %17, label %8
8:
  %9 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %2
  %12 = load i64, ptr %2
  %13 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %12, i64 10)
  %14 = extractvalue {i64, i1} %13, 1
  br i1 %14, label %22, label %19
15:
  %16 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !45
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !43
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !44
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  ret i64 %21
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 3329), !dbg !43
  store ptr addrspace(1) %23, ptr %4
  br label %15
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/unnarrow3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 4, column: 16, scope: !5)
!14 = !DILocation(line: 0, column: 0, scope: !5)
!15 = !DILocation(line: 4, column: 16, scope: !5)
!16 = !DILocation(line: 6, column: 11, scope: !5)
!17 = !DILocation(line: 16, column: 11, scope: !5)
!18 = !DILocation(line: 16, column: 11, scope: !5)
!19 = !DILocation(line: 16, column: 11, scope: !5)
!20 = !DILocation(line: 16, column: 11, scope: !5)
!21 = !DILocation(line: 16, column: 11, scope: !5)
!22 = !DILocation(line: 16, column: 11, scope: !5)
!23 = !DILocation(line: 16, column: 11, scope: !5)
!24 = !DILocation(line: 17, column: 15, scope: !5)
!25 = !DILocation(line: 17, column: 15, scope: !5)
!26 = !DILocation(line: 17, column: 15, scope: !5)
!27 = !DILocation(line: 17, column: 15, scope: !5)
!28 = !DILocation(line: 17, column: 15, scope: !5)
!29 = !DILocation(line: 17, column: 15, scope: !5)
!30 = !DILocation(line: 17, column: 15, scope: !5)
!31 = !DILocation(line: 17, column: 15, scope: !5)
!32 = !DILocation(line: 17, column: 15, scope: !5)
!33 = !DILocation(line: 17, column: 15, scope: !5)
!34 = !DILocation(line: 17, column: 15, scope: !5)
!35 = !DILocation(line: 17, column: 4, scope: !5)
!36 = !DILocation(line: 0, column: 0, scope: !7)
!37 = !DILocation(line: 6, column: 11, scope: !7)
!38 = !DILocation(line: 12, column: 15, scope: !7)
!39 = !DILocation(line: 8, column: 19, scope: !7)
!40 = !DILocation(line: 0, column: 0, scope: !9)
!41 = !DILocation(line: 8, column: 19, scope: !9)
!42 = !DILocation(line: 10, column: 12, scope: !9)
!43 = !DILocation(line: 0, column: 0, scope: !11)
!44 = !DILocation(line: 12, column: 15, scope: !11)
!45 = !DILocation(line: 14, column: 8, scope: !11)
