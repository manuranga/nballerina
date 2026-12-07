@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
define void @_B04rootmain() !dbg !5 {
  %r = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i1
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %s = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i1
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %c = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %a = alloca ptr addrspace(1)
  %10 = alloca i1
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %79, label %16
16:
  %17 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 1), !dbg !9
  %18 = and i64 72057594037927935, 1
  %19 = or i64 2449958197289549824, %18
  %20 = getelementptr i8, ptr addrspace(1) null, i64 %19
  call void @_bal_mapping_init_member(ptr addrspace(1) %17, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %20), !dbg !10
  store ptr addrspace(1) %17, ptr %1
  %21 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %21, ptr %r
  %22 = load ptr addrspace(1), ptr %r
  %23 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %22), !dbg !11
  store i1 %23, ptr %2
  %24 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !12
  %25 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %24, i64 0, i32 3
  %26 = load ptr addrspace(1), ptr addrspace(1) %25, align 8
  %27 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %28 = load i1, ptr %2
  %29 = zext i1 %28 to i64
  %30 = or i64 %29, 72057594037927936
  %31 = getelementptr i8, ptr addrspace(1) null, i64 %30
  %32 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %27, i64 0, i64 0
  store ptr addrspace(1) %31, ptr addrspace(1) %32
  %33 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %24, i64 0, i32 1
  store i64 1, ptr addrspace(1) %33
  %34 = bitcast ptr addrspace(1) %24 to ptr addrspace(1)
  %35 = getelementptr i8, ptr addrspace(1) %34, i64 864691128455135236
  store ptr addrspace(1) %35, ptr %3
  %36 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %36), !dbg !13
  store ptr addrspace(1) null, ptr %4
  %37 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root3, i64 1), !dbg !14
  %38 = and i64 72057594037927935, 1
  %39 = or i64 2449958197289549824, %38
  %40 = getelementptr i8, ptr addrspace(1) null, i64 %39
  call void @_bal_mapping_init_member(ptr addrspace(1) %37, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %40), !dbg !15
  store ptr addrspace(1) %37, ptr %5
  %41 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %41, ptr %s
  %42 = load ptr addrspace(1), ptr %s
  %43 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %42), !dbg !16
  store i1 %43, ptr %6
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !17
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load i1, ptr %6
  %49 = zext i1 %48 to i64
  %50 = or i64 %49, 72057594037927936
  %51 = getelementptr i8, ptr addrspace(1) null, i64 %50
  %52 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %51, ptr addrspace(1) %52
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %53
  %54 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %55 = getelementptr i8, ptr addrspace(1) %54, i64 864691128455135236
  store ptr addrspace(1) %55, ptr %7
  %56 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %56), !dbg !18
  store ptr addrspace(1) null, ptr %8
  %57 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 1), !dbg !19
  %58 = and i64 72057594037927935, 1
  %59 = or i64 2449958197289549824, %58
  %60 = getelementptr i8, ptr addrspace(1) null, i64 %59
  call void @_bal_mapping_init_member(ptr addrspace(1) %57, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %60), !dbg !20
  store ptr addrspace(1) %57, ptr %9
  %61 = load ptr addrspace(1), ptr %9
  store ptr addrspace(1) %61, ptr %c
  %62 = load ptr addrspace(1), ptr %c
  %63 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %62), !dbg !21
  store ptr addrspace(1) %63, ptr %a
  %64 = load ptr addrspace(1), ptr %a
  %65 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %64), !dbg !22
  store i1 %65, ptr %10
  %66 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !23
  %67 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 3
  %68 = load ptr addrspace(1), ptr addrspace(1) %67, align 8
  %69 = bitcast ptr addrspace(1) %68 to ptr addrspace(1)
  %70 = load i1, ptr %10
  %71 = zext i1 %70 to i64
  %72 = or i64 %71, 72057594037927936
  %73 = getelementptr i8, ptr addrspace(1) null, i64 %72
  %74 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %69, i64 0, i64 0
  store ptr addrspace(1) %73, ptr addrspace(1) %74
  %75 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 1
  store i64 1, ptr addrspace(1) %75
  %76 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %77 = getelementptr i8, ptr addrspace(1) %76, i64 864691128455135236
  store ptr addrspace(1) %77, ptr %11
  %78 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %78), !dbg !24
  store ptr addrspace(1) null, ptr %12
  ret void
79:
  %80 = call ptr addrspace(1) @_bal_panic_construct(i64 4100), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %80), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/14-bug/closedrecord-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 16, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 16, column: 16, scope: !5)
!9 = !DILocation(line: 17, column: 13, scope: !5)
!10 = !DILocation(line: 17, column: 13, scope: !5)
!11 = !DILocation(line: 18, column: 17, scope: !5)
!12 = !DILocation(line: 18, column: 15, scope: !5)
!13 = !DILocation(line: 18, column: 4, scope: !5)
!14 = !DILocation(line: 19, column: 16, scope: !5)
!15 = !DILocation(line: 19, column: 16, scope: !5)
!16 = !DILocation(line: 20, column: 17, scope: !5)
!17 = !DILocation(line: 20, column: 15, scope: !5)
!18 = !DILocation(line: 20, column: 4, scope: !5)
!19 = !DILocation(line: 21, column: 15, scope: !5)
!20 = !DILocation(line: 21, column: 15, scope: !5)
!21 = !DILocation(line: 22, column: 10, scope: !5)
!22 = !DILocation(line: 23, column: 17, scope: !5)
!23 = !DILocation(line: 23, column: 15, scope: !5)
!24 = !DILocation(line: 23, column: 4, scope: !5)
