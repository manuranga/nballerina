@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @.anonFunction2}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %result = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %21, label %7
7:
  %8 = call i64 @_B_exec(i64 1, i64 2, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store i64 %8, ptr %1
  %9 = load i64, ptr %1
  store i64 %9, ptr %result
  %10 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !14
  %11 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 3
  %12 = load ptr addrspace(1), ptr addrspace(1) %11, align 8
  %13 = bitcast ptr addrspace(1) %12 to ptr addrspace(1)
  %14 = load i64, ptr %result
  %15 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %14), !dbg !15
  %16 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %13, i64 0, i64 0
  store ptr addrspace(1) %15, ptr addrspace(1) %16
  %17 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 1
  store i64 1, ptr addrspace(1) %17
  %18 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %19 = getelementptr i8, ptr addrspace(1) %18, i64 864691128455135236
  store ptr addrspace(1) %19, ptr %2
  %20 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %20), !dbg !16
  store ptr addrspace(1) null, ptr %3
  ret void
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !12
  unreachable
}
define internal i64 @_B_exec(i64 %0, i64 %1, ptr addrspace(1) %2) !dbg !7 {
  %a = alloca i64
  %b = alloca i64
  %f = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %21, label %8
8:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  store ptr addrspace(1) %2, ptr %f
  %9 = load ptr addrspace(1), ptr %f
  %10 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %9, i64 72057594037927928)
  %11 = addrspacecast ptr addrspace(1) %10 to ptr
  %12 = bitcast ptr %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr}, ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %13
  %15 = getelementptr inbounds {ptr, ptr}, ptr %12, i32 0, i32 1
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr addrspace(1), ptr %f
  %19 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %18, i64 4)
  %20 = icmp ne ptr addrspace(1) %19, null
  br i1 %20, label %23, label %27
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !17
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !18
  unreachable
23:
  %24 = load ptr addrspace(1), ptr %f
  %25 = call i1 @_bal_function_is_closure(ptr addrspace(1) %24), !dbg !19
  %26 = call i1 @llvm.expect.i1(i1 %25, i1 0)
  br i1 %26, label %42, label %49
27:
  %28 = load i64, ptr %a
  %29 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %28), !dbg !22
  %30 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %29), !dbg !23
  %31 = load i64, ptr %b
  %32 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %31), !dbg !24
  %33 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %32), !dbg !25
  %34 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !26
  %35 = getelementptr inbounds ptr addrspace(1), ptr %34, i64 0
  store ptr addrspace(1) %30, ptr %35
  %36 = getelementptr inbounds ptr addrspace(1), ptr %34, i64 1
  store ptr addrspace(1) %33, ptr %36
  %37 = load ptr addrspace(1), ptr %f
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !27
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %54, label %60
40:
  %41 = load i64, ptr %4
  ret i64 %41
42:
  %43 = bitcast ptr %12 to ptr
  %44 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %43, i32 0, i32 3
  %45 = load i64, ptr %a
  %46 = load i64, ptr %b
  %47 = bitcast ptr %16 to ptr
  %48 = call i64 %47(ptr %44, i64 %45, i64 %46), !dbg !20
  store i64 %48, ptr %4
  br label %53
49:
  %50 = load i64, ptr %a
  %51 = load i64, ptr %b
  %52 = call i64 %16(i64 %50, i64 %51), !dbg !21
  store i64 %52, ptr %4
  br label %53
53:
  br label %40
54:
  %55 = bitcast ptr %12 to ptr
  %56 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %55, i32 0, i32 3
  %57 = load ptr, ptr %17
  %58 = call ptr addrspace(1) %57(ptr %16, ptr %34, i64 2, i1 1, ptr %56), !dbg !28
  %59 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %58), !dbg !29
  store i64 %59, ptr %4
  br label %65
60:
  %61 = addrspacecast ptr addrspace(1) null to ptr
  %62 = load ptr, ptr %17
  %63 = call ptr addrspace(1) %62(ptr %16, ptr %34, i64 2, i1 0, ptr %61), !dbg !30
  %64 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %63), !dbg !31
  store i64 %64, ptr %4
  br label %65
65:
  br label %40
}
define internal i64 @.anonFunction2(i64 %0, i64 %1) !dbg !9 {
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
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !34
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !32
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !33
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !32
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/arg-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"exec", linkageName:"_B_exec", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 4, column: 16, scope: !5)
!13 = !DILocation(line: 5, column: 17, scope: !5)
!14 = !DILocation(line: 8, column: 15, scope: !5)
!15 = !DILocation(line: 8, column: 15, scope: !5)
!16 = !DILocation(line: 8, column: 4, scope: !5)
!17 = !DILocation(line: 0, column: 0, scope: !7)
!18 = !DILocation(line: 11, column: 9, scope: !7)
!19 = !DILocation(line: 12, column: 11, scope: !7)
!20 = !DILocation(line: 12, column: 11, scope: !7)
!21 = !DILocation(line: 12, column: 11, scope: !7)
!22 = !DILocation(line: 12, column: 11, scope: !7)
!23 = !DILocation(line: 12, column: 11, scope: !7)
!24 = !DILocation(line: 12, column: 11, scope: !7)
!25 = !DILocation(line: 12, column: 11, scope: !7)
!26 = !DILocation(line: 12, column: 11, scope: !7)
!27 = !DILocation(line: 12, column: 11, scope: !7)
!28 = !DILocation(line: 12, column: 11, scope: !7)
!29 = !DILocation(line: 12, column: 11, scope: !7)
!30 = !DILocation(line: 12, column: 11, scope: !7)
!31 = !DILocation(line: 12, column: 11, scope: !7)
!32 = !DILocation(line: 0, column: 0, scope: !9)
!33 = !DILocation(line: 5, column: 28, scope: !9)
!34 = !DILocation(line: 7, column: 4, scope: !9)
