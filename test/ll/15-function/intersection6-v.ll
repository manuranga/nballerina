@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %fx = alloca ptr addrspace(1)
  %r1 = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %29, label %10
10:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %fx
  %11 = load ptr addrspace(1), ptr %fx
  %12 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %11, i64 72057594037927928)
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = bitcast ptr %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr, ptr %17
  %19 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %16, i32 0, i32 1
  %20 = and i64 72057594037927935, 1
  %21 = or i64 2449958197289549824, %20
  %22 = getelementptr i8, ptr addrspace(1) null, i64 %21
  %23 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %22), !dbg !11
  %24 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !12
  %25 = getelementptr inbounds ptr addrspace(1), ptr %24, i64 0
  store ptr addrspace(1) %23, ptr %25
  %26 = load ptr addrspace(1), ptr %fx
  %27 = call i1 @_bal_function_is_closure(ptr addrspace(1) %26), !dbg !13
  %28 = call i1 @llvm.expect.i1(i1 %27, i1 0)
  br i1 %28, label %31, label %37
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !10
  unreachable
31:
  %32 = bitcast ptr %14 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %32, i32 0, i32 3
  %34 = load ptr, ptr %19
  %35 = call ptr addrspace(1) %34(ptr %18, ptr %24, i64 1, i1 1, ptr %33), !dbg !14
  %36 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %35), !dbg !15
  store i64 %36, ptr %1
  br label %42
37:
  %38 = addrspacecast ptr addrspace(1) null to ptr
  %39 = load ptr, ptr %19
  %40 = call ptr addrspace(1) %39(ptr %18, ptr %24, i64 1, i1 0, ptr %38), !dbg !16
  %41 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %40), !dbg !17
  store i64 %41, ptr %1
  br label %42
42:
  %43 = load i64, ptr %1
  store i64 %43, ptr %r1
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !18
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i64, ptr %r1
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !19
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %2
  %54 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !20
  store ptr addrspace(1) null, ptr %3
  %55 = load ptr addrspace(1), ptr %fx
  %56 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %55, i64 72057594037927928)
  %57 = addrspacecast ptr addrspace(1) %56 to ptr
  %58 = bitcast ptr %57 to ptr
  %59 = getelementptr inbounds {ptr, ptr}, ptr %58, i32 0, i32 0
  %60 = load ptr, ptr %59
  %61 = getelementptr inbounds {ptr, ptr}, ptr %58, i32 0, i32 1
  %62 = load ptr, ptr %61
  %63 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %60, i32 0, i32 1
  %64 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !21
  %65 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !22
  %66 = getelementptr inbounds ptr addrspace(1), ptr %65, i64 0
  store ptr addrspace(1) %64, ptr %66
  %67 = load ptr addrspace(1), ptr %fx
  %68 = call i1 @_bal_function_is_closure(ptr addrspace(1) %67), !dbg !23
  %69 = call i1 @llvm.expect.i1(i1 %68, i1 0)
  br i1 %69, label %70, label %76
70:
  %71 = bitcast ptr %58 to ptr
  %72 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %71, i32 0, i32 3
  %73 = load ptr, ptr %63
  %74 = call ptr addrspace(1) %73(ptr %62, ptr %65, i64 1, i1 1, ptr %72), !dbg !24
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !25
  store i64 %75, ptr %4
  br label %81
76:
  %77 = addrspacecast ptr addrspace(1) null to ptr
  %78 = load ptr, ptr %63
  %79 = call ptr addrspace(1) %78(ptr %62, ptr %65, i64 1, i1 0, ptr %77), !dbg !26
  %80 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %79), !dbg !27
  store i64 %80, ptr %4
  br label %81
81:
  %82 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !28
  %83 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %82, i64 0, i32 3
  %84 = load ptr addrspace(1), ptr addrspace(1) %83, align 8
  %85 = bitcast ptr addrspace(1) %84 to ptr addrspace(1)
  %86 = load i64, ptr %4
  %87 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %86), !dbg !29
  %88 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %85, i64 0, i64 0
  store ptr addrspace(1) %87, ptr addrspace(1) %88
  %89 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %82, i64 0, i32 1
  store i64 1, ptr addrspace(1) %89
  %90 = bitcast ptr addrspace(1) %82 to ptr addrspace(1)
  %91 = getelementptr i8, ptr addrspace(1) %90, i64 864691128455135236
  store ptr addrspace(1) %91, ptr %5
  %92 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %92), !dbg !30
  store ptr addrspace(1) null, ptr %6
  ret void
}
define internal i64 @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %a = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %23, label %7
7:
  store ptr addrspace(1) %0, ptr %a
  %8 = load ptr addrspace(1), ptr %a
  %9 = addrspacecast ptr addrspace(1) %8 to ptr
  %10 = ptrtoint ptr %9 to i64
  %11 = and i64 %10, 2233785415175766016
  %12 = icmp eq i64 %11, 360287970189639680
  br i1 %12, label %13, label %15
13:
  %14 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %14, ptr %a.1
  ret i64 0
15:
  %16 = load ptr addrspace(1), ptr %a
  %17 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %16), !dbg !33
  store i64 %17, ptr %a.2
  %18 = load i64, ptr %a.2
  %19 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %18, i64 1)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %28, label %25
21:
  %22 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !34
  unreachable
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !32
  unreachable
25:
  %26 = extractvalue {i64, i1} %19, 0
  store i64 %26, ptr %2
  %27 = load i64, ptr %2
  ret i64 %27
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 4609), !dbg !31
  store ptr addrspace(1) %29, ptr %3
  br label %21
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection6-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 9, column: 13, scope: !5)
!12 = !DILocation(line: 9, column: 13, scope: !5)
!13 = !DILocation(line: 9, column: 13, scope: !5)
!14 = !DILocation(line: 9, column: 13, scope: !5)
!15 = !DILocation(line: 9, column: 13, scope: !5)
!16 = !DILocation(line: 9, column: 13, scope: !5)
!17 = !DILocation(line: 9, column: 13, scope: !5)
!18 = !DILocation(line: 10, column: 15, scope: !5)
!19 = !DILocation(line: 10, column: 15, scope: !5)
!20 = !DILocation(line: 10, column: 4, scope: !5)
!21 = !DILocation(line: 11, column: 15, scope: !5)
!22 = !DILocation(line: 11, column: 15, scope: !5)
!23 = !DILocation(line: 11, column: 15, scope: !5)
!24 = !DILocation(line: 11, column: 15, scope: !5)
!25 = !DILocation(line: 11, column: 15, scope: !5)
!26 = !DILocation(line: 11, column: 15, scope: !5)
!27 = !DILocation(line: 11, column: 15, scope: !5)
!28 = !DILocation(line: 11, column: 15, scope: !5)
!29 = !DILocation(line: 11, column: 15, scope: !5)
!30 = !DILocation(line: 11, column: 4, scope: !5)
!31 = !DILocation(line: 0, column: 0, scope: !7)
!32 = !DILocation(line: 14, column: 9, scope: !7)
!33 = !DILocation(line: 15, column: 9, scope: !7)
!34 = !DILocation(line: 19, column: 0, scope: !7)
