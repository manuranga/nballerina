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
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %21, label %7
7:
  %8 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %8, ptr %f
  %9 = load ptr addrspace(1), ptr %f
  %10 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %9, i64 72057594037927928)
  %11 = addrspacecast ptr addrspace(1) %10 to ptr
  %12 = bitcast ptr %11 to ptr
  %13 = getelementptr inbounds {ptr, ptr}, ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %13
  %15 = getelementptr inbounds {ptr, ptr}, ptr %12, i32 0, i32 1
  %16 = load ptr, ptr %15
  %17 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %14, i32 0, i32 1
  %18 = load ptr addrspace(1), ptr %f
  %19 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %18, i64 4)
  %20 = icmp ne ptr addrspace(1) %19, null
  br i1 %20, label %23, label %27
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !10
  unreachable
23:
  %24 = load ptr addrspace(1), ptr %f
  %25 = call i1 @_bal_function_is_closure(ptr addrspace(1) %24), !dbg !12
  %26 = call i1 @llvm.expect.i1(i1 %25, i1 0)
  br i1 %26, label %54, label %59
27:
  %28 = and i64 72057594037927935, 1
  %29 = or i64 2449958197289549824, %28
  %30 = getelementptr i8, ptr addrspace(1) null, i64 %29
  %31 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %30), !dbg !15
  %32 = and i64 72057594037927935, 2
  %33 = or i64 2449958197289549824, %32
  %34 = getelementptr i8, ptr addrspace(1) null, i64 %33
  %35 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %34), !dbg !16
  %36 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !17
  %37 = getelementptr inbounds ptr addrspace(1), ptr %36, i64 0
  store ptr addrspace(1) %31, ptr %37
  %38 = getelementptr inbounds ptr addrspace(1), ptr %36, i64 1
  store ptr addrspace(1) %35, ptr %38
  %39 = load ptr addrspace(1), ptr %f
  %40 = call i1 @_bal_function_is_closure(ptr addrspace(1) %39), !dbg !18
  %41 = call i1 @llvm.expect.i1(i1 %40, i1 0)
  br i1 %41, label %62, label %68
42:
  %43 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %44 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %43, i64 0, i32 3
  %45 = load ptr addrspace(1), ptr addrspace(1) %44, align 8
  %46 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %47 = load i64, ptr %1
  %48 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %47), !dbg !24
  %49 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %46, i64 0, i64 0
  store ptr addrspace(1) %48, ptr addrspace(1) %49
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %43, i64 0, i32 1
  store i64 1, ptr addrspace(1) %50
  %51 = bitcast ptr addrspace(1) %43 to ptr addrspace(1)
  %52 = getelementptr i8, ptr addrspace(1) %51, i64 864691128455135236
  store ptr addrspace(1) %52, ptr %2
  %53 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %53), !dbg !25
  store ptr addrspace(1) null, ptr %3
  ret void
54:
  %55 = bitcast ptr %12 to ptr
  %56 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %55, i32 0, i32 3
  %57 = bitcast ptr %16 to ptr
  %58 = call i64 %57(ptr %56, i64 1, i64 2), !dbg !13
  store i64 %58, ptr %1
  br label %61
59:
  %60 = call i64 %16(i64 1, i64 2), !dbg !14
  store i64 %60, ptr %1
  br label %61
61:
  br label %42
62:
  %63 = bitcast ptr %12 to ptr
  %64 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %63, i32 0, i32 3
  %65 = load ptr, ptr %17
  %66 = call ptr addrspace(1) %65(ptr %16, ptr %36, i64 2, i1 1, ptr %64), !dbg !19
  %67 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %66), !dbg !20
  store i64 %67, ptr %1
  br label %73
68:
  %69 = addrspacecast ptr addrspace(1) null to ptr
  %70 = load ptr, ptr %17
  %71 = call ptr addrspace(1) %70(ptr %16, ptr %36, i64 2, i1 0, ptr %69), !dbg !21
  %72 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %71), !dbg !22
  store i64 %72, ptr %1
  br label %73
73:
  br label %42
}
define internal i64 @_B_foo(i64 %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %y = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %16, label %9
9:
  store i64 %0, ptr %x
  store i64 %1, ptr %y
  %10 = load i64, ptr %x
  %11 = load i64, ptr %y
  %12 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %10, i64 %11)
  %13 = extractvalue {i64, i1} %12, 1
  br i1 %13, label %24, label %18
14:
  %15 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !28
  unreachable
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !26
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !27
  unreachable
18:
  %19 = extractvalue {i64, i1} %12, 0
  store i64 %19, ptr %3
  %20 = load i64, ptr %3
  %21 = icmp sle i64 0, %20
  %22 = icmp sge i64 255, %20
  %23 = and i1 %21, %22
  br i1 %23, label %26, label %28
24:
  %25 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !26
  store ptr addrspace(1) %25, ptr %5
  br label %14
26:
  store i64 %20, ptr %4
  %27 = load i64, ptr %4
  ret i64 %27
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 2563), !dbg !26
  store ptr addrspace(1) %29, ptr %5
  br label %14
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign12-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 8, scope: !5)
!12 = !DILocation(line: 6, column: 15, scope: !5)
!13 = !DILocation(line: 6, column: 15, scope: !5)
!14 = !DILocation(line: 6, column: 15, scope: !5)
!15 = !DILocation(line: 6, column: 15, scope: !5)
!16 = !DILocation(line: 6, column: 15, scope: !5)
!17 = !DILocation(line: 6, column: 15, scope: !5)
!18 = !DILocation(line: 6, column: 15, scope: !5)
!19 = !DILocation(line: 6, column: 15, scope: !5)
!20 = !DILocation(line: 6, column: 15, scope: !5)
!21 = !DILocation(line: 6, column: 15, scope: !5)
!22 = !DILocation(line: 6, column: 15, scope: !5)
!23 = !DILocation(line: 6, column: 15, scope: !5)
!24 = !DILocation(line: 6, column: 15, scope: !5)
!25 = !DILocation(line: 6, column: 4, scope: !5)
!26 = !DILocation(line: 0, column: 0, scope: !7)
!27 = !DILocation(line: 9, column: 9, scope: !7)
!28 = !DILocation(line: 11, column: 0, scope: !7)
