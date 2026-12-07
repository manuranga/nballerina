@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_error_construct(ptr addrspace(1), i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %ok = alloca ptr addrspace(1)
  %ok.1 = alloca ptr addrspace(1)
  %ok.2 = alloca ptr addrspace(1)
  %ok.3 = alloca ptr addrspace(1)
  %ok.4 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %70, label %14
14:
  %15 = call ptr addrspace(1) @_B_propagate(ptr addrspace(1) null), !dbg !11
  store ptr addrspace(1) %15, ptr %1
  %16 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !12
  %17 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 3
  %18 = load ptr addrspace(1), ptr addrspace(1) %17, align 8
  %19 = bitcast ptr addrspace(1) %18 to ptr addrspace(1)
  %20 = load ptr addrspace(1), ptr %1
  %21 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %19, i64 0, i64 0
  store ptr addrspace(1) %20, ptr addrspace(1) %21
  %22 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 1
  store i64 1, ptr addrspace(1) %22
  %23 = bitcast ptr addrspace(1) %16 to ptr addrspace(1)
  %24 = getelementptr i8, ptr addrspace(1) %23, i64 864691128455135236
  store ptr addrspace(1) %24, ptr %2
  %25 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %25), !dbg !13
  store ptr addrspace(1) null, ptr %3
  %26 = call ptr addrspace(1) @_bal_error_construct(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261413), i64 5), !dbg !9
  store ptr addrspace(1) %26, ptr %4
  %27 = load ptr addrspace(1), ptr %4
  %28 = call ptr addrspace(1) @_B_propagate(ptr addrspace(1) %27), !dbg !14
  store ptr addrspace(1) %28, ptr %5
  %29 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !15
  %30 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 3
  %31 = load ptr addrspace(1), ptr addrspace(1) %30, align 8
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = load ptr addrspace(1), ptr %5
  %34 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %32, i64 0, i64 0
  store ptr addrspace(1) %33, ptr addrspace(1) %34
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %29, i64 0, i32 1
  store i64 1, ptr addrspace(1) %35
  %36 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 864691128455135236
  store ptr addrspace(1) %37, ptr %6
  %38 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %38), !dbg !16
  store ptr addrspace(1) null, ptr %7
  store ptr addrspace(1) null, ptr %ok
  %39 = load ptr addrspace(1), ptr %ok
  %40 = addrspacecast ptr addrspace(1) %39 to ptr
  %41 = ptrtoint ptr %40 to i64
  %42 = and i64 %41, 2233785415175766016
  %43 = icmp eq i64 %42, 432345564227567616
  br i1 %43, label %44, label %47
44:
  %45 = load ptr addrspace(1), ptr %ok
  store ptr addrspace(1) %45, ptr %ok.1
  %46 = load ptr addrspace(1), ptr %ok.1
  store ptr addrspace(1) %46, ptr %10
  br label %68
47:
  %48 = load ptr addrspace(1), ptr %ok
  store ptr addrspace(1) %48, ptr %ok.2
  %49 = load ptr addrspace(1), ptr %ok
  %50 = addrspacecast ptr addrspace(1) %49 to ptr
  %51 = ptrtoint ptr %50 to i64
  %52 = and i64 %51, 2233785415175766016
  %53 = icmp eq i64 %52, 432345564227567616
  br i1 %53, label %54, label %57
54:
  %55 = load ptr addrspace(1), ptr %ok
  store ptr addrspace(1) %55, ptr %ok.3
  %56 = load ptr addrspace(1), ptr %ok.3
  store ptr addrspace(1) %56, ptr %10
  br label %68
57:
  %58 = load ptr addrspace(1), ptr %ok
  store ptr addrspace(1) %58, ptr %ok.4
  %59 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !17
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 3
  %61 = load ptr addrspace(1), ptr addrspace(1) %60, align 8
  %62 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %63 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %62, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188570848030564), ptr addrspace(1) %63
  %64 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 1
  store i64 1, ptr addrspace(1) %64
  %65 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %66 = getelementptr i8, ptr addrspace(1) %65, i64 864691128455135236
  store ptr addrspace(1) %66, ptr %8
  %67 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %67), !dbg !18
  store ptr addrspace(1) null, ptr %9
  ret void
68:
  %69 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %69), !dbg !19
  unreachable
70:
  %71 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %71), !dbg !10
  unreachable
}
define internal ptr addrspace(1) @_B_propagate(ptr addrspace(1) %0) !dbg !7 {
  %e = alloca ptr addrspace(1)
  %e.1 = alloca ptr addrspace(1)
  %e.2 = alloca ptr addrspace(1)
  %e.3 = alloca ptr addrspace(1)
  %e.4 = alloca ptr addrspace(1)
  %errors = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %54, label %10
10:
  store ptr addrspace(1) %0, ptr %e
  %11 = load ptr addrspace(1), ptr %e
  %12 = addrspacecast ptr addrspace(1) %11 to ptr
  %13 = ptrtoint ptr %12 to i64
  %14 = and i64 %13, 2233785415175766016
  %15 = icmp eq i64 %14, 432345564227567616
  br i1 %15, label %16, label %19
16:
  %17 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %17, ptr %e.1
  %18 = load ptr addrspace(1), ptr %e.1
  ret ptr addrspace(1) %18
19:
  %20 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %20, ptr %e.2
  %21 = load ptr addrspace(1), ptr %e
  %22 = addrspacecast ptr addrspace(1) %21 to ptr
  %23 = ptrtoint ptr %22 to i64
  %24 = and i64 %23, 2233785415175766016
  %25 = icmp eq i64 %24, 432345564227567616
  br i1 %25, label %26, label %29
26:
  %27 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %27, ptr %e.3
  %28 = load ptr addrspace(1), ptr %e.3
  ret ptr addrspace(1) %28
29:
  %30 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %30, ptr %e.4
  %31 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 3
  %33 = load ptr addrspace(1), ptr addrspace(1) %32, align 8
  %34 = bitcast ptr addrspace(1) %33 to ptr addrspace(1)
  %35 = load ptr addrspace(1), ptr %e
  %36 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %34, i64 0, i64 0
  store ptr addrspace(1) %35, ptr addrspace(1) %36
  %37 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 1
  store i64 1, ptr addrspace(1) %37
  %38 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %39 = getelementptr i8, ptr addrspace(1) %38, i64 864691128455135236
  store ptr addrspace(1) %39, ptr %2
  %40 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %40, ptr %errors
  %41 = load ptr addrspace(1), ptr %errors
  %42 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %41, i64 72057594037927928)
  %43 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %44 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %43, i64 0, i32 1
  %45 = load i64, ptr addrspace(1) %44, align 8
  %46 = icmp ult i64 0, %45
  br i1 %46, label %56, label %67
47:
  %48 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %48, ptr %4
  %49 = load ptr addrspace(1), ptr %4
  ret ptr addrspace(1) %49
50:
  %51 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %51, ptr %5
  ret ptr addrspace(1) null
52:
  %53 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %53), !dbg !23
  unreachable
54:
  %55 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !20
  call void @_bal_panic(ptr addrspace(1) %55), !dbg !21
  unreachable
56:
  %57 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %43, i64 0, i32 0
  %58 = load ptr, ptr addrspace(1) %57, align 8
  %59 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %58, i64 0, i32 3
  %60 = load ptr, ptr %59, align 8
  %61 = call ptr addrspace(1) %60(ptr addrspace(1) %41, i64 0)
  store ptr addrspace(1) %61, ptr %3
  %62 = load ptr addrspace(1), ptr %3
  %63 = addrspacecast ptr addrspace(1) %62 to ptr
  %64 = ptrtoint ptr %63 to i64
  %65 = and i64 %64, 2233785415175766016
  %66 = icmp eq i64 %65, 432345564227567616
  br i1 %66, label %47, label %50
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 4101), !dbg !20
  store ptr addrspace(1) %68, ptr %6
  br label %52
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-check/stmt1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"propagate", linkageName:"_B_propagate", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 3, column: 16, scope: !5)
!11 = !DILocation(line: 4, column: 15, scope: !5)
!12 = !DILocation(line: 4, column: 15, scope: !5)
!13 = !DILocation(line: 4, column: 4, scope: !5)
!14 = !DILocation(line: 5, column: 15, scope: !5)
!15 = !DILocation(line: 5, column: 15, scope: !5)
!16 = !DILocation(line: 5, column: 4, scope: !5)
!17 = !DILocation(line: 9, column: 15, scope: !5)
!18 = !DILocation(line: 9, column: 4, scope: !5)
!19 = !DILocation(line: 10, column: 0, scope: !5)
!20 = !DILocation(line: 0, column: 0, scope: !7)
!21 = !DILocation(line: 12, column: 9, scope: !7)
!22 = !DILocation(line: 15, column: 22, scope: !7)
!23 = !DILocation(line: 18, column: 0, scope: !7)
