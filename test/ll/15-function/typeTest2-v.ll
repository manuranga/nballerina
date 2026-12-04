@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_f1}, align 8
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %27, label %7
7:
  %8 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %8, ptr %a
  %9 = load ptr addrspace(1), ptr %a
  %10 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %9), !dbg !12
  br i1 %10, label %11, label %25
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
  %22 = load ptr addrspace(1), ptr %a.1
  %23 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %22, i64 4)
  %24 = icmp ne ptr addrspace(1) %23, null
  br i1 %24, label %29, label %33
25:
  %26 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %26, ptr %a.2
  ret void
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !10
  unreachable
29:
  %30 = load ptr addrspace(1), ptr %a.1
  %31 = call i1 @_bal_function_is_closure(ptr addrspace(1) %30), !dbg !13
  %32 = call i1 @llvm.expect.i1(i1 %31, i1 0)
  br i1 %32, label %55, label %60
33:
  %34 = and i64 72057594037927935, 1
  %35 = or i64 2449958197289549824, %34
  %36 = getelementptr i8, ptr addrspace(1) null, i64 %35
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %36), !dbg !16
  %38 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !17
  %39 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 0
  store ptr addrspace(1) %37, ptr %39
  %40 = load ptr addrspace(1), ptr %a.1
  %41 = call i1 @_bal_function_is_closure(ptr addrspace(1) %40), !dbg !18
  %42 = call i1 @llvm.expect.i1(i1 %41, i1 0)
  br i1 %42, label %63, label %69
43:
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i64, ptr %1
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !24
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %2
  %54 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !25
  store ptr addrspace(1) null, ptr %3
  br label %25
55:
  %56 = bitcast ptr %16 to ptr
  %57 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %56, i32 0, i32 3
  %58 = bitcast ptr %20 to ptr
  %59 = call i64 %58(ptr %57, i64 1), !dbg !14
  store i64 %59, ptr %1
  br label %62
60:
  %61 = call i64 %20(i64 1), !dbg !15
  store i64 %61, ptr %1
  br label %62
62:
  br label %43
63:
  %64 = bitcast ptr %16 to ptr
  %65 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %64, i32 0, i32 3
  %66 = load ptr, ptr %21
  %67 = call ptr addrspace(1) %66(ptr %20, ptr %38, i64 1, i1 1, ptr %65), !dbg !19
  %68 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %67), !dbg !20
  store i64 %68, ptr %1
  br label %74
69:
  %70 = addrspacecast ptr addrspace(1) null to ptr
  %71 = load ptr, ptr %21
  %72 = call ptr addrspace(1) %71(ptr %20, ptr %38, i64 1, i1 0, ptr %70), !dbg !21
  %73 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %72), !dbg !22
  store i64 %73, ptr %1
  br label %74
74:
  br label %43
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
  %8 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !26
  call void @_bal_panic(ptr addrspace(1) %8), !dbg !27
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeTest2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"f1", linkageName:"_B_f1", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 10, scope: !5)
!12 = !DILocation(line: 6, column: 9, scope: !5)
!13 = !DILocation(line: 7, column: 19, scope: !5)
!14 = !DILocation(line: 7, column: 19, scope: !5)
!15 = !DILocation(line: 7, column: 19, scope: !5)
!16 = !DILocation(line: 7, column: 19, scope: !5)
!17 = !DILocation(line: 7, column: 19, scope: !5)
!18 = !DILocation(line: 7, column: 19, scope: !5)
!19 = !DILocation(line: 7, column: 19, scope: !5)
!20 = !DILocation(line: 7, column: 19, scope: !5)
!21 = !DILocation(line: 7, column: 19, scope: !5)
!22 = !DILocation(line: 7, column: 19, scope: !5)
!23 = !DILocation(line: 7, column: 19, scope: !5)
!24 = !DILocation(line: 7, column: 19, scope: !5)
!25 = !DILocation(line: 7, column: 8, scope: !5)
!26 = !DILocation(line: 0, column: 0, scope: !7)
!27 = !DILocation(line: 11, column: 9, scope: !7)
