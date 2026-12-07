@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
7:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %a
  %8 = load ptr addrspace(1), ptr %a
  %9 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %8, i64 72057594037927928)
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = bitcast ptr %10 to ptr
  %12 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12
  %14 = getelementptr inbounds {ptr, ptr}, ptr %11, i32 0, i32 1
  %15 = load ptr, ptr %14
  %16 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %13, i32 0, i32 1
  %17 = load ptr addrspace(1), ptr %a
  %18 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %17, i64 4)
  %19 = icmp ne ptr addrspace(1) %18, null
  br i1 %19, label %22, label %26
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !10
  unreachable
22:
  %23 = load ptr addrspace(1), ptr %a
  %24 = call i1 @_bal_function_is_closure(ptr addrspace(1) %23), !dbg !11
  %25 = call i1 @llvm.expect.i1(i1 %24, i1 0)
  br i1 %25, label %43, label %48
26:
  %27 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !14
  %28 = load ptr addrspace(1), ptr %a
  %29 = call i1 @_bal_function_is_closure(ptr addrspace(1) %28), !dbg !15
  %30 = call i1 @llvm.expect.i1(i1 %29, i1 0)
  br i1 %30, label %51, label %57
31:
  %32 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !20
  %33 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 3
  %34 = load ptr addrspace(1), ptr addrspace(1) %33, align 8
  %35 = bitcast ptr addrspace(1) %34 to ptr addrspace(1)
  %36 = load i64, ptr %1
  %37 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %36), !dbg !21
  %38 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %35, i64 0, i64 0
  store ptr addrspace(1) %37, ptr addrspace(1) %38
  %39 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 1
  store i64 1, ptr addrspace(1) %39
  %40 = bitcast ptr addrspace(1) %32 to ptr addrspace(1)
  %41 = getelementptr i8, ptr addrspace(1) %40, i64 864691128455135236
  store ptr addrspace(1) %41, ptr %2
  %42 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %42), !dbg !22
  store ptr addrspace(1) null, ptr %3
  ret void
43:
  %44 = bitcast ptr %11 to ptr
  %45 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %44, i32 0, i32 3
  %46 = bitcast ptr %15 to ptr
  %47 = call i64 %46(ptr %45), !dbg !12
  store i64 %47, ptr %1
  br label %50
48:
  %49 = call i64 %15(), !dbg !13
  store i64 %49, ptr %1
  br label %50
50:
  br label %31
51:
  %52 = bitcast ptr %11 to ptr
  %53 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %52, i32 0, i32 3
  %54 = load ptr, ptr %16
  %55 = call ptr addrspace(1) %54(ptr %15, ptr %27, i64 0, i1 1, ptr %53), !dbg !16
  %56 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %55), !dbg !17
  store i64 %56, ptr %1
  br label %62
57:
  %58 = addrspacecast ptr addrspace(1) null to ptr
  %59 = load ptr, ptr %16
  %60 = call ptr addrspace(1) %59(ptr %15, ptr %27, i64 0, i1 0, ptr %58), !dbg !18
  %61 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %60), !dbg !19
  store i64 %61, ptr %1
  br label %62
62:
  br label %31
}
define internal i64 @_B_foo() !dbg !7 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i64 5
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !23
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !24
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign14-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 2, column: 16, scope: !5)
!11 = !DILocation(line: 4, column: 15, scope: !5)
!12 = !DILocation(line: 4, column: 15, scope: !5)
!13 = !DILocation(line: 4, column: 15, scope: !5)
!14 = !DILocation(line: 4, column: 15, scope: !5)
!15 = !DILocation(line: 4, column: 15, scope: !5)
!16 = !DILocation(line: 4, column: 15, scope: !5)
!17 = !DILocation(line: 4, column: 15, scope: !5)
!18 = !DILocation(line: 4, column: 15, scope: !5)
!19 = !DILocation(line: 4, column: 15, scope: !5)
!20 = !DILocation(line: 4, column: 15, scope: !5)
!21 = !DILocation(line: 4, column: 15, scope: !5)
!22 = !DILocation(line: 4, column: 4, scope: !5)
!23 = !DILocation(line: 0, column: 0, scope: !7)
!24 = !DILocation(line: 7, column: 9, scope: !7)
