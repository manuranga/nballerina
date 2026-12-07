@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %by = alloca i64
  %collect = alloca i64
  %conflict = alloca i64
  %group = alloca i64
  %join = alloca i64
  %limit = alloca i64
  %order = alloca i64
  %outer = alloca i64
  %select = alloca i64
  %where = alloca i64
  %1 = alloca i64
  %2 = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %23, label %16
16:
  store i64 1, ptr %by
  store i64 2, ptr %collect
  store i64 3, ptr %conflict
  store i64 4, ptr %group
  store i64 5, ptr %join
  store i64 6, ptr %limit
  store i64 7, ptr %order
  store i64 8, ptr %outer
  store i64 9, ptr %select
  store i64 10, ptr %where
  %17 = load i64, ptr %by
  %18 = load i64, ptr %collect
  %19 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %17, i64 %18)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %31, label %25
21:
  %22 = load ptr addrspace(1), ptr %12
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !12
  unreachable
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !8
  unreachable
25:
  %26 = extractvalue {i64, i1} %19, 0
  store i64 %26, ptr %1
  %27 = load i64, ptr %1
  %28 = load i64, ptr %conflict
  %29 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %27, i64 %28)
  %30 = extractvalue {i64, i1} %29, 1
  br i1 %30, label %39, label %33
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %32, ptr %12
  br label %21
33:
  %34 = extractvalue {i64, i1} %29, 0
  store i64 %34, ptr %2
  %35 = load i64, ptr %2
  %36 = load i64, ptr %group
  %37 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %35, i64 %36)
  %38 = extractvalue {i64, i1} %37, 1
  br i1 %38, label %47, label %41
39:
  %40 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %40, ptr %12
  br label %21
41:
  %42 = extractvalue {i64, i1} %37, 0
  store i64 %42, ptr %3
  %43 = load i64, ptr %3
  %44 = load i64, ptr %join
  %45 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %43, i64 %44)
  %46 = extractvalue {i64, i1} %45, 1
  br i1 %46, label %55, label %49
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %48, ptr %12
  br label %21
49:
  %50 = extractvalue {i64, i1} %45, 0
  store i64 %50, ptr %4
  %51 = load i64, ptr %4
  %52 = load i64, ptr %limit
  %53 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %51, i64 %52)
  %54 = extractvalue {i64, i1} %53, 1
  br i1 %54, label %63, label %57
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %56, ptr %12
  br label %21
57:
  %58 = extractvalue {i64, i1} %53, 0
  store i64 %58, ptr %5
  %59 = load i64, ptr %5
  %60 = load i64, ptr %order
  %61 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %59, i64 %60)
  %62 = extractvalue {i64, i1} %61, 1
  br i1 %62, label %71, label %65
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %64, ptr %12
  br label %21
65:
  %66 = extractvalue {i64, i1} %61, 0
  store i64 %66, ptr %6
  %67 = load i64, ptr %6
  %68 = load i64, ptr %outer
  %69 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %67, i64 %68)
  %70 = extractvalue {i64, i1} %69, 1
  br i1 %70, label %79, label %73
71:
  %72 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %72, ptr %12
  br label %21
73:
  %74 = extractvalue {i64, i1} %69, 0
  store i64 %74, ptr %7
  %75 = load i64, ptr %7
  %76 = load i64, ptr %select
  %77 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %75, i64 %76)
  %78 = extractvalue {i64, i1} %77, 1
  br i1 %78, label %87, label %81
79:
  %80 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %80, ptr %12
  br label %21
81:
  %82 = extractvalue {i64, i1} %77, 0
  store i64 %82, ptr %8
  %83 = load i64, ptr %8
  %84 = load i64, ptr %where
  %85 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %83, i64 %84)
  %86 = extractvalue {i64, i1} %85, 1
  br i1 %86, label %102, label %89
87:
  %88 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %88, ptr %12
  br label %21
89:
  %90 = extractvalue {i64, i1} %85, 0
  store i64 %90, ptr %9
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !9
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = load i64, ptr %9
  %96 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %95), !dbg !10
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %10
  %101 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !11
  store ptr addrspace(1) null, ptr %11
  ret void
102:
  %103 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !7
  store ptr addrspace(1) %103, ptr %12
  br label %21
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-identifier/query1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 14, column: 15, scope: !5)
!10 = !DILocation(line: 14, column: 15, scope: !5)
!11 = !DILocation(line: 14, column: 4, scope: !5)
!12 = !DILocation(line: 15, column: 0, scope: !5)
