@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_f1}, align 8
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %a.3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %35, label %7
7:
  %8 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %8, ptr %a
  %9 = load ptr addrspace(1), ptr %a
  %10 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %9), !dbg !12
  br i1 %10, label %11, label %31
11:
  %12 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %12, ptr %a.1
  %13 = load ptr addrspace(1), ptr %a.1
  %14 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %13, i64 72057594037927928)
  %15 = addrspacecast ptr addrspace(1) %14 to ptr
  %16 = bitcast ptr %15 to ptr
  %17 = getelementptr inbounds {ptr, ptr}, ptr %16, i32 0, i32 0
  %18 = load ptr, ptr %17
  %19 = getelementptr inbounds {ptr, ptr}, ptr %16, i32 0, i32 1
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %18, i32 0, i32 1
  %22 = and i64 72057594037927935, 1
  %23 = or i64 2449958197289549824, %22
  %24 = getelementptr i8, ptr addrspace(1) null, i64 %23
  %25 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %24), !dbg !13
  %26 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !14
  %27 = getelementptr inbounds ptr addrspace(1), ptr %26, i64 0
  store ptr addrspace(1) %25, ptr %27
  %28 = load ptr addrspace(1), ptr %a.1
  %29 = call i1 @_bal_function_is_closure(ptr addrspace(1) %28), !dbg !15
  %30 = call i1 @llvm.expect.i1(i1 %29, i1 0)
  br i1 %30, label %37, label %42
31:
  %32 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %32, ptr %a.2
  br label %33
33:
  %34 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %34, ptr %a.3
  ret void
35:
  %36 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %36), !dbg !10
  unreachable
37:
  %38 = bitcast ptr %16 to ptr
  %39 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %38, i32 0, i32 3
  %40 = load ptr, ptr %21
  %41 = call ptr addrspace(1) %40(ptr %20, ptr %26, i64 1, i1 1, ptr %39), !dbg !16
  store ptr addrspace(1) %41, ptr %1
  br label %46
42:
  %43 = addrspacecast ptr addrspace(1) null to ptr
  %44 = load ptr, ptr %21
  %45 = call ptr addrspace(1) %44(ptr %20, ptr %26, i64 1, i1 0, ptr %43), !dbg !17
  store ptr addrspace(1) %45, ptr %1
  br label %46
46:
  %47 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !18
  %48 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 3
  %49 = load ptr addrspace(1), ptr addrspace(1) %48, align 8
  %50 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %51 = load ptr addrspace(1), ptr %1
  %52 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %50, i64 0, i64 0
  store ptr addrspace(1) %51, ptr addrspace(1) %52
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 1
  store i64 1, ptr addrspace(1) %53
  %54 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %55 = getelementptr i8, ptr addrspace(1) %54, i64 864691128455135236
  store ptr addrspace(1) %55, ptr %2
  %56 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %56), !dbg !19
  store ptr addrspace(1) null, ptr %3
  br label %33
}
define internal i64 @_B_f1(i64 %0) !dbg !7 {
  %i = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %7, label %5
5:
  store i64 %0, ptr %i
  %6 = load i64, ptr %i
  ret i64 %6
7:
  %8 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !20
  call void @_bal_panic(ptr addrspace(1) %8), !dbg !21
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeTest4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"f1", linkageName:"_B_f1", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 5, column: 16, scope: !5)
!11 = !DILocation(line: 6, column: 10, scope: !5)
!12 = !DILocation(line: 7, column: 9, scope: !5)
!13 = !DILocation(line: 8, column: 17, scope: !5)
!14 = !DILocation(line: 8, column: 17, scope: !5)
!15 = !DILocation(line: 8, column: 17, scope: !5)
!16 = !DILocation(line: 8, column: 17, scope: !5)
!17 = !DILocation(line: 8, column: 17, scope: !5)
!18 = !DILocation(line: 8, column: 17, scope: !5)
!19 = !DILocation(line: 8, column: 6, scope: !5)
!20 = !DILocation(line: 0, column: 0, scope: !7)
!21 = !DILocation(line: 12, column: 9, scope: !7)
