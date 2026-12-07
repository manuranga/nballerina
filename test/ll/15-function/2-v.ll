@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @.anonFunction3}, align 8
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @.anonFunction4}, align 8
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
declare ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) readonly, i64)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f1 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %r = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %f2 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %28, label %13
13:
  %14 = call ptr addrspace(1) @_B_lambdaReturn(), !dbg !17
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %15, ptr %f1
  %16 = load ptr addrspace(1), ptr %f1
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 72057594037927928)
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = bitcast ptr %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 0
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr, ptr %22
  %24 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %21, i32 0, i32 1
  %25 = load ptr addrspace(1), ptr %f1
  %26 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 4)
  %27 = icmp ne ptr addrspace(1) %26, null
  br i1 %27, label %30, label %34
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !16
  unreachable
30:
  %31 = load ptr addrspace(1), ptr %f1
  %32 = call i1 @_bal_function_is_closure(ptr addrspace(1) %31), !dbg !18
  %33 = call i1 @llvm.expect.i1(i1 %32, i1 0)
  br i1 %33, label %79, label %84
34:
  %35 = and i64 72057594037927935, 1
  %36 = or i64 2449958197289549824, %35
  %37 = getelementptr i8, ptr addrspace(1) null, i64 %36
  %38 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %37), !dbg !21
  %39 = and i64 72057594037927935, 2
  %40 = or i64 2449958197289549824, %39
  %41 = getelementptr i8, ptr addrspace(1) null, i64 %40
  %42 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %41), !dbg !22
  %43 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !23
  %44 = getelementptr inbounds ptr addrspace(1), ptr %43, i64 0
  store ptr addrspace(1) %38, ptr %44
  %45 = getelementptr inbounds ptr addrspace(1), ptr %43, i64 1
  store ptr addrspace(1) %42, ptr %45
  %46 = load ptr addrspace(1), ptr %f1
  %47 = call i1 @_bal_function_is_closure(ptr addrspace(1) %46), !dbg !24
  %48 = call i1 @llvm.expect.i1(i1 %47, i1 0)
  br i1 %48, label %87, label %93
49:
  %50 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !29
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 3
  %52 = load ptr addrspace(1), ptr addrspace(1) %51, align 8
  %53 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %54 = load i64, ptr %2
  %55 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %54), !dbg !30
  %56 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %53, i64 0, i64 0
  store ptr addrspace(1) %55, ptr addrspace(1) %56
  %57 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 1
  store i64 1, ptr addrspace(1) %57
  %58 = bitcast ptr addrspace(1) %50 to ptr addrspace(1)
  %59 = getelementptr i8, ptr addrspace(1) %58, i64 864691128455135236
  store ptr addrspace(1) %59, ptr %3
  %60 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %60), !dbg !31
  store ptr addrspace(1) null, ptr %4
  %61 = call ptr addrspace(1) @_B_lambdaStruct(), !dbg !32
  store ptr addrspace(1) %61, ptr %5
  %62 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %62, ptr %r
  %63 = load ptr addrspace(1), ptr %r
  %64 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %63, i64 2), !dbg !33
  %65 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %63, ptr addrspace(1) %64), !dbg !34
  store ptr addrspace(1) %65, ptr %6
  %66 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %66, ptr %f2
  %67 = load ptr addrspace(1), ptr %f2
  %68 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %67, i64 72057594037927928)
  %69 = addrspacecast ptr addrspace(1) %68 to ptr
  %70 = bitcast ptr %69 to ptr
  %71 = getelementptr inbounds {ptr, ptr}, ptr %70, i32 0, i32 0
  %72 = load ptr, ptr %71
  %73 = getelementptr inbounds {ptr, ptr}, ptr %70, i32 0, i32 1
  %74 = load ptr, ptr %73
  %75 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %72, i32 0, i32 1
  %76 = load ptr addrspace(1), ptr %f2
  %77 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %76, i64 4)
  %78 = icmp ne ptr addrspace(1) %77, null
  br i1 %78, label %99, label %103
79:
  %80 = bitcast ptr %19 to ptr
  %81 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %80, i32 0, i32 3
  %82 = bitcast ptr %23 to ptr
  %83 = call i64 %82(ptr %81, i64 1, i64 2), !dbg !19
  store i64 %83, ptr %2
  br label %86
84:
  %85 = call i64 %23(i64 1, i64 2), !dbg !20
  store i64 %85, ptr %2
  br label %86
86:
  br label %49
87:
  %88 = bitcast ptr %19 to ptr
  %89 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %88, i32 0, i32 3
  %90 = load ptr, ptr %24
  %91 = call ptr addrspace(1) %90(ptr %23, ptr %43, i64 2, i1 1, ptr %89), !dbg !25
  %92 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %91), !dbg !26
  store i64 %92, ptr %2
  br label %98
93:
  %94 = addrspacecast ptr addrspace(1) null to ptr
  %95 = load ptr, ptr %24
  %96 = call ptr addrspace(1) %95(ptr %23, ptr %43, i64 2, i1 0, ptr %94), !dbg !27
  %97 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %96), !dbg !28
  store i64 %97, ptr %2
  br label %98
98:
  br label %49
99:
  %100 = load ptr addrspace(1), ptr %f2
  %101 = call i1 @_bal_function_is_closure(ptr addrspace(1) %100), !dbg !35
  %102 = call i1 @llvm.expect.i1(i1 %101, i1 0)
  br i1 %102, label %130, label %135
103:
  %104 = and i64 72057594037927935, 1
  %105 = or i64 2449958197289549824, %104
  %106 = getelementptr i8, ptr addrspace(1) null, i64 %105
  %107 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %106), !dbg !38
  %108 = and i64 72057594037927935, 2
  %109 = or i64 2449958197289549824, %108
  %110 = getelementptr i8, ptr addrspace(1) null, i64 %109
  %111 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %110), !dbg !39
  %112 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !40
  %113 = getelementptr inbounds ptr addrspace(1), ptr %112, i64 0
  store ptr addrspace(1) %107, ptr %113
  %114 = getelementptr inbounds ptr addrspace(1), ptr %112, i64 1
  store ptr addrspace(1) %111, ptr %114
  %115 = load ptr addrspace(1), ptr %f2
  %116 = call i1 @_bal_function_is_closure(ptr addrspace(1) %115), !dbg !41
  %117 = call i1 @llvm.expect.i1(i1 %116, i1 0)
  br i1 %117, label %138, label %144
118:
  %119 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !46
  %120 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %119, i64 0, i32 3
  %121 = load ptr addrspace(1), ptr addrspace(1) %120, align 8
  %122 = bitcast ptr addrspace(1) %121 to ptr addrspace(1)
  %123 = load i64, ptr %7
  %124 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %123), !dbg !47
  %125 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %122, i64 0, i64 0
  store ptr addrspace(1) %124, ptr addrspace(1) %125
  %126 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %119, i64 0, i32 1
  store i64 1, ptr addrspace(1) %126
  %127 = bitcast ptr addrspace(1) %119 to ptr addrspace(1)
  %128 = getelementptr i8, ptr addrspace(1) %127, i64 864691128455135236
  store ptr addrspace(1) %128, ptr %8
  %129 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %129), !dbg !48
  store ptr addrspace(1) null, ptr %9
  ret void
130:
  %131 = bitcast ptr %70 to ptr
  %132 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %131, i32 0, i32 3
  %133 = bitcast ptr %74 to ptr
  %134 = call i64 %133(ptr %132, i64 1, i64 2), !dbg !36
  store i64 %134, ptr %7
  br label %137
135:
  %136 = call i64 %74(i64 1, i64 2), !dbg !37
  store i64 %136, ptr %7
  br label %137
137:
  br label %118
138:
  %139 = bitcast ptr %70 to ptr
  %140 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %139, i32 0, i32 3
  %141 = load ptr, ptr %75
  %142 = call ptr addrspace(1) %141(ptr %74, ptr %112, i64 2, i1 1, ptr %140), !dbg !42
  %143 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %142), !dbg !43
  store i64 %143, ptr %7
  br label %149
144:
  %145 = addrspacecast ptr addrspace(1) null to ptr
  %146 = load ptr, ptr %75
  %147 = call ptr addrspace(1) %146(ptr %74, ptr %112, i64 2, i1 0, ptr %145), !dbg !44
  %148 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %147), !dbg !45
  store i64 %148, ptr %7
  br label %149
149:
  br label %118
}
define internal ptr addrspace(1) @_B_lambdaReturn() !dbg !7 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !50
  unreachable
}
define internal ptr addrspace(1) @_B_lambdaStruct() !dbg !9 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %14, label %5
5:
  %6 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root2, i64 3), !dbg !53
  %7 = and i64 72057594037927935, 1
  %8 = or i64 2449958197289549824, %7
  %9 = getelementptr i8, ptr addrspace(1) null, i64 %8
  call void @_bal_mapping_init_member(ptr addrspace(1) %6, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %9), !dbg !54
  %10 = and i64 72057594037927935, 2
  %11 = or i64 2449958197289549824, %10
  %12 = getelementptr i8, ptr addrspace(1) null, i64 %11
  call void @_bal_mapping_init_member(ptr addrspace(1) %6, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %12), !dbg !55
  call void @_bal_mapping_init_member(ptr addrspace(1) %6, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261414), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !56
  store ptr addrspace(1) %6, ptr %1
  %13 = load ptr addrspace(1), ptr %1
  ret ptr addrspace(1) %13
14:
  %15 = call ptr addrspace(1) @_bal_panic_construct(i64 6404), !dbg !51
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !52
  unreachable
}
define internal i64 @.anonFunction3(i64 %0, i64 %1) !dbg !11 {
  %a = alloca i64
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %9 = load i64, ptr %a
  %10 = load i64, ptr %b
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !59
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 5124), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !58
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 5377), !dbg !57
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @.anonFunction4(i64 %0, i64 %1) !dbg !13 {
  %a = alloca i64
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %9 = load i64, ptr %a
  %10 = load i64, ptr %b
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !62
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 6916), !dbg !60
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !61
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 7169), !dbg !60
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"lambdaReturn", linkageName:"_B_lambdaReturn", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"lambdaStruct", linkageName:"_B_lambdaStruct", scope: !1, file: !1, line: 25, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 20, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:".anonFunction4", linkageName:".anonFunction4", scope: !1, file: !1, line: 27, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 10, column: 16, scope: !5)
!17 = !DILocation(line: 11, column: 11, scope: !5)
!18 = !DILocation(line: 12, column: 15, scope: !5)
!19 = !DILocation(line: 12, column: 15, scope: !5)
!20 = !DILocation(line: 12, column: 15, scope: !5)
!21 = !DILocation(line: 12, column: 15, scope: !5)
!22 = !DILocation(line: 12, column: 15, scope: !5)
!23 = !DILocation(line: 12, column: 15, scope: !5)
!24 = !DILocation(line: 12, column: 15, scope: !5)
!25 = !DILocation(line: 12, column: 15, scope: !5)
!26 = !DILocation(line: 12, column: 15, scope: !5)
!27 = !DILocation(line: 12, column: 15, scope: !5)
!28 = !DILocation(line: 12, column: 15, scope: !5)
!29 = !DILocation(line: 12, column: 15, scope: !5)
!30 = !DILocation(line: 12, column: 15, scope: !5)
!31 = !DILocation(line: 12, column: 4, scope: !5)
!32 = !DILocation(line: 13, column: 10, scope: !5)
!33 = !DILocation(line: 14, column: 12, scope: !5)
!34 = !DILocation(line: 14, column: 12, scope: !5)
!35 = !DILocation(line: 15, column: 15, scope: !5)
!36 = !DILocation(line: 15, column: 15, scope: !5)
!37 = !DILocation(line: 15, column: 15, scope: !5)
!38 = !DILocation(line: 15, column: 15, scope: !5)
!39 = !DILocation(line: 15, column: 15, scope: !5)
!40 = !DILocation(line: 15, column: 15, scope: !5)
!41 = !DILocation(line: 15, column: 15, scope: !5)
!42 = !DILocation(line: 15, column: 15, scope: !5)
!43 = !DILocation(line: 15, column: 15, scope: !5)
!44 = !DILocation(line: 15, column: 15, scope: !5)
!45 = !DILocation(line: 15, column: 15, scope: !5)
!46 = !DILocation(line: 15, column: 15, scope: !5)
!47 = !DILocation(line: 15, column: 15, scope: !5)
!48 = !DILocation(line: 15, column: 4, scope: !5)
!49 = !DILocation(line: 0, column: 0, scope: !7)
!50 = !DILocation(line: 19, column: 9, scope: !7)
!51 = !DILocation(line: 0, column: 0, scope: !9)
!52 = !DILocation(line: 25, column: 9, scope: !9)
!53 = !DILocation(line: 26, column: 11, scope: !9)
!54 = !DILocation(line: 26, column: 11, scope: !9)
!55 = !DILocation(line: 26, column: 11, scope: !9)
!56 = !DILocation(line: 26, column: 11, scope: !9)
!57 = !DILocation(line: 0, column: 0, scope: !11)
!58 = !DILocation(line: 20, column: 11, scope: !11)
!59 = !DILocation(line: 22, column: 4, scope: !11)
!60 = !DILocation(line: 0, column: 0, scope: !13)
!61 = !DILocation(line: 27, column: 16, scope: !13)
!62 = !DILocation(line: 29, column: 11, scope: !13)
