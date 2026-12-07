@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_point2DIncOverride}, align 8
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %val = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %fn = alloca ptr addrspace(1)
  %result = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %38, label %8
8:
  %9 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !11
  %10 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 3
  %11 = load ptr addrspace(1), ptr addrspace(1) %10, align 8
  %12 = bitcast ptr addrspace(1) %11 to ptr addrspace(1)
  %13 = and i64 72057594037927935, 1
  %14 = or i64 2449958197289549824, %13
  %15 = getelementptr i8, ptr addrspace(1) null, i64 %14
  %16 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 0
  store ptr addrspace(1) %15, ptr addrspace(1) %16
  %17 = and i64 72057594037927935, 2
  %18 = or i64 2449958197289549824, %17
  %19 = getelementptr i8, ptr addrspace(1) null, i64 %18
  %20 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 1
  store ptr addrspace(1) %19, ptr addrspace(1) %20
  %21 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 1
  store i64 2, ptr addrspace(1) %21
  %22 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %23 = getelementptr i8, ptr addrspace(1) %22, i64 864691128455135236
  store ptr addrspace(1) %23, ptr %1
  %24 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %24, ptr %val
  %25 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !12
  store ptr addrspace(1) %25, ptr %fn
  %26 = load ptr addrspace(1), ptr %fn
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 72057594037927928)
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = bitcast ptr %28 to ptr
  %30 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 0
  %31 = load ptr, ptr %30
  %32 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 1
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr addrspace(1), ptr %fn
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 4)
  %37 = icmp ne ptr addrspace(1) %36, null
  br i1 %37, label %40, label %44
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %39), !dbg !10
  unreachable
40:
  %41 = load ptr addrspace(1), ptr %fn
  %42 = call i1 @_bal_function_is_closure(ptr addrspace(1) %41), !dbg !13
  %43 = call i1 @llvm.expect.i1(i1 %42, i1 0)
  br i1 %43, label %70, label %76
44:
  %45 = load ptr addrspace(1), ptr %val
  %46 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %45), !dbg !16
  %47 = and i64 72057594037927935, 1
  %48 = or i64 2449958197289549824, %47
  %49 = getelementptr i8, ptr addrspace(1) null, i64 %48
  %50 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %49), !dbg !17
  %51 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !18
  %52 = getelementptr inbounds ptr addrspace(1), ptr %51, i64 0
  store ptr addrspace(1) %46, ptr %52
  %53 = getelementptr inbounds ptr addrspace(1), ptr %51, i64 1
  store ptr addrspace(1) %50, ptr %53
  %54 = load ptr addrspace(1), ptr %fn
  %55 = call i1 @_bal_function_is_closure(ptr addrspace(1) %54), !dbg !19
  %56 = call i1 @llvm.expect.i1(i1 %55, i1 0)
  br i1 %56, label %80, label %85
57:
  %58 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %58, ptr %result
  %59 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !22
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 3
  %61 = load ptr addrspace(1), ptr addrspace(1) %60, align 8
  %62 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %63 = load ptr addrspace(1), ptr %result
  %64 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %63), !dbg !23
  %65 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %62, i64 0, i64 0
  store ptr addrspace(1) %64, ptr addrspace(1) %65
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 1
  store i64 1, ptr addrspace(1) %66
  %67 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %68 = getelementptr i8, ptr addrspace(1) %67, i64 864691128455135236
  store ptr addrspace(1) %68, ptr %3
  %69 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %69), !dbg !24
  store ptr addrspace(1) null, ptr %4
  ret void
70:
  %71 = bitcast ptr %29 to ptr
  %72 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %71, i32 0, i32 3
  %73 = load ptr addrspace(1), ptr %val
  %74 = bitcast ptr %33 to ptr
  %75 = call ptr addrspace(1) %74(ptr %72, ptr addrspace(1) %73, i64 1), !dbg !14
  store ptr addrspace(1) %75, ptr %2
  br label %79
76:
  %77 = load ptr addrspace(1), ptr %val
  %78 = call ptr addrspace(1) %33(ptr addrspace(1) %77, i64 1), !dbg !15
  store ptr addrspace(1) %78, ptr %2
  br label %79
79:
  br label %57
80:
  %81 = bitcast ptr %29 to ptr
  %82 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %81, i32 0, i32 3
  %83 = load ptr, ptr %34
  %84 = call ptr addrspace(1) %83(ptr %33, ptr %51, i64 2, i1 1, ptr %82), !dbg !20
  store ptr addrspace(1) %84, ptr %2
  br label %89
85:
  %86 = addrspacecast ptr addrspace(1) null to ptr
  %87 = load ptr, ptr %34
  %88 = call ptr addrspace(1) %87(ptr %33, ptr %51, i64 2, i1 0, ptr %86), !dbg !21
  store ptr addrspace(1) %88, ptr %2
  br label %89
89:
  br label %57
}
define internal ptr addrspace(1) @_B_point2DIncOverride(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %point = alloca ptr addrspace(1)
  %increment = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %21, label %12
12:
  store ptr addrspace(1) %0, ptr %point
  store i64 %1, ptr %increment
  %13 = load ptr addrspace(1), ptr %point
  %14 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %13, i64 72057594037927928)
  %15 = bitcast ptr addrspace(1) %14 to ptr addrspace(1)
  %16 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 1
  %17 = load i64, ptr addrspace(1) %16, align 8
  %18 = icmp ult i64 0, %17
  br i1 %18, label %23, label %26
19:
  %20 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !28
  unreachable
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !25
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !26
  unreachable
23:
  %24 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %13, i64 4)
  %25 = icmp ne ptr addrspace(1) %24, null
  br i1 %25, label %28, label %34
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 3845), !dbg !25
  store ptr addrspace(1) %27, ptr %8
  br label %19
28:
  %29 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 3
  %30 = load ptr addrspace(1), ptr addrspace(1) %29, align 8
  %31 = bitcast ptr addrspace(1) %30 to ptr addrspace(1)
  %32 = getelementptr inbounds [0 x i64], ptr addrspace(1) %31, i64 0, i64 0
  %33 = load i64, ptr addrspace(1) %32, align 8
  store i64 %33, ptr %3
  br label %40
34:
  %35 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 0
  %36 = load ptr, ptr addrspace(1) %35, align 8
  %37 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %36, i64 0, i32 6
  %38 = load ptr, ptr %37, align 8
  %39 = call i64 %38(ptr addrspace(1) %13, i64 0)
  store i64 %39, ptr %3
  br label %40
40:
  %41 = load i64, ptr %3
  %42 = load i64, ptr %increment
  %43 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %41, i64 %42)
  %44 = extractvalue {i64, i1} %43, 1
  br i1 %44, label %53, label %45
45:
  %46 = extractvalue {i64, i1} %43, 0
  store i64 %46, ptr %4
  %47 = load ptr addrspace(1), ptr %point
  %48 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 72057594037927928)
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 1
  %51 = load i64, ptr addrspace(1) %50, align 8
  %52 = icmp ult i64 1, %51
  br i1 %52, label %55, label %58
53:
  %54 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !25
  store ptr addrspace(1) %54, ptr %8
  br label %19
55:
  %56 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 4)
  %57 = icmp ne ptr addrspace(1) %56, null
  br i1 %57, label %60, label %66
58:
  %59 = call ptr addrspace(1) @_bal_panic_construct(i64 3845), !dbg !25
  store ptr addrspace(1) %59, ptr %8
  br label %19
60:
  %61 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 3
  %62 = load ptr addrspace(1), ptr addrspace(1) %61, align 8
  %63 = bitcast ptr addrspace(1) %62 to ptr addrspace(1)
  %64 = getelementptr inbounds [0 x i64], ptr addrspace(1) %63, i64 0, i64 1
  %65 = load i64, ptr addrspace(1) %64, align 8
  store i64 %65, ptr %5
  br label %72
66:
  %67 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 0
  %68 = load ptr, ptr addrspace(1) %67, align 8
  %69 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %68, i64 0, i32 6
  %70 = load ptr, ptr %69, align 8
  %71 = call i64 %70(ptr addrspace(1) %47, i64 1)
  store i64 %71, ptr %5
  br label %72
72:
  %73 = load i64, ptr %5
  %74 = load i64, ptr %increment
  %75 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %73, i64 %74)
  %76 = extractvalue {i64, i1} %75, 1
  br i1 %76, label %91, label %77
77:
  %78 = extractvalue {i64, i1} %75, 0
  store i64 %78, ptr %6
  %79 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 2), !dbg !27
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = load i64, ptr %4
  %84 = getelementptr inbounds [0 x i64], ptr addrspace(1) %82, i64 0, i64 0
  store i64 %83, ptr addrspace(1) %84
  %85 = load i64, ptr %6
  %86 = getelementptr inbounds [0 x i64], ptr addrspace(1) %82, i64 0, i64 1
  store i64 %85, ptr addrspace(1) %86
  %87 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 1
  store i64 2, ptr addrspace(1) %87
  %88 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %89 = getelementptr i8, ptr addrspace(1) %88, i64 864691128455135236
  store ptr addrspace(1) %89, ptr %7
  %90 = load ptr addrspace(1), ptr %7
  ret ptr addrspace(1) %90
91:
  %92 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !25
  store ptr addrspace(1) %92, ptr %8
  br label %19
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/arr5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"point2DIncOverride", linkageName:"_B_point2DIncOverride", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 8, column: 18, scope: !5)
!12 = !DILocation(line: 9, column: 19, scope: !5)
!13 = !DILocation(line: 10, column: 19, scope: !5)
!14 = !DILocation(line: 10, column: 19, scope: !5)
!15 = !DILocation(line: 10, column: 19, scope: !5)
!16 = !DILocation(line: 10, column: 19, scope: !5)
!17 = !DILocation(line: 10, column: 19, scope: !5)
!18 = !DILocation(line: 10, column: 19, scope: !5)
!19 = !DILocation(line: 10, column: 19, scope: !5)
!20 = !DILocation(line: 10, column: 19, scope: !5)
!21 = !DILocation(line: 10, column: 19, scope: !5)
!22 = !DILocation(line: 11, column: 15, scope: !5)
!23 = !DILocation(line: 11, column: 15, scope: !5)
!24 = !DILocation(line: 11, column: 4, scope: !5)
!25 = !DILocation(line: 0, column: 0, scope: !7)
!26 = !DILocation(line: 14, column: 9, scope: !7)
!27 = !DILocation(line: 15, column: 11, scope: !7)
!28 = !DILocation(line: 16, column: 0, scope: !7)
