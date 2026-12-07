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
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %val = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i1
  %res = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %45, label %14
14:
  store i64 10, ptr addrspace(1) %val
  %15 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %16, i32 0, i32 3
  %18 = getelementptr inbounds {ptr addrspace(1)}, ptr %17, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %18
  %19 = bitcast ptr @_Bi04root0 to ptr
  %20 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %16, i32 0, i32 0
  store ptr %19, ptr %20
  %21 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %16, i32 0, i32 1
  store ptr @.anonFunction1, ptr %21
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %16, i32 0, i32 2
  store i64 1, ptr %22
  %23 = addrspacecast ptr %16 to ptr addrspace(1)
  %24 = getelementptr i8, ptr addrspace(1) %23, i64 648518346341351429
  store ptr addrspace(1) %24, ptr %2
  %25 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %25, ptr %f
  %26 = load i64, ptr addrspace(1) %val
  store i64 %26, ptr %3
  %27 = load i64, ptr %3
  %28 = icmp eq i64 %27, 10
  store i1 %28, ptr %4
  %29 = load i1, ptr %4
  br i1 %29, label %clause.0, label %pattern.0
clause.0:
  %30 = load ptr addrspace(1), ptr %f
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %30, i64 72057594037927928)
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = bitcast ptr %32 to ptr
  %34 = getelementptr inbounds {ptr, ptr}, ptr %33, i32 0, i32 0
  %35 = load ptr, ptr %34
  %36 = getelementptr inbounds {ptr, ptr}, ptr %33, i32 0, i32 1
  %37 = load ptr, ptr %36
  %38 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %35, i32 0, i32 1
  %39 = load ptr addrspace(1), ptr %f
  %40 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %39, i64 4)
  %41 = icmp ne ptr addrspace(1) %40, null
  br i1 %41, label %47, label %51
pattern.0:
  br label %42
42:
  ret void
43:
  %44 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %44), !dbg !26
  unreachable
45:
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %46), !dbg !11
  unreachable
47:
  %48 = load ptr addrspace(1), ptr %f
  %49 = call i1 @_bal_function_is_closure(ptr addrspace(1) %48), !dbg !13
  %50 = call i1 @llvm.expect.i1(i1 %49, i1 0)
  br i1 %50, label %67, label %72
51:
  %52 = and i64 72057594037927935, 2
  %53 = or i64 2449958197289549824, %52
  %54 = getelementptr i8, ptr addrspace(1) null, i64 %53
  %55 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %54), !dbg !16
  %56 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !17
  %57 = getelementptr inbounds ptr addrspace(1), ptr %56, i64 0
  store ptr addrspace(1) %55, ptr %57
  %58 = load ptr addrspace(1), ptr %f
  %59 = call i1 @_bal_function_is_closure(ptr addrspace(1) %58), !dbg !18
  %60 = call i1 @llvm.expect.i1(i1 %59, i1 0)
  br i1 %60, label %75, label %81
61:
  %62 = load i64, ptr addrspace(1) %val
  store i64 %62, ptr %6
  %63 = load i64, ptr %5
  %64 = load i64, ptr %6
  %65 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %63, i64 %64)
  %66 = extractvalue {i64, i1} %65, 1
  br i1 %66, label %101, label %87
67:
  %68 = bitcast ptr %33 to ptr
  %69 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %68, i32 0, i32 3
  %70 = bitcast ptr %37 to ptr
  %71 = call i64 %70(ptr %69, i64 2), !dbg !14
  store i64 %71, ptr %5
  br label %74
72:
  %73 = call i64 %37(i64 2), !dbg !15
  store i64 %73, ptr %5
  br label %74
74:
  br label %61
75:
  %76 = bitcast ptr %33 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = load ptr, ptr %38
  %79 = call ptr addrspace(1) %78(ptr %37, ptr %56, i64 1, i1 1, ptr %77), !dbg !19
  %80 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %79), !dbg !20
  store i64 %80, ptr %5
  br label %86
81:
  %82 = addrspacecast ptr addrspace(1) null to ptr
  %83 = load ptr, ptr %38
  %84 = call ptr addrspace(1) %83(ptr %37, ptr %56, i64 1, i1 0, ptr %82), !dbg !21
  %85 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %84), !dbg !22
  store i64 %85, ptr %5
  br label %86
86:
  br label %61
87:
  %88 = extractvalue {i64, i1} %65, 0
  store i64 %88, ptr %7
  %89 = load i64, ptr %7
  store i64 %89, ptr %res
  %90 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 3
  %92 = load ptr addrspace(1), ptr addrspace(1) %91, align 8
  %93 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %94 = load i64, ptr %res
  %95 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %94), !dbg !24
  %96 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %93, i64 0, i64 0
  store ptr addrspace(1) %95, ptr addrspace(1) %96
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 1
  store i64 1, ptr addrspace(1) %97
  %98 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %99 = getelementptr i8, ptr addrspace(1) %98, i64 864691128455135236
  store ptr addrspace(1) %99, ptr %8
  %100 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %100), !dbg !25
  store ptr addrspace(1) null, ptr %9
  br label %42
101:
  %102 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !10
  store ptr addrspace(1) %102, ptr %10
  br label %43
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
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
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !29
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !28
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  store i64 %21, ptr addrspace(1) %10
  ret i64 5
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !27
  store ptr addrspace(1) %23, ptr %4
  br label %15
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/unnarrow-v.bal", directory:".")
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
!12 = !DILocation(line: 5, column: 10, scope: !5)
!13 = !DILocation(line: 11, column: 22, scope: !5)
!14 = !DILocation(line: 11, column: 22, scope: !5)
!15 = !DILocation(line: 11, column: 22, scope: !5)
!16 = !DILocation(line: 11, column: 22, scope: !5)
!17 = !DILocation(line: 11, column: 22, scope: !5)
!18 = !DILocation(line: 11, column: 22, scope: !5)
!19 = !DILocation(line: 11, column: 22, scope: !5)
!20 = !DILocation(line: 11, column: 22, scope: !5)
!21 = !DILocation(line: 11, column: 22, scope: !5)
!22 = !DILocation(line: 11, column: 22, scope: !5)
!23 = !DILocation(line: 12, column: 23, scope: !5)
!24 = !DILocation(line: 12, column: 23, scope: !5)
!25 = !DILocation(line: 12, column: 12, scope: !5)
!26 = !DILocation(line: 15, column: 0, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 5, column: 10, scope: !7)
!29 = !DILocation(line: 8, column: 4, scope: !7)
