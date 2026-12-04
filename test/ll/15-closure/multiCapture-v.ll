@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %i = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %40, label %16
16:
  store i64 5, ptr addrspace(1) %a
  %17 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 3
  %20 = getelementptr inbounds {ptr addrspace(1)}, ptr %19, i32 0, i32 0
  store ptr addrspace(1) %a, ptr %20
  %21 = bitcast ptr @_Bi04root0 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 0
  store ptr %21, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 1
  store ptr @.anonFunction1, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %18, i32 0, i32 2
  store i64 1, ptr %24
  %25 = addrspacecast ptr %18 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 648518346341351429
  store ptr addrspace(1) %26, ptr %2
  %27 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %27, ptr %f1
  %28 = load ptr addrspace(1), ptr %f1
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 72057594037927928)
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = bitcast ptr %30 to ptr
  %32 = getelementptr inbounds {ptr, ptr}, ptr %31, i32 0, i32 0
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {ptr, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr, ptr %34
  %36 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %33, i32 0, i32 1
  %37 = load ptr addrspace(1), ptr %f1
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %39 = icmp ne ptr addrspace(1) %38, null
  br i1 %39, label %42, label %46
40:
  %41 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !13
  unreachable
42:
  %43 = load ptr addrspace(1), ptr %f1
  %44 = call i1 @_bal_function_is_closure(ptr addrspace(1) %43), !dbg !15
  %45 = call i1 @llvm.expect.i1(i1 %44, i1 0)
  br i1 %45, label %82, label %87
46:
  %47 = and i64 72057594037927935, 10
  %48 = or i64 2449958197289549824, %47
  %49 = getelementptr i8, ptr addrspace(1) null, i64 %48
  %50 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %49), !dbg !18
  %51 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !19
  %52 = getelementptr inbounds ptr addrspace(1), ptr %51, i64 0
  store ptr addrspace(1) %50, ptr %52
  %53 = load ptr addrspace(1), ptr %f1
  %54 = call i1 @_bal_function_is_closure(ptr addrspace(1) %53), !dbg !20
  %55 = call i1 @llvm.expect.i1(i1 %54, i1 0)
  br i1 %55, label %90, label %95
56:
  %57 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %57, ptr %f
  %58 = load i64, ptr addrspace(1) %a
  store i64 %58, ptr %4
  %59 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 3
  %61 = load ptr addrspace(1), ptr addrspace(1) %60, align 8
  %62 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %63 = load i64, ptr %4
  %64 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %63), !dbg !24
  %65 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %62, i64 0, i64 0
  store ptr addrspace(1) %64, ptr addrspace(1) %65
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 1
  store i64 1, ptr addrspace(1) %66
  %67 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %68 = getelementptr i8, ptr addrspace(1) %67, i64 864691128455135236
  store ptr addrspace(1) %68, ptr %5
  %69 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %69), !dbg !25
  store ptr addrspace(1) null, ptr %6
  %70 = load ptr addrspace(1), ptr %f
  %71 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %70, i64 72057594037927928)
  %72 = addrspacecast ptr addrspace(1) %71 to ptr
  %73 = bitcast ptr %72 to ptr
  %74 = getelementptr inbounds {ptr, ptr}, ptr %73, i32 0, i32 0
  %75 = load ptr, ptr %74
  %76 = getelementptr inbounds {ptr, ptr}, ptr %73, i32 0, i32 1
  %77 = load ptr, ptr %76
  %78 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %75, i32 0, i32 1
  %79 = load ptr addrspace(1), ptr %f
  %80 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %79, i64 4)
  %81 = icmp ne ptr addrspace(1) %80, null
  br i1 %81, label %100, label %104
82:
  %83 = bitcast ptr %31 to ptr
  %84 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %83, i32 0, i32 3
  %85 = bitcast ptr %35 to ptr
  %86 = call ptr addrspace(1) %85(ptr %84, i64 10), !dbg !16
  store ptr addrspace(1) %86, ptr %3
  br label %89
87:
  %88 = call ptr addrspace(1) %35(i64 10), !dbg !17
  store ptr addrspace(1) %88, ptr %3
  br label %89
89:
  br label %56
90:
  %91 = bitcast ptr %31 to ptr
  %92 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %91, i32 0, i32 3
  %93 = load ptr, ptr %36
  %94 = call ptr addrspace(1) %93(ptr %35, ptr %51, i64 1, i1 1, ptr %92), !dbg !21
  store ptr addrspace(1) %94, ptr %3
  br label %99
95:
  %96 = addrspacecast ptr addrspace(1) null to ptr
  %97 = load ptr, ptr %36
  %98 = call ptr addrspace(1) %97(ptr %35, ptr %51, i64 1, i1 0, ptr %96), !dbg !22
  store ptr addrspace(1) %98, ptr %3
  br label %99
99:
  br label %56
100:
  %101 = load ptr addrspace(1), ptr %f
  %102 = call i1 @_bal_function_is_closure(ptr addrspace(1) %101), !dbg !26
  %103 = call i1 @llvm.expect.i1(i1 %102, i1 0)
  br i1 %103, label %139, label %144
104:
  %105 = and i64 72057594037927935, 20
  %106 = or i64 2449958197289549824, %105
  %107 = getelementptr i8, ptr addrspace(1) null, i64 %106
  %108 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %107), !dbg !29
  %109 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !30
  %110 = getelementptr inbounds ptr addrspace(1), ptr %109, i64 0
  store ptr addrspace(1) %108, ptr %110
  %111 = load ptr addrspace(1), ptr %f
  %112 = call i1 @_bal_function_is_closure(ptr addrspace(1) %111), !dbg !31
  %113 = call i1 @llvm.expect.i1(i1 %112, i1 0)
  br i1 %113, label %147, label %153
114:
  %115 = load i64, ptr %7
  store i64 %115, ptr %i
  %116 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %117 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %116, i64 0, i32 3
  %118 = load ptr addrspace(1), ptr addrspace(1) %117, align 8
  %119 = bitcast ptr addrspace(1) %118 to ptr addrspace(1)
  %120 = load i64, ptr %i
  %121 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %120), !dbg !37
  %122 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %119, i64 0, i64 0
  store ptr addrspace(1) %121, ptr addrspace(1) %122
  %123 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %116, i64 0, i32 1
  store i64 1, ptr addrspace(1) %123
  %124 = bitcast ptr addrspace(1) %116 to ptr addrspace(1)
  %125 = getelementptr i8, ptr addrspace(1) %124, i64 864691128455135236
  store ptr addrspace(1) %125, ptr %8
  %126 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %126), !dbg !38
  store ptr addrspace(1) null, ptr %9
  %127 = load i64, ptr addrspace(1) %a
  store i64 %127, ptr %10
  %128 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !39
  %129 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %128, i64 0, i32 3
  %130 = load ptr addrspace(1), ptr addrspace(1) %129, align 8
  %131 = bitcast ptr addrspace(1) %130 to ptr addrspace(1)
  %132 = load i64, ptr %10
  %133 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %132), !dbg !40
  %134 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %131, i64 0, i64 0
  store ptr addrspace(1) %133, ptr addrspace(1) %134
  %135 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %128, i64 0, i32 1
  store i64 1, ptr addrspace(1) %135
  %136 = bitcast ptr addrspace(1) %128 to ptr addrspace(1)
  %137 = getelementptr i8, ptr addrspace(1) %136, i64 864691128455135236
  store ptr addrspace(1) %137, ptr %11
  %138 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %138), !dbg !41
  store ptr addrspace(1) null, ptr %12
  ret void
139:
  %140 = bitcast ptr %73 to ptr
  %141 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %140, i32 0, i32 3
  %142 = bitcast ptr %77 to ptr
  %143 = call i64 %142(ptr %141, i64 20), !dbg !27
  store i64 %143, ptr %7
  br label %146
144:
  %145 = call i64 %77(i64 20), !dbg !28
  store i64 %145, ptr %7
  br label %146
146:
  br label %114
147:
  %148 = bitcast ptr %73 to ptr
  %149 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %148, i32 0, i32 3
  %150 = load ptr, ptr %78
  %151 = call ptr addrspace(1) %150(ptr %77, ptr %109, i64 1, i1 1, ptr %149), !dbg !32
  %152 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %151), !dbg !33
  store i64 %152, ptr %7
  br label %158
153:
  %154 = addrspacecast ptr addrspace(1) null to ptr
  %155 = load ptr, ptr %78
  %156 = call ptr addrspace(1) %155(ptr %77, ptr %109, i64 1, i1 0, ptr %154), !dbg !34
  %157 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %156), !dbg !35
  store i64 %157, ptr %7
  br label %158
158:
  br label %114
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %y = alloca i64
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !42
  %b = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %22, label %11
11:
  store i64 %1, ptr %y
  %12 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load ptr addrspace(1), ptr addrspace(1) %12
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %4
  %15 = load i64, ptr %4
  store i64 %15, ptr addrspace(1) %b
  %16 = load i64, ptr addrspace(1) %13
  %17 = load i64, ptr %y
  %18 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %16, i64 %17)
  %19 = extractvalue {i64, i1} %18, 1
  br i1 %19, label %39, label %24
20:
  %21 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !46
  unreachable
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !43
  call void @_bal_panic(ptr addrspace(1) %23), !dbg !44
  unreachable
24:
  %25 = extractvalue {i64, i1} %18, 0
  store i64 %25, ptr %5
  %26 = load i64, ptr %5
  store i64 %26, ptr addrspace(1) %13
  %27 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !45
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %28, i32 0, i32 3
  %30 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %29, i32 0, i32 0
  store ptr addrspace(1) %13, ptr %30
  %31 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %29, i32 0, i32 1
  store ptr addrspace(1) %b, ptr %31
  %32 = bitcast ptr @_Bi04root2 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %28, i32 0, i32 0
  store ptr %32, ptr %33
  %34 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %28, i32 0, i32 1
  store ptr @.anonFunction2, ptr %34
  %35 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %28, i32 0, i32 2
  store i64 2, ptr %35
  %36 = addrspacecast ptr %28 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 648518346341351429
  store ptr addrspace(1) %37, ptr %6
  %38 = load ptr addrspace(1), ptr %6
  ret ptr addrspace(1) %38
39:
  %40 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !43
  store ptr addrspace(1) %40, ptr %7
  br label %20
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %22, label %11
11:
  store i64 %1, ptr %x
  %12 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load ptr addrspace(1), ptr addrspace(1) %12
  %14 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load ptr addrspace(1), ptr addrspace(1) %14
  %16 = load i64, ptr addrspace(1) %13
  %17 = load i64, ptr %x
  %18 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %16, i64 %17)
  %19 = extractvalue {i64, i1} %18, 1
  br i1 %19, label %33, label %24
20:
  %21 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !49
  unreachable
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !47
  call void @_bal_panic(ptr addrspace(1) %23), !dbg !48
  unreachable
24:
  %25 = extractvalue {i64, i1} %18, 0
  store i64 %25, ptr %3
  %26 = load i64, ptr %3
  store i64 %26, ptr addrspace(1) %13
  %27 = load i64, ptr addrspace(1) %13
  store i64 %27, ptr %4
  %28 = load i64, ptr addrspace(1) %15
  store i64 %28, ptr %5
  %29 = load i64, ptr %4
  %30 = load i64, ptr %5
  %31 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %29, i64 %30)
  %32 = extractvalue {i64, i1} %31, 1
  br i1 %32, label %38, label %35
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !47
  store ptr addrspace(1) %34, ptr %7
  br label %20
35:
  %36 = extractvalue {i64, i1} %31, 0
  store i64 %36, ptr %6
  %37 = load i64, ptr %6
  ret i64 %37
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !47
  store ptr addrspace(1) %39, ptr %7
  br label %20
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/multiCapture-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 4, column: 16, scope: !5)
!14 = !DILocation(line: 6, column: 12, scope: !5)
!15 = !DILocation(line: 14, column: 10, scope: !5)
!16 = !DILocation(line: 14, column: 10, scope: !5)
!17 = !DILocation(line: 14, column: 10, scope: !5)
!18 = !DILocation(line: 14, column: 10, scope: !5)
!19 = !DILocation(line: 14, column: 10, scope: !5)
!20 = !DILocation(line: 14, column: 10, scope: !5)
!21 = !DILocation(line: 14, column: 10, scope: !5)
!22 = !DILocation(line: 14, column: 10, scope: !5)
!23 = !DILocation(line: 15, column: 15, scope: !5)
!24 = !DILocation(line: 15, column: 15, scope: !5)
!25 = !DILocation(line: 15, column: 4, scope: !5)
!26 = !DILocation(line: 16, column: 12, scope: !5)
!27 = !DILocation(line: 16, column: 12, scope: !5)
!28 = !DILocation(line: 16, column: 12, scope: !5)
!29 = !DILocation(line: 16, column: 12, scope: !5)
!30 = !DILocation(line: 16, column: 12, scope: !5)
!31 = !DILocation(line: 16, column: 12, scope: !5)
!32 = !DILocation(line: 16, column: 12, scope: !5)
!33 = !DILocation(line: 16, column: 12, scope: !5)
!34 = !DILocation(line: 16, column: 12, scope: !5)
!35 = !DILocation(line: 16, column: 12, scope: !5)
!36 = !DILocation(line: 17, column: 15, scope: !5)
!37 = !DILocation(line: 17, column: 15, scope: !5)
!38 = !DILocation(line: 17, column: 4, scope: !5)
!39 = !DILocation(line: 18, column: 15, scope: !5)
!40 = !DILocation(line: 18, column: 15, scope: !5)
!41 = !DILocation(line: 18, column: 4, scope: !5)
!42 = !DILocation(line: 6, column: 12, scope: !7)
!43 = !DILocation(line: 0, column: 0, scope: !7)
!44 = !DILocation(line: 6, column: 12, scope: !7)
!45 = !DILocation(line: 9, column: 15, scope: !7)
!46 = !DILocation(line: 13, column: 4, scope: !7)
!47 = !DILocation(line: 0, column: 0, scope: !9)
!48 = !DILocation(line: 9, column: 15, scope: !9)
!49 = !DILocation(line: 12, column: 8, scope: !9)
