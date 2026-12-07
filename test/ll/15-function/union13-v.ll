@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %res = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %30, label %10
10:
  %11 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %11, ptr %f
  %12 = load ptr addrspace(1), ptr %f
  %13 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %12, i64 72057594037927928)
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = bitcast ptr %14 to ptr
  %16 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 0
  %17 = load ptr, ptr %16
  %18 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 1
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %17, i32 0, i32 1
  %21 = and i64 72057594037927935, 1
  %22 = or i64 2449958197289549824, %21
  %23 = getelementptr i8, ptr addrspace(1) null, i64 %22
  %24 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %23), !dbg !14
  %25 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !15
  %26 = getelementptr inbounds ptr addrspace(1), ptr %25, i64 0
  store ptr addrspace(1) %24, ptr %26
  %27 = load ptr addrspace(1), ptr %f
  %28 = call i1 @_bal_function_is_closure(ptr addrspace(1) %27), !dbg !16
  %29 = call i1 @llvm.expect.i1(i1 %28, i1 0)
  br i1 %29, label %32, label %37
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !12
  unreachable
32:
  %33 = bitcast ptr %15 to ptr
  %34 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %33, i32 0, i32 3
  %35 = load ptr, ptr %20
  %36 = call ptr addrspace(1) %35(ptr %19, ptr %25, i64 1, i1 1, ptr %34), !dbg !17
  store ptr addrspace(1) %36, ptr %1
  br label %41
37:
  %38 = addrspacecast ptr addrspace(1) null to ptr
  %39 = load ptr, ptr %20
  %40 = call ptr addrspace(1) %39(ptr %19, ptr %25, i64 1, i1 0, ptr %38), !dbg !18
  store ptr addrspace(1) %40, ptr %1
  br label %41
41:
  %42 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %42, ptr %res
  %43 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !19
  %44 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %43, i64 0, i32 3
  %45 = load ptr addrspace(1), ptr addrspace(1) %44, align 8
  %46 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %47 = load ptr addrspace(1), ptr %res
  %48 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %46, i64 0, i64 0
  store ptr addrspace(1) %47, ptr addrspace(1) %48
  %49 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %43, i64 0, i32 1
  store i64 1, ptr addrspace(1) %49
  %50 = bitcast ptr addrspace(1) %43 to ptr addrspace(1)
  %51 = getelementptr i8, ptr addrspace(1) %50, i64 864691128455135236
  store ptr addrspace(1) %51, ptr %2
  %52 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %52), !dbg !20
  store ptr addrspace(1) null, ptr %3
  %53 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !21
  store ptr addrspace(1) %53, ptr %f
  %54 = load ptr addrspace(1), ptr %f
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 72057594037927928)
  %56 = addrspacecast ptr addrspace(1) %55 to ptr
  %57 = bitcast ptr %56 to ptr
  %58 = getelementptr inbounds {ptr, ptr}, ptr %57, i32 0, i32 0
  %59 = load ptr, ptr %58
  %60 = getelementptr inbounds {ptr, ptr}, ptr %57, i32 0, i32 1
  %61 = load ptr, ptr %60
  %62 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %59, i32 0, i32 1
  %63 = and i64 72057594037927935, 10
  %64 = or i64 2449958197289549824, %63
  %65 = getelementptr i8, ptr addrspace(1) null, i64 %64
  %66 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %65), !dbg !22
  %67 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !23
  %68 = getelementptr inbounds ptr addrspace(1), ptr %67, i64 0
  store ptr addrspace(1) %66, ptr %68
  %69 = load ptr addrspace(1), ptr %f
  %70 = call i1 @_bal_function_is_closure(ptr addrspace(1) %69), !dbg !24
  %71 = call i1 @llvm.expect.i1(i1 %70, i1 0)
  br i1 %71, label %72, label %77
72:
  %73 = bitcast ptr %57 to ptr
  %74 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %73, i32 0, i32 3
  %75 = load ptr, ptr %62
  %76 = call ptr addrspace(1) %75(ptr %61, ptr %67, i64 1, i1 1, ptr %74), !dbg !25
  store ptr addrspace(1) %76, ptr %4
  br label %81
77:
  %78 = addrspacecast ptr addrspace(1) null to ptr
  %79 = load ptr, ptr %62
  %80 = call ptr addrspace(1) %79(ptr %61, ptr %67, i64 1, i1 0, ptr %78), !dbg !26
  store ptr addrspace(1) %80, ptr %4
  br label %81
81:
  %82 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %82, ptr %res
  %83 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !27
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 3
  %85 = load ptr addrspace(1), ptr addrspace(1) %84, align 8
  %86 = bitcast ptr addrspace(1) %85 to ptr addrspace(1)
  %87 = load ptr addrspace(1), ptr %res
  %88 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %86, i64 0, i64 0
  store ptr addrspace(1) %87, ptr addrspace(1) %88
  %89 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 1
  store i64 1, ptr addrspace(1) %89
  %90 = bitcast ptr addrspace(1) %83 to ptr addrspace(1)
  %91 = getelementptr i8, ptr addrspace(1) %90, i64 864691128455135236
  store ptr addrspace(1) %91, ptr %5
  %92 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %92), !dbg !28
  store ptr addrspace(1) null, ptr %6
  ret void
}
define internal i64 @_B_foo(i64 %0) !dbg !7 {
  %x = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %x
  %8 = load i64, ptr %x
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !31
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 4100), !dbg !29
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !30
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !29
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
define internal void @_B_bar(i64 %0) !dbg !9 {
  %x = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %19, label %7
7:
  store i64 %0, ptr %x
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !34
  %9 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 3
  %10 = load ptr addrspace(1), ptr addrspace(1) %9, align 8
  %11 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %12 = load i64, ptr %x
  %13 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %12), !dbg !35
  %14 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 0
  store ptr addrspace(1) %13, ptr addrspace(1) %14
  %15 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 1
  store i64 1, ptr addrspace(1) %15
  %16 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %17 = getelementptr i8, ptr addrspace(1) %16, i64 864691128455135236
  store ptr addrspace(1) %17, ptr %2
  %18 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %18), !dbg !36
  store ptr addrspace(1) null, ptr %3
  ret void
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 5124), !dbg !32
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !33
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/union13-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 16, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 20, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 7, column: 16, scope: !5)
!13 = !DILocation(line: 8, column: 9, scope: !5)
!14 = !DILocation(line: 9, column: 15, scope: !5)
!15 = !DILocation(line: 9, column: 15, scope: !5)
!16 = !DILocation(line: 9, column: 15, scope: !5)
!17 = !DILocation(line: 9, column: 15, scope: !5)
!18 = !DILocation(line: 9, column: 15, scope: !5)
!19 = !DILocation(line: 10, column: 15, scope: !5)
!20 = !DILocation(line: 10, column: 4, scope: !5)
!21 = !DILocation(line: 11, column: 6, scope: !5)
!22 = !DILocation(line: 12, column: 10, scope: !5)
!23 = !DILocation(line: 12, column: 10, scope: !5)
!24 = !DILocation(line: 12, column: 10, scope: !5)
!25 = !DILocation(line: 12, column: 10, scope: !5)
!26 = !DILocation(line: 12, column: 10, scope: !5)
!27 = !DILocation(line: 13, column: 15, scope: !5)
!28 = !DILocation(line: 13, column: 4, scope: !5)
!29 = !DILocation(line: 0, column: 0, scope: !7)
!30 = !DILocation(line: 16, column: 9, scope: !7)
!31 = !DILocation(line: 18, column: 0, scope: !7)
!32 = !DILocation(line: 0, column: 0, scope: !9)
!33 = !DILocation(line: 20, column: 9, scope: !9)
!34 = !DILocation(line: 21, column: 15, scope: !9)
!35 = !DILocation(line: 21, column: 15, scope: !9)
!36 = !DILocation(line: 21, column: 4, scope: !9)
