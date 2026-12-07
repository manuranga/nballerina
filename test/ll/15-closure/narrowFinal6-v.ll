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
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang6stringlength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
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
  %11 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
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
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !13
  unreachable
36:
  %37 = load ptr addrspace(1), ptr %f
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !15
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %57, label %62
40:
  %41 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !18
  %42 = load ptr addrspace(1), ptr %f
  %43 = call i1 @_bal_function_is_closure(ptr addrspace(1) %42), !dbg !19
  %44 = call i1 @llvm.expect.i1(i1 %43, i1 0)
  br i1 %44, label %65, label %71
45:
  %46 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %48 = load ptr addrspace(1), ptr addrspace(1) %47, align 8
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = load i64, ptr %3
  %51 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %50), !dbg !25
  %52 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %49, i64 0, i64 0
  store ptr addrspace(1) %51, ptr addrspace(1) %52
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  store i64 1, ptr addrspace(1) %53
  %54 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %55 = getelementptr i8, ptr addrspace(1) %54, i64 864691128455135236
  store ptr addrspace(1) %55, ptr %4
  %56 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %56), !dbg !26
  store ptr addrspace(1) null, ptr %5
  ret void
57:
  %58 = bitcast ptr %25 to ptr
  %59 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %58, i32 0, i32 3
  %60 = bitcast ptr %29 to ptr
  %61 = call i64 %60(ptr %59), !dbg !16
  store i64 %61, ptr %3
  br label %64
62:
  %63 = call i64 %29(), !dbg !17
  store i64 %63, ptr %3
  br label %64
64:
  br label %45
65:
  %66 = bitcast ptr %25 to ptr
  %67 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %66, i32 0, i32 3
  %68 = load ptr, ptr %30
  %69 = call ptr addrspace(1) %68(ptr %29, ptr %41, i64 0, i1 1, ptr %67), !dbg !20
  %70 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %69), !dbg !21
  store i64 %70, ptr %3
  br label %76
71:
  %72 = addrspacecast ptr addrspace(1) null to ptr
  %73 = load ptr, ptr %30
  %74 = call ptr addrspace(1) %73(ptr %29, ptr %41, i64 0, i1 0, ptr %72), !dbg !22
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !23
  store i64 %75, ptr %3
  br label %76
76:
  br label %45
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %y = alloca ptr addrspace(1)
  %y.1 = alloca ptr addrspace(1)
  %y.2 = alloca i64
  %g = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %44, label %7
7:
  %8 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load ptr addrspace(1), ptr addrspace(1) %8
  store ptr addrspace(1) %9, ptr %y
  %10 = load ptr addrspace(1), ptr %y
  %11 = addrspacecast ptr addrspace(1) %10 to ptr
  %12 = ptrtoint ptr %11 to i64
  %13 = and i64 %12, 2233785415175766016
  %14 = icmp eq i64 %13, 360287970189639680
  br i1 %14, label %15, label %41
15:
  %16 = load ptr addrspace(1), ptr %y
  store ptr addrspace(1) %16, ptr %y.1
  %17 = load ptr addrspace(1), ptr %y.1
  %18 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !30
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 3
  %21 = getelementptr inbounds {ptr addrspace(1)}, ptr %20, i32 0, i32 0
  store ptr addrspace(1) %17, ptr %21
  %22 = bitcast ptr @_Bi04root0 to ptr
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 0
  store ptr %22, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 1
  store ptr @.anonFunction2, ptr %24
  %25 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 2
  store i64 1, ptr %25
  %26 = addrspacecast ptr %19 to ptr addrspace(1)
  %27 = getelementptr i8, ptr addrspace(1) %26, i64 648518346341351429
  store ptr addrspace(1) %27, ptr %2
  %28 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %28, ptr %g
  %29 = load ptr addrspace(1), ptr %g
  %30 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %31 = addrspacecast ptr addrspace(1) %30 to ptr
  %32 = bitcast ptr %31 to ptr
  %33 = getelementptr inbounds {ptr, ptr}, ptr %32, i32 0, i32 0
  %34 = load ptr, ptr %33
  %35 = getelementptr inbounds {ptr, ptr}, ptr %32, i32 0, i32 1
  %36 = load ptr, ptr %35
  %37 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %34, i32 0, i32 1
  %38 = load ptr addrspace(1), ptr %g
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %38, i64 4)
  %40 = icmp ne ptr addrspace(1) %39, null
  br i1 %40, label %46, label %50
41:
  %42 = load ptr addrspace(1), ptr %y
  %43 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %42), !dbg !29
  store i64 %43, ptr %y.2
  ret i64 0
44:
  %45 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %45), !dbg !28
  unreachable
46:
  %47 = load ptr addrspace(1), ptr %g
  %48 = call i1 @_bal_function_is_closure(ptr addrspace(1) %47), !dbg !31
  %49 = call i1 @llvm.expect.i1(i1 %48, i1 0)
  br i1 %49, label %57, label %62
50:
  %51 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !34
  %52 = load ptr addrspace(1), ptr %g
  %53 = call i1 @_bal_function_is_closure(ptr addrspace(1) %52), !dbg !35
  %54 = call i1 @llvm.expect.i1(i1 %53, i1 0)
  br i1 %54, label %65, label %71
55:
  %56 = load i64, ptr %3
  ret i64 %56
57:
  %58 = bitcast ptr %32 to ptr
  %59 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %58, i32 0, i32 3
  %60 = bitcast ptr %36 to ptr
  %61 = call i64 %60(ptr %59), !dbg !32
  store i64 %61, ptr %3
  br label %64
62:
  %63 = call i64 %36(), !dbg !33
  store i64 %63, ptr %3
  br label %64
64:
  br label %55
65:
  %66 = bitcast ptr %32 to ptr
  %67 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %66, i32 0, i32 3
  %68 = load ptr, ptr %37
  %69 = call ptr addrspace(1) %68(ptr %36, ptr %51, i64 0, i1 1, ptr %67), !dbg !36
  %70 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %69), !dbg !37
  store i64 %70, ptr %3
  br label %76
71:
  %72 = addrspacecast ptr addrspace(1) null to ptr
  %73 = load ptr, ptr %37
  %74 = call ptr addrspace(1) %73(ptr %36, ptr %51, i64 0, i1 0, ptr %72), !dbg !38
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !39
  store i64 %75, ptr %3
  br label %76
76:
  br label %55
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0) !dbg !9 {
  %y = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %12, label %6
6:
  %7 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %8 = load ptr addrspace(1), ptr addrspace(1) %7
  store ptr addrspace(1) %8, ptr %y
  %9 = load ptr addrspace(1), ptr %y
  %10 = call i64 @_Bb0m4lang6stringlength(ptr addrspace(1) %9), !dbg !42
  store i64 %10, ptr %2
  %11 = load i64, ptr %2
  ret i64 %11
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !40
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !41
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowFinal6-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 3, column: 16, scope: !5)
!14 = !DILocation(line: 5, column: 32, scope: !5)
!15 = !DILocation(line: 14, column: 15, scope: !5)
!16 = !DILocation(line: 14, column: 15, scope: !5)
!17 = !DILocation(line: 14, column: 15, scope: !5)
!18 = !DILocation(line: 14, column: 15, scope: !5)
!19 = !DILocation(line: 14, column: 15, scope: !5)
!20 = !DILocation(line: 14, column: 15, scope: !5)
!21 = !DILocation(line: 14, column: 15, scope: !5)
!22 = !DILocation(line: 14, column: 15, scope: !5)
!23 = !DILocation(line: 14, column: 15, scope: !5)
!24 = !DILocation(line: 14, column: 15, scope: !5)
!25 = !DILocation(line: 14, column: 15, scope: !5)
!26 = !DILocation(line: 14, column: 4, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 5, column: 32, scope: !7)
!29 = !DILocation(line: 6, column: 13, scope: !7)
!30 = !DILocation(line: 7, column: 40, scope: !7)
!31 = !DILocation(line: 10, column: 19, scope: !7)
!32 = !DILocation(line: 10, column: 19, scope: !7)
!33 = !DILocation(line: 10, column: 19, scope: !7)
!34 = !DILocation(line: 10, column: 19, scope: !7)
!35 = !DILocation(line: 10, column: 19, scope: !7)
!36 = !DILocation(line: 10, column: 19, scope: !7)
!37 = !DILocation(line: 10, column: 19, scope: !7)
!38 = !DILocation(line: 10, column: 19, scope: !7)
!39 = !DILocation(line: 10, column: 19, scope: !7)
!40 = !DILocation(line: 0, column: 0, scope: !9)
!41 = !DILocation(line: 7, column: 40, scope: !9)
!42 = !DILocation(line: 8, column: 25, scope: !9)
