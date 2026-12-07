@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %18, label %7
7:
  %8 = zext i1 1 to i64
  %9 = or i64 %8, 72057594037927936
  %10 = getelementptr i8, ptr addrspace(1) null, i64 %9
  call void @_B_test(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261427), ptr addrspace(1) %10), !dbg !11
  store ptr addrspace(1) null, ptr %1
  %11 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.5), !dbg !12
  call void @_B_test(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261427), ptr addrspace(1) %11), !dbg !13
  store ptr addrspace(1) null, ptr %2
  %12 = and i64 72057594037927935, 1
  %13 = or i64 2449958197289549824, %12
  %14 = getelementptr i8, ptr addrspace(1) null, i64 %13
  %15 = zext i1 1 to i64
  %16 = or i64 %15, 72057594037927936
  %17 = getelementptr i8, ptr addrspace(1) null, i64 %16
  call void @_B_test(ptr addrspace(1) %14, ptr addrspace(1) %17), !dbg !14
  store ptr addrspace(1) null, ptr %3
  ret void
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !10
  unreachable
}
define internal void @_B_test(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !7 {
  %x = alloca ptr addrspace(1)
  %y = alloca ptr addrspace(1)
  %x.1 = alloca ptr addrspace(1)
  %x.2 = alloca i64
  %y.1 = alloca i1
  %y.2 = alloca double
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %55, label %10
10:
  store ptr addrspace(1) %0, ptr %x
  store ptr addrspace(1) %1, ptr %y
  %11 = load ptr addrspace(1), ptr %x
  %12 = addrspacecast ptr addrspace(1) %11 to ptr
  %13 = ptrtoint ptr %12 to i64
  %14 = and i64 %13, 2233785415175766016
  %15 = icmp eq i64 %14, 360287970189639680
  br i1 %15, label %16, label %23
16:
  %17 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %17, ptr %x.1
  %18 = load ptr addrspace(1), ptr %y
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = ptrtoint ptr %19 to i64
  %21 = and i64 %20, 2233785415175766016
  %22 = icmp eq i64 %21, 72057594037927936
  br i1 %22, label %26, label %40
23:
  %24 = load ptr addrspace(1), ptr %x
  %25 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %24), !dbg !17
  store i64 %25, ptr %x.2
  br label %43
26:
  %27 = load ptr addrspace(1), ptr %y
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = ptrtoint ptr %28 to i64
  %30 = trunc i64 %29 to i1
  store i1 %30, ptr %y.1
  %31 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !21
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 3
  %33 = load ptr addrspace(1), ptr addrspace(1) %32, align 8
  %34 = bitcast ptr addrspace(1) %33 to ptr addrspace(1)
  %35 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %34, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188570898755426), ptr addrspace(1) %35
  %36 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 1
  store i64 1, ptr addrspace(1) %36
  %37 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %38 = getelementptr i8, ptr addrspace(1) %37, i64 864691128455135236
  store ptr addrspace(1) %38, ptr %3
  %39 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %39), !dbg !22
  store ptr addrspace(1) null, ptr %4
  br label %54
40:
  %41 = load ptr addrspace(1), ptr %y
  %42 = call double @_bal_tagged_to_float(ptr addrspace(1) %41), !dbg !18
  store double %42, ptr %y.2
  br label %43
43:
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !19
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load ptr addrspace(1), ptr %x
  %49 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %48, ptr addrspace(1) %49
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %50
  %51 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %52 = getelementptr i8, ptr addrspace(1) %51, i64 864691128455135236
  store ptr addrspace(1) %52, ptr %5
  %53 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %53), !dbg !20
  store ptr addrspace(1) null, ptr %6
  br label %54
54:
  ret void
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %56), !dbg !16
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/14-bug/narrowand-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"test", linkageName:"_B_test", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 3, column: 16, scope: !5)
!11 = !DILocation(line: 4, column: 4, scope: !5)
!12 = !DILocation(line: 5, column: 4, scope: !5)
!13 = !DILocation(line: 5, column: 4, scope: !5)
!14 = !DILocation(line: 6, column: 4, scope: !5)
!15 = !DILocation(line: 0, column: 0, scope: !7)
!16 = !DILocation(line: 9, column: 9, scope: !7)
!17 = !DILocation(line: 10, column: 9, scope: !7)
!18 = !DILocation(line: 10, column: 24, scope: !7)
!19 = !DILocation(line: 14, column: 19, scope: !7)
!20 = !DILocation(line: 14, column: 8, scope: !7)
!21 = !DILocation(line: 11, column: 19, scope: !7)
!22 = !DILocation(line: 11, column: 8, scope: !7)
