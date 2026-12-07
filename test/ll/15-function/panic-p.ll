@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @.anonFunction2}, align 8
@_Bi04root1 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @.anonFunction3}, align 8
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
define internal ptr addrspace(1) @_B_foo() !dbg !5 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !14
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %a = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %23, label %8
8:
  %9 = call ptr addrspace(1) @_B_foo(), !dbg !17
  store ptr addrspace(1) %9, ptr %1
  %10 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %10, ptr %f
  %11 = load ptr addrspace(1), ptr %f
  %12 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %11, i64 72057594037927928)
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = bitcast ptr %13 to ptr
  %15 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {ptr, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr, ptr %17
  %19 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %16, i32 0, i32 1
  %20 = load ptr addrspace(1), ptr %f
  %21 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %20, i64 4)
  %22 = icmp ne ptr addrspace(1) %21, null
  br i1 %22, label %25, label %29
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !16
  unreachable
25:
  %26 = load ptr addrspace(1), ptr %f
  %27 = call i1 @_bal_function_is_closure(ptr addrspace(1) %26), !dbg !18
  %28 = call i1 @llvm.expect.i1(i1 %27, i1 0)
  br i1 %28, label %52, label %57
29:
  %30 = and i64 72057594037927935, 0
  %31 = or i64 2449958197289549824, %30
  %32 = getelementptr i8, ptr addrspace(1) null, i64 %31
  %33 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %32), !dbg !21
  %34 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !22
  %35 = getelementptr inbounds ptr addrspace(1), ptr %34, i64 0
  store ptr addrspace(1) %33, ptr %35
  %36 = load ptr addrspace(1), ptr %f
  %37 = call i1 @_bal_function_is_closure(ptr addrspace(1) %36), !dbg !23
  %38 = call i1 @llvm.expect.i1(i1 %37, i1 0)
  br i1 %38, label %60, label %66
39:
  %40 = load i64, ptr %2
  store i64 %40, ptr %a
  %41 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !28
  %42 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %41, i64 0, i32 3
  %43 = load ptr addrspace(1), ptr addrspace(1) %42, align 8
  %44 = bitcast ptr addrspace(1) %43 to ptr addrspace(1)
  %45 = load i64, ptr %a
  %46 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %45), !dbg !29
  %47 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %44, i64 0, i64 0
  store ptr addrspace(1) %46, ptr addrspace(1) %47
  %48 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %41, i64 0, i32 1
  store i64 1, ptr addrspace(1) %48
  %49 = bitcast ptr addrspace(1) %41 to ptr addrspace(1)
  %50 = getelementptr i8, ptr addrspace(1) %49, i64 864691128455135236
  store ptr addrspace(1) %50, ptr %3
  %51 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %51), !dbg !30
  store ptr addrspace(1) null, ptr %4
  ret void
52:
  %53 = bitcast ptr %14 to ptr
  %54 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %53, i32 0, i32 3
  %55 = bitcast ptr %18 to ptr
  %56 = call i64 %55(ptr %54, i64 0), !dbg !19
  store i64 %56, ptr %2
  br label %59
57:
  %58 = call i64 %18(i64 0), !dbg !20
  store i64 %58, ptr %2
  br label %59
59:
  br label %39
60:
  %61 = bitcast ptr %14 to ptr
  %62 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %61, i32 0, i32 3
  %63 = load ptr, ptr %19
  %64 = call ptr addrspace(1) %63(ptr %18, ptr %34, i64 1, i1 1, ptr %62), !dbg !24
  %65 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %64), !dbg !25
  store i64 %65, ptr %2
  br label %71
66:
  %67 = addrspacecast ptr addrspace(1) null to ptr
  %68 = load ptr, ptr %19
  %69 = call ptr addrspace(1) %68(ptr %18, ptr %34, i64 1, i1 0, ptr %67), !dbg !26
  %70 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %69), !dbg !27
  store i64 %70, ptr %2
  br label %71
71:
  br label %39
}
define internal i64 @.anonFunction2(i64 %0) !dbg !9 {
  %x = alloca i64
  %f = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %19, label %6
6:
  store i64 %0, ptr %x
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %7 = load ptr addrspace(1), ptr %f
  %8 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %7, i64 72057594037927928)
  %9 = addrspacecast ptr addrspace(1) %8 to ptr
  %10 = bitcast ptr %9 to ptr
  %11 = getelementptr inbounds {ptr, ptr}, ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11
  %13 = getelementptr inbounds {ptr, ptr}, ptr %10, i32 0, i32 1
  %14 = load ptr, ptr %13
  %15 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %12, i32 0, i32 1
  %16 = load ptr addrspace(1), ptr %f
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 4)
  %18 = icmp ne ptr addrspace(1) %17, null
  br i1 %18, label %21, label %25
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !32
  unreachable
21:
  %22 = load ptr addrspace(1), ptr %f
  %23 = call i1 @_bal_function_is_closure(ptr addrspace(1) %22), !dbg !33
  %24 = call i1 @llvm.expect.i1(i1 %23, i1 0)
  br i1 %24, label %36, label %42
25:
  %26 = load i64, ptr %x
  %27 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %26), !dbg !36
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %27), !dbg !37
  %29 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !38
  %30 = getelementptr inbounds ptr addrspace(1), ptr %29, i64 0
  store ptr addrspace(1) %28, ptr %30
  %31 = load ptr addrspace(1), ptr %f
  %32 = call i1 @_bal_function_is_closure(ptr addrspace(1) %31), !dbg !39
  %33 = call i1 @llvm.expect.i1(i1 %32, i1 0)
  br i1 %33, label %46, label %52
34:
  %35 = load i64, ptr %2
  ret i64 %35
36:
  %37 = bitcast ptr %10 to ptr
  %38 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %37, i32 0, i32 3
  %39 = load i64, ptr %x
  %40 = bitcast ptr %14 to ptr
  %41 = call i64 %40(ptr %38, i64 %39), !dbg !34
  store i64 %41, ptr %2
  br label %45
42:
  %43 = load i64, ptr %x
  %44 = call i64 %14(i64 %43), !dbg !35
  store i64 %44, ptr %2
  br label %45
45:
  br label %34
46:
  %47 = bitcast ptr %10 to ptr
  %48 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %47, i32 0, i32 3
  %49 = load ptr, ptr %15
  %50 = call ptr addrspace(1) %49(ptr %14, ptr %29, i64 1, i1 1, ptr %48), !dbg !40
  %51 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %50), !dbg !41
  store i64 %51, ptr %2
  br label %57
52:
  %53 = addrspacecast ptr addrspace(1) null to ptr
  %54 = load ptr, ptr %15
  %55 = call ptr addrspace(1) %54(ptr %14, ptr %29, i64 1, i1 0, ptr %53), !dbg !42
  %56 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %55), !dbg !43
  store i64 %56, ptr %2
  br label %57
57:
  br label %34
}
define internal i64 @.anonFunction3(i64 %0) !dbg !11 {
  %y = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %12, label %7
7:
  store i64 %0, ptr %y
  %8 = load i64, ptr %y
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %14, label %16
10:
  %11 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %11), !dbg !46
  unreachable
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !45
  unreachable
14:
  %15 = call ptr addrspace(1) @_bal_panic_construct(i64 1538), !dbg !44
  store ptr addrspace(1) %15, ptr %3
  br label %10
16:
  %17 = icmp eq i64 10, -9223372036854775808
  %18 = icmp eq i64 %8, -1
  %19 = and i1 %17, %18
  br i1 %19, label %23, label %20
20:
  %21 = sdiv i64 10, %8
  store i64 %21, ptr %2
  %22 = load i64, ptr %2
  ret i64 %22
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !44
  store ptr addrspace(1) %24, ptr %3
  br label %10
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/panic-p.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 3, column: 9, scope: !5)
!15 = !DILocation(line: 0, column: 0, scope: !7)
!16 = !DILocation(line: 12, column: 16, scope: !7)
!17 = !DILocation(line: 13, column: 10, scope: !7)
!18 = !DILocation(line: 14, column: 12, scope: !7)
!19 = !DILocation(line: 14, column: 12, scope: !7)
!20 = !DILocation(line: 14, column: 12, scope: !7)
!21 = !DILocation(line: 14, column: 12, scope: !7)
!22 = !DILocation(line: 14, column: 12, scope: !7)
!23 = !DILocation(line: 14, column: 12, scope: !7)
!24 = !DILocation(line: 14, column: 12, scope: !7)
!25 = !DILocation(line: 14, column: 12, scope: !7)
!26 = !DILocation(line: 14, column: 12, scope: !7)
!27 = !DILocation(line: 14, column: 12, scope: !7)
!28 = !DILocation(line: 15, column: 15, scope: !7)
!29 = !DILocation(line: 15, column: 15, scope: !7)
!30 = !DILocation(line: 15, column: 4, scope: !7)
!31 = !DILocation(line: 0, column: 0, scope: !9)
!32 = !DILocation(line: 4, column: 11, scope: !9)
!33 = !DILocation(line: 8, column: 15, scope: !9)
!34 = !DILocation(line: 8, column: 15, scope: !9)
!35 = !DILocation(line: 8, column: 15, scope: !9)
!36 = !DILocation(line: 8, column: 15, scope: !9)
!37 = !DILocation(line: 8, column: 15, scope: !9)
!38 = !DILocation(line: 8, column: 15, scope: !9)
!39 = !DILocation(line: 8, column: 15, scope: !9)
!40 = !DILocation(line: 8, column: 15, scope: !9)
!41 = !DILocation(line: 8, column: 15, scope: !9)
!42 = !DILocation(line: 8, column: 15, scope: !9)
!43 = !DILocation(line: 8, column: 15, scope: !9)
!44 = !DILocation(line: 0, column: 0, scope: !11)
!45 = !DILocation(line: 5, column: 14, scope: !11)
!46 = !DILocation(line: 7, column: 8, scope: !11)
