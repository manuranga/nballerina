@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %a = alloca double
  %1 = alloca i1
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i1
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %28, label %10
10:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  store double 1.0, ptr %a
  %11 = load ptr addrspace(1), ptr %f
  %12 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %11, i64 72057594037927928)
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = bitcast ptr %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr, ptr %17
  %19 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %16, i32 0, i32 1
  %20 = load double, ptr %a
  %21 = call ptr addrspace(1) @_bal_float_to_tagged(double %20), !dbg !11
  %22 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %21), !dbg !12
  %23 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !13
  %24 = getelementptr inbounds ptr addrspace(1), ptr %23, i64 0
  store ptr addrspace(1) %22, ptr %24
  %25 = load ptr addrspace(1), ptr %f
  %26 = call i1 @_bal_function_is_closure(ptr addrspace(1) %25), !dbg !14
  %27 = call i1 @llvm.expect.i1(i1 %26, i1 0)
  br i1 %27, label %30, label %38
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !10
  unreachable
30:
  %31 = bitcast ptr %14 to ptr
  %32 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %31, i32 0, i32 3
  %33 = load ptr, ptr %19
  %34 = call ptr addrspace(1) %33(ptr %18, ptr %23, i64 1, i1 1, ptr %32), !dbg !15
  %35 = addrspacecast ptr addrspace(1) %34 to ptr
  %36 = ptrtoint ptr %35 to i64
  %37 = trunc i64 %36 to i1
  store i1 %37, ptr %1
  br label %45
38:
  %39 = addrspacecast ptr addrspace(1) null to ptr
  %40 = load ptr, ptr %19
  %41 = call ptr addrspace(1) %40(ptr %18, ptr %23, i64 1, i1 0, ptr %39), !dbg !16
  %42 = addrspacecast ptr addrspace(1) %41 to ptr
  %43 = ptrtoint ptr %42 to i64
  %44 = trunc i64 %43 to i1
  store i1 %44, ptr %1
  br label %45
45:
  %46 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !17
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %48 = load ptr addrspace(1), ptr addrspace(1) %47, align 8
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = load i1, ptr %1
  %51 = zext i1 %50 to i64
  %52 = or i64 %51, 72057594037927936
  %53 = getelementptr i8, ptr addrspace(1) null, i64 %52
  %54 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %49, i64 0, i64 0
  store ptr addrspace(1) %53, ptr addrspace(1) %54
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  store i64 1, ptr addrspace(1) %55
  %56 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %57 = getelementptr i8, ptr addrspace(1) %56, i64 864691128455135236
  store ptr addrspace(1) %57, ptr %2
  %58 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %58), !dbg !18
  store ptr addrspace(1) null, ptr %3
  %59 = load ptr addrspace(1), ptr %f
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 72057594037927928)
  %61 = addrspacecast ptr addrspace(1) %60 to ptr
  %62 = bitcast ptr %61 to ptr
  %63 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 0
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr, ptr %65
  %67 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %64, i32 0, i32 1
  %68 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !19
  %69 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %68), !dbg !20
  %70 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !21
  %71 = getelementptr inbounds ptr addrspace(1), ptr %70, i64 0
  store ptr addrspace(1) %69, ptr %71
  %72 = load ptr addrspace(1), ptr %f
  %73 = call i1 @_bal_function_is_closure(ptr addrspace(1) %72), !dbg !22
  %74 = call i1 @llvm.expect.i1(i1 %73, i1 0)
  br i1 %74, label %75, label %83
75:
  %76 = bitcast ptr %62 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = load ptr, ptr %67
  %79 = call ptr addrspace(1) %78(ptr %66, ptr %70, i64 1, i1 1, ptr %77), !dbg !23
  %80 = addrspacecast ptr addrspace(1) %79 to ptr
  %81 = ptrtoint ptr %80 to i64
  %82 = trunc i64 %81 to i1
  store i1 %82, ptr %4
  br label %90
83:
  %84 = addrspacecast ptr addrspace(1) null to ptr
  %85 = load ptr, ptr %67
  %86 = call ptr addrspace(1) %85(ptr %66, ptr %70, i64 1, i1 0, ptr %84), !dbg !24
  %87 = addrspacecast ptr addrspace(1) %86 to ptr
  %88 = ptrtoint ptr %87 to i64
  %89 = trunc i64 %88 to i1
  store i1 %89, ptr %4
  br label %90
90:
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = load i1, ptr %4
  %96 = zext i1 %95 to i64
  %97 = or i64 %96, 72057594037927936
  %98 = getelementptr i8, ptr addrspace(1) null, i64 %97
  %99 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %98, ptr addrspace(1) %99
  %100 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %100
  %101 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %102 = getelementptr i8, ptr addrspace(1) %101, i64 864691128455135236
  store ptr addrspace(1) %102, ptr %5
  %103 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %103), !dbg !26
  store ptr addrspace(1) null, ptr %6
  ret void
}
define internal i1 @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %a = alloca ptr addrspace(1)
  %2 = alloca i1
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %13, label %6
6:
  store ptr addrspace(1) %0, ptr %a
  %7 = load ptr addrspace(1), ptr %a
  %8 = addrspacecast ptr addrspace(1) %7 to ptr
  %9 = ptrtoint ptr %8 to i64
  %10 = and i64 %9, 2233785415175766016
  %11 = icmp eq i64 %10, 216172782113783808
  store i1 %11, ptr %2
  %12 = load i1, ptr %2
  ret i1 %12
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !28
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/expectedTy-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 10, column: 15, scope: !5)
!12 = !DILocation(line: 10, column: 15, scope: !5)
!13 = !DILocation(line: 10, column: 15, scope: !5)
!14 = !DILocation(line: 10, column: 15, scope: !5)
!15 = !DILocation(line: 10, column: 15, scope: !5)
!16 = !DILocation(line: 10, column: 15, scope: !5)
!17 = !DILocation(line: 10, column: 15, scope: !5)
!18 = !DILocation(line: 10, column: 4, scope: !5)
!19 = !DILocation(line: 11, column: 15, scope: !5)
!20 = !DILocation(line: 11, column: 15, scope: !5)
!21 = !DILocation(line: 11, column: 15, scope: !5)
!22 = !DILocation(line: 11, column: 15, scope: !5)
!23 = !DILocation(line: 11, column: 15, scope: !5)
!24 = !DILocation(line: 11, column: 15, scope: !5)
!25 = !DILocation(line: 11, column: 15, scope: !5)
!26 = !DILocation(line: 11, column: 4, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 14, column: 9, scope: !7)
