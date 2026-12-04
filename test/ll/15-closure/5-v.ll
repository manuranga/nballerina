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
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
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
  br i1 %10, label %66, label %11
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
  br i1 %25, label %68, label %72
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
  br i1 %39, label %107, label %111
40:
  %41 = load ptr addrspace(1), ptr %res
  %42 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %41), !dbg !29
  store i64 %42, ptr %res.2
  br label %43
43:
  %44 = load ptr addrspace(1), ptr %res
  %45 = addrspacecast ptr addrspace(1) %44 to ptr
  %46 = ptrtoint ptr %45 to i64
  %47 = and i64 %46, 2233785415175766016
  %48 = icmp eq i64 %47, 144115188075855872
  br i1 %48, label %49, label %63
49:
  %50 = load ptr addrspace(1), ptr %res
  %51 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %50), !dbg !41
  store i64 %51, ptr %res.3
  %52 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !42
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 3
  %54 = load ptr addrspace(1), ptr addrspace(1) %53, align 8
  %55 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %56 = load i64, ptr %res.3
  %57 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %56), !dbg !43
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 0
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 1
  store i64 1, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %6
  %62 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %62), !dbg !44
  store ptr addrspace(1) null, ptr %7
  br label %65
63:
  %64 = load ptr addrspace(1), ptr %res
  store ptr addrspace(1) %64, ptr %res.4
  br label %65
65:
  ret void
66:
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !18
  call void @_bal_panic(ptr addrspace(1) %67), !dbg !19
  unreachable
68:
  %69 = load ptr addrspace(1), ptr %f
  %70 = call i1 @_bal_function_is_closure(ptr addrspace(1) %69), !dbg !21
  %71 = call i1 @llvm.expect.i1(i1 %70, i1 0)
  br i1 %71, label %89, label %94
72:
  %73 = and i64 72057594037927935, 5
  %74 = or i64 2449958197289549824, %73
  %75 = getelementptr i8, ptr addrspace(1) null, i64 %74
  %76 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %75), !dbg !24
  %77 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !25
  %78 = getelementptr inbounds ptr addrspace(1), ptr %77, i64 0
  store ptr addrspace(1) %76, ptr %78
  %79 = load ptr addrspace(1), ptr %f
  %80 = call i1 @_bal_function_is_closure(ptr addrspace(1) %79), !dbg !26
  %81 = call i1 @llvm.expect.i1(i1 %80, i1 0)
  br i1 %81, label %97, label %102
82:
  %83 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %83, ptr %res
  %84 = load ptr addrspace(1), ptr %res
  %85 = addrspacecast ptr addrspace(1) %84 to ptr
  %86 = ptrtoint ptr %85 to i64
  %87 = and i64 %86, 2233785415175766016
  %88 = icmp eq i64 %87, 648518346341351424
  br i1 %88, label %26, label %40
89:
  %90 = bitcast ptr %17 to ptr
  %91 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %90, i32 0, i32 3
  %92 = bitcast ptr %21 to ptr
  %93 = call ptr addrspace(1) %92(ptr %91, i64 5), !dbg !22
  store ptr addrspace(1) %93, ptr %2
  br label %96
94:
  %95 = call ptr addrspace(1) %21(i64 5), !dbg !23
  store ptr addrspace(1) %95, ptr %2
  br label %96
96:
  br label %82
97:
  %98 = bitcast ptr %17 to ptr
  %99 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %98, i32 0, i32 3
  %100 = load ptr, ptr %22
  %101 = call ptr addrspace(1) %100(ptr %21, ptr %77, i64 1, i1 1, ptr %99), !dbg !27
  store ptr addrspace(1) %101, ptr %2
  br label %106
102:
  %103 = addrspacecast ptr addrspace(1) null to ptr
  %104 = load ptr, ptr %22
  %105 = call ptr addrspace(1) %104(ptr %21, ptr %77, i64 1, i1 0, ptr %103), !dbg !28
  store ptr addrspace(1) %105, ptr %2
  br label %106
106:
  br label %82
107:
  %108 = load ptr addrspace(1), ptr %res.1
  %109 = call i1 @_bal_function_is_closure(ptr addrspace(1) %108), !dbg !30
  %110 = call i1 @llvm.expect.i1(i1 %109, i1 0)
  br i1 %110, label %133, label %138
111:
  %112 = and i64 72057594037927935, 5
  %113 = or i64 2449958197289549824, %112
  %114 = getelementptr i8, ptr addrspace(1) null, i64 %113
  %115 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %114), !dbg !33
  %116 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !34
  %117 = getelementptr inbounds ptr addrspace(1), ptr %116, i64 0
  store ptr addrspace(1) %115, ptr %117
  %118 = load ptr addrspace(1), ptr %res.1
  %119 = call i1 @_bal_function_is_closure(ptr addrspace(1) %118), !dbg !35
  %120 = call i1 @llvm.expect.i1(i1 %119, i1 0)
  br i1 %120, label %141, label %146
121:
  %122 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !38
  %123 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %122, i64 0, i32 3
  %124 = load ptr addrspace(1), ptr addrspace(1) %123, align 8
  %125 = bitcast ptr addrspace(1) %124 to ptr addrspace(1)
  %126 = load ptr addrspace(1), ptr %3
  %127 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %126), !dbg !39
  %128 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %125, i64 0, i64 0
  store ptr addrspace(1) %127, ptr addrspace(1) %128
  %129 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %122, i64 0, i32 1
  store i64 1, ptr addrspace(1) %129
  %130 = bitcast ptr addrspace(1) %122 to ptr addrspace(1)
  %131 = getelementptr i8, ptr addrspace(1) %130, i64 864691128455135236
  store ptr addrspace(1) %131, ptr %4
  %132 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %132), !dbg !40
  store ptr addrspace(1) null, ptr %5
  br label %43
133:
  %134 = bitcast ptr %31 to ptr
  %135 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %134, i32 0, i32 3
  %136 = bitcast ptr %35 to ptr
  %137 = call ptr addrspace(1) %136(ptr %135, i64 5), !dbg !31
  store ptr addrspace(1) %137, ptr %3
  br label %140
138:
  %139 = call ptr addrspace(1) %35(i64 5), !dbg !32
  store ptr addrspace(1) %139, ptr %3
  br label %140
140:
  br label %121
141:
  %142 = bitcast ptr %31 to ptr
  %143 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %142, i32 0, i32 3
  %144 = load ptr, ptr %36
  %145 = call ptr addrspace(1) %144(ptr %35, ptr %116, i64 1, i1 1, ptr %143), !dbg !36
  store ptr addrspace(1) %145, ptr %3
  br label %150
146:
  %147 = addrspacecast ptr addrspace(1) null to ptr
  %148 = load ptr, ptr %36
  %149 = call ptr addrspace(1) %148(ptr %35, ptr %116, i64 1, i1 0, ptr %147), !dbg !37
  store ptr addrspace(1) %149, ptr %3
  br label %150
150:
  br label %121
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
!29 = !DILocation(line: 15, column: 11, scope: !7)
!30 = !DILocation(line: 16, column: 19, scope: !7)
!31 = !DILocation(line: 16, column: 19, scope: !7)
!32 = !DILocation(line: 16, column: 19, scope: !7)
!33 = !DILocation(line: 16, column: 19, scope: !7)
!34 = !DILocation(line: 16, column: 19, scope: !7)
!35 = !DILocation(line: 16, column: 19, scope: !7)
!36 = !DILocation(line: 16, column: 19, scope: !7)
!37 = !DILocation(line: 16, column: 19, scope: !7)
!38 = !DILocation(line: 16, column: 19, scope: !7)
!39 = !DILocation(line: 16, column: 19, scope: !7)
!40 = !DILocation(line: 16, column: 8, scope: !7)
!41 = !DILocation(line: 20, column: 5, scope: !7)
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
