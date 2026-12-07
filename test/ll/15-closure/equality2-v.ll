@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare zeroext i1 @_bal_exact_eq(ptr addrspace(1) readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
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
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %40, label %12
12:
  store ptr addrspace(1) %1, ptr %vals
  %13 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %base
  %15 = load i64, ptr %base
  store i64 %15, ptr %sum
  %16 = load ptr addrspace(1), ptr %vals
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %16), !dbg !19
  %18 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %17), !dbg !20
  store i64 %18, ptr %3
  store i64 0, ptr %i
  br label %19
19:
  %20 = load i64, ptr %i
  %21 = load i64, ptr %3
  %22 = icmp slt i64 %20, %21
  store i1 %22, ptr %4
  %23 = load i1, ptr %4
  br i1 %23, label %26, label %24
24:
  %25 = load i64, ptr %sum
  ret i64 %25
26:
  %27 = load ptr addrspace(1), ptr %vals
  %28 = load i64, ptr %i
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %27, i64 72057594037927928)
  %30 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %31 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %30, i64 0, i32 1
  %32 = load i64, ptr addrspace(1) %31, align 8
  %33 = icmp ult i64 %28, %32
  br i1 %33, label %42, label %45
34:
  %35 = load i64, ptr %i
  %36 = add nsw i64 %35, 1
  store i64 %36, ptr %7
  %37 = load i64, ptr %7
  store i64 %37, ptr %i
  br label %19
38:
  %39 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %39), !dbg !21
  unreachable
40:
  %41 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !17
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !18
  unreachable
42:
  %43 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %27, i64 4)
  %44 = icmp ne ptr addrspace(1) %43, null
  br i1 %44, label %47, label %53
45:
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !17
  store ptr addrspace(1) %46, ptr %8
  br label %38
47:
  %48 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %30, i64 0, i32 3
  %49 = load ptr addrspace(1), ptr addrspace(1) %48, align 8
  %50 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %51 = getelementptr inbounds [0 x i64], ptr addrspace(1) %50, i64 0, i64 %28
  %52 = load i64, ptr addrspace(1) %51, align 8
  store i64 %52, ptr %5
  br label %59
53:
  %54 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %30, i64 0, i32 0
  %55 = load ptr, ptr addrspace(1) %54, align 8
  %56 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %55, i64 0, i32 6
  %57 = load ptr, ptr %56, align 8
  %58 = call i64 %57(ptr addrspace(1) %27, i64 %28)
  store i64 %58, ptr %5
  br label %59
59:
  %60 = load i64, ptr %sum
  %61 = load i64, ptr %5
  %62 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %60, i64 %61)
  %63 = extractvalue {i64, i1} %62, 1
  br i1 %63, label %67, label %64
64:
  %65 = extractvalue {i64, i1} %62, 0
  store i64 %65, ptr %6
  %66 = load i64, ptr %6
  store i64 %66, ptr %sum
  br label %34
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !17
  store ptr addrspace(1) %68, ptr %8
  br label %38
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
