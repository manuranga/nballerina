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
  br i1 %14, label %66, label %15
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
  br i1 %44, label %101, label %105
45:
  %46 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %46, ptr %f.2
  %47 = load ptr addrspace(1), ptr %f
  %48 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 72057594037927928)
  %49 = addrspacecast ptr addrspace(1) %48 to ptr
  %50 = bitcast ptr %49 to ptr
  %51 = getelementptr inbounds {ptr, ptr}, ptr %50, i32 0, i32 0
  %52 = load ptr, ptr %51
  %53 = getelementptr inbounds {ptr, ptr}, ptr %50, i32 0, i32 1
  %54 = load ptr, ptr %53
  %55 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %52, i32 0, i32 1
  %56 = load i64, ptr %p
  %57 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %56), !dbg !21
  %58 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %57), !dbg !22
  %59 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !23
  %60 = getelementptr inbounds ptr addrspace(1), ptr %59, i64 0
  store ptr addrspace(1) %58, ptr %60
  %61 = load ptr addrspace(1), ptr %f
  %62 = call i1 @_bal_function_is_closure(ptr addrspace(1) %61), !dbg !24
  %63 = call i1 @llvm.expect.i1(i1 %62, i1 0)
  br i1 %63, label %68, label %73
64:
  %65 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %65), !dbg !42
  unreachable
66:
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !16
  call void @_bal_panic(ptr addrspace(1) %67), !dbg !17
  unreachable
68:
  %69 = bitcast ptr %50 to ptr
  %70 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %69, i32 0, i32 3
  %71 = load ptr, ptr %55
  %72 = call ptr addrspace(1) %71(ptr %54, ptr %59, i64 1, i1 1, ptr %70), !dbg !25
  store ptr addrspace(1) %72, ptr %5
  br label %77
73:
  %74 = addrspacecast ptr addrspace(1) null to ptr
  %75 = load ptr, ptr %55
  %76 = call ptr addrspace(1) %75(ptr %54, ptr %59, i64 1, i1 0, ptr %74), !dbg !26
  store ptr addrspace(1) %76, ptr %5
  br label %77
77:
  %78 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !27
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 3
  %80 = load ptr addrspace(1), ptr addrspace(1) %79, align 8
  %81 = bitcast ptr addrspace(1) %80 to ptr addrspace(1)
  %82 = load ptr addrspace(1), ptr %5
  %83 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %82), !dbg !28
  %84 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %81, i64 0, i64 0
  store ptr addrspace(1) %83, ptr addrspace(1) %84
  %85 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 1
  store i64 1, ptr addrspace(1) %85
  %86 = bitcast ptr addrspace(1) %78 to ptr addrspace(1)
  %87 = getelementptr i8, ptr addrspace(1) %86, i64 864691128455135236
  store ptr addrspace(1) %87, ptr %6
  %88 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %88), !dbg !29
  store ptr addrspace(1) null, ptr %7
  %89 = load i64, ptr addrspace(1) %val
  store i64 %89, ptr %8
  %90 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !30
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 3
  %92 = load ptr addrspace(1), ptr addrspace(1) %91, align 8
  %93 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %94 = load i64, ptr %8
  %95 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %94), !dbg !31
  %96 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %93, i64 0, i64 0
  store ptr addrspace(1) %95, ptr addrspace(1) %96
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 1
  store i64 1, ptr addrspace(1) %97
  %98 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %99 = getelementptr i8, ptr addrspace(1) %98, i64 864691128455135236
  store ptr addrspace(1) %99, ptr %9
  %100 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %100), !dbg !32
  store ptr addrspace(1) null, ptr %10
  ret void
101:
  %102 = load ptr addrspace(1), ptr %f.1
  %103 = call i1 @_bal_function_is_closure(ptr addrspace(1) %102), !dbg !33
  %104 = call i1 @llvm.expect.i1(i1 %103, i1 0)
  br i1 %104, label %119, label %125
105:
  %106 = load i64, ptr %p
  %107 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %106), !dbg !36
  %108 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %107), !dbg !37
  %109 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !38
  %110 = getelementptr inbounds ptr addrspace(1), ptr %109, i64 0
  store ptr addrspace(1) %108, ptr %110
  %111 = load ptr addrspace(1), ptr %f.1
  %112 = call i1 @_bal_function_is_closure(ptr addrspace(1) %111), !dbg !39
  %113 = call i1 @llvm.expect.i1(i1 %112, i1 0)
  br i1 %113, label %129, label %134
114:
  %115 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %115, ptr %f
  %116 = load i64, ptr %p
  %117 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %116, i64 1)
  %118 = extractvalue {i64, i1} %117, 1
  br i1 %118, label %142, label %139
119:
  %120 = bitcast ptr %36 to ptr
  %121 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %120, i32 0, i32 3
  %122 = load i64, ptr %p
  %123 = bitcast ptr %40 to ptr
  %124 = call ptr addrspace(1) %123(ptr %121, i64 %122), !dbg !34
  store ptr addrspace(1) %124, ptr %3
  br label %128
125:
  %126 = load i64, ptr %p
  %127 = call ptr addrspace(1) %40(i64 %126), !dbg !35
  store ptr addrspace(1) %127, ptr %3
  br label %128
128:
  br label %114
129:
  %130 = bitcast ptr %36 to ptr
  %131 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %130, i32 0, i32 3
  %132 = load ptr, ptr %41
  %133 = call ptr addrspace(1) %132(ptr %40, ptr %109, i64 1, i1 1, ptr %131), !dbg !40
  store ptr addrspace(1) %133, ptr %3
  br label %138
134:
  %135 = addrspacecast ptr addrspace(1) null to ptr
  %136 = load ptr, ptr %41
  %137 = call ptr addrspace(1) %136(ptr %40, ptr %109, i64 1, i1 0, ptr %135), !dbg !41
  store ptr addrspace(1) %137, ptr %3
  br label %138
138:
  br label %114
139:
  %140 = extractvalue {i64, i1} %117, 0
  store i64 %140, ptr %4
  %141 = load i64, ptr %4
  store i64 %141, ptr %p
  br label %28
142:
  %143 = call ptr addrspace(1) @_bal_panic_construct(i64 5121), !dbg !16
  store ptr addrspace(1) %143, ptr %11
  br label %64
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
