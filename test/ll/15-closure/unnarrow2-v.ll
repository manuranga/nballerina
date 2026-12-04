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
declare {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define internal ptr addrspace(1) @_B_foo(i1 %0, i64 %1) !dbg !5 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %flag = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !12
  %offset = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %24, label %9
9:
  store i1 %0, ptr addrspace(1) %flag
  store i64 %1, ptr addrspace(1) %offset
  %10 = load i1, ptr addrspace(1) %flag
  %11 = load i64, ptr addrspace(1) %offset
  %12 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !15
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = getelementptr inbounds {ptr, ptr, i64, {i1, i64}}, ptr %13, i32 0, i32 3
  %15 = getelementptr inbounds {i1, i64}, ptr %14, i32 0, i32 0
  store i1 %10, ptr %15
  %16 = getelementptr inbounds {i1, i64}, ptr %14, i32 0, i32 1
  store i64 %11, ptr %16
  %17 = bitcast ptr @_Bi04root0 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {i1, i64}}, ptr %13, i32 0, i32 0
  store ptr %17, ptr %18
  %19 = getelementptr inbounds {ptr, ptr, i64, {i1, i64}}, ptr %13, i32 0, i32 1
  store ptr @.anonFunction2, ptr %19
  %20 = getelementptr inbounds {ptr, ptr, i64, {i1, i64}}, ptr %13, i32 0, i32 2
  store i64 2, ptr %20
  %21 = addrspacecast ptr %13 to ptr addrspace(1)
  %22 = getelementptr i8, ptr addrspace(1) %21, i64 648518346341351429
  store ptr addrspace(1) %22, ptr %5
  %23 = load ptr addrspace(1), ptr %5
  ret ptr addrspace(1) %23
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %25), !dbg !14
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %f = alloca ptr addrspace(1)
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
  %13 = call ptr addrspace(1) @_B_foo(i1 1, i64 10), !dbg !18
  store ptr addrspace(1) %13, ptr %1
  %14 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %14, ptr %f
  %15 = load ptr addrspace(1), ptr %f
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr addrspace(1), ptr %f
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 4)
  %26 = icmp ne ptr addrspace(1) %25, null
  br i1 %26, label %29, label %33
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !16
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !17
  unreachable
29:
  %30 = load ptr addrspace(1), ptr %f
  %31 = call i1 @_bal_function_is_closure(ptr addrspace(1) %30), !dbg !19
  %32 = call i1 @llvm.expect.i1(i1 %31, i1 0)
  br i1 %32, label %69, label %74
33:
  %34 = and i64 72057594037927935, 5
  %35 = or i64 2449958197289549824, %34
  %36 = getelementptr i8, ptr addrspace(1) null, i64 %35
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %36), !dbg !22
  %38 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !23
  %39 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 0
  store ptr addrspace(1) %37, ptr %39
  %40 = load ptr addrspace(1), ptr %f
  %41 = call i1 @_bal_function_is_closure(ptr addrspace(1) %40), !dbg !24
  %42 = call i1 @llvm.expect.i1(i1 %41, i1 0)
  br i1 %42, label %77, label %83
43:
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i64, ptr %2
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !30
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %3
  %54 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !31
  store ptr addrspace(1) null, ptr %4
  %55 = call ptr addrspace(1) @_B_foo(i1 0, i64 10), !dbg !32
  store ptr addrspace(1) %55, ptr %5
  %56 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %56, ptr %f
  %57 = load ptr addrspace(1), ptr %f
  %58 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %57, i64 72057594037927928)
  %59 = addrspacecast ptr addrspace(1) %58 to ptr
  %60 = bitcast ptr %59 to ptr
  %61 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 0
  %62 = load ptr, ptr %61
  %63 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 1
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr addrspace(1), ptr %f
  %67 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %66, i64 4)
  %68 = icmp ne ptr addrspace(1) %67, null
  br i1 %68, label %89, label %93
69:
  %70 = bitcast ptr %18 to ptr
  %71 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %70, i32 0, i32 3
  %72 = bitcast ptr %22 to ptr
  %73 = call i64 %72(ptr %71, i64 5), !dbg !20
  store i64 %73, ptr %2
  br label %76
74:
  %75 = call i64 %22(i64 5), !dbg !21
  store i64 %75, ptr %2
  br label %76
76:
  br label %43
77:
  %78 = bitcast ptr %18 to ptr
  %79 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %78, i32 0, i32 3
  %80 = load ptr, ptr %23
  %81 = call ptr addrspace(1) %80(ptr %22, ptr %38, i64 1, i1 1, ptr %79), !dbg !25
  %82 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %81), !dbg !26
  store i64 %82, ptr %2
  br label %88
83:
  %84 = addrspacecast ptr addrspace(1) null to ptr
  %85 = load ptr, ptr %23
  %86 = call ptr addrspace(1) %85(ptr %22, ptr %38, i64 1, i1 0, ptr %84), !dbg !27
  %87 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %86), !dbg !28
  store i64 %87, ptr %2
  br label %88
88:
  br label %43
89:
  %90 = load ptr addrspace(1), ptr %f
  %91 = call i1 @_bal_function_is_closure(ptr addrspace(1) %90), !dbg !33
  %92 = call i1 @llvm.expect.i1(i1 %91, i1 0)
  br i1 %92, label %115, label %120
93:
  %94 = and i64 72057594037927935, 5
  %95 = or i64 2449958197289549824, %94
  %96 = getelementptr i8, ptr addrspace(1) null, i64 %95
  %97 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %96), !dbg !36
  %98 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !37
  %99 = getelementptr inbounds ptr addrspace(1), ptr %98, i64 0
  store ptr addrspace(1) %97, ptr %99
  %100 = load ptr addrspace(1), ptr %f
  %101 = call i1 @_bal_function_is_closure(ptr addrspace(1) %100), !dbg !38
  %102 = call i1 @llvm.expect.i1(i1 %101, i1 0)
  br i1 %102, label %123, label %129
103:
  %104 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !43
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %104, i64 0, i32 3
  %106 = load ptr addrspace(1), ptr addrspace(1) %105, align 8
  %107 = bitcast ptr addrspace(1) %106 to ptr addrspace(1)
  %108 = load i64, ptr %6
  %109 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %108), !dbg !44
  %110 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %107, i64 0, i64 0
  store ptr addrspace(1) %109, ptr addrspace(1) %110
  %111 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %104, i64 0, i32 1
  store i64 1, ptr addrspace(1) %111
  %112 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %113 = getelementptr i8, ptr addrspace(1) %112, i64 864691128455135236
  store ptr addrspace(1) %113, ptr %7
  %114 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %114), !dbg !45
  store ptr addrspace(1) null, ptr %8
  ret void
115:
  %116 = bitcast ptr %60 to ptr
  %117 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %116, i32 0, i32 3
  %118 = bitcast ptr %64 to ptr
  %119 = call i64 %118(ptr %117, i64 5), !dbg !34
  store i64 %119, ptr %6
  br label %122
120:
  %121 = call i64 %64(i64 5), !dbg !35
  store i64 %121, ptr %6
  br label %122
122:
  br label %103
123:
  %124 = bitcast ptr %60 to ptr
  %125 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %124, i32 0, i32 3
  %126 = load ptr, ptr %65
  %127 = call ptr addrspace(1) %126(ptr %64, ptr %98, i64 1, i1 1, ptr %125), !dbg !39
  %128 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %127), !dbg !40
  store i64 %128, ptr %6
  br label %134
129:
  %130 = addrspacecast ptr addrspace(1) null to ptr
  %131 = load ptr, ptr %65
  %132 = call ptr addrspace(1) %131(ptr %64, ptr %98, i64 1, i1 0, ptr %130), !dbg !41
  %133 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %132), !dbg !42
  store i64 %133, ptr %6
  br label %134
134:
  br label %103
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %x = alloca i64
  %flag = alloca i1
  %3 = alloca i1
  %offset = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %33, label %12
12:
  store i64 %1, ptr %x
  %13 = getelementptr {i1, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %14 = load i1, ptr addrspace(1) %13
  store i1 %14, ptr %flag
  %15 = getelementptr {i1, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %16 = load i64, ptr addrspace(1) %15
  store i64 %16, ptr %offset
  %17 = load i1, ptr %flag
  store i1 %17, ptr %3
  %18 = load i1, ptr %3
  br i1 %18, label %19, label %25
19:
  %20 = load i64, ptr %offset
  store i64 %20, ptr %4
  %21 = load i64, ptr %x
  %22 = load i64, ptr %4
  %23 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %21, i64 %22)
  %24 = extractvalue {i64, i1} %23, 1
  br i1 %24, label %43, label %40
25:
  %26 = load i64, ptr %offset
  store i64 %26, ptr %6
  %27 = load i64, ptr %x
  %28 = load i64, ptr %6
  %29 = call {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64 %27, i64 %28)
  %30 = extractvalue {i64, i1} %29, 1
  br i1 %30, label %38, label %35
31:
  %32 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !48
  unreachable
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !47
  unreachable
35:
  %36 = extractvalue {i64, i1} %29, 0
  store i64 %36, ptr %7
  %37 = load i64, ptr %7
  ret i64 %37
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !46
  store ptr addrspace(1) %39, ptr %8
  br label %31
40:
  %41 = extractvalue {i64, i1} %23, 0
  store i64 %41, ptr %5
  %42 = load i64, ptr %5
  ret i64 %42
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !46
  store ptr addrspace(1) %44, ptr %8
  br label %31
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/unnarrow2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 15, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 9, scope: !5)
!12 = !DILocation(line: 4, column: 9, scope: !5)
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 4, column: 9, scope: !5)
!15 = !DILocation(line: 5, column: 11, scope: !5)
!16 = !DILocation(line: 0, column: 0, scope: !7)
!17 = !DILocation(line: 15, column: 16, scope: !7)
!18 = !DILocation(line: 16, column: 10, scope: !7)
!19 = !DILocation(line: 17, column: 15, scope: !7)
!20 = !DILocation(line: 17, column: 15, scope: !7)
!21 = !DILocation(line: 17, column: 15, scope: !7)
!22 = !DILocation(line: 17, column: 15, scope: !7)
!23 = !DILocation(line: 17, column: 15, scope: !7)
!24 = !DILocation(line: 17, column: 15, scope: !7)
!25 = !DILocation(line: 17, column: 15, scope: !7)
!26 = !DILocation(line: 17, column: 15, scope: !7)
!27 = !DILocation(line: 17, column: 15, scope: !7)
!28 = !DILocation(line: 17, column: 15, scope: !7)
!29 = !DILocation(line: 17, column: 15, scope: !7)
!30 = !DILocation(line: 17, column: 15, scope: !7)
!31 = !DILocation(line: 17, column: 4, scope: !7)
!32 = !DILocation(line: 18, column: 8, scope: !7)
!33 = !DILocation(line: 19, column: 15, scope: !7)
!34 = !DILocation(line: 19, column: 15, scope: !7)
!35 = !DILocation(line: 19, column: 15, scope: !7)
!36 = !DILocation(line: 19, column: 15, scope: !7)
!37 = !DILocation(line: 19, column: 15, scope: !7)
!38 = !DILocation(line: 19, column: 15, scope: !7)
!39 = !DILocation(line: 19, column: 15, scope: !7)
!40 = !DILocation(line: 19, column: 15, scope: !7)
!41 = !DILocation(line: 19, column: 15, scope: !7)
!42 = !DILocation(line: 19, column: 15, scope: !7)
!43 = !DILocation(line: 19, column: 15, scope: !7)
!44 = !DILocation(line: 19, column: 15, scope: !7)
!45 = !DILocation(line: 19, column: 4, scope: !7)
!46 = !DILocation(line: 0, column: 0, scope: !9)
!47 = !DILocation(line: 5, column: 11, scope: !9)
!48 = !DILocation(line: 12, column: 4, scope: !9)
