@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 10, i16 10, [12 x i8] c"unexpected\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %f.1 = alloca i64
  %f.2 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %42, label %9
9:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %10 = load ptr addrspace(1), ptr %f
  %11 = addrspacecast ptr addrspace(1) %10 to ptr
  %12 = ptrtoint ptr %11 to i64
  %13 = and i64 %12, 2233785415175766016
  %14 = icmp eq i64 %13, 144115188075855872
  br i1 %14, label %15, label %27
15:
  %16 = load ptr addrspace(1), ptr %f
  %17 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %16), !dbg !25
  store i64 %17, ptr %f.1
  %18 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !26
  %19 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %18, i64 0, i32 3
  %20 = load ptr addrspace(1), ptr addrspace(1) %19, align 8
  %21 = bitcast ptr addrspace(1) %20 to ptr addrspace(1)
  %22 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %21, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %22
  %23 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %18, i64 0, i32 1
  store i64 1, ptr addrspace(1) %23
  %24 = bitcast ptr addrspace(1) %18 to ptr addrspace(1)
  %25 = getelementptr i8, ptr addrspace(1) %24, i64 864691128455135236
  store ptr addrspace(1) %25, ptr %1
  %26 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %26), !dbg !27
  store ptr addrspace(1) null, ptr %2
  br label %41
27:
  %28 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %28, ptr %f.2
  %29 = load ptr addrspace(1), ptr %f.2
  %30 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %31 = addrspacecast ptr addrspace(1) %30 to ptr
  %32 = bitcast ptr %31 to ptr
  %33 = getelementptr inbounds {ptr, ptr}, ptr %32, i32 0, i32 0
  %34 = load ptr, ptr %33
  %35 = getelementptr inbounds {ptr, ptr}, ptr %32, i32 0, i32 1
  %36 = load ptr, ptr %35
  %37 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %34, i32 0, i32 1
  %38 = load ptr addrspace(1), ptr %f.2
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %38, i64 4)
  %40 = icmp ne ptr addrspace(1) %39, null
  br i1 %40, label %44, label %48
41:
  ret void
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !10
  unreachable
44:
  %45 = load ptr addrspace(1), ptr %f.2
  %46 = call i1 @_bal_function_is_closure(ptr addrspace(1) %45), !dbg !11
  %47 = call i1 @llvm.expect.i1(i1 %46, i1 0)
  br i1 %47, label %75, label %80
48:
  %49 = and i64 72057594037927935, 1
  %50 = or i64 2449958197289549824, %49
  %51 = getelementptr i8, ptr addrspace(1) null, i64 %50
  %52 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %51), !dbg !14
  %53 = and i64 72057594037927935, 2
  %54 = or i64 2449958197289549824, %53
  %55 = getelementptr i8, ptr addrspace(1) null, i64 %54
  %56 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %55), !dbg !15
  %57 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !16
  %58 = getelementptr inbounds ptr addrspace(1), ptr %57, i64 0
  store ptr addrspace(1) %52, ptr %58
  %59 = getelementptr inbounds ptr addrspace(1), ptr %57, i64 1
  store ptr addrspace(1) %56, ptr %59
  %60 = load ptr addrspace(1), ptr %f.2
  %61 = call i1 @_bal_function_is_closure(ptr addrspace(1) %60), !dbg !17
  %62 = call i1 @llvm.expect.i1(i1 %61, i1 0)
  br i1 %62, label %83, label %89
63:
  %64 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %65 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 3
  %66 = load ptr addrspace(1), ptr addrspace(1) %65, align 8
  %67 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %68 = load i64, ptr %3
  %69 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %68), !dbg !23
  %70 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %67, i64 0, i64 0
  store ptr addrspace(1) %69, ptr addrspace(1) %70
  %71 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 1
  store i64 1, ptr addrspace(1) %71
  %72 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %73 = getelementptr i8, ptr addrspace(1) %72, i64 864691128455135236
  store ptr addrspace(1) %73, ptr %4
  %74 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %74), !dbg !24
  store ptr addrspace(1) null, ptr %5
  br label %41
75:
  %76 = bitcast ptr %32 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = bitcast ptr %36 to ptr
  %79 = call i64 %78(ptr %77, i64 1, i64 2), !dbg !12
  store i64 %79, ptr %3
  br label %82
80:
  %81 = call i64 %36(i64 1, i64 2), !dbg !13
  store i64 %81, ptr %3
  br label %82
82:
  br label %63
83:
  %84 = bitcast ptr %32 to ptr
  %85 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %84, i32 0, i32 3
  %86 = load ptr, ptr %37
  %87 = call ptr addrspace(1) %86(ptr %36, ptr %57, i64 2, i1 1, ptr %85), !dbg !18
  %88 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %87), !dbg !19
  store i64 %88, ptr %3
  br label %94
89:
  %90 = addrspacecast ptr addrspace(1) null to ptr
  %91 = load ptr, ptr %37
  %92 = call ptr addrspace(1) %91(ptr %36, ptr %57, i64 2, i1 0, ptr %90), !dbg !20
  %93 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %92), !dbg !21
  store i64 %93, ptr %3
  br label %94
94:
  br label %63
}
define internal i64 @_B_foo(i64 %0, i64 %1) !dbg !7 {
  %lhs = alloca i64
  %rhs = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %lhs
  store i64 %1, ptr %rhs
  %9 = load i64, ptr %lhs
  %10 = load i64, ptr %rhs
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !30
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !29
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !28
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/union1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 10, column: 19, scope: !5)
!12 = !DILocation(line: 10, column: 19, scope: !5)
!13 = !DILocation(line: 10, column: 19, scope: !5)
!14 = !DILocation(line: 10, column: 19, scope: !5)
!15 = !DILocation(line: 10, column: 19, scope: !5)
!16 = !DILocation(line: 10, column: 19, scope: !5)
!17 = !DILocation(line: 10, column: 19, scope: !5)
!18 = !DILocation(line: 10, column: 19, scope: !5)
!19 = !DILocation(line: 10, column: 19, scope: !5)
!20 = !DILocation(line: 10, column: 19, scope: !5)
!21 = !DILocation(line: 10, column: 19, scope: !5)
!22 = !DILocation(line: 10, column: 19, scope: !5)
!23 = !DILocation(line: 10, column: 19, scope: !5)
!24 = !DILocation(line: 10, column: 8, scope: !5)
!25 = !DILocation(line: 11, column: 4, scope: !5)
!26 = !DILocation(line: 7, column: 19, scope: !5)
!27 = !DILocation(line: 7, column: 8, scope: !5)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 14, column: 9, scope: !7)
!30 = !DILocation(line: 16, column: 0, scope: !7)
