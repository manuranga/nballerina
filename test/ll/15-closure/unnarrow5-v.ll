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
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !12
  unreachable
22:
  %23 = load ptr addrspace(1), ptr %f
  %24 = call i1 @_bal_function_is_closure(ptr addrspace(1) %23), !dbg !13
  %25 = call i1 @llvm.expect.i1(i1 %24, i1 0)
  br i1 %25, label %37, label %43
26:
  %27 = load i64, ptr %val
  %28 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %27), !dbg !16
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %28), !dbg !17
  %30 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !18
  %31 = getelementptr inbounds ptr addrspace(1), ptr %30, i64 0
  store ptr addrspace(1) %29, ptr %31
  %32 = load ptr addrspace(1), ptr %f
  %33 = call i1 @_bal_function_is_closure(ptr addrspace(1) %32), !dbg !19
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
  %42 = call i64 %41(ptr %39, i64 %40), !dbg !14
  store i64 %42, ptr %3
  br label %46
43:
  %44 = load i64, ptr %val
  %45 = call i64 %15(i64 %44), !dbg !15
  store i64 %45, ptr %3
  br label %46
46:
  br label %35
47:
  %48 = bitcast ptr %11 to ptr
  %49 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %48, i32 0, i32 3
  %50 = load ptr, ptr %16
  %51 = call ptr addrspace(1) %50(ptr %15, ptr %30, i64 1, i1 1, ptr %49), !dbg !20
  %52 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %51), !dbg !21
  store i64 %52, ptr %3
  br label %58
53:
  %54 = addrspacecast ptr addrspace(1) null to ptr
  %55 = load ptr, ptr %16
  %56 = call ptr addrspace(1) %55(ptr %15, ptr %30, i64 1, i1 0, ptr %54), !dbg !22
  %57 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %56), !dbg !23
  store i64 %57, ptr %3
  br label %58
58:
  br label %35
}
define void @_B04rootmain() !dbg !7 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !24
  %v1 = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %v1.1 = alloca i64
  %v1.2 = alloca i1
  %res = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %47, label %11
11:
  %12 = and i64 72057594037927935, 10
  %13 = or i64 2449958197289549824, %12
  %14 = getelementptr i8, ptr addrspace(1) null, i64 %13
  store ptr addrspace(1) %14, ptr addrspace(1) %v1
  %15 = load ptr addrspace(1), ptr addrspace(1) %v1
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = ptrtoint ptr %16 to i64
  %18 = and i64 %17, 2233785415175766016
  %19 = icmp eq i64 %18, 144115188075855872
  br i1 %19, label %20, label %39
20:
  %21 = load ptr addrspace(1), ptr addrspace(1) %v1
  %22 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %21), !dbg !27
  store i64 %22, ptr %v1.1
  %23 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !28
  %24 = addrspacecast ptr addrspace(1) %23 to ptr
  %25 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %24, i32 0, i32 3
  %26 = getelementptr inbounds {ptr addrspace(1)}, ptr %25, i32 0, i32 0
  store ptr addrspace(1) %v1, ptr %26
  %27 = bitcast ptr @_Bi04root0 to ptr
  %28 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %24, i32 0, i32 0
  store ptr %27, ptr %28
  %29 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %24, i32 0, i32 1
  store ptr @.anonFunction2, ptr %29
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %24, i32 0, i32 2
  store i64 1, ptr %30
  %31 = addrspacecast ptr %24 to ptr addrspace(1)
  %32 = getelementptr i8, ptr addrspace(1) %31, i64 648518346341351429
  store ptr addrspace(1) %32, ptr %2
  %33 = load ptr addrspace(1), ptr %2
  %34 = call i64 @_B_runner(ptr addrspace(1) %33, i64 2), !dbg !29
  store i64 %34, ptr %3
  %35 = load i64, ptr %v1.1
  %36 = load i64, ptr %3
  %37 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %35, i64 %36)
  %38 = extractvalue {i64, i1} %37, 1
  br i1 %38, label %63, label %49
39:
  %40 = load ptr addrspace(1), ptr addrspace(1) %v1
  %41 = addrspacecast ptr addrspace(1) %40 to ptr
  %42 = ptrtoint ptr %41 to i64
  %43 = trunc i64 %42 to i1
  store i1 %43, ptr %v1.2
  br label %44
44:
  ret void
45:
  %46 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %46), !dbg !33
  unreachable
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !25
  call void @_bal_panic(ptr addrspace(1) %48), !dbg !26
  unreachable
49:
  %50 = extractvalue {i64, i1} %37, 0
  store i64 %50, ptr %4
  %51 = load i64, ptr %4
  store i64 %51, ptr %res
  %52 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !30
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 3
  %54 = load ptr addrspace(1), ptr addrspace(1) %53, align 8
  %55 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %56 = load i64, ptr %res
  %57 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %56), !dbg !31
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 0
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 1
  store i64 1, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %5
  %62 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %62), !dbg !32
  store ptr addrspace(1) null, ptr %6
  br label %44
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !25
  store ptr addrspace(1) %64, ptr %7
  br label %45
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %a = alloca i64
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %12, label %6
6:
  store i64 %1, ptr %a
  %7 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %8 = load ptr addrspace(1), ptr addrspace(1) %7
  %9 = zext i1 1 to i64
  %10 = or i64 %9, 72057594037927936
  %11 = getelementptr i8, ptr addrspace(1) null, i64 %10
  store ptr addrspace(1) %11, ptr addrspace(1) %8
  ret i64 5
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !34
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !35
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/unnarrow5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"runner", linkageName:"_B_runner", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 4, column: 9, scope: !5)
!13 = !DILocation(line: 5, column: 11, scope: !5)
!14 = !DILocation(line: 5, column: 11, scope: !5)
!15 = !DILocation(line: 5, column: 11, scope: !5)
!16 = !DILocation(line: 5, column: 11, scope: !5)
!17 = !DILocation(line: 5, column: 11, scope: !5)
!18 = !DILocation(line: 5, column: 11, scope: !5)
!19 = !DILocation(line: 5, column: 11, scope: !5)
!20 = !DILocation(line: 5, column: 11, scope: !5)
!21 = !DILocation(line: 5, column: 11, scope: !5)
!22 = !DILocation(line: 5, column: 11, scope: !5)
!23 = !DILocation(line: 5, column: 11, scope: !5)
!24 = !DILocation(line: 8, column: 16, scope: !7)
!25 = !DILocation(line: 0, column: 0, scope: !7)
!26 = !DILocation(line: 8, column: 16, scope: !7)
!27 = !DILocation(line: 16, column: 5, scope: !7)
!28 = !DILocation(line: 11, column: 30, scope: !7)
!29 = !DILocation(line: 11, column: 23, scope: !7)
!30 = !DILocation(line: 15, column: 19, scope: !7)
!31 = !DILocation(line: 15, column: 19, scope: !7)
!32 = !DILocation(line: 15, column: 8, scope: !7)
!33 = !DILocation(line: 17, column: 0, scope: !7)
!34 = !DILocation(line: 0, column: 0, scope: !9)
!35 = !DILocation(line: 11, column: 30, scope: !9)
