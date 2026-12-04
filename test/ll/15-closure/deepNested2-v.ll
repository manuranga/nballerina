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
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %49, label %12
12:
  store i64 %1, ptr addrspace(1) %p3
  %13 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %14 = load ptr addrspace(1), ptr addrspace(1) %13
  %15 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %16 = load i64, ptr addrspace(1) %15
  store i64 %16, ptr %p1
  %17 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %18 = load i64, ptr addrspace(1) %17
  store i64 %18, ptr %p2
  %19 = load i64, ptr %p1
  %20 = load i64, ptr %p2
  %21 = load i64, ptr addrspace(1) %p3
  %22 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 4), !dbg !59
  %23 = addrspacecast ptr addrspace(1) %22 to ptr
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %23, i32 0, i32 3
  %25 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %24, i32 0, i32 0
  store ptr addrspace(1) %14, ptr %25
  %26 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %24, i32 0, i32 1
  store i64 %19, ptr %26
  %27 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %24, i32 0, i32 2
  store i64 %20, ptr %27
  %28 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %24, i32 0, i32 3
  store i64 %21, ptr %28
  %29 = bitcast ptr @_Bi04root4 to ptr
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %23, i32 0, i32 0
  store ptr %29, ptr %30
  %31 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %23, i32 0, i32 1
  store ptr @.anonFunction4, ptr %31
  %32 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %23, i32 0, i32 2
  store i64 4, ptr %32
  %33 = addrspacecast ptr %23 to ptr addrspace(1)
  %34 = getelementptr i8, ptr addrspace(1) %33, i64 648518346341351429
  store ptr addrspace(1) %34, ptr %4
  %35 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %35, ptr %a
  %36 = load i64, ptr addrspace(1) %p3
  store i64 %36, ptr %6
  %37 = load ptr addrspace(1), ptr %a
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = bitcast ptr %39 to ptr
  %41 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 0
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr, ptr %43
  %45 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %42, i32 0, i32 1
  %46 = load ptr addrspace(1), ptr %a
  %47 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %46, i64 4)
  %48 = icmp ne ptr addrspace(1) %47, null
  br i1 %48, label %51, label %55
49:
  %50 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %50), !dbg !58
  unreachable
51:
  %52 = load ptr addrspace(1), ptr %a
  %53 = call i1 @_bal_function_is_closure(ptr addrspace(1) %52), !dbg !60
  %54 = call i1 @llvm.expect.i1(i1 %53, i1 0)
  br i1 %54, label %84, label %90
55:
  %56 = load i64, ptr %6
  %57 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %56), !dbg !63
  %58 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %57), !dbg !64
  %59 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !65
  %60 = getelementptr inbounds ptr addrspace(1), ptr %59, i64 0
  store ptr addrspace(1) %58, ptr %60
  %61 = load ptr addrspace(1), ptr %a
  %62 = call i1 @_bal_function_is_closure(ptr addrspace(1) %61), !dbg !66
  %63 = call i1 @llvm.expect.i1(i1 %62, i1 0)
  br i1 %63, label %94, label %100
64:
  %65 = load i64, ptr %7
  store i64 %65, ptr addrspace(1) %b
  %66 = load i64, ptr %p1
  %67 = load i64, ptr %p2
  %68 = load i64, ptr addrspace(1) %p3
  %69 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 5), !dbg !71
  %70 = addrspacecast ptr addrspace(1) %69 to ptr
  %71 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %70, i32 0, i32 3
  %72 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %71, i32 0, i32 0
  store ptr addrspace(1) %14, ptr %72
  %73 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %71, i32 0, i32 1
  store ptr addrspace(1) %b, ptr %73
  %74 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %71, i32 0, i32 2
  store i64 %66, ptr %74
  %75 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %71, i32 0, i32 3
  store i64 %67, ptr %75
  %76 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %71, i32 0, i32 4
  store i64 %68, ptr %76
  %77 = bitcast ptr @_Bi04root4 to ptr
  %78 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %70, i32 0, i32 0
  store ptr %77, ptr %78
  %79 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %70, i32 0, i32 1
  store ptr @.anonFunction5, ptr %79
  %80 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %70, i32 0, i32 2
  store i64 5, ptr %80
  %81 = addrspacecast ptr %70 to ptr addrspace(1)
  %82 = getelementptr i8, ptr addrspace(1) %81, i64 648518346341351429
  store ptr addrspace(1) %82, ptr %8
  %83 = load ptr addrspace(1), ptr %8
  ret ptr addrspace(1) %83
84:
  %85 = bitcast ptr %40 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load i64, ptr %6
  %88 = bitcast ptr %44 to ptr
  %89 = call i64 %88(ptr %86, i64 %87), !dbg !61
  store i64 %89, ptr %7
  br label %93
90:
  %91 = load i64, ptr %6
  %92 = call i64 %44(i64 %91), !dbg !62
  store i64 %92, ptr %7
  br label %93
93:
  br label %64
94:
  %95 = bitcast ptr %40 to ptr
  %96 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %95, i32 0, i32 3
  %97 = load ptr, ptr %45
  %98 = call ptr addrspace(1) %97(ptr %44, ptr %59, i64 1, i1 1, ptr %96), !dbg !67
  %99 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %98), !dbg !68
  store i64 %99, ptr %7
  br label %105
100:
  %101 = addrspacecast ptr addrspace(1) null to ptr
  %102 = load ptr, ptr %45
  %103 = call ptr addrspace(1) %102(ptr %44, ptr %59, i64 1, i1 0, ptr %101), !dbg !69
  %104 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %103), !dbg !70
  store i64 %104, ptr %7
  br label %105
105:
  br label %64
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
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !74
  unreachable
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !72
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !73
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
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !72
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
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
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
  %60 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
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
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
  store ptr addrspace(1) %68, ptr %12
  br label %28
69:
  %70 = extractvalue {i64, i1} %65, 0
  store i64 %70, ptr %11
  %71 = load i64, ptr %11
  ret i64 %71
72:
  %73 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !72
  store ptr addrspace(1) %73, ptr %12
  br label %28
}
define internal i64 @.anonFunction5(ptr addrspace(1) %0, i64 %1) !dbg !15 {
  %p4 = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %p1 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %p2 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %p3 = alloca i64
  %10 = alloca i64
  %11 = alloca i64
  %12 = alloca i64
  %13 = alloca ptr addrspace(1)
  %14 = alloca i8
  %15 = load ptr, ptr @_bal_stack_guard
  %16 = icmp ult ptr %14, %15
  br i1 %16, label %35, label %17
17:
  store i64 %1, ptr %p4
  %18 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %19 = load ptr addrspace(1), ptr addrspace(1) %18
  %20 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %21 = load ptr addrspace(1), ptr addrspace(1) %20
  %22 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %23 = load i64, ptr addrspace(1) %22
  store i64 %23, ptr %p1
  %24 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %25 = load i64, ptr addrspace(1) %24
  store i64 %25, ptr %p2
  %26 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 4
  %27 = load i64, ptr addrspace(1) %26
  store i64 %27, ptr %p3
  %28 = load i64, ptr addrspace(1) %21
  store i64 %28, ptr %3
  %29 = load i64, ptr addrspace(1) %19
  %30 = load i64, ptr %3
  %31 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %29, i64 %30)
  %32 = extractvalue {i64, i1} %31, 1
  br i1 %32, label %46, label %37
33:
  %34 = load ptr addrspace(1), ptr %13
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !77
  unreachable
35:
  %36 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !75
  call void @_bal_panic(ptr addrspace(1) %36), !dbg !76
  unreachable
37:
  %38 = extractvalue {i64, i1} %31, 0
  store i64 %38, ptr %4
  %39 = load i64, ptr %4
  store i64 %39, ptr addrspace(1) %19
  %40 = load i64, ptr addrspace(1) %19
  store i64 %40, ptr %5
  %41 = load i64, ptr %p1
  store i64 %41, ptr %6
  %42 = load i64, ptr %5
  %43 = load i64, ptr %6
  %44 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %42, i64 %43)
  %45 = extractvalue {i64, i1} %44, 1
  br i1 %45, label %55, label %48
46:
  %47 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !75
  store ptr addrspace(1) %47, ptr %13
  br label %33
48:
  %49 = extractvalue {i64, i1} %44, 0
  store i64 %49, ptr %7
  %50 = load i64, ptr %p2
  store i64 %50, ptr %8
  %51 = load i64, ptr %7
  %52 = load i64, ptr %8
  %53 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %51, i64 %52)
  %54 = extractvalue {i64, i1} %53, 1
  br i1 %54, label %64, label %57
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %56, ptr %13
  br label %33
57:
  %58 = extractvalue {i64, i1} %53, 0
  store i64 %58, ptr %9
  %59 = load i64, ptr %p3
  store i64 %59, ptr %10
  %60 = load i64, ptr %9
  %61 = load i64, ptr %10
  %62 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %60, i64 %61)
  %63 = extractvalue {i64, i1} %62, 1
  br i1 %63, label %72, label %66
64:
  %65 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %65, ptr %13
  br label %33
66:
  %67 = extractvalue {i64, i1} %62, 0
  store i64 %67, ptr %11
  %68 = load i64, ptr %11
  %69 = load i64, ptr %p4
  %70 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %68, i64 %69)
  %71 = extractvalue {i64, i1} %70, 1
  br i1 %71, label %77, label %74
72:
  %73 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %73, ptr %13
  br label %33
74:
  %75 = extractvalue {i64, i1} %70, 0
  store i64 %75, ptr %12
  %76 = load i64, ptr %12
  ret i64 %76
77:
  %78 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !75
  store ptr addrspace(1) %78, ptr %13
  br label %33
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
