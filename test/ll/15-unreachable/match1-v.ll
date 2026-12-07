@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %50, label %13
13:
  %14 = and i64 72057594037927935, 2
  %15 = or i64 2449958197289549824, %14
  %16 = getelementptr i8, ptr addrspace(1) null, i64 %15
  %17 = call ptr addrspace(1) @_B_afterWildcard(ptr addrspace(1) %16), !dbg !15
  store ptr addrspace(1) %17, ptr %1
  %18 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !16
  %19 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %18, i64 0, i32 3
  %20 = load ptr addrspace(1), ptr addrspace(1) %19, align 8
  %21 = bitcast ptr addrspace(1) %20 to ptr addrspace(1)
  %22 = load ptr addrspace(1), ptr %1
  %23 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %21, i64 0, i64 0
  store ptr addrspace(1) %22, ptr addrspace(1) %23
  %24 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %18, i64 0, i32 1
  store i64 1, ptr addrspace(1) %24
  %25 = bitcast ptr addrspace(1) %18 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 864691128455135236
  store ptr addrspace(1) %26, ptr %2
  %27 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %27), !dbg !17
  store ptr addrspace(1) null, ptr %3
  %28 = call ptr addrspace(1) @_B_afterWildcardExpr(i64 2), !dbg !18
  store ptr addrspace(1) %28, ptr %4
  %29 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !19
  %30 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 3
  %31 = load ptr addrspace(1), ptr addrspace(1) %30, align 8
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = load ptr addrspace(1), ptr %4
  %34 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %32, i64 0, i64 0
  store ptr addrspace(1) %33, ptr addrspace(1) %34
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 1
  store i64 1, ptr addrspace(1) %35
  %36 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 864691128455135236
  store ptr addrspace(1) %37, ptr %5
  %38 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %38), !dbg !20
  store ptr addrspace(1) null, ptr %6
  %39 = call ptr addrspace(1) @_B_afterTrueFalse(i1 0), !dbg !21
  store ptr addrspace(1) %39, ptr %7
  %40 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !22
  %41 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %42 = load ptr addrspace(1), ptr addrspace(1) %41, align 8
  %43 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %44 = load ptr addrspace(1), ptr %7
  %45 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %43, i64 0, i64 0
  store ptr addrspace(1) %44, ptr addrspace(1) %45
  %46 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  store i64 1, ptr addrspace(1) %46
  %47 = bitcast ptr addrspace(1) %40 to ptr addrspace(1)
  %48 = getelementptr i8, ptr addrspace(1) %47, i64 864691128455135236
  store ptr addrspace(1) %48, ptr %8
  %49 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %49), !dbg !23
  store ptr addrspace(1) null, ptr %9
  ret void
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %51), !dbg !14
  unreachable
}
define internal ptr addrspace(1) @_B_afterWildcard(ptr addrspace(1) %0) !dbg !7 {
  %v = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store ptr addrspace(1) %0, ptr %v
  br label %clause.0
clause.0:
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432442465)
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !24
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !25
  unreachable
}
define internal ptr addrspace(1) @_B_afterWildcardExpr(i64 %0) !dbg !9 {
  %n = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %n
  %8 = load i64, ptr %n
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %17, label %15
clause.0:
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432442465)
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !28
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !26
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !27
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  br label %clause.0
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 5889), !dbg !26
  store ptr addrspace(1) %18, ptr %3
  br label %11
}
define internal ptr addrspace(1) @_B_afterTrueFalse(i1 %0) !dbg !11 {
  %b = alloca i1
  %s = alloca ptr addrspace(1)
  %b.1 = alloca i1
  %b.2 = alloca i1
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %12, label %5
5:
  store i1 %0, ptr %b
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261567), ptr %s
  %6 = load i1, ptr %b
  %7 = icmp eq i1 %6, 1
  br i1 %7, label %clause.0, label %gard.0
clause.0:
  %8 = load i1, ptr %b
  store i1 %8, ptr %b.1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188570848490100), ptr %s
  br label %10
clause.1:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187909657813350), ptr %s
  br label %10
gard.0:
  %9 = load i1, ptr %b
  store i1 %9, ptr %b.2
  br label %clause.1
10:
  %11 = load ptr addrspace(1), ptr %s
  ret ptr addrspace(1) %11
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 8708), !dbg !29
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !30
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-unreachable/match1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"afterWildcard", linkageName:"_B_afterWildcard", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"afterWildcardExpr", linkageName:"_B_afterWildcardExpr", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"afterTrueFalse", linkageName:"_B_afterTrueFalse", scope: !1, file: !1, line: 34, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 3, column: 16, scope: !5)
!15 = !DILocation(line: 4, column: 15, scope: !5)
!16 = !DILocation(line: 4, column: 15, scope: !5)
!17 = !DILocation(line: 4, column: 4, scope: !5)
!18 = !DILocation(line: 5, column: 15, scope: !5)
!19 = !DILocation(line: 5, column: 15, scope: !5)
!20 = !DILocation(line: 5, column: 4, scope: !5)
!21 = !DILocation(line: 6, column: 15, scope: !5)
!22 = !DILocation(line: 6, column: 15, scope: !5)
!23 = !DILocation(line: 6, column: 4, scope: !5)
!24 = !DILocation(line: 0, column: 0, scope: !7)
!25 = !DILocation(line: 9, column: 9, scope: !7)
!26 = !DILocation(line: 0, column: 0, scope: !9)
!27 = !DILocation(line: 22, column: 9, scope: !9)
!28 = !DILocation(line: 32, column: 0, scope: !9)
!29 = !DILocation(line: 0, column: 0, scope: !11)
!30 = !DILocation(line: 34, column: 9, scope: !11)
