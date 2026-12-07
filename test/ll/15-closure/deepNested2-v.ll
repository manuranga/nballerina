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
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !17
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
  %16 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !20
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
  %27 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %26), !dbg !21
  store ptr addrspace(1) %27, ptr %f
  store i64 1, ptr %p
  br label %28
28:
  %29 = load ptr addrspace(1), ptr %f
  %30 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %29), !dbg !22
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
  %58 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %57), !dbg !23
  %59 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %58), !dbg !24
  %60 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !25
  %61 = getelementptr inbounds ptr addrspace(1), ptr %60, i64 0
  store ptr addrspace(1) %59, ptr %61
  %62 = load ptr addrspace(1), ptr %f
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !26
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %69, label %74
65:
  %66 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %66), !dbg !44
  unreachable
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !18
  call void @_bal_panic(ptr addrspace(1) %68), !dbg !19
  unreachable
69:
  %70 = bitcast ptr %51 to ptr
  %71 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %70, i32 0, i32 3
  %72 = load ptr, ptr %56
  %73 = call ptr addrspace(1) %72(ptr %55, ptr %60, i64 1, i1 1, ptr %71), !dbg !27
  store ptr addrspace(1) %73, ptr %5
  br label %78
74:
  %75 = addrspacecast ptr addrspace(1) null to ptr
  %76 = load ptr, ptr %56
  %77 = call ptr addrspace(1) %76(ptr %55, ptr %60, i64 1, i1 0, ptr %75), !dbg !28
  store ptr addrspace(1) %77, ptr %5
  br label %78
78:
  %79 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !29
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = load ptr addrspace(1), ptr %5
  %84 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %83), !dbg !30
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %82, i64 0, i64 0
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %6
  %89 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !31
  store ptr addrspace(1) null, ptr %7
  %90 = load i64, ptr addrspace(1) %val
  store i64 %90, ptr %8
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !32
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = load i64, ptr %8
  %96 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %95), !dbg !33
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %9
  %101 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !34
  store ptr addrspace(1) null, ptr %10
  ret void
102:
  %103 = load ptr addrspace(1), ptr %f.1
  %104 = call i1 @_bal_function_is_closure(ptr addrspace(1) %103), !dbg !35
  %105 = call i1 @llvm.expect.i1(i1 %104, i1 0)
  br i1 %105, label %120, label %126
106:
  %107 = load i64, ptr %p
  %108 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %107), !dbg !38
  %109 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %108), !dbg !39
  %110 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !40
  %111 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 0
  store ptr addrspace(1) %109, ptr %111
  %112 = load ptr addrspace(1), ptr %f.1
  %113 = call i1 @_bal_function_is_closure(ptr addrspace(1) %112), !dbg !41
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
  %125 = call ptr addrspace(1) %124(ptr %122, i64 %123), !dbg !36
  store ptr addrspace(1) %125, ptr %3
  br label %129
126:
  %127 = load i64, ptr %p
  %128 = call ptr addrspace(1) %40(i64 %127), !dbg !37
  store ptr addrspace(1) %128, ptr %3
  br label %129
129:
  br label %115
130:
  %131 = bitcast ptr %36 to ptr
  %132 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %131, i32 0, i32 3
  %133 = load ptr, ptr %41
  %134 = call ptr addrspace(1) %133(ptr %40, ptr %110, i64 1, i1 1, ptr %132), !dbg !42
  store ptr addrspace(1) %134, ptr %3
  br label %139
135:
  %136 = addrspacecast ptr addrspace(1) null to ptr
  %137 = load ptr, ptr %41
  %138 = call ptr addrspace(1) %137(ptr %40, ptr %110, i64 1, i1 0, ptr %136), !dbg !43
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
  %144 = call ptr addrspace(1) @_bal_panic_construct(i64 6401), !dbg !18
  store ptr addrspace(1) %144, ptr %11
  br label %65
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !45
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
  %12 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !48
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
  %24 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %23), !dbg !49
  ret ptr addrspace(1) %24
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !46
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !47
  unreachable
}
define internal ptr addrspace(1) @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !50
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
  %15 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 3), !dbg !53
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
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %27), !dbg !54
  ret ptr addrspace(1) %28
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !51
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !52
  unreachable
}
define internal ptr addrspace(1) @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !55
  %p3 = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %a = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %p1 = alloca i64
  %p2 = alloca i64
  %5 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !56
  %b = bitcast ptr addrspace(1) %5 to ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %47, label %11
11:
  store i64 %1, ptr addrspace(1) %p3
  %12 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load ptr addrspace(1), ptr addrspace(1) %12
  %14 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %p1
  %16 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %17 = load i64, ptr addrspace(1) %16
  store i64 %17, ptr %p2
  %18 = load i64, ptr %p1
  %19 = load i64, ptr %p2
  %20 = load i64, ptr addrspace(1) %p3
  %21 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 4), !dbg !59
  %22 = addrspacecast ptr addrspace(1) %21 to ptr
  %23 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %22, i32 0, i32 3
  %24 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %23, i32 0, i32 0
  store ptr addrspace(1) %13, ptr %24
  %25 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %23, i32 0, i32 1
  store i64 %18, ptr %25
  %26 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %23, i32 0, i32 2
  store i64 %19, ptr %26
  %27 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %23, i32 0, i32 3
  store i64 %20, ptr %27
  %28 = bitcast ptr @_Bi04root4 to ptr
  %29 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %22, i32 0, i32 0
  store ptr %28, ptr %29
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %22, i32 0, i32 1
  store ptr @.anonFunction4, ptr %30
  %31 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %22, i32 0, i32 2
  store i64 4, ptr %31
  %32 = addrspacecast ptr %22 to ptr addrspace(1)
  %33 = getelementptr i8, ptr addrspace(1) %32, i64 648518346341351429
  store ptr addrspace(1) %33, ptr %4
  %34 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %34, ptr %a
  %35 = load ptr addrspace(1), ptr %a
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 72057594037927928)
  %37 = addrspacecast ptr addrspace(1) %36 to ptr
  %38 = bitcast ptr %37 to ptr
  %39 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 0
  %40 = load ptr, ptr %39
  %41 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 1
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr addrspace(1), ptr %a
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %53
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %48), !dbg !58
  unreachable
49:
  %50 = load ptr addrspace(1), ptr %a
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !60
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %82, label %88
53:
  %54 = load i64, ptr addrspace(1) %p3
  %55 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %54), !dbg !63
  %56 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %55), !dbg !64
  %57 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !65
  %58 = getelementptr inbounds ptr addrspace(1), ptr %57, i64 0
  store ptr addrspace(1) %56, ptr %58
  %59 = load ptr addrspace(1), ptr %a
  %60 = call i1 @_bal_function_is_closure(ptr addrspace(1) %59), !dbg !66
  %61 = call i1 @llvm.expect.i1(i1 %60, i1 0)
  br i1 %61, label %92, label %98
62:
  %63 = load i64, ptr %6
  store i64 %63, ptr addrspace(1) %b
  %64 = load i64, ptr %p1
  %65 = load i64, ptr %p2
  %66 = load i64, ptr addrspace(1) %p3
  %67 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 5), !dbg !71
  %68 = addrspacecast ptr addrspace(1) %67 to ptr
  %69 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %68, i32 0, i32 3
  %70 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %69, i32 0, i32 0
  store ptr addrspace(1) %13, ptr %70
  %71 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %69, i32 0, i32 1
  store ptr addrspace(1) %b, ptr %71
  %72 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %69, i32 0, i32 2
  store i64 %64, ptr %72
  %73 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %69, i32 0, i32 3
  store i64 %65, ptr %73
  %74 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %69, i32 0, i32 4
  store i64 %66, ptr %74
  %75 = bitcast ptr @_Bi04root4 to ptr
  %76 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %68, i32 0, i32 0
  store ptr %75, ptr %76
  %77 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %68, i32 0, i32 1
  store ptr @.anonFunction5, ptr %77
  %78 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %68, i32 0, i32 2
  store i64 5, ptr %78
  %79 = addrspacecast ptr %68 to ptr addrspace(1)
  %80 = getelementptr i8, ptr addrspace(1) %79, i64 648518346341351429
  store ptr addrspace(1) %80, ptr %7
  %81 = load ptr addrspace(1), ptr %7
  ret ptr addrspace(1) %81
82:
  %83 = bitcast ptr %38 to ptr
  %84 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %83, i32 0, i32 3
  %85 = load i64, ptr addrspace(1) %p3
  %86 = bitcast ptr %42 to ptr
  %87 = call i64 %86(ptr %84, i64 %85), !dbg !61
  store i64 %87, ptr %6
  br label %91
88:
  %89 = load i64, ptr addrspace(1) %p3
  %90 = call i64 %42(i64 %89), !dbg !62
  store i64 %90, ptr %6
  br label %91
91:
  br label %62
92:
  %93 = bitcast ptr %38 to ptr
  %94 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %93, i32 0, i32 3
  %95 = load ptr, ptr %43
  %96 = call ptr addrspace(1) %95(ptr %42, ptr %57, i64 1, i1 1, ptr %94), !dbg !67
  %97 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %96), !dbg !68
  store i64 %97, ptr %6
  br label %103
98:
  %99 = addrspacecast ptr addrspace(1) null to ptr
  %100 = load ptr, ptr %43
  %101 = call ptr addrspace(1) %100(ptr %42, ptr %57, i64 1, i1 0, ptr %99), !dbg !69
  %102 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %101), !dbg !70
  store i64 %102, ptr %6
  br label %103
103:
  br label %62
}
define internal i64 @.anonFunction4(ptr addrspace(1) %0, i64 %1) !dbg !13 {
  %p4 = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %p1 = alloca i64
  %5 = alloca i64
  %p2 = alloca i64
  %6 = alloca i64
  %p3 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %27, label %13
13:
  store i64 %1, ptr %p4
  %14 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load ptr addrspace(1), ptr addrspace(1) %14
  %16 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %17 = load i64, ptr addrspace(1) %16
  store i64 %17, ptr %p1
  %18 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %19 = load i64, ptr addrspace(1) %18
  store i64 %19, ptr %p2
  %20 = getelementptr {ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %21 = load i64, ptr addrspace(1) %20
  store i64 %21, ptr %p3
  %22 = load i64, ptr addrspace(1) %15
  %23 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %22, i64 2)
  %24 = extractvalue {i64, i1} %23, 1
  br i1 %24, label %37, label %29
25:
  %26 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !74
  unreachable
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !72
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !73
  unreachable
29:
  %30 = extractvalue {i64, i1} %23, 0
  store i64 %30, ptr %3
  %31 = load i64, ptr %3
  store i64 %31, ptr addrspace(1) %15
  %32 = load i64, ptr addrspace(1) %15
  store i64 %32, ptr %4
  %33 = load i64, ptr %4
  %34 = load i64, ptr %p1
  %35 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %33, i64 %34)
  %36 = extractvalue {i64, i1} %35, 1
  br i1 %36, label %45, label %39
37:
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !72
  store ptr addrspace(1) %38, ptr %9
  br label %25
39:
  %40 = extractvalue {i64, i1} %35, 0
  store i64 %40, ptr %5
  %41 = load i64, ptr %5
  %42 = load i64, ptr %p2
  %43 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %41, i64 %42)
  %44 = extractvalue {i64, i1} %43, 1
  br i1 %44, label %53, label %47
45:
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
  store ptr addrspace(1) %46, ptr %9
  br label %25
47:
  %48 = extractvalue {i64, i1} %43, 0
  store i64 %48, ptr %6
  %49 = load i64, ptr %6
  %50 = load i64, ptr %p3
  %51 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %49, i64 %50)
  %52 = extractvalue {i64, i1} %51, 1
  br i1 %52, label %61, label %55
53:
  %54 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
  store ptr addrspace(1) %54, ptr %9
  br label %25
55:
  %56 = extractvalue {i64, i1} %51, 0
  store i64 %56, ptr %7
  %57 = load i64, ptr %7
  %58 = load i64, ptr %p4
  %59 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %57, i64 %58)
  %60 = extractvalue {i64, i1} %59, 1
  br i1 %60, label %66, label %63
61:
  %62 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
  store ptr addrspace(1) %62, ptr %9
  br label %25
63:
  %64 = extractvalue {i64, i1} %59, 0
  store i64 %64, ptr %8
  %65 = load i64, ptr %8
  ret i64 %65
66:
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
  store ptr addrspace(1) %67, ptr %9
  br label %25
}
define internal i64 @.anonFunction5(ptr addrspace(1) %0, i64 %1) !dbg !15 {
  %p4 = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %p1 = alloca i64
  %6 = alloca i64
  %p2 = alloca i64
  %7 = alloca i64
  %p3 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %32, label %14
14:
  store i64 %1, ptr %p4
  %15 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %16 = load ptr addrspace(1), ptr addrspace(1) %15
  %17 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %18 = load ptr addrspace(1), ptr addrspace(1) %17
  %19 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %20 = load i64, ptr addrspace(1) %19
  store i64 %20, ptr %p1
  %21 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %22 = load i64, ptr addrspace(1) %21
  store i64 %22, ptr %p2
  %23 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 4
  %24 = load i64, ptr addrspace(1) %23
  store i64 %24, ptr %p3
  %25 = load i64, ptr addrspace(1) %18
  store i64 %25, ptr %3
  %26 = load i64, ptr addrspace(1) %16
  %27 = load i64, ptr %3
  %28 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %26, i64 %27)
  %29 = extractvalue {i64, i1} %28, 1
  br i1 %29, label %42, label %34
30:
  %31 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !77
  unreachable
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !75
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !76
  unreachable
34:
  %35 = extractvalue {i64, i1} %28, 0
  store i64 %35, ptr %4
  %36 = load i64, ptr %4
  store i64 %36, ptr addrspace(1) %16
  %37 = load i64, ptr addrspace(1) %16
  store i64 %37, ptr %5
  %38 = load i64, ptr %5
  %39 = load i64, ptr %p1
  %40 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %38, i64 %39)
  %41 = extractvalue {i64, i1} %40, 1
  br i1 %41, label %50, label %44
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !75
  store ptr addrspace(1) %43, ptr %10
  br label %30
44:
  %45 = extractvalue {i64, i1} %40, 0
  store i64 %45, ptr %6
  %46 = load i64, ptr %6
  %47 = load i64, ptr %p2
  %48 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %46, i64 %47)
  %49 = extractvalue {i64, i1} %48, 1
  br i1 %49, label %58, label %52
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %51, ptr %10
  br label %30
52:
  %53 = extractvalue {i64, i1} %48, 0
  store i64 %53, ptr %7
  %54 = load i64, ptr %7
  %55 = load i64, ptr %p3
  %56 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %54, i64 %55)
  %57 = extractvalue {i64, i1} %56, 1
  br i1 %57, label %66, label %60
58:
  %59 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %59, ptr %10
  br label %30
60:
  %61 = extractvalue {i64, i1} %56, 0
  store i64 %61, ptr %8
  %62 = load i64, ptr %8
  %63 = load i64, ptr %p4
  %64 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %62, i64 %63)
  %65 = extractvalue {i64, i1} %64, 1
  br i1 %65, label %71, label %68
66:
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %67, ptr %10
  br label %30
68:
  %69 = extractvalue {i64, i1} %64, 0
  store i64 %69, ptr %9
  %70 = load i64, ptr %9
  ret i64 %70
71:
  %72 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %72, ptr %10
  br label %30
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/deepNested2-v.bal", directory:".")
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
!15 = distinct !DISubprogram(name:".anonFunction5", linkageName:".anonFunction5", scope: !1, file: !1, line: 15, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !16)
!16 = !{}
!17 = !DILocation(line: 5, column: 16, scope: !5)
!18 = !DILocation(line: 0, column: 0, scope: !5)
!19 = !DILocation(line: 5, column: 16, scope: !5)
!20 = !DILocation(line: 7, column: 13, scope: !5)
!21 = !DILocation(line: 7, column: 11, scope: !5)
!22 = !DILocation(line: 23, column: 12, scope: !5)
!23 = !DILocation(line: 27, column: 15, scope: !5)
!24 = !DILocation(line: 27, column: 15, scope: !5)
!25 = !DILocation(line: 27, column: 15, scope: !5)
!26 = !DILocation(line: 27, column: 15, scope: !5)
!27 = !DILocation(line: 27, column: 15, scope: !5)
!28 = !DILocation(line: 27, column: 15, scope: !5)
!29 = !DILocation(line: 27, column: 15, scope: !5)
!30 = !DILocation(line: 27, column: 15, scope: !5)
!31 = !DILocation(line: 27, column: 4, scope: !5)
!32 = !DILocation(line: 28, column: 15, scope: !5)
!33 = !DILocation(line: 28, column: 15, scope: !5)
!34 = !DILocation(line: 28, column: 4, scope: !5)
!35 = !DILocation(line: 24, column: 12, scope: !5)
!36 = !DILocation(line: 24, column: 12, scope: !5)
!37 = !DILocation(line: 24, column: 12, scope: !5)
!38 = !DILocation(line: 24, column: 12, scope: !5)
!39 = !DILocation(line: 24, column: 12, scope: !5)
!40 = !DILocation(line: 24, column: 12, scope: !5)
!41 = !DILocation(line: 24, column: 12, scope: !5)
!42 = !DILocation(line: 24, column: 12, scope: !5)
!43 = !DILocation(line: 24, column: 12, scope: !5)
!44 = !DILocation(line: 29, column: 0, scope: !5)
!45 = !DILocation(line: 7, column: 13, scope: !7)
!46 = !DILocation(line: 0, column: 0, scope: !7)
!47 = !DILocation(line: 7, column: 13, scope: !7)
!48 = !DILocation(line: 8, column: 15, scope: !7)
!49 = !DILocation(line: 8, column: 8, scope: !7)
!50 = !DILocation(line: 8, column: 15, scope: !9)
!51 = !DILocation(line: 0, column: 0, scope: !9)
!52 = !DILocation(line: 8, column: 15, scope: !9)
!53 = !DILocation(line: 9, column: 19, scope: !9)
!54 = !DILocation(line: 9, column: 12, scope: !9)
!55 = !DILocation(line: 9, column: 19, scope: !11)
!56 = !DILocation(line: 9, column: 19, scope: !11)
!57 = !DILocation(line: 0, column: 0, scope: !11)
!58 = !DILocation(line: 9, column: 19, scope: !11)
!59 = !DILocation(line: 10, column: 22, scope: !11)
!60 = !DILocation(line: 14, column: 24, scope: !11)
!61 = !DILocation(line: 14, column: 24, scope: !11)
!62 = !DILocation(line: 14, column: 24, scope: !11)
!63 = !DILocation(line: 14, column: 24, scope: !11)
!64 = !DILocation(line: 14, column: 24, scope: !11)
!65 = !DILocation(line: 14, column: 24, scope: !11)
!66 = !DILocation(line: 14, column: 24, scope: !11)
!67 = !DILocation(line: 14, column: 24, scope: !11)
!68 = !DILocation(line: 14, column: 24, scope: !11)
!69 = !DILocation(line: 14, column: 24, scope: !11)
!70 = !DILocation(line: 14, column: 24, scope: !11)
!71 = !DILocation(line: 15, column: 23, scope: !11)
!72 = !DILocation(line: 0, column: 0, scope: !13)
!73 = !DILocation(line: 10, column: 22, scope: !13)
!74 = !DILocation(line: 13, column: 16, scope: !13)
!75 = !DILocation(line: 0, column: 0, scope: !15)
!76 = !DILocation(line: 15, column: 23, scope: !15)
!77 = !DILocation(line: 18, column: 16, scope: !15)
