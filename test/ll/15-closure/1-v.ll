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
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %b = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %47, label %11
11:
  store i64 5, ptr addrspace(1) %a
  %12 = load i64, ptr addrspace(1) %a
  %13 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %14, i32 0, i32 3
  %16 = getelementptr inbounds {i64}, ptr %15, i32 0, i32 0
  store i64 %12, ptr %16
  %17 = bitcast ptr @_Bi04root0 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %14, i32 0, i32 0
  store ptr %17, ptr %18
  %19 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %14, i32 0, i32 1
  store ptr @.anonFunction1, ptr %19
  %20 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %14, i32 0, i32 2
  store i64 1, ptr %20
  %21 = addrspacecast ptr %14 to ptr addrspace(1)
  %22 = getelementptr i8, ptr addrspace(1) %21, i64 648518346341351429
  store ptr addrspace(1) %22, ptr %2
  %23 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %23, ptr %f
  %24 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !13
  %25 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %24, i64 0, i32 3
  %26 = load ptr addrspace(1), ptr addrspace(1) %25, align 8
  %27 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %28 = load i64, ptr addrspace(1) %a
  %29 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %28), !dbg !14
  %30 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %27, i64 0, i64 0
  store ptr addrspace(1) %29, ptr addrspace(1) %30
  %31 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %24, i64 0, i32 1
  store i64 1, ptr addrspace(1) %31
  %32 = bitcast ptr addrspace(1) %24 to ptr addrspace(1)
  %33 = getelementptr i8, ptr addrspace(1) %32, i64 864691128455135236
  store ptr addrspace(1) %33, ptr %3
  %34 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %34), !dbg !15
  store ptr addrspace(1) null, ptr %4
  %35 = load ptr addrspace(1), ptr %f
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 72057594037927928)
  %37 = addrspacecast ptr addrspace(1) %36 to ptr
  %38 = bitcast ptr %37 to ptr
  %39 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 0
  %40 = load ptr, ptr %39
  %41 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 1
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr addrspace(1), ptr %f
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %53
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %48), !dbg !11
  unreachable
49:
  %50 = load ptr addrspace(1), ptr %f
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !16
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %76, label %81
53:
  %54 = and i64 72057594037927935, 5
  %55 = or i64 2449958197289549824, %54
  %56 = getelementptr i8, ptr addrspace(1) null, i64 %55
  %57 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %56), !dbg !19
  %58 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %59 = getelementptr inbounds ptr addrspace(1), ptr %58, i64 0
  store ptr addrspace(1) %57, ptr %59
  %60 = load ptr addrspace(1), ptr %f
  %61 = call i1 @_bal_function_is_closure(ptr addrspace(1) %60), !dbg !21
  %62 = call i1 @llvm.expect.i1(i1 %61, i1 0)
  br i1 %62, label %84, label %90
63:
  %64 = load i64, ptr %5
  store i64 %64, ptr %b
  %65 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !26
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 3
  %67 = load ptr addrspace(1), ptr addrspace(1) %66, align 8
  %68 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %69 = load i64, ptr %b
  %70 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %69), !dbg !27
  %71 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %68, i64 0, i64 0
  store ptr addrspace(1) %70, ptr addrspace(1) %71
  %72 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 1
  store i64 1, ptr addrspace(1) %72
  %73 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %74 = getelementptr i8, ptr addrspace(1) %73, i64 864691128455135236
  store ptr addrspace(1) %74, ptr %6
  %75 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %75), !dbg !28
  store ptr addrspace(1) null, ptr %7
  ret void
76:
  %77 = bitcast ptr %38 to ptr
  %78 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %77, i32 0, i32 3
  %79 = bitcast ptr %42 to ptr
  %80 = call i64 %79(ptr %78, i64 5), !dbg !17
  store i64 %80, ptr %5
  br label %83
81:
  %82 = call i64 %42(i64 5), !dbg !18
  store i64 %82, ptr %5
  br label %83
83:
  br label %63
84:
  %85 = bitcast ptr %38 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %43
  %88 = call ptr addrspace(1) %87(ptr %42, ptr %58, i64 1, i1 1, ptr %86), !dbg !22
  %89 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %88), !dbg !23
  store i64 %89, ptr %5
  br label %95
90:
  %91 = addrspacecast ptr addrspace(1) null to ptr
  %92 = load ptr, ptr %43
  %93 = call ptr addrspace(1) %92(ptr %42, ptr %58, i64 1, i1 0, ptr %91), !dbg !24
  %94 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %93), !dbg !25
  store i64 %94, ptr %5
  br label %95
95:
  br label %63
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %a = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %17, label %8
8:
  store i64 %1, ptr %x
  %9 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load i64, ptr addrspace(1) %9
  store i64 %10, ptr %a
  %11 = load i64, ptr %x
  %12 = load i64, ptr %a
  %13 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %11, i64 %12)
  %14 = extractvalue {i64, i1} %13, 1
  br i1 %14, label %22, label %19
15:
  %16 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !31
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !29
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !30
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  ret i64 %21
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !29
  store ptr addrspace(1) %23, ptr %4
  br label %15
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
