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
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define internal ptr addrspace(1) @_B_addTo(i64 %0) !dbg !5 {
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %x = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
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
  ret ptr addrspace(1) %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !13
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %add2 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %23, label %8
8:
  %9 = call ptr addrspace(1) @_B_addTo(i64 2), !dbg !17
  store ptr addrspace(1) %9, ptr %1
  %10 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %10, ptr %add2
  %11 = load ptr addrspace(1), ptr %add2
  %12 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %11, i64 72057594037927928)
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = bitcast ptr %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr, ptr %17
  %19 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %16, i32 0, i32 1
  %20 = load ptr addrspace(1), ptr %add2
  %21 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %20, i64 4)
  %22 = icmp ne ptr addrspace(1) %21, null
  br i1 %22, label %25, label %29
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !16
  unreachable
25:
  %26 = load ptr addrspace(1), ptr %add2
  %27 = call i1 @_bal_function_is_closure(ptr addrspace(1) %26), !dbg !18
  %28 = call i1 @llvm.expect.i1(i1 %27, i1 0)
  br i1 %28, label %51, label %56
29:
  %30 = and i64 72057594037927935, 3
  %31 = or i64 2449958197289549824, %30
  %32 = getelementptr i8, ptr addrspace(1) null, i64 %31
  %33 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %32), !dbg !21
  %34 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !22
  %35 = getelementptr inbounds ptr addrspace(1), ptr %34, i64 0
  store ptr addrspace(1) %33, ptr %35
  %36 = load ptr addrspace(1), ptr %add2
  %37 = call i1 @_bal_function_is_closure(ptr addrspace(1) %36), !dbg !23
  %38 = call i1 @llvm.expect.i1(i1 %37, i1 0)
  br i1 %38, label %59, label %65
39:
  %40 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !28
  %41 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %42 = load ptr addrspace(1), ptr addrspace(1) %41, align 8
  %43 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %44 = load i64, ptr %2
  %45 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %44), !dbg !29
  %46 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %43, i64 0, i64 0
  store ptr addrspace(1) %45, ptr addrspace(1) %46
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  store i64 1, ptr addrspace(1) %47
  %48 = bitcast ptr addrspace(1) %40 to ptr addrspace(1)
  %49 = getelementptr i8, ptr addrspace(1) %48, i64 864691128455135236
  store ptr addrspace(1) %49, ptr %3
  %50 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %50), !dbg !30
  store ptr addrspace(1) null, ptr %4
  ret void
51:
  %52 = bitcast ptr %14 to ptr
  %53 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %52, i32 0, i32 3
  %54 = bitcast ptr %18 to ptr
  %55 = call i64 %54(ptr %53, i64 3), !dbg !19
  store i64 %55, ptr %2
  br label %58
56:
  %57 = call i64 %18(i64 3), !dbg !20
  store i64 %57, ptr %2
  br label %58
58:
  br label %39
59:
  %60 = bitcast ptr %14 to ptr
  %61 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %60, i32 0, i32 3
  %62 = load ptr, ptr %19
  %63 = call ptr addrspace(1) %62(ptr %18, ptr %34, i64 1, i1 1, ptr %61), !dbg !24
  %64 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %63), !dbg !25
  store i64 %64, ptr %2
  br label %70
65:
  %66 = addrspacecast ptr addrspace(1) null to ptr
  %67 = load ptr, ptr %19
  %68 = call ptr addrspace(1) %67(ptr %18, ptr %34, i64 1, i1 0, ptr %66), !dbg !26
  %69 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %68), !dbg !27
  store i64 %69, ptr %2
  br label %70
70:
  br label %39
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %y = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %19, label %9
9:
  store i64 %1, ptr %y
  %10 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %x
  %12 = load i64, ptr %x
  store i64 %12, ptr %3
  %13 = load i64, ptr %3
  %14 = load i64, ptr %y
  %15 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 %14)
  %16 = extractvalue {i64, i1} %15, 1
  br i1 %16, label %24, label %21
17:
  %18 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !33
  unreachable
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !32
  unreachable
21:
  %22 = extractvalue {i64, i1} %15, 0
  store i64 %22, ptr %4
  %23 = load i64, ptr %4
  ret i64 %23
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !31
  store ptr addrspace(1) %25, ptr %5
  br label %17
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"addTo", linkageName:"_B_addTo", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 9, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 4, column: 9, scope: !5)
!14 = !DILocation(line: 5, column: 11, scope: !5)
!15 = !DILocation(line: 0, column: 0, scope: !7)
!16 = !DILocation(line: 10, column: 16, scope: !7)
!17 = !DILocation(line: 11, column: 13, scope: !7)
!18 = !DILocation(line: 12, column: 15, scope: !7)
!19 = !DILocation(line: 12, column: 15, scope: !7)
!20 = !DILocation(line: 12, column: 15, scope: !7)
!21 = !DILocation(line: 12, column: 15, scope: !7)
!22 = !DILocation(line: 12, column: 15, scope: !7)
!23 = !DILocation(line: 12, column: 15, scope: !7)
!24 = !DILocation(line: 12, column: 15, scope: !7)
!25 = !DILocation(line: 12, column: 15, scope: !7)
!26 = !DILocation(line: 12, column: 15, scope: !7)
!27 = !DILocation(line: 12, column: 15, scope: !7)
!28 = !DILocation(line: 12, column: 15, scope: !7)
!29 = !DILocation(line: 12, column: 15, scope: !7)
!30 = !DILocation(line: 12, column: 4, scope: !7)
!31 = !DILocation(line: 0, column: 0, scope: !9)
!32 = !DILocation(line: 5, column: 11, scope: !9)
!33 = !DILocation(line: 7, column: 4, scope: !9)
