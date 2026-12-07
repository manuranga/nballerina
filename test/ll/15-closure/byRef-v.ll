@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %c = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %30, label %12
12:
  store i64 5, ptr addrspace(1) %a
  %13 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %14, i32 0, i32 3
  %16 = getelementptr inbounds {ptr addrspace(1)}, ptr %15, i32 0, i32 0
  store ptr addrspace(1) %a, ptr %16
  %17 = bitcast ptr @_Bi04root0 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %14, i32 0, i32 0
  store ptr %17, ptr %18
  %19 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %14, i32 0, i32 1
  store ptr @.anonFunction1, ptr %19
  %20 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %14, i32 0, i32 2
  store i64 1, ptr %20
  %21 = addrspacecast ptr %14 to ptr addrspace(1)
  %22 = getelementptr i8, ptr addrspace(1) %21, i64 648518346341351429
  store ptr addrspace(1) %22, ptr %2
  %23 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %23, ptr %f
  store i64 10, ptr addrspace(1) %a
  %24 = load i64, ptr addrspace(1) %a
  store i64 %24, ptr %3
  %25 = load i64, ptr %3
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %25, i64 5)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %47, label %32
28:
  %29 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !27
  unreachable
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !11
  unreachable
32:
  %33 = extractvalue {i64, i1} %26, 0
  store i64 %33, ptr %4
  %34 = load i64, ptr %4
  store i64 %34, ptr %b
  %35 = load ptr addrspace(1), ptr %f
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 72057594037927928)
  %37 = addrspacecast ptr addrspace(1) %36 to ptr
  %38 = bitcast ptr %37 to ptr
  %39 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 0
  %40 = load ptr, ptr %39
  %41 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 1
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr addrspace(1), ptr %f
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %53
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !10
  store ptr addrspace(1) %48, ptr %8
  br label %28
49:
  %50 = load ptr addrspace(1), ptr %f
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !13
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %75, label %81
53:
  %54 = load i64, ptr %b
  %55 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %54), !dbg !16
  %56 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %55), !dbg !17
  %57 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !18
  %58 = getelementptr inbounds ptr addrspace(1), ptr %57, i64 0
  store ptr addrspace(1) %56, ptr %58
  %59 = load ptr addrspace(1), ptr %f
  %60 = call i1 @_bal_function_is_closure(ptr addrspace(1) %59), !dbg !19
  %61 = call i1 @llvm.expect.i1(i1 %60, i1 0)
  br i1 %61, label %85, label %91
62:
  %63 = load i64, ptr %5
  store i64 %63, ptr %c
  %64 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %65 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 3
  %66 = load ptr addrspace(1), ptr addrspace(1) %65, align 8
  %67 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %68 = load i64, ptr %c
  %69 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %68), !dbg !25
  %70 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %67, i64 0, i64 0
  store ptr addrspace(1) %69, ptr addrspace(1) %70
  %71 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 1
  store i64 1, ptr addrspace(1) %71
  %72 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %73 = getelementptr i8, ptr addrspace(1) %72, i64 864691128455135236
  store ptr addrspace(1) %73, ptr %6
  %74 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %74), !dbg !26
  store ptr addrspace(1) null, ptr %7
  ret void
75:
  %76 = bitcast ptr %38 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = load i64, ptr %b
  %79 = bitcast ptr %42 to ptr
  %80 = call i64 %79(ptr %77, i64 %78), !dbg !14
  store i64 %80, ptr %5
  br label %84
81:
  %82 = load i64, ptr %b
  %83 = call i64 %42(i64 %82), !dbg !15
  store i64 %83, ptr %5
  br label %84
84:
  br label %62
85:
  %86 = bitcast ptr %38 to ptr
  %87 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %86, i32 0, i32 3
  %88 = load ptr, ptr %43
  %89 = call ptr addrspace(1) %88(ptr %42, ptr %57, i64 1, i1 1, ptr %87), !dbg !20
  %90 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %89), !dbg !21
  store i64 %90, ptr %5
  br label %96
91:
  %92 = addrspacecast ptr addrspace(1) null to ptr
  %93 = load ptr, ptr %43
  %94 = call ptr addrspace(1) %93(ptr %42, ptr %57, i64 1, i1 0, ptr %92), !dbg !22
  %95 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %94), !dbg !23
  store i64 %95, ptr %5
  br label %96
96:
  br label %62
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %19, label %9
9:
  store i64 %1, ptr %x
  %10 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load ptr addrspace(1), ptr addrspace(1) %10
  %12 = load i64, ptr addrspace(1) %11
  store i64 %12, ptr %3
  %13 = load i64, ptr %x
  %14 = load i64, ptr %3
  %15 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 %14)
  %16 = extractvalue {i64, i1} %15, 1
  br i1 %16, label %24, label %21
17:
  %18 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !30
  unreachable
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !29
  unreachable
21:
  %22 = extractvalue {i64, i1} %15, 0
  store i64 %22, ptr %4
  %23 = load i64, ptr %4
  ret i64 %23
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !28
  store ptr addrspace(1) %25, ptr %5
  br label %17
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/byRef-v.bal", directory:".")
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
!12 = !DILocation(line: 5, column: 34, scope: !5)
!13 = !DILocation(line: 10, column: 12, scope: !5)
!14 = !DILocation(line: 10, column: 12, scope: !5)
!15 = !DILocation(line: 10, column: 12, scope: !5)
!16 = !DILocation(line: 10, column: 12, scope: !5)
!17 = !DILocation(line: 10, column: 12, scope: !5)
!18 = !DILocation(line: 10, column: 12, scope: !5)
!19 = !DILocation(line: 10, column: 12, scope: !5)
!20 = !DILocation(line: 10, column: 12, scope: !5)
!21 = !DILocation(line: 10, column: 12, scope: !5)
!22 = !DILocation(line: 10, column: 12, scope: !5)
!23 = !DILocation(line: 10, column: 12, scope: !5)
!24 = !DILocation(line: 11, column: 15, scope: !5)
!25 = !DILocation(line: 11, column: 15, scope: !5)
!26 = !DILocation(line: 11, column: 4, scope: !5)
!27 = !DILocation(line: 12, column: 0, scope: !5)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 5, column: 34, scope: !7)
!30 = !DILocation(line: 7, column: 4, scope: !7)
