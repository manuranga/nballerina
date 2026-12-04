@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define internal i64 @_B_foo(i64 %0) !dbg !5 {
  %x = alloca i64
  %2 = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %14, label %8
8:
  store i64 %0, ptr %x
  %9 = load i64, ptr %x
  %10 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 1)
  %11 = extractvalue {i64, i1} %10, 1
  br i1 %11, label %21, label %16
12:
  %13 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !15
  unreachable
14:
  %15 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !14
  unreachable
16:
  %17 = extractvalue {i64, i1} %10, 0
  store i64 %17, ptr %2
  %18 = load i64, ptr %2
  %19 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %18, i64 2)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %26, label %23
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1281), !dbg !13
  store ptr addrspace(1) %22, ptr %4
  br label %12
23:
  %24 = extractvalue {i64, i1} %19, 0
  store i64 %24, ptr %3
  %25 = load i64, ptr %3
  ret i64 %25
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 1281), !dbg !13
  store ptr addrspace(1) %27, ptr %4
  br label %12
}
define internal i64 @_B_bench(i64 %0) !dbg !7 {
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !16
  %base = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %sum = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !17
  %v = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca i1
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca i64
  %11 = alloca i64
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %63, label %16
16:
  store i64 %0, ptr addrspace(1) %base
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  store i64 0, ptr %sum
  store i64 0, ptr %i
  br label %17
17:
  %18 = load i64, ptr %i
  %19 = icmp slt i64 %18, 10000000
  store i1 %19, ptr %3
  %20 = load i1, ptr %3
  br i1 %20, label %23, label %21
21:
  %22 = load i64, ptr %sum
  ret i64 %22
23:
  %24 = load i64, ptr %i
  store i64 %24, ptr addrspace(1) %v
  %25 = load i64, ptr %i
  %26 = icmp eq i64 2, 0
  br i1 %26, label %65, label %67
27:
  %28 = load i64, ptr addrspace(1) %v
  %29 = load i64, ptr addrspace(1) %base
  %30 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !20
  %31 = addrspacecast ptr addrspace(1) %30 to ptr
  %32 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %31, i32 0, i32 3
  %33 = getelementptr inbounds {i64, i64}, ptr %32, i32 0, i32 0
  store i64 %28, ptr %33
  %34 = getelementptr inbounds {i64, i64}, ptr %32, i32 0, i32 1
  store i64 %29, ptr %34
  %35 = bitcast ptr @_Bi04root0 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %31, i32 0, i32 0
  store ptr %35, ptr %36
  %37 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %31, i32 0, i32 1
  store ptr @.anonFunction3, ptr %37
  %38 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %31, i32 0, i32 2
  store i64 2, ptr %38
  %39 = addrspacecast ptr %31 to ptr addrspace(1)
  %40 = getelementptr i8, ptr addrspace(1) %39, i64 648518346341351429
  store ptr addrspace(1) %40, ptr %7
  %41 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %41, ptr %f
  br label %43
42:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  br label %43
43:
  %44 = load i64, ptr addrspace(1) %base
  store i64 %44, ptr %8
  %45 = load ptr addrspace(1), ptr %f
  %46 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %45, i64 72057594037927928)
  %47 = addrspacecast ptr addrspace(1) %46 to ptr
  %48 = bitcast ptr %47 to ptr
  %49 = getelementptr inbounds {ptr, ptr}, ptr %48, i32 0, i32 0
  %50 = load ptr, ptr %49
  %51 = getelementptr inbounds {ptr, ptr}, ptr %48, i32 0, i32 1
  %52 = load ptr, ptr %51
  %53 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %50, i32 0, i32 1
  %54 = load ptr addrspace(1), ptr %f
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 4)
  %56 = icmp ne ptr addrspace(1) %55, null
  br i1 %56, label %78, label %82
57:
  %58 = load i64, ptr %i
  %59 = add nsw i64 %58, 1
  store i64 %59, ptr %11
  %60 = load i64, ptr %11
  store i64 %60, ptr %i
  br label %17
61:
  %62 = load ptr addrspace(1), ptr %12
  call void @_bal_panic(ptr addrspace(1) %62), !dbg !32
  unreachable
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !18
  call void @_bal_panic(ptr addrspace(1) %64), !dbg !19
  unreachable
65:
  %66 = call ptr addrspace(1) @_bal_panic_construct(i64 3330), !dbg !18
  store ptr addrspace(1) %66, ptr %12
  br label %61
67:
  %68 = icmp eq i64 %25, -9223372036854775808
  %69 = icmp eq i64 2, -1
  %70 = and i1 %68, %69
  br i1 %70, label %73, label %71
71:
  %72 = srem i64 %25, 2
  store i64 %72, ptr %5
  br label %74
73:
  store i64 0, ptr %5
  br label %74
74:
  %75 = load i64, ptr %5
  %76 = icmp eq i64 %75, 0
  store i1 %76, ptr %6
  %77 = load i1, ptr %6
  br i1 %77, label %27, label %42
78:
  %79 = load ptr addrspace(1), ptr %f
  %80 = call i1 @_bal_function_is_closure(ptr addrspace(1) %79), !dbg !21
  %81 = call i1 @llvm.expect.i1(i1 %80, i1 0)
  br i1 %81, label %96, label %102
82:
  %83 = load i64, ptr %8
  %84 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %83), !dbg !24
  %85 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %84), !dbg !25
  %86 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !26
  %87 = getelementptr inbounds ptr addrspace(1), ptr %86, i64 0
  store ptr addrspace(1) %85, ptr %87
  %88 = load ptr addrspace(1), ptr %f
  %89 = call i1 @_bal_function_is_closure(ptr addrspace(1) %88), !dbg !27
  %90 = call i1 @llvm.expect.i1(i1 %89, i1 0)
  br i1 %90, label %106, label %112
91:
  %92 = load i64, ptr %sum
  %93 = load i64, ptr %9
  %94 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %92, i64 %93)
  %95 = extractvalue {i64, i1} %94, 1
  br i1 %95, label %121, label %118
96:
  %97 = bitcast ptr %48 to ptr
  %98 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %97, i32 0, i32 3
  %99 = load i64, ptr %8
  %100 = bitcast ptr %52 to ptr
  %101 = call i64 %100(ptr %98, i64 %99), !dbg !22
  store i64 %101, ptr %9
  br label %105
102:
  %103 = load i64, ptr %8
  %104 = call i64 %52(i64 %103), !dbg !23
  store i64 %104, ptr %9
  br label %105
105:
  br label %91
106:
  %107 = bitcast ptr %48 to ptr
  %108 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %107, i32 0, i32 3
  %109 = load ptr, ptr %53
  %110 = call ptr addrspace(1) %109(ptr %52, ptr %86, i64 1, i1 1, ptr %108), !dbg !28
  %111 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %110), !dbg !29
  store i64 %111, ptr %9
  br label %117
112:
  %113 = addrspacecast ptr addrspace(1) null to ptr
  %114 = load ptr, ptr %53
  %115 = call ptr addrspace(1) %114(ptr %52, ptr %86, i64 1, i1 0, ptr %113), !dbg !30
  %116 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %115), !dbg !31
  store i64 %116, ptr %9
  br label %117
117:
  br label %91
118:
  %119 = extractvalue {i64, i1} %94, 0
  store i64 %119, ptr %10
  %120 = load i64, ptr %10
  store i64 %120, ptr %sum
  br label %57
121:
  %122 = call ptr addrspace(1) @_bal_panic_construct(i64 5377), !dbg !18
  store ptr addrspace(1) %122, ptr %12
  br label %61
}
define void @_B04rootmain() !dbg !9 {
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
7:
  %8 = call i64 @_B_bench(i64 10), !dbg !35
  store i64 %8, ptr %1
  %9 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %10 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 3
  %11 = load ptr addrspace(1), ptr addrspace(1) %10, align 8
  %12 = bitcast ptr addrspace(1) %11 to ptr addrspace(1)
  %13 = load i64, ptr %1
  %14 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %13), !dbg !37
  %15 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 0
  store ptr addrspace(1) %14, ptr addrspace(1) %15
  %16 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 1
  store i64 1, ptr addrspace(1) %16
  %17 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 864691128455135236
  store ptr addrspace(1) %18, ptr %2
  %19 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %19), !dbg !38
  store ptr addrspace(1) null, ptr %3
  ret void
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !33
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !34
  unreachable
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %x = alloca i64
  %v = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %base = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %23, label %11
11:
  store i64 %1, ptr %x
  %12 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load i64, ptr addrspace(1) %12
  store i64 %13, ptr %v
  %14 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %base
  %16 = load i64, ptr %v
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  %18 = load i64, ptr %x
  %19 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %17, i64 %18)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %32, label %25
21:
  %22 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !41
  unreachable
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !39
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !40
  unreachable
25:
  %26 = extractvalue {i64, i1} %19, 0
  store i64 %26, ptr %4
  %27 = load i64, ptr %base
  store i64 %27, ptr %5
  %28 = load i64, ptr %4
  %29 = load i64, ptr %5
  %30 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %28, i64 %29)
  %31 = extractvalue {i64, i1} %30, 1
  br i1 %31, label %37, label %34
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !39
  store ptr addrspace(1) %33, ptr %7
  br label %21
34:
  %35 = extractvalue {i64, i1} %30, 0
  store i64 %35, ptr %6
  %36 = load i64, ptr %6
  ret i64 %36
37:
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !39
  store ptr addrspace(1) %38, ptr %7
  br label %21
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/bench2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"bench", linkageName:"_B_bench", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 4, column: 9, scope: !5)
!15 = !DILocation(line: 6, column: 0, scope: !5)
!16 = !DILocation(line: 8, column: 9, scope: !7)
!17 = !DILocation(line: 8, column: 9, scope: !7)
!18 = !DILocation(line: 0, column: 0, scope: !7)
!19 = !DILocation(line: 8, column: 9, scope: !7)
!20 = !DILocation(line: 14, column: 16, scope: !7)
!21 = !DILocation(line: 21, column: 15, scope: !7)
!22 = !DILocation(line: 21, column: 15, scope: !7)
!23 = !DILocation(line: 21, column: 15, scope: !7)
!24 = !DILocation(line: 21, column: 15, scope: !7)
!25 = !DILocation(line: 21, column: 15, scope: !7)
!26 = !DILocation(line: 21, column: 15, scope: !7)
!27 = !DILocation(line: 21, column: 15, scope: !7)
!28 = !DILocation(line: 21, column: 15, scope: !7)
!29 = !DILocation(line: 21, column: 15, scope: !7)
!30 = !DILocation(line: 21, column: 15, scope: !7)
!31 = !DILocation(line: 21, column: 15, scope: !7)
!32 = !DILocation(line: 24, column: 0, scope: !7)
!33 = !DILocation(line: 0, column: 0, scope: !9)
!34 = !DILocation(line: 26, column: 16, scope: !9)
!35 = !DILocation(line: 27, column: 15, scope: !9)
!36 = !DILocation(line: 27, column: 15, scope: !9)
!37 = !DILocation(line: 27, column: 15, scope: !9)
!38 = !DILocation(line: 27, column: 4, scope: !9)
!39 = !DILocation(line: 0, column: 0, scope: !11)
!40 = !DILocation(line: 14, column: 16, scope: !11)
!41 = !DILocation(line: 16, column: 12, scope: !11)
