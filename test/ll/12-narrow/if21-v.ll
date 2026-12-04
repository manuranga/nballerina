@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %x = alloca ptr addrspace(1)
  %x.1 = alloca ptr addrspace(1)
  %x.2 = alloca double
  %x.3 = alloca ptr addrspace(1)
  %x.4 = alloca ptr addrspace(1)
  %_ = alloca ptr addrspace(1)
  %1 = alloca i1
  %2 = alloca i64
  %_.1 = alloca i64
  %x.5 = alloca ptr addrspace(1)
  %_.2 = alloca ptr addrspace(1)
  %x.6 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %67, label %8
8:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431789428), ptr %x
  %9 = load ptr addrspace(1), ptr %x
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = ptrtoint ptr %10 to i64
  %12 = and i64 %11, 2233785415175766016
  %13 = lshr i64 %12, 56
  %14 = shl i64 1, %13
  %15 = and i64 %14, 38
  %16 = icmp ne i64 %15, 0
  br i1 %16, label %17, label %30
17:
  %18 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %18, ptr %x.1
  %19 = and i64 72057594037927935, 2
  %20 = or i64 2449958197289549824, %19
  %21 = getelementptr i8, ptr addrspace(1) null, i64 %20
  store ptr addrspace(1) %21, ptr %x
  %22 = load ptr addrspace(1), ptr %x
  %23 = addrspacecast ptr addrspace(1) %22 to ptr
  %24 = ptrtoint ptr %23 to i64
  %25 = and i64 %24, 2233785415175766016
  %26 = lshr i64 %25, 56
  %27 = shl i64 1, %26
  %28 = and i64 %27, 6
  %29 = icmp ne i64 %28, 0
  br i1 %29, label %33, label %41
30:
  %31 = load ptr addrspace(1), ptr %x
  %32 = call double @_bal_tagged_to_float(ptr addrspace(1) %31), !dbg !9
  store double %32, ptr %x.2
  br label %55
33:
  %34 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %34, ptr %x.3
  %35 = load ptr addrspace(1), ptr %x.3
  store ptr addrspace(1) %35, ptr %_
  %36 = load ptr addrspace(1), ptr %x.3
  %37 = addrspacecast ptr addrspace(1) %36 to ptr
  %38 = ptrtoint ptr %37 to i64
  %39 = and i64 %38, 2233785415175766016
  %40 = icmp eq i64 %39, 72057594037927936
  br i1 %40, label %43, label %48
41:
  %42 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %42, ptr %x.4
  br label %52
43:
  %44 = load ptr addrspace(1), ptr %x.3
  %45 = addrspacecast ptr addrspace(1) %44 to ptr
  %46 = ptrtoint ptr %45 to i64
  %47 = trunc i64 %46 to i1
  store i1 %47, ptr %1
  ret void
48:
  %49 = load ptr addrspace(1), ptr %x.3
  %50 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %49), !dbg !10
  store i64 %50, ptr %2
  %51 = load i64, ptr %2
  store i64 %51, ptr %_.1
  br label %52
52:
  %53 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %53, ptr %x.5
  %54 = load ptr addrspace(1), ptr %x.5
  store ptr addrspace(1) %54, ptr %_.2
  br label %55
55:
  %56 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %56, ptr %x.6
  %57 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !11
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 3
  %59 = load ptr addrspace(1), ptr addrspace(1) %58, align 8
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = load ptr addrspace(1), ptr %x.6
  %62 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %60, i64 0, i64 0
  store ptr addrspace(1) %61, ptr addrspace(1) %62
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 1
  store i64 1, ptr addrspace(1) %63
  %64 = bitcast ptr addrspace(1) %57 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 864691128455135236
  store ptr addrspace(1) %65, ptr %3
  %66 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %66), !dbg !12
  store ptr addrspace(1) null, ptr %4
  ret void
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %68), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-narrow/if21-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 2, column: 16, scope: !5)
!9 = !DILocation(line: 4, column: 9, scope: !5)
!10 = !DILocation(line: 8, column: 17, scope: !5)
!11 = !DILocation(line: 15, column: 15, scope: !5)
!12 = !DILocation(line: 15, column: 4, scope: !5)
