@_bal_stack_guard = external global ptr
@.dec0 = internal unnamed_addr constant [2 x i64] [i64 37, i64 2452139628359057408], align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_decimal_from_int(i64)
declare {ptr addrspace(1), i64} @_bal_decimal_div(ptr addrspace(1) readonly, ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %i = alloca i64
  %d = alloca ptr addrspace(1)
  %_ = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 0, ptr %i
  %8 = addrspacecast ptr bitcast(ptr @.dec0 to ptr) to ptr addrspace(1)
  %9 = getelementptr i8, ptr addrspace(1) %8, i64 288230376151711744
  store ptr addrspace(1) %9, ptr %d
  %10 = load i64, ptr %i
  br i1 0, label %22, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !11
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 260), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !8
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_decimal_from_int(i64 %10), !dbg !9
  store ptr addrspace(1) %16, ptr %1
  %17 = load ptr addrspace(1), ptr %d
  %18 = load ptr addrspace(1), ptr %1
  %19 = call {ptr addrspace(1), i64} @_bal_decimal_div(ptr addrspace(1) %17, ptr addrspace(1) %18), !dbg !10
  %20 = extractvalue {ptr addrspace(1), i64} %19, 1
  %21 = icmp ne i64 %20, 0
  br i1 %21, label %26, label %23
22:
  br label %11
23:
  %24 = extractvalue {ptr addrspace(1), i64} %19, 0
  store ptr addrspace(1) %24, ptr %2
  %25 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %25, ptr %_
  ret void
26:
  %27 = or i64 %20, 1024
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 %27), !dbg !7
  store ptr addrspace(1) %28, ptr %3
  br label %11
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-mixed/decimal2-p.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 1, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 1, column: 16, scope: !5)
!9 = !DILocation(line: 4, column: 18, scope: !5)
!10 = !DILocation(line: 4, column: 18, scope: !5)
!11 = !DILocation(line: 5, column: 0, scope: !5)
