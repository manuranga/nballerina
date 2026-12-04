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
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %34, label %9
9:
  store i64 5, ptr addrspace(1) %a
  %10 = load i64, ptr addrspace(1) %a
  %11 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %12 = addrspacecast ptr addrspace(1) %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %12, i32 0, i32 3
  %14 = getelementptr inbounds {i64}, ptr %13, i32 0, i32 0
  store i64 %10, ptr %14
  %15 = bitcast ptr @_Bi04root0 to ptr
  %16 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %12, i32 0, i32 0
  store ptr %15, ptr %16
  %17 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %12, i32 0, i32 1
  store ptr @.anonFunction1, ptr %17
  %18 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %12, i32 0, i32 2
  store i64 1, ptr %18
  %19 = addrspacecast ptr %12 to ptr addrspace(1)
  %20 = getelementptr i8, ptr addrspace(1) %19, i64 648518346341351429
  store ptr addrspace(1) %20, ptr %2
  %21 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %21, ptr %f
  %22 = load ptr addrspace(1), ptr %f
  %23 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %22, i64 72057594037927928)
  %24 = addrspacecast ptr addrspace(1) %23 to ptr
  %25 = bitcast ptr %24 to ptr
  %26 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26
  %28 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 1
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr addrspace(1), ptr %f
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 4)
  %33 = icmp ne ptr addrspace(1) %32, null
  br i1 %33, label %36, label %40
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !13
  unreachable
36:
  %37 = load ptr addrspace(1), ptr %f
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !15
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %62, label %67
40:
  %41 = and i64 72057594037927935, 5
  %42 = or i64 2449958197289549824, %41
  %43 = getelementptr i8, ptr addrspace(1) null, i64 %42
  %44 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %43), !dbg !18
  %45 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !19
  %46 = getelementptr inbounds ptr addrspace(1), ptr %45, i64 0
  store ptr addrspace(1) %44, ptr %46
  %47 = load ptr addrspace(1), ptr %f
  %48 = call i1 @_bal_function_is_closure(ptr addrspace(1) %47), !dbg !20
  %49 = call i1 @llvm.expect.i1(i1 %48, i1 0)
  br i1 %49, label %70, label %76
50:
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i64, ptr %3
  %56 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %55), !dbg !26
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %4
  %61 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !27
  store ptr addrspace(1) null, ptr %5
  ret void
62:
  %63 = bitcast ptr %25 to ptr
  %64 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %63, i32 0, i32 3
  %65 = bitcast ptr %29 to ptr
  %66 = call i64 %65(ptr %64, i64 5), !dbg !16
  store i64 %66, ptr %3
  br label %69
67:
  %68 = call i64 %29(i64 5), !dbg !17
  store i64 %68, ptr %3
  br label %69
69:
  br label %50
70:
  %71 = bitcast ptr %25 to ptr
  %72 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %71, i32 0, i32 3
  %73 = load ptr, ptr %30
  %74 = call ptr addrspace(1) %73(ptr %29, ptr %45, i64 1, i1 1, ptr %72), !dbg !21
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !22
  store i64 %75, ptr %3
  br label %81
76:
  %77 = addrspacecast ptr addrspace(1) null to ptr
  %78 = load ptr, ptr %30
  %79 = call ptr addrspace(1) %78(ptr %29, ptr %45, i64 1, i1 0, ptr %77), !dbg !23
  %80 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %79), !dbg !24
  store i64 %80, ptr %3
  br label %81
81:
  br label %50
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !28
  %x = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !29
  %b = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %a = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %g = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %23, label %14
14:
  store i64 %1, ptr addrspace(1) %x
  %15 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %16 = load i64, ptr addrspace(1) %15
  store i64 %16, ptr %a
  %17 = load i64, ptr %a
  store i64 %17, ptr %5
  %18 = load i64, ptr %5
  %19 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %18, i64 2)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %57, label %25
21:
  %22 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !44
  unreachable
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !30
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !31
  unreachable
25:
  %26 = extractvalue {i64, i1} %19, 0
  store i64 %26, ptr %6
  %27 = load i64, ptr %6
  store i64 %27, ptr addrspace(1) %b
  %28 = load i64, ptr addrspace(1) %x
  %29 = load i64, ptr %a
  %30 = load i64, ptr addrspace(1) %b
  %31 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 3), !dbg !32
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %32, i32 0, i32 3
  %34 = getelementptr inbounds {i64, i64, i64}, ptr %33, i32 0, i32 0
  store i64 %28, ptr %34
  %35 = getelementptr inbounds {i64, i64, i64}, ptr %33, i32 0, i32 1
  store i64 %29, ptr %35
  %36 = getelementptr inbounds {i64, i64, i64}, ptr %33, i32 0, i32 2
  store i64 %30, ptr %36
  %37 = bitcast ptr @_Bi04root0 to ptr
  %38 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %32, i32 0, i32 0
  store ptr %37, ptr %38
  %39 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %32, i32 0, i32 1
  store ptr @.anonFunction2, ptr %39
  %40 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %32, i32 0, i32 2
  store i64 3, ptr %40
  %41 = addrspacecast ptr %32 to ptr addrspace(1)
  %42 = getelementptr i8, ptr addrspace(1) %41, i64 648518346341351429
  store ptr addrspace(1) %42, ptr %7
  %43 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %43, ptr %g
  %44 = load i64, ptr addrspace(1) %x
  store i64 %44, ptr %8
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
  %58 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !30
  store ptr addrspace(1) %58, ptr %10
  br label %21
59:
  %60 = load ptr addrspace(1), ptr %g
  %61 = call i1 @_bal_function_is_closure(ptr addrspace(1) %60), !dbg !33
  %62 = call i1 @llvm.expect.i1(i1 %61, i1 0)
  br i1 %62, label %74, label %80
63:
  %64 = load i64, ptr %8
  %65 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %64), !dbg !36
  %66 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %65), !dbg !37
  %67 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !38
  %68 = getelementptr inbounds ptr addrspace(1), ptr %67, i64 0
  store ptr addrspace(1) %66, ptr %68
  %69 = load ptr addrspace(1), ptr %g
  %70 = call i1 @_bal_function_is_closure(ptr addrspace(1) %69), !dbg !39
  %71 = call i1 @llvm.expect.i1(i1 %70, i1 0)
  br i1 %71, label %84, label %90
72:
  %73 = load i64, ptr %9
  ret i64 %73
74:
  %75 = bitcast ptr %48 to ptr
  %76 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %75, i32 0, i32 3
  %77 = load i64, ptr %8
  %78 = bitcast ptr %52 to ptr
  %79 = call i64 %78(ptr %76, i64 %77), !dbg !34
  store i64 %79, ptr %9
  br label %83
80:
  %81 = load i64, ptr %8
  %82 = call i64 %52(i64 %81), !dbg !35
  store i64 %82, ptr %9
  br label %83
83:
  br label %72
84:
  %85 = bitcast ptr %48 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %53
  %88 = call ptr addrspace(1) %87(ptr %52, ptr %67, i64 1, i1 1, ptr %86), !dbg !40
  %89 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %88), !dbg !41
  store i64 %89, ptr %9
  br label %95
90:
  %91 = addrspacecast ptr addrspace(1) null to ptr
  %92 = load ptr, ptr %53
  %93 = call ptr addrspace(1) %92(ptr %52, ptr %67, i64 1, i1 0, ptr %91), !dbg !42
  %94 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %93), !dbg !43
  store i64 %94, ptr %9
  br label %95
95:
  br label %72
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
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %27, label %13
13:
  store i64 %1, ptr %y
  %14 = getelementptr {i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %x
  %16 = getelementptr {i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %17 = load i64, ptr addrspace(1) %16
  store i64 %17, ptr %a
  %18 = getelementptr {i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %19 = load i64, ptr addrspace(1) %18
  store i64 %19, ptr %b
  %20 = load i64, ptr %x
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  %22 = load i64, ptr %y
  %23 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %21, i64 %22)
  %24 = extractvalue {i64, i1} %23, 1
  br i1 %24, label %36, label %29
25:
  %26 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !47
  unreachable
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !45
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !46
  unreachable
29:
  %30 = extractvalue {i64, i1} %23, 0
  store i64 %30, ptr %4
  %31 = load i64, ptr %a
  store i64 %31, ptr %5
  %32 = load i64, ptr %4
  %33 = load i64, ptr %5
  %34 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %32, i64 %33)
  %35 = extractvalue {i64, i1} %34, 1
  br i1 %35, label %45, label %38
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !45
  store ptr addrspace(1) %37, ptr %9
  br label %25
38:
  %39 = extractvalue {i64, i1} %34, 0
  store i64 %39, ptr %6
  %40 = load i64, ptr %b
  store i64 %40, ptr %7
  %41 = load i64, ptr %6
  %42 = load i64, ptr %7
  %43 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %41, i64 %42)
  %44 = extractvalue {i64, i1} %43, 1
  br i1 %44, label %50, label %47
45:
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !45
  store ptr addrspace(1) %46, ptr %9
  br label %25
47:
  %48 = extractvalue {i64, i1} %43, 0
  store i64 %48, ptr %8
  %49 = load i64, ptr %8
  ret i64 %49
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !45
  store ptr addrspace(1) %51, ptr %9
  br label %25
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 3, column: 16, scope: !5)
!14 = !DILocation(line: 5, column: 10, scope: !5)
!15 = !DILocation(line: 12, column: 15, scope: !5)
!16 = !DILocation(line: 12, column: 15, scope: !5)
!17 = !DILocation(line: 12, column: 15, scope: !5)
!18 = !DILocation(line: 12, column: 15, scope: !5)
!19 = !DILocation(line: 12, column: 15, scope: !5)
!20 = !DILocation(line: 12, column: 15, scope: !5)
!21 = !DILocation(line: 12, column: 15, scope: !5)
!22 = !DILocation(line: 12, column: 15, scope: !5)
!23 = !DILocation(line: 12, column: 15, scope: !5)
!24 = !DILocation(line: 12, column: 15, scope: !5)
!25 = !DILocation(line: 12, column: 15, scope: !5)
!26 = !DILocation(line: 12, column: 15, scope: !5)
!27 = !DILocation(line: 12, column: 4, scope: !5)
!28 = !DILocation(line: 5, column: 10, scope: !7)
!29 = !DILocation(line: 5, column: 10, scope: !7)
!30 = !DILocation(line: 0, column: 0, scope: !7)
!31 = !DILocation(line: 5, column: 10, scope: !7)
!32 = !DILocation(line: 7, column: 14, scope: !7)
!33 = !DILocation(line: 10, column: 15, scope: !7)
!34 = !DILocation(line: 10, column: 15, scope: !7)
!35 = !DILocation(line: 10, column: 15, scope: !7)
!36 = !DILocation(line: 10, column: 15, scope: !7)
!37 = !DILocation(line: 10, column: 15, scope: !7)
!38 = !DILocation(line: 10, column: 15, scope: !7)
!39 = !DILocation(line: 10, column: 15, scope: !7)
!40 = !DILocation(line: 10, column: 15, scope: !7)
!41 = !DILocation(line: 10, column: 15, scope: !7)
!42 = !DILocation(line: 10, column: 15, scope: !7)
!43 = !DILocation(line: 10, column: 15, scope: !7)
!44 = !DILocation(line: 11, column: 4, scope: !7)
!45 = !DILocation(line: 0, column: 0, scope: !9)
!46 = !DILocation(line: 7, column: 14, scope: !9)
!47 = !DILocation(line: 9, column: 8, scope: !9)
