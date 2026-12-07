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
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %25, label %5
5:
  %6 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %6, ptr %f
  %7 = load ptr addrspace(1), ptr %f
  %8 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %7, i64 72057594037927928)
  %9 = addrspacecast ptr addrspace(1) %8 to ptr
  %10 = bitcast ptr %9 to ptr
  %11 = getelementptr inbounds {ptr, ptr}, ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11
  %13 = getelementptr inbounds {ptr, ptr}, ptr %10, i32 0, i32 1
  %14 = load ptr, ptr %13
  %15 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %12, i32 0, i32 1
  %16 = and i64 72057594037927935, 1
  %17 = or i64 2449958197289549824, %16
  %18 = getelementptr i8, ptr addrspace(1) null, i64 %17
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %18), !dbg !12
  %20 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !13
  %21 = getelementptr inbounds ptr addrspace(1), ptr %20, i64 0
  store ptr addrspace(1) %19, ptr %21
  %22 = load ptr addrspace(1), ptr %f
  %23 = call i1 @_bal_function_is_closure(ptr addrspace(1) %22), !dbg !14
  %24 = call i1 @llvm.expect.i1(i1 %23, i1 0)
  br i1 %24, label %27, label %32
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !10
  unreachable
27:
  %28 = bitcast ptr %10 to ptr
  %29 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %28, i32 0, i32 3
  %30 = load ptr, ptr %15
  %31 = call ptr addrspace(1) %30(ptr %14, ptr %20, i64 1, i1 1, ptr %29), !dbg !15
  store ptr addrspace(1) %31, ptr %1
  br label %36
32:
  %33 = addrspacecast ptr addrspace(1) null to ptr
  %34 = load ptr, ptr %15
  %35 = call ptr addrspace(1) %34(ptr %14, ptr %20, i64 1, i1 0, ptr %33), !dbg !16
  store ptr addrspace(1) %35, ptr %1
  br label %36
36:
  ret void
}
define internal void @_B_foo(i64 %0) !dbg !7 {
  %x = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %19, label %7
7:
  store i64 %0, ptr %x
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !19
  %9 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 3
  %10 = load ptr addrspace(1), ptr addrspace(1) %9, align 8
  %11 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %12 = load i64, ptr %x
  %13 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %12), !dbg !20
  %14 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 0
  store ptr addrspace(1) %13, ptr addrspace(1) %14
  %15 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 1
  store i64 1, ptr addrspace(1) %15
  %16 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %17 = getelementptr i8, ptr addrspace(1) %16, i64 864691128455135236
  store ptr addrspace(1) %17, ptr %2
  %18 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %18), !dbg !21
  store ptr addrspace(1) null, ptr %3
  ret void
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !17
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !18
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/union11-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 5, column: 16, scope: !5)
!11 = !DILocation(line: 6, column: 10, scope: !5)
!12 = !DILocation(line: 7, column: 4, scope: !5)
!13 = !DILocation(line: 7, column: 4, scope: !5)
!14 = !DILocation(line: 7, column: 4, scope: !5)
!15 = !DILocation(line: 7, column: 4, scope: !5)
!16 = !DILocation(line: 7, column: 4, scope: !5)
!17 = !DILocation(line: 0, column: 0, scope: !7)
!18 = !DILocation(line: 10, column: 9, scope: !7)
!19 = !DILocation(line: 11, column: 15, scope: !7)
!20 = !DILocation(line: 11, column: 15, scope: !7)
!21 = !DILocation(line: 11, column: 4, scope: !7)
