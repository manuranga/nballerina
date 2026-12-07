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
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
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
  %y.1 = alloca ptr addrspace(1)
  %y.2 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %94, label %16
16:
  %17 = and i64 72057594037927935, 1
  %18 = or i64 2449958197289549824, %17
  %19 = getelementptr i8, ptr addrspace(1) null, i64 %18
  store ptr addrspace(1) %19, ptr %x
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431789428), ptr addrspace(1) %y
  %20 = load ptr addrspace(1), ptr %x
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = ptrtoint ptr %21 to i64
  %23 = and i64 %22, 2233785415175766016
  %24 = icmp eq i64 %23, 144115188075855872
  br i1 %24, label %25, label %52
25:
  %26 = load ptr addrspace(1), ptr %x
  %27 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %26), !dbg !14
  store i64 %27, ptr %x.1
  %28 = load i64, ptr %x.1
  %29 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !15
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %30, i32 0, i32 3
  %32 = getelementptr inbounds {i64}, ptr %31, i32 0, i32 0
  store i64 %28, ptr %32
  %33 = bitcast ptr @_Bi04root0 to ptr
  %34 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %30, i32 0, i32 0
  store ptr %33, ptr %34
  %35 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %30, i32 0, i32 1
  store ptr @.anonFunction1, ptr %35
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %30, i32 0, i32 2
  store i64 1, ptr %36
  %37 = addrspacecast ptr %30 to ptr addrspace(1)
  %38 = getelementptr i8, ptr addrspace(1) %37, i64 648518346341351429
  store ptr addrspace(1) %38, ptr %2
  %39 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %39, ptr %f
  %40 = load ptr addrspace(1), ptr %f
  %41 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %40, i64 72057594037927928)
  %42 = addrspacecast ptr addrspace(1) %41 to ptr
  %43 = bitcast ptr %42 to ptr
  %44 = getelementptr inbounds {ptr, ptr}, ptr %43, i32 0, i32 0
  %45 = load ptr, ptr %44
  %46 = getelementptr inbounds {ptr, ptr}, ptr %43, i32 0, i32 1
  %47 = load ptr, ptr %46
  %48 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %45, i32 0, i32 1
  %49 = load ptr addrspace(1), ptr %f
  %50 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %49, i64 4)
  %51 = icmp ne ptr addrspace(1) %50, null
  br i1 %51, label %96, label %100
52:
  %53 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %53, ptr %x.2
  br label %54
54:
  %55 = load ptr addrspace(1), ptr addrspace(1) %y
  %56 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !28
  %57 = addrspacecast ptr addrspace(1) %56 to ptr
  %58 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %57, i32 0, i32 3
  %59 = getelementptr inbounds {ptr addrspace(1)}, ptr %58, i32 0, i32 0
  store ptr addrspace(1) %55, ptr %59
  %60 = bitcast ptr @_Bi04root0 to ptr
  %61 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %57, i32 0, i32 0
  store ptr %60, ptr %61
  %62 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %57, i32 0, i32 1
  store ptr @.anonFunction2, ptr %62
  %63 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %57, i32 0, i32 2
  store i64 1, ptr %63
  %64 = addrspacecast ptr %57 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 648518346341351429
  store ptr addrspace(1) %65, ptr %6
  %66 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %66, ptr %g
  %67 = load ptr addrspace(1), ptr addrspace(1) %y
  %68 = addrspacecast ptr addrspace(1) %67 to ptr
  %69 = ptrtoint ptr %68 to i64
  %70 = and i64 %69, 2233785415175766016
  %71 = icmp eq i64 %70, 360287970189639680
  br i1 %71, label %72, label %88
72:
  %73 = load ptr addrspace(1), ptr addrspace(1) %y
  store ptr addrspace(1) %73, ptr %y.1
  %74 = load ptr addrspace(1), ptr %y.1
  %75 = call i64 @_Bb0m4lang6stringlength(ptr addrspace(1) %74), !dbg !30
  store i64 %75, ptr %7
  %76 = load ptr addrspace(1), ptr %g
  %77 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %76, i64 72057594037927928)
  %78 = addrspacecast ptr addrspace(1) %77 to ptr
  %79 = bitcast ptr %78 to ptr
  %80 = getelementptr inbounds {ptr, ptr}, ptr %79, i32 0, i32 0
  %81 = load ptr, ptr %80
  %82 = getelementptr inbounds {ptr, ptr}, ptr %79, i32 0, i32 1
  %83 = load ptr, ptr %82
  %84 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %81, i32 0, i32 1
  %85 = load ptr addrspace(1), ptr %g
  %86 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %85, i64 4)
  %87 = icmp ne ptr addrspace(1) %86, null
  br i1 %87, label %137, label %141
88:
  %89 = load ptr addrspace(1), ptr addrspace(1) %y
  %90 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %89), !dbg !29
  store i64 %90, ptr %y.2
  br label %91
91:
  ret void
92:
  %93 = load ptr addrspace(1), ptr %12
  call void @_bal_panic(ptr addrspace(1) %93), !dbg !43
  unreachable
94:
  %95 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %95), !dbg !13
  unreachable
96:
  %97 = load ptr addrspace(1), ptr %f
  %98 = call i1 @_bal_function_is_closure(ptr addrspace(1) %97), !dbg !16
  %99 = call i1 @llvm.expect.i1(i1 %98, i1 0)
  br i1 %99, label %117, label %122
100:
  %101 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !19
  %102 = load ptr addrspace(1), ptr %f
  %103 = call i1 @_bal_function_is_closure(ptr addrspace(1) %102), !dbg !20
  %104 = call i1 @llvm.expect.i1(i1 %103, i1 0)
  br i1 %104, label %125, label %131
105:
  %106 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %107 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %106, i64 0, i32 3
  %108 = load ptr addrspace(1), ptr addrspace(1) %107, align 8
  %109 = bitcast ptr addrspace(1) %108 to ptr addrspace(1)
  %110 = load i64, ptr %3
  %111 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %110), !dbg !26
  %112 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %109, i64 0, i64 0
  store ptr addrspace(1) %111, ptr addrspace(1) %112
  %113 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %106, i64 0, i32 1
  store i64 1, ptr addrspace(1) %113
  %114 = bitcast ptr addrspace(1) %106 to ptr addrspace(1)
  %115 = getelementptr i8, ptr addrspace(1) %114, i64 864691128455135236
  store ptr addrspace(1) %115, ptr %4
  %116 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %116), !dbg !27
  store ptr addrspace(1) null, ptr %5
  br label %54
117:
  %118 = bitcast ptr %43 to ptr
  %119 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %118, i32 0, i32 3
  %120 = bitcast ptr %47 to ptr
  %121 = call i64 %120(ptr %119), !dbg !17
  store i64 %121, ptr %3
  br label %124
122:
  %123 = call i64 %47(), !dbg !18
  store i64 %123, ptr %3
  br label %124
124:
  br label %105
125:
  %126 = bitcast ptr %43 to ptr
  %127 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %126, i32 0, i32 3
  %128 = load ptr, ptr %48
  %129 = call ptr addrspace(1) %128(ptr %47, ptr %101, i64 0, i1 1, ptr %127), !dbg !21
  %130 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %129), !dbg !22
  store i64 %130, ptr %3
  br label %136
131:
  %132 = addrspacecast ptr addrspace(1) null to ptr
  %133 = load ptr, ptr %48
  %134 = call ptr addrspace(1) %133(ptr %47, ptr %101, i64 0, i1 0, ptr %132), !dbg !23
  %135 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %134), !dbg !24
  store i64 %135, ptr %3
  br label %136
136:
  br label %105
137:
  %138 = load ptr addrspace(1), ptr %g
  %139 = call i1 @_bal_function_is_closure(ptr addrspace(1) %138), !dbg !31
  %140 = call i1 @llvm.expect.i1(i1 %139, i1 0)
  br i1 %140, label %151, label %156
141:
  %142 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !34
  %143 = load ptr addrspace(1), ptr %g
  %144 = call i1 @_bal_function_is_closure(ptr addrspace(1) %143), !dbg !35
  %145 = call i1 @llvm.expect.i1(i1 %144, i1 0)
  br i1 %145, label %159, label %165
146:
  %147 = load i64, ptr %7
  %148 = load i64, ptr %8
  %149 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %147, i64 %148)
  %150 = extractvalue {i64, i1} %149, 1
  br i1 %150, label %184, label %171
151:
  %152 = bitcast ptr %79 to ptr
  %153 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %152, i32 0, i32 3
  %154 = bitcast ptr %83 to ptr
  %155 = call i64 %154(ptr %153), !dbg !32
  store i64 %155, ptr %8
  br label %158
156:
  %157 = call i64 %83(), !dbg !33
  store i64 %157, ptr %8
  br label %158
158:
  br label %146
159:
  %160 = bitcast ptr %79 to ptr
  %161 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %160, i32 0, i32 3
  %162 = load ptr, ptr %84
  %163 = call ptr addrspace(1) %162(ptr %83, ptr %142, i64 0, i1 1, ptr %161), !dbg !36
  %164 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %163), !dbg !37
  store i64 %164, ptr %8
  br label %170
165:
  %166 = addrspacecast ptr addrspace(1) null to ptr
  %167 = load ptr, ptr %84
  %168 = call ptr addrspace(1) %167(ptr %83, ptr %142, i64 0, i1 0, ptr %166), !dbg !38
  %169 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %168), !dbg !39
  store i64 %169, ptr %8
  br label %170
170:
  br label %146
171:
  %172 = extractvalue {i64, i1} %149, 0
  store i64 %172, ptr %9
  %173 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %174 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %173, i64 0, i32 3
  %175 = load ptr addrspace(1), ptr addrspace(1) %174, align 8
  %176 = bitcast ptr addrspace(1) %175 to ptr addrspace(1)
  %177 = load i64, ptr %9
  %178 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %177), !dbg !41
  %179 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %176, i64 0, i64 0
  store ptr addrspace(1) %178, ptr addrspace(1) %179
  %180 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %173, i64 0, i32 1
  store i64 1, ptr addrspace(1) %180
  %181 = bitcast ptr addrspace(1) %173 to ptr addrspace(1)
  %182 = getelementptr i8, ptr addrspace(1) %181, i64 864691128455135236
  store ptr addrspace(1) %182, ptr %10
  %183 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %183), !dbg !42
  store ptr addrspace(1) null, ptr %11
  br label %91
184:
  %185 = call ptr addrspace(1) @_bal_panic_construct(i64 4865), !dbg !12
  store ptr addrspace(1) %185, ptr %12
  br label %92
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
  %10 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %10), !dbg !45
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
  %17 = call i64 @_Bb0m4lang6stringlength(ptr addrspace(1) %16), !dbg !49
  store i64 %17, ptr %2
  %18 = load i64, ptr %2
  ret i64 %18
19:
  %20 = load ptr addrspace(1), ptr %y
  %21 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %20), !dbg !48
  store i64 %21, ptr %y.2
  ret i64 0
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %23), !dbg !47
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/narrowUnassigned-v.bal", directory:".")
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
!29 = !DILocation(line: 18, column: 9, scope: !5)
!30 = !DILocation(line: 19, column: 21, scope: !5)
!31 = !DILocation(line: 19, column: 32, scope: !5)
!32 = !DILocation(line: 19, column: 32, scope: !5)
!33 = !DILocation(line: 19, column: 32, scope: !5)
!34 = !DILocation(line: 19, column: 32, scope: !5)
!35 = !DILocation(line: 19, column: 32, scope: !5)
!36 = !DILocation(line: 19, column: 32, scope: !5)
!37 = !DILocation(line: 19, column: 32, scope: !5)
!38 = !DILocation(line: 19, column: 32, scope: !5)
!39 = !DILocation(line: 19, column: 32, scope: !5)
!40 = !DILocation(line: 19, column: 19, scope: !5)
!41 = !DILocation(line: 19, column: 19, scope: !5)
!42 = !DILocation(line: 19, column: 8, scope: !5)
!43 = !DILocation(line: 21, column: 0, scope: !5)
!44 = !DILocation(line: 0, column: 0, scope: !7)
!45 = !DILocation(line: 7, column: 36, scope: !7)
!46 = !DILocation(line: 0, column: 0, scope: !9)
!47 = !DILocation(line: 12, column: 32, scope: !9)
!48 = !DILocation(line: 13, column: 13, scope: !9)
!49 = !DILocation(line: 14, column: 21, scope: !9)
