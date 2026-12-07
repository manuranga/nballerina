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
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %33, label %15
15:
  store i64 5, ptr addrspace(1) %a
  %16 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 3
  %19 = getelementptr inbounds {ptr addrspace(1)}, ptr %18, i32 0, i32 0
  store ptr addrspace(1) %a, ptr %19
  %20 = bitcast ptr @_Bi04root0 to ptr
  %21 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 0
  store ptr %20, ptr %21
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 1
  store ptr @.anonFunction1, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 2
  store i64 1, ptr %23
  %24 = addrspacecast ptr %17 to ptr addrspace(1)
  %25 = getelementptr i8, ptr addrspace(1) %24, i64 648518346341351429
  store ptr addrspace(1) %25, ptr %2
  %26 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %26, ptr %f
  store i64 10, ptr addrspace(1) %a
  %27 = load i64, ptr addrspace(1) %a
  store i64 %27, ptr %3
  %28 = load i64, ptr %3
  %29 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %28, i64 5)
  %30 = extractvalue {i64, i1} %29, 1
  br i1 %30, label %50, label %35
31:
  %32 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !30
  unreachable
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !11
  unreachable
35:
  %36 = extractvalue {i64, i1} %29, 0
  store i64 %36, ptr %4
  %37 = load i64, ptr %4
  store i64 %37, ptr %b
  %38 = load ptr addrspace(1), ptr %f
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %38, i64 72057594037927928)
  %40 = addrspacecast ptr addrspace(1) %39 to ptr
  %41 = bitcast ptr %40 to ptr
  %42 = getelementptr inbounds {ptr, ptr}, ptr %41, i32 0, i32 0
  %43 = load ptr, ptr %42
  %44 = getelementptr inbounds {ptr, ptr}, ptr %41, i32 0, i32 1
  %45 = load ptr, ptr %44
  %46 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %43, i32 0, i32 1
  %47 = load ptr addrspace(1), ptr %f
  %48 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 4)
  %49 = icmp ne ptr addrspace(1) %48, null
  br i1 %49, label %52, label %56
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !10
  store ptr addrspace(1) %51, ptr %11
  br label %31
52:
  %53 = load ptr addrspace(1), ptr %f
  %54 = call i1 @_bal_function_is_closure(ptr addrspace(1) %53), !dbg !13
  %55 = call i1 @llvm.expect.i1(i1 %54, i1 0)
  br i1 %55, label %90, label %96
56:
  %57 = load i64, ptr %b
  %58 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %57), !dbg !16
  %59 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %58), !dbg !17
  %60 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !18
  %61 = getelementptr inbounds ptr addrspace(1), ptr %60, i64 0
  store ptr addrspace(1) %59, ptr %61
  %62 = load ptr addrspace(1), ptr %f
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !19
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %100, label %106
65:
  %66 = load i64, ptr %5
  store i64 %66, ptr %c
  %67 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 3
  %69 = load ptr addrspace(1), ptr addrspace(1) %68, align 8
  %70 = bitcast ptr addrspace(1) %69 to ptr addrspace(1)
  %71 = load i64, ptr %c
  %72 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %71), !dbg !25
  %73 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %70, i64 0, i64 0
  store ptr addrspace(1) %72, ptr addrspace(1) %73
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 1
  store i64 1, ptr addrspace(1) %74
  %75 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %76 = getelementptr i8, ptr addrspace(1) %75, i64 864691128455135236
  store ptr addrspace(1) %76, ptr %6
  %77 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %77), !dbg !26
  store ptr addrspace(1) null, ptr %7
  %78 = load i64, ptr addrspace(1) %a
  store i64 %78, ptr %8
  %79 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !27
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = load i64, ptr %8
  %84 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %83), !dbg !28
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %82, i64 0, i64 0
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %9
  %89 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !29
  store ptr addrspace(1) null, ptr %10
  ret void
90:
  %91 = bitcast ptr %41 to ptr
  %92 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %91, i32 0, i32 3
  %93 = load i64, ptr %b
  %94 = bitcast ptr %45 to ptr
  %95 = call i64 %94(ptr %92, i64 %93), !dbg !14
  store i64 %95, ptr %5
  br label %99
96:
  %97 = load i64, ptr %b
  %98 = call i64 %45(i64 %97), !dbg !15
  store i64 %98, ptr %5
  br label %99
99:
  br label %65
100:
  %101 = bitcast ptr %41 to ptr
  %102 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %101, i32 0, i32 3
  %103 = load ptr, ptr %46
  %104 = call ptr addrspace(1) %103(ptr %45, ptr %60, i64 1, i1 1, ptr %102), !dbg !20
  %105 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %104), !dbg !21
  store i64 %105, ptr %5
  br label %111
106:
  %107 = addrspacecast ptr addrspace(1) null to ptr
  %108 = load ptr, ptr %46
  %109 = call ptr addrspace(1) %108(ptr %45, ptr %60, i64 1, i1 0, ptr %107), !dbg !22
  %110 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %109), !dbg !23
  store i64 %110, ptr %5
  br label %111
111:
  br label %65
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %18, label %10
10:
  store i64 %1, ptr %x
  %11 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  %13 = load i64, ptr addrspace(1) %12
  %14 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 1)
  %15 = extractvalue {i64, i1} %14, 1
  br i1 %15, label %28, label %20
16:
  %17 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !33
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !32
  unreachable
20:
  %21 = extractvalue {i64, i1} %14, 0
  store i64 %21, ptr %3
  %22 = load i64, ptr %3
  store i64 %22, ptr addrspace(1) %12
  %23 = load i64, ptr addrspace(1) %12
  store i64 %23, ptr %4
  %24 = load i64, ptr %x
  %25 = load i64, ptr %4
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %24, i64 %25)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %33, label %30
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !31
  store ptr addrspace(1) %29, ptr %6
  br label %16
30:
  %31 = extractvalue {i64, i1} %26, 0
  store i64 %31, ptr %5
  %32 = load i64, ptr %5
  ret i64 %32
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !31
  store ptr addrspace(1) %34, ptr %6
  br label %16
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/byRef2-v.bal", directory:".")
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
!13 = !DILocation(line: 11, column: 12, scope: !5)
!14 = !DILocation(line: 11, column: 12, scope: !5)
!15 = !DILocation(line: 11, column: 12, scope: !5)
!16 = !DILocation(line: 11, column: 12, scope: !5)
!17 = !DILocation(line: 11, column: 12, scope: !5)
!18 = !DILocation(line: 11, column: 12, scope: !5)
!19 = !DILocation(line: 11, column: 12, scope: !5)
!20 = !DILocation(line: 11, column: 12, scope: !5)
!21 = !DILocation(line: 11, column: 12, scope: !5)
!22 = !DILocation(line: 11, column: 12, scope: !5)
!23 = !DILocation(line: 11, column: 12, scope: !5)
!24 = !DILocation(line: 12, column: 15, scope: !5)
!25 = !DILocation(line: 12, column: 15, scope: !5)
!26 = !DILocation(line: 12, column: 4, scope: !5)
!27 = !DILocation(line: 13, column: 15, scope: !5)
!28 = !DILocation(line: 13, column: 15, scope: !5)
!29 = !DILocation(line: 13, column: 4, scope: !5)
!30 = !DILocation(line: 14, column: 0, scope: !5)
!31 = !DILocation(line: 0, column: 0, scope: !7)
!32 = !DILocation(line: 5, column: 34, scope: !7)
!33 = !DILocation(line: 8, column: 4, scope: !7)
