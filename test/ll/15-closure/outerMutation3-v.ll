@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define internal i64 @_B_runner(ptr addrspace(1) %0, i64 %1) !dbg !5 {
  %f = alloca ptr addrspace(1)
  %val = alloca i64
  %3 = alloca i64
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
7:
  store ptr addrspace(1) %0, ptr %f
  store i64 %1, ptr %val
  %8 = load ptr addrspace(1), ptr %f
  %9 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %8, i64 72057594037927928)
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = bitcast ptr %10 to ptr
  %12 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12
  %14 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 1
  %15 = load ptr, ptr %14
  %16 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %13, i32 0, i32 1
  %17 = load ptr addrspace(1), ptr %f
  %18 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %17, i64 4)
  %19 = icmp ne ptr addrspace(1) %18, null
  br i1 %19, label %22, label %26
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !14
  unreachable
22:
  %23 = load ptr addrspace(1), ptr %f
  %24 = call i1 @_bal_function_is_closure(ptr addrspace(1) %23), !dbg !15
  %25 = call i1 @llvm.expect.i1(i1 %24, i1 0)
  br i1 %25, label %37, label %43
26:
  %27 = load i64, ptr %val
  %28 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %27), !dbg !18
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %28), !dbg !19
  %30 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %31 = getelementptr inbounds ptr addrspace(1), ptr %30, i64 0
  store ptr addrspace(1) %29, ptr %31
  %32 = load ptr addrspace(1), ptr %f
  %33 = call i1 @_bal_function_is_closure(ptr addrspace(1) %32), !dbg !21
  %34 = call i1 @llvm.expect.i1(i1 %33, i1 0)
  br i1 %34, label %47, label %53
35:
  %36 = load i64, ptr %3
  ret i64 %36
37:
  %38 = bitcast ptr %11 to ptr
  %39 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %38, i32 0, i32 3
  %40 = load i64, ptr %val
  %41 = bitcast ptr %15 to ptr
  %42 = call i64 %41(ptr %39, i64 %40), !dbg !16
  store i64 %42, ptr %3
  br label %46
43:
  %44 = load i64, ptr %val
  %45 = call i64 %15(i64 %44), !dbg !17
  store i64 %45, ptr %3
  br label %46
46:
  br label %35
47:
  %48 = bitcast ptr %11 to ptr
  %49 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %48, i32 0, i32 3
  %50 = load ptr, ptr %16
  %51 = call ptr addrspace(1) %50(ptr %15, ptr %30, i64 1, i1 1, ptr %49), !dbg !22
  %52 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %51), !dbg !23
  store i64 %52, ptr %3
  br label %58
53:
  %54 = addrspacecast ptr addrspace(1) null to ptr
  %55 = load ptr, ptr %16
  %56 = call ptr addrspace(1) %55(ptr %15, ptr %30, i64 1, i1 0, ptr %54), !dbg !24
  %57 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %56), !dbg !25
  store i64 %57, ptr %3
  br label %58
58:
  br label %35
}
define void @_B04rootmain() !dbg !7 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !26
  %v1 = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !27
  %v2 = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %res = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca i64
  %13 = alloca i64
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i64
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca i64
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca i8
  %24 = load ptr, ptr @_bal_stack_guard
  %25 = icmp ult ptr %23, %24
  br i1 %25, label %46, label %26
26:
  store i64 10, ptr addrspace(1) %v1
  store i64 20, ptr addrspace(1) %v2
  %27 = load i64, ptr addrspace(1) %v1
  store i64 %27, ptr %3
  %28 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !30
  %29 = addrspacecast ptr addrspace(1) %28 to ptr
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 3
  %31 = getelementptr inbounds {ptr addrspace(1)}, ptr %30, i32 0, i32 0
  store ptr addrspace(1) %v1, ptr %31
  %32 = bitcast ptr @_Bi04root0 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 0
  store ptr %32, ptr %33
  %34 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 1
  store ptr @.anonFunction2, ptr %34
  %35 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 2
  store i64 1, ptr %35
  %36 = addrspacecast ptr %29 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 648518346341351429
  store ptr addrspace(1) %37, ptr %4
  %38 = load ptr addrspace(1), ptr %4
  %39 = call i64 @_B_runner(ptr addrspace(1) %38, i64 2), !dbg !31
  store i64 %39, ptr %5
  %40 = load i64, ptr %3
  %41 = load i64, ptr %5
  %42 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %40, i64 %41)
  %43 = extractvalue {i64, i1} %42, 1
  br i1 %43, label %55, label %48
44:
  %45 = load ptr addrspace(1), ptr %22
  call void @_bal_panic(ptr addrspace(1) %45), !dbg !43
  unreachable
46:
  %47 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %47), !dbg !29
  unreachable
48:
  %49 = extractvalue {i64, i1} %42, 0
  store i64 %49, ptr %6
  %50 = load i64, ptr addrspace(1) %v1
  store i64 %50, ptr %7
  %51 = load i64, ptr %6
  %52 = load i64, ptr %7
  %53 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %51, i64 %52)
  %54 = extractvalue {i64, i1} %53, 1
  br i1 %54, label %64, label %57
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !28
  store ptr addrspace(1) %56, ptr %22
  br label %44
57:
  %58 = extractvalue {i64, i1} %53, 0
  store i64 %58, ptr %8
  %59 = load i64, ptr addrspace(1) %v2
  store i64 %59, ptr %9
  %60 = load i64, ptr %8
  %61 = load i64, ptr %9
  %62 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %60, i64 %61)
  %63 = extractvalue {i64, i1} %62, 1
  br i1 %63, label %85, label %66
64:
  %65 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !28
  store ptr addrspace(1) %65, ptr %22
  br label %44
66:
  %67 = extractvalue {i64, i1} %62, 0
  store i64 %67, ptr %10
  %68 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !32
  %69 = addrspacecast ptr addrspace(1) %68 to ptr
  %70 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %69, i32 0, i32 3
  %71 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %70, i32 0, i32 0
  store ptr addrspace(1) %v2, ptr %71
  %72 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %70, i32 0, i32 1
  store ptr addrspace(1) %v1, ptr %72
  %73 = bitcast ptr @_Bi04root0 to ptr
  %74 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %69, i32 0, i32 0
  store ptr %73, ptr %74
  %75 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %69, i32 0, i32 1
  store ptr @.anonFunction3, ptr %75
  %76 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %69, i32 0, i32 2
  store i64 2, ptr %76
  %77 = addrspacecast ptr %69 to ptr addrspace(1)
  %78 = getelementptr i8, ptr addrspace(1) %77, i64 648518346341351429
  store ptr addrspace(1) %78, ptr %11
  %79 = load ptr addrspace(1), ptr %11
  %80 = call i64 @_B_runner(ptr addrspace(1) %79, i64 2), !dbg !33
  store i64 %80, ptr %12
  %81 = load i64, ptr %10
  %82 = load i64, ptr %12
  %83 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %81, i64 %82)
  %84 = extractvalue {i64, i1} %83, 1
  br i1 %84, label %125, label %87
85:
  %86 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !28
  store ptr addrspace(1) %86, ptr %22
  br label %44
87:
  %88 = extractvalue {i64, i1} %83, 0
  store i64 %88, ptr %13
  %89 = load i64, ptr %13
  store i64 %89, ptr %res
  %90 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !34
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 3
  %92 = load ptr addrspace(1), ptr addrspace(1) %91, align 8
  %93 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %94 = load i64, ptr %res
  %95 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %94), !dbg !35
  %96 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %93, i64 0, i64 0
  store ptr addrspace(1) %95, ptr addrspace(1) %96
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 1
  store i64 1, ptr addrspace(1) %97
  %98 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %99 = getelementptr i8, ptr addrspace(1) %98, i64 864691128455135236
  store ptr addrspace(1) %99, ptr %14
  %100 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %100), !dbg !36
  store ptr addrspace(1) null, ptr %15
  %101 = load i64, ptr addrspace(1) %v1
  store i64 %101, ptr %16
  %102 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !37
  %103 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 3
  %104 = load ptr addrspace(1), ptr addrspace(1) %103, align 8
  %105 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %106 = load i64, ptr %16
  %107 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %106), !dbg !38
  %108 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %105, i64 0, i64 0
  store ptr addrspace(1) %107, ptr addrspace(1) %108
  %109 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 1
  store i64 1, ptr addrspace(1) %109
  %110 = bitcast ptr addrspace(1) %102 to ptr addrspace(1)
  %111 = getelementptr i8, ptr addrspace(1) %110, i64 864691128455135236
  store ptr addrspace(1) %111, ptr %17
  %112 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %112), !dbg !39
  store ptr addrspace(1) null, ptr %18
  %113 = load i64, ptr addrspace(1) %v2
  store i64 %113, ptr %19
  %114 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %115 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 3
  %116 = load ptr addrspace(1), ptr addrspace(1) %115, align 8
  %117 = bitcast ptr addrspace(1) %116 to ptr addrspace(1)
  %118 = load i64, ptr %19
  %119 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %118), !dbg !41
  %120 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %117, i64 0, i64 0
  store ptr addrspace(1) %119, ptr addrspace(1) %120
  %121 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 1
  store i64 1, ptr addrspace(1) %121
  %122 = bitcast ptr addrspace(1) %114 to ptr addrspace(1)
  %123 = getelementptr i8, ptr addrspace(1) %122, i64 864691128455135236
  store ptr addrspace(1) %123, ptr %20
  %124 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %124), !dbg !42
  store ptr addrspace(1) null, ptr %21
  ret void
125:
  %126 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !28
  store ptr addrspace(1) %126, ptr %22
  br label %44
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %a = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %17, label %8
8:
  store i64 %1, ptr %a
  %9 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = load i64, ptr addrspace(1) %10
  %12 = load i64, ptr %a
  %13 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %11, i64 %12)
  %14 = extractvalue {i64, i1} %13, 1
  br i1 %14, label %22, label %19
15:
  %16 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !46
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !45
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  store i64 %21, ptr addrspace(1) %10
  ret i64 5
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !44
  store ptr addrspace(1) %23, ptr %4
  br label %15
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %21, label %9
9:
  store i64 %1, ptr %b
  %10 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load ptr addrspace(1), ptr addrspace(1) %10
  %12 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %13 = load ptr addrspace(1), ptr addrspace(1) %12
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %3
  %15 = load i64, ptr addrspace(1) %11
  %16 = load i64, ptr %3
  %17 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %15, i64 %16)
  %18 = extractvalue {i64, i1} %17, 1
  br i1 %18, label %26, label %23
19:
  %20 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !49
  unreachable
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !47
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !48
  unreachable
23:
  %24 = extractvalue {i64, i1} %17, 0
  store i64 %24, ptr %4
  %25 = load i64, ptr %4
  store i64 %25, ptr addrspace(1) %11
  ret i64 0
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !47
  store ptr addrspace(1) %27, ptr %5
  br label %19
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/outerMutation3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"runner", linkageName:"_B_runner", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 4, column: 9, scope: !5)
!15 = !DILocation(line: 5, column: 11, scope: !5)
!16 = !DILocation(line: 5, column: 11, scope: !5)
!17 = !DILocation(line: 5, column: 11, scope: !5)
!18 = !DILocation(line: 5, column: 11, scope: !5)
!19 = !DILocation(line: 5, column: 11, scope: !5)
!20 = !DILocation(line: 5, column: 11, scope: !5)
!21 = !DILocation(line: 5, column: 11, scope: !5)
!22 = !DILocation(line: 5, column: 11, scope: !5)
!23 = !DILocation(line: 5, column: 11, scope: !5)
!24 = !DILocation(line: 5, column: 11, scope: !5)
!25 = !DILocation(line: 5, column: 11, scope: !5)
!26 = !DILocation(line: 8, column: 16, scope: !7)
!27 = !DILocation(line: 8, column: 16, scope: !7)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 8, column: 16, scope: !7)
!30 = !DILocation(line: 11, column: 26, scope: !7)
!31 = !DILocation(line: 11, column: 19, scope: !7)
!32 = !DILocation(line: 14, column: 29, scope: !7)
!33 = !DILocation(line: 14, column: 22, scope: !7)
!34 = !DILocation(line: 18, column: 15, scope: !7)
!35 = !DILocation(line: 18, column: 15, scope: !7)
!36 = !DILocation(line: 18, column: 4, scope: !7)
!37 = !DILocation(line: 19, column: 15, scope: !7)
!38 = !DILocation(line: 19, column: 15, scope: !7)
!39 = !DILocation(line: 19, column: 4, scope: !7)
!40 = !DILocation(line: 20, column: 15, scope: !7)
!41 = !DILocation(line: 20, column: 15, scope: !7)
!42 = !DILocation(line: 20, column: 4, scope: !7)
!43 = !DILocation(line: 21, column: 0, scope: !7)
!44 = !DILocation(line: 0, column: 0, scope: !9)
!45 = !DILocation(line: 11, column: 26, scope: !9)
!46 = !DILocation(line: 14, column: 4, scope: !9)
!47 = !DILocation(line: 0, column: 0, scope: !11)
!48 = !DILocation(line: 14, column: 29, scope: !11)
!49 = !DILocation(line: 17, column: 4, scope: !11)
