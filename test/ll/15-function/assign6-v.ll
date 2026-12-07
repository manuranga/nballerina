@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 8, i16 8, [12 x i8] c"expected\00\00\00\00"}, align 8
@.str1 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 10, i16 10, [12 x i8] c"unexpected\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %39, label %9
9:
  %10 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %10, ptr %f
  %11 = load ptr addrspace(1), ptr %f
  %12 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %11), !dbg !12
  br i1 %12, label %13, label %27
13:
  %14 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %14, ptr %f.1
  %15 = load ptr addrspace(1), ptr %f.1
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr addrspace(1), ptr %f.1
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 4)
  %26 = icmp ne ptr addrspace(1) %25, null
  br i1 %26, label %41, label %45
27:
  %28 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %28, ptr %f.2
  %29 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !13
  %30 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 3
  %31 = load ptr addrspace(1), ptr addrspace(1) %30, align 8
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %32, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %33
  %34 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 1
  store i64 1, ptr addrspace(1) %34
  %35 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %36 = getelementptr i8, ptr addrspace(1) %35, i64 864691128455135236
  store ptr addrspace(1) %36, ptr %4
  %37 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %37), !dbg !14
  store ptr addrspace(1) null, ptr %5
  br label %38
38:
  ret void
39:
  %40 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %40), !dbg !10
  unreachable
41:
  %42 = load ptr addrspace(1), ptr %f.1
  %43 = call i1 @_bal_function_is_closure(ptr addrspace(1) %42), !dbg !15
  %44 = call i1 @llvm.expect.i1(i1 %43, i1 0)
  br i1 %44, label %67, label %72
45:
  %46 = and i64 72057594037927935, 1
  %47 = or i64 2449958197289549824, %46
  %48 = getelementptr i8, ptr addrspace(1) null, i64 %47
  %49 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %48), !dbg !18
  %50 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !19
  %51 = getelementptr inbounds ptr addrspace(1), ptr %50, i64 0
  store ptr addrspace(1) %49, ptr %51
  %52 = load ptr addrspace(1), ptr %f.1
  %53 = call i1 @_bal_function_is_closure(ptr addrspace(1) %52), !dbg !20
  %54 = call i1 @llvm.expect.i1(i1 %53, i1 0)
  br i1 %54, label %75, label %81
55:
  %56 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !25
  %57 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %56, i64 0, i32 3
  %58 = load ptr addrspace(1), ptr addrspace(1) %57, align 8
  %59 = bitcast ptr addrspace(1) %58 to ptr addrspace(1)
  %60 = load i64, ptr %1
  %61 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %60), !dbg !26
  %62 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %59, i64 0, i64 0
  store ptr addrspace(1) %61, ptr addrspace(1) %62
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %56, i64 0, i32 1
  store i64 1, ptr addrspace(1) %63
  %64 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 864691128455135236
  store ptr addrspace(1) %65, ptr %2
  %66 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %66), !dbg !27
  store ptr addrspace(1) null, ptr %3
  br label %38
67:
  %68 = bitcast ptr %18 to ptr
  %69 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %68, i32 0, i32 3
  %70 = bitcast ptr %22 to ptr
  %71 = call i64 %70(ptr %69, i64 1), !dbg !16
  store i64 %71, ptr %1
  br label %74
72:
  %73 = call i64 %22(i64 1), !dbg !17
  store i64 %73, ptr %1
  br label %74
74:
  br label %55
75:
  %76 = bitcast ptr %18 to ptr
  %77 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %76, i32 0, i32 3
  %78 = load ptr, ptr %23
  %79 = call ptr addrspace(1) %78(ptr %22, ptr %50, i64 1, i1 1, ptr %77), !dbg !21
  %80 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %79), !dbg !22
  store i64 %80, ptr %1
  br label %86
81:
  %82 = addrspacecast ptr addrspace(1) null to ptr
  %83 = load ptr, ptr %23
  %84 = call ptr addrspace(1) %83(ptr %22, ptr %50, i64 1, i1 0, ptr %82), !dbg !23
  %85 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %84), !dbg !24
  store i64 %85, ptr %1
  br label %86
86:
  br label %55
}
define internal void @_B_foo(i64 %0) !dbg !7 {
  %x = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %17, label %7
7:
  store i64 %0, ptr %x
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !30
  %9 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 3
  %10 = load ptr addrspace(1), ptr addrspace(1) %9, align 8
  %11 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %12 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str1 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %12
  %13 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 1
  store i64 1, ptr addrspace(1) %13
  %14 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %15 = getelementptr i8, ptr addrspace(1) %14, i64 864691128455135236
  store ptr addrspace(1) %15, ptr %2
  %16 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %16), !dbg !31
  store ptr addrspace(1) null, ptr %3
  ret void
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !28
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !29
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign6-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 5, column: 10, scope: !5)
!12 = !DILocation(line: 6, column: 9, scope: !5)
!13 = !DILocation(line: 10, column: 19, scope: !5)
!14 = !DILocation(line: 10, column: 8, scope: !5)
!15 = !DILocation(line: 7, column: 19, scope: !5)
!16 = !DILocation(line: 7, column: 19, scope: !5)
!17 = !DILocation(line: 7, column: 19, scope: !5)
!18 = !DILocation(line: 7, column: 19, scope: !5)
!19 = !DILocation(line: 7, column: 19, scope: !5)
!20 = !DILocation(line: 7, column: 19, scope: !5)
!21 = !DILocation(line: 7, column: 19, scope: !5)
!22 = !DILocation(line: 7, column: 19, scope: !5)
!23 = !DILocation(line: 7, column: 19, scope: !5)
!24 = !DILocation(line: 7, column: 19, scope: !5)
!25 = !DILocation(line: 7, column: 19, scope: !5)
!26 = !DILocation(line: 7, column: 19, scope: !5)
!27 = !DILocation(line: 7, column: 8, scope: !5)
!28 = !DILocation(line: 0, column: 0, scope: !7)
!29 = !DILocation(line: 14, column: 9, scope: !7)
!30 = !DILocation(line: 15, column: 15, scope: !7)
!31 = !DILocation(line: 15, column: 4, scope: !7)
