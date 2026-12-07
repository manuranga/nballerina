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
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %r1 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %val = alloca i64
  %r2 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %r3 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %33, label %13
13:
  %14 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %14, ptr %f
  %15 = load ptr addrspace(1), ptr %f
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = and i64 72057594037927935, 2
  %25 = or i64 2449958197289549824, %24
  %26 = getelementptr i8, ptr addrspace(1) null, i64 %25
  %27 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %26), !dbg !12
  %28 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !13
  %29 = getelementptr inbounds ptr addrspace(1), ptr %28, i64 0
  store ptr addrspace(1) %27, ptr %29
  %30 = load ptr addrspace(1), ptr %f
  %31 = call i1 @_bal_function_is_closure(ptr addrspace(1) %30), !dbg !14
  %32 = call i1 @llvm.expect.i1(i1 %31, i1 0)
  br i1 %32, label %35, label %40
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !10
  unreachable
35:
  %36 = bitcast ptr %18 to ptr
  %37 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %36, i32 0, i32 3
  %38 = load ptr, ptr %23
  %39 = call ptr addrspace(1) %38(ptr %22, ptr %28, i64 1, i1 1, ptr %37), !dbg !15
  store ptr addrspace(1) %39, ptr %1
  br label %44
40:
  %41 = addrspacecast ptr addrspace(1) null to ptr
  %42 = load ptr, ptr %23
  %43 = call ptr addrspace(1) %42(ptr %22, ptr %28, i64 1, i1 0, ptr %41), !dbg !16
  store ptr addrspace(1) %43, ptr %1
  br label %44
44:
  %45 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %45, ptr %r1
  %46 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !17
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %48 = load ptr addrspace(1), ptr addrspace(1) %47, align 8
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = load ptr addrspace(1), ptr %r1
  %51 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %49, i64 0, i64 0
  store ptr addrspace(1) %50, ptr addrspace(1) %51
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  store i64 1, ptr addrspace(1) %52
  %53 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %54 = getelementptr i8, ptr addrspace(1) %53, i64 864691128455135236
  store ptr addrspace(1) %54, ptr %2
  %55 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %55), !dbg !18
  store ptr addrspace(1) null, ptr %3
  store i64 3, ptr %val
  %56 = load ptr addrspace(1), ptr %f
  %57 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %56, i64 72057594037927928)
  %58 = addrspacecast ptr addrspace(1) %57 to ptr
  %59 = bitcast ptr %58 to ptr
  %60 = getelementptr inbounds {ptr, ptr}, ptr %59, i32 0, i32 0
  %61 = load ptr, ptr %60
  %62 = getelementptr inbounds {ptr, ptr}, ptr %59, i32 0, i32 1
  %63 = load ptr, ptr %62
  %64 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %61, i32 0, i32 1
  %65 = load i64, ptr %val
  %66 = and i64 72057594037927935, %65
  %67 = or i64 2449958197289549824, %66
  %68 = getelementptr i8, ptr addrspace(1) null, i64 %67
  %69 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %68), !dbg !19
  %70 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %71 = getelementptr inbounds ptr addrspace(1), ptr %70, i64 0
  store ptr addrspace(1) %69, ptr %71
  %72 = load ptr addrspace(1), ptr %f
  %73 = call i1 @_bal_function_is_closure(ptr addrspace(1) %72), !dbg !21
  %74 = call i1 @llvm.expect.i1(i1 %73, i1 0)
  br i1 %74, label %75, label %80
75:
  %76 = bitcast ptr %59 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = load ptr, ptr %64
  %79 = call ptr addrspace(1) %78(ptr %63, ptr %70, i64 1, i1 1, ptr %77), !dbg !22
  store ptr addrspace(1) %79, ptr %4
  br label %84
80:
  %81 = addrspacecast ptr addrspace(1) null to ptr
  %82 = load ptr, ptr %64
  %83 = call ptr addrspace(1) %82(ptr %63, ptr %70, i64 1, i1 0, ptr %81), !dbg !23
  store ptr addrspace(1) %83, ptr %4
  br label %84
84:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411), ptr %r2
  %85 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %85, i64 0, i32 3
  %87 = load ptr addrspace(1), ptr addrspace(1) %86, align 8
  %88 = bitcast ptr addrspace(1) %87 to ptr addrspace(1)
  %89 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %88, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411), ptr addrspace(1) %89
  %90 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %85, i64 0, i32 1
  store i64 1, ptr addrspace(1) %90
  %91 = bitcast ptr addrspace(1) %85 to ptr addrspace(1)
  %92 = getelementptr i8, ptr addrspace(1) %91, i64 864691128455135236
  store ptr addrspace(1) %92, ptr %5
  %93 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %93), !dbg !25
  store ptr addrspace(1) null, ptr %6
  %94 = load ptr addrspace(1), ptr %f
  %95 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %94, i64 72057594037927928)
  %96 = addrspacecast ptr addrspace(1) %95 to ptr
  %97 = bitcast ptr %96 to ptr
  %98 = getelementptr inbounds {ptr, ptr}, ptr %97, i32 0, i32 0
  %99 = load ptr, ptr %98
  %100 = getelementptr inbounds {ptr, ptr}, ptr %97, i32 0, i32 1
  %101 = load ptr, ptr %100
  %102 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %99, i32 0, i32 1
  %103 = and i64 72057594037927935, 5
  %104 = or i64 2449958197289549824, %103
  %105 = getelementptr i8, ptr addrspace(1) null, i64 %104
  %106 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %105), !dbg !26
  %107 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !27
  %108 = getelementptr inbounds ptr addrspace(1), ptr %107, i64 0
  store ptr addrspace(1) %106, ptr %108
  %109 = load ptr addrspace(1), ptr %f
  %110 = call i1 @_bal_function_is_closure(ptr addrspace(1) %109), !dbg !28
  %111 = call i1 @llvm.expect.i1(i1 %110, i1 0)
  br i1 %111, label %112, label %117
112:
  %113 = bitcast ptr %97 to ptr
  %114 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %113, i32 0, i32 3
  %115 = load ptr, ptr %102
  %116 = call ptr addrspace(1) %115(ptr %101, ptr %107, i64 1, i1 1, ptr %114), !dbg !29
  store ptr addrspace(1) %116, ptr %7
  br label %121
117:
  %118 = addrspacecast ptr addrspace(1) null to ptr
  %119 = load ptr, ptr %102
  %120 = call ptr addrspace(1) %119(ptr %101, ptr %107, i64 1, i1 0, ptr %118), !dbg !30
  store ptr addrspace(1) %120, ptr %7
  br label %121
121:
  %122 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %122, ptr %r3
  %123 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !31
  %124 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %123, i64 0, i32 3
  %125 = load ptr addrspace(1), ptr addrspace(1) %124, align 8
  %126 = bitcast ptr addrspace(1) %125 to ptr addrspace(1)
  %127 = load ptr addrspace(1), ptr %r3
  %128 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %126, i64 0, i64 0
  store ptr addrspace(1) %127, ptr addrspace(1) %128
  %129 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %123, i64 0, i32 1
  store i64 1, ptr addrspace(1) %129
  %130 = bitcast ptr addrspace(1) %123 to ptr addrspace(1)
  %131 = getelementptr i8, ptr addrspace(1) %130, i64 864691128455135236
  store ptr addrspace(1) %131, ptr %8
  %132 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %132), !dbg !32
  store ptr addrspace(1) null, ptr %9
  ret void
}
define internal ptr addrspace(1) @_B_foo(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store i64 %0, ptr %a
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 5124), !dbg !33
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !34
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection8-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 20, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 9, column: 16, scope: !5)
!11 = !DILocation(line: 10, column: 8, scope: !5)
!12 = !DILocation(line: 11, column: 17, scope: !5)
!13 = !DILocation(line: 11, column: 17, scope: !5)
!14 = !DILocation(line: 11, column: 17, scope: !5)
!15 = !DILocation(line: 11, column: 17, scope: !5)
!16 = !DILocation(line: 11, column: 17, scope: !5)
!17 = !DILocation(line: 12, column: 15, scope: !5)
!18 = !DILocation(line: 12, column: 4, scope: !5)
!19 = !DILocation(line: 14, column: 13, scope: !5)
!20 = !DILocation(line: 14, column: 13, scope: !5)
!21 = !DILocation(line: 14, column: 13, scope: !5)
!22 = !DILocation(line: 14, column: 13, scope: !5)
!23 = !DILocation(line: 14, column: 13, scope: !5)
!24 = !DILocation(line: 15, column: 15, scope: !5)
!25 = !DILocation(line: 15, column: 4, scope: !5)
!26 = !DILocation(line: 16, column: 17, scope: !5)
!27 = !DILocation(line: 16, column: 17, scope: !5)
!28 = !DILocation(line: 16, column: 17, scope: !5)
!29 = !DILocation(line: 16, column: 17, scope: !5)
!30 = !DILocation(line: 16, column: 17, scope: !5)
!31 = !DILocation(line: 17, column: 15, scope: !5)
!32 = !DILocation(line: 17, column: 4, scope: !5)
!33 = !DILocation(line: 0, column: 0, scope: !7)
!34 = !DILocation(line: 20, column: 9, scope: !7)
