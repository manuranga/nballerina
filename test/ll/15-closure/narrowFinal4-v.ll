@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang6stringlength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %y = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %34, label %9
9:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431789428), ptr addrspace(1) %y
  %10 = load ptr addrspace(1), ptr addrspace(1) %y
  %11 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %12 = addrspacecast ptr addrspace(1) %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 3
  %14 = getelementptr inbounds {ptr addrspace(1)}, ptr %13, i32 0, i32 0
  store ptr addrspace(1) %10, ptr %14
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
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !11
  unreachable
36:
  %37 = load ptr addrspace(1), ptr %f
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !13
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %62, label %67
40:
  %41 = zext i1 1 to i64
  %42 = or i64 %41, 72057594037927936
  %43 = getelementptr i8, ptr addrspace(1) null, i64 %42
  %44 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %43), !dbg !16
  %45 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !17
  %46 = getelementptr inbounds ptr addrspace(1), ptr %45, i64 0
  store ptr addrspace(1) %44, ptr %46
  %47 = load ptr addrspace(1), ptr %f
  %48 = call i1 @_bal_function_is_closure(ptr addrspace(1) %47), !dbg !18
  %49 = call i1 @llvm.expect.i1(i1 %48, i1 0)
  br i1 %49, label %70, label %76
50:
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i64, ptr %3
  %56 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %55), !dbg !24
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %4
  %61 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !25
  store ptr addrspace(1) null, ptr %5
  ret void
62:
  %63 = bitcast ptr %25 to ptr
  %64 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %63, i32 0, i32 3
  %65 = bitcast ptr %29 to ptr
  %66 = call i64 %65(ptr %64, i1 1), !dbg !14
  store i64 %66, ptr %3
  br label %69
67:
  %68 = call i64 %29(i1 1), !dbg !15
  store i64 %68, ptr %3
  br label %69
69:
  br label %50
70:
  %71 = bitcast ptr %25 to ptr
  %72 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %71, i32 0, i32 3
  %73 = load ptr, ptr %30
  %74 = call ptr addrspace(1) %73(ptr %29, ptr %45, i64 1, i1 1, ptr %72), !dbg !19
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !20
  store i64 %75, ptr %3
  br label %81
76:
  %77 = addrspacecast ptr addrspace(1) null to ptr
  %78 = load ptr, ptr %30
  %79 = call ptr addrspace(1) %78(ptr %29, ptr %45, i64 1, i1 0, ptr %77), !dbg !21
  %80 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %79), !dbg !22
  store i64 %80, ptr %3
  br label %81
81:
  br label %50
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i1 %1) !dbg !7 {
  %b = alloca i1
  %y = alloca ptr addrspace(1)
  %y.1 = alloca i64
  %y.2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %26, label %7
7:
  store i1 %1, ptr %b
  %8 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load ptr addrspace(1), ptr addrspace(1) %8
  store ptr addrspace(1) %9, ptr %y
  %10 = load i1, ptr %b
  br i1 %10, label %11, label %17
11:
  %12 = load ptr addrspace(1), ptr %y
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = ptrtoint ptr %13 to i64
  %15 = and i64 %14, 2233785415175766016
  %16 = icmp eq i64 %15, 144115188075855872
  br i1 %16, label %18, label %21
17:
  ret i64 -1
18:
  %19 = load ptr addrspace(1), ptr %y
  %20 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %19), !dbg !29
  store i64 %20, ptr %y.1
  ret i64 0
21:
  %22 = load ptr addrspace(1), ptr %y
  store ptr addrspace(1) %22, ptr %y.2
  %23 = load ptr addrspace(1), ptr %y.2
  %24 = call i64 @_Bb0m4lang6stringlength(ptr addrspace(1) %23), !dbg !28
  store i64 %24, ptr %3
  %25 = load i64, ptr %3
  ret i64 %25
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !26
  call void @_bal_panic(ptr addrspace(1) %27), !dbg !27
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowFinal4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 3, column: 16, scope: !5)
!10 = !DILocation(line: 0, column: 0, scope: !5)
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 5, column: 39, scope: !5)
!13 = !DILocation(line: 16, column: 15, scope: !5)
!14 = !DILocation(line: 16, column: 15, scope: !5)
!15 = !DILocation(line: 16, column: 15, scope: !5)
!16 = !DILocation(line: 16, column: 15, scope: !5)
!17 = !DILocation(line: 16, column: 15, scope: !5)
!18 = !DILocation(line: 16, column: 15, scope: !5)
!19 = !DILocation(line: 16, column: 15, scope: !5)
!20 = !DILocation(line: 16, column: 15, scope: !5)
!21 = !DILocation(line: 16, column: 15, scope: !5)
!22 = !DILocation(line: 16, column: 15, scope: !5)
!23 = !DILocation(line: 16, column: 15, scope: !5)
!24 = !DILocation(line: 16, column: 15, scope: !5)
!25 = !DILocation(line: 16, column: 4, scope: !5)
!26 = !DILocation(line: 0, column: 0, scope: !7)
!27 = !DILocation(line: 5, column: 39, scope: !7)
!28 = !DILocation(line: 14, column: 17, scope: !7)
!29 = !DILocation(line: 14, column: 8, scope: !7)
