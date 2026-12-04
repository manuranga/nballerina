@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare zeroext i1 @_bal_exact_eq(ptr addrspace(1) readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %base = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %3 = alloca i1
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %40, label %9
9:
  store i64 10, ptr addrspace(1) %base
  %10 = load i64, ptr addrspace(1) %base
  %11 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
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
  %23 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %22), !dbg !13
  store ptr addrspace(1) %23, ptr %f1
  %24 = load ptr addrspace(1), ptr %f1
  %25 = load ptr addrspace(1), ptr %f
  %26 = call i1 @_bal_exact_eq(ptr addrspace(1) %24, ptr addrspace(1) %25), !dbg !14
  store i1 %26, ptr %3
  %27 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !15
  %28 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 3
  %29 = load ptr addrspace(1), ptr addrspace(1) %28, align 8
  %30 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %31 = load i1, ptr %3
  %32 = zext i1 %31 to i64
  %33 = or i64 %32, 72057594037927936
  %34 = getelementptr i8, ptr addrspace(1) null, i64 %33
  %35 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %30, i64 0, i64 0
  store ptr addrspace(1) %34, ptr addrspace(1) %35
  %36 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 1
  store i64 1, ptr addrspace(1) %36
  %37 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %38 = getelementptr i8, ptr addrspace(1) %37, i64 864691128455135236
  store ptr addrspace(1) %38, ptr %4
  %39 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %39), !dbg !16
  store ptr addrspace(1) null, ptr %5
  ret void
40:
  %41 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !11
  unreachable
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !7 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %base = alloca i64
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
  store ptr addrspace(1) %1, ptr %vals
  %14 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %base
  %16 = load i64, ptr %base
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  store i64 %17, ptr %sum
  %18 = load ptr addrspace(1), ptr %vals
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %18), !dbg !19
  %20 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %19), !dbg !20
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
  %29 = load ptr addrspace(1), ptr %vals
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
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !21
  unreachable
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !17
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !18
  unreachable
44:
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %55
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !17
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
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !17
  store ptr addrspace(1) %70, ptr %9
  br label %40
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/equality2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 5, column: 16, scope: !5)
!10 = !DILocation(line: 0, column: 0, scope: !5)
!11 = !DILocation(line: 5, column: 16, scope: !5)
!12 = !DILocation(line: 7, column: 10, scope: !5)
!13 = !DILocation(line: 14, column: 10, scope: !5)
!14 = !DILocation(line: 15, column: 18, scope: !5)
!15 = !DILocation(line: 15, column: 15, scope: !5)
!16 = !DILocation(line: 15, column: 4, scope: !5)
!17 = !DILocation(line: 0, column: 0, scope: !7)
!18 = !DILocation(line: 7, column: 10, scope: !7)
!19 = !DILocation(line: 9, column: 36, scope: !7)
!20 = !DILocation(line: 9, column: 36, scope: !7)
!21 = !DILocation(line: 13, column: 4, scope: !7)
