@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define internal ptr addrspace(1) @_B_foo(i64 %0, i64 %1, i1 %2) !dbg !5 {
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !13
  %x = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %5 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !14
  %z = bitcast ptr addrspace(1) %5 to ptr addrspace(1)
  %flag = alloca i1
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %41, label %11
11:
  store i64 %0, ptr addrspace(1) %x
  store i64 %1, ptr addrspace(1) %z
  store i1 %2, ptr %flag
  %12 = load i1, ptr %flag
  br i1 %12, label %13, label %28
13:
  %14 = load i64, ptr addrspace(1) %x
  %15 = load i64, ptr addrspace(1) %z
  %16 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !18
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %17, i32 0, i32 3
  %19 = getelementptr inbounds {i64, i64}, ptr %18, i32 0, i32 0
  store i64 %14, ptr %19
  %20 = getelementptr inbounds {i64, i64}, ptr %18, i32 0, i32 1
  store i64 %15, ptr %20
  %21 = bitcast ptr @_Bi04root0 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %17, i32 0, i32 0
  store ptr %21, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %17, i32 0, i32 1
  store ptr @.anonFunction2, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %17, i32 0, i32 2
  store i64 2, ptr %24
  %25 = addrspacecast ptr %17 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 648518346341351429
  store ptr addrspace(1) %26, ptr %6
  %27 = load ptr addrspace(1), ptr %6
  ret ptr addrspace(1) %27
28:
  %29 = load i64, ptr addrspace(1) %x
  %30 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !17
  %31 = addrspacecast ptr addrspace(1) %30 to ptr
  %32 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %31, i32 0, i32 3
  %33 = getelementptr inbounds {i64}, ptr %32, i32 0, i32 0
  store i64 %29, ptr %33
  %34 = bitcast ptr @_Bi04root0 to ptr
  %35 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %31, i32 0, i32 0
  store ptr %34, ptr %35
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %31, i32 0, i32 1
  store ptr @.anonFunction3, ptr %36
  %37 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %31, i32 0, i32 2
  store i64 1, ptr %37
  %38 = addrspacecast ptr %31 to ptr addrspace(1)
  %39 = getelementptr i8, ptr addrspace(1) %38, i64 648518346341351429
  store ptr addrspace(1) %39, ptr %7
  %40 = load ptr addrspace(1), ptr %7
  ret ptr addrspace(1) %40
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %42), !dbg !16
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %bar = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %27, label %12
12:
  %13 = call ptr addrspace(1) @_B_foo(i64 2, i64 3, i1 1), !dbg !21
  store ptr addrspace(1) %13, ptr %1
  %14 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %14, ptr %bar
  %15 = load ptr addrspace(1), ptr %bar
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr addrspace(1), ptr %bar
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 4)
  %26 = icmp ne ptr addrspace(1) %25, null
  br i1 %26, label %29, label %33
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !19
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !20
  unreachable
29:
  %30 = load ptr addrspace(1), ptr %bar
  %31 = call i1 @_bal_function_is_closure(ptr addrspace(1) %30), !dbg !22
  %32 = call i1 @llvm.expect.i1(i1 %31, i1 0)
  br i1 %32, label %69, label %74
33:
  %34 = and i64 72057594037927935, 1
  %35 = or i64 2449958197289549824, %34
  %36 = getelementptr i8, ptr addrspace(1) null, i64 %35
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %36), !dbg !25
  %38 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !26
  %39 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 0
  store ptr addrspace(1) %37, ptr %39
  %40 = load ptr addrspace(1), ptr %bar
  %41 = call i1 @_bal_function_is_closure(ptr addrspace(1) %40), !dbg !27
  %42 = call i1 @llvm.expect.i1(i1 %41, i1 0)
  br i1 %42, label %77, label %83
43:
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i64, ptr %2
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !33
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %3
  %54 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !34
  store ptr addrspace(1) null, ptr %4
  %55 = call ptr addrspace(1) @_B_foo(i64 2, i64 3, i1 0), !dbg !35
  store ptr addrspace(1) %55, ptr %5
  %56 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %56, ptr %bar
  %57 = load ptr addrspace(1), ptr %bar
  %58 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %57, i64 72057594037927928)
  %59 = addrspacecast ptr addrspace(1) %58 to ptr
  %60 = bitcast ptr %59 to ptr
  %61 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 0
  %62 = load ptr, ptr %61
  %63 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 1
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr addrspace(1), ptr %bar
  %67 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %66, i64 4)
  %68 = icmp ne ptr addrspace(1) %67, null
  br i1 %68, label %89, label %93
69:
  %70 = bitcast ptr %18 to ptr
  %71 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %70, i32 0, i32 3
  %72 = bitcast ptr %22 to ptr
  %73 = call i64 %72(ptr %71, i64 1), !dbg !23
  store i64 %73, ptr %2
  br label %76
74:
  %75 = call i64 %22(i64 1), !dbg !24
  store i64 %75, ptr %2
  br label %76
76:
  br label %43
77:
  %78 = bitcast ptr %18 to ptr
  %79 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %78, i32 0, i32 3
  %80 = load ptr, ptr %23
  %81 = call ptr addrspace(1) %80(ptr %22, ptr %38, i64 1, i1 1, ptr %79), !dbg !28
  %82 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %81), !dbg !29
  store i64 %82, ptr %2
  br label %88
83:
  %84 = addrspacecast ptr addrspace(1) null to ptr
  %85 = load ptr, ptr %23
  %86 = call ptr addrspace(1) %85(ptr %22, ptr %38, i64 1, i1 0, ptr %84), !dbg !30
  %87 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %86), !dbg !31
  store i64 %87, ptr %2
  br label %88
88:
  br label %43
89:
  %90 = load ptr addrspace(1), ptr %bar
  %91 = call i1 @_bal_function_is_closure(ptr addrspace(1) %90), !dbg !36
  %92 = call i1 @llvm.expect.i1(i1 %91, i1 0)
  br i1 %92, label %115, label %120
93:
  %94 = and i64 72057594037927935, 1
  %95 = or i64 2449958197289549824, %94
  %96 = getelementptr i8, ptr addrspace(1) null, i64 %95
  %97 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %96), !dbg !39
  %98 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !40
  %99 = getelementptr inbounds ptr addrspace(1), ptr %98, i64 0
  store ptr addrspace(1) %97, ptr %99
  %100 = load ptr addrspace(1), ptr %bar
  %101 = call i1 @_bal_function_is_closure(ptr addrspace(1) %100), !dbg !41
  %102 = call i1 @llvm.expect.i1(i1 %101, i1 0)
  br i1 %102, label %123, label %129
103:
  %104 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !46
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %104, i64 0, i32 3
  %106 = load ptr addrspace(1), ptr addrspace(1) %105, align 8
  %107 = bitcast ptr addrspace(1) %106 to ptr addrspace(1)
  %108 = load i64, ptr %6
  %109 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %108), !dbg !47
  %110 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %107, i64 0, i64 0
  store ptr addrspace(1) %109, ptr addrspace(1) %110
  %111 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %104, i64 0, i32 1
  store i64 1, ptr addrspace(1) %111
  %112 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %113 = getelementptr i8, ptr addrspace(1) %112, i64 864691128455135236
  store ptr addrspace(1) %113, ptr %7
  %114 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %114), !dbg !48
  store ptr addrspace(1) null, ptr %8
  ret void
115:
  %116 = bitcast ptr %60 to ptr
  %117 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %116, i32 0, i32 3
  %118 = bitcast ptr %64 to ptr
  %119 = call i64 %118(ptr %117, i64 1), !dbg !37
  store i64 %119, ptr %6
  br label %122
120:
  %121 = call i64 %64(i64 1), !dbg !38
  store i64 %121, ptr %6
  br label %122
122:
  br label %103
123:
  %124 = bitcast ptr %60 to ptr
  %125 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %124, i32 0, i32 3
  %126 = load ptr, ptr %65
  %127 = call ptr addrspace(1) %126(ptr %64, ptr %98, i64 1, i1 1, ptr %125), !dbg !42
  %128 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %127), !dbg !43
  store i64 %128, ptr %6
  br label %134
129:
  %130 = addrspacecast ptr addrspace(1) null to ptr
  %131 = load ptr, ptr %65
  %132 = call ptr addrspace(1) %131(ptr %64, ptr %98, i64 1, i1 0, ptr %130), !dbg !44
  %133 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %132), !dbg !45
  store i64 %133, ptr %6
  br label %134
134:
  br label %103
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %y = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %z = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %23, label %11
11:
  store i64 %1, ptr %y
  %12 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load i64, ptr addrspace(1) %12
  store i64 %13, ptr %x
  %14 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %z
  %16 = load i64, ptr %x
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  %18 = load i64, ptr %y
  %19 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %17, i64 %18)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %32, label %25
21:
  %22 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !51
  unreachable
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !50
  unreachable
25:
  %26 = extractvalue {i64, i1} %19, 0
  store i64 %26, ptr %4
  %27 = load i64, ptr %z
  store i64 %27, ptr %5
  %28 = load i64, ptr %4
  %29 = load i64, ptr %5
  %30 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %28, i64 %29)
  %31 = extractvalue {i64, i1} %30, 1
  br i1 %31, label %37, label %34
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !49
  store ptr addrspace(1) %33, ptr %7
  br label %21
34:
  %35 = extractvalue {i64, i1} %30, 0
  store i64 %35, ptr %6
  %36 = load i64, ptr %6
  ret i64 %36
37:
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !49
  store ptr addrspace(1) %38, ptr %7
  br label %21
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %y = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %19, label %9
9:
  store i64 %1, ptr %y
  %10 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %x
  %12 = load i64, ptr %x
  store i64 %12, ptr %3
  %13 = load i64, ptr %3
  %14 = load i64, ptr %y
  %15 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 %14)
  %16 = extractvalue {i64, i1} %15, 1
  br i1 %16, label %24, label %21
17:
  %18 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !54
  unreachable
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !52
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !53
  unreachable
21:
  %22 = extractvalue {i64, i1} %15, 0
  store i64 %22, ptr %4
  %23 = load i64, ptr %4
  ret i64 %23
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !52
  store ptr addrspace(1) %25, ptr %5
  br label %17
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 15, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 4, column: 9, scope: !5)
!14 = !DILocation(line: 4, column: 9, scope: !5)
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 4, column: 9, scope: !5)
!17 = !DILocation(line: 10, column: 11, scope: !5)
!18 = !DILocation(line: 6, column: 15, scope: !5)
!19 = !DILocation(line: 0, column: 0, scope: !7)
!20 = !DILocation(line: 15, column: 16, scope: !7)
!21 = !DILocation(line: 16, column: 12, scope: !7)
!22 = !DILocation(line: 17, column: 15, scope: !7)
!23 = !DILocation(line: 17, column: 15, scope: !7)
!24 = !DILocation(line: 17, column: 15, scope: !7)
!25 = !DILocation(line: 17, column: 15, scope: !7)
!26 = !DILocation(line: 17, column: 15, scope: !7)
!27 = !DILocation(line: 17, column: 15, scope: !7)
!28 = !DILocation(line: 17, column: 15, scope: !7)
!29 = !DILocation(line: 17, column: 15, scope: !7)
!30 = !DILocation(line: 17, column: 15, scope: !7)
!31 = !DILocation(line: 17, column: 15, scope: !7)
!32 = !DILocation(line: 17, column: 15, scope: !7)
!33 = !DILocation(line: 17, column: 15, scope: !7)
!34 = !DILocation(line: 17, column: 4, scope: !7)
!35 = !DILocation(line: 18, column: 10, scope: !7)
!36 = !DILocation(line: 19, column: 15, scope: !7)
!37 = !DILocation(line: 19, column: 15, scope: !7)
!38 = !DILocation(line: 19, column: 15, scope: !7)
!39 = !DILocation(line: 19, column: 15, scope: !7)
!40 = !DILocation(line: 19, column: 15, scope: !7)
!41 = !DILocation(line: 19, column: 15, scope: !7)
!42 = !DILocation(line: 19, column: 15, scope: !7)
!43 = !DILocation(line: 19, column: 15, scope: !7)
!44 = !DILocation(line: 19, column: 15, scope: !7)
!45 = !DILocation(line: 19, column: 15, scope: !7)
!46 = !DILocation(line: 19, column: 15, scope: !7)
!47 = !DILocation(line: 19, column: 15, scope: !7)
!48 = !DILocation(line: 19, column: 4, scope: !7)
!49 = !DILocation(line: 0, column: 0, scope: !9)
!50 = !DILocation(line: 6, column: 15, scope: !9)
!51 = !DILocation(line: 8, column: 8, scope: !9)
!52 = !DILocation(line: 0, column: 0, scope: !11)
!53 = !DILocation(line: 10, column: 11, scope: !11)
!54 = !DILocation(line: 12, column: 4, scope: !11)
