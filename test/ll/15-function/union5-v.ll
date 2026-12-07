@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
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
  %res = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %27, label %7
7:
  %8 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %8, ptr %f
  %9 = load ptr addrspace(1), ptr %f
  %10 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %9, i64 72057594037927928)
  %11 = addrspacecast ptr addrspace(1) %10 to ptr
  %12 = bitcast ptr %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr}, ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %13
  %15 = getelementptr inbounds {ptr, ptr}, ptr %12, i32 0, i32 1
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %14, i32 0, i32 1
  %18 = and i64 72057594037927935, 2
  %19 = or i64 2449958197289549824, %18
  %20 = getelementptr i8, ptr addrspace(1) null, i64 %19
  %21 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %20), !dbg !12
  %22 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !13
  %23 = getelementptr inbounds ptr addrspace(1), ptr %22, i64 0
  store ptr addrspace(1) %21, ptr %23
  %24 = load ptr addrspace(1), ptr %f
  %25 = call i1 @_bal_function_is_closure(ptr addrspace(1) %24), !dbg !14
  %26 = call i1 @llvm.expect.i1(i1 %25, i1 0)
  br i1 %26, label %29, label %35
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !10
  unreachable
29:
  %30 = bitcast ptr %12 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %30, i32 0, i32 3
  %32 = load ptr, ptr %17
  %33 = call ptr addrspace(1) %32(ptr %16, ptr %22, i64 1, i1 1, ptr %31), !dbg !15
  %34 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %33), !dbg !16
  store i64 %34, ptr %1
  br label %40
35:
  %36 = addrspacecast ptr addrspace(1) null to ptr
  %37 = load ptr, ptr %17
  %38 = call ptr addrspace(1) %37(ptr %16, ptr %22, i64 1, i1 0, ptr %36), !dbg !17
  %39 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %38), !dbg !18
  store i64 %39, ptr %1
  br label %40
40:
  %41 = load i64, ptr %1
  store i64 %41, ptr %res
  %42 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !19
  %43 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 3
  %44 = load ptr addrspace(1), ptr addrspace(1) %43, align 8
  %45 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %46 = load i64, ptr %res
  %47 = and i64 72057594037927935, %46
  %48 = or i64 2449958197289549824, %47
  %49 = getelementptr i8, ptr addrspace(1) null, i64 %48
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %45, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %2
  %54 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !20
  store ptr addrspace(1) null, ptr %3
  ret void
}
define internal i64 @_B_foo(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store i64 %0, ptr %a
  ret i64 4
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 3332), !dbg !21
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !22
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/union5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 13, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 8, column: 8, scope: !5)
!12 = !DILocation(line: 9, column: 16, scope: !5)
!13 = !DILocation(line: 9, column: 16, scope: !5)
!14 = !DILocation(line: 9, column: 16, scope: !5)
!15 = !DILocation(line: 9, column: 16, scope: !5)
!16 = !DILocation(line: 9, column: 16, scope: !5)
!17 = !DILocation(line: 9, column: 16, scope: !5)
!18 = !DILocation(line: 9, column: 16, scope: !5)
!19 = !DILocation(line: 10, column: 15, scope: !5)
!20 = !DILocation(line: 10, column: 4, scope: !5)
!21 = !DILocation(line: 0, column: 0, scope: !7)
!22 = !DILocation(line: 13, column: 9, scope: !7)
