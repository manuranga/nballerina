@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [20 x i8]} {i16 14, i16 14, [20 x i8] c"negative value\00\00\00\00\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_error_construct(ptr addrspace(1), i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %res = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i1
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i1
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %26, label %12
12:
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %13, ptr %f
  %14 = load ptr addrspace(1), ptr %f
  %15 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %14, i64 72057594037927928)
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = bitcast ptr %16 to ptr
  %18 = getelementptr inbounds {ptr, ptr}, ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {ptr, ptr}, ptr %17, i32 0, i32 1
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr addrspace(1), ptr %f
  %24 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 4)
  %25 = icmp ne ptr addrspace(1) %24, null
  br i1 %25, label %28, label %32
26:
  %27 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %27), !dbg !10
  unreachable
28:
  %29 = load ptr addrspace(1), ptr %f
  %30 = call i1 @_bal_function_is_closure(ptr addrspace(1) %29), !dbg !12
  %31 = call i1 @llvm.expect.i1(i1 %30, i1 0)
  br i1 %31, label %79, label %84
32:
  %33 = and i64 72057594037927935, 1
  %34 = or i64 2449958197289549824, %33
  %35 = getelementptr i8, ptr addrspace(1) null, i64 %34
  %36 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %35), !dbg !15
  %37 = and i64 72057594037927935, 2
  %38 = or i64 2449958197289549824, %37
  %39 = getelementptr i8, ptr addrspace(1) null, i64 %38
  %40 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %39), !dbg !16
  %41 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !17
  %42 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 0
  store ptr addrspace(1) %36, ptr %42
  %43 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 1
  store ptr addrspace(1) %40, ptr %43
  %44 = load ptr addrspace(1), ptr %f
  %45 = call i1 @_bal_function_is_closure(ptr addrspace(1) %44), !dbg !18
  %46 = call i1 @llvm.expect.i1(i1 %45, i1 0)
  br i1 %46, label %87, label %92
47:
  %48 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %48, ptr %res
  %49 = load ptr addrspace(1), ptr %res
  %50 = addrspacecast ptr addrspace(1) %49 to ptr
  %51 = ptrtoint ptr %50 to i64
  %52 = and i64 %51, 2233785415175766016
  %53 = icmp eq i64 %52, 432345564227567616
  store i1 %53, ptr %2
  %54 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !21
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 3
  %56 = load ptr addrspace(1), ptr addrspace(1) %55, align 8
  %57 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %58 = load i1, ptr %2
  %59 = zext i1 %58 to i64
  %60 = or i64 %59, 72057594037927936
  %61 = getelementptr i8, ptr addrspace(1) null, i64 %60
  %62 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %57, i64 0, i64 0
  store ptr addrspace(1) %61, ptr addrspace(1) %62
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 1
  store i64 1, ptr addrspace(1) %63
  %64 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 864691128455135236
  store ptr addrspace(1) %65, ptr %3
  %66 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %66), !dbg !22
  store ptr addrspace(1) null, ptr %4
  %67 = load ptr addrspace(1), ptr %f
  %68 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %67, i64 72057594037927928)
  %69 = addrspacecast ptr addrspace(1) %68 to ptr
  %70 = bitcast ptr %69 to ptr
  %71 = getelementptr inbounds {ptr, ptr}, ptr %70, i32 0, i32 0
  %72 = load ptr, ptr %71
  %73 = getelementptr inbounds {ptr, ptr}, ptr %70, i32 0, i32 1
  %74 = load ptr, ptr %73
  %75 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %72, i32 0, i32 1
  %76 = load ptr addrspace(1), ptr %f
  %77 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %76, i64 4)
  %78 = icmp ne ptr addrspace(1) %77, null
  br i1 %78, label %97, label %101
79:
  %80 = bitcast ptr %17 to ptr
  %81 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %80, i32 0, i32 3
  %82 = bitcast ptr %21 to ptr
  %83 = call ptr addrspace(1) %82(ptr %81, i64 1, i64 2), !dbg !13
  store ptr addrspace(1) %83, ptr %1
  br label %86
84:
  %85 = call ptr addrspace(1) %21(i64 1, i64 2), !dbg !14
  store ptr addrspace(1) %85, ptr %1
  br label %86
86:
  br label %47
87:
  %88 = bitcast ptr %17 to ptr
  %89 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %88, i32 0, i32 3
  %90 = load ptr, ptr %22
  %91 = call ptr addrspace(1) %90(ptr %21, ptr %41, i64 2, i1 1, ptr %89), !dbg !19
  store ptr addrspace(1) %91, ptr %1
  br label %96
92:
  %93 = addrspacecast ptr addrspace(1) null to ptr
  %94 = load ptr, ptr %22
  %95 = call ptr addrspace(1) %94(ptr %21, ptr %41, i64 2, i1 0, ptr %93), !dbg !20
  store ptr addrspace(1) %95, ptr %1
  br label %96
96:
  br label %47
97:
  %98 = load ptr addrspace(1), ptr %f
  %99 = call i1 @_bal_function_is_closure(ptr addrspace(1) %98), !dbg !23
  %100 = call i1 @llvm.expect.i1(i1 %99, i1 0)
  br i1 %100, label %136, label %141
101:
  %102 = and i64 72057594037927935, 1
  %103 = or i64 2449958197289549824, %102
  %104 = getelementptr i8, ptr addrspace(1) null, i64 %103
  %105 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %104), !dbg !26
  %106 = and i64 72057594037927935, -1
  %107 = or i64 2449958197289549824, %106
  %108 = getelementptr i8, ptr addrspace(1) null, i64 %107
  %109 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %108), !dbg !27
  %110 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !28
  %111 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 0
  store ptr addrspace(1) %105, ptr %111
  %112 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 1
  store ptr addrspace(1) %109, ptr %112
  %113 = load ptr addrspace(1), ptr %f
  %114 = call i1 @_bal_function_is_closure(ptr addrspace(1) %113), !dbg !29
  %115 = call i1 @llvm.expect.i1(i1 %114, i1 0)
  br i1 %115, label %144, label %149
116:
  %117 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %117, ptr %res
  %118 = load ptr addrspace(1), ptr %res
  %119 = addrspacecast ptr addrspace(1) %118 to ptr
  %120 = ptrtoint ptr %119 to i64
  %121 = and i64 %120, 2233785415175766016
  %122 = icmp eq i64 %121, 432345564227567616
  store i1 %122, ptr %6
  %123 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %124 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %123, i64 0, i32 3
  %125 = load ptr addrspace(1), ptr addrspace(1) %124, align 8
  %126 = bitcast ptr addrspace(1) %125 to ptr addrspace(1)
  %127 = load i1, ptr %6
  %128 = zext i1 %127 to i64
  %129 = or i64 %128, 72057594037927936
  %130 = getelementptr i8, ptr addrspace(1) null, i64 %129
  %131 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %126, i64 0, i64 0
  store ptr addrspace(1) %130, ptr addrspace(1) %131
  %132 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %123, i64 0, i32 1
  store i64 1, ptr addrspace(1) %132
  %133 = bitcast ptr addrspace(1) %123 to ptr addrspace(1)
  %134 = getelementptr i8, ptr addrspace(1) %133, i64 864691128455135236
  store ptr addrspace(1) %134, ptr %7
  %135 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %135), !dbg !33
  store ptr addrspace(1) null, ptr %8
  ret void
136:
  %137 = bitcast ptr %70 to ptr
  %138 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %137, i32 0, i32 3
  %139 = bitcast ptr %74 to ptr
  %140 = call ptr addrspace(1) %139(ptr %138, i64 1, i64 -1), !dbg !24
  store ptr addrspace(1) %140, ptr %5
  br label %143
141:
  %142 = call ptr addrspace(1) %74(i64 1, i64 -1), !dbg !25
  store ptr addrspace(1) %142, ptr %5
  br label %143
143:
  br label %116
144:
  %145 = bitcast ptr %70 to ptr
  %146 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %145, i32 0, i32 3
  %147 = load ptr, ptr %75
  %148 = call ptr addrspace(1) %147(ptr %74, ptr %110, i64 2, i1 1, ptr %146), !dbg !30
  store ptr addrspace(1) %148, ptr %5
  br label %153
149:
  %150 = addrspacecast ptr addrspace(1) null to ptr
  %151 = load ptr, ptr %75
  %152 = call ptr addrspace(1) %151(ptr %74, ptr %110, i64 2, i1 0, ptr %150), !dbg !31
  store ptr addrspace(1) %152, ptr %5
  br label %153
153:
  br label %116
}
define internal ptr addrspace(1) @_B_foo(ptr addrspace(1) %0) !dbg !7 {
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
  %34 = call ptr addrspace(1) @_bal_error_construct(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), i64 17), !dbg !34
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
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !34
  call void @_bal_panic(ptr addrspace(1) %48), !dbg !35
  unreachable
49:
  %50 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 4)
  %51 = icmp ne ptr addrspace(1) %50, null
  br i1 %51, label %54, label %60
52:
  %53 = call ptr addrspace(1) @_bal_panic_construct(i64 3845), !dbg !34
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
  %75 = call ptr addrspace(1) @_bal_panic_construct(i64 4865), !dbg !34
  store ptr addrspace(1) %75, ptr %9
  br label %45
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/error1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 8, scope: !5)
!12 = !DILocation(line: 6, column: 20, scope: !5)
!13 = !DILocation(line: 6, column: 20, scope: !5)
!14 = !DILocation(line: 6, column: 20, scope: !5)
!15 = !DILocation(line: 6, column: 20, scope: !5)
!16 = !DILocation(line: 6, column: 20, scope: !5)
!17 = !DILocation(line: 6, column: 20, scope: !5)
!18 = !DILocation(line: 6, column: 20, scope: !5)
!19 = !DILocation(line: 6, column: 20, scope: !5)
!20 = !DILocation(line: 6, column: 20, scope: !5)
!21 = !DILocation(line: 7, column: 15, scope: !5)
!22 = !DILocation(line: 7, column: 4, scope: !5)
!23 = !DILocation(line: 8, column: 10, scope: !5)
!24 = !DILocation(line: 8, column: 10, scope: !5)
!25 = !DILocation(line: 8, column: 10, scope: !5)
!26 = !DILocation(line: 8, column: 10, scope: !5)
!27 = !DILocation(line: 8, column: 10, scope: !5)
!28 = !DILocation(line: 8, column: 10, scope: !5)
!29 = !DILocation(line: 8, column: 10, scope: !5)
!30 = !DILocation(line: 8, column: 10, scope: !5)
!31 = !DILocation(line: 8, column: 10, scope: !5)
!32 = !DILocation(line: 9, column: 15, scope: !5)
!33 = !DILocation(line: 9, column: 4, scope: !5)
!34 = !DILocation(line: 0, column: 0, scope: !7)
!35 = !DILocation(line: 12, column: 9, scope: !7)
!36 = !DILocation(line: 14, column: 32, scope: !7)
!37 = !DILocation(line: 14, column: 32, scope: !7)
!38 = !DILocation(line: 21, column: 4, scope: !7)
!39 = !DILocation(line: 22, column: 0, scope: !7)
