@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
define void @_B04rootmain() !dbg !5 {
  %b = alloca i1
  %x = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %x.1 = alloca ptr addrspace(1)
  %x.2 = alloca i64
  %x.3 = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %65, label %10
10:
  store i1 1, ptr %b
  %11 = load i1, ptr %b
  br i1 %11, label %12, label %26
12:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431131759), ptr %x
  %13 = and i64 72057594037927935, 1
  %14 = or i64 2449958197289549824, %13
  %15 = getelementptr i8, ptr addrspace(1) null, i64 %14
  store ptr addrspace(1) %15, ptr %x
  %16 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !11
  %17 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 3
  %18 = load ptr addrspace(1), ptr addrspace(1) %17, align 8
  %19 = bitcast ptr addrspace(1) %18 to ptr addrspace(1)
  %20 = load ptr addrspace(1), ptr %x
  %21 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %19, i64 0, i64 0
  store ptr addrspace(1) %20, ptr addrspace(1) %21
  %22 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 1
  store i64 1, ptr addrspace(1) %22
  %23 = bitcast ptr addrspace(1) %16 to ptr addrspace(1)
  %24 = getelementptr i8, ptr addrspace(1) %23, i64 864691128455135236
  store ptr addrspace(1) %24, ptr %1
  %25 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %25), !dbg !12
  store ptr addrspace(1) null, ptr %2
  br label %26
26:
  %27 = and i64 72057594037927935, 2
  %28 = or i64 2449958197289549824, %27
  %29 = getelementptr i8, ptr addrspace(1) null, i64 %28
  store ptr addrspace(1) %29, ptr %x.1
  %30 = load ptr addrspace(1), ptr %x.1
  %31 = addrspacecast ptr addrspace(1) %30 to ptr
  %32 = ptrtoint ptr %31 to i64
  %33 = and i64 %32, 2233785415175766016
  %34 = icmp eq i64 %33, 144115188075855872
  br i1 %34, label %35, label %62
35:
  %36 = load ptr addrspace(1), ptr %x.1
  %37 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %36), !dbg !13
  store i64 %37, ptr %x.2
  %38 = load i64, ptr %x.2
  %39 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %40 = addrspacecast ptr addrspace(1) %39 to ptr
  %41 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %40, i32 0, i32 3
  %42 = getelementptr inbounds {i64}, ptr %41, i32 0, i32 0
  store i64 %38, ptr %42
  %43 = bitcast ptr @_Bi04root1 to ptr
  %44 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %40, i32 0, i32 0
  store ptr %43, ptr %44
  %45 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %40, i32 0, i32 1
  store ptr @.anonFunction1, ptr %45
  %46 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %40, i32 0, i32 2
  store i64 1, ptr %46
  %47 = addrspacecast ptr %40 to ptr addrspace(1)
  %48 = getelementptr i8, ptr addrspace(1) %47, i64 648518346341351429
  store ptr addrspace(1) %48, ptr %3
  %49 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %49, ptr %f
  %50 = load ptr addrspace(1), ptr %f
  %51 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %50, i64 72057594037927928)
  %52 = addrspacecast ptr addrspace(1) %51 to ptr
  %53 = bitcast ptr %52 to ptr
  %54 = getelementptr inbounds {ptr, ptr}, ptr %53, i32 0, i32 0
  %55 = load ptr, ptr %54
  %56 = getelementptr inbounds {ptr, ptr}, ptr %53, i32 0, i32 1
  %57 = load ptr, ptr %56
  %58 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %55, i32 0, i32 1
  %59 = load ptr addrspace(1), ptr %f
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 4)
  %61 = icmp ne ptr addrspace(1) %60, null
  br i1 %61, label %67, label %71
62:
  %63 = load ptr addrspace(1), ptr %x.1
  store ptr addrspace(1) %63, ptr %x.3
  br label %64
64:
  ret void
65:
  %66 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %66), !dbg !10
  unreachable
67:
  %68 = load ptr addrspace(1), ptr %f
  %69 = call i1 @_bal_function_is_closure(ptr addrspace(1) %68), !dbg !15
  %70 = call i1 @llvm.expect.i1(i1 %69, i1 0)
  br i1 %70, label %88, label %93
71:
  %72 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !18
  %73 = load ptr addrspace(1), ptr %f
  %74 = call i1 @_bal_function_is_closure(ptr addrspace(1) %73), !dbg !19
  %75 = call i1 @llvm.expect.i1(i1 %74, i1 0)
  br i1 %75, label %96, label %102
76:
  %77 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !24
  %78 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 3
  %79 = load ptr addrspace(1), ptr addrspace(1) %78, align 8
  %80 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %81 = load i64, ptr %4
  %82 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %81), !dbg !25
  %83 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %80, i64 0, i64 0
  store ptr addrspace(1) %82, ptr addrspace(1) %83
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 1
  store i64 1, ptr addrspace(1) %84
  %85 = bitcast ptr addrspace(1) %77 to ptr addrspace(1)
  %86 = getelementptr i8, ptr addrspace(1) %85, i64 864691128455135236
  store ptr addrspace(1) %86, ptr %5
  %87 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %87), !dbg !26
  store ptr addrspace(1) null, ptr %6
  br label %64
88:
  %89 = bitcast ptr %53 to ptr
  %90 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %89, i32 0, i32 3
  %91 = bitcast ptr %57 to ptr
  %92 = call i64 %91(ptr %90), !dbg !16
  store i64 %92, ptr %4
  br label %95
93:
  %94 = call i64 %57(), !dbg !17
  store i64 %94, ptr %4
  br label %95
95:
  br label %76
96:
  %97 = bitcast ptr %53 to ptr
  %98 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %97, i32 0, i32 3
  %99 = load ptr, ptr %58
  %100 = call ptr addrspace(1) %99(ptr %57, ptr %72, i64 0, i1 1, ptr %98), !dbg !20
  %101 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %100), !dbg !21
  store i64 %101, ptr %4
  br label %107
102:
  %103 = addrspacecast ptr addrspace(1) null to ptr
  %104 = load ptr, ptr %58
  %105 = call ptr addrspace(1) %104(ptr %57, ptr %72, i64 0, i1 0, ptr %103), !dbg !22
  %106 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %105), !dbg !23
  store i64 %106, ptr %4
  br label %107
107:
  br label %76
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %x = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %9, label %5
5:
  %6 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %7 = load i64, ptr addrspace(1) %6
  store i64 %7, ptr %x
  %8 = load i64, ptr %x
  ret i64 %8
9:
  %10 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %10), !dbg !28
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowUnassigned2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 3, column: 16, scope: !5)
!11 = !DILocation(line: 8, column: 19, scope: !5)
!12 = !DILocation(line: 8, column: 8, scope: !5)
!13 = !DILocation(line: 16, column: 5, scope: !5)
!14 = !DILocation(line: 12, column: 36, scope: !5)
!15 = !DILocation(line: 15, column: 19, scope: !5)
!16 = !DILocation(line: 15, column: 19, scope: !5)
!17 = !DILocation(line: 15, column: 19, scope: !5)
!18 = !DILocation(line: 15, column: 19, scope: !5)
!19 = !DILocation(line: 15, column: 19, scope: !5)
!20 = !DILocation(line: 15, column: 19, scope: !5)
!21 = !DILocation(line: 15, column: 19, scope: !5)
!22 = !DILocation(line: 15, column: 19, scope: !5)
!23 = !DILocation(line: 15, column: 19, scope: !5)
!24 = !DILocation(line: 15, column: 19, scope: !5)
!25 = !DILocation(line: 15, column: 19, scope: !5)
!26 = !DILocation(line: 15, column: 8, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 12, column: 36, scope: !7)
