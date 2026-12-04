@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %b = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %49, label %12
12:
  store i64 5, ptr addrspace(1) %a
  %13 = load i64, ptr addrspace(1) %a
  %14 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %15 = addrspacecast ptr addrspace(1) %14 to ptr
  %16 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %15, i32 0, i32 3
  %17 = getelementptr inbounds {i64}, ptr %16, i32 0, i32 0
  store i64 %13, ptr %17
  %18 = bitcast ptr @_Bi04root0 to ptr
  %19 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %15, i32 0, i32 0
  store ptr %18, ptr %19
  %20 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %15, i32 0, i32 1
  store ptr @.anonFunction1, ptr %20
  %21 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %15, i32 0, i32 2
  store i64 1, ptr %21
  %22 = addrspacecast ptr %15 to ptr addrspace(1)
  %23 = getelementptr i8, ptr addrspace(1) %22, i64 648518346341351429
  store ptr addrspace(1) %23, ptr %2
  %24 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %24, ptr %f
  %25 = load i64, ptr addrspace(1) %a
  store i64 %25, ptr %3
  %26 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !13
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %28 = load ptr addrspace(1), ptr addrspace(1) %27, align 8
  %29 = bitcast ptr addrspace(1) %28 to ptr addrspace(1)
  %30 = load i64, ptr %3
  %31 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %30), !dbg !14
  %32 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %29, i64 0, i64 0
  store ptr addrspace(1) %31, ptr addrspace(1) %32
  %33 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  store i64 1, ptr addrspace(1) %33
  %34 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %35 = getelementptr i8, ptr addrspace(1) %34, i64 864691128455135236
  store ptr addrspace(1) %35, ptr %4
  %36 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %36), !dbg !15
  store ptr addrspace(1) null, ptr %5
  %37 = load ptr addrspace(1), ptr %f
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = bitcast ptr %39 to ptr
  %41 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 0
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr, ptr %43
  %45 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %42, i32 0, i32 1
  %46 = load ptr addrspace(1), ptr %f
  %47 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %46, i64 4)
  %48 = icmp ne ptr addrspace(1) %47, null
  br i1 %48, label %51, label %55
49:
  %50 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %50), !dbg !11
  unreachable
51:
  %52 = load ptr addrspace(1), ptr %f
  %53 = call i1 @_bal_function_is_closure(ptr addrspace(1) %52), !dbg !16
  %54 = call i1 @llvm.expect.i1(i1 %53, i1 0)
  br i1 %54, label %78, label %83
55:
  %56 = and i64 72057594037927935, 5
  %57 = or i64 2449958197289549824, %56
  %58 = getelementptr i8, ptr addrspace(1) null, i64 %57
  %59 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %58), !dbg !19
  %60 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %61 = getelementptr inbounds ptr addrspace(1), ptr %60, i64 0
  store ptr addrspace(1) %59, ptr %61
  %62 = load ptr addrspace(1), ptr %f
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !21
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %86, label %92
65:
  %66 = load i64, ptr %6
  store i64 %66, ptr %b
  %67 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !26
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 3
  %69 = load ptr addrspace(1), ptr addrspace(1) %68, align 8
  %70 = bitcast ptr addrspace(1) %69 to ptr addrspace(1)
  %71 = load i64, ptr %b
  %72 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %71), !dbg !27
  %73 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %70, i64 0, i64 0
  store ptr addrspace(1) %72, ptr addrspace(1) %73
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 1
  store i64 1, ptr addrspace(1) %74
  %75 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %76 = getelementptr i8, ptr addrspace(1) %75, i64 864691128455135236
  store ptr addrspace(1) %76, ptr %7
  %77 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %77), !dbg !28
  store ptr addrspace(1) null, ptr %8
  ret void
78:
  %79 = bitcast ptr %40 to ptr
  %80 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %79, i32 0, i32 3
  %81 = bitcast ptr %44 to ptr
  %82 = call i64 %81(ptr %80, i64 5), !dbg !17
  store i64 %82, ptr %6
  br label %85
83:
  %84 = call i64 %44(i64 5), !dbg !18
  store i64 %84, ptr %6
  br label %85
85:
  br label %65
86:
  %87 = bitcast ptr %40 to ptr
  %88 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %87, i32 0, i32 3
  %89 = load ptr, ptr %45
  %90 = call ptr addrspace(1) %89(ptr %44, ptr %60, i64 1, i1 1, ptr %88), !dbg !22
  %91 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %90), !dbg !23
  store i64 %91, ptr %6
  br label %97
92:
  %93 = addrspacecast ptr addrspace(1) null to ptr
  %94 = load ptr, ptr %45
  %95 = call ptr addrspace(1) %94(ptr %44, ptr %60, i64 1, i1 0, ptr %93), !dbg !24
  %96 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %95), !dbg !25
  store i64 %96, ptr %6
  br label %97
97:
  br label %65
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %a = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %19, label %9
9:
  store i64 %1, ptr %x
  %10 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %11 = load i64, ptr addrspace(1) %10
  store i64 %11, ptr %a
  %12 = load i64, ptr %a
  store i64 %12, ptr %3
  %13 = load i64, ptr %x
  %14 = load i64, ptr %3
  %15 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 %14)
  %16 = extractvalue {i64, i1} %15, 1
  br i1 %16, label %24, label %21
17:
  %18 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !31
  unreachable
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !29
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !30
  unreachable
21:
  %22 = extractvalue {i64, i1} %15, 0
  store i64 %22, ptr %4
  %23 = load i64, ptr %4
  ret i64 %23
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !29
  store ptr addrspace(1) %25, ptr %5
  br label %17
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 3, column: 16, scope: !5)
!10 = !DILocation(line: 0, column: 0, scope: !5)
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 5, column: 34, scope: !5)
!13 = !DILocation(line: 8, column: 15, scope: !5)
!14 = !DILocation(line: 8, column: 15, scope: !5)
!15 = !DILocation(line: 8, column: 4, scope: !5)
!16 = !DILocation(line: 9, column: 12, scope: !5)
!17 = !DILocation(line: 9, column: 12, scope: !5)
!18 = !DILocation(line: 9, column: 12, scope: !5)
!19 = !DILocation(line: 9, column: 12, scope: !5)
!20 = !DILocation(line: 9, column: 12, scope: !5)
!21 = !DILocation(line: 9, column: 12, scope: !5)
!22 = !DILocation(line: 9, column: 12, scope: !5)
!23 = !DILocation(line: 9, column: 12, scope: !5)
!24 = !DILocation(line: 9, column: 12, scope: !5)
!25 = !DILocation(line: 9, column: 12, scope: !5)
!26 = !DILocation(line: 10, column: 15, scope: !5)
!27 = !DILocation(line: 10, column: 15, scope: !5)
!28 = !DILocation(line: 10, column: 4, scope: !5)
!29 = !DILocation(line: 0, column: 0, scope: !7)
!30 = !DILocation(line: 5, column: 34, scope: !7)
!31 = !DILocation(line: 7, column: 4, scope: !7)
