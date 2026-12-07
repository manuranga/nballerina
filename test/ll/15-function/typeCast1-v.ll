@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_f1}, align 8
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %test = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %15, label %9
9:
  %10 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %10, ptr %a
  %11 = load ptr addrspace(1), ptr %a
  %12 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %11), !dbg !12
  br i1 %12, label %17, label %31
13:
  %14 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !26
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !10
  unreachable
17:
  store ptr addrspace(1) %11, ptr %1
  %18 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %18, ptr %test
  %19 = load ptr addrspace(1), ptr %test
  %20 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %19, i64 72057594037927928)
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = bitcast ptr %21 to ptr
  %23 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 0
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr, ptr %25
  %27 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %24, i32 0, i32 1
  %28 = load ptr addrspace(1), ptr %test
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 4)
  %30 = icmp ne ptr addrspace(1) %29, null
  br i1 %30, label %33, label %37
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 1539), !dbg !9
  store ptr addrspace(1) %32, ptr %5
  br label %13
33:
  %34 = load ptr addrspace(1), ptr %test
  %35 = call i1 @_bal_function_is_closure(ptr addrspace(1) %34), !dbg !13
  %36 = call i1 @llvm.expect.i1(i1 %35, i1 0)
  br i1 %36, label %59, label %64
37:
  %38 = and i64 72057594037927935, 1
  %39 = or i64 2449958197289549824, %38
  %40 = getelementptr i8, ptr addrspace(1) null, i64 %39
  %41 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %40), !dbg !16
  %42 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !17
  %43 = getelementptr inbounds ptr addrspace(1), ptr %42, i64 0
  store ptr addrspace(1) %41, ptr %43
  %44 = load ptr addrspace(1), ptr %test
  %45 = call i1 @_bal_function_is_closure(ptr addrspace(1) %44), !dbg !18
  %46 = call i1 @llvm.expect.i1(i1 %45, i1 0)
  br i1 %46, label %67, label %73
47:
  %48 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %49 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %48, i64 0, i32 3
  %50 = load ptr addrspace(1), ptr addrspace(1) %49, align 8
  %51 = bitcast ptr addrspace(1) %50 to ptr addrspace(1)
  %52 = load i64, ptr %2
  %53 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %52), !dbg !24
  %54 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %51, i64 0, i64 0
  store ptr addrspace(1) %53, ptr addrspace(1) %54
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %48, i64 0, i32 1
  store i64 1, ptr addrspace(1) %55
  %56 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %57 = getelementptr i8, ptr addrspace(1) %56, i64 864691128455135236
  store ptr addrspace(1) %57, ptr %3
  %58 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %58), !dbg !25
  store ptr addrspace(1) null, ptr %4
  ret void
59:
  %60 = bitcast ptr %22 to ptr
  %61 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %60, i32 0, i32 3
  %62 = bitcast ptr %26 to ptr
  %63 = call i64 %62(ptr %61, i64 1), !dbg !14
  store i64 %63, ptr %2
  br label %66
64:
  %65 = call i64 %26(i64 1), !dbg !15
  store i64 %65, ptr %2
  br label %66
66:
  br label %47
67:
  %68 = bitcast ptr %22 to ptr
  %69 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %68, i32 0, i32 3
  %70 = load ptr, ptr %27
  %71 = call ptr addrspace(1) %70(ptr %26, ptr %42, i64 1, i1 1, ptr %69), !dbg !19
  %72 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %71), !dbg !20
  store i64 %72, ptr %2
  br label %78
73:
  %74 = addrspacecast ptr addrspace(1) null to ptr
  %75 = load ptr, ptr %27
  %76 = call ptr addrspace(1) %75(ptr %26, ptr %42, i64 1, i1 0, ptr %74), !dbg !21
  %77 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %76), !dbg !22
  store i64 %77, ptr %2
  br label %78
78:
  br label %47
}
define internal i64 @_B_f1(i64 %0) !dbg !7 {
  %i = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %7, label %5
5:
  store i64 %0, ptr %i
  %6 = load i64, ptr %i
  ret i64 %6
7:
  %8 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !27
  call void @_bal_panic(ptr addrspace(1) %8), !dbg !28
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeCast1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"f1", linkageName:"_B_f1", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 10, scope: !5)
!12 = !DILocation(line: 6, column: 13, scope: !5)
!13 = !DILocation(line: 7, column: 15, scope: !5)
!14 = !DILocation(line: 7, column: 15, scope: !5)
!15 = !DILocation(line: 7, column: 15, scope: !5)
!16 = !DILocation(line: 7, column: 15, scope: !5)
!17 = !DILocation(line: 7, column: 15, scope: !5)
!18 = !DILocation(line: 7, column: 15, scope: !5)
!19 = !DILocation(line: 7, column: 15, scope: !5)
!20 = !DILocation(line: 7, column: 15, scope: !5)
!21 = !DILocation(line: 7, column: 15, scope: !5)
!22 = !DILocation(line: 7, column: 15, scope: !5)
!23 = !DILocation(line: 7, column: 15, scope: !5)
!24 = !DILocation(line: 7, column: 15, scope: !5)
!25 = !DILocation(line: 7, column: 4, scope: !5)
!26 = !DILocation(line: 8, column: 0, scope: !5)
!27 = !DILocation(line: 0, column: 0, scope: !7)
!28 = !DILocation(line: 10, column: 9, scope: !7)
