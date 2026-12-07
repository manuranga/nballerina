@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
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
  br i1 %9, label %35, label %10
10:
  store i64 10, ptr addrspace(1) %a
  %11 = load i64, ptr addrspace(1) %a
  %12 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !16
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %13, i32 0, i32 3
  %15 = getelementptr inbounds {i64}, ptr %14, i32 0, i32 0
  store i64 %11, ptr %15
  %16 = bitcast ptr @_Bi04root0 to ptr
  %17 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %13, i32 0, i32 0
  store ptr %16, ptr %17
  %18 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %13, i32 0, i32 1
  store ptr @.anonFunction1, ptr %18
  %19 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %13, i32 0, i32 2
  store i64 1, ptr %19
  %20 = addrspacecast ptr %13 to ptr addrspace(1)
  %21 = getelementptr i8, ptr addrspace(1) %20, i64 648518346341351429
  store ptr addrspace(1) %21, ptr %2
  %22 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %22, ptr %f
  %23 = load ptr addrspace(1), ptr %f
  %24 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 72057594037927928)
  %25 = addrspacecast ptr addrspace(1) %24 to ptr
  %26 = bitcast ptr %25 to ptr
  %27 = getelementptr inbounds {ptr, ptr}, ptr %26, i32 0, i32 0
  %28 = load ptr, ptr %27
  %29 = getelementptr inbounds {ptr, ptr}, ptr %26, i32 0, i32 1
  %30 = load ptr, ptr %29
  %31 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %28, i32 0, i32 1
  %32 = load ptr addrspace(1), ptr %f
  %33 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %32, i64 4)
  %34 = icmp ne ptr addrspace(1) %33, null
  br i1 %34, label %37, label %41
35:
  %36 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !14
  call void @_bal_panic(ptr addrspace(1) %36), !dbg !15
  unreachable
37:
  %38 = load ptr addrspace(1), ptr %f
  %39 = call i1 @_bal_function_is_closure(ptr addrspace(1) %38), !dbg !17
  %40 = call i1 @llvm.expect.i1(i1 %39, i1 0)
  br i1 %40, label %60, label %65
41:
  %42 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !20
  %43 = load ptr addrspace(1), ptr %f
  %44 = call i1 @_bal_function_is_closure(ptr addrspace(1) %43), !dbg !21
  %45 = call i1 @llvm.expect.i1(i1 %44, i1 0)
  br i1 %45, label %68, label %73
46:
  %47 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %47, ptr %f0
  %48 = load ptr addrspace(1), ptr %f0
  %49 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %48, i64 72057594037927928)
  %50 = addrspacecast ptr addrspace(1) %49 to ptr
  %51 = bitcast ptr %50 to ptr
  %52 = getelementptr inbounds {ptr, ptr}, ptr %51, i32 0, i32 0
  %53 = load ptr, ptr %52
  %54 = getelementptr inbounds {ptr, ptr}, ptr %51, i32 0, i32 1
  %55 = load ptr, ptr %54
  %56 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %53, i32 0, i32 1
  %57 = load ptr addrspace(1), ptr %f0
  %58 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %57, i64 4)
  %59 = icmp ne ptr addrspace(1) %58, null
  br i1 %59, label %78, label %82
60:
  %61 = bitcast ptr %26 to ptr
  %62 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %61, i32 0, i32 3
  %63 = bitcast ptr %30 to ptr
  %64 = call ptr addrspace(1) %63(ptr %62), !dbg !18
  store ptr addrspace(1) %64, ptr %3
  br label %67
65:
  %66 = call ptr addrspace(1) %30(), !dbg !19
  store ptr addrspace(1) %66, ptr %3
  br label %67
67:
  br label %46
68:
  %69 = bitcast ptr %26 to ptr
  %70 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %69, i32 0, i32 3
  %71 = load ptr, ptr %31
  %72 = call ptr addrspace(1) %71(ptr %30, ptr %42, i64 0, i1 1, ptr %70), !dbg !22
  store ptr addrspace(1) %72, ptr %3
  br label %77
73:
  %74 = addrspacecast ptr addrspace(1) null to ptr
  %75 = load ptr, ptr %31
  %76 = call ptr addrspace(1) %75(ptr %30, ptr %42, i64 0, i1 0, ptr %74), !dbg !23
  store ptr addrspace(1) %76, ptr %3
  br label %77
77:
  br label %46
78:
  %79 = load ptr addrspace(1), ptr %f0
  %80 = call i1 @_bal_function_is_closure(ptr addrspace(1) %79), !dbg !24
  %81 = call i1 @llvm.expect.i1(i1 %80, i1 0)
  br i1 %81, label %99, label %104
82:
  %83 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !27
  %84 = load ptr addrspace(1), ptr %f0
  %85 = call i1 @_bal_function_is_closure(ptr addrspace(1) %84), !dbg !28
  %86 = call i1 @llvm.expect.i1(i1 %85, i1 0)
  br i1 %86, label %107, label %113
87:
  %88 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %89 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %88, i64 0, i32 3
  %90 = load ptr addrspace(1), ptr addrspace(1) %89, align 8
  %91 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %92 = load i64, ptr %4
  %93 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %92), !dbg !34
  %94 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %91, i64 0, i64 0
  store ptr addrspace(1) %93, ptr addrspace(1) %94
  %95 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %88, i64 0, i32 1
  store i64 1, ptr addrspace(1) %95
  %96 = bitcast ptr addrspace(1) %88 to ptr addrspace(1)
  %97 = getelementptr i8, ptr addrspace(1) %96, i64 864691128455135236
  store ptr addrspace(1) %97, ptr %5
  %98 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %98), !dbg !35
  store ptr addrspace(1) null, ptr %6
  ret void
99:
  %100 = bitcast ptr %51 to ptr
  %101 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %100, i32 0, i32 3
  %102 = bitcast ptr %55 to ptr
  %103 = call i64 %102(ptr %101), !dbg !25
  store i64 %103, ptr %4
  br label %106
104:
  %105 = call i64 %55(), !dbg !26
  store i64 %105, ptr %4
  br label %106
106:
  br label %87
107:
  %108 = bitcast ptr %51 to ptr
  %109 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %108, i32 0, i32 3
  %110 = load ptr, ptr %56
  %111 = call ptr addrspace(1) %110(ptr %55, ptr %83, i64 0, i1 1, ptr %109), !dbg !29
  %112 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %111), !dbg !30
  store i64 %112, ptr %4
  br label %118
113:
  %114 = addrspacecast ptr addrspace(1) null to ptr
  %115 = load ptr, ptr %56
  %116 = call ptr addrspace(1) %115(ptr %55, ptr %83, i64 0, i1 0, ptr %114), !dbg !31
  %117 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %116), !dbg !32
  store i64 %117, ptr %4
  br label %118
118:
  br label %87
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %a = alloca i64
  %a.1 = alloca i64
  %a.2 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %42, label %7
7:
  %8 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load i64, ptr addrspace(1) %8
  store i64 %9, ptr %a
  %10 = load i64, ptr %a
  %11 = icmp sle i64 0, %10
  %12 = icmp sge i64 255, %10
  %13 = and i1 %11, %12
  br i1 %13, label %14, label %28
14:
  %15 = load i64, ptr %a
  store i64 %15, ptr %a.1
  %16 = load i64, ptr %a.1
  %17 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !39
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %18, i32 0, i32 3
  %20 = getelementptr inbounds {i64}, ptr %19, i32 0, i32 0
  store i64 %16, ptr %20
  %21 = bitcast ptr @_Bi04root2 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %18, i32 0, i32 0
  store ptr %21, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %18, i32 0, i32 1
  store ptr @.anonFunction2, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %18, i32 0, i32 2
  store i64 1, ptr %24
  %25 = addrspacecast ptr %18 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 648518346341351429
  store ptr addrspace(1) %26, ptr %2
  %27 = load ptr addrspace(1), ptr %2
  ret ptr addrspace(1) %27
28:
  %29 = load i64, ptr %a
  store i64 %29, ptr %a.2
  %30 = load i64, ptr %a.2
  %31 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !38
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %32, i32 0, i32 3
  %34 = getelementptr inbounds {i64}, ptr %33, i32 0, i32 0
  store i64 %30, ptr %34
  %35 = bitcast ptr @_Bi04root2 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %32, i32 0, i32 0
  store ptr %35, ptr %36
  %37 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %32, i32 0, i32 1
  store ptr @.anonFunction3, ptr %37
  %38 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %32, i32 0, i32 2
  store i64 1, ptr %38
  %39 = addrspacecast ptr %32 to ptr addrspace(1)
  %40 = getelementptr i8, ptr addrspace(1) %39, i64 648518346341351429
  store ptr addrspace(1) %40, ptr %3
  %41 = load ptr addrspace(1), ptr %3
  ret ptr addrspace(1) %41
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !36
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !37
  unreachable
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0) !dbg !9 {
  %a = alloca i64
  %2 = alloca i64
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %12, label %6
6:
  %7 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %8 = load i64, ptr addrspace(1) %7
  store i64 %8, ptr %a
  %9 = load i64, ptr %a
  %10 = mul nsw i64 %9, -1
  store i64 %10, ptr %2
  %11 = load i64, ptr %2
  ret i64 %11
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !40
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !41
  unreachable
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0) !dbg !11 {
  %a = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %15, label %7
7:
  %8 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load i64, ptr addrspace(1) %8
  store i64 %9, ptr %a
  %10 = load i64, ptr %a
  %11 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %10, i64 10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !44
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !42
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !43
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %2
  %19 = load i64, ptr %2
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 3329), !dbg !42
  store ptr addrspace(1) %21, ptr %3
  br label %13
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
!42 = !DILocation(line: 0, column: 0, scope: !11)
!43 = !DILocation(line: 12, column: 15, scope: !11)
!44 = !DILocation(line: 14, column: 8, scope: !11)
