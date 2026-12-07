@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %19, label %5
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
  %16 = load ptr addrspace(1), ptr %f
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 4)
  %18 = icmp ne ptr addrspace(1) %17, null
  br i1 %18, label %21, label %25
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !10
  unreachable
21:
  %22 = load ptr addrspace(1), ptr %f
  %23 = call i1 @_bal_function_is_closure(ptr addrspace(1) %22), !dbg !12
  %24 = call i1 @llvm.expect.i1(i1 %23, i1 0)
  br i1 %24, label %41, label %45
25:
  %26 = and i64 72057594037927935, 1
  %27 = or i64 2449958197289549824, %26
  %28 = getelementptr i8, ptr addrspace(1) null, i64 %27
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %28), !dbg !15
  %30 = and i64 72057594037927935, 2
  %31 = or i64 2449958197289549824, %30
  %32 = getelementptr i8, ptr addrspace(1) null, i64 %31
  %33 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %32), !dbg !16
  %34 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !17
  %35 = getelementptr inbounds ptr addrspace(1), ptr %34, i64 0
  store ptr addrspace(1) %29, ptr %35
  %36 = getelementptr inbounds ptr addrspace(1), ptr %34, i64 1
  store ptr addrspace(1) %33, ptr %36
  %37 = load ptr addrspace(1), ptr %f
  %38 = call i1 @_bal_function_is_closure(ptr addrspace(1) %37), !dbg !18
  %39 = call i1 @llvm.expect.i1(i1 %38, i1 0)
  br i1 %39, label %47, label %52
40:
  ret void
41:
  %42 = bitcast ptr %10 to ptr
  %43 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %42, i32 0, i32 3
  %44 = bitcast ptr %14 to ptr
  call void %44(ptr %43, i64 1, i64 2), !dbg !13
  store ptr addrspace(1) null, ptr %1
  br label %46
45:
  call void %14(i64 1, i64 2), !dbg !14
  store ptr addrspace(1) null, ptr %1
  br label %46
46:
  br label %40
47:
  %48 = bitcast ptr %10 to ptr
  %49 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %48, i32 0, i32 3
  %50 = load ptr, ptr %15
  %51 = call ptr addrspace(1) %50(ptr %14, ptr %34, i64 2, i1 1, ptr %49), !dbg !19
  store ptr addrspace(1) %51, ptr %1
  br label %56
52:
  %53 = addrspacecast ptr addrspace(1) null to ptr
  %54 = load ptr, ptr %15
  %55 = call ptr addrspace(1) %54(ptr %14, ptr %34, i64 2, i1 0, ptr %53), !dbg !20
  store ptr addrspace(1) %55, ptr %1
  br label %56
56:
  br label %40
}
define internal void @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %48, label %13
13:
  store ptr addrspace(1) %0, ptr %vals
  store i64 0, ptr %sum
  %14 = load ptr addrspace(1), ptr %vals
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %14), !dbg !23
  %16 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %15), !dbg !24
  store i64 %16, ptr %2
  store i64 0, ptr %i
  br label %17
17:
  %18 = load i64, ptr %i
  %19 = load i64, ptr %2
  %20 = icmp slt i64 %18, %19
  store i1 %20, ptr %3
  %21 = load i1, ptr %3
  br i1 %21, label %34, label %22
22:
  %23 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %24 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 3
  %25 = load ptr addrspace(1), ptr addrspace(1) %24, align 8
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = load i64, ptr %sum
  %28 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %27), !dbg !26
  %29 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %26, i64 0, i64 0
  store ptr addrspace(1) %28, ptr addrspace(1) %29
  %30 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 1
  store i64 1, ptr addrspace(1) %30
  %31 = bitcast ptr addrspace(1) %23 to ptr addrspace(1)
  %32 = getelementptr i8, ptr addrspace(1) %31, i64 864691128455135236
  store ptr addrspace(1) %32, ptr %7
  %33 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %33), !dbg !27
  store ptr addrspace(1) null, ptr %8
  ret void
34:
  %35 = load ptr addrspace(1), ptr %vals
  %36 = load i64, ptr %i
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 72057594037927928)
  %38 = bitcast ptr addrspace(1) %37 to ptr addrspace(1)
  %39 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 1
  %40 = load i64, ptr addrspace(1) %39, align 8
  %41 = icmp ult i64 %36, %40
  br i1 %41, label %50, label %53
42:
  %43 = load i64, ptr %i
  %44 = add nsw i64 %43, 1
  store i64 %44, ptr %6
  %45 = load i64, ptr %6
  store i64 %45, ptr %i
  br label %17
46:
  %47 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %47), !dbg !28
  unreachable
48:
  %49 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !21
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !22
  unreachable
50:
  %51 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 4)
  %52 = icmp ne ptr addrspace(1) %51, null
  br i1 %52, label %55, label %61
53:
  %54 = call ptr addrspace(1) @_bal_panic_construct(i64 3077), !dbg !21
  store ptr addrspace(1) %54, ptr %9
  br label %46
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 3
  %57 = load ptr addrspace(1), ptr addrspace(1) %56, align 8
  %58 = bitcast ptr addrspace(1) %57 to ptr addrspace(1)
  %59 = getelementptr inbounds [0 x i64], ptr addrspace(1) %58, i64 0, i64 %36
  %60 = load i64, ptr addrspace(1) %59, align 8
  store i64 %60, ptr %4
  br label %67
61:
  %62 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 0
  %63 = load ptr, ptr addrspace(1) %62, align 8
  %64 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %63, i64 0, i32 6
  %65 = load ptr, ptr %64, align 8
  %66 = call i64 %65(ptr addrspace(1) %35, i64 %36)
  store i64 %66, ptr %4
  br label %67
67:
  %68 = load i64, ptr %sum
  %69 = load i64, ptr %4
  %70 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %68, i64 %69)
  %71 = extractvalue {i64, i1} %70, 1
  br i1 %71, label %75, label %72
72:
  %73 = extractvalue {i64, i1} %70, 0
  store i64 %73, ptr %5
  %74 = load i64, ptr %5
  store i64 %74, ptr %sum
  br label %42
75:
  %76 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !21
  store ptr addrspace(1) %76, ptr %9
  br label %46
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/noReturn-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 8, scope: !5)
!12 = !DILocation(line: 6, column: 4, scope: !5)
!13 = !DILocation(line: 6, column: 4, scope: !5)
!14 = !DILocation(line: 6, column: 4, scope: !5)
!15 = !DILocation(line: 6, column: 4, scope: !5)
!16 = !DILocation(line: 6, column: 4, scope: !5)
!17 = !DILocation(line: 6, column: 4, scope: !5)
!18 = !DILocation(line: 6, column: 4, scope: !5)
!19 = !DILocation(line: 6, column: 4, scope: !5)
!20 = !DILocation(line: 6, column: 4, scope: !5)
!21 = !DILocation(line: 0, column: 0, scope: !7)
!22 = !DILocation(line: 9, column: 9, scope: !7)
!23 = !DILocation(line: 11, column: 32, scope: !7)
!24 = !DILocation(line: 11, column: 32, scope: !7)
!25 = !DILocation(line: 14, column: 15, scope: !7)
!26 = !DILocation(line: 14, column: 15, scope: !7)
!27 = !DILocation(line: 14, column: 4, scope: !7)
!28 = !DILocation(line: 15, column: 0, scope: !7)
