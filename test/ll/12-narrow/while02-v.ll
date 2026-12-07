@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 9, i16 9, [12 x i8] c"unreached\00\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %count = alloca ptr addrspace(1)
  %count.1 = alloca i64
  %count.2 = alloca i1
  %i = alloca i64
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i1
  %4 = alloca i64
  %count.3 = alloca ptr addrspace(1)
  %count.4 = alloca i64
  %count.5 = alloca i1
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %80, label %11
11:
  %12 = and i64 72057594037927935, 3
  %13 = or i64 2449958197289549824, %12
  %14 = getelementptr i8, ptr addrspace(1) null, i64 %13
  store ptr addrspace(1) %14, ptr %count
  br label %15
15:
  %16 = load ptr addrspace(1), ptr %count
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = ptrtoint ptr %17 to i64
  %19 = and i64 %18, 2233785415175766016
  %20 = icmp eq i64 %19, 144115188075855872
  br i1 %20, label %21, label %39
21:
  %22 = load ptr addrspace(1), ptr %count
  %23 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %22), !dbg !12
  store i64 %23, ptr %count.1
  %24 = load i64, ptr %count.1
  store i64 %24, ptr %i
  %25 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !13
  %26 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %25, i64 0, i32 3
  %27 = load ptr addrspace(1), ptr addrspace(1) %26, align 8
  %28 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %29 = load i64, ptr %i
  %30 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %29), !dbg !14
  %31 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %28, i64 0, i64 0
  store ptr addrspace(1) %30, ptr addrspace(1) %31
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %25, i64 0, i32 1
  store i64 1, ptr addrspace(1) %32
  %33 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %34 = getelementptr i8, ptr addrspace(1) %33, i64 864691128455135236
  store ptr addrspace(1) %34, ptr %1
  %35 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %35), !dbg !15
  store ptr addrspace(1) null, ptr %2
  %36 = load i64, ptr %count.1
  %37 = icmp sgt i64 %36, 1
  store i1 %37, ptr %3
  %38 = load i1, ptr %3
  br i1 %38, label %50, label %54
39:
  %40 = load ptr addrspace(1), ptr %count
  %41 = addrspacecast ptr addrspace(1) %40 to ptr
  %42 = ptrtoint ptr %41 to i64
  %43 = trunc i64 %42 to i1
  store i1 %43, ptr %count.2
  br label %44
44:
  %45 = load ptr addrspace(1), ptr %count
  %46 = addrspacecast ptr addrspace(1) %45 to ptr
  %47 = ptrtoint ptr %46 to i64
  %48 = and i64 %47, 2233785415175766016
  %49 = icmp eq i64 %48, 144115188075855872
  br i1 %49, label %60, label %72
50:
  %51 = load i64, ptr %count.1
  %52 = call {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64 %51, i64 1)
  %53 = extractvalue {i64, i1} %52, 1
  br i1 %53, label %86, label %82
54:
  %55 = zext i1 0 to i64
  %56 = or i64 %55, 72057594037927936
  %57 = getelementptr i8, ptr addrspace(1) null, i64 %56
  store ptr addrspace(1) %57, ptr %count
  br label %58
58:
  %59 = load ptr addrspace(1), ptr %count
  store ptr addrspace(1) %59, ptr %count.3
  br label %15
60:
  %61 = load ptr addrspace(1), ptr %count
  %62 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %61), !dbg !9
  store i64 %62, ptr %count.4
  %63 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !10
  %64 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %63, i64 0, i32 3
  %65 = load ptr addrspace(1), ptr addrspace(1) %64, align 8
  %66 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %67 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %66, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %67
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %63, i64 0, i32 1
  store i64 1, ptr addrspace(1) %68
  %69 = bitcast ptr addrspace(1) %63 to ptr addrspace(1)
  %70 = getelementptr i8, ptr addrspace(1) %69, i64 864691128455135236
  store ptr addrspace(1) %70, ptr %5
  %71 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %71), !dbg !11
  store ptr addrspace(1) null, ptr %6
  br label %77
72:
  %73 = load ptr addrspace(1), ptr %count
  %74 = addrspacecast ptr addrspace(1) %73 to ptr
  %75 = ptrtoint ptr %74 to i64
  %76 = trunc i64 %75 to i1
  store i1 %76, ptr %count.5
  br label %77
77:
  ret void
78:
  %79 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %79), !dbg !17
  unreachable
80:
  %81 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %81), !dbg !8
  unreachable
82:
  %83 = extractvalue {i64, i1} %52, 0
  store i64 %83, ptr %4
  %84 = load i64, ptr %4
  %85 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %84), !dbg !16
  store ptr addrspace(1) %85, ptr %count
  br label %58
86:
  %87 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !7
  store ptr addrspace(1) %87, ptr %7
  br label %78
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-narrow/while02-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 20, column: 4, scope: !5)
!10 = !DILocation(line: 19, column: 17, scope: !5)
!11 = !DILocation(line: 19, column: 6, scope: !5)
!12 = !DILocation(line: 21, column: 0, scope: !5)
!13 = !DILocation(line: 7, column: 17, scope: !5)
!14 = !DILocation(line: 7, column: 17, scope: !5)
!15 = !DILocation(line: 7, column: 6, scope: !5)
!16 = !DILocation(line: 11, column: 15, scope: !5)
!17 = !DILocation(line: 21, column: 0, scope: !5)
