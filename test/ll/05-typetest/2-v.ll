@_bal_stack_guard = external global ptr
@.str1 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 21, i16 21, [28 x i8] c"this is a long string\00\00\00\00\00\00\00"}, align 8
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Be04root3 = external constant i32
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Be04root4 = external constant i32
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_structure_exactify(ptr addrspace(1) readonly, ptr readonly)
define void @_B04rootmain() !dbg !5 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %list = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %mapping = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %45, label %14
14:
  %15 = and i64 72057594037927935, 1
  %16 = or i64 2449958197289549824, %15
  %17 = getelementptr i8, ptr addrspace(1) null, i64 %16
  call void @_B_p(ptr addrspace(1) %17), !dbg !11
  store ptr addrspace(1) null, ptr %1
  %18 = zext i1 0 to i64
  %19 = or i64 %18, 72057594037927936
  %20 = getelementptr i8, ptr addrspace(1) null, i64 %19
  call void @_B_p(ptr addrspace(1) %20), !dbg !12
  store ptr addrspace(1) null, ptr %2
  call void @_B_p(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187952490046824)), !dbg !13
  store ptr addrspace(1) null, ptr %3
  call void @_B_p(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str1 to ptr) to ptr addrspace(1)), i64 360287970189639680)), !dbg !14
  store ptr addrspace(1) null, ptr %4
  %21 = call ptr addrspace(1) @_bal_int_to_tagged(i64 9223372036854775807), !dbg !15
  call void @_B_p(ptr addrspace(1) %21), !dbg !16
  store ptr addrspace(1) null, ptr %5
  %22 = call ptr addrspace(1) @_bal_int_to_tagged(i64 -9223372036854775807), !dbg !17
  call void @_B_p(ptr addrspace(1) %22), !dbg !18
  store ptr addrspace(1) null, ptr %6
  %23 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !19
  %24 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 3
  %25 = load ptr addrspace(1), ptr addrspace(1) %24, align 8
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = and i64 72057594037927935, 1
  %28 = or i64 2449958197289549824, %27
  %29 = getelementptr i8, ptr addrspace(1) null, i64 %28
  %30 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %26, i64 0, i64 0
  store ptr addrspace(1) %29, ptr addrspace(1) %30
  %31 = and i64 72057594037927935, 2
  %32 = or i64 2449958197289549824, %31
  %33 = getelementptr i8, ptr addrspace(1) null, i64 %32
  %34 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %26, i64 0, i64 1
  store ptr addrspace(1) %33, ptr addrspace(1) %34
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 1
  store i64 2, ptr addrspace(1) %35
  %36 = bitcast ptr addrspace(1) %23 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 864691128455135236
  store ptr addrspace(1) %37, ptr %7
  %38 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %38, ptr %list
  %39 = load ptr addrspace(1), ptr %list
  %40 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %39), !dbg !20
  call void @_B_p(ptr addrspace(1) %40), !dbg !21
  store ptr addrspace(1) null, ptr %8
  %41 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 0), !dbg !22
  store ptr addrspace(1) %41, ptr %9
  %42 = load ptr addrspace(1), ptr %9
  store ptr addrspace(1) %42, ptr %mapping
  %43 = load ptr addrspace(1), ptr %mapping
  %44 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %43), !dbg !23
  call void @_B_p(ptr addrspace(1) %44), !dbg !24
  store ptr addrspace(1) null, ptr %10
  ret void
45:
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %46), !dbg !10
  unreachable
}
define internal void @_B_p(ptr addrspace(1) %0) !dbg !7 {
  %v = alloca ptr addrspace(1)
  %v.1 = alloca i1
  %v.2 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %v.3 = alloca i64
  %v.4 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %v.5 = alloca ptr addrspace(1)
  %v.6 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %v.7 = alloca ptr addrspace(1)
  %v.8 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %v.9 = alloca ptr addrspace(1)
  %v.10 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %111, label %15
15:
  store ptr addrspace(1) %0, ptr %v
  %16 = load ptr addrspace(1), ptr %v
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = ptrtoint ptr %17 to i64
  %19 = and i64 %18, 2233785415175766016
  %20 = icmp eq i64 %19, 72057594037927936
  br i1 %20, label %21, label %35
21:
  %22 = load ptr addrspace(1), ptr %v
  %23 = addrspacecast ptr addrspace(1) %22 to ptr
  %24 = ptrtoint ptr %23 to i64
  %25 = trunc i64 %24 to i1
  store i1 %25, ptr %v.1
  %26 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !27
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %28 = load ptr addrspace(1), ptr addrspace(1) %27, align 8
  %29 = bitcast ptr addrspace(1) %28 to ptr addrspace(1)
  %30 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %29, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2697200315080339298), ptr addrspace(1) %30
  %31 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  store i64 1, ptr addrspace(1) %31
  %32 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %33 = getelementptr i8, ptr addrspace(1) %32, i64 864691128455135236
  store ptr addrspace(1) %33, ptr %2
  %34 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %34), !dbg !28
  store ptr addrspace(1) null, ptr %3
  br label %37
35:
  %36 = load ptr addrspace(1), ptr %v
  store ptr addrspace(1) %36, ptr %v.2
  br label %37
37:
  %38 = load ptr addrspace(1), ptr %v
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = ptrtoint ptr %39 to i64
  %41 = and i64 %40, 2233785415175766016
  %42 = icmp eq i64 %41, 144115188075855872
  br i1 %42, label %43, label %55
43:
  %44 = load ptr addrspace(1), ptr %v
  %45 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %44), !dbg !29
  store i64 %45, ptr %v.3
  %46 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !30
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %48 = load ptr addrspace(1), ptr addrspace(1) %47, align 8
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %49, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432114793), ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %4
  %54 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !31
  store ptr addrspace(1) null, ptr %5
  br label %57
55:
  %56 = load ptr addrspace(1), ptr %v
  store ptr addrspace(1) %56, ptr %v.4
  br label %57
57:
  %58 = load ptr addrspace(1), ptr %v
  %59 = addrspacecast ptr addrspace(1) %58 to ptr
  %60 = ptrtoint ptr %59 to i64
  %61 = and i64 %60, 2233785415175766016
  %62 = icmp eq i64 %61, 360287970189639680
  br i1 %62, label %63, label %74
63:
  %64 = load ptr addrspace(1), ptr %v
  store ptr addrspace(1) %64, ptr %v.5
  %65 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !32
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 3
  %67 = load ptr addrspace(1), ptr addrspace(1) %66, align 8
  %68 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %69 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %68, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738020822377722995), ptr addrspace(1) %69
  %70 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 1
  store i64 1, ptr addrspace(1) %70
  %71 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %72 = getelementptr i8, ptr addrspace(1) %71, i64 864691128455135236
  store ptr addrspace(1) %72, ptr %6
  %73 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %73), !dbg !33
  store ptr addrspace(1) null, ptr %7
  br label %76
74:
  %75 = load ptr addrspace(1), ptr %v
  store ptr addrspace(1) %75, ptr %v.6
  br label %76
76:
  %77 = load ptr addrspace(1), ptr %v
  %78 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %77), !dbg !34
  br i1 %78, label %79, label %91
79:
  %80 = load ptr addrspace(1), ptr %v
  %81 = call ptr addrspace(1) @_bal_structure_exactify(ptr addrspace(1) %80, ptr @_Be04root3), !dbg !35
  store ptr addrspace(1) %81, ptr %v.7
  %82 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !36
  %83 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %82, i64 0, i32 3
  %84 = load ptr addrspace(1), ptr addrspace(1) %83, align 8
  %85 = bitcast ptr addrspace(1) %84 to ptr addrspace(1)
  %86 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %85, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187995255566945), ptr addrspace(1) %86
  %87 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %82, i64 0, i32 1
  store i64 1, ptr addrspace(1) %87
  %88 = bitcast ptr addrspace(1) %82 to ptr addrspace(1)
  %89 = getelementptr i8, ptr addrspace(1) %88, i64 864691128455135236
  store ptr addrspace(1) %89, ptr %8
  %90 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %90), !dbg !37
  store ptr addrspace(1) null, ptr %9
  br label %93
91:
  %92 = load ptr addrspace(1), ptr %v
  store ptr addrspace(1) %92, ptr %v.8
  br label %93
93:
  %94 = load ptr addrspace(1), ptr %v
  %95 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %94), !dbg !38
  br i1 %95, label %96, label %108
96:
  %97 = load ptr addrspace(1), ptr %v
  %98 = call ptr addrspace(1) @_bal_structure_exactify(ptr addrspace(1) %97, ptr @_Be04root4), !dbg !39
  store ptr addrspace(1) %98, ptr %v.9
  %99 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !40
  %100 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %99, i64 0, i32 3
  %101 = load ptr addrspace(1), ptr addrspace(1) %100, align 8
  %102 = bitcast ptr addrspace(1) %101 to ptr addrspace(1)
  %103 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %102, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431849325), ptr addrspace(1) %103
  %104 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %99, i64 0, i32 1
  store i64 1, ptr addrspace(1) %104
  %105 = bitcast ptr addrspace(1) %99 to ptr addrspace(1)
  %106 = getelementptr i8, ptr addrspace(1) %105, i64 864691128455135236
  store ptr addrspace(1) %106, ptr %10
  %107 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %107), !dbg !41
  store ptr addrspace(1) null, ptr %11
  br label %110
108:
  %109 = load ptr addrspace(1), ptr %v
  store ptr addrspace(1) %109, ptr %v.10
  br label %110
110:
  ret void
111:
  %112 = call ptr addrspace(1) @_bal_panic_construct(i64 4356), !dbg !25
  call void @_bal_panic(ptr addrspace(1) %112), !dbg !26
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/05-typetest/2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"p", linkageName:"_B_p", scope: !1, file: !1, line: 17, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 4, scope: !5)
!12 = !DILocation(line: 6, column: 4, scope: !5)
!13 = !DILocation(line: 7, column: 4, scope: !5)
!14 = !DILocation(line: 8, column: 4, scope: !5)
!15 = !DILocation(line: 9, column: 4, scope: !5)
!16 = !DILocation(line: 9, column: 4, scope: !5)
!17 = !DILocation(line: 10, column: 4, scope: !5)
!18 = !DILocation(line: 10, column: 4, scope: !5)
!19 = !DILocation(line: 11, column: 17, scope: !5)
!20 = !DILocation(line: 12, column: 4, scope: !5)
!21 = !DILocation(line: 12, column: 4, scope: !5)
!22 = !DILocation(line: 13, column: 23, scope: !5)
!23 = !DILocation(line: 14, column: 4, scope: !5)
!24 = !DILocation(line: 14, column: 4, scope: !5)
!25 = !DILocation(line: 0, column: 0, scope: !7)
!26 = !DILocation(line: 17, column: 9, scope: !7)
!27 = !DILocation(line: 19, column: 19, scope: !7)
!28 = !DILocation(line: 19, column: 8, scope: !7)
!29 = !DILocation(line: 23, column: 5, scope: !7)
!30 = !DILocation(line: 22, column: 19, scope: !7)
!31 = !DILocation(line: 22, column: 8, scope: !7)
!32 = !DILocation(line: 25, column: 19, scope: !7)
!33 = !DILocation(line: 25, column: 8, scope: !7)
!34 = !DILocation(line: 27, column: 9, scope: !7)
!35 = !DILocation(line: 29, column: 5, scope: !7)
!36 = !DILocation(line: 28, column: 19, scope: !7)
!37 = !DILocation(line: 28, column: 8, scope: !7)
!38 = !DILocation(line: 30, column: 9, scope: !7)
!39 = !DILocation(line: 32, column: 5, scope: !7)
!40 = !DILocation(line: 31, column: 19, scope: !7)
!41 = !DILocation(line: 31, column: 8, scope: !7)
