@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @.anonFunction1}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %foo = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %bar = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %34, label %9
9:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) %foo
  %10 = load ptr addrspace(1), ptr addrspace(1) %foo
  %11 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %12 = addrspacecast ptr addrspace(1) %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 3
  %14 = getelementptr inbounds {ptr addrspace(1)}, ptr %13, i32 0, i32 0
  store ptr addrspace(1) %10, ptr %14
  %15 = bitcast ptr @_Bi04root0 to ptr
  %16 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 0
  store ptr %15, ptr %16
  %17 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 1
  store ptr @.anonFunction2, ptr %17
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %12, i32 0, i32 2
  store i64 1, ptr %18
  %19 = addrspacecast ptr %12 to ptr addrspace(1)
  %20 = getelementptr i8, ptr addrspace(1) %19, i64 648518346341351429
  store ptr addrspace(1) %20, ptr %2
  %21 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %21, ptr %bar
  %22 = load ptr addrspace(1), ptr %bar
  %23 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %22, i64 72057594037927928)
  %24 = addrspacecast ptr addrspace(1) %23 to ptr
  %25 = bitcast ptr %24 to ptr
  %26 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26
  %28 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 1
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr addrspace(1), ptr %bar
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 4)
  %33 = icmp ne ptr addrspace(1) %32, null
  br i1 %33, label %36, label %40
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !13
  unreachable
36:
  %37 = load ptr addrspace(1), ptr %bar
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !15
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %62, label %67
40:
  %41 = and i64 72057594037927935, 5
  %42 = or i64 2449958197289549824, %41
  %43 = getelementptr i8, ptr addrspace(1) null, i64 %42
  %44 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %43), !dbg !18
  %45 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !19
  %46 = getelementptr inbounds ptr addrspace(1), ptr %45, i64 0
  store ptr addrspace(1) %44, ptr %46
  %47 = load ptr addrspace(1), ptr %bar
  %48 = call i1 @_bal_function_is_closure(ptr addrspace(1) %47), !dbg !20
  %49 = call i1 @llvm.expect.i1(i1 %48, i1 0)
  br i1 %49, label %70, label %76
50:
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i64, ptr %3
  %56 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %55), !dbg !26
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %4
  %61 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !27
  store ptr addrspace(1) null, ptr %5
  ret void
62:
  %63 = bitcast ptr %25 to ptr
  %64 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %63, i32 0, i32 3
  %65 = bitcast ptr %29 to ptr
  %66 = call i64 %65(ptr %64, i64 5), !dbg !16
  store i64 %66, ptr %3
  br label %69
67:
  %68 = call i64 %29(i64 5), !dbg !17
  store i64 %68, ptr %3
  br label %69
69:
  br label %50
70:
  %71 = bitcast ptr %25 to ptr
  %72 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %71, i32 0, i32 3
  %73 = load ptr, ptr %30
  %74 = call ptr addrspace(1) %73(ptr %29, ptr %45, i64 1, i1 1, ptr %72), !dbg !21
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !22
  store i64 %75, ptr %3
  br label %81
76:
  %77 = addrspacecast ptr addrspace(1) null to ptr
  %78 = load ptr, ptr %30
  %79 = call ptr addrspace(1) %78(ptr %29, ptr %45, i64 1, i1 0, ptr %77), !dbg !23
  %80 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %79), !dbg !24
  store i64 %80, ptr %3
  br label %81
81:
  br label %50
}
define internal i64 @.anonFunction1(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %a
  %8 = load i64, ptr %a
  %9 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %8, i64 2)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !30
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !29
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !28
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %a = alloca i64
  %foo = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %26, label %9
9:
  store i64 %1, ptr %a
  %10 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load ptr addrspace(1), ptr addrspace(1) %10
  store ptr addrspace(1) %11, ptr %foo
  %12 = load ptr addrspace(1), ptr %foo
  %13 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %12, i64 72057594037927928)
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = bitcast ptr %14 to ptr
  %16 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 0
  %17 = load ptr, ptr %16
  %18 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 1
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %17, i32 0, i32 1
  %21 = load ptr addrspace(1), ptr %foo
  %22 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %21, i64 4)
  %23 = icmp ne ptr addrspace(1) %22, null
  br i1 %23, label %28, label %32
24:
  %25 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %25), !dbg !44
  unreachable
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %27), !dbg !32
  unreachable
28:
  %29 = load ptr addrspace(1), ptr %foo
  %30 = call i1 @_bal_function_is_closure(ptr addrspace(1) %29), !dbg !33
  %31 = call i1 @llvm.expect.i1(i1 %30, i1 0)
  br i1 %31, label %45, label %51
32:
  %33 = load i64, ptr %a
  %34 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %33), !dbg !36
  %35 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %34), !dbg !37
  %36 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !38
  %37 = getelementptr inbounds ptr addrspace(1), ptr %36, i64 0
  store ptr addrspace(1) %35, ptr %37
  %38 = load ptr addrspace(1), ptr %foo
  %39 = call i1 @_bal_function_is_closure(ptr addrspace(1) %38), !dbg !39
  %40 = call i1 @llvm.expect.i1(i1 %39, i1 0)
  br i1 %40, label %55, label %61
41:
  %42 = load i64, ptr %3
  %43 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %42, i64 2)
  %44 = extractvalue {i64, i1} %43, 1
  br i1 %44, label %70, label %67
45:
  %46 = bitcast ptr %15 to ptr
  %47 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %46, i32 0, i32 3
  %48 = load i64, ptr %a
  %49 = bitcast ptr %19 to ptr
  %50 = call i64 %49(ptr %47, i64 %48), !dbg !34
  store i64 %50, ptr %3
  br label %54
51:
  %52 = load i64, ptr %a
  %53 = call i64 %19(i64 %52), !dbg !35
  store i64 %53, ptr %3
  br label %54
54:
  br label %41
55:
  %56 = bitcast ptr %15 to ptr
  %57 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %56, i32 0, i32 3
  %58 = load ptr, ptr %20
  %59 = call ptr addrspace(1) %58(ptr %19, ptr %36, i64 1, i1 1, ptr %57), !dbg !40
  %60 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %59), !dbg !41
  store i64 %60, ptr %3
  br label %66
61:
  %62 = addrspacecast ptr addrspace(1) null to ptr
  %63 = load ptr, ptr %20
  %64 = call ptr addrspace(1) %63(ptr %19, ptr %36, i64 1, i1 0, ptr %62), !dbg !42
  %65 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %64), !dbg !43
  store i64 %65, ptr %3
  br label %66
66:
  br label %41
67:
  %68 = extractvalue {i64, i1} %43, 0
  store i64 %68, ptr %4
  %69 = load i64, ptr %4
  ret i64 %69
70:
  %71 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !31
  store ptr addrspace(1) %71, ptr %5
  br label %24
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/func-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 4, column: 16, scope: !5)
!14 = !DILocation(line: 8, column: 12, scope: !5)
!15 = !DILocation(line: 11, column: 15, scope: !5)
!16 = !DILocation(line: 11, column: 15, scope: !5)
!17 = !DILocation(line: 11, column: 15, scope: !5)
!18 = !DILocation(line: 11, column: 15, scope: !5)
!19 = !DILocation(line: 11, column: 15, scope: !5)
!20 = !DILocation(line: 11, column: 15, scope: !5)
!21 = !DILocation(line: 11, column: 15, scope: !5)
!22 = !DILocation(line: 11, column: 15, scope: !5)
!23 = !DILocation(line: 11, column: 15, scope: !5)
!24 = !DILocation(line: 11, column: 15, scope: !5)
!25 = !DILocation(line: 11, column: 15, scope: !5)
!26 = !DILocation(line: 11, column: 15, scope: !5)
!27 = !DILocation(line: 11, column: 4, scope: !5)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 5, column: 12, scope: !7)
!30 = !DILocation(line: 7, column: 4, scope: !7)
!31 = !DILocation(line: 0, column: 0, scope: !9)
!32 = !DILocation(line: 8, column: 12, scope: !9)
!33 = !DILocation(line: 9, column: 15, scope: !9)
!34 = !DILocation(line: 9, column: 15, scope: !9)
!35 = !DILocation(line: 9, column: 15, scope: !9)
!36 = !DILocation(line: 9, column: 15, scope: !9)
!37 = !DILocation(line: 9, column: 15, scope: !9)
!38 = !DILocation(line: 9, column: 15, scope: !9)
!39 = !DILocation(line: 9, column: 15, scope: !9)
!40 = !DILocation(line: 9, column: 15, scope: !9)
!41 = !DILocation(line: 9, column: 15, scope: !9)
!42 = !DILocation(line: 9, column: 15, scope: !9)
!43 = !DILocation(line: 9, column: 15, scope: !9)
!44 = !DILocation(line: 10, column: 4, scope: !9)
