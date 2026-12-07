@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) readonly, ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %31, label %9
9:
  %10 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %10, ptr %f
  %11 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 1), !dbg !12
  %12 = and i64 72057594037927935, 1
  %13 = or i64 2449958197289549824, %12
  %14 = getelementptr i8, ptr addrspace(1) null, i64 %13
  call void @_bal_mapping_init_member(ptr addrspace(1) %11, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %14), !dbg !13
  store ptr addrspace(1) %11, ptr %1
  %15 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 1), !dbg !14
  %16 = and i64 72057594037927935, 2
  %17 = or i64 2449958197289549824, %16
  %18 = getelementptr i8, ptr addrspace(1) null, i64 %17
  call void @_bal_mapping_init_member(ptr addrspace(1) %15, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %18), !dbg !15
  store ptr addrspace(1) %15, ptr %2
  %19 = load ptr addrspace(1), ptr %f
  %20 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %19, i64 72057594037927928)
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = bitcast ptr %21 to ptr
  %23 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 0
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr, ptr %25
  %27 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %24, i32 0, i32 1
  %28 = load ptr addrspace(1), ptr %f
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 4)
  %30 = icmp ne ptr addrspace(1) %29, null
  br i1 %30, label %33, label %37
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !10
  unreachable
33:
  %34 = load ptr addrspace(1), ptr %f
  %35 = call i1 @_bal_function_is_closure(ptr addrspace(1) %34), !dbg !16
  %36 = call i1 @llvm.expect.i1(i1 %35, i1 0)
  br i1 %36, label %60, label %67
37:
  %38 = load ptr addrspace(1), ptr %1
  %39 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %38), !dbg !19
  %40 = load ptr addrspace(1), ptr %2
  %41 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %40), !dbg !20
  %42 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !21
  %43 = getelementptr inbounds ptr addrspace(1), ptr %42, i64 0
  store ptr addrspace(1) %39, ptr %43
  %44 = getelementptr inbounds ptr addrspace(1), ptr %42, i64 1
  store ptr addrspace(1) %41, ptr %44
  %45 = load ptr addrspace(1), ptr %f
  %46 = call i1 @_bal_function_is_closure(ptr addrspace(1) %45), !dbg !22
  %47 = call i1 @llvm.expect.i1(i1 %46, i1 0)
  br i1 %47, label %72, label %78
48:
  %49 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !27
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = load i64, ptr %3
  %54 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %53), !dbg !28
  %55 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %52, i64 0, i64 0
  store ptr addrspace(1) %54, ptr addrspace(1) %55
  %56 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 1
  store i64 1, ptr addrspace(1) %56
  %57 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %58 = getelementptr i8, ptr addrspace(1) %57, i64 864691128455135236
  store ptr addrspace(1) %58, ptr %4
  %59 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %59), !dbg !29
  store ptr addrspace(1) null, ptr %5
  ret void
60:
  %61 = bitcast ptr %22 to ptr
  %62 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %61, i32 0, i32 3
  %63 = load ptr addrspace(1), ptr %1
  %64 = load ptr addrspace(1), ptr %2
  %65 = bitcast ptr %26 to ptr
  %66 = call i64 %65(ptr %62, ptr addrspace(1) %63, ptr addrspace(1) %64), !dbg !17
  store i64 %66, ptr %3
  br label %71
67:
  %68 = load ptr addrspace(1), ptr %1
  %69 = load ptr addrspace(1), ptr %2
  %70 = call i64 %26(ptr addrspace(1) %68, ptr addrspace(1) %69), !dbg !18
  store i64 %70, ptr %3
  br label %71
71:
  br label %48
72:
  %73 = bitcast ptr %22 to ptr
  %74 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %73, i32 0, i32 3
  %75 = load ptr, ptr %27
  %76 = call ptr addrspace(1) %75(ptr %26, ptr %42, i64 2, i1 1, ptr %74), !dbg !23
  %77 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %76), !dbg !24
  store i64 %77, ptr %3
  br label %83
78:
  %79 = addrspacecast ptr addrspace(1) null to ptr
  %80 = load ptr, ptr %27
  %81 = call ptr addrspace(1) %80(ptr %26, ptr %42, i64 2, i1 0, ptr %79), !dbg !25
  %82 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %81), !dbg !26
  store i64 %82, ptr %3
  br label %83
83:
  br label %48
}
define internal i64 @_B_foo(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !7 {
  %init = alloca ptr addrspace(1)
  %rest = alloca ptr addrspace(1)
  %a = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %43, label %14
14:
  store ptr addrspace(1) %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %15 = load ptr addrspace(1), ptr %init
  %16 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %15, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432)), !dbg !32
  %17 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %16), !dbg !33
  store i64 %17, ptr %3
  %18 = load i64, ptr %3
  store i64 %18, ptr %a
  %19 = load ptr addrspace(1), ptr %rest
  %20 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %19), !dbg !34
  %21 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %20), !dbg !35
  store i64 %21, ptr %4
  store i64 0, ptr %i
  br label %22
22:
  %23 = load i64, ptr %i
  %24 = load i64, ptr %4
  %25 = icmp slt i64 %23, %24
  store i1 %25, ptr %5
  %26 = load i1, ptr %5
  br i1 %26, label %29, label %27
27:
  %28 = load i64, ptr %a
  ret i64 %28
29:
  %30 = load ptr addrspace(1), ptr %rest
  %31 = load i64, ptr %i
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %30, i64 72057594037927928)
  %33 = bitcast ptr addrspace(1) %32 to ptr addrspace(1)
  %34 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 1
  %35 = load i64, ptr addrspace(1) %34, align 8
  %36 = icmp ult i64 %31, %35
  br i1 %36, label %45, label %59
37:
  %38 = load i64, ptr %i
  %39 = add nsw i64 %38, 1
  store i64 %39, ptr %9
  %40 = load i64, ptr %9
  store i64 %40, ptr %i
  br label %22
41:
  %42 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %42), !dbg !39
  unreachable
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 4356), !dbg !30
  call void @_bal_panic(ptr addrspace(1) %44), !dbg !31
  unreachable
45:
  %46 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 0
  %47 = load ptr, ptr addrspace(1) %46, align 8
  %48 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %47, i64 0, i32 3
  %49 = load ptr, ptr %48, align 8
  %50 = call ptr addrspace(1) %49(ptr addrspace(1) %30, i64 %31)
  %51 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %30, ptr addrspace(1) %50), !dbg !36
  store ptr addrspace(1) %51, ptr %6
  %52 = load ptr addrspace(1), ptr %6
  %53 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %52, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432)), !dbg !37
  %54 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %53), !dbg !38
  store i64 %54, ptr %7
  %55 = load i64, ptr %a
  %56 = load i64, ptr %7
  %57 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %55, i64 %56)
  %58 = extractvalue {i64, i1} %57, 1
  br i1 %58, label %64, label %61
59:
  %60 = call ptr addrspace(1) @_bal_panic_construct(i64 5125), !dbg !30
  store ptr addrspace(1) %60, ptr %10
  br label %41
61:
  %62 = extractvalue {i64, i1} %57, 0
  store i64 %62, ptr %8
  %63 = load i64, ptr %8
  store i64 %63, ptr %a
  br label %37
64:
  %65 = call ptr addrspace(1) @_bal_panic_construct(i64 5121), !dbg !30
  store ptr addrspace(1) %65, ptr %10
  br label %41
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign25-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 17, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 12, column: 16, scope: !5)
!11 = !DILocation(line: 13, column: 8, scope: !5)
!12 = !DILocation(line: 14, column: 17, scope: !5)
!13 = !DILocation(line: 14, column: 17, scope: !5)
!14 = !DILocation(line: 14, column: 27, scope: !5)
!15 = !DILocation(line: 14, column: 27, scope: !5)
!16 = !DILocation(line: 14, column: 15, scope: !5)
!17 = !DILocation(line: 14, column: 15, scope: !5)
!18 = !DILocation(line: 14, column: 15, scope: !5)
!19 = !DILocation(line: 14, column: 15, scope: !5)
!20 = !DILocation(line: 14, column: 15, scope: !5)
!21 = !DILocation(line: 14, column: 15, scope: !5)
!22 = !DILocation(line: 14, column: 15, scope: !5)
!23 = !DILocation(line: 14, column: 15, scope: !5)
!24 = !DILocation(line: 14, column: 15, scope: !5)
!25 = !DILocation(line: 14, column: 15, scope: !5)
!26 = !DILocation(line: 14, column: 15, scope: !5)
!27 = !DILocation(line: 14, column: 15, scope: !5)
!28 = !DILocation(line: 14, column: 15, scope: !5)
!29 = !DILocation(line: 14, column: 4, scope: !5)
!30 = !DILocation(line: 0, column: 0, scope: !7)
!31 = !DILocation(line: 17, column: 9, scope: !7)
!32 = !DILocation(line: 18, column: 16, scope: !7)
!33 = !DILocation(line: 18, column: 16, scope: !7)
!34 = !DILocation(line: 19, column: 31, scope: !7)
!35 = !DILocation(line: 19, column: 31, scope: !7)
!36 = !DILocation(line: 20, column: 17, scope: !7)
!37 = !DILocation(line: 20, column: 20, scope: !7)
!38 = !DILocation(line: 20, column: 20, scope: !7)
!39 = !DILocation(line: 23, column: 0, scope: !7)
