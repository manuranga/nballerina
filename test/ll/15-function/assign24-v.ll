@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_sum}, align 8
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
define internal void @_B_sum(i64 %0, ptr addrspace(1) %1) !dbg !7 {
  %init = alloca i64
  %rest = alloca ptr addrspace(1)
  %result = alloca i64
  %3 = alloca i64
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %50, label %14
14:
  store i64 %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %15 = load i64, ptr %init
  store i64 %15, ptr %result
  %16 = load ptr addrspace(1), ptr %rest
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %16), !dbg !23
  %18 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %17), !dbg !24
  store i64 %18, ptr %3
  store i64 0, ptr %i
  br label %19
19:
  %20 = load i64, ptr %i
  %21 = load i64, ptr %3
  %22 = icmp slt i64 %20, %21
  store i1 %22, ptr %4
  %23 = load i1, ptr %4
  br i1 %23, label %36, label %24
24:
  %25 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %26 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %25, i64 0, i32 3
  %27 = load ptr addrspace(1), ptr addrspace(1) %26, align 8
  %28 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %29 = load i64, ptr %result
  %30 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %29), !dbg !26
  %31 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %28, i64 0, i64 0
  store ptr addrspace(1) %30, ptr addrspace(1) %31
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %25, i64 0, i32 1
  store i64 1, ptr addrspace(1) %32
  %33 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %34 = getelementptr i8, ptr addrspace(1) %33, i64 864691128455135236
  store ptr addrspace(1) %34, ptr %8
  %35 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %35), !dbg !27
  store ptr addrspace(1) null, ptr %9
  ret void
36:
  %37 = load ptr addrspace(1), ptr %rest
  %38 = load i64, ptr %i
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %40 = bitcast ptr addrspace(1) %39 to ptr addrspace(1)
  %41 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  %42 = load i64, ptr addrspace(1) %41, align 8
  %43 = icmp ult i64 %38, %42
  br i1 %43, label %52, label %55
44:
  %45 = load i64, ptr %i
  %46 = add nsw i64 %45, 1
  store i64 %46, ptr %7
  %47 = load i64, ptr %7
  store i64 %47, ptr %i
  br label %19
48:
  %49 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !28
  unreachable
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !21
  call void @_bal_panic(ptr addrspace(1) %51), !dbg !22
  unreachable
52:
  %53 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %54 = icmp ne ptr addrspace(1) %53, null
  br i1 %54, label %57, label %63
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 3077), !dbg !21
  store ptr addrspace(1) %56, ptr %10
  br label %48
57:
  %58 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %59 = load ptr addrspace(1), ptr addrspace(1) %58, align 8
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = getelementptr inbounds [0 x i64], ptr addrspace(1) %60, i64 0, i64 %38
  %62 = load i64, ptr addrspace(1) %61, align 8
  store i64 %62, ptr %5
  br label %69
63:
  %64 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 0
  %65 = load ptr, ptr addrspace(1) %64, align 8
  %66 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %65, i64 0, i32 6
  %67 = load ptr, ptr %66, align 8
  %68 = call i64 %67(ptr addrspace(1) %37, i64 %38)
  store i64 %68, ptr %5
  br label %69
69:
  %70 = load i64, ptr %result
  %71 = load i64, ptr %5
  %72 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %70, i64 %71)
  %73 = extractvalue {i64, i1} %72, 1
  br i1 %73, label %77, label %74
74:
  %75 = extractvalue {i64, i1} %72, 0
  store i64 %75, ptr %6
  %76 = load i64, ptr %6
  store i64 %76, ptr %result
  br label %44
77:
  %78 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !21
  store ptr addrspace(1) %78, ptr %10
  br label %48
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign24-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"sum", linkageName:"_B_sum", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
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
