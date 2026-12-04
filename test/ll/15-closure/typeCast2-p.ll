@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %returnVal = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %fx = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %28, label %10
10:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %returnVal
  %11 = load ptr addrspace(1), ptr addrspace(1) %returnVal
  %12 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %13, i32 0, i32 3
  %15 = getelementptr inbounds {ptr addrspace(1)}, ptr %14, i32 0, i32 0
  store ptr addrspace(1) %11, ptr %15
  %16 = bitcast ptr @_Bi04root0 to ptr
  %17 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %13, i32 0, i32 0
  store ptr %16, ptr %17
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %13, i32 0, i32 1
  store ptr @.anonFunction1, ptr %18
  %19 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %13, i32 0, i32 2
  store i64 1, ptr %19
  %20 = addrspacecast ptr %13 to ptr addrspace(1)
  %21 = getelementptr i8, ptr addrspace(1) %20, i64 648518346341351429
  store ptr addrspace(1) %21, ptr %2
  %22 = load ptr addrspace(1), ptr %2
  %23 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %22), !dbg !13
  store ptr addrspace(1) %23, ptr %f
  %24 = load ptr addrspace(1), ptr %f
  %25 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %24), !dbg !14
  br i1 %25, label %30, label %43
26:
  %27 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %27), !dbg !18
  unreachable
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !11
  unreachable
30:
  store ptr addrspace(1) %24, ptr %3
  %31 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %31, ptr %fx
  %32 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !15
  %33 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 3
  %34 = load ptr addrspace(1), ptr addrspace(1) %33, align 8
  %35 = bitcast ptr addrspace(1) %34 to ptr addrspace(1)
  %36 = load ptr addrspace(1), ptr %fx
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %36), !dbg !16
  %38 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %35, i64 0, i64 0
  store ptr addrspace(1) %37, ptr addrspace(1) %38
  %39 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 1
  store i64 1, ptr addrspace(1) %39
  %40 = bitcast ptr addrspace(1) %32 to ptr addrspace(1)
  %41 = getelementptr i8, ptr addrspace(1) %40, i64 864691128455135236
  store ptr addrspace(1) %41, ptr %4
  %42 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %42), !dbg !17
  store ptr addrspace(1) null, ptr %5
  ret void
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 3331), !dbg !10
  store ptr addrspace(1) %44, ptr %6
  br label %26
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %a = alloca i64
  %returnVal = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %11, label %7
7:
  store i64 %1, ptr %a
  %8 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %9 = load ptr addrspace(1), ptr addrspace(1) %8
  store ptr addrspace(1) %9, ptr %returnVal
  %10 = load ptr addrspace(1), ptr %returnVal
  store ptr addrspace(1) %10, ptr %3
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)
11:
  %12 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !19
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !20
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/typeCast2-p.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 8, column: 16, scope: !5)
!10 = !DILocation(line: 0, column: 0, scope: !5)
!11 = !DILocation(line: 8, column: 16, scope: !5)
!12 = !DILocation(line: 10, column: 11, scope: !5)
!13 = !DILocation(line: 10, column: 9, scope: !5)
!14 = !DILocation(line: 13, column: 12, scope: !5)
!15 = !DILocation(line: 14, column: 15, scope: !5)
!16 = !DILocation(line: 14, column: 15, scope: !5)
!17 = !DILocation(line: 14, column: 4, scope: !5)
!18 = !DILocation(line: 15, column: 0, scope: !5)
!19 = !DILocation(line: 0, column: 0, scope: !7)
!20 = !DILocation(line: 10, column: 11, scope: !7)
