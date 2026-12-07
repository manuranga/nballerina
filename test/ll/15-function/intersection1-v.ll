@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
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
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %fx = alloca ptr addrspace(1)
  %r1 = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %r2 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %fy = alloca ptr addrspace(1)
  %r3 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %32, label %13
13:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %fx
  %14 = load ptr addrspace(1), ptr %fx
  %15 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %14, i64 72057594037927928)
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = bitcast ptr %16 to ptr
  %18 = getelementptr inbounds {ptr, ptr}, ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {ptr, ptr}, ptr %17, i32 0, i32 1
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %19, i32 0, i32 1
  %23 = and i64 72057594037927935, 1
  %24 = or i64 2449958197289549824, %23
  %25 = getelementptr i8, ptr addrspace(1) null, i64 %24
  %26 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %25), !dbg !15
  %27 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !16
  %28 = getelementptr inbounds ptr addrspace(1), ptr %27, i64 0
  store ptr addrspace(1) %26, ptr %28
  %29 = load ptr addrspace(1), ptr %fx
  %30 = call i1 @_bal_function_is_closure(ptr addrspace(1) %29), !dbg !17
  %31 = call i1 @llvm.expect.i1(i1 %30, i1 0)
  br i1 %31, label %34, label %40
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !14
  unreachable
34:
  %35 = bitcast ptr %17 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %35, i32 0, i32 3
  %37 = load ptr, ptr %22
  %38 = call ptr addrspace(1) %37(ptr %21, ptr %27, i64 1, i1 1, ptr %36), !dbg !18
  %39 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %38), !dbg !19
  store i64 %39, ptr %1
  br label %45
40:
  %41 = addrspacecast ptr addrspace(1) null to ptr
  %42 = load ptr, ptr %22
  %43 = call ptr addrspace(1) %42(ptr %21, ptr %27, i64 1, i1 0, ptr %41), !dbg !20
  %44 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %43), !dbg !21
  store i64 %44, ptr %1
  br label %45
45:
  %46 = load i64, ptr %1
  store i64 %46, ptr %r1
  %47 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %48 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 3
  %49 = load ptr addrspace(1), ptr addrspace(1) %48, align 8
  %50 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %51 = load i64, ptr %r1
  %52 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %51), !dbg !23
  %53 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %50, i64 0, i64 0
  store ptr addrspace(1) %52, ptr addrspace(1) %53
  %54 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 1
  store i64 1, ptr addrspace(1) %54
  %55 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %56 = getelementptr i8, ptr addrspace(1) %55, i64 864691128455135236
  store ptr addrspace(1) %56, ptr %2
  %57 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %57), !dbg !24
  store ptr addrspace(1) null, ptr %3
  %58 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !25
  store ptr addrspace(1) %58, ptr %fx
  %59 = load ptr addrspace(1), ptr %fx
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 72057594037927928)
  %61 = addrspacecast ptr addrspace(1) %60 to ptr
  %62 = bitcast ptr %61 to ptr
  %63 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 0
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr, ptr %65
  %67 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %64, i32 0, i32 1
  %68 = and i64 72057594037927935, 1
  %69 = or i64 2449958197289549824, %68
  %70 = getelementptr i8, ptr addrspace(1) null, i64 %69
  %71 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %70), !dbg !26
  %72 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !27
  %73 = getelementptr inbounds ptr addrspace(1), ptr %72, i64 0
  store ptr addrspace(1) %71, ptr %73
  %74 = load ptr addrspace(1), ptr %fx
  %75 = call i1 @_bal_function_is_closure(ptr addrspace(1) %74), !dbg !28
  %76 = call i1 @llvm.expect.i1(i1 %75, i1 0)
  br i1 %76, label %77, label %83
77:
  %78 = bitcast ptr %62 to ptr
  %79 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %78, i32 0, i32 3
  %80 = load ptr, ptr %67
  %81 = call ptr addrspace(1) %80(ptr %66, ptr %72, i64 1, i1 1, ptr %79), !dbg !29
  %82 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %81), !dbg !30
  store i64 %82, ptr %4
  br label %88
83:
  %84 = addrspacecast ptr addrspace(1) null to ptr
  %85 = load ptr, ptr %67
  %86 = call ptr addrspace(1) %85(ptr %66, ptr %72, i64 1, i1 0, ptr %84), !dbg !31
  %87 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %86), !dbg !32
  store i64 %87, ptr %4
  br label %88
88:
  %89 = load i64, ptr %4
  store i64 %89, ptr %r2
  %90 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 3
  %92 = load ptr addrspace(1), ptr addrspace(1) %91, align 8
  %93 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %94 = load i64, ptr %r2
  %95 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %94), !dbg !34
  %96 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %93, i64 0, i64 0
  store ptr addrspace(1) %95, ptr addrspace(1) %96
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 1
  store i64 1, ptr addrspace(1) %97
  %98 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %99 = getelementptr i8, ptr addrspace(1) %98, i64 864691128455135236
  store ptr addrspace(1) %99, ptr %5
  %100 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %100), !dbg !35
  store ptr addrspace(1) null, ptr %6
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %fy
  %101 = load ptr addrspace(1), ptr %fy
  %102 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %101, i64 72057594037927928)
  %103 = addrspacecast ptr addrspace(1) %102 to ptr
  %104 = bitcast ptr %103 to ptr
  %105 = getelementptr inbounds {ptr, ptr}, ptr %104, i32 0, i32 0
  %106 = load ptr, ptr %105
  %107 = getelementptr inbounds {ptr, ptr}, ptr %104, i32 0, i32 1
  %108 = load ptr, ptr %107
  %109 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %106, i32 0, i32 1
  %110 = and i64 72057594037927935, 2
  %111 = or i64 2449958197289549824, %110
  %112 = getelementptr i8, ptr addrspace(1) null, i64 %111
  %113 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %112), !dbg !36
  %114 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !37
  %115 = getelementptr inbounds ptr addrspace(1), ptr %114, i64 0
  store ptr addrspace(1) %113, ptr %115
  %116 = load ptr addrspace(1), ptr %fy
  %117 = call i1 @_bal_function_is_closure(ptr addrspace(1) %116), !dbg !38
  %118 = call i1 @llvm.expect.i1(i1 %117, i1 0)
  br i1 %118, label %119, label %125
119:
  %120 = bitcast ptr %104 to ptr
  %121 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %120, i32 0, i32 3
  %122 = load ptr, ptr %109
  %123 = call ptr addrspace(1) %122(ptr %108, ptr %114, i64 1, i1 1, ptr %121), !dbg !39
  %124 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %123), !dbg !40
  store i64 %124, ptr %7
  br label %130
125:
  %126 = addrspacecast ptr addrspace(1) null to ptr
  %127 = load ptr, ptr %109
  %128 = call ptr addrspace(1) %127(ptr %108, ptr %114, i64 1, i1 0, ptr %126), !dbg !41
  %129 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %128), !dbg !42
  store i64 %129, ptr %7
  br label %130
130:
  %131 = load i64, ptr %7
  %132 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %131), !dbg !43
  store ptr addrspace(1) %132, ptr %r3
  %133 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !44
  %134 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %133, i64 0, i32 3
  %135 = load ptr addrspace(1), ptr addrspace(1) %134, align 8
  %136 = bitcast ptr addrspace(1) %135 to ptr addrspace(1)
  %137 = load ptr addrspace(1), ptr %r3
  %138 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %136, i64 0, i64 0
  store ptr addrspace(1) %137, ptr addrspace(1) %138
  %139 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %133, i64 0, i32 1
  store i64 1, ptr addrspace(1) %139
  %140 = bitcast ptr addrspace(1) %133 to ptr addrspace(1)
  %141 = getelementptr i8, ptr addrspace(1) %140, i64 864691128455135236
  store ptr addrspace(1) %141, ptr %8
  %142 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %142), !dbg !45
  store ptr addrspace(1) null, ptr %9
  ret void
}
define internal i64 @_B_foo(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %a
  %8 = load i64, ptr %a
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !48
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !47
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 5889), !dbg !46
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
define internal i64 @_B_bar(i64 %0) !dbg !9 {
  %a = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store i64 %0, ptr %a
  ret i64 5
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !50
  unreachable
}
define internal ptr addrspace(1) @_B_baz(i64 %0) !dbg !11 {
  %a = alloca i64
  %2 = alloca i1
  %3 = alloca i64
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %17, label %7
7:
  store i64 %0, ptr %a
  %8 = load i64, ptr %a
  %9 = icmp sgt i64 %8, 0
  store i1 %9, ptr %2
  %10 = load i1, ptr %2
  br i1 %10, label %11, label %16
11:
  %12 = load i64, ptr %a
  %13 = sub nsw i64 %12, 1
  store i64 %13, ptr %3
  %14 = load i64, ptr %3
  %15 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %14), !dbg !53
  ret ptr addrspace(1) %15
16:
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188571016062330)
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 7684), !dbg !51
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !52
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"baz", linkageName:"_B_baz", scope: !1, file: !1, line: 30, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 9, column: 16, scope: !5)
!15 = !DILocation(line: 11, column: 13, scope: !5)
!16 = !DILocation(line: 11, column: 13, scope: !5)
!17 = !DILocation(line: 11, column: 13, scope: !5)
!18 = !DILocation(line: 11, column: 13, scope: !5)
!19 = !DILocation(line: 11, column: 13, scope: !5)
!20 = !DILocation(line: 11, column: 13, scope: !5)
!21 = !DILocation(line: 11, column: 13, scope: !5)
!22 = !DILocation(line: 12, column: 15, scope: !5)
!23 = !DILocation(line: 12, column: 15, scope: !5)
!24 = !DILocation(line: 12, column: 4, scope: !5)
!25 = !DILocation(line: 13, column: 7, scope: !5)
!26 = !DILocation(line: 14, column: 13, scope: !5)
!27 = !DILocation(line: 14, column: 13, scope: !5)
!28 = !DILocation(line: 14, column: 13, scope: !5)
!29 = !DILocation(line: 14, column: 13, scope: !5)
!30 = !DILocation(line: 14, column: 13, scope: !5)
!31 = !DILocation(line: 14, column: 13, scope: !5)
!32 = !DILocation(line: 14, column: 13, scope: !5)
!33 = !DILocation(line: 15, column: 15, scope: !5)
!34 = !DILocation(line: 15, column: 15, scope: !5)
!35 = !DILocation(line: 15, column: 4, scope: !5)
!36 = !DILocation(line: 18, column: 20, scope: !5)
!37 = !DILocation(line: 18, column: 20, scope: !5)
!38 = !DILocation(line: 18, column: 20, scope: !5)
!39 = !DILocation(line: 18, column: 20, scope: !5)
!40 = !DILocation(line: 18, column: 20, scope: !5)
!41 = !DILocation(line: 18, column: 20, scope: !5)
!42 = !DILocation(line: 18, column: 20, scope: !5)
!43 = !DILocation(line: 18, column: 18, scope: !5)
!44 = !DILocation(line: 19, column: 15, scope: !5)
!45 = !DILocation(line: 19, column: 4, scope: !5)
!46 = !DILocation(line: 0, column: 0, scope: !7)
!47 = !DILocation(line: 22, column: 9, scope: !7)
!48 = !DILocation(line: 24, column: 0, scope: !7)
!49 = !DILocation(line: 0, column: 0, scope: !9)
!50 = !DILocation(line: 26, column: 9, scope: !9)
!51 = !DILocation(line: 0, column: 0, scope: !11)
!52 = !DILocation(line: 30, column: 9, scope: !11)
!53 = !DILocation(line: 32, column: 8, scope: !11)
