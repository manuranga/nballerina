@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %v = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %x = alloca ptr addrspace(1)
  %x.1 = alloca i64
  %x.2 = alloca ptr addrspace(1)
  %2 = alloca i1
  %f = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %59, label %13
13:
  store i64 1, ptr addrspace(1) %v
  %14 = and i64 72057594037927935, 2
  %15 = or i64 2449958197289549824, %14
  %16 = getelementptr i8, ptr addrspace(1) null, i64 %15
  store ptr addrspace(1) %16, ptr %x
  %17 = load ptr addrspace(1), ptr %x
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = ptrtoint ptr %18 to i64
  %20 = and i64 %19, 2233785415175766016
  %21 = icmp eq i64 %20, 144115188075855872
  br i1 %21, label %22, label %28
22:
  %23 = load ptr addrspace(1), ptr %x
  %24 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %23), !dbg !12
  store i64 %24, ptr %x.1
  %25 = load i64, ptr addrspace(1) %v
  %26 = icmp sgt i64 %25, 0
  store i1 %26, ptr %2
  %27 = load i1, ptr %2
  br i1 %27, label %30, label %56
28:
  %29 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %29, ptr %x.2
  br label %56
30:
  %31 = load i64, ptr %x.1
  %32 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !13
  %33 = addrspacecast ptr addrspace(1) %32 to ptr
  %34 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %33, i32 0, i32 3
  %35 = getelementptr inbounds {ptr addrspace(1), i64}, ptr %34, i32 0, i32 0
  store ptr addrspace(1) %v, ptr %35
  %36 = getelementptr inbounds {ptr addrspace(1), i64}, ptr %34, i32 0, i32 1
  store i64 %31, ptr %36
  %37 = bitcast ptr @_Bi04root0 to ptr
  %38 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %33, i32 0, i32 0
  store ptr %37, ptr %38
  %39 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %33, i32 0, i32 1
  store ptr @.anonFunction1, ptr %39
  %40 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %33, i32 0, i32 2
  store i64 2, ptr %40
  %41 = addrspacecast ptr %33 to ptr addrspace(1)
  %42 = getelementptr i8, ptr addrspace(1) %41, i64 648518346341351429
  store ptr addrspace(1) %42, ptr %3
  %43 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %43, ptr %f
  %44 = load ptr addrspace(1), ptr %f
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 72057594037927928)
  %46 = addrspacecast ptr addrspace(1) %45 to ptr
  %47 = bitcast ptr %46 to ptr
  %48 = getelementptr inbounds {ptr, ptr}, ptr %47, i32 0, i32 0
  %49 = load ptr, ptr %48
  %50 = getelementptr inbounds {ptr, ptr}, ptr %47, i32 0, i32 1
  %51 = load ptr, ptr %50
  %52 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %49, i32 0, i32 1
  %53 = load ptr addrspace(1), ptr %f
  %54 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %53, i64 4)
  %55 = icmp ne ptr addrspace(1) %54, null
  br i1 %55, label %61, label %65
56:
  ret void
57:
  %58 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %58), !dbg !26
  unreachable
59:
  %60 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %60), !dbg !11
  unreachable
61:
  %62 = load ptr addrspace(1), ptr %f
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !14
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %76, label %81
65:
  %66 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !17
  %67 = load ptr addrspace(1), ptr %f
  %68 = call i1 @_bal_function_is_closure(ptr addrspace(1) %67), !dbg !18
  %69 = call i1 @llvm.expect.i1(i1 %68, i1 0)
  br i1 %69, label %84, label %90
70:
  %71 = load i64, ptr addrspace(1) %v
  store i64 %71, ptr %5
  %72 = load i64, ptr %4
  %73 = load i64, ptr %5
  %74 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %72, i64 %73)
  %75 = extractvalue {i64, i1} %74, 1
  br i1 %75, label %109, label %96
76:
  %77 = bitcast ptr %47 to ptr
  %78 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %77, i32 0, i32 3
  %79 = bitcast ptr %51 to ptr
  %80 = call i64 %79(ptr %78), !dbg !15
  store i64 %80, ptr %4
  br label %83
81:
  %82 = call i64 %51(), !dbg !16
  store i64 %82, ptr %4
  br label %83
83:
  br label %70
84:
  %85 = bitcast ptr %47 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %52
  %88 = call ptr addrspace(1) %87(ptr %51, ptr %66, i64 0, i1 1, ptr %86), !dbg !19
  %89 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %88), !dbg !20
  store i64 %89, ptr %4
  br label %95
90:
  %91 = addrspacecast ptr addrspace(1) null to ptr
  %92 = load ptr, ptr %52
  %93 = call ptr addrspace(1) %92(ptr %51, ptr %66, i64 0, i1 0, ptr %91), !dbg !21
  %94 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %93), !dbg !22
  store i64 %94, ptr %4
  br label %95
95:
  br label %70
96:
  %97 = extractvalue {i64, i1} %74, 0
  store i64 %97, ptr %6
  %98 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %99 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 3
  %100 = load ptr addrspace(1), ptr addrspace(1) %99, align 8
  %101 = bitcast ptr addrspace(1) %100 to ptr addrspace(1)
  %102 = load i64, ptr %6
  %103 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %102), !dbg !24
  %104 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %101, i64 0, i64 0
  store ptr addrspace(1) %103, ptr addrspace(1) %104
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 1
  store i64 1, ptr addrspace(1) %105
  %106 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %107 = getelementptr i8, ptr addrspace(1) %106, i64 864691128455135236
  store ptr addrspace(1) %107, ptr %7
  %108 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %108), !dbg !25
  store ptr addrspace(1) null, ptr %8
  br label %56
109:
  %110 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !10
  store ptr addrspace(1) %110, ptr %9
  br label %57
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %x = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %18, label %7
7:
  %8 = getelementptr {ptr addrspace(1), i64}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load ptr addrspace(1), ptr addrspace(1) %8
  %10 = getelementptr {ptr addrspace(1), i64}, ptr addrspace(1) %0, i32 0, i32 1
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %x
  %12 = load i64, ptr addrspace(1) %9
  %13 = load i64, ptr %x
  %14 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %12, i64 %13)
  %15 = extractvalue {i64, i1} %14, 1
  br i1 %15, label %24, label %20
16:
  %17 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !29
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !28
  unreachable
20:
  %21 = extractvalue {i64, i1} %14, 0
  store i64 %21, ptr %2
  %22 = load i64, ptr %2
  store i64 %22, ptr addrspace(1) %9
  %23 = load i64, ptr %x
  ret i64 %23
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !27
  store ptr addrspace(1) %25, ptr %3
  br label %16
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowFinal5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 3, column: 16, scope: !5)
!10 = !DILocation(line: 0, column: 0, scope: !5)
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 12, column: 5, scope: !5)
!13 = !DILocation(line: 7, column: 36, scope: !5)
!14 = !DILocation(line: 11, column: 19, scope: !5)
!15 = !DILocation(line: 11, column: 19, scope: !5)
!16 = !DILocation(line: 11, column: 19, scope: !5)
!17 = !DILocation(line: 11, column: 19, scope: !5)
!18 = !DILocation(line: 11, column: 19, scope: !5)
!19 = !DILocation(line: 11, column: 19, scope: !5)
!20 = !DILocation(line: 11, column: 19, scope: !5)
!21 = !DILocation(line: 11, column: 19, scope: !5)
!22 = !DILocation(line: 11, column: 19, scope: !5)
!23 = !DILocation(line: 11, column: 19, scope: !5)
!24 = !DILocation(line: 11, column: 19, scope: !5)
!25 = !DILocation(line: 11, column: 8, scope: !5)
!26 = !DILocation(line: 13, column: 0, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 7, column: 36, scope: !7)
!29 = !DILocation(line: 10, column: 8, scope: !7)
