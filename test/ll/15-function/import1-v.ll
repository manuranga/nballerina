@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_Bb02ioprintln}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %21, label %7
7:
  %8 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !9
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
  %18 = load ptr addrspace(1), ptr %f
  %19 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %18, i64 4)
  %20 = icmp ne ptr addrspace(1) %19, null
  br i1 %20, label %23, label %27
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !8
  unreachable
23:
  %24 = load ptr addrspace(1), ptr %f
  %25 = call i1 @_bal_function_is_closure(ptr addrspace(1) %24), !dbg !10
  %26 = call i1 @llvm.expect.i1(i1 %25, i1 0)
  br i1 %26, label %60, label %64
27:
  %28 = and i64 72057594037927935, 1
  %29 = or i64 2449958197289549824, %28
  %30 = getelementptr i8, ptr addrspace(1) null, i64 %29
  %31 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %30), !dbg !13
  %32 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !14
  %33 = getelementptr inbounds ptr addrspace(1), ptr %32, i64 0
  store ptr addrspace(1) %31, ptr %33
  %34 = load ptr addrspace(1), ptr %f
  %35 = call i1 @_bal_function_is_closure(ptr addrspace(1) %34), !dbg !15
  %36 = call i1 @llvm.expect.i1(i1 %35, i1 0)
  br i1 %36, label %66, label %71
37:
  %38 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !18
  store ptr addrspace(1) %38, ptr %f1
  %39 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 2), !dbg !19
  %40 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 3
  %41 = load ptr addrspace(1), ptr addrspace(1) %40, align 8
  %42 = bitcast ptr addrspace(1) %41 to ptr addrspace(1)
  %43 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %42, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187952490046824), ptr addrspace(1) %43
  %44 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %42, i64 0, i64 1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187905245802359), ptr addrspace(1) %44
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 1
  store i64 2, ptr addrspace(1) %45
  %46 = bitcast ptr addrspace(1) %39 to ptr addrspace(1)
  %47 = getelementptr i8, ptr addrspace(1) %46, i64 864691128455135236
  store ptr addrspace(1) %47, ptr %2
  %48 = load ptr addrspace(1), ptr %f1
  %49 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %48, i64 72057594037927928)
  %50 = addrspacecast ptr addrspace(1) %49 to ptr
  %51 = bitcast ptr %50 to ptr
  %52 = getelementptr inbounds {ptr, ptr}, ptr %51, i32 0, i32 0
  %53 = load ptr, ptr %52
  %54 = getelementptr inbounds {ptr, ptr}, ptr %51, i32 0, i32 1
  %55 = load ptr, ptr %54
  %56 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %53, i32 0, i32 1
  %57 = load ptr addrspace(1), ptr %f1
  %58 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %57, i64 4)
  %59 = icmp ne ptr addrspace(1) %58, null
  br i1 %59, label %76, label %80
60:
  %61 = bitcast ptr %12 to ptr
  %62 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %61, i32 0, i32 3
  %63 = bitcast ptr %16 to ptr
  call void %63(ptr %62, i64 1), !dbg !11
  store ptr addrspace(1) null, ptr %1
  br label %65
64:
  call void %16(i64 1), !dbg !12
  store ptr addrspace(1) null, ptr %1
  br label %65
65:
  br label %37
66:
  %67 = bitcast ptr %12 to ptr
  %68 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %67, i32 0, i32 3
  %69 = load ptr, ptr %17
  %70 = call ptr addrspace(1) %69(ptr %16, ptr %32, i64 1, i1 1, ptr %68), !dbg !16
  store ptr addrspace(1) %70, ptr %1
  br label %75
71:
  %72 = addrspacecast ptr addrspace(1) null to ptr
  %73 = load ptr, ptr %17
  %74 = call ptr addrspace(1) %73(ptr %16, ptr %32, i64 1, i1 0, ptr %72), !dbg !17
  store ptr addrspace(1) %74, ptr %1
  br label %75
75:
  br label %37
76:
  %77 = load ptr addrspace(1), ptr %f1
  %78 = call i1 @_bal_function_is_closure(ptr addrspace(1) %77), !dbg !20
  %79 = call i1 @llvm.expect.i1(i1 %78, i1 0)
  br i1 %79, label %102, label %107
80:
  %81 = and i64 72057594037927935, 1
  %82 = or i64 2449958197289549824, %81
  %83 = getelementptr i8, ptr addrspace(1) null, i64 %82
  %84 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %83), !dbg !23
  %85 = and i64 72057594037927935, 2
  %86 = or i64 2449958197289549824, %85
  %87 = getelementptr i8, ptr addrspace(1) null, i64 %86
  %88 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %87), !dbg !24
  %89 = load ptr addrspace(1), ptr %2
  %90 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %89, i64 72057594037927928)
  %91 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i32 0, i32 1
  %93 = load i64, ptr addrspace(1) %92
  %94 = add i64 2, %93
  %95 = call ptr @_bal_function_alloc_uniform_args(i64 %94), !dbg !25
  %96 = getelementptr inbounds ptr addrspace(1), ptr %95, i64 0
  store ptr addrspace(1) %84, ptr %96
  %97 = getelementptr inbounds ptr addrspace(1), ptr %95, i64 1
  store ptr addrspace(1) %88, ptr %97
  call void @_bal_function_add_to_uniform_args(ptr %95, ptr addrspace(1) %91, i64 2), !dbg !26
  %98 = load ptr addrspace(1), ptr %f1
  %99 = call i1 @_bal_function_is_closure(ptr addrspace(1) %98), !dbg !27
  %100 = call i1 @llvm.expect.i1(i1 %99, i1 0)
  br i1 %100, label %110, label %115
101:
  ret void
102:
  %103 = bitcast ptr %51 to ptr
  %104 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %103, i32 0, i32 3
  %105 = load ptr addrspace(1), ptr %2
  %106 = bitcast ptr %55 to ptr
  call void %106(ptr %104, i64 1, i64 2, ptr addrspace(1) %105), !dbg !21
  store ptr addrspace(1) null, ptr %3
  br label %109
107:
  %108 = load ptr addrspace(1), ptr %2
  call void %55(i64 1, i64 2, ptr addrspace(1) %108), !dbg !22
  store ptr addrspace(1) null, ptr %3
  br label %109
109:
  br label %101
110:
  %111 = bitcast ptr %51 to ptr
  %112 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %111, i32 0, i32 3
  %113 = load ptr, ptr %56
  %114 = call ptr addrspace(1) %113(ptr %55, ptr %95, i64 %94, i1 1, ptr %112), !dbg !28
  store ptr addrspace(1) %114, ptr %3
  br label %119
115:
  %116 = addrspacecast ptr addrspace(1) null to ptr
  %117 = load ptr, ptr %56
  %118 = call ptr addrspace(1) %117(ptr %55, ptr %95, i64 %94, i1 0, ptr %116), !dbg !29
  store ptr addrspace(1) %118, ptr %3
  br label %119
119:
  br label %101
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/import1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 4, column: 16, scope: !5)
!9 = !DILocation(line: 5, column: 8, scope: !5)
!10 = !DILocation(line: 6, column: 4, scope: !5)
!11 = !DILocation(line: 6, column: 4, scope: !5)
!12 = !DILocation(line: 6, column: 4, scope: !5)
!13 = !DILocation(line: 6, column: 4, scope: !5)
!14 = !DILocation(line: 6, column: 4, scope: !5)
!15 = !DILocation(line: 6, column: 4, scope: !5)
!16 = !DILocation(line: 6, column: 4, scope: !5)
!17 = !DILocation(line: 6, column: 4, scope: !5)
!18 = !DILocation(line: 7, column: 10, scope: !5)
!19 = !DILocation(line: 8, column: 13, scope: !5)
!20 = !DILocation(line: 8, column: 4, scope: !5)
!21 = !DILocation(line: 8, column: 4, scope: !5)
!22 = !DILocation(line: 8, column: 4, scope: !5)
!23 = !DILocation(line: 8, column: 4, scope: !5)
!24 = !DILocation(line: 8, column: 4, scope: !5)
!25 = !DILocation(line: 8, column: 4, scope: !5)
!26 = !DILocation(line: 8, column: 4, scope: !5)
!27 = !DILocation(line: 8, column: 4, scope: !5)
!28 = !DILocation(line: 8, column: 4, scope: !5)
!29 = !DILocation(line: 8, column: 4, scope: !5)
