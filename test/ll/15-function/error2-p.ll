@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_bar}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [20 x i8]} {i16 14, i16 14, [20 x i8] c"negative value\00\00\00\00\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_error_construct(ptr addrspace(1), i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %res = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %21, label %7
7:
  %8 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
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
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !12
  unreachable
23:
  %24 = load ptr addrspace(1), ptr %f
  %25 = call i1 @_bal_function_is_closure(ptr addrspace(1) %24), !dbg !14
  %26 = call i1 @llvm.expect.i1(i1 %25, i1 0)
  br i1 %26, label %55, label %60
27:
  %28 = and i64 72057594037927935, 1
  %29 = or i64 2449958197289549824, %28
  %30 = getelementptr i8, ptr addrspace(1) null, i64 %29
  %31 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %30), !dbg !17
  %32 = and i64 72057594037927935, -1
  %33 = or i64 2449958197289549824, %32
  %34 = getelementptr i8, ptr addrspace(1) null, i64 %33
  %35 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %34), !dbg !18
  %36 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !19
  %37 = getelementptr inbounds ptr addrspace(1), ptr %36, i64 0
  store ptr addrspace(1) %31, ptr %37
  %38 = getelementptr inbounds ptr addrspace(1), ptr %36, i64 1
  store ptr addrspace(1) %35, ptr %38
  %39 = load ptr addrspace(1), ptr %f
  %40 = call i1 @_bal_function_is_closure(ptr addrspace(1) %39), !dbg !20
  %41 = call i1 @llvm.expect.i1(i1 %40, i1 0)
  br i1 %41, label %63, label %69
42:
  %43 = load i64, ptr %1
  store i64 %43, ptr %res
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i64, ptr %res
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !26
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %2
  %54 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !27
  store ptr addrspace(1) null, ptr %3
  ret void
55:
  %56 = bitcast ptr %12 to ptr
  %57 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %56, i32 0, i32 3
  %58 = bitcast ptr %16 to ptr
  %59 = call i64 %58(ptr %57, i64 1, i64 -1), !dbg !15
  store i64 %59, ptr %1
  br label %62
60:
  %61 = call i64 %16(i64 1, i64 -1), !dbg !16
  store i64 %61, ptr %1
  br label %62
62:
  br label %42
63:
  %64 = bitcast ptr %12 to ptr
  %65 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %64, i32 0, i32 3
  %66 = load ptr, ptr %17
  %67 = call ptr addrspace(1) %66(ptr %16, ptr %36, i64 2, i1 1, ptr %65), !dbg !21
  %68 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %67), !dbg !22
  store i64 %68, ptr %1
  br label %74
69:
  %70 = addrspacecast ptr addrspace(1) null to ptr
  %71 = load ptr, ptr %17
  %72 = call ptr addrspace(1) %71(ptr %16, ptr %36, i64 2, i1 0, ptr %70), !dbg !23
  %73 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %72), !dbg !24
  store i64 %73, ptr %1
  br label %74
74:
  br label %42
}
define internal i64 @_B_bar(ptr addrspace(1) %0) !dbg !7 {
  %vals = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %28, label %12
12:
  store ptr addrspace(1) %0, ptr %vals
  %13 = load ptr addrspace(1), ptr %vals
  %14 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %13, i64 72057594037927928)
  %15 = bitcast ptr addrspace(1) %14 to ptr addrspace(1)
  %16 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 1
  %17 = load i64, ptr addrspace(1) %16, align 8
  %18 = icmp ult i64 0, %17
  br i1 %18, label %30, label %33
19:
  %20 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %20, ptr %6
  %21 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %21, ptr %8
  br label %26
22:
  %23 = load ptr addrspace(1), ptr %5
  %24 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %23), !dbg !32
  store i64 %24, ptr %7
  %25 = load i64, ptr %7
  ret i64 %25
26:
  %27 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %27), !dbg !33
  unreachable
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !29
  unreachable
30:
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %13, i64 4)
  %32 = icmp ne ptr addrspace(1) %31, null
  br i1 %32, label %35, label %41
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 2821), !dbg !28
  store ptr addrspace(1) %34, ptr %8
  br label %26
35:
  %36 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 3
  %37 = load ptr addrspace(1), ptr addrspace(1) %36, align 8
  %38 = bitcast ptr addrspace(1) %37 to ptr addrspace(1)
  %39 = getelementptr inbounds [0 x i64], ptr addrspace(1) %38, i64 0, i64 0
  %40 = load i64, ptr addrspace(1) %39, align 8
  store i64 %40, ptr %2
  br label %47
41:
  %42 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 0
  %43 = load ptr, ptr addrspace(1) %42, align 8
  %44 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %43, i64 0, i32 6
  %45 = load ptr, ptr %44, align 8
  %46 = call i64 %45(ptr addrspace(1) %13, i64 0)
  store i64 %46, ptr %2
  br label %47
47:
  %48 = load ptr addrspace(1), ptr %vals
  %49 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %48, i64 72057594037927928)
  %50 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %51 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 1
  %52 = load i64, ptr addrspace(1) %51, align 8
  %53 = icmp ult i64 1, %52
  br i1 %53, label %54, label %57
54:
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %48, i64 4)
  %56 = icmp ne ptr addrspace(1) %55, null
  br i1 %56, label %59, label %65
57:
  %58 = call ptr addrspace(1) @_bal_panic_construct(i64 2821), !dbg !28
  store ptr addrspace(1) %58, ptr %8
  br label %26
59:
  %60 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 3
  %61 = load ptr addrspace(1), ptr addrspace(1) %60, align 8
  %62 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %63 = getelementptr inbounds [0 x i64], ptr addrspace(1) %62, i64 0, i64 1
  %64 = load i64, ptr addrspace(1) %63, align 8
  store i64 %64, ptr %3
  br label %71
65:
  %66 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 0
  %67 = load ptr, ptr addrspace(1) %66, align 8
  %68 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %67, i64 0, i32 6
  %69 = load ptr, ptr %68, align 8
  %70 = call i64 %69(ptr addrspace(1) %48, i64 1)
  store i64 %70, ptr %3
  br label %71
71:
  %72 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 2), !dbg !30
  %73 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %72, i64 0, i32 3
  %74 = load ptr addrspace(1), ptr addrspace(1) %73, align 8
  %75 = bitcast ptr addrspace(1) %74 to ptr addrspace(1)
  %76 = load i64, ptr %2
  %77 = getelementptr inbounds [0 x i64], ptr addrspace(1) %75, i64 0, i64 0
  store i64 %76, ptr addrspace(1) %77
  %78 = load i64, ptr %3
  %79 = getelementptr inbounds [0 x i64], ptr addrspace(1) %75, i64 0, i64 1
  store i64 %78, ptr addrspace(1) %79
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %72, i64 0, i32 1
  store i64 2, ptr addrspace(1) %80
  %81 = bitcast ptr addrspace(1) %72 to ptr addrspace(1)
  %82 = getelementptr i8, ptr addrspace(1) %81, i64 864691128455135236
  store ptr addrspace(1) %82, ptr %4
  %83 = load ptr addrspace(1), ptr %4
  %84 = call ptr addrspace(1) @_B_foo(ptr addrspace(1) %83), !dbg !31
  store ptr addrspace(1) %84, ptr %5
  %85 = load ptr addrspace(1), ptr %5
  %86 = addrspacecast ptr addrspace(1) %85 to ptr
  %87 = ptrtoint ptr %86 to i64
  %88 = and i64 %87, 2233785415175766016
  %89 = icmp eq i64 %88, 432345564227567616
  br i1 %89, label %19, label %22
}
define internal ptr addrspace(1) @_B_foo(ptr addrspace(1) %0) !dbg !9 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %val = alloca i64
  %4 = alloca i64
  %5 = alloca i1
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %47, label %13
13:
  store ptr addrspace(1) %0, ptr %vals
  store i64 0, ptr %sum
  %14 = load ptr addrspace(1), ptr %vals
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %14), !dbg !36
  %16 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %15), !dbg !37
  store i64 %16, ptr %2
  store i64 0, ptr %i
  br label %17
17:
  %18 = load i64, ptr %i
  %19 = load i64, ptr %2
  %20 = icmp slt i64 %18, %19
  store i1 %20, ptr %3
  %21 = load i1, ptr %3
  br i1 %21, label %25, label %22
22:
  %23 = load i64, ptr %sum
  %24 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %23), !dbg !38
  ret ptr addrspace(1) %24
25:
  %26 = load ptr addrspace(1), ptr %vals
  %27 = load i64, ptr %i
  %28 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 72057594037927928)
  %29 = bitcast ptr addrspace(1) %28 to ptr addrspace(1)
  %30 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 1
  %31 = load i64, ptr addrspace(1) %30, align 8
  %32 = icmp ult i64 %27, %31
  br i1 %32, label %49, label %52
33:
  %34 = call ptr addrspace(1) @_bal_error_construct(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), i64 19), !dbg !34
  store ptr addrspace(1) %34, ptr %6
  %35 = load ptr addrspace(1), ptr %6
  ret ptr addrspace(1) %35
36:
  %37 = load i64, ptr %sum
  %38 = load i64, ptr %val
  %39 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %37, i64 %38)
  %40 = extractvalue {i64, i1} %39, 1
  br i1 %40, label %74, label %71
41:
  %42 = load i64, ptr %i
  %43 = add nsw i64 %42, 1
  store i64 %43, ptr %8
  %44 = load i64, ptr %8
  store i64 %44, ptr %i
  br label %17
45:
  %46 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %46), !dbg !39
  unreachable
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !34
  call void @_bal_panic(ptr addrspace(1) %48), !dbg !35
  unreachable
49:
  %50 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 4)
  %51 = icmp ne ptr addrspace(1) %50, null
  br i1 %51, label %54, label %60
52:
  %53 = call ptr addrspace(1) @_bal_panic_construct(i64 4357), !dbg !34
  store ptr addrspace(1) %53, ptr %9
  br label %45
54:
  %55 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 3
  %56 = load ptr addrspace(1), ptr addrspace(1) %55, align 8
  %57 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %58 = getelementptr inbounds [0 x i64], ptr addrspace(1) %57, i64 0, i64 %27
  %59 = load i64, ptr addrspace(1) %58, align 8
  store i64 %59, ptr %4
  br label %66
60:
  %61 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 0
  %62 = load ptr, ptr addrspace(1) %61, align 8
  %63 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %62, i64 0, i32 6
  %64 = load ptr, ptr %63, align 8
  %65 = call i64 %64(ptr addrspace(1) %26, i64 %27)
  store i64 %65, ptr %4
  br label %66
66:
  %67 = load i64, ptr %4
  store i64 %67, ptr %val
  %68 = load i64, ptr %val
  %69 = icmp slt i64 %68, 0
  store i1 %69, ptr %5
  %70 = load i1, ptr %5
  br i1 %70, label %33, label %36
71:
  %72 = extractvalue {i64, i1} %39, 0
  store i64 %72, ptr %7
  %73 = load i64, ptr %7
  store i64 %73, ptr %sum
  br label %41
74:
  %75 = call ptr addrspace(1) @_bal_panic_construct(i64 5377), !dbg !34
  store ptr addrspace(1) %75, ptr %9
  br label %45
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/error2-p.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 4, column: 16, scope: !5)
!13 = !DILocation(line: 5, column: 8, scope: !5)
!14 = !DILocation(line: 6, column: 14, scope: !5)
!15 = !DILocation(line: 6, column: 14, scope: !5)
!16 = !DILocation(line: 6, column: 14, scope: !5)
!17 = !DILocation(line: 6, column: 14, scope: !5)
!18 = !DILocation(line: 6, column: 14, scope: !5)
!19 = !DILocation(line: 6, column: 14, scope: !5)
!20 = !DILocation(line: 6, column: 14, scope: !5)
!21 = !DILocation(line: 6, column: 14, scope: !5)
!22 = !DILocation(line: 6, column: 14, scope: !5)
!23 = !DILocation(line: 6, column: 14, scope: !5)
!24 = !DILocation(line: 6, column: 14, scope: !5)
!25 = !DILocation(line: 7, column: 15, scope: !5)
!26 = !DILocation(line: 7, column: 15, scope: !5)
!27 = !DILocation(line: 7, column: 4, scope: !5)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 10, column: 9, scope: !7)
!30 = !DILocation(line: 11, column: 26, scope: !7)
!31 = !DILocation(line: 11, column: 22, scope: !7)
!32 = !DILocation(line: 11, column: 11, scope: !7)
!33 = !DILocation(line: 12, column: 0, scope: !7)
!34 = !DILocation(line: 0, column: 0, scope: !9)
!35 = !DILocation(line: 14, column: 9, scope: !9)
!36 = !DILocation(line: 16, column: 32, scope: !9)
!37 = !DILocation(line: 16, column: 32, scope: !9)
!38 = !DILocation(line: 23, column: 4, scope: !9)
!39 = !DILocation(line: 24, column: 0, scope: !9)
