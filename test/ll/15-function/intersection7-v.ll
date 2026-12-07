@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %fx = alloca ptr addrspace(1)
  %r1 = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %r2 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %34, label %14
14:
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %15, ptr %fx
  %16 = load ptr addrspace(1), ptr %fx
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 72057594037927928)
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = bitcast ptr %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 0
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr, ptr %22
  %24 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %21, i32 0, i32 1
  %25 = and i64 72057594037927935, 1
  %26 = or i64 2449958197289549824, %25
  %27 = getelementptr i8, ptr addrspace(1) null, i64 %26
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %27), !dbg !14
  %29 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !15
  %30 = getelementptr inbounds ptr addrspace(1), ptr %29, i64 0
  store ptr addrspace(1) %28, ptr %30
  %31 = load ptr addrspace(1), ptr %fx
  %32 = call i1 @_bal_function_is_closure(ptr addrspace(1) %31), !dbg !16
  %33 = call i1 @llvm.expect.i1(i1 %32, i1 0)
  br i1 %33, label %36, label %42
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !12
  unreachable
36:
  %37 = bitcast ptr %19 to ptr
  %38 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %37, i32 0, i32 3
  %39 = load ptr, ptr %24
  %40 = call ptr addrspace(1) %39(ptr %23, ptr %29, i64 1, i1 1, ptr %38), !dbg !17
  %41 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %40), !dbg !18
  store i64 %41, ptr %1
  br label %47
42:
  %43 = addrspacecast ptr addrspace(1) null to ptr
  %44 = load ptr, ptr %24
  %45 = call ptr addrspace(1) %44(ptr %23, ptr %29, i64 1, i1 0, ptr %43), !dbg !19
  %46 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %45), !dbg !20
  store i64 %46, ptr %1
  br label %47
47:
  %48 = load i64, ptr %1
  store i64 %48, ptr %r1
  %49 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !21
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = load i64, ptr %r1
  %54 = and i64 72057594037927935, %53
  %55 = or i64 2449958197289549824, %54
  %56 = getelementptr i8, ptr addrspace(1) null, i64 %55
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %52, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %2
  %61 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !22
  store ptr addrspace(1) null, ptr %3
  %62 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !23
  store ptr addrspace(1) %62, ptr %fx
  %63 = load ptr addrspace(1), ptr %fx
  %64 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %63, i64 72057594037927928)
  %65 = addrspacecast ptr addrspace(1) %64 to ptr
  %66 = bitcast ptr %65 to ptr
  %67 = getelementptr inbounds {ptr, ptr}, ptr %66, i32 0, i32 0
  %68 = load ptr, ptr %67
  %69 = getelementptr inbounds {ptr, ptr}, ptr %66, i32 0, i32 1
  %70 = load ptr, ptr %69
  %71 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %68, i32 0, i32 1
  %72 = and i64 72057594037927935, 1
  %73 = or i64 2449958197289549824, %72
  %74 = getelementptr i8, ptr addrspace(1) null, i64 %73
  %75 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %74), !dbg !24
  %76 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !25
  %77 = getelementptr inbounds ptr addrspace(1), ptr %76, i64 0
  store ptr addrspace(1) %75, ptr %77
  %78 = load ptr addrspace(1), ptr %fx
  %79 = call i1 @_bal_function_is_closure(ptr addrspace(1) %78), !dbg !26
  %80 = call i1 @llvm.expect.i1(i1 %79, i1 0)
  br i1 %80, label %81, label %87
81:
  %82 = bitcast ptr %66 to ptr
  %83 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %82, i32 0, i32 3
  %84 = load ptr, ptr %71
  %85 = call ptr addrspace(1) %84(ptr %70, ptr %76, i64 1, i1 1, ptr %83), !dbg !27
  %86 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %85), !dbg !28
  store i64 %86, ptr %4
  br label %92
87:
  %88 = addrspacecast ptr addrspace(1) null to ptr
  %89 = load ptr, ptr %71
  %90 = call ptr addrspace(1) %89(ptr %70, ptr %76, i64 1, i1 0, ptr %88), !dbg !29
  %91 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %90), !dbg !30
  store i64 %91, ptr %4
  br label %92
92:
  %93 = load i64, ptr %4
  store i64 %93, ptr %r1
  %94 = load ptr addrspace(1), ptr %fx
  %95 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %94, i64 72057594037927928)
  %96 = addrspacecast ptr addrspace(1) %95 to ptr
  %97 = bitcast ptr %96 to ptr
  %98 = getelementptr inbounds {ptr, ptr}, ptr %97, i32 0, i32 0
  %99 = load ptr, ptr %98
  %100 = getelementptr inbounds {ptr, ptr}, ptr %97, i32 0, i32 1
  %101 = load ptr, ptr %100
  %102 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %99, i32 0, i32 1
  %103 = load i64, ptr %r1
  %104 = and i64 72057594037927935, %103
  %105 = or i64 2449958197289549824, %104
  %106 = getelementptr i8, ptr addrspace(1) null, i64 %105
  %107 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %106), !dbg !31
  %108 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !32
  %109 = getelementptr inbounds ptr addrspace(1), ptr %108, i64 0
  store ptr addrspace(1) %107, ptr %109
  %110 = load ptr addrspace(1), ptr %fx
  %111 = call i1 @_bal_function_is_closure(ptr addrspace(1) %110), !dbg !33
  %112 = call i1 @llvm.expect.i1(i1 %111, i1 0)
  br i1 %112, label %113, label %119
113:
  %114 = bitcast ptr %97 to ptr
  %115 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %114, i32 0, i32 3
  %116 = load ptr, ptr %102
  %117 = call ptr addrspace(1) %116(ptr %101, ptr %108, i64 1, i1 1, ptr %115), !dbg !34
  %118 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %117), !dbg !35
  store i64 %118, ptr %5
  br label %124
119:
  %120 = addrspacecast ptr addrspace(1) null to ptr
  %121 = load ptr, ptr %102
  %122 = call ptr addrspace(1) %121(ptr %101, ptr %108, i64 1, i1 0, ptr %120), !dbg !36
  %123 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %122), !dbg !37
  store i64 %123, ptr %5
  br label %124
124:
  %125 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !38
  %126 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %125, i64 0, i32 3
  %127 = load ptr addrspace(1), ptr addrspace(1) %126, align 8
  %128 = bitcast ptr addrspace(1) %127 to ptr addrspace(1)
  %129 = load i64, ptr %5
  %130 = and i64 72057594037927935, %129
  %131 = or i64 2449958197289549824, %130
  %132 = getelementptr i8, ptr addrspace(1) null, i64 %131
  %133 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %128, i64 0, i64 0
  store ptr addrspace(1) %132, ptr addrspace(1) %133
  %134 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %125, i64 0, i32 1
  store i64 1, ptr addrspace(1) %134
  %135 = bitcast ptr addrspace(1) %125 to ptr addrspace(1)
  %136 = getelementptr i8, ptr addrspace(1) %135, i64 864691128455135236
  store ptr addrspace(1) %136, ptr %6
  %137 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %137), !dbg !39
  store ptr addrspace(1) null, ptr %7
  %138 = load ptr addrspace(1), ptr %fx
  %139 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %138, i64 72057594037927928)
  %140 = addrspacecast ptr addrspace(1) %139 to ptr
  %141 = bitcast ptr %140 to ptr
  %142 = getelementptr inbounds {ptr, ptr}, ptr %141, i32 0, i32 0
  %143 = load ptr, ptr %142
  %144 = getelementptr inbounds {ptr, ptr}, ptr %141, i32 0, i32 1
  %145 = load ptr, ptr %144
  %146 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %143, i32 0, i32 1
  %147 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441220961)), !dbg !40
  %148 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !41
  %149 = getelementptr inbounds ptr addrspace(1), ptr %148, i64 0
  store ptr addrspace(1) %147, ptr %149
  %150 = load ptr addrspace(1), ptr %fx
  %151 = call i1 @_bal_function_is_closure(ptr addrspace(1) %150), !dbg !42
  %152 = call i1 @llvm.expect.i1(i1 %151, i1 0)
  br i1 %152, label %153, label %159
153:
  %154 = bitcast ptr %141 to ptr
  %155 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %154, i32 0, i32 3
  %156 = load ptr, ptr %146
  %157 = call ptr addrspace(1) %156(ptr %145, ptr %148, i64 1, i1 1, ptr %155), !dbg !43
  %158 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %157), !dbg !44
  store i64 %158, ptr %8
  br label %164
159:
  %160 = addrspacecast ptr addrspace(1) null to ptr
  %161 = load ptr, ptr %146
  %162 = call ptr addrspace(1) %161(ptr %145, ptr %148, i64 1, i1 0, ptr %160), !dbg !45
  %163 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %162), !dbg !46
  store i64 %163, ptr %8
  br label %164
164:
  %165 = load i64, ptr %8
  store i64 %165, ptr %r2
  %166 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !47
  %167 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %166, i64 0, i32 3
  %168 = load ptr addrspace(1), ptr addrspace(1) %167, align 8
  %169 = bitcast ptr addrspace(1) %168 to ptr addrspace(1)
  %170 = load i64, ptr %r2
  %171 = and i64 72057594037927935, %170
  %172 = or i64 2449958197289549824, %171
  %173 = getelementptr i8, ptr addrspace(1) null, i64 %172
  %174 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %169, i64 0, i64 0
  store ptr addrspace(1) %173, ptr addrspace(1) %174
  %175 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %166, i64 0, i32 1
  store i64 1, ptr addrspace(1) %175
  %176 = bitcast ptr addrspace(1) %166 to ptr addrspace(1)
  %177 = getelementptr i8, ptr addrspace(1) %176, i64 864691128455135236
  store ptr addrspace(1) %177, ptr %9
  %178 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %178), !dbg !48
  store ptr addrspace(1) null, ptr %10
  ret void
}
define internal i64 @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %a = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store ptr addrspace(1) %0, ptr %a
  ret i64 2
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 4612), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !50
  unreachable
}
define internal i64 @_B_bar(ptr addrspace(1) %0) !dbg !9 {
  %a = alloca ptr addrspace(1)
  %a.1 = alloca i64
  %a.2 = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %16, label %5
5:
  store ptr addrspace(1) %0, ptr %a
  %6 = load ptr addrspace(1), ptr %a
  %7 = addrspacecast ptr addrspace(1) %6 to ptr
  %8 = ptrtoint ptr %7 to i64
  %9 = and i64 %8, 2233785415175766016
  %10 = icmp eq i64 %9, 144115188075855872
  br i1 %10, label %11, label %14
11:
  %12 = load ptr addrspace(1), ptr %a
  %13 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %12), !dbg !53
  store i64 %13, ptr %a.1
  ret i64 2
14:
  %15 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %15, ptr %a.2
  ret i64 3
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !51
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !52
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection7-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 18, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 7, column: 16, scope: !5)
!13 = !DILocation(line: 8, column: 10, scope: !5)
!14 = !DILocation(line: 9, column: 15, scope: !5)
!15 = !DILocation(line: 9, column: 15, scope: !5)
!16 = !DILocation(line: 9, column: 15, scope: !5)
!17 = !DILocation(line: 9, column: 15, scope: !5)
!18 = !DILocation(line: 9, column: 15, scope: !5)
!19 = !DILocation(line: 9, column: 15, scope: !5)
!20 = !DILocation(line: 9, column: 15, scope: !5)
!21 = !DILocation(line: 10, column: 15, scope: !5)
!22 = !DILocation(line: 10, column: 4, scope: !5)
!23 = !DILocation(line: 11, column: 7, scope: !5)
!24 = !DILocation(line: 12, column: 9, scope: !5)
!25 = !DILocation(line: 12, column: 9, scope: !5)
!26 = !DILocation(line: 12, column: 9, scope: !5)
!27 = !DILocation(line: 12, column: 9, scope: !5)
!28 = !DILocation(line: 12, column: 9, scope: !5)
!29 = !DILocation(line: 12, column: 9, scope: !5)
!30 = !DILocation(line: 12, column: 9, scope: !5)
!31 = !DILocation(line: 13, column: 15, scope: !5)
!32 = !DILocation(line: 13, column: 15, scope: !5)
!33 = !DILocation(line: 13, column: 15, scope: !5)
!34 = !DILocation(line: 13, column: 15, scope: !5)
!35 = !DILocation(line: 13, column: 15, scope: !5)
!36 = !DILocation(line: 13, column: 15, scope: !5)
!37 = !DILocation(line: 13, column: 15, scope: !5)
!38 = !DILocation(line: 13, column: 15, scope: !5)
!39 = !DILocation(line: 13, column: 4, scope: !5)
!40 = !DILocation(line: 14, column: 15, scope: !5)
!41 = !DILocation(line: 14, column: 15, scope: !5)
!42 = !DILocation(line: 14, column: 15, scope: !5)
!43 = !DILocation(line: 14, column: 15, scope: !5)
!44 = !DILocation(line: 14, column: 15, scope: !5)
!45 = !DILocation(line: 14, column: 15, scope: !5)
!46 = !DILocation(line: 14, column: 15, scope: !5)
!47 = !DILocation(line: 15, column: 15, scope: !5)
!48 = !DILocation(line: 15, column: 4, scope: !5)
!49 = !DILocation(line: 0, column: 0, scope: !7)
!50 = !DILocation(line: 18, column: 9, scope: !7)
!51 = !DILocation(line: 0, column: 0, scope: !9)
!52 = !DILocation(line: 22, column: 9, scope: !9)
!53 = !DILocation(line: 26, column: 4, scope: !9)
