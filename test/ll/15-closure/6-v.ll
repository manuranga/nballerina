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
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !12
  %b = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %37, label %10
10:
  store i64 5, ptr addrspace(1) %a
  store i64 10, ptr addrspace(1) %b
  %11 = load i64, ptr addrspace(1) %a
  %12 = load i64, ptr addrspace(1) %b
  %13 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !15
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %14, i32 0, i32 3
  %16 = getelementptr inbounds {i64, i64}, ptr %15, i32 0, i32 0
  store i64 %11, ptr %16
  %17 = getelementptr inbounds {i64, i64}, ptr %15, i32 0, i32 1
  store i64 %12, ptr %17
  %18 = bitcast ptr @_Bi04root0 to ptr
  %19 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %14, i32 0, i32 0
  store ptr %18, ptr %19
  %20 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %14, i32 0, i32 1
  store ptr @.anonFunction1, ptr %20
  %21 = getelementptr inbounds {ptr, ptr, i64, {i64, i64}}, ptr %14, i32 0, i32 2
  store i64 2, ptr %21
  %22 = addrspacecast ptr %14 to ptr addrspace(1)
  %23 = getelementptr i8, ptr addrspace(1) %22, i64 648518346341351429
  store ptr addrspace(1) %23, ptr %3
  %24 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %24, ptr %f
  %25 = load ptr addrspace(1), ptr %f
  %26 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 72057594037927928)
  %27 = addrspacecast ptr addrspace(1) %26 to ptr
  %28 = bitcast ptr %27 to ptr
  %29 = getelementptr inbounds {ptr, ptr}, ptr %28, i32 0, i32 0
  %30 = load ptr, ptr %29
  %31 = getelementptr inbounds {ptr, ptr}, ptr %28, i32 0, i32 1
  %32 = load ptr, ptr %31
  %33 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %30, i32 0, i32 1
  %34 = load ptr addrspace(1), ptr %f
  %35 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %34, i64 4)
  %36 = icmp ne ptr addrspace(1) %35, null
  br i1 %36, label %39, label %43
37:
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %38), !dbg !14
  unreachable
39:
  %40 = load ptr addrspace(1), ptr %f
  %41 = call i1 @_bal_function_is_closure(ptr addrspace(1) %40), !dbg !16
  %42 = call i1 @llvm.expect.i1(i1 %41, i1 0)
  br i1 %42, label %65, label %70
43:
  %44 = and i64 72057594037927935, 5
  %45 = or i64 2449958197289549824, %44
  %46 = getelementptr i8, ptr addrspace(1) null, i64 %45
  %47 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %46), !dbg !19
  %48 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %49 = getelementptr inbounds ptr addrspace(1), ptr %48, i64 0
  store ptr addrspace(1) %47, ptr %49
  %50 = load ptr addrspace(1), ptr %f
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !21
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %73, label %79
53:
  %54 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !26
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 3
  %56 = load ptr addrspace(1), ptr addrspace(1) %55, align 8
  %57 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %58 = load i64, ptr %4
  %59 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %58), !dbg !27
  %60 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %57, i64 0, i64 0
  store ptr addrspace(1) %59, ptr addrspace(1) %60
  %61 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 1
  store i64 1, ptr addrspace(1) %61
  %62 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %63 = getelementptr i8, ptr addrspace(1) %62, i64 864691128455135236
  store ptr addrspace(1) %63, ptr %5
  %64 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %64), !dbg !28
  store ptr addrspace(1) null, ptr %6
  ret void
65:
  %66 = bitcast ptr %28 to ptr
  %67 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %66, i32 0, i32 3
  %68 = bitcast ptr %32 to ptr
  %69 = call i64 %68(ptr %67, i64 5), !dbg !17
  store i64 %69, ptr %4
  br label %72
70:
  %71 = call i64 %32(i64 5), !dbg !18
  store i64 %71, ptr %4
  br label %72
72:
  br label %53
73:
  %74 = bitcast ptr %28 to ptr
  %75 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %74, i32 0, i32 3
  %76 = load ptr, ptr %33
  %77 = call ptr addrspace(1) %76(ptr %32, ptr %48, i64 1, i1 1, ptr %75), !dbg !22
  %78 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %77), !dbg !23
  store i64 %78, ptr %4
  br label %84
79:
  %80 = addrspacecast ptr addrspace(1) null to ptr
  %81 = load ptr, ptr %33
  %82 = call ptr addrspace(1) %81(ptr %32, ptr %48, i64 1, i1 0, ptr %80), !dbg !24
  %83 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %82), !dbg !25
  store i64 %83, ptr %4
  br label %84
84:
  br label %53
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !29
  %x = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !30
  %c = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %a = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %g = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %b = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %25, label %14
14:
  store i64 %1, ptr addrspace(1) %x
  %15 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %16 = load i64, ptr addrspace(1) %15
  store i64 %16, ptr %a
  %17 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %18 = load i64, ptr addrspace(1) %17
  store i64 %18, ptr %b
  %19 = load i64, ptr %a
  store i64 %19, ptr %5
  %20 = load i64, ptr %5
  %21 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %20, i64 2)
  %22 = extractvalue {i64, i1} %21, 1
  br i1 %22, label %61, label %27
23:
  %24 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !45
  unreachable
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !32
  unreachable
27:
  %28 = extractvalue {i64, i1} %21, 0
  store i64 %28, ptr %6
  %29 = load i64, ptr %6
  store i64 %29, ptr addrspace(1) %c
  %30 = load i64, ptr addrspace(1) %x
  %31 = load i64, ptr %a
  %32 = load i64, ptr %b
  %33 = load i64, ptr addrspace(1) %c
  %34 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 4), !dbg !33
  %35 = addrspacecast ptr addrspace(1) %34 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %35, i32 0, i32 3
  %37 = getelementptr inbounds {i64, i64, i64, i64}, ptr %36, i32 0, i32 0
  store i64 %30, ptr %37
  %38 = getelementptr inbounds {i64, i64, i64, i64}, ptr %36, i32 0, i32 1
  store i64 %31, ptr %38
  %39 = getelementptr inbounds {i64, i64, i64, i64}, ptr %36, i32 0, i32 2
  store i64 %32, ptr %39
  %40 = getelementptr inbounds {i64, i64, i64, i64}, ptr %36, i32 0, i32 3
  store i64 %33, ptr %40
  %41 = bitcast ptr @_Bi04root0 to ptr
  %42 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %35, i32 0, i32 0
  store ptr %41, ptr %42
  %43 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %35, i32 0, i32 1
  store ptr @.anonFunction2, ptr %43
  %44 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %35, i32 0, i32 2
  store i64 4, ptr %44
  %45 = addrspacecast ptr %35 to ptr addrspace(1)
  %46 = getelementptr i8, ptr addrspace(1) %45, i64 648518346341351429
  store ptr addrspace(1) %46, ptr %7
  %47 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %47, ptr %g
  %48 = load i64, ptr addrspace(1) %x
  store i64 %48, ptr %8
  %49 = load ptr addrspace(1), ptr %g
  %50 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %49, i64 72057594037927928)
  %51 = addrspacecast ptr addrspace(1) %50 to ptr
  %52 = bitcast ptr %51 to ptr
  %53 = getelementptr inbounds {ptr, ptr}, ptr %52, i32 0, i32 0
  %54 = load ptr, ptr %53
  %55 = getelementptr inbounds {ptr, ptr}, ptr %52, i32 0, i32 1
  %56 = load ptr, ptr %55
  %57 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %54, i32 0, i32 1
  %58 = load ptr addrspace(1), ptr %g
  %59 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %58, i64 4)
  %60 = icmp ne ptr addrspace(1) %59, null
  br i1 %60, label %63, label %67
61:
  %62 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !31
  store ptr addrspace(1) %62, ptr %10
  br label %23
63:
  %64 = load ptr addrspace(1), ptr %g
  %65 = call i1 @_bal_function_is_closure(ptr addrspace(1) %64), !dbg !34
  %66 = call i1 @llvm.expect.i1(i1 %65, i1 0)
  br i1 %66, label %78, label %84
67:
  %68 = load i64, ptr %8
  %69 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %68), !dbg !37
  %70 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %69), !dbg !38
  %71 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !39
  %72 = getelementptr inbounds ptr addrspace(1), ptr %71, i64 0
  store ptr addrspace(1) %70, ptr %72
  %73 = load ptr addrspace(1), ptr %g
  %74 = call i1 @_bal_function_is_closure(ptr addrspace(1) %73), !dbg !40
  %75 = call i1 @llvm.expect.i1(i1 %74, i1 0)
  br i1 %75, label %88, label %94
76:
  %77 = load i64, ptr %9
  ret i64 %77
78:
  %79 = bitcast ptr %52 to ptr
  %80 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %79, i32 0, i32 3
  %81 = load i64, ptr %8
  %82 = bitcast ptr %56 to ptr
  %83 = call i64 %82(ptr %80, i64 %81), !dbg !35
  store i64 %83, ptr %9
  br label %87
84:
  %85 = load i64, ptr %8
  %86 = call i64 %56(i64 %85), !dbg !36
  store i64 %86, ptr %9
  br label %87
87:
  br label %76
88:
  %89 = bitcast ptr %52 to ptr
  %90 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %89, i32 0, i32 3
  %91 = load ptr, ptr %57
  %92 = call ptr addrspace(1) %91(ptr %56, ptr %71, i64 1, i1 1, ptr %90), !dbg !41
  %93 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %92), !dbg !42
  store i64 %93, ptr %9
  br label %99
94:
  %95 = addrspacecast ptr addrspace(1) null to ptr
  %96 = load ptr, ptr %57
  %97 = call ptr addrspace(1) %96(ptr %56, ptr %71, i64 1, i1 0, ptr %95), !dbg !43
  %98 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %97), !dbg !44
  store i64 %98, ptr %9
  br label %99
99:
  br label %76
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %y = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %a = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %b = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %c = alloca i64
  %9 = alloca i64
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %31, label %15
15:
  store i64 %1, ptr %y
  %16 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %17 = load i64, ptr addrspace(1) %16
  store i64 %17, ptr %x
  %18 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %19 = load i64, ptr addrspace(1) %18
  store i64 %19, ptr %a
  %20 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %21 = load i64, ptr addrspace(1) %20
  store i64 %21, ptr %b
  %22 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %23 = load i64, ptr addrspace(1) %22
  store i64 %23, ptr %c
  %24 = load i64, ptr %x
  store i64 %24, ptr %3
  %25 = load i64, ptr %3
  %26 = load i64, ptr %y
  %27 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %25, i64 %26)
  %28 = extractvalue {i64, i1} %27, 1
  br i1 %28, label %40, label %33
29:
  %30 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !48
  unreachable
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !47
  unreachable
33:
  %34 = extractvalue {i64, i1} %27, 0
  store i64 %34, ptr %4
  %35 = load i64, ptr %a
  store i64 %35, ptr %5
  %36 = load i64, ptr %4
  %37 = load i64, ptr %5
  %38 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %36, i64 %37)
  %39 = extractvalue {i64, i1} %38, 1
  br i1 %39, label %49, label %42
40:
  %41 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %41, ptr %11
  br label %29
42:
  %43 = extractvalue {i64, i1} %38, 0
  store i64 %43, ptr %6
  %44 = load i64, ptr %b
  store i64 %44, ptr %7
  %45 = load i64, ptr %6
  %46 = load i64, ptr %7
  %47 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %45, i64 %46)
  %48 = extractvalue {i64, i1} %47, 1
  br i1 %48, label %58, label %51
49:
  %50 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %50, ptr %11
  br label %29
51:
  %52 = extractvalue {i64, i1} %47, 0
  store i64 %52, ptr %8
  %53 = load i64, ptr %c
  store i64 %53, ptr %9
  %54 = load i64, ptr %8
  %55 = load i64, ptr %9
  %56 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %54, i64 %55)
  %57 = extractvalue {i64, i1} %56, 1
  br i1 %57, label %63, label %60
58:
  %59 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %59, ptr %11
  br label %29
60:
  %61 = extractvalue {i64, i1} %56, 0
  store i64 %61, ptr %10
  %62 = load i64, ptr %10
  ret i64 %62
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %64, ptr %11
  br label %29
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/6-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 3, column: 16, scope: !5)
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 3, column: 16, scope: !5)
!15 = !DILocation(line: 6, column: 10, scope: !5)
!16 = !DILocation(line: 13, column: 15, scope: !5)
!17 = !DILocation(line: 13, column: 15, scope: !5)
!18 = !DILocation(line: 13, column: 15, scope: !5)
!19 = !DILocation(line: 13, column: 15, scope: !5)
!20 = !DILocation(line: 13, column: 15, scope: !5)
!21 = !DILocation(line: 13, column: 15, scope: !5)
!22 = !DILocation(line: 13, column: 15, scope: !5)
!23 = !DILocation(line: 13, column: 15, scope: !5)
!24 = !DILocation(line: 13, column: 15, scope: !5)
!25 = !DILocation(line: 13, column: 15, scope: !5)
!26 = !DILocation(line: 13, column: 15, scope: !5)
!27 = !DILocation(line: 13, column: 15, scope: !5)
!28 = !DILocation(line: 13, column: 4, scope: !5)
!29 = !DILocation(line: 6, column: 10, scope: !7)
!30 = !DILocation(line: 6, column: 10, scope: !7)
!31 = !DILocation(line: 0, column: 0, scope: !7)
!32 = !DILocation(line: 6, column: 10, scope: !7)
!33 = !DILocation(line: 8, column: 14, scope: !7)
!34 = !DILocation(line: 11, column: 15, scope: !7)
!35 = !DILocation(line: 11, column: 15, scope: !7)
!36 = !DILocation(line: 11, column: 15, scope: !7)
!37 = !DILocation(line: 11, column: 15, scope: !7)
!38 = !DILocation(line: 11, column: 15, scope: !7)
!39 = !DILocation(line: 11, column: 15, scope: !7)
!40 = !DILocation(line: 11, column: 15, scope: !7)
!41 = !DILocation(line: 11, column: 15, scope: !7)
!42 = !DILocation(line: 11, column: 15, scope: !7)
!43 = !DILocation(line: 11, column: 15, scope: !7)
!44 = !DILocation(line: 11, column: 15, scope: !7)
!45 = !DILocation(line: 12, column: 4, scope: !7)
!46 = !DILocation(line: 0, column: 0, scope: !9)
!47 = !DILocation(line: 8, column: 14, scope: !9)
!48 = !DILocation(line: 10, column: 8, scope: !9)
