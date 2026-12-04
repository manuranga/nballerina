@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define internal ptr addrspace(1) @_B_foo(i64 %0) !dbg !5 {
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !13
  %a = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %21, label %7
7:
  store i64 %0, ptr addrspace(1) %a
  %8 = load i64, ptr addrspace(1) %a
  %9 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !16
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 3
  %12 = getelementptr inbounds {i64}, ptr %11, i32 0, i32 0
  store i64 %8, ptr %12
  %13 = bitcast ptr @_Bi04root0 to ptr
  %14 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 0
  store ptr %13, ptr %14
  %15 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 1
  store ptr @.anonFunction2, ptr %15
  %16 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %10, i32 0, i32 2
  store i64 1, ptr %16
  %17 = addrspacecast ptr %10 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 648518346341351429
  store ptr addrspace(1) %18, ptr %3
  %19 = load ptr addrspace(1), ptr %3
  %20 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %19), !dbg !17
  ret ptr addrspace(1) %20
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !14
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !15
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %res = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %res.1 = alloca ptr addrspace(1)
  %res.2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %res.3 = alloca i64
  %res.4 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %64, label %11
11:
  %12 = call ptr addrspace(1) @_B_foo(i64 5), !dbg !20
  store ptr addrspace(1) %12, ptr %1
  %13 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %13, ptr %f
  %14 = load ptr addrspace(1), ptr %f
  %15 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %14, i64 72057594037927928)
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = bitcast ptr %16 to ptr
  %18 = getelementptr inbounds {ptr, ptr}, ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {ptr, ptr}, ptr %17, i32 0, i32 1
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr addrspace(1), ptr %f
  %24 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 4)
  %25 = icmp ne ptr addrspace(1) %24, null
  br i1 %25, label %66, label %70
26:
  %27 = load ptr addrspace(1), ptr %res
  store ptr addrspace(1) %27, ptr %res.1
  %28 = load ptr addrspace(1), ptr %res.1
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 72057594037927928)
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = bitcast ptr %30 to ptr
  %32 = getelementptr inbounds {ptr, ptr}, ptr %31, i32 0, i32 0
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {ptr, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr, ptr %34
  %36 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %33, i32 0, i32 1
  %37 = load ptr addrspace(1), ptr %res.1
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %39 = icmp ne ptr addrspace(1) %38, null
  br i1 %39, label %105, label %109
40:
  %41 = load ptr addrspace(1), ptr %res
  %42 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %41), !dbg !40
  store i64 %42, ptr %res.2
  %43 = load ptr addrspace(1), ptr %res
  %44 = addrspacecast ptr addrspace(1) %43 to ptr
  %45 = ptrtoint ptr %44 to i64
  %46 = and i64 %45, 2233785415175766016
  %47 = icmp eq i64 %46, 144115188075855872
  br i1 %47, label %48, label %62
48:
  %49 = load ptr addrspace(1), ptr %res
  %50 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %49), !dbg !41
  store i64 %50, ptr %res.3
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !42
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i64, ptr %res.3
  %56 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %55), !dbg !43
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %6
  %61 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !44
  store ptr addrspace(1) null, ptr %7
  br label %62
62:
  %63 = load ptr addrspace(1), ptr %res
  store ptr addrspace(1) %63, ptr %res.4
  ret void
64:
  %65 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !18
  call void @_bal_panic(ptr addrspace(1) %65), !dbg !19
  unreachable
66:
  %67 = load ptr addrspace(1), ptr %f
  %68 = call i1 @_bal_function_is_closure(ptr addrspace(1) %67), !dbg !21
  %69 = call i1 @llvm.expect.i1(i1 %68, i1 0)
  br i1 %69, label %87, label %92
70:
  %71 = and i64 72057594037927935, 5
  %72 = or i64 2449958197289549824, %71
  %73 = getelementptr i8, ptr addrspace(1) null, i64 %72
  %74 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %73), !dbg !24
  %75 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !25
  %76 = getelementptr inbounds ptr addrspace(1), ptr %75, i64 0
  store ptr addrspace(1) %74, ptr %76
  %77 = load ptr addrspace(1), ptr %f
  %78 = call i1 @_bal_function_is_closure(ptr addrspace(1) %77), !dbg !26
  %79 = call i1 @llvm.expect.i1(i1 %78, i1 0)
  br i1 %79, label %95, label %100
80:
  %81 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %81, ptr %res
  %82 = load ptr addrspace(1), ptr %res
  %83 = addrspacecast ptr addrspace(1) %82 to ptr
  %84 = ptrtoint ptr %83 to i64
  %85 = and i64 %84, 2233785415175766016
  %86 = icmp eq i64 %85, 648518346341351424
  br i1 %86, label %26, label %40
87:
  %88 = bitcast ptr %17 to ptr
  %89 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %88, i32 0, i32 3
  %90 = bitcast ptr %21 to ptr
  %91 = call ptr addrspace(1) %90(ptr %89, i64 5), !dbg !22
  store ptr addrspace(1) %91, ptr %2
  br label %94
92:
  %93 = call ptr addrspace(1) %21(i64 5), !dbg !23
  store ptr addrspace(1) %93, ptr %2
  br label %94
94:
  br label %80
95:
  %96 = bitcast ptr %17 to ptr
  %97 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %96, i32 0, i32 3
  %98 = load ptr, ptr %22
  %99 = call ptr addrspace(1) %98(ptr %21, ptr %75, i64 1, i1 1, ptr %97), !dbg !27
  store ptr addrspace(1) %99, ptr %2
  br label %104
100:
  %101 = addrspacecast ptr addrspace(1) null to ptr
  %102 = load ptr, ptr %22
  %103 = call ptr addrspace(1) %102(ptr %21, ptr %75, i64 1, i1 0, ptr %101), !dbg !28
  store ptr addrspace(1) %103, ptr %2
  br label %104
104:
  br label %80
105:
  %106 = load ptr addrspace(1), ptr %res.1
  %107 = call i1 @_bal_function_is_closure(ptr addrspace(1) %106), !dbg !29
  %108 = call i1 @llvm.expect.i1(i1 %107, i1 0)
  br i1 %108, label %131, label %136
109:
  %110 = and i64 72057594037927935, 5
  %111 = or i64 2449958197289549824, %110
  %112 = getelementptr i8, ptr addrspace(1) null, i64 %111
  %113 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %112), !dbg !32
  %114 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !33
  %115 = getelementptr inbounds ptr addrspace(1), ptr %114, i64 0
  store ptr addrspace(1) %113, ptr %115
  %116 = load ptr addrspace(1), ptr %res.1
  %117 = call i1 @_bal_function_is_closure(ptr addrspace(1) %116), !dbg !34
  %118 = call i1 @llvm.expect.i1(i1 %117, i1 0)
  br i1 %118, label %139, label %144
119:
  %120 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !37
  %121 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %120, i64 0, i32 3
  %122 = load ptr addrspace(1), ptr addrspace(1) %121, align 8
  %123 = bitcast ptr addrspace(1) %122 to ptr addrspace(1)
  %124 = load ptr addrspace(1), ptr %3
  %125 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %124), !dbg !38
  %126 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %123, i64 0, i64 0
  store ptr addrspace(1) %125, ptr addrspace(1) %126
  %127 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %120, i64 0, i32 1
  store i64 1, ptr addrspace(1) %127
  %128 = bitcast ptr addrspace(1) %120 to ptr addrspace(1)
  %129 = getelementptr i8, ptr addrspace(1) %128, i64 864691128455135236
  store ptr addrspace(1) %129, ptr %4
  %130 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %130), !dbg !39
  store ptr addrspace(1) null, ptr %5
  br label %40
131:
  %132 = bitcast ptr %31 to ptr
  %133 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %132, i32 0, i32 3
  %134 = bitcast ptr %35 to ptr
  %135 = call ptr addrspace(1) %134(ptr %133, i64 5), !dbg !30
  store ptr addrspace(1) %135, ptr %3
  br label %138
136:
  %137 = call ptr addrspace(1) %35(i64 5), !dbg !31
  store ptr addrspace(1) %137, ptr %3
  br label %138
138:
  br label %119
139:
  %140 = bitcast ptr %31 to ptr
  %141 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %140, i32 0, i32 3
  %142 = load ptr, ptr %36
  %143 = call ptr addrspace(1) %142(ptr %35, ptr %114, i64 1, i1 1, ptr %141), !dbg !35
  store ptr addrspace(1) %143, ptr %3
  br label %148
144:
  %145 = addrspacecast ptr addrspace(1) null to ptr
  %146 = load ptr, ptr %36
  %147 = call ptr addrspace(1) %146(ptr %35, ptr %114, i64 1, i1 0, ptr %145), !dbg !36
  store ptr addrspace(1) %147, ptr %3
  br label %148
148:
  br label %119
}
define internal ptr addrspace(1) @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !45
  %x = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !46
  %b = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %a = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %21, label %12
12:
  store i64 %1, ptr addrspace(1) %x
  %13 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %a
  %15 = load i64, ptr %a
  store i64 %15, ptr %5
  %16 = load i64, ptr %5
  %17 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %16, i64 2)
  %18 = extractvalue {i64, i1} %17, 1
  br i1 %18, label %43, label %23
19:
  %20 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !51
  unreachable
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !47
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !48
  unreachable
23:
  %24 = extractvalue {i64, i1} %17, 0
  store i64 %24, ptr %6
  %25 = load i64, ptr %6
  store i64 %25, ptr addrspace(1) %b
  %26 = load i64, ptr addrspace(1) %x
  %27 = load i64, ptr %a
  %28 = load i64, ptr addrspace(1) %b
  %29 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 3), !dbg !49
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %30, i32 0, i32 3
  %32 = getelementptr inbounds {i64, i64, i64}, ptr %31, i32 0, i32 0
  store i64 %26, ptr %32
  %33 = getelementptr inbounds {i64, i64, i64}, ptr %31, i32 0, i32 1
  store i64 %27, ptr %33
  %34 = getelementptr inbounds {i64, i64, i64}, ptr %31, i32 0, i32 2
  store i64 %28, ptr %34
  %35 = bitcast ptr @_Bi04root2 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %30, i32 0, i32 0
  store ptr %35, ptr %36
  %37 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %30, i32 0, i32 1
  store ptr @.anonFunction3, ptr %37
  %38 = getelementptr inbounds {ptr, ptr, i64, {i64, i64, i64}}, ptr %30, i32 0, i32 2
  store i64 3, ptr %38
  %39 = addrspacecast ptr %30 to ptr addrspace(1)
  %40 = getelementptr i8, ptr addrspace(1) %39, i64 648518346341351429
  store ptr addrspace(1) %40, ptr %7
  %41 = load ptr addrspace(1), ptr %7
  %42 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %41), !dbg !50
  ret ptr addrspace(1) %42
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !47
  store ptr addrspace(1) %44, ptr %8
  br label %19
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %y = alloca i64
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %a = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %b = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %27, label %13
13:
  store i64 %1, ptr %y
  %14 = getelementptr {i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %x
  %16 = getelementptr {i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %17 = load i64, ptr addrspace(1) %16
  store i64 %17, ptr %a
  %18 = getelementptr {i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %19 = load i64, ptr addrspace(1) %18
  store i64 %19, ptr %b
  %20 = load i64, ptr %x
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  %22 = load i64, ptr %y
  %23 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %21, i64 %22)
  %24 = extractvalue {i64, i1} %23, 1
  br i1 %24, label %36, label %29
25:
  %26 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !54
  unreachable
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !52
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !53
  unreachable
29:
  %30 = extractvalue {i64, i1} %23, 0
  store i64 %30, ptr %4
  %31 = load i64, ptr %a
  store i64 %31, ptr %5
  %32 = load i64, ptr %4
  %33 = load i64, ptr %5
  %34 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %32, i64 %33)
  %35 = extractvalue {i64, i1} %34, 1
  br i1 %35, label %45, label %38
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !52
  store ptr addrspace(1) %37, ptr %9
  br label %25
38:
  %39 = extractvalue {i64, i1} %34, 0
  store i64 %39, ptr %6
  %40 = load i64, ptr %b
  store i64 %40, ptr %7
  %41 = load i64, ptr %6
  %42 = load i64, ptr %7
  %43 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %41, i64 %42)
  %44 = extractvalue {i64, i1} %43, 1
  br i1 %44, label %50, label %47
45:
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !52
  store ptr addrspace(1) %46, ptr %9
  br label %25
47:
  %48 = extractvalue {i64, i1} %43, 0
  store i64 %48, ptr %8
  %49 = load i64, ptr %8
  ret i64 %49
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !52
  store ptr addrspace(1) %51, ptr %9
  br label %25
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 4, column: 9, scope: !5)
!14 = !DILocation(line: 0, column: 0, scope: !5)
!15 = !DILocation(line: 4, column: 9, scope: !5)
!16 = !DILocation(line: 5, column: 11, scope: !5)
!17 = !DILocation(line: 5, column: 4, scope: !5)
!18 = !DILocation(line: 0, column: 0, scope: !7)
!19 = !DILocation(line: 12, column: 16, scope: !7)
!20 = !DILocation(line: 13, column: 10, scope: !7)
!21 = !DILocation(line: 14, column: 16, scope: !7)
!22 = !DILocation(line: 14, column: 16, scope: !7)
!23 = !DILocation(line: 14, column: 16, scope: !7)
!24 = !DILocation(line: 14, column: 16, scope: !7)
!25 = !DILocation(line: 14, column: 16, scope: !7)
!26 = !DILocation(line: 14, column: 16, scope: !7)
!27 = !DILocation(line: 14, column: 16, scope: !7)
!28 = !DILocation(line: 14, column: 16, scope: !7)
!29 = !DILocation(line: 16, column: 19, scope: !7)
!30 = !DILocation(line: 16, column: 19, scope: !7)
!31 = !DILocation(line: 16, column: 19, scope: !7)
!32 = !DILocation(line: 16, column: 19, scope: !7)
!33 = !DILocation(line: 16, column: 19, scope: !7)
!34 = !DILocation(line: 16, column: 19, scope: !7)
!35 = !DILocation(line: 16, column: 19, scope: !7)
!36 = !DILocation(line: 16, column: 19, scope: !7)
!37 = !DILocation(line: 16, column: 19, scope: !7)
!38 = !DILocation(line: 16, column: 19, scope: !7)
!39 = !DILocation(line: 16, column: 8, scope: !7)
!40 = !DILocation(line: 15, column: 7, scope: !7)
!41 = !DILocation(line: 18, column: 11, scope: !7)
!42 = !DILocation(line: 19, column: 19, scope: !7)
!43 = !DILocation(line: 19, column: 19, scope: !7)
!44 = !DILocation(line: 19, column: 8, scope: !7)
!45 = !DILocation(line: 5, column: 11, scope: !9)
!46 = !DILocation(line: 5, column: 11, scope: !9)
!47 = !DILocation(line: 0, column: 0, scope: !9)
!48 = !DILocation(line: 5, column: 11, scope: !9)
!49 = !DILocation(line: 7, column: 15, scope: !9)
!50 = !DILocation(line: 7, column: 8, scope: !9)
!51 = !DILocation(line: 10, column: 4, scope: !9)
!52 = !DILocation(line: 0, column: 0, scope: !11)
!53 = !DILocation(line: 7, column: 15, scope: !11)
!54 = !DILocation(line: 9, column: 8, scope: !11)
