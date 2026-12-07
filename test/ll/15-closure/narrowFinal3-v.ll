@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %x = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %x.1 = alloca i64
  %x.2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %57, label %13
13:
  %14 = and i64 72057594037927935, 1
  %15 = or i64 2449958197289549824, %14
  %16 = getelementptr i8, ptr addrspace(1) null, i64 %15
  store ptr addrspace(1) %16, ptr addrspace(1) %x
  %17 = load ptr addrspace(1), ptr addrspace(1) %x
  %18 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 3
  %21 = getelementptr inbounds {ptr addrspace(1)}, ptr %20, i32 0, i32 0
  store ptr addrspace(1) %17, ptr %21
  %22 = bitcast ptr @_Bi04root0 to ptr
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 0
  store ptr %22, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 1
  store ptr @.anonFunction1, ptr %24
  %25 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %19, i32 0, i32 2
  store i64 1, ptr %25
  %26 = addrspacecast ptr %19 to ptr addrspace(1)
  %27 = getelementptr i8, ptr addrspace(1) %26, i64 648518346341351429
  store ptr addrspace(1) %27, ptr %2
  %28 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %28, ptr %f
  %29 = load ptr addrspace(1), ptr addrspace(1) %x
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = ptrtoint ptr %30 to i64
  %32 = and i64 %31, 2233785415175766016
  %33 = icmp eq i64 %32, 144115188075855872
  br i1 %33, label %34, label %40
34:
  %35 = load ptr addrspace(1), ptr addrspace(1) %x
  %36 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %35), !dbg !13
  store i64 %36, ptr %x.1
  %37 = load i64, ptr %x.1
  %38 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %37, i64 1)
  %39 = extractvalue {i64, i1} %38, 1
  br i1 %39, label %72, label %59
40:
  %41 = load ptr addrspace(1), ptr addrspace(1) %x
  store ptr addrspace(1) %41, ptr %x.2
  br label %42
42:
  %43 = load ptr addrspace(1), ptr %f
  %44 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %43, i64 72057594037927928)
  %45 = addrspacecast ptr addrspace(1) %44 to ptr
  %46 = bitcast ptr %45 to ptr
  %47 = getelementptr inbounds {ptr, ptr}, ptr %46, i32 0, i32 0
  %48 = load ptr, ptr %47
  %49 = getelementptr inbounds {ptr, ptr}, ptr %46, i32 0, i32 1
  %50 = load ptr, ptr %49
  %51 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %48, i32 0, i32 1
  %52 = load ptr addrspace(1), ptr %f
  %53 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %52, i64 4)
  %54 = icmp ne ptr addrspace(1) %53, null
  br i1 %54, label %74, label %78
55:
  %56 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %56), !dbg !26
  unreachable
57:
  %58 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %58), !dbg !11
  unreachable
59:
  %60 = extractvalue {i64, i1} %38, 0
  store i64 %60, ptr %3
  %61 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !14
  %62 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %61, i64 0, i32 3
  %63 = load ptr addrspace(1), ptr addrspace(1) %62, align 8
  %64 = bitcast ptr addrspace(1) %63 to ptr addrspace(1)
  %65 = load i64, ptr %3
  %66 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %65), !dbg !15
  %67 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %64, i64 0, i64 0
  store ptr addrspace(1) %66, ptr addrspace(1) %67
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %61, i64 0, i32 1
  store i64 1, ptr addrspace(1) %68
  %69 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %70 = getelementptr i8, ptr addrspace(1) %69, i64 864691128455135236
  store ptr addrspace(1) %70, ptr %4
  %71 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %71), !dbg !16
  store ptr addrspace(1) null, ptr %5
  br label %42
72:
  %73 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !10
  store ptr addrspace(1) %73, ptr %9
  br label %55
74:
  %75 = load ptr addrspace(1), ptr %f
  %76 = call i1 @_bal_function_is_closure(ptr addrspace(1) %75), !dbg !17
  %77 = call i1 @llvm.expect.i1(i1 %76, i1 0)
  br i1 %77, label %94, label %99
78:
  %79 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !20
  %80 = load ptr addrspace(1), ptr %f
  %81 = call i1 @_bal_function_is_closure(ptr addrspace(1) %80), !dbg !21
  %82 = call i1 @llvm.expect.i1(i1 %81, i1 0)
  br i1 %82, label %102, label %107
83:
  %84 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %85 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %84, i64 0, i32 3
  %86 = load ptr addrspace(1), ptr addrspace(1) %85, align 8
  %87 = bitcast ptr addrspace(1) %86 to ptr addrspace(1)
  %88 = load ptr addrspace(1), ptr %6
  %89 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %87, i64 0, i64 0
  store ptr addrspace(1) %88, ptr addrspace(1) %89
  %90 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %84, i64 0, i32 1
  store i64 1, ptr addrspace(1) %90
  %91 = bitcast ptr addrspace(1) %84 to ptr addrspace(1)
  %92 = getelementptr i8, ptr addrspace(1) %91, i64 864691128455135236
  store ptr addrspace(1) %92, ptr %7
  %93 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %93), !dbg !25
  store ptr addrspace(1) null, ptr %8
  ret void
94:
  %95 = bitcast ptr %46 to ptr
  %96 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %95, i32 0, i32 3
  %97 = bitcast ptr %50 to ptr
  %98 = call ptr addrspace(1) %97(ptr %96), !dbg !18
  store ptr addrspace(1) %98, ptr %6
  br label %101
99:
  %100 = call ptr addrspace(1) %50(), !dbg !19
  store ptr addrspace(1) %100, ptr %6
  br label %101
101:
  br label %83
102:
  %103 = bitcast ptr %46 to ptr
  %104 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %103, i32 0, i32 3
  %105 = load ptr, ptr %51
  %106 = call ptr addrspace(1) %105(ptr %50, ptr %79, i64 0, i1 1, ptr %104), !dbg !22
  store ptr addrspace(1) %106, ptr %6
  br label %111
107:
  %108 = addrspacecast ptr addrspace(1) null to ptr
  %109 = load ptr, ptr %51
  %110 = call ptr addrspace(1) %109(ptr %50, ptr %79, i64 0, i1 0, ptr %108), !dbg !23
  store ptr addrspace(1) %110, ptr %6
  br label %111
111:
  br label %83
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %x = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %9, label %5
5:
  %6 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %7 = load ptr addrspace(1), ptr addrspace(1) %6
  store ptr addrspace(1) %7, ptr %x
  %8 = load ptr addrspace(1), ptr %x
  ret ptr addrspace(1) %8
9:
  %10 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %10), !dbg !28
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowFinal3-v.bal", directory:".")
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
!13 = !DILocation(line: 10, column: 5, scope: !5)
!14 = !DILocation(line: 9, column: 19, scope: !5)
!15 = !DILocation(line: 9, column: 19, scope: !5)
!16 = !DILocation(line: 9, column: 8, scope: !5)
!17 = !DILocation(line: 11, column: 15, scope: !5)
!18 = !DILocation(line: 11, column: 15, scope: !5)
!19 = !DILocation(line: 11, column: 15, scope: !5)
!20 = !DILocation(line: 11, column: 15, scope: !5)
!21 = !DILocation(line: 11, column: 15, scope: !5)
!22 = !DILocation(line: 11, column: 15, scope: !5)
!23 = !DILocation(line: 11, column: 15, scope: !5)
!24 = !DILocation(line: 11, column: 15, scope: !5)
!25 = !DILocation(line: 11, column: 4, scope: !5)
!26 = !DILocation(line: 12, column: 0, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 5, column: 39, scope: !7)
