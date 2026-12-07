@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_one}, align 8
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_two}, align 8
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_three}, align 8
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %fns = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %33, label %8
8:
  %9 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 3), !dbg !17
  %10 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 3
  %11 = load ptr addrspace(1), ptr addrspace(1) %10, align 8
  %12 = bitcast ptr addrspace(1) %11 to ptr addrspace(1)
  %13 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) %13
  %14 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) %14
  %15 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 2
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) %15
  %16 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 1
  store i64 3, ptr addrspace(1) %16
  %17 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 864691128455135236
  store ptr addrspace(1) %18, ptr %1
  %19 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %19, ptr %fns
  %20 = load ptr addrspace(1), ptr %fns
  %21 = call i64 @_B_sum(ptr addrspace(1) %20), !dbg !18
  store i64 %21, ptr %2
  %22 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !19
  %23 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %22, i64 0, i32 3
  %24 = load ptr addrspace(1), ptr addrspace(1) %23, align 8
  %25 = bitcast ptr addrspace(1) %24 to ptr addrspace(1)
  %26 = load i64, ptr %2
  %27 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %26), !dbg !20
  %28 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %25, i64 0, i64 0
  store ptr addrspace(1) %27, ptr addrspace(1) %28
  %29 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %22, i64 0, i32 1
  store i64 1, ptr addrspace(1) %29
  %30 = bitcast ptr addrspace(1) %22 to ptr addrspace(1)
  %31 = getelementptr i8, ptr addrspace(1) %30, i64 864691128455135236
  store ptr addrspace(1) %31, ptr %3
  %32 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %32), !dbg !21
  store ptr addrspace(1) null, ptr %4
  ret void
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !16
  unreachable
}
define internal i64 @_B_one() !dbg !7 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i64 1
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !22
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !23
  unreachable
}
define internal i64 @_B_two() !dbg !9 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i64 2
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 3332), !dbg !24
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !25
  unreachable
}
define internal i64 @_B_three() !dbg !11 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i64 3
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 4356), !dbg !26
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !27
  unreachable
}
define internal i64 @_B_sum(ptr addrspace(1) %0) !dbg !13 {
  %fns = alloca ptr addrspace(1)
  %tmp = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %fn = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %37, label %12
12:
  store ptr addrspace(1) %0, ptr %fns
  store i64 0, ptr %tmp
  %13 = load ptr addrspace(1), ptr %fns
  %14 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %13), !dbg !30
  %15 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %14), !dbg !31
  store i64 %15, ptr %2
  store i64 0, ptr %i
  br label %16
16:
  %17 = load i64, ptr %i
  %18 = load i64, ptr %2
  %19 = icmp slt i64 %17, %18
  store i1 %19, ptr %3
  %20 = load i1, ptr %3
  br i1 %20, label %23, label %21
21:
  %22 = load i64, ptr %tmp
  ret i64 %22
23:
  %24 = load ptr addrspace(1), ptr %fns
  %25 = load i64, ptr %i
  %26 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 72057594037927928)
  %27 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %28 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 1
  %29 = load i64, ptr addrspace(1) %28, align 8
  %30 = icmp ult i64 %25, %29
  br i1 %30, label %39, label %59
31:
  %32 = load i64, ptr %i
  %33 = add nsw i64 %32, 1
  store i64 %33, ptr %7
  %34 = load i64, ptr %7
  store i64 %34, ptr %i
  br label %16
35:
  %36 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %36), !dbg !42
  unreachable
37:
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %38), !dbg !29
  unreachable
39:
  %40 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 0
  %41 = load ptr, ptr addrspace(1) %40, align 8
  %42 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %41, i64 0, i32 3
  %43 = load ptr, ptr %42, align 8
  %44 = call ptr addrspace(1) %43(ptr addrspace(1) %24, i64 %25)
  %45 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %24, ptr addrspace(1) %44), !dbg !32
  store ptr addrspace(1) %45, ptr %4
  %46 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %46, ptr %fn
  %47 = load ptr addrspace(1), ptr %fn
  %48 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 72057594037927928)
  %49 = addrspacecast ptr addrspace(1) %48 to ptr
  %50 = bitcast ptr %49 to ptr
  %51 = getelementptr inbounds {ptr, ptr}, ptr %50, i32 0, i32 0
  %52 = load ptr, ptr %51
  %53 = getelementptr inbounds {ptr, ptr}, ptr %50, i32 0, i32 1
  %54 = load ptr, ptr %53
  %55 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %52, i32 0, i32 1
  %56 = load ptr addrspace(1), ptr %fn
  %57 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %56, i64 4)
  %58 = icmp ne ptr addrspace(1) %57, null
  br i1 %58, label %61, label %65
59:
  %60 = call ptr addrspace(1) @_bal_panic_construct(i64 6405), !dbg !28
  store ptr addrspace(1) %60, ptr %8
  br label %35
61:
  %62 = load ptr addrspace(1), ptr %fn
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !33
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %75, label %80
65:
  %66 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !36
  %67 = load ptr addrspace(1), ptr %fn
  %68 = call i1 @_bal_function_is_closure(ptr addrspace(1) %67), !dbg !37
  %69 = call i1 @llvm.expect.i1(i1 %68, i1 0)
  br i1 %69, label %83, label %89
70:
  %71 = load i64, ptr %tmp
  %72 = load i64, ptr %5
  %73 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %71, i64 %72)
  %74 = extractvalue {i64, i1} %73, 1
  br i1 %74, label %98, label %95
75:
  %76 = bitcast ptr %50 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = bitcast ptr %54 to ptr
  %79 = call i64 %78(ptr %77), !dbg !34
  store i64 %79, ptr %5
  br label %82
80:
  %81 = call i64 %54(), !dbg !35
  store i64 %81, ptr %5
  br label %82
82:
  br label %70
83:
  %84 = bitcast ptr %50 to ptr
  %85 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %84, i32 0, i32 3
  %86 = load ptr, ptr %55
  %87 = call ptr addrspace(1) %86(ptr %54, ptr %66, i64 0, i1 1, ptr %85), !dbg !38
  %88 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %87), !dbg !39
  store i64 %88, ptr %5
  br label %94
89:
  %90 = addrspacecast ptr addrspace(1) null to ptr
  %91 = load ptr, ptr %55
  %92 = call ptr addrspace(1) %91(ptr %54, ptr %66, i64 0, i1 0, ptr %90), !dbg !40
  %93 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %92), !dbg !41
  store i64 %93, ptr %5
  br label %94
94:
  br label %70
95:
  %96 = extractvalue {i64, i1} %73, 0
  store i64 %96, ptr %6
  %97 = load i64, ptr %6
  store i64 %97, ptr %tmp
  br label %31
98:
  %99 = call ptr addrspace(1) @_bal_panic_construct(i64 6657), !dbg !28
  store ptr addrspace(1) %99, ptr %8
  br label %35
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/arr2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"one", linkageName:"_B_one", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"two", linkageName:"_B_two", scope: !1, file: !1, line: 13, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"three", linkageName:"_B_three", scope: !1, file: !1, line: 17, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"sum", linkageName:"_B_sum", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 4, column: 16, scope: !5)
!17 = !DILocation(line: 5, column: 14, scope: !5)
!18 = !DILocation(line: 6, column: 15, scope: !5)
!19 = !DILocation(line: 6, column: 15, scope: !5)
!20 = !DILocation(line: 6, column: 15, scope: !5)
!21 = !DILocation(line: 6, column: 4, scope: !5)
!22 = !DILocation(line: 0, column: 0, scope: !7)
!23 = !DILocation(line: 9, column: 9, scope: !7)
!24 = !DILocation(line: 0, column: 0, scope: !9)
!25 = !DILocation(line: 13, column: 9, scope: !9)
!26 = !DILocation(line: 0, column: 0, scope: !11)
!27 = !DILocation(line: 17, column: 9, scope: !11)
!28 = !DILocation(line: 0, column: 0, scope: !13)
!29 = !DILocation(line: 22, column: 9, scope: !13)
!30 = !DILocation(line: 24, column: 30, scope: !13)
!31 = !DILocation(line: 24, column: 30, scope: !13)
!32 = !DILocation(line: 25, column: 18, scope: !13)
!33 = !DILocation(line: 26, column: 15, scope: !13)
!34 = !DILocation(line: 26, column: 15, scope: !13)
!35 = !DILocation(line: 26, column: 15, scope: !13)
!36 = !DILocation(line: 26, column: 15, scope: !13)
!37 = !DILocation(line: 26, column: 15, scope: !13)
!38 = !DILocation(line: 26, column: 15, scope: !13)
!39 = !DILocation(line: 26, column: 15, scope: !13)
!40 = !DILocation(line: 26, column: 15, scope: !13)
!41 = !DILocation(line: 26, column: 15, scope: !13)
!42 = !DILocation(line: 29, column: 0, scope: !13)
