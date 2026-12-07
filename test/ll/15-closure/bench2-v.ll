@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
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
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %61, label %15
15:
  store i64 %0, ptr addrspace(1) %base
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  store i64 0, ptr %sum
  store i64 0, ptr %i
  br label %16
16:
  %17 = load i64, ptr %i
  %18 = icmp slt i64 %17, 10000000
  store i1 %18, ptr %3
  %19 = load i1, ptr %3
  br i1 %19, label %22, label %20
20:
  %21 = load i64, ptr %sum
  ret i64 %21
22:
  %23 = load i64, ptr %i
  store i64 %23, ptr addrspace(1) %v
  %24 = load i64, ptr %i
  %25 = icmp eq i64 2, 0
  br i1 %25, label %63, label %65
26:
  %27 = load i64, ptr addrspace(1) %v
  %28 = load i64, ptr addrspace(1) %base
  %29 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !20
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %30, i32 0, i32 3
  %32 = getelementptr inbounds {i64, i64}, ptr %31, i32 0, i32 0
  store i64 %27, ptr %32
  %33 = getelementptr inbounds {i64, i64}, ptr %31, i32 0, i32 1
  store i64 %28, ptr %33
  %34 = bitcast ptr @_Bi04root0 to ptr
  %35 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %30, i32 0, i32 0
  store ptr %34, ptr %35
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %30, i32 0, i32 1
  store ptr @.anonFunction3, ptr %36
  %37 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %30, i32 0, i32 2
  store i64 2, ptr %37
  %38 = addrspacecast ptr %30 to ptr addrspace(1)
  %39 = getelementptr i8, ptr addrspace(1) %38, i64 648518346341351429
  store ptr addrspace(1) %39, ptr %7
  %40 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %40, ptr %f
  br label %42
41:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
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
  br i1 %54, label %76, label %80
55:
  %56 = load i64, ptr %i
  %57 = add nsw i64 %56, 1
  store i64 %57, ptr %10
  %58 = load i64, ptr %10
  store i64 %58, ptr %i
  br label %16
59:
  %60 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %60), !dbg !32
  unreachable
61:
  %62 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !18
  call void @_bal_panic(ptr addrspace(1) %62), !dbg !19
  unreachable
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 3330), !dbg !18
  store ptr addrspace(1) %64, ptr %11
  br label %59
65:
  %66 = icmp eq i64 %24, -9223372036854775808
  %67 = icmp eq i64 2, -1
  %68 = and i1 %66, %67
  br i1 %68, label %71, label %69
69:
  %70 = srem i64 %24, 2
  store i64 %70, ptr %5
  br label %72
71:
  store i64 0, ptr %5
  br label %72
72:
  %73 = load i64, ptr %5
  %74 = icmp eq i64 %73, 0
  store i1 %74, ptr %6
  %75 = load i1, ptr %6
  br i1 %75, label %26, label %41
76:
  %77 = load ptr addrspace(1), ptr %f
  %78 = call i1 @_bal_function_is_closure(ptr addrspace(1) %77), !dbg !21
  %79 = call i1 @llvm.expect.i1(i1 %78, i1 0)
  br i1 %79, label %94, label %100
80:
  %81 = load i64, ptr addrspace(1) %base
  %82 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %81), !dbg !24
  %83 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %82), !dbg !25
  %84 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !26
  %85 = getelementptr inbounds ptr addrspace(1), ptr %84, i64 0
  store ptr addrspace(1) %83, ptr %85
  %86 = load ptr addrspace(1), ptr %f
  %87 = call i1 @_bal_function_is_closure(ptr addrspace(1) %86), !dbg !27
  %88 = call i1 @llvm.expect.i1(i1 %87, i1 0)
  br i1 %88, label %104, label %110
89:
  %90 = load i64, ptr %sum
  %91 = load i64, ptr %8
  %92 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %90, i64 %91)
  %93 = extractvalue {i64, i1} %92, 1
  br i1 %93, label %119, label %116
94:
  %95 = bitcast ptr %46 to ptr
  %96 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %95, i32 0, i32 3
  %97 = load i64, ptr addrspace(1) %base
  %98 = bitcast ptr %50 to ptr
  %99 = call i64 %98(ptr %96, i64 %97), !dbg !22
  store i64 %99, ptr %8
  br label %103
100:
  %101 = load i64, ptr addrspace(1) %base
  %102 = call i64 %50(i64 %101), !dbg !23
  store i64 %102, ptr %8
  br label %103
103:
  br label %89
104:
  %105 = bitcast ptr %46 to ptr
  %106 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %105, i32 0, i32 3
  %107 = load ptr, ptr %51
  %108 = call ptr addrspace(1) %107(ptr %50, ptr %84, i64 1, i1 1, ptr %106), !dbg !28
  %109 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %108), !dbg !29
  store i64 %109, ptr %8
  br label %115
110:
  %111 = addrspacecast ptr addrspace(1) null to ptr
  %112 = load ptr, ptr %51
  %113 = call ptr addrspace(1) %112(ptr %50, ptr %84, i64 1, i1 0, ptr %111), !dbg !30
  %114 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %113), !dbg !31
  store i64 %114, ptr %8
  br label %115
115:
  br label %89
116:
  %117 = extractvalue {i64, i1} %92, 0
  store i64 %117, ptr %9
  %118 = load i64, ptr %9
  store i64 %118, ptr %sum
  br label %55
119:
  %120 = call ptr addrspace(1) @_bal_panic_construct(i64 5377), !dbg !18
  store ptr addrspace(1) %120, ptr %11
  br label %59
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
  %base = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %20, label %9
9:
  store i64 %1, ptr %x
  %10 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %v
  %12 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %13 = load i64, ptr addrspace(1) %12
  store i64 %13, ptr %base
  %14 = load i64, ptr %v
  %15 = load i64, ptr %x
  %16 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %14, i64 %15)
  %17 = extractvalue {i64, i1} %16, 1
  br i1 %17, label %28, label %22
18:
  %19 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !41
  unreachable
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !39
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !40
  unreachable
22:
  %23 = extractvalue {i64, i1} %16, 0
  store i64 %23, ptr %3
  %24 = load i64, ptr %3
  %25 = load i64, ptr %base
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %24, i64 %25)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %33, label %30
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !39
  store ptr addrspace(1) %29, ptr %5
  br label %18
30:
  %31 = extractvalue {i64, i1} %26, 0
  store i64 %31, ptr %4
  %32 = load i64, ptr %4
  ret i64 %32
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !39
  store ptr addrspace(1) %34, ptr %5
  br label %18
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
