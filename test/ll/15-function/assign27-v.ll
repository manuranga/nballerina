@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 10, i16 10, [12 x i8] c"unexpected\00\00"}, align 8
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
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
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %i = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %i.1 = alloca ptr addrspace(1)
  %i.2 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %j = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %j.1 = alloca i64
  %j.2 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %91, label %14
14:
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %15, ptr %f
  %16 = load ptr addrspace(1), ptr %f
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 72057594037927928)
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = bitcast ptr %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 0
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr, ptr %22
  %24 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %21, i32 0, i32 1
  %25 = load ptr addrspace(1), ptr %f
  %26 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 4)
  %27 = icmp ne ptr addrspace(1) %26, null
  br i1 %27, label %93, label %97
28:
  %29 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %29, ptr %i.1
  %30 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %31 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %30, i64 0, i32 3
  %32 = load ptr addrspace(1), ptr addrspace(1) %31, align 8
  %33 = bitcast ptr addrspace(1) %32 to ptr addrspace(1)
  %34 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %33, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2695244301057814391), ptr addrspace(1) %34
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %30, i64 0, i32 1
  store i64 1, ptr addrspace(1) %35
  %36 = bitcast ptr addrspace(1) %30 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 864691128455135236
  store ptr addrspace(1) %37, ptr %2
  %38 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %38), !dbg !26
  store ptr addrspace(1) null, ptr %3
  br label %51
39:
  %40 = load ptr addrspace(1), ptr %i
  %41 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %40), !dbg !22
  store i64 %41, ptr %i.2
  %42 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %43 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 3
  %44 = load ptr addrspace(1), ptr addrspace(1) %43, align 8
  %45 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %46 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %45, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %46
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 1
  store i64 1, ptr addrspace(1) %47
  %48 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %49 = getelementptr i8, ptr addrspace(1) %48, i64 864691128455135236
  store ptr addrspace(1) %49, ptr %4
  %50 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %50), !dbg !24
  store ptr addrspace(1) null, ptr %5
  br label %51
51:
  %52 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !27
  store ptr addrspace(1) %52, ptr %f
  %53 = load ptr addrspace(1), ptr %f
  %54 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %53, i64 72057594037927928)
  %55 = addrspacecast ptr addrspace(1) %54 to ptr
  %56 = bitcast ptr %55 to ptr
  %57 = getelementptr inbounds {ptr, ptr}, ptr %56, i32 0, i32 0
  %58 = load ptr, ptr %57
  %59 = getelementptr inbounds {ptr, ptr}, ptr %56, i32 0, i32 1
  %60 = load ptr, ptr %59
  %61 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %58, i32 0, i32 1
  %62 = load ptr addrspace(1), ptr %f
  %63 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %62, i64 4)
  %64 = icmp ne ptr addrspace(1) %63, null
  br i1 %64, label %132, label %136
65:
  %66 = load ptr addrspace(1), ptr %j
  %67 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %66), !dbg !38
  store i64 %67, ptr %j.1
  %68 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !39
  %69 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %68, i64 0, i32 3
  %70 = load ptr addrspace(1), ptr addrspace(1) %69, align 8
  %71 = bitcast ptr addrspace(1) %70 to ptr addrspace(1)
  %72 = load i64, ptr %j.1
  %73 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %72), !dbg !40
  %74 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %71, i64 0, i64 0
  store ptr addrspace(1) %73, ptr addrspace(1) %74
  %75 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %68, i64 0, i32 1
  store i64 1, ptr addrspace(1) %75
  %76 = bitcast ptr addrspace(1) %68 to ptr addrspace(1)
  %77 = getelementptr i8, ptr addrspace(1) %76, i64 864691128455135236
  store ptr addrspace(1) %77, ptr %7
  %78 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %78), !dbg !41
  store ptr addrspace(1) null, ptr %8
  br label %90
79:
  %80 = load ptr addrspace(1), ptr %j
  store ptr addrspace(1) %80, ptr %j.2
  %81 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %82 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %81, i64 0, i32 3
  %83 = load ptr addrspace(1), ptr addrspace(1) %82, align 8
  %84 = bitcast ptr addrspace(1) %83 to ptr addrspace(1)
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %84, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %81, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %9
  %89 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !37
  store ptr addrspace(1) null, ptr %10
  br label %90
90:
  ret void
91:
  %92 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %92), !dbg !12
  unreachable
93:
  %94 = load ptr addrspace(1), ptr %f
  %95 = call i1 @_bal_function_is_closure(ptr addrspace(1) %94), !dbg !14
  %96 = call i1 @llvm.expect.i1(i1 %95, i1 0)
  br i1 %96, label %114, label %119
97:
  %98 = and i64 72057594037927935, 10
  %99 = or i64 2449958197289549824, %98
  %100 = getelementptr i8, ptr addrspace(1) null, i64 %99
  %101 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %100), !dbg !17
  %102 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !18
  %103 = getelementptr inbounds ptr addrspace(1), ptr %102, i64 0
  store ptr addrspace(1) %101, ptr %103
  %104 = load ptr addrspace(1), ptr %f
  %105 = call i1 @_bal_function_is_closure(ptr addrspace(1) %104), !dbg !19
  %106 = call i1 @llvm.expect.i1(i1 %105, i1 0)
  br i1 %106, label %122, label %127
107:
  %108 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %108, ptr %i
  %109 = load ptr addrspace(1), ptr %i
  %110 = addrspacecast ptr addrspace(1) %109 to ptr
  %111 = ptrtoint ptr %110 to i64
  %112 = and i64 %111, 2233785415175766016
  %113 = icmp eq i64 %112, 0
  br i1 %113, label %28, label %39
114:
  %115 = bitcast ptr %19 to ptr
  %116 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %115, i32 0, i32 3
  %117 = bitcast ptr %23 to ptr
  %118 = call ptr addrspace(1) %117(ptr %116, i64 10), !dbg !15
  store ptr addrspace(1) %118, ptr %1
  br label %121
119:
  %120 = call ptr addrspace(1) %23(i64 10), !dbg !16
  store ptr addrspace(1) %120, ptr %1
  br label %121
121:
  br label %107
122:
  %123 = bitcast ptr %19 to ptr
  %124 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %123, i32 0, i32 3
  %125 = load ptr, ptr %24
  %126 = call ptr addrspace(1) %125(ptr %23, ptr %102, i64 1, i1 1, ptr %124), !dbg !20
  store ptr addrspace(1) %126, ptr %1
  br label %131
127:
  %128 = addrspacecast ptr addrspace(1) null to ptr
  %129 = load ptr, ptr %24
  %130 = call ptr addrspace(1) %129(ptr %23, ptr %102, i64 1, i1 0, ptr %128), !dbg !21
  store ptr addrspace(1) %130, ptr %1
  br label %131
131:
  br label %107
132:
  %133 = load ptr addrspace(1), ptr %f
  %134 = call i1 @_bal_function_is_closure(ptr addrspace(1) %133), !dbg !28
  %135 = call i1 @llvm.expect.i1(i1 %134, i1 0)
  br i1 %135, label %153, label %158
136:
  %137 = and i64 72057594037927935, 10
  %138 = or i64 2449958197289549824, %137
  %139 = getelementptr i8, ptr addrspace(1) null, i64 %138
  %140 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %139), !dbg !31
  %141 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !32
  %142 = getelementptr inbounds ptr addrspace(1), ptr %141, i64 0
  store ptr addrspace(1) %140, ptr %142
  %143 = load ptr addrspace(1), ptr %f
  %144 = call i1 @_bal_function_is_closure(ptr addrspace(1) %143), !dbg !33
  %145 = call i1 @llvm.expect.i1(i1 %144, i1 0)
  br i1 %145, label %161, label %166
146:
  %147 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %147, ptr %j
  %148 = load ptr addrspace(1), ptr %j
  %149 = addrspacecast ptr addrspace(1) %148 to ptr
  %150 = ptrtoint ptr %149 to i64
  %151 = and i64 %150, 2233785415175766016
  %152 = icmp eq i64 %151, 144115188075855872
  br i1 %152, label %65, label %79
153:
  %154 = bitcast ptr %56 to ptr
  %155 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %154, i32 0, i32 3
  %156 = bitcast ptr %60 to ptr
  %157 = call ptr addrspace(1) %156(ptr %155, i64 10), !dbg !29
  store ptr addrspace(1) %157, ptr %6
  br label %160
158:
  %159 = call ptr addrspace(1) %60(i64 10), !dbg !30
  store ptr addrspace(1) %159, ptr %6
  br label %160
160:
  br label %146
161:
  %162 = bitcast ptr %56 to ptr
  %163 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %162, i32 0, i32 3
  %164 = load ptr, ptr %61
  %165 = call ptr addrspace(1) %164(ptr %60, ptr %141, i64 1, i1 1, ptr %163), !dbg !34
  store ptr addrspace(1) %165, ptr %6
  br label %170
166:
  %167 = addrspacecast ptr addrspace(1) null to ptr
  %168 = load ptr, ptr %61
  %169 = call ptr addrspace(1) %168(ptr %60, ptr %141, i64 1, i1 0, ptr %167), !dbg !35
  store ptr addrspace(1) %169, ptr %6
  br label %170
170:
  br label %146
}
define internal void @_B_foo(i64 %0) !dbg !7 {
  %i = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %19, label %7
7:
  store i64 %0, ptr %i
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !44
  %9 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 3
  %10 = load ptr addrspace(1), ptr addrspace(1) %9, align 8
  %11 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %12 = load i64, ptr %i
  %13 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %12), !dbg !45
  %14 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 0
  store ptr addrspace(1) %13, ptr addrspace(1) %14
  %15 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 1
  store i64 1, ptr addrspace(1) %15
  %16 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %17 = getelementptr i8, ptr addrspace(1) %16, i64 864691128455135236
  store ptr addrspace(1) %17, ptr %2
  %18 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %18), !dbg !46
  store ptr addrspace(1) null, ptr %3
  ret void
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !42
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !43
  unreachable
}
define internal i64 @_B_bar(i64 %0) !dbg !9 {
  %i = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %i
  %8 = load i64, ptr %i
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !49
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 6916), !dbg !47
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !48
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 7169), !dbg !47
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign27-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 27, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 4, column: 16, scope: !5)
!13 = !DILocation(line: 5, column: 8, scope: !5)
!14 = !DILocation(line: 6, column: 13, scope: !5)
!15 = !DILocation(line: 6, column: 13, scope: !5)
!16 = !DILocation(line: 6, column: 13, scope: !5)
!17 = !DILocation(line: 6, column: 13, scope: !5)
!18 = !DILocation(line: 6, column: 13, scope: !5)
!19 = !DILocation(line: 6, column: 13, scope: !5)
!20 = !DILocation(line: 6, column: 13, scope: !5)
!21 = !DILocation(line: 6, column: 13, scope: !5)
!22 = !DILocation(line: 7, column: 10, scope: !5)
!23 = !DILocation(line: 11, column: 19, scope: !5)
!24 = !DILocation(line: 11, column: 8, scope: !5)
!25 = !DILocation(line: 8, column: 19, scope: !5)
!26 = !DILocation(line: 8, column: 8, scope: !5)
!27 = !DILocation(line: 13, column: 6, scope: !5)
!28 = !DILocation(line: 14, column: 13, scope: !5)
!29 = !DILocation(line: 14, column: 13, scope: !5)
!30 = !DILocation(line: 14, column: 13, scope: !5)
!31 = !DILocation(line: 14, column: 13, scope: !5)
!32 = !DILocation(line: 14, column: 13, scope: !5)
!33 = !DILocation(line: 14, column: 13, scope: !5)
!34 = !DILocation(line: 14, column: 13, scope: !5)
!35 = !DILocation(line: 14, column: 13, scope: !5)
!36 = !DILocation(line: 19, column: 19, scope: !5)
!37 = !DILocation(line: 19, column: 8, scope: !5)
!38 = !DILocation(line: 20, column: 4, scope: !5)
!39 = !DILocation(line: 16, column: 19, scope: !5)
!40 = !DILocation(line: 16, column: 19, scope: !5)
!41 = !DILocation(line: 16, column: 8, scope: !5)
!42 = !DILocation(line: 0, column: 0, scope: !7)
!43 = !DILocation(line: 23, column: 9, scope: !7)
!44 = !DILocation(line: 24, column: 15, scope: !7)
!45 = !DILocation(line: 24, column: 15, scope: !7)
!46 = !DILocation(line: 24, column: 4, scope: !7)
!47 = !DILocation(line: 0, column: 0, scope: !9)
!48 = !DILocation(line: 27, column: 9, scope: !9)
!49 = !DILocation(line: 29, column: 0, scope: !9)
