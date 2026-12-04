@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
@_Bi04root4 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !15
  %val = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %p = alloca i64
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %67, label %15
15:
  store i64 10, ptr addrspace(1) %val
  %16 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !18
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 3
  %19 = getelementptr inbounds {ptr addrspace(1)}, ptr %18, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %19
  %20 = bitcast ptr @_Bi04root0 to ptr
  %21 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 0
  store ptr %20, ptr %21
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 1
  store ptr @.anonFunction1, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %17, i32 0, i32 2
  store i64 1, ptr %23
  %24 = addrspacecast ptr %17 to ptr addrspace(1)
  %25 = getelementptr i8, ptr addrspace(1) %24, i64 648518346341351429
  store ptr addrspace(1) %25, ptr %2
  %26 = load ptr addrspace(1), ptr %2
  %27 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %26), !dbg !19
  store ptr addrspace(1) %27, ptr %f
  store i64 1, ptr %p
  br label %28
28:
  %29 = load ptr addrspace(1), ptr %f
  %30 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %29), !dbg !20
  br i1 %30, label %31, label %45
31:
  %32 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %32, ptr %f.1
  %33 = load ptr addrspace(1), ptr %f.1
  %34 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %33, i64 72057594037927928)
  %35 = addrspacecast ptr addrspace(1) %34 to ptr
  %36 = bitcast ptr %35 to ptr
  %37 = getelementptr inbounds {ptr, ptr}, ptr %36, i32 0, i32 0
  %38 = load ptr, ptr %37
  %39 = getelementptr inbounds {ptr, ptr}, ptr %36, i32 0, i32 1
  %40 = load ptr, ptr %39
  %41 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %38, i32 0, i32 1
  %42 = load ptr addrspace(1), ptr %f.1
  %43 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %42, i64 4)
  %44 = icmp ne ptr addrspace(1) %43, null
  br i1 %44, label %102, label %106
45:
  %46 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %46, ptr %f.2
  br label %47
47:
  %48 = load ptr addrspace(1), ptr %f
  %49 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %48, i64 72057594037927928)
  %50 = addrspacecast ptr addrspace(1) %49 to ptr
  %51 = bitcast ptr %50 to ptr
  %52 = getelementptr inbounds {ptr, ptr}, ptr %51, i32 0, i32 0
  %53 = load ptr, ptr %52
  %54 = getelementptr inbounds {ptr, ptr}, ptr %51, i32 0, i32 1
  %55 = load ptr, ptr %54
  %56 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %53, i32 0, i32 1
  %57 = load i64, ptr %p
  %58 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %57), !dbg !21
  %59 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %58), !dbg !22
  %60 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !23
  %61 = getelementptr inbounds ptr addrspace(1), ptr %60, i64 0
  store ptr addrspace(1) %59, ptr %61
  %62 = load ptr addrspace(1), ptr %f
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !24
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %69, label %74
65:
  %66 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %66), !dbg !42
  unreachable
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !16
  call void @_bal_panic(ptr addrspace(1) %68), !dbg !17
  unreachable
69:
  %70 = bitcast ptr %51 to ptr
  %71 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %70, i32 0, i32 3
  %72 = load ptr, ptr %56
  %73 = call ptr addrspace(1) %72(ptr %55, ptr %60, i64 1, i1 1, ptr %71), !dbg !25
  store ptr addrspace(1) %73, ptr %5
  br label %78
74:
  %75 = addrspacecast ptr addrspace(1) null to ptr
  %76 = load ptr, ptr %56
  %77 = call ptr addrspace(1) %76(ptr %55, ptr %60, i64 1, i1 0, ptr %75), !dbg !26
  store ptr addrspace(1) %77, ptr %5
  br label %78
78:
  %79 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !27
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = load ptr addrspace(1), ptr %5
  %84 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %83), !dbg !28
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %82, i64 0, i64 0
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %6
  %89 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !29
  store ptr addrspace(1) null, ptr %7
  %90 = load i64, ptr addrspace(1) %val
  store i64 %90, ptr %8
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !30
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = load i64, ptr %8
  %96 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %95), !dbg !31
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %9
  %101 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !32
  store ptr addrspace(1) null, ptr %10
  ret void
102:
  %103 = load ptr addrspace(1), ptr %f.1
  %104 = call i1 @_bal_function_is_closure(ptr addrspace(1) %103), !dbg !33
  %105 = call i1 @llvm.expect.i1(i1 %104, i1 0)
  br i1 %105, label %120, label %126
106:
  %107 = load i64, ptr %p
  %108 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %107), !dbg !36
  %109 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %108), !dbg !37
  %110 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !38
  %111 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 0
  store ptr addrspace(1) %109, ptr %111
  %112 = load ptr addrspace(1), ptr %f.1
  %113 = call i1 @_bal_function_is_closure(ptr addrspace(1) %112), !dbg !39
  %114 = call i1 @llvm.expect.i1(i1 %113, i1 0)
  br i1 %114, label %130, label %135
115:
  %116 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %116, ptr %f
  %117 = load i64, ptr %p
  %118 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %117, i64 1)
  %119 = extractvalue {i64, i1} %118, 1
  br i1 %119, label %143, label %140
120:
  %121 = bitcast ptr %36 to ptr
  %122 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %121, i32 0, i32 3
  %123 = load i64, ptr %p
  %124 = bitcast ptr %40 to ptr
  %125 = call ptr addrspace(1) %124(ptr %122, i64 %123), !dbg !34
  store ptr addrspace(1) %125, ptr %3
  br label %129
126:
  %127 = load i64, ptr %p
  %128 = call ptr addrspace(1) %40(i64 %127), !dbg !35
  store ptr addrspace(1) %128, ptr %3
  br label %129
129:
  br label %115
130:
  %131 = bitcast ptr %36 to ptr
  %132 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %131, i32 0, i32 3
  %133 = load ptr, ptr %41
  %134 = call ptr addrspace(1) %133(ptr %40, ptr %110, i64 1, i1 1, ptr %132), !dbg !40
  store ptr addrspace(1) %134, ptr %3
  br label %139
135:
  %136 = addrspacecast ptr addrspace(1) null to ptr
  %137 = load ptr, ptr %41
  %138 = call ptr addrspace(1) %137(ptr %40, ptr %110, i64 1, i1 0, ptr %136), !dbg !41
  store ptr addrspace(1) %138, ptr %3
  br label %139
139:
  br label %115
140:
  %141 = extractvalue {i64, i1} %118, 0
  store i64 %141, ptr %4
  %142 = load i64, ptr %4
  store i64 %142, ptr %p
  br label %28
143:
  %144 = call ptr addrspace(1) @_bal_panic_construct(i64 5121), !dbg !16
  store ptr addrspace(1) %144, ptr %11
  br label %65
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !43
  %p1 = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %25, label %8
8:
  store i64 %1, ptr addrspace(1) %p1
  %9 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = load i64, ptr addrspace(1) %p1
  %12 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !46
  %13 = addrspacecast ptr addrspace(1) %12 to ptr
  %14 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %13, i32 0, i32 3
  %15 = getelementptr inbounds {ptr addrspace(1), i64}, ptr %14, i32 0, i32 0
  store ptr addrspace(1) %10, ptr %15
  %16 = getelementptr inbounds {ptr addrspace(1), i64}, ptr %14, i32 0, i32 1
  store i64 %11, ptr %16
  %17 = bitcast ptr @_Bi04root0 to ptr
  %18 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %13, i32 0, i32 0
  store ptr %17, ptr %18
  %19 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %13, i32 0, i32 1
  store ptr @.anonFunction2, ptr %19
  %20 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64}}, ptr %13, i32 0, i32 2
  store i64 2, ptr %20
  %21 = addrspacecast ptr %13 to ptr addrspace(1)
  %22 = getelementptr i8, ptr addrspace(1) %21, i64 648518346341351429
  store ptr addrspace(1) %22, ptr %4
  %23 = load ptr addrspace(1), ptr %4
  %24 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %23), !dbg !47
  ret ptr addrspace(1) %24
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !45
  unreachable
}
define internal ptr addrspace(1) @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !48
  %p2 = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %p1 = alloca i64
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %29, label %8
8:
  store i64 %1, ptr addrspace(1) %p2
  %9 = getelementptr {ptr addrspace(1), i64}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = getelementptr {ptr addrspace(1), i64}, ptr addrspace(1) %0, i32 0, i32 1
  %12 = load i64, ptr addrspace(1) %11
  store i64 %12, ptr %p1
  %13 = load i64, ptr %p1
  %14 = load i64, ptr addrspace(1) %p2
  %15 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 3), !dbg !51
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64}}, ptr %16, i32 0, i32 3
  %18 = getelementptr inbounds {ptr addrspace(1), i64, i64}, ptr %17, i32 0, i32 0
  store ptr addrspace(1) %10, ptr %18
  %19 = getelementptr inbounds {ptr addrspace(1), i64, i64}, ptr %17, i32 0, i32 1
  store i64 %13, ptr %19
  %20 = getelementptr inbounds {ptr addrspace(1), i64, i64}, ptr %17, i32 0, i32 2
  store i64 %14, ptr %20
  %21 = bitcast ptr @_Bi04root3 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64}}, ptr %16, i32 0, i32 0
  store ptr %21, ptr %22
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64}}, ptr %16, i32 0, i32 1
  store ptr @.anonFunction3, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64}}, ptr %16, i32 0, i32 2
  store i64 3, ptr %24
  %25 = addrspacecast ptr %16 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 648518346341351429
  store ptr addrspace(1) %26, ptr %4
  %27 = load ptr addrspace(1), ptr %4
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %27), !dbg !52
  ret ptr addrspace(1) %28
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !50
  unreachable
}
define internal ptr addrspace(1) @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !53
  %p3 = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %p1 = alloca i64
  %p2 = alloca i64
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %32, label %8
8:
  store i64 %1, ptr addrspace(1) %p3
  %9 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %10 = load ptr addrspace(1), ptr addrspace(1) %9
  %11 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %12 = load i64, ptr addrspace(1) %11
  store i64 %12, ptr %p1
  %13 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %p2
  %15 = load i64, ptr %p1
  %16 = load i64, ptr %p2
  %17 = load i64, ptr addrspace(1) %p3
  %18 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 4), !dbg !56
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %19, i32 0, i32 3
  %21 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %20, i32 0, i32 0
  store ptr addrspace(1) %10, ptr %21
  %22 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %20, i32 0, i32 1
  store i64 %15, ptr %22
  %23 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %20, i32 0, i32 2
  store i64 %16, ptr %23
  %24 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %20, i32 0, i32 3
  store i64 %17, ptr %24
  %25 = bitcast ptr @_Bi04root4 to ptr
  %26 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %19, i32 0, i32 0
  store ptr %25, ptr %26
  %27 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %19, i32 0, i32 1
  store ptr @.anonFunction4, ptr %27
  %28 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %19, i32 0, i32 2
  store i64 4, ptr %28
  %29 = addrspacecast ptr %19 to ptr addrspace(1)
  %30 = getelementptr i8, ptr addrspace(1) %29, i64 648518346341351429
  store ptr addrspace(1) %30, ptr %4
  %31 = load ptr addrspace(1), ptr %4
  ret ptr addrspace(1) %31
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !54
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !55
  unreachable
}
define internal i64 @.anonFunction4(ptr addrspace(1) %0, i64 %1) !dbg !13 {
  %p4 = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %p1 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %p2 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %p3 = alloca i64
  %9 = alloca i64
  %10 = alloca i64
  %11 = alloca i64
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %30, label %16
16:
  store i64 %1, ptr %p4
  %17 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %18 = load ptr addrspace(1), ptr addrspace(1) %17
  %19 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %20 = load i64, ptr addrspace(1) %19
  store i64 %20, ptr %p1
  %21 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %22 = load i64, ptr addrspace(1) %21
  store i64 %22, ptr %p2
  %23 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %24 = load i64, ptr addrspace(1) %23
  store i64 %24, ptr %p3
  %25 = load i64, ptr addrspace(1) %18
  %26 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %25, i64 2)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %41, label %32
28:
  %29 = load ptr addrspace(1), ptr %12
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !59
  unreachable
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !58
  unreachable
32:
  %33 = extractvalue {i64, i1} %26, 0
  store i64 %33, ptr %3
  %34 = load i64, ptr %3
  store i64 %34, ptr addrspace(1) %18
  %35 = load i64, ptr addrspace(1) %18
  store i64 %35, ptr %4
  %36 = load i64, ptr %p1
  store i64 %36, ptr %5
  %37 = load i64, ptr %4
  %38 = load i64, ptr %5
  %39 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %37, i64 %38)
  %40 = extractvalue {i64, i1} %39, 1
  br i1 %40, label %50, label %43
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !57
  store ptr addrspace(1) %42, ptr %12
  br label %28
43:
  %44 = extractvalue {i64, i1} %39, 0
  store i64 %44, ptr %6
  %45 = load i64, ptr %p2
  store i64 %45, ptr %7
  %46 = load i64, ptr %6
  %47 = load i64, ptr %7
  %48 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %46, i64 %47)
  %49 = extractvalue {i64, i1} %48, 1
  br i1 %49, label %59, label %52
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !57
  store ptr addrspace(1) %51, ptr %12
  br label %28
52:
  %53 = extractvalue {i64, i1} %48, 0
  store i64 %53, ptr %8
  %54 = load i64, ptr %p3
  store i64 %54, ptr %9
  %55 = load i64, ptr %8
  %56 = load i64, ptr %9
  %57 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %55, i64 %56)
  %58 = extractvalue {i64, i1} %57, 1
  br i1 %58, label %67, label %61
59:
  %60 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !57
  store ptr addrspace(1) %60, ptr %12
  br label %28
61:
  %62 = extractvalue {i64, i1} %57, 0
  store i64 %62, ptr %10
  %63 = load i64, ptr %10
  %64 = load i64, ptr %p4
  %65 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %63, i64 %64)
  %66 = extractvalue {i64, i1} %65, 1
  br i1 %66, label %72, label %69
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !57
  store ptr addrspace(1) %68, ptr %12
  br label %28
69:
  %70 = extractvalue {i64, i1} %65, 0
  store i64 %70, ptr %11
  %71 = load i64, ptr %11
  ret i64 %71
72:
  %73 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !57
  store ptr addrspace(1) %73, ptr %12
  br label %28
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/deepNested-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:".anonFunction4", linkageName:".anonFunction4", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 5, column: 16, scope: !5)
!16 = !DILocation(line: 0, column: 0, scope: !5)
!17 = !DILocation(line: 5, column: 16, scope: !5)
!18 = !DILocation(line: 7, column: 13, scope: !5)
!19 = !DILocation(line: 7, column: 11, scope: !5)
!20 = !DILocation(line: 18, column: 12, scope: !5)
!21 = !DILocation(line: 22, column: 15, scope: !5)
!22 = !DILocation(line: 22, column: 15, scope: !5)
!23 = !DILocation(line: 22, column: 15, scope: !5)
!24 = !DILocation(line: 22, column: 15, scope: !5)
!25 = !DILocation(line: 22, column: 15, scope: !5)
!26 = !DILocation(line: 22, column: 15, scope: !5)
!27 = !DILocation(line: 22, column: 15, scope: !5)
!28 = !DILocation(line: 22, column: 15, scope: !5)
!29 = !DILocation(line: 22, column: 4, scope: !5)
!30 = !DILocation(line: 23, column: 15, scope: !5)
!31 = !DILocation(line: 23, column: 15, scope: !5)
!32 = !DILocation(line: 23, column: 4, scope: !5)
!33 = !DILocation(line: 19, column: 12, scope: !5)
!34 = !DILocation(line: 19, column: 12, scope: !5)
!35 = !DILocation(line: 19, column: 12, scope: !5)
!36 = !DILocation(line: 19, column: 12, scope: !5)
!37 = !DILocation(line: 19, column: 12, scope: !5)
!38 = !DILocation(line: 19, column: 12, scope: !5)
!39 = !DILocation(line: 19, column: 12, scope: !5)
!40 = !DILocation(line: 19, column: 12, scope: !5)
!41 = !DILocation(line: 19, column: 12, scope: !5)
!42 = !DILocation(line: 24, column: 0, scope: !5)
!43 = !DILocation(line: 7, column: 13, scope: !7)
!44 = !DILocation(line: 0, column: 0, scope: !7)
!45 = !DILocation(line: 7, column: 13, scope: !7)
!46 = !DILocation(line: 8, column: 15, scope: !7)
!47 = !DILocation(line: 8, column: 8, scope: !7)
!48 = !DILocation(line: 8, column: 15, scope: !9)
!49 = !DILocation(line: 0, column: 0, scope: !9)
!50 = !DILocation(line: 8, column: 15, scope: !9)
!51 = !DILocation(line: 9, column: 19, scope: !9)
!52 = !DILocation(line: 9, column: 12, scope: !9)
!53 = !DILocation(line: 9, column: 19, scope: !11)
!54 = !DILocation(line: 0, column: 0, scope: !11)
!55 = !DILocation(line: 9, column: 19, scope: !11)
!56 = !DILocation(line: 10, column: 23, scope: !11)
!57 = !DILocation(line: 0, column: 0, scope: !13)
!58 = !DILocation(line: 10, column: 23, scope: !13)
!59 = !DILocation(line: 13, column: 16, scope: !13)
