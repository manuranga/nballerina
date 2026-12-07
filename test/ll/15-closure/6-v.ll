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
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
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
  %g = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %b = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %22, label %12
12:
  store i64 %1, ptr addrspace(1) %x
  %13 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %a
  %15 = getelementptr {i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %16 = load i64, ptr addrspace(1) %15
  store i64 %16, ptr %b
  %17 = load i64, ptr %a
  %18 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %17, i64 2)
  %19 = extractvalue {i64, i1} %18, 1
  br i1 %19, label %57, label %24
20:
  %21 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !45
  unreachable
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %23), !dbg !32
  unreachable
24:
  %25 = extractvalue {i64, i1} %18, 0
  store i64 %25, ptr %5
  %26 = load i64, ptr %5
  store i64 %26, ptr addrspace(1) %c
  %27 = load i64, ptr addrspace(1) %x
  %28 = load i64, ptr %a
  %29 = load i64, ptr %b
  %30 = load i64, ptr addrspace(1) %c
  %31 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 4), !dbg !33
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %32, i32 0, i32 3
  %34 = getelementptr inbounds {i64, i64, i64, i64}, ptr %33, i32 0, i32 0
  store i64 %27, ptr %34
  %35 = getelementptr inbounds {i64, i64, i64, i64}, ptr %33, i32 0, i32 1
  store i64 %28, ptr %35
  %36 = getelementptr inbounds {i64, i64, i64, i64}, ptr %33, i32 0, i32 2
  store i64 %29, ptr %36
  %37 = getelementptr inbounds {i64, i64, i64, i64}, ptr %33, i32 0, i32 3
  store i64 %30, ptr %37
  %38 = bitcast ptr @_Bi04root0 to ptr
  %39 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %32, i32 0, i32 0
  store ptr %38, ptr %39
  %40 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %32, i32 0, i32 1
  store ptr @.anonFunction2, ptr %40
  %41 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64, i64}}, ptr %32, i32 0, i32 2
  store i64 4, ptr %41
  %42 = addrspacecast ptr %32 to ptr addrspace(1)
  %43 = getelementptr i8, ptr addrspace(1) %42, i64 648518346341351429
  store ptr addrspace(1) %43, ptr %6
  %44 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %44, ptr %g
  %45 = load ptr addrspace(1), ptr %g
  %46 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %45, i64 72057594037927928)
  %47 = addrspacecast ptr addrspace(1) %46 to ptr
  %48 = bitcast ptr %47 to ptr
  %49 = getelementptr inbounds {ptr, ptr}, ptr %48, i32 0, i32 0
  %50 = load ptr, ptr %49
  %51 = getelementptr inbounds {ptr, ptr}, ptr %48, i32 0, i32 1
  %52 = load ptr, ptr %51
  %53 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %50, i32 0, i32 1
  %54 = load ptr addrspace(1), ptr %g
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 4)
  %56 = icmp ne ptr addrspace(1) %55, null
  br i1 %56, label %59, label %63
57:
  %58 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !31
  store ptr addrspace(1) %58, ptr %8
  br label %20
59:
  %60 = load ptr addrspace(1), ptr %g
  %61 = call i1 @_bal_function_is_closure(ptr addrspace(1) %60), !dbg !34
  %62 = call i1 @llvm.expect.i1(i1 %61, i1 0)
  br i1 %62, label %74, label %80
63:
  %64 = load i64, ptr addrspace(1) %x
  %65 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %64), !dbg !37
  %66 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %65), !dbg !38
  %67 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !39
  %68 = getelementptr inbounds ptr addrspace(1), ptr %67, i64 0
  store ptr addrspace(1) %66, ptr %68
  %69 = load ptr addrspace(1), ptr %g
  %70 = call i1 @_bal_function_is_closure(ptr addrspace(1) %69), !dbg !40
  %71 = call i1 @llvm.expect.i1(i1 %70, i1 0)
  br i1 %71, label %84, label %90
72:
  %73 = load i64, ptr %7
  ret i64 %73
74:
  %75 = bitcast ptr %48 to ptr
  %76 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %75, i32 0, i32 3
  %77 = load i64, ptr addrspace(1) %x
  %78 = bitcast ptr %52 to ptr
  %79 = call i64 %78(ptr %76, i64 %77), !dbg !35
  store i64 %79, ptr %7
  br label %83
80:
  %81 = load i64, ptr addrspace(1) %x
  %82 = call i64 %52(i64 %81), !dbg !36
  store i64 %82, ptr %7
  br label %83
83:
  br label %72
84:
  %85 = bitcast ptr %48 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %53
  %88 = call ptr addrspace(1) %87(ptr %52, ptr %67, i64 1, i1 1, ptr %86), !dbg !41
  %89 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %88), !dbg !42
  store i64 %89, ptr %7
  br label %95
90:
  %91 = addrspacecast ptr addrspace(1) null to ptr
  %92 = load ptr, ptr %53
  %93 = call ptr addrspace(1) %92(ptr %52, ptr %67, i64 1, i1 0, ptr %91), !dbg !43
  %94 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %93), !dbg !44
  store i64 %94, ptr %7
  br label %95
95:
  br label %72
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %y = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %a = alloca i64
  %4 = alloca i64
  %b = alloca i64
  %5 = alloca i64
  %c = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %26, label %11
11:
  store i64 %1, ptr %y
  %12 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load i64, ptr addrspace(1) %12
  store i64 %13, ptr %x
  %14 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %a
  %16 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %17 = load i64, ptr addrspace(1) %16
  store i64 %17, ptr %b
  %18 = getelementptr {i64, i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %19 = load i64, ptr addrspace(1) %18
  store i64 %19, ptr %c
  %20 = load i64, ptr %x
  %21 = load i64, ptr %y
  %22 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %20, i64 %21)
  %23 = extractvalue {i64, i1} %22, 1
  br i1 %23, label %34, label %28
24:
  %25 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %25), !dbg !48
  unreachable
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %27), !dbg !47
  unreachable
28:
  %29 = extractvalue {i64, i1} %22, 0
  store i64 %29, ptr %3
  %30 = load i64, ptr %3
  %31 = load i64, ptr %a
  %32 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %30, i64 %31)
  %33 = extractvalue {i64, i1} %32, 1
  br i1 %33, label %42, label %36
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %35, ptr %7
  br label %24
36:
  %37 = extractvalue {i64, i1} %32, 0
  store i64 %37, ptr %4
  %38 = load i64, ptr %4
  %39 = load i64, ptr %b
  %40 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %38, i64 %39)
  %41 = extractvalue {i64, i1} %40, 1
  br i1 %41, label %50, label %44
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %43, ptr %7
  br label %24
44:
  %45 = extractvalue {i64, i1} %40, 0
  store i64 %45, ptr %5
  %46 = load i64, ptr %5
  %47 = load i64, ptr %c
  %48 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %46, i64 %47)
  %49 = extractvalue {i64, i1} %48, 1
  br i1 %49, label %55, label %52
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %51, ptr %7
  br label %24
52:
  %53 = extractvalue {i64, i1} %48, 0
  store i64 %53, ptr %6
  %54 = load i64, ptr %6
  ret i64 %54
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !46
  store ptr addrspace(1) %56, ptr %7
  br label %24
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
