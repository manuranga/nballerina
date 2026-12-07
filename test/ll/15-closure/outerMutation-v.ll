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
  %val = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %res = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %35, label %15
15:
  store i64 10, ptr addrspace(1) %val
  %16 = load i64, ptr addrspace(1) %val
  store i64 %16, ptr %2
  %17 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !27
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 3
  %20 = getelementptr inbounds {ptr addrspace(1)}, ptr %19, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %20
  %21 = bitcast ptr @_Bi04root0 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 0
  store ptr %21, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 1
  store ptr @.anonFunction2, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 2
  store i64 1, ptr %24
  %25 = addrspacecast ptr %18 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 648518346341351429
  store ptr addrspace(1) %26, ptr %3
  %27 = load ptr addrspace(1), ptr %3
  %28 = call i64 @_B_runner(ptr addrspace(1) %27, i64 2), !dbg !28
  store i64 %28, ptr %4
  %29 = load i64, ptr %2
  %30 = load i64, ptr %4
  %31 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %29, i64 %30)
  %32 = extractvalue {i64, i1} %31, 1
  br i1 %32, label %63, label %37
33:
  %34 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !35
  unreachable
35:
  %36 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !25
  call void @_bal_panic(ptr addrspace(1) %36), !dbg !26
  unreachable
37:
  %38 = extractvalue {i64, i1} %31, 0
  store i64 %38, ptr %5
  %39 = load i64, ptr %5
  store i64 %39, ptr %res
  %40 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %41 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %42 = load ptr addrspace(1), ptr addrspace(1) %41, align 8
  %43 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %44 = load i64, ptr %res
  %45 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %44), !dbg !30
  %46 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %43, i64 0, i64 0
  store ptr addrspace(1) %45, ptr addrspace(1) %46
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  store i64 1, ptr addrspace(1) %47
  %48 = bitcast ptr addrspace(1) %40 to ptr addrspace(1)
  %49 = getelementptr i8, ptr addrspace(1) %48, i64 864691128455135236
  store ptr addrspace(1) %49, ptr %6
  %50 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %50), !dbg !31
  store ptr addrspace(1) null, ptr %7
  %51 = load i64, ptr addrspace(1) %val
  store i64 %51, ptr %8
  %52 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 3
  %54 = load ptr addrspace(1), ptr addrspace(1) %53, align 8
  %55 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %56 = load i64, ptr %8
  %57 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %56), !dbg !33
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 0
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 1
  store i64 1, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %9
  %62 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %62), !dbg !34
  store ptr addrspace(1) null, ptr %10
  ret void
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !25
  store ptr addrspace(1) %64, ptr %11
  br label %33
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
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !38
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !36
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !37
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  store i64 %21, ptr addrspace(1) %10
  ret i64 5
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !36
  store ptr addrspace(1) %23, ptr %4
  br label %15
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/outerMutation-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"runner", linkageName:"_B_runner", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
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
!27 = !DILocation(line: 10, column: 27, scope: !7)
!28 = !DILocation(line: 10, column: 20, scope: !7)
!29 = !DILocation(line: 14, column: 15, scope: !7)
!30 = !DILocation(line: 14, column: 15, scope: !7)
!31 = !DILocation(line: 14, column: 4, scope: !7)
!32 = !DILocation(line: 15, column: 15, scope: !7)
!33 = !DILocation(line: 15, column: 15, scope: !7)
!34 = !DILocation(line: 15, column: 4, scope: !7)
!35 = !DILocation(line: 16, column: 0, scope: !7)
!36 = !DILocation(line: 0, column: 0, scope: !9)
!37 = !DILocation(line: 10, column: 27, scope: !9)
!38 = !DILocation(line: 13, column: 4, scope: !9)
