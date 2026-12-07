@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_negInc}, align 8
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_posInc}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %inc = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %27, label %12
12:
  %13 = call ptr addrspace(1) @_B_incFn(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432049520)), !dbg !15
  store ptr addrspace(1) %13, ptr %1
  %14 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %14, ptr %inc
  %15 = load ptr addrspace(1), ptr %inc
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr addrspace(1), ptr %inc
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 4)
  %26 = icmp ne ptr addrspace(1) %25, null
  br i1 %26, label %29, label %33
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !14
  unreachable
29:
  %30 = load ptr addrspace(1), ptr %inc
  %31 = call i1 @_bal_function_is_closure(ptr addrspace(1) %30), !dbg !16
  %32 = call i1 @llvm.expect.i1(i1 %31, i1 0)
  br i1 %32, label %69, label %74
33:
  %34 = and i64 72057594037927935, 1
  %35 = or i64 2449958197289549824, %34
  %36 = getelementptr i8, ptr addrspace(1) null, i64 %35
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %36), !dbg !19
  %38 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %39 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 0
  store ptr addrspace(1) %37, ptr %39
  %40 = load ptr addrspace(1), ptr %inc
  %41 = call i1 @_bal_function_is_closure(ptr addrspace(1) %40), !dbg !21
  %42 = call i1 @llvm.expect.i1(i1 %41, i1 0)
  br i1 %42, label %77, label %83
43:
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !26
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i64, ptr %2
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !27
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %3
  %54 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !28
  store ptr addrspace(1) null, ptr %4
  %55 = call ptr addrspace(1) @_B_incFn(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431260526)), !dbg !29
  store ptr addrspace(1) %55, ptr %5
  %56 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %56, ptr %inc
  %57 = load ptr addrspace(1), ptr %inc
  %58 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %57, i64 72057594037927928)
  %59 = addrspacecast ptr addrspace(1) %58 to ptr
  %60 = bitcast ptr %59 to ptr
  %61 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 0
  %62 = load ptr, ptr %61
  %63 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 1
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr addrspace(1), ptr %inc
  %67 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %66, i64 4)
  %68 = icmp ne ptr addrspace(1) %67, null
  br i1 %68, label %89, label %93
69:
  %70 = bitcast ptr %18 to ptr
  %71 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %70, i32 0, i32 3
  %72 = bitcast ptr %22 to ptr
  %73 = call i64 %72(ptr %71, i64 1), !dbg !17
  store i64 %73, ptr %2
  br label %76
74:
  %75 = call i64 %22(i64 1), !dbg !18
  store i64 %75, ptr %2
  br label %76
76:
  br label %43
77:
  %78 = bitcast ptr %18 to ptr
  %79 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %78, i32 0, i32 3
  %80 = load ptr, ptr %23
  %81 = call ptr addrspace(1) %80(ptr %22, ptr %38, i64 1, i1 1, ptr %79), !dbg !22
  %82 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %81), !dbg !23
  store i64 %82, ptr %2
  br label %88
83:
  %84 = addrspacecast ptr addrspace(1) null to ptr
  %85 = load ptr, ptr %23
  %86 = call ptr addrspace(1) %85(ptr %22, ptr %38, i64 1, i1 0, ptr %84), !dbg !24
  %87 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %86), !dbg !25
  store i64 %87, ptr %2
  br label %88
88:
  br label %43
89:
  %90 = load ptr addrspace(1), ptr %inc
  %91 = call i1 @_bal_function_is_closure(ptr addrspace(1) %90), !dbg !30
  %92 = call i1 @llvm.expect.i1(i1 %91, i1 0)
  br i1 %92, label %115, label %120
93:
  %94 = and i64 72057594037927935, 1
  %95 = or i64 2449958197289549824, %94
  %96 = getelementptr i8, ptr addrspace(1) null, i64 %95
  %97 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %96), !dbg !33
  %98 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !34
  %99 = getelementptr inbounds ptr addrspace(1), ptr %98, i64 0
  store ptr addrspace(1) %97, ptr %99
  %100 = load ptr addrspace(1), ptr %inc
  %101 = call i1 @_bal_function_is_closure(ptr addrspace(1) %100), !dbg !35
  %102 = call i1 @llvm.expect.i1(i1 %101, i1 0)
  br i1 %102, label %123, label %129
103:
  %104 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !40
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %104, i64 0, i32 3
  %106 = load ptr addrspace(1), ptr addrspace(1) %105, align 8
  %107 = bitcast ptr addrspace(1) %106 to ptr addrspace(1)
  %108 = load i64, ptr %6
  %109 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %108), !dbg !41
  %110 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %107, i64 0, i64 0
  store ptr addrspace(1) %109, ptr addrspace(1) %110
  %111 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %104, i64 0, i32 1
  store i64 1, ptr addrspace(1) %111
  %112 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %113 = getelementptr i8, ptr addrspace(1) %112, i64 864691128455135236
  store ptr addrspace(1) %113, ptr %7
  %114 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %114), !dbg !42
  store ptr addrspace(1) null, ptr %8
  ret void
115:
  %116 = bitcast ptr %60 to ptr
  %117 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %116, i32 0, i32 3
  %118 = bitcast ptr %64 to ptr
  %119 = call i64 %118(ptr %117, i64 1), !dbg !31
  store i64 %119, ptr %6
  br label %122
120:
  %121 = call i64 %64(i64 1), !dbg !32
  store i64 %121, ptr %6
  br label %122
122:
  br label %103
123:
  %124 = bitcast ptr %60 to ptr
  %125 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %124, i32 0, i32 3
  %126 = load ptr, ptr %65
  %127 = call ptr addrspace(1) %126(ptr %64, ptr %98, i64 1, i1 1, ptr %125), !dbg !36
  %128 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %127), !dbg !37
  store i64 %128, ptr %6
  br label %134
129:
  %130 = addrspacecast ptr addrspace(1) null to ptr
  %131 = load ptr, ptr %65
  %132 = call ptr addrspace(1) %131(ptr %64, ptr %98, i64 1, i1 0, ptr %130), !dbg !38
  %133 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %132), !dbg !39
  store i64 %133, ptr %6
  br label %134
134:
  br label %103
}
define internal ptr addrspace(1) @_B_incFn(ptr addrspace(1) %0) !dbg !7 {
  %kind = alloca ptr addrspace(1)
  %kind.1 = alloca ptr addrspace(1)
  %kind.2 = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %12, label %5
5:
  store ptr addrspace(1) %0, ptr %kind
  %6 = load ptr addrspace(1), ptr %kind
  %7 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %6), !dbg !45
  br i1 %7, label %8, label %10
8:
  %9 = load ptr addrspace(1), ptr %kind
  store ptr addrspace(1) %9, ptr %kind.1
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)
10:
  %11 = load ptr addrspace(1), ptr %kind
  store ptr addrspace(1) %11, ptr %kind.2
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !43
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !44
  unreachable
}
define internal i64 @_B_posInc(i64 %0) !dbg !9 {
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
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !47
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 5121), !dbg !46
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
define internal i64 @_B_negInc(i64 %0) !dbg !11 {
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
  %9 = call {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !51
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !50
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 6145), !dbg !49
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/return1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"incFn", linkageName:"_B_incFn", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"posInc", linkageName:"_B_posInc", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"negInc", linkageName:"_B_negInc", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 4, column: 16, scope: !5)
!15 = !DILocation(line: 5, column: 18, scope: !5)
!16 = !DILocation(line: 6, column: 15, scope: !5)
!17 = !DILocation(line: 6, column: 15, scope: !5)
!18 = !DILocation(line: 6, column: 15, scope: !5)
!19 = !DILocation(line: 6, column: 15, scope: !5)
!20 = !DILocation(line: 6, column: 15, scope: !5)
!21 = !DILocation(line: 6, column: 15, scope: !5)
!22 = !DILocation(line: 6, column: 15, scope: !5)
!23 = !DILocation(line: 6, column: 15, scope: !5)
!24 = !DILocation(line: 6, column: 15, scope: !5)
!25 = !DILocation(line: 6, column: 15, scope: !5)
!26 = !DILocation(line: 6, column: 15, scope: !5)
!27 = !DILocation(line: 6, column: 15, scope: !5)
!28 = !DILocation(line: 6, column: 4, scope: !5)
!29 = !DILocation(line: 7, column: 10, scope: !5)
!30 = !DILocation(line: 8, column: 15, scope: !5)
!31 = !DILocation(line: 8, column: 15, scope: !5)
!32 = !DILocation(line: 8, column: 15, scope: !5)
!33 = !DILocation(line: 8, column: 15, scope: !5)
!34 = !DILocation(line: 8, column: 15, scope: !5)
!35 = !DILocation(line: 8, column: 15, scope: !5)
!36 = !DILocation(line: 8, column: 15, scope: !5)
!37 = !DILocation(line: 8, column: 15, scope: !5)
!38 = !DILocation(line: 8, column: 15, scope: !5)
!39 = !DILocation(line: 8, column: 15, scope: !5)
!40 = !DILocation(line: 8, column: 15, scope: !5)
!41 = !DILocation(line: 8, column: 15, scope: !5)
!42 = !DILocation(line: 8, column: 4, scope: !5)
!43 = !DILocation(line: 0, column: 0, scope: !7)
!44 = !DILocation(line: 11, column: 9, scope: !7)
!45 = !DILocation(line: 12, column: 13, scope: !7)
!46 = !DILocation(line: 0, column: 0, scope: !9)
!47 = !DILocation(line: 19, column: 9, scope: !9)
!48 = !DILocation(line: 21, column: 0, scope: !9)
!49 = !DILocation(line: 0, column: 0, scope: !11)
!50 = !DILocation(line: 23, column: 9, scope: !11)
!51 = !DILocation(line: 25, column: 0, scope: !11)
