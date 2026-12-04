@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define internal ptr addrspace(1) @_B_foo(i64 %0) !dbg !5 {
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %x = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %21, label %7
7:
  store i64 %0, ptr addrspace(1) %x
  %8 = load i64, ptr addrspace(1) %x
  %9 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 3
  %12 = getelementptr inbounds {i64}, ptr %11, i32 0, i32 0
  store i64 %8, ptr %12
  %13 = bitcast ptr @_Bi04root0 to ptr
  %14 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 0
  store ptr %13, ptr %14
  %15 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 1
  store ptr @.anonFunction2, ptr %15
  %16 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 2
  store i64 1, ptr %16
  %17 = addrspacecast ptr %10 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 648518346341351429
  store ptr addrspace(1) %18, ptr %3
  %19 = load ptr addrspace(1), ptr %3
  %20 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %19), !dbg !15
  ret ptr addrspace(1) %20
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !13
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %x = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %23, label %8
8:
  %9 = call ptr addrspace(1) @_B_foo(i64 10), !dbg !18
  store ptr addrspace(1) %9, ptr %1
  %10 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %10, ptr %f
  %11 = load ptr addrspace(1), ptr %f
  %12 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %11, i64 72057594037927928)
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = bitcast ptr %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr, ptr %17
  %19 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %16, i32 0, i32 1
  %20 = load ptr addrspace(1), ptr %f
  %21 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %20, i64 4)
  %22 = icmp ne ptr addrspace(1) %21, null
  br i1 %22, label %25, label %29
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !16
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !17
  unreachable
25:
  %26 = load ptr addrspace(1), ptr %f
  %27 = call i1 @_bal_function_is_closure(ptr addrspace(1) %26), !dbg !19
  %28 = call i1 @llvm.expect.i1(i1 %27, i1 0)
  br i1 %28, label %57, label %62
29:
  %30 = and i64 72057594037927935, 1
  %31 = or i64 2449958197289549824, %30
  %32 = getelementptr i8, ptr addrspace(1) null, i64 %31
  %33 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %32), !dbg !22
  %34 = and i64 72057594037927935, 2
  %35 = or i64 2449958197289549824, %34
  %36 = getelementptr i8, ptr addrspace(1) null, i64 %35
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %36), !dbg !23
  %38 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !24
  %39 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 0
  store ptr addrspace(1) %33, ptr %39
  %40 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 1
  store ptr addrspace(1) %37, ptr %40
  %41 = load ptr addrspace(1), ptr %f
  %42 = call i1 @_bal_function_is_closure(ptr addrspace(1) %41), !dbg !25
  %43 = call i1 @llvm.expect.i1(i1 %42, i1 0)
  br i1 %43, label %65, label %71
44:
  %45 = load i64, ptr %2
  store i64 %45, ptr %x
  %46 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !30
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %48 = load ptr addrspace(1), ptr addrspace(1) %47, align 8
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = load i64, ptr %x
  %51 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %50), !dbg !31
  %52 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %49, i64 0, i64 0
  store ptr addrspace(1) %51, ptr addrspace(1) %52
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  store i64 1, ptr addrspace(1) %53
  %54 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %55 = getelementptr i8, ptr addrspace(1) %54, i64 864691128455135236
  store ptr addrspace(1) %55, ptr %3
  %56 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %56), !dbg !32
  store ptr addrspace(1) null, ptr %4
  ret void
57:
  %58 = bitcast ptr %14 to ptr
  %59 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %58, i32 0, i32 3
  %60 = bitcast ptr %18 to ptr
  %61 = call i64 %60(ptr %59, i64 1, i64 2), !dbg !20
  store i64 %61, ptr %2
  br label %64
62:
  %63 = call i64 %18(i64 1, i64 2), !dbg !21
  store i64 %63, ptr %2
  br label %64
64:
  br label %44
65:
  %66 = bitcast ptr %14 to ptr
  %67 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %66, i32 0, i32 3
  %68 = load ptr, ptr %19
  %69 = call ptr addrspace(1) %68(ptr %18, ptr %38, i64 2, i1 1, ptr %67), !dbg !26
  %70 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %69), !dbg !27
  store i64 %70, ptr %2
  br label %76
71:
  %72 = addrspacecast ptr addrspace(1) null to ptr
  %73 = load ptr, ptr %19
  %74 = call ptr addrspace(1) %73(ptr %18, ptr %38, i64 2, i1 0, ptr %72), !dbg !28
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !29
  store i64 %75, ptr %2
  br label %76
76:
  br label %44
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !9 {
  %a = alloca ptr addrspace(1)
  %sum = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %42, label %13
13:
  store ptr addrspace(1) %1, ptr %a
  %14 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %x
  %16 = load i64, ptr %x
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  store i64 %17, ptr %sum
  %18 = load ptr addrspace(1), ptr %a
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %18), !dbg !35
  %20 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %19), !dbg !36
  store i64 %20, ptr %4
  store i64 0, ptr %i
  br label %21
21:
  %22 = load i64, ptr %i
  %23 = load i64, ptr %4
  %24 = icmp slt i64 %22, %23
  store i1 %24, ptr %5
  %25 = load i1, ptr %5
  br i1 %25, label %28, label %26
26:
  %27 = load i64, ptr %sum
  ret i64 %27
28:
  %29 = load ptr addrspace(1), ptr %a
  %30 = load i64, ptr %i
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 1
  %34 = load i64, ptr addrspace(1) %33, align 8
  %35 = icmp ult i64 %30, %34
  br i1 %35, label %44, label %47
36:
  %37 = load i64, ptr %i
  %38 = add nsw i64 %37, 1
  store i64 %38, ptr %8
  %39 = load i64, ptr %8
  store i64 %39, ptr %i
  br label %21
40:
  %41 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !37
  unreachable
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !33
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !34
  unreachable
44:
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %55
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2309), !dbg !33
  store ptr addrspace(1) %48, ptr %9
  br label %40
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = getelementptr inbounds [0 x i64], ptr addrspace(1) %52, i64 0, i64 %30
  %54 = load i64, ptr addrspace(1) %53, align 8
  store i64 %54, ptr %6
  br label %61
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 0
  %57 = load ptr, ptr addrspace(1) %56, align 8
  %58 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %57, i64 0, i32 6
  %59 = load ptr, ptr %58, align 8
  %60 = call i64 %59(ptr addrspace(1) %29, i64 %30)
  store i64 %60, ptr %6
  br label %61
61:
  %62 = load i64, ptr %sum
  %63 = load i64, ptr %6
  %64 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %62, i64 %63)
  %65 = extractvalue {i64, i1} %64, 1
  br i1 %65, label %69, label %66
66:
  %67 = extractvalue {i64, i1} %64, 0
  store i64 %67, ptr %7
  %68 = load i64, ptr %7
  store i64 %68, ptr %sum
  br label %36
69:
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !33
  store ptr addrspace(1) %70, ptr %9
  br label %40
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/variance-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 15, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 9, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 5, column: 9, scope: !5)
!14 = !DILocation(line: 6, column: 11, scope: !5)
!15 = !DILocation(line: 6, column: 4, scope: !5)
!16 = !DILocation(line: 0, column: 0, scope: !7)
!17 = !DILocation(line: 15, column: 16, scope: !7)
!18 = !DILocation(line: 16, column: 10, scope: !7)
!19 = !DILocation(line: 17, column: 12, scope: !7)
!20 = !DILocation(line: 17, column: 12, scope: !7)
!21 = !DILocation(line: 17, column: 12, scope: !7)
!22 = !DILocation(line: 17, column: 12, scope: !7)
!23 = !DILocation(line: 17, column: 12, scope: !7)
!24 = !DILocation(line: 17, column: 12, scope: !7)
!25 = !DILocation(line: 17, column: 12, scope: !7)
!26 = !DILocation(line: 17, column: 12, scope: !7)
!27 = !DILocation(line: 17, column: 12, scope: !7)
!28 = !DILocation(line: 17, column: 12, scope: !7)
!29 = !DILocation(line: 17, column: 12, scope: !7)
!30 = !DILocation(line: 18, column: 15, scope: !7)
!31 = !DILocation(line: 18, column: 15, scope: !7)
!32 = !DILocation(line: 18, column: 4, scope: !7)
!33 = !DILocation(line: 0, column: 0, scope: !9)
!34 = !DILocation(line: 6, column: 11, scope: !9)
!35 = !DILocation(line: 8, column: 41, scope: !9)
!36 = !DILocation(line: 8, column: 41, scope: !9)
!37 = !DILocation(line: 12, column: 4, scope: !9)
