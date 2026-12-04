@_bal_stack_guard = external global ptr
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_string_concat(ptr addrspace(1), ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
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
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca i8
  %22 = load ptr, ptr @_bal_stack_guard
  %23 = icmp ult ptr %21, %22
  br i1 %23, label %25, label %24
24:
  call void @_B04rootd(i64 0), !dbg !11
  store ptr addrspace(1) null, ptr %1
  call void @_B04rootd(i64 1), !dbg !12
  store ptr addrspace(1) null, ptr %2
  call void @_B04rootd(i64 127), !dbg !13
  store ptr addrspace(1) null, ptr %3
  call void @_B04rootd(i64 128), !dbg !14
  store ptr addrspace(1) null, ptr %4
  call void @_B04rootd(i64 -1), !dbg !15
  store ptr addrspace(1) null, ptr %5
  call void @_B04rootd(i64 -127), !dbg !16
  store ptr addrspace(1) null, ptr %6
  call void @_B04rootd(i64 -128), !dbg !17
  store ptr addrspace(1) null, ptr %7
  call void @_B04rootd(i64 -129), !dbg !18
  store ptr addrspace(1) null, ptr %8
  call void @_B04rootd(i64 255), !dbg !19
  store ptr addrspace(1) null, ptr %9
  call void @_B04rootd(i64 32767), !dbg !20
  store ptr addrspace(1) null, ptr %10
  call void @_B04rootd(i64 65535), !dbg !21
  store ptr addrspace(1) null, ptr %11
  call void @_B04rootd(i64 65536), !dbg !22
  store ptr addrspace(1) null, ptr %12
  call void @_B04rootd(i64 2147483647), !dbg !23
  store ptr addrspace(1) null, ptr %13
  call void @_B04rootd(i64 2147483648), !dbg !24
  store ptr addrspace(1) null, ptr %14
  call void @_B04rootd(i64 4294967295), !dbg !25
  store ptr addrspace(1) null, ptr %15
  call void @_B04rootd(i64 4294967296), !dbg !26
  store ptr addrspace(1) null, ptr %16
  call void @_B04rootd(i64 -32768), !dbg !27
  store ptr addrspace(1) null, ptr %17
  call void @_B04rootd(i64 -32769), !dbg !28
  store ptr addrspace(1) null, ptr %18
  call void @_B04rootd(i64 -2147483648), !dbg !29
  store ptr addrspace(1) null, ptr %19
  call void @_B04rootd(i64 -2147483649), !dbg !30
  store ptr addrspace(1) null, ptr %20
  ret void
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !10
  unreachable
}
define void @_B04rootd(i64 %0) !dbg !7 {
  %n = alloca i64
  %s = alloca ptr addrspace(1)
  %n.1 = alloca i64
  %n.2 = alloca i64
  %2 = alloca ptr addrspace(1)
  %n.3 = alloca i64
  %n.4 = alloca i64
  %3 = alloca ptr addrspace(1)
  %n.5 = alloca i64
  %n.6 = alloca i64
  %4 = alloca ptr addrspace(1)
  %n.7 = alloca i64
  %n.8 = alloca i64
  %5 = alloca ptr addrspace(1)
  %n.9 = alloca i64
  %n.10 = alloca i64
  %6 = alloca ptr addrspace(1)
  %n.11 = alloca i64
  %n.12 = alloca i64
  %7 = alloca ptr addrspace(1)
  %s.1 = alloca ptr addrspace(1)
  %s.2 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %103, label %13
13:
  store i64 %0, ptr %n
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261567), ptr %s
  %14 = load i64, ptr %n
  %15 = icmp sle i64 -128, %14
  %16 = icmp sge i64 127, %14
  %17 = and i1 %15, %16
  br i1 %17, label %18, label %23
18:
  %19 = load i64, ptr %n
  store i64 %19, ptr %n.1
  %20 = load ptr addrspace(1), ptr %s
  %21 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %20, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441210483)), !dbg !33
  store ptr addrspace(1) %21, ptr %2
  %22 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %22, ptr %s
  br label %25
23:
  %24 = load i64, ptr %n
  store i64 %24, ptr %n.2
  br label %25
25:
  %26 = load i64, ptr %n
  %27 = icmp sle i64 -32768, %26
  %28 = icmp sge i64 32767, %26
  %29 = and i1 %27, %28
  br i1 %29, label %30, label %35
30:
  %31 = load i64, ptr %n
  store i64 %31, ptr %n.3
  %32 = load ptr addrspace(1), ptr %s
  %33 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %32, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573428035955)), !dbg !34
  store ptr addrspace(1) %33, ptr %3
  %34 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %34, ptr %s
  br label %37
35:
  %36 = load i64, ptr %n
  store i64 %36, ptr %n.4
  br label %37
37:
  %38 = load i64, ptr %n
  %39 = icmp sle i64 -2147483648, %38
  %40 = icmp sge i64 2147483647, %38
  %41 = and i1 %39, %40
  br i1 %41, label %42, label %47
42:
  %43 = load i64, ptr %n
  store i64 %43, ptr %n.5
  %44 = load ptr addrspace(1), ptr %s
  %45 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %44, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573427774323)), !dbg !35
  store ptr addrspace(1) %45, ptr %4
  %46 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %46, ptr %s
  br label %49
47:
  %48 = load i64, ptr %n
  store i64 %48, ptr %n.6
  br label %49
49:
  %50 = load i64, ptr %n
  %51 = icmp sle i64 0, %50
  %52 = icmp sge i64 255, %50
  %53 = and i1 %51, %52
  br i1 %53, label %54, label %59
54:
  %55 = load i64, ptr %n
  store i64 %55, ptr %n.7
  %56 = load ptr addrspace(1), ptr %s
  %57 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %56, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441210485)), !dbg !36
  store ptr addrspace(1) %57, ptr %5
  %58 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %58, ptr %s
  br label %61
59:
  %60 = load i64, ptr %n
  store i64 %60, ptr %n.8
  br label %61
61:
  %62 = load i64, ptr %n
  %63 = icmp sle i64 0, %62
  %64 = icmp sge i64 65535, %62
  %65 = and i1 %63, %64
  br i1 %65, label %66, label %71
66:
  %67 = load i64, ptr %n
  store i64 %67, ptr %n.9
  %68 = load ptr addrspace(1), ptr %s
  %69 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %68, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573428035957)), !dbg !37
  store ptr addrspace(1) %69, ptr %6
  %70 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %70, ptr %s
  br label %73
71:
  %72 = load i64, ptr %n
  store i64 %72, ptr %n.10
  br label %73
73:
  %74 = load i64, ptr %n
  %75 = icmp sle i64 0, %74
  %76 = icmp sge i64 4294967295, %74
  %77 = and i1 %75, %76
  br i1 %77, label %78, label %83
78:
  %79 = load i64, ptr %n
  store i64 %79, ptr %n.11
  %80 = load ptr addrspace(1), ptr %s
  %81 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %80, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573427774325)), !dbg !38
  store ptr addrspace(1) %81, ptr %7
  %82 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %82, ptr %s
  br label %85
83:
  %84 = load i64, ptr %n
  store i64 %84, ptr %n.12
  br label %85
85:
  %86 = load ptr addrspace(1), ptr %s
  %87 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %86), !dbg !39
  br i1 %87, label %88, label %90
88:
  %89 = load ptr addrspace(1), ptr %s
  store ptr addrspace(1) %89, ptr %s.1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432114793), ptr %s
  br label %92
90:
  %91 = load ptr addrspace(1), ptr %s
  store ptr addrspace(1) %91, ptr %s.2
  br label %92
92:
  %93 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %94 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %93, i64 0, i32 3
  %95 = load ptr addrspace(1), ptr addrspace(1) %94, align 8
  %96 = bitcast ptr addrspace(1) %95 to ptr addrspace(1)
  %97 = load ptr addrspace(1), ptr %s
  %98 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %96, i64 0, i64 0
  store ptr addrspace(1) %97, ptr addrspace(1) %98
  %99 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %93, i64 0, i32 1
  store i64 1, ptr addrspace(1) %99
  %100 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %101 = getelementptr i8, ptr addrspace(1) %100, i64 864691128455135236
  store ptr addrspace(1) %101, ptr %8
  %102 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %102), !dbg !41
  store ptr addrspace(1) null, ptr %9
  ret void
103:
  %104 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %104), !dbg !32
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/13-intsubtype/test1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"d", linkageName:"_B04rootd", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 3, column: 16, scope: !5)
!11 = !DILocation(line: 4, column: 4, scope: !5)
!12 = !DILocation(line: 5, column: 4, scope: !5)
!13 = !DILocation(line: 6, column: 4, scope: !5)
!14 = !DILocation(line: 7, column: 4, scope: !5)
!15 = !DILocation(line: 8, column: 4, scope: !5)
!16 = !DILocation(line: 9, column: 4, scope: !5)
!17 = !DILocation(line: 10, column: 4, scope: !5)
!18 = !DILocation(line: 11, column: 4, scope: !5)
!19 = !DILocation(line: 12, column: 4, scope: !5)
!20 = !DILocation(line: 13, column: 4, scope: !5)
!21 = !DILocation(line: 14, column: 4, scope: !5)
!22 = !DILocation(line: 15, column: 4, scope: !5)
!23 = !DILocation(line: 16, column: 4, scope: !5)
!24 = !DILocation(line: 17, column: 4, scope: !5)
!25 = !DILocation(line: 18, column: 4, scope: !5)
!26 = !DILocation(line: 19, column: 4, scope: !5)
!27 = !DILocation(line: 20, column: 4, scope: !5)
!28 = !DILocation(line: 21, column: 4, scope: !5)
!29 = !DILocation(line: 22, column: 4, scope: !5)
!30 = !DILocation(line: 23, column: 4, scope: !5)
!31 = !DILocation(line: 0, column: 0, scope: !7)
!32 = !DILocation(line: 26, column: 16, scope: !7)
!33 = !DILocation(line: 29, column: 10, scope: !7)
!34 = !DILocation(line: 32, column: 10, scope: !7)
!35 = !DILocation(line: 35, column: 10, scope: !7)
!36 = !DILocation(line: 38, column: 10, scope: !7)
!37 = !DILocation(line: 41, column: 10, scope: !7)
!38 = !DILocation(line: 44, column: 10, scope: !7)
!39 = !DILocation(line: 46, column: 9, scope: !7)
!40 = !DILocation(line: 49, column: 15, scope: !7)
!41 = !DILocation(line: 49, column: 4, scope: !7)
