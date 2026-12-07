@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang6stringlength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %x = alloca ptr addrspace(1)
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %y = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %x.1 = alloca i64
  %x.2 = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %g = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %76, label %13
13:
  %14 = and i64 72057594037927935, 1
  %15 = or i64 2449958197289549824, %14
  %16 = getelementptr i8, ptr addrspace(1) null, i64 %15
  store ptr addrspace(1) %16, ptr %x
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431789428), ptr addrspace(1) %y
  %17 = load ptr addrspace(1), ptr %x
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = ptrtoint ptr %18 to i64
  %20 = and i64 %19, 2233785415175766016
  %21 = icmp eq i64 %20, 144115188075855872
  br i1 %21, label %22, label %49
22:
  %23 = load ptr addrspace(1), ptr %x
  %24 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %23), !dbg !14
  store i64 %24, ptr %x.1
  %25 = load i64, ptr %x.1
  %26 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !15
  %27 = addrspacecast ptr addrspace(1) %26 to ptr
  %28 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %27, i32 0, i32 3
  %29 = getelementptr inbounds {i64}, ptr %28, i32 0, i32 0
  store i64 %25, ptr %29
  %30 = bitcast ptr @_Bi04root0 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %27, i32 0, i32 0
  store ptr %30, ptr %31
  %32 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %27, i32 0, i32 1
  store ptr @.anonFunction1, ptr %32
  %33 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %27, i32 0, i32 2
  store i64 1, ptr %33
  %34 = addrspacecast ptr %27 to ptr addrspace(1)
  %35 = getelementptr i8, ptr addrspace(1) %34, i64 648518346341351429
  store ptr addrspace(1) %35, ptr %2
  %36 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %36, ptr %f
  %37 = load ptr addrspace(1), ptr %f
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = bitcast ptr %39 to ptr
  %41 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 0
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr, ptr %43
  %45 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %42, i32 0, i32 1
  %46 = load ptr addrspace(1), ptr %f
  %47 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %46, i64 4)
  %48 = icmp ne ptr addrspace(1) %47, null
  br i1 %48, label %78, label %82
49:
  %50 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %50, ptr %x.2
  br label %51
51:
  %52 = load ptr addrspace(1), ptr addrspace(1) %y
  %53 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !28
  %54 = addrspacecast ptr addrspace(1) %53 to ptr
  %55 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %54, i32 0, i32 3
  %56 = getelementptr inbounds {ptr addrspace(1)}, ptr %55, i32 0, i32 0
  store ptr addrspace(1) %52, ptr %56
  %57 = bitcast ptr @_Bi04root0 to ptr
  %58 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %54, i32 0, i32 0
  store ptr %57, ptr %58
  %59 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %54, i32 0, i32 1
  store ptr @.anonFunction2, ptr %59
  %60 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %54, i32 0, i32 2
  store i64 1, ptr %60
  %61 = addrspacecast ptr %54 to ptr addrspace(1)
  %62 = getelementptr i8, ptr addrspace(1) %61, i64 648518346341351429
  store ptr addrspace(1) %62, ptr %6
  %63 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %63, ptr %g
  %64 = load ptr addrspace(1), ptr %g
  %65 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 72057594037927928)
  %66 = addrspacecast ptr addrspace(1) %65 to ptr
  %67 = bitcast ptr %66 to ptr
  %68 = getelementptr inbounds {ptr, ptr}, ptr %67, i32 0, i32 0
  %69 = load ptr, ptr %68
  %70 = getelementptr inbounds {ptr, ptr}, ptr %67, i32 0, i32 1
  %71 = load ptr, ptr %70
  %72 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %69, i32 0, i32 1
  %73 = load ptr addrspace(1), ptr %g
  %74 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %73, i64 4)
  %75 = icmp ne ptr addrspace(1) %74, null
  br i1 %75, label %119, label %123
76:
  %77 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %77), !dbg !13
  unreachable
78:
  %79 = load ptr addrspace(1), ptr %f
  %80 = call i1 @_bal_function_is_closure(ptr addrspace(1) %79), !dbg !16
  %81 = call i1 @llvm.expect.i1(i1 %80, i1 0)
  br i1 %81, label %99, label %104
82:
  %83 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !19
  %84 = load ptr addrspace(1), ptr %f
  %85 = call i1 @_bal_function_is_closure(ptr addrspace(1) %84), !dbg !20
  %86 = call i1 @llvm.expect.i1(i1 %85, i1 0)
  br i1 %86, label %107, label %113
87:
  %88 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %89 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %88, i64 0, i32 3
  %90 = load ptr addrspace(1), ptr addrspace(1) %89, align 8
  %91 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %92 = load i64, ptr %3
  %93 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %92), !dbg !26
  %94 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %91, i64 0, i64 0
  store ptr addrspace(1) %93, ptr addrspace(1) %94
  %95 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %88, i64 0, i32 1
  store i64 1, ptr addrspace(1) %95
  %96 = bitcast ptr addrspace(1) %88 to ptr addrspace(1)
  %97 = getelementptr i8, ptr addrspace(1) %96, i64 864691128455135236
  store ptr addrspace(1) %97, ptr %4
  %98 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %98), !dbg !27
  store ptr addrspace(1) null, ptr %5
  br label %51
99:
  %100 = bitcast ptr %40 to ptr
  %101 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %100, i32 0, i32 3
  %102 = bitcast ptr %44 to ptr
  %103 = call i64 %102(ptr %101), !dbg !17
  store i64 %103, ptr %3
  br label %106
104:
  %105 = call i64 %44(), !dbg !18
  store i64 %105, ptr %3
  br label %106
106:
  br label %87
107:
  %108 = bitcast ptr %40 to ptr
  %109 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %108, i32 0, i32 3
  %110 = load ptr, ptr %45
  %111 = call ptr addrspace(1) %110(ptr %44, ptr %83, i64 0, i1 1, ptr %109), !dbg !21
  %112 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %111), !dbg !22
  store i64 %112, ptr %3
  br label %118
113:
  %114 = addrspacecast ptr addrspace(1) null to ptr
  %115 = load ptr, ptr %45
  %116 = call ptr addrspace(1) %115(ptr %44, ptr %83, i64 0, i1 0, ptr %114), !dbg !23
  %117 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %116), !dbg !24
  store i64 %117, ptr %3
  br label %118
118:
  br label %87
119:
  %120 = load ptr addrspace(1), ptr %g
  %121 = call i1 @_bal_function_is_closure(ptr addrspace(1) %120), !dbg !29
  %122 = call i1 @llvm.expect.i1(i1 %121, i1 0)
  br i1 %122, label %140, label %145
123:
  %124 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !32
  %125 = load ptr addrspace(1), ptr %g
  %126 = call i1 @_bal_function_is_closure(ptr addrspace(1) %125), !dbg !33
  %127 = call i1 @llvm.expect.i1(i1 %126, i1 0)
  br i1 %127, label %148, label %154
128:
  %129 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !38
  %130 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %129, i64 0, i32 3
  %131 = load ptr addrspace(1), ptr addrspace(1) %130, align 8
  %132 = bitcast ptr addrspace(1) %131 to ptr addrspace(1)
  %133 = load i64, ptr %7
  %134 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %133), !dbg !39
  %135 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %132, i64 0, i64 0
  store ptr addrspace(1) %134, ptr addrspace(1) %135
  %136 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %129, i64 0, i32 1
  store i64 1, ptr addrspace(1) %136
  %137 = bitcast ptr addrspace(1) %129 to ptr addrspace(1)
  %138 = getelementptr i8, ptr addrspace(1) %137, i64 864691128455135236
  store ptr addrspace(1) %138, ptr %8
  %139 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %139), !dbg !40
  store ptr addrspace(1) null, ptr %9
  ret void
140:
  %141 = bitcast ptr %67 to ptr
  %142 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %141, i32 0, i32 3
  %143 = bitcast ptr %71 to ptr
  %144 = call i64 %143(ptr %142), !dbg !30
  store i64 %144, ptr %7
  br label %147
145:
  %146 = call i64 %71(), !dbg !31
  store i64 %146, ptr %7
  br label %147
147:
  br label %128
148:
  %149 = bitcast ptr %67 to ptr
  %150 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %149, i32 0, i32 3
  %151 = load ptr, ptr %72
  %152 = call ptr addrspace(1) %151(ptr %71, ptr %124, i64 0, i1 1, ptr %150), !dbg !34
  %153 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %152), !dbg !35
  store i64 %153, ptr %7
  br label %159
154:
  %155 = addrspacecast ptr addrspace(1) null to ptr
  %156 = load ptr, ptr %72
  %157 = call ptr addrspace(1) %156(ptr %71, ptr %124, i64 0, i1 0, ptr %155), !dbg !36
  %158 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %157), !dbg !37
  store i64 %158, ptr %7
  br label %159
159:
  br label %128
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0) !dbg !7 {
  %x = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %9, label %5
5:
  %6 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %7 = load i64, ptr addrspace(1) %6
  store i64 %7, ptr %x
  %8 = load i64, ptr %x
  ret i64 %8
9:
  %10 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !41
  call void @_bal_panic(ptr addrspace(1) %10), !dbg !42
  unreachable
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0) !dbg !9 {
  %y = alloca ptr addrspace(1)
  %y.1 = alloca ptr addrspace(1)
  %y.2 = alloca i64
  %2 = alloca i64
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %22, label %6
6:
  %7 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %8 = load ptr addrspace(1), ptr addrspace(1) %7
  store ptr addrspace(1) %8, ptr %y
  %9 = load ptr addrspace(1), ptr %y
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = ptrtoint ptr %10 to i64
  %12 = and i64 %11, 2233785415175766016
  %13 = icmp eq i64 %12, 360287970189639680
  br i1 %13, label %14, label %19
14:
  %15 = load ptr addrspace(1), ptr %y
  store ptr addrspace(1) %15, ptr %y.1
  %16 = load ptr addrspace(1), ptr %y.1
  %17 = call i64 @_Bb0m4lang6stringlength(ptr addrspace(1) %16), !dbg !46
  store i64 %17, ptr %2
  %18 = load i64, ptr %2
  ret i64 %18
19:
  %20 = load ptr addrspace(1), ptr %y
  %21 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %20), !dbg !45
  store i64 %21, ptr %y.2
  ret i64 0
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !43
  call void @_bal_panic(ptr addrspace(1) %23), !dbg !44
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowFinal-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 3, column: 16, scope: !5)
!14 = !DILocation(line: 11, column: 5, scope: !5)
!15 = !DILocation(line: 7, column: 36, scope: !5)
!16 = !DILocation(line: 10, column: 19, scope: !5)
!17 = !DILocation(line: 10, column: 19, scope: !5)
!18 = !DILocation(line: 10, column: 19, scope: !5)
!19 = !DILocation(line: 10, column: 19, scope: !5)
!20 = !DILocation(line: 10, column: 19, scope: !5)
!21 = !DILocation(line: 10, column: 19, scope: !5)
!22 = !DILocation(line: 10, column: 19, scope: !5)
!23 = !DILocation(line: 10, column: 19, scope: !5)
!24 = !DILocation(line: 10, column: 19, scope: !5)
!25 = !DILocation(line: 10, column: 19, scope: !5)
!26 = !DILocation(line: 10, column: 19, scope: !5)
!27 = !DILocation(line: 10, column: 8, scope: !5)
!28 = !DILocation(line: 12, column: 32, scope: !5)
!29 = !DILocation(line: 18, column: 15, scope: !5)
!30 = !DILocation(line: 18, column: 15, scope: !5)
!31 = !DILocation(line: 18, column: 15, scope: !5)
!32 = !DILocation(line: 18, column: 15, scope: !5)
!33 = !DILocation(line: 18, column: 15, scope: !5)
!34 = !DILocation(line: 18, column: 15, scope: !5)
!35 = !DILocation(line: 18, column: 15, scope: !5)
!36 = !DILocation(line: 18, column: 15, scope: !5)
!37 = !DILocation(line: 18, column: 15, scope: !5)
!38 = !DILocation(line: 18, column: 15, scope: !5)
!39 = !DILocation(line: 18, column: 15, scope: !5)
!40 = !DILocation(line: 18, column: 4, scope: !5)
!41 = !DILocation(line: 0, column: 0, scope: !7)
!42 = !DILocation(line: 7, column: 36, scope: !7)
!43 = !DILocation(line: 0, column: 0, scope: !9)
!44 = !DILocation(line: 12, column: 32, scope: !9)
!45 = !DILocation(line: 13, column: 13, scope: !9)
!46 = !DILocation(line: 14, column: 21, scope: !9)
