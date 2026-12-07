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
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %ret = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %31, label %7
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
  %25 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !13
  %26 = getelementptr inbounds ptr addrspace(1), ptr %25, i64 0
  store ptr addrspace(1) %20, ptr %26
  %27 = getelementptr inbounds ptr addrspace(1), ptr %25, i64 1
  store ptr addrspace(1) %24, ptr %27
  %28 = load ptr addrspace(1), ptr %f
  %29 = call i1 @_bal_function_is_closure(ptr addrspace(1) %28), !dbg !14
  %30 = call i1 @llvm.expect.i1(i1 %29, i1 0)
  br i1 %30, label %33, label %39
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !10
  unreachable
33:
  %34 = bitcast ptr %11 to ptr
  %35 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %34, i32 0, i32 3
  %36 = load ptr, ptr %16
  %37 = call ptr addrspace(1) %36(ptr %15, ptr %25, i64 2, i1 1, ptr %35), !dbg !15
  %38 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %37), !dbg !16
  store i64 %38, ptr %1
  br label %44
39:
  %40 = addrspacecast ptr addrspace(1) null to ptr
  %41 = load ptr, ptr %16
  %42 = call ptr addrspace(1) %41(ptr %15, ptr %25, i64 2, i1 0, ptr %40), !dbg !17
  %43 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %42), !dbg !18
  store i64 %43, ptr %1
  br label %44
44:
  %45 = load i64, ptr %1
  store i64 %45, ptr %ret
  %46 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !19
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %48 = load ptr addrspace(1), ptr addrspace(1) %47, align 8
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = load i64, ptr %ret
  %51 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %50), !dbg !20
  %52 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %49, i64 0, i64 0
  store ptr addrspace(1) %51, ptr addrspace(1) %52
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  store i64 1, ptr addrspace(1) %53
  %54 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %55 = getelementptr i8, ptr addrspace(1) %54, i64 864691128455135236
  store ptr addrspace(1) %55, ptr %2
  %56 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %56), !dbg !21
  store ptr addrspace(1) null, ptr %3
  ret void
}
define internal i64 @_B_foo(i64 %0, i64 %1) !dbg !7 {
  %a = alloca i64
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %9 = load i64, ptr %a
  %10 = load i64, ptr %b
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !24
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 3332), !dbg !22
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !23
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !22
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/union3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 13, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 9, column: 14, scope: !5)
!12 = !DILocation(line: 9, column: 14, scope: !5)
!13 = !DILocation(line: 9, column: 14, scope: !5)
!14 = !DILocation(line: 9, column: 14, scope: !5)
!15 = !DILocation(line: 9, column: 14, scope: !5)
!16 = !DILocation(line: 9, column: 14, scope: !5)
!17 = !DILocation(line: 9, column: 14, scope: !5)
!18 = !DILocation(line: 9, column: 14, scope: !5)
!19 = !DILocation(line: 10, column: 15, scope: !5)
!20 = !DILocation(line: 10, column: 15, scope: !5)
!21 = !DILocation(line: 10, column: 4, scope: !5)
!22 = !DILocation(line: 0, column: 0, scope: !7)
!23 = !DILocation(line: 13, column: 9, scope: !7)
!24 = !DILocation(line: 15, column: 0, scope: !7)
