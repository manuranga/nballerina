@_bal_stack_guard = external global ptr
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_error_construct(ptr addrspace(1), i64)
define void @_B04rootmain() !dbg !5 {
  %e = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %e.1 = alloca ptr addrspace(1)
  %e.2 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %21, label %6
6:
  %7 = call ptr addrspace(1) @_bal_error_construct(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738017485237870950), i64 2), !dbg !7
  store ptr addrspace(1) %7, ptr %1
  %8 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %8, ptr %e
  %9 = load ptr addrspace(1), ptr %e
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = ptrtoint ptr %10 to i64
  %12 = and i64 %11, 2233785415175766016
  %13 = icmp eq i64 %12, 432345564227567616
  br i1 %13, label %14, label %17
14:
  %15 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %15, ptr %e.1
  %16 = load ptr addrspace(1), ptr %e.1
  store ptr addrspace(1) %16, ptr %2
  br label %19
17:
  %18 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %18, ptr %e.2
  ret void
19:
  %20 = load ptr addrspace(1), ptr %2
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !9
  unreachable
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 260), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-check/stmt2-p.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 1, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 1, column: 16, scope: !5)
!9 = !DILocation(line: 4, column: 0, scope: !5)
