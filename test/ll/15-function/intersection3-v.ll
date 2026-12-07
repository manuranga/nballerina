@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %rest = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %41, label %7
7:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %8 = load ptr addrspace(1), ptr %f
  %9 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %8, i64 72057594037927928)
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = bitcast ptr %10 to ptr
  %12 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12
  %14 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 1
  %15 = load ptr, ptr %14
  %16 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %13, i32 0, i32 1
  %17 = and i64 72057594037927935, 1
  %18 = or i64 2449958197289549824, %17
  %19 = getelementptr i8, ptr addrspace(1) null, i64 %18
  %20 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %19), !dbg !11
  %21 = and i64 72057594037927935, 2
  %22 = or i64 2449958197289549824, %21
  %23 = getelementptr i8, ptr addrspace(1) null, i64 %22
  %24 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %23), !dbg !12
  %25 = and i64 72057594037927935, 3
  %26 = or i64 2449958197289549824, %25
  %27 = getelementptr i8, ptr addrspace(1) null, i64 %26
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %27), !dbg !13
  %29 = and i64 72057594037927935, 4
  %30 = or i64 2449958197289549824, %29
  %31 = getelementptr i8, ptr addrspace(1) null, i64 %30
  %32 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %31), !dbg !14
  %33 = call ptr @_bal_function_alloc_uniform_args(i64 4), !dbg !15
  %34 = getelementptr inbounds ptr addrspace(1), ptr %33, i64 0
  store ptr addrspace(1) %20, ptr %34
  %35 = getelementptr inbounds ptr addrspace(1), ptr %33, i64 1
  store ptr addrspace(1) %24, ptr %35
  %36 = getelementptr inbounds ptr addrspace(1), ptr %33, i64 2
  store ptr addrspace(1) %28, ptr %36
  %37 = getelementptr inbounds ptr addrspace(1), ptr %33, i64 3
  store ptr addrspace(1) %32, ptr %37
  %38 = load ptr addrspace(1), ptr %f
  %39 = call i1 @_bal_function_is_closure(ptr addrspace(1) %38), !dbg !16
  %40 = call i1 @llvm.expect.i1(i1 %39, i1 0)
  br i1 %40, label %43, label %49
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %42), !dbg !10
  unreachable
43:
  %44 = bitcast ptr %11 to ptr
  %45 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %44, i32 0, i32 3
  %46 = load ptr, ptr %16
  %47 = call ptr addrspace(1) %46(ptr %15, ptr %33, i64 4, i1 1, ptr %45), !dbg !17
  %48 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %47), !dbg !18
  store i64 %48, ptr %1
  br label %54
49:
  %50 = addrspacecast ptr addrspace(1) null to ptr
  %51 = load ptr, ptr %16
  %52 = call ptr addrspace(1) %51(ptr %15, ptr %33, i64 4, i1 0, ptr %50), !dbg !19
  %53 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %52), !dbg !20
  store i64 %53, ptr %1
  br label %54
54:
  %55 = load i64, ptr %1
  store i64 %55, ptr %rest
  %56 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !21
  %57 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %56, i64 0, i32 3
  %58 = load ptr addrspace(1), ptr addrspace(1) %57, align 8
  %59 = bitcast ptr addrspace(1) %58 to ptr addrspace(1)
  %60 = load i64, ptr %rest
  %61 = and i64 72057594037927935, %60
  %62 = or i64 2449958197289549824, %61
  %63 = getelementptr i8, ptr addrspace(1) null, i64 %62
  %64 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %59, i64 0, i64 0
  store ptr addrspace(1) %63, ptr addrspace(1) %64
  %65 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %56, i64 0, i32 1
  store i64 1, ptr addrspace(1) %65
  %66 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %67 = getelementptr i8, ptr addrspace(1) %66, i64 864691128455135236
  store ptr addrspace(1) %67, ptr %2
  %68 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %68), !dbg !22
  store ptr addrspace(1) null, ptr %3
  ret void
}
define internal i64 @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %args = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store ptr addrspace(1) %0, ptr %args
  ret i64 0
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 3332), !dbg !23
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !24
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 13, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 9, column: 16, scope: !5)
!12 = !DILocation(line: 9, column: 16, scope: !5)
!13 = !DILocation(line: 9, column: 16, scope: !5)
!14 = !DILocation(line: 9, column: 16, scope: !5)
!15 = !DILocation(line: 9, column: 16, scope: !5)
!16 = !DILocation(line: 9, column: 16, scope: !5)
!17 = !DILocation(line: 9, column: 16, scope: !5)
!18 = !DILocation(line: 9, column: 16, scope: !5)
!19 = !DILocation(line: 9, column: 16, scope: !5)
!20 = !DILocation(line: 9, column: 16, scope: !5)
!21 = !DILocation(line: 10, column: 15, scope: !5)
!22 = !DILocation(line: 10, column: 4, scope: !5)
!23 = !DILocation(line: 0, column: 0, scope: !7)
!24 = !DILocation(line: 13, column: 9, scope: !7)
