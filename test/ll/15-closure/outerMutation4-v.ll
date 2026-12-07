@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define internal double @_B_runner(ptr addrspace(1) %0, double %1) !dbg !5 {
  %f = alloca ptr addrspace(1)
  %val = alloca double
  %3 = alloca double
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
7:
  store ptr addrspace(1) %0, ptr %f
  store double %1, ptr %val
  %8 = load ptr addrspace(1), ptr %f
  %9 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %8, i64 72057594037927928)
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = bitcast ptr %10 to ptr
  %12 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12
  %14 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 1
  %15 = load ptr, ptr %14
  %16 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %13, i32 0, i32 1
  %17 = load ptr addrspace(1), ptr %f
  %18 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %17, i64 4)
  %19 = icmp ne ptr addrspace(1) %18, null
  br i1 %19, label %22, label %26
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !14
  unreachable
22:
  %23 = load ptr addrspace(1), ptr %f
  %24 = call i1 @_bal_function_is_closure(ptr addrspace(1) %23), !dbg !15
  %25 = call i1 @llvm.expect.i1(i1 %24, i1 0)
  br i1 %25, label %37, label %43
26:
  %27 = load double, ptr %val
  %28 = call ptr addrspace(1) @_bal_float_to_tagged(double %27), !dbg !18
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %28), !dbg !19
  %30 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %31 = getelementptr inbounds ptr addrspace(1), ptr %30, i64 0
  store ptr addrspace(1) %29, ptr %31
  %32 = load ptr addrspace(1), ptr %f
  %33 = call i1 @_bal_function_is_closure(ptr addrspace(1) %32), !dbg !21
  %34 = call i1 @llvm.expect.i1(i1 %33, i1 0)
  br i1 %34, label %47, label %53
35:
  %36 = load double, ptr %3
  ret double %36
37:
  %38 = bitcast ptr %11 to ptr
  %39 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %38, i32 0, i32 3
  %40 = load double, ptr %val
  %41 = bitcast ptr %15 to ptr
  %42 = call double %41(ptr %39, double %40), !dbg !16
  store double %42, ptr %3
  br label %46
43:
  %44 = load double, ptr %val
  %45 = call double %15(double %44), !dbg !17
  store double %45, ptr %3
  br label %46
46:
  br label %35
47:
  %48 = bitcast ptr %11 to ptr
  %49 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %48, i32 0, i32 3
  %50 = load ptr, ptr %16
  %51 = call ptr addrspace(1) %50(ptr %15, ptr %30, i64 1, i1 1, ptr %49), !dbg !22
  %52 = call double @_bal_tagged_to_float(ptr addrspace(1) %51), !dbg !23
  store double %52, ptr %3
  br label %58
53:
  %54 = addrspacecast ptr addrspace(1) null to ptr
  %55 = load ptr, ptr %16
  %56 = call ptr addrspace(1) %55(ptr %15, ptr %30, i64 1, i1 0, ptr %54), !dbg !24
  %57 = call double @_bal_tagged_to_float(ptr addrspace(1) %56), !dbg !25
  store double %57, ptr %3
  br label %58
58:
  br label %35
}
define void @_B04rootmain() !dbg !7 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !26
  %v1 = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !27
  %v2 = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %res = alloca double
  %3 = alloca double
  %4 = alloca ptr addrspace(1)
  %5 = alloca double
  %6 = alloca double
  %7 = alloca double
  %8 = alloca double
  %9 = alloca double
  %10 = alloca double
  %11 = alloca ptr addrspace(1)
  %12 = alloca double
  %13 = alloca double
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca double
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca double
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca i8
  %23 = load ptr, ptr @_bal_stack_guard
  %24 = icmp ult ptr %22, %23
  br i1 %24, label %102, label %25
25:
  store double 10.0, ptr addrspace(1) %v1
  store double 20.0, ptr addrspace(1) %v2
  %26 = load double, ptr addrspace(1) %v1
  store double %26, ptr %3
  %27 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !30
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %28, i32 0, i32 3
  %30 = getelementptr inbounds {ptr addrspace(1)}, ptr %29, i32 0, i32 0
  store ptr addrspace(1) %v1, ptr %30
  %31 = bitcast ptr @_Bi04root0 to ptr
  %32 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %28, i32 0, i32 0
  store ptr %31, ptr %32
  %33 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %28, i32 0, i32 1
  store ptr @.anonFunction2, ptr %33
  %34 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %28, i32 0, i32 2
  store i64 1, ptr %34
  %35 = addrspacecast ptr %28 to ptr addrspace(1)
  %36 = getelementptr i8, ptr addrspace(1) %35, i64 648518346341351429
  store ptr addrspace(1) %36, ptr %4
  %37 = load ptr addrspace(1), ptr %4
  %38 = call double @_B_runner(ptr addrspace(1) %37, double 2.0), !dbg !31
  store double %38, ptr %5
  %39 = load double, ptr %3
  %40 = load double, ptr %5
  %41 = fadd double %39, %40
  store double %41, ptr %6
  %42 = load double, ptr addrspace(1) %v1
  store double %42, ptr %7
  %43 = load double, ptr %6
  %44 = load double, ptr %7
  %45 = fadd double %43, %44
  store double %45, ptr %8
  %46 = load double, ptr addrspace(1) %v2
  store double %46, ptr %9
  %47 = load double, ptr %8
  %48 = load double, ptr %9
  %49 = fadd double %47, %48
  store double %49, ptr %10
  %50 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !32
  %51 = addrspacecast ptr addrspace(1) %50 to ptr
  %52 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %51, i32 0, i32 3
  %53 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %52, i32 0, i32 0
  store ptr addrspace(1) %v2, ptr %53
  %54 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %52, i32 0, i32 1
  store ptr addrspace(1) %v1, ptr %54
  %55 = bitcast ptr @_Bi04root0 to ptr
  %56 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %51, i32 0, i32 0
  store ptr %55, ptr %56
  %57 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %51, i32 0, i32 1
  store ptr @.anonFunction3, ptr %57
  %58 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %51, i32 0, i32 2
  store i64 2, ptr %58
  %59 = addrspacecast ptr %51 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 648518346341351429
  store ptr addrspace(1) %60, ptr %11
  %61 = load ptr addrspace(1), ptr %11
  %62 = call double @_B_runner(ptr addrspace(1) %61, double 2.0), !dbg !33
  store double %62, ptr %12
  %63 = load double, ptr %10
  %64 = load double, ptr %12
  %65 = fadd double %63, %64
  store double %65, ptr %13
  %66 = load double, ptr %13
  store double %66, ptr %res
  %67 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !34
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 3
  %69 = load ptr addrspace(1), ptr addrspace(1) %68, align 8
  %70 = bitcast ptr addrspace(1) %69 to ptr addrspace(1)
  %71 = load double, ptr %res
  %72 = call ptr addrspace(1) @_bal_float_to_tagged(double %71), !dbg !35
  %73 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %70, i64 0, i64 0
  store ptr addrspace(1) %72, ptr addrspace(1) %73
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 1
  store i64 1, ptr addrspace(1) %74
  %75 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %76 = getelementptr i8, ptr addrspace(1) %75, i64 864691128455135236
  store ptr addrspace(1) %76, ptr %14
  %77 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %77), !dbg !36
  store ptr addrspace(1) null, ptr %15
  %78 = load double, ptr addrspace(1) %v1
  store double %78, ptr %16
  %79 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !37
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = load double, ptr %16
  %84 = call ptr addrspace(1) @_bal_float_to_tagged(double %83), !dbg !38
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %82, i64 0, i64 0
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %17
  %89 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !39
  store ptr addrspace(1) null, ptr %18
  %90 = load double, ptr addrspace(1) %v2
  store double %90, ptr %19
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = load double, ptr %19
  %96 = call ptr addrspace(1) @_bal_float_to_tagged(double %95), !dbg !41
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %20
  %101 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !42
  store ptr addrspace(1) null, ptr %21
  ret void
102:
  %103 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %103), !dbg !29
  unreachable
}
define internal double @.anonFunction2(ptr addrspace(1) %0, double %1) !dbg !9 {
  %a = alloca double
  %3 = alloca double
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %14, label %7
7:
  store double %1, ptr %a
  %8 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load ptr addrspace(1), ptr addrspace(1) %8
  %10 = load double, ptr addrspace(1) %9
  %11 = load double, ptr %a
  %12 = fadd double %10, %11
  store double %12, ptr %3
  %13 = load double, ptr %3
  store double %13, ptr addrspace(1) %9
  ret double 5.0
14:
  %15 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !43
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !44
  unreachable
}
define internal double @.anonFunction3(ptr addrspace(1) %0, double %1) !dbg !11 {
  %b = alloca double
  %3 = alloca double
  %4 = alloca double
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %18, label %8
8:
  store double %1, ptr %b
  %9 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  %13 = load double, ptr addrspace(1) %12
  store double %13, ptr %3
  %14 = load double, ptr addrspace(1) %10
  %15 = load double, ptr %3
  %16 = fadd double %14, %15
  store double %16, ptr %4
  %17 = load double, ptr %4
  store double %17, ptr addrspace(1) %10
  ret double 0.0
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !45
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !46
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/outerMutation4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"runner", linkageName:"_B_runner", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 4, column: 9, scope: !5)
!15 = !DILocation(line: 5, column: 11, scope: !5)
!16 = !DILocation(line: 5, column: 11, scope: !5)
!17 = !DILocation(line: 5, column: 11, scope: !5)
!18 = !DILocation(line: 5, column: 11, scope: !5)
!19 = !DILocation(line: 5, column: 11, scope: !5)
!20 = !DILocation(line: 5, column: 11, scope: !5)
!21 = !DILocation(line: 5, column: 11, scope: !5)
!22 = !DILocation(line: 5, column: 11, scope: !5)
!23 = !DILocation(line: 5, column: 11, scope: !5)
!24 = !DILocation(line: 5, column: 11, scope: !5)
!25 = !DILocation(line: 5, column: 11, scope: !5)
!26 = !DILocation(line: 8, column: 16, scope: !7)
!27 = !DILocation(line: 8, column: 16, scope: !7)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 8, column: 16, scope: !7)
!30 = !DILocation(line: 11, column: 28, scope: !7)
!31 = !DILocation(line: 11, column: 21, scope: !7)
!32 = !DILocation(line: 14, column: 29, scope: !7)
!33 = !DILocation(line: 14, column: 22, scope: !7)
!34 = !DILocation(line: 18, column: 15, scope: !7)
!35 = !DILocation(line: 18, column: 15, scope: !7)
!36 = !DILocation(line: 18, column: 4, scope: !7)
!37 = !DILocation(line: 19, column: 15, scope: !7)
!38 = !DILocation(line: 19, column: 15, scope: !7)
!39 = !DILocation(line: 19, column: 4, scope: !7)
!40 = !DILocation(line: 20, column: 15, scope: !7)
!41 = !DILocation(line: 20, column: 15, scope: !7)
!42 = !DILocation(line: 20, column: 4, scope: !7)
!43 = !DILocation(line: 0, column: 0, scope: !9)
!44 = !DILocation(line: 11, column: 28, scope: !9)
!45 = !DILocation(line: 0, column: 0, scope: !11)
!46 = !DILocation(line: 14, column: 29, scope: !11)
