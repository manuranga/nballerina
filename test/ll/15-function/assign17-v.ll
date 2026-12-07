@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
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
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %x = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %fb = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %24, label %10
10:
  %11 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %11, ptr %f
  %12 = load ptr addrspace(1), ptr %f
  %13 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %12, i64 72057594037927928)
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = bitcast ptr %14 to ptr
  %16 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 0
  %17 = load ptr, ptr %16
  %18 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 1
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %17, i32 0, i32 1
  %21 = load ptr addrspace(1), ptr %f
  %22 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %21, i64 4)
  %23 = icmp ne ptr addrspace(1) %22, null
  br i1 %23, label %26, label %30
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %25), !dbg !10
  unreachable
26:
  %27 = load ptr addrspace(1), ptr %f
  %28 = call i1 @_bal_function_is_closure(ptr addrspace(1) %27), !dbg !12
  %29 = call i1 @llvm.expect.i1(i1 %28, i1 0)
  br i1 %29, label %71, label %76
30:
  %31 = and i64 72057594037927935, 1
  %32 = or i64 2449958197289549824, %31
  %33 = getelementptr i8, ptr addrspace(1) null, i64 %32
  %34 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %33), !dbg !15
  %35 = and i64 72057594037927935, 2
  %36 = or i64 2449958197289549824, %35
  %37 = getelementptr i8, ptr addrspace(1) null, i64 %36
  %38 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %37), !dbg !16
  %39 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !17
  %40 = getelementptr inbounds ptr addrspace(1), ptr %39, i64 0
  store ptr addrspace(1) %34, ptr %40
  %41 = getelementptr inbounds ptr addrspace(1), ptr %39, i64 1
  store ptr addrspace(1) %38, ptr %41
  %42 = load ptr addrspace(1), ptr %f
  %43 = call i1 @_bal_function_is_closure(ptr addrspace(1) %42), !dbg !18
  %44 = call i1 @llvm.expect.i1(i1 %43, i1 0)
  br i1 %44, label %79, label %85
45:
  %46 = load i64, ptr %1
  store i64 %46, ptr %x
  %47 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %48 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 3
  %49 = load ptr addrspace(1), ptr addrspace(1) %48, align 8
  %50 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %51 = load i64, ptr %x
  %52 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %51), !dbg !24
  %53 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %50, i64 0, i64 0
  store ptr addrspace(1) %52, ptr addrspace(1) %53
  %54 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 1
  store i64 1, ptr addrspace(1) %54
  %55 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %56 = getelementptr i8, ptr addrspace(1) %55, i64 864691128455135236
  store ptr addrspace(1) %56, ptr %2
  %57 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %57), !dbg !25
  store ptr addrspace(1) null, ptr %3
  %58 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !26
  store ptr addrspace(1) %58, ptr %fb
  %59 = load ptr addrspace(1), ptr %fb
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 72057594037927928)
  %61 = addrspacecast ptr addrspace(1) %60 to ptr
  %62 = bitcast ptr %61 to ptr
  %63 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 0
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr, ptr %65
  %67 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %64, i32 0, i32 1
  %68 = load ptr addrspace(1), ptr %fb
  %69 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %68, i64 4)
  %70 = icmp ne ptr addrspace(1) %69, null
  br i1 %70, label %91, label %95
71:
  %72 = bitcast ptr %15 to ptr
  %73 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %72, i32 0, i32 3
  %74 = bitcast ptr %19 to ptr
  %75 = call i64 %74(ptr %73, i64 1, i64 2), !dbg !13
  store i64 %75, ptr %1
  br label %78
76:
  %77 = call i64 %19(i64 1, i64 2), !dbg !14
  store i64 %77, ptr %1
  br label %78
78:
  br label %45
79:
  %80 = bitcast ptr %15 to ptr
  %81 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %80, i32 0, i32 3
  %82 = load ptr, ptr %20
  %83 = call ptr addrspace(1) %82(ptr %19, ptr %39, i64 2, i1 1, ptr %81), !dbg !19
  %84 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %83), !dbg !20
  store i64 %84, ptr %1
  br label %90
85:
  %86 = addrspacecast ptr addrspace(1) null to ptr
  %87 = load ptr, ptr %20
  %88 = call ptr addrspace(1) %87(ptr %19, ptr %39, i64 2, i1 0, ptr %86), !dbg !21
  %89 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %88), !dbg !22
  store i64 %89, ptr %1
  br label %90
90:
  br label %45
91:
  %92 = load ptr addrspace(1), ptr %fb
  %93 = call i1 @_bal_function_is_closure(ptr addrspace(1) %92), !dbg !27
  %94 = call i1 @llvm.expect.i1(i1 %93, i1 0)
  br i1 %94, label %122, label %127
95:
  %96 = and i64 72057594037927935, 8
  %97 = or i64 2449958197289549824, %96
  %98 = getelementptr i8, ptr addrspace(1) null, i64 %97
  %99 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %98), !dbg !30
  %100 = and i64 72057594037927935, 2
  %101 = or i64 2449958197289549824, %100
  %102 = getelementptr i8, ptr addrspace(1) null, i64 %101
  %103 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %102), !dbg !31
  %104 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !32
  %105 = getelementptr inbounds ptr addrspace(1), ptr %104, i64 0
  store ptr addrspace(1) %99, ptr %105
  %106 = getelementptr inbounds ptr addrspace(1), ptr %104, i64 1
  store ptr addrspace(1) %103, ptr %106
  %107 = load ptr addrspace(1), ptr %fb
  %108 = call i1 @_bal_function_is_closure(ptr addrspace(1) %107), !dbg !33
  %109 = call i1 @llvm.expect.i1(i1 %108, i1 0)
  br i1 %109, label %130, label %136
110:
  %111 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !38
  %112 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %111, i64 0, i32 3
  %113 = load ptr addrspace(1), ptr addrspace(1) %112, align 8
  %114 = bitcast ptr addrspace(1) %113 to ptr addrspace(1)
  %115 = load i64, ptr %4
  %116 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %115), !dbg !39
  %117 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %114, i64 0, i64 0
  store ptr addrspace(1) %116, ptr addrspace(1) %117
  %118 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %111, i64 0, i32 1
  store i64 1, ptr addrspace(1) %118
  %119 = bitcast ptr addrspace(1) %111 to ptr addrspace(1)
  %120 = getelementptr i8, ptr addrspace(1) %119, i64 864691128455135236
  store ptr addrspace(1) %120, ptr %5
  %121 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %121), !dbg !40
  store ptr addrspace(1) null, ptr %6
  ret void
122:
  %123 = bitcast ptr %62 to ptr
  %124 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %123, i32 0, i32 3
  %125 = bitcast ptr %66 to ptr
  %126 = call i64 %125(ptr %124, i64 8, i64 2), !dbg !28
  store i64 %126, ptr %4
  br label %129
127:
  %128 = call i64 %66(i64 8, i64 2), !dbg !29
  store i64 %128, ptr %4
  br label %129
129:
  br label %110
130:
  %131 = bitcast ptr %62 to ptr
  %132 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %131, i32 0, i32 3
  %133 = load ptr, ptr %67
  %134 = call ptr addrspace(1) %133(ptr %66, ptr %104, i64 2, i1 1, ptr %132), !dbg !34
  %135 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %134), !dbg !35
  store i64 %135, ptr %4
  br label %141
136:
  %137 = addrspacecast ptr addrspace(1) null to ptr
  %138 = load ptr, ptr %67
  %139 = call ptr addrspace(1) %138(ptr %66, ptr %104, i64 2, i1 0, ptr %137), !dbg !36
  %140 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %139), !dbg !37
  store i64 %140, ptr %4
  br label %141
141:
  br label %110
}
define internal i64 @_B_foo(i64 %0, i64 %1) !dbg !7 {
  %a = alloca i64
  %b = alloca i64
  %sum = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %16, label %9
9:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %10 = load i64, ptr %a
  %11 = load i64, ptr %b
  %12 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %10, i64 %11)
  %13 = extractvalue {i64, i1} %12, 1
  br i1 %13, label %25, label %18
14:
  %15 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !43
  unreachable
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 3332), !dbg !41
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !42
  unreachable
18:
  %19 = extractvalue {i64, i1} %12, 0
  store i64 %19, ptr %3
  %20 = load i64, ptr %3
  store i64 %20, ptr %sum
  %21 = load i64, ptr %sum
  %22 = icmp sle i64 0, %21
  %23 = icmp sge i64 255, %21
  %24 = and i1 %22, %23
  br i1 %24, label %27, label %29
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !41
  store ptr addrspace(1) %26, ptr %5
  br label %14
27:
  store i64 %21, ptr %4
  %28 = load i64, ptr %4
  ret i64 %28
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 3843), !dbg !41
  store ptr addrspace(1) %30, ptr %5
  br label %14
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign17-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 13, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 5, column: 16, scope: !5)
!11 = !DILocation(line: 6, column: 8, scope: !5)
!12 = !DILocation(line: 7, column: 12, scope: !5)
!13 = !DILocation(line: 7, column: 12, scope: !5)
!14 = !DILocation(line: 7, column: 12, scope: !5)
!15 = !DILocation(line: 7, column: 12, scope: !5)
!16 = !DILocation(line: 7, column: 12, scope: !5)
!17 = !DILocation(line: 7, column: 12, scope: !5)
!18 = !DILocation(line: 7, column: 12, scope: !5)
!19 = !DILocation(line: 7, column: 12, scope: !5)
!20 = !DILocation(line: 7, column: 12, scope: !5)
!21 = !DILocation(line: 7, column: 12, scope: !5)
!22 = !DILocation(line: 7, column: 12, scope: !5)
!23 = !DILocation(line: 8, column: 15, scope: !5)
!24 = !DILocation(line: 8, column: 15, scope: !5)
!25 = !DILocation(line: 8, column: 4, scope: !5)
!26 = !DILocation(line: 9, column: 10, scope: !5)
!27 = !DILocation(line: 10, column: 15, scope: !5)
!28 = !DILocation(line: 10, column: 15, scope: !5)
!29 = !DILocation(line: 10, column: 15, scope: !5)
!30 = !DILocation(line: 10, column: 15, scope: !5)
!31 = !DILocation(line: 10, column: 15, scope: !5)
!32 = !DILocation(line: 10, column: 15, scope: !5)
!33 = !DILocation(line: 10, column: 15, scope: !5)
!34 = !DILocation(line: 10, column: 15, scope: !5)
!35 = !DILocation(line: 10, column: 15, scope: !5)
!36 = !DILocation(line: 10, column: 15, scope: !5)
!37 = !DILocation(line: 10, column: 15, scope: !5)
!38 = !DILocation(line: 10, column: 15, scope: !5)
!39 = !DILocation(line: 10, column: 15, scope: !5)
!40 = !DILocation(line: 10, column: 4, scope: !5)
!41 = !DILocation(line: 0, column: 0, scope: !7)
!42 = !DILocation(line: 13, column: 9, scope: !7)
!43 = !DILocation(line: 16, column: 0, scope: !7)
