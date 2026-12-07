@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bt04root2 = external constant {i32, i32, [0 x ptr]}
@_Bi04root3 = external constant {i32}
@_Bi04root4 = external constant {i32}
@_Bi04root5 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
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
  %f.3 = alloca ptr addrspace(1)
  %f.4 = alloca ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %68, label %15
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
  br i1 %44, label %129, label %133
45:
  %46 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %46, ptr %f.2
  br label %47
47:
  %48 = load ptr addrspace(1), ptr %f
  %49 = call i1 @_bal_type_contains(ptr @_Bt04root2, ptr addrspace(1) %48), !dbg !23
  br i1 %49, label %50, label %52
50:
  %51 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %51, ptr %f.3
  ret void
52:
  %53 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %53, ptr %f.4
  %54 = load ptr addrspace(1), ptr %f.4
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 72057594037927928)
  %56 = addrspacecast ptr addrspace(1) %55 to ptr
  %57 = bitcast ptr %56 to ptr
  %58 = getelementptr inbounds {ptr, ptr}, ptr %57, i32 0, i32 0
  %59 = load ptr, ptr %58
  %60 = getelementptr inbounds {ptr, ptr}, ptr %57, i32 0, i32 1
  %61 = load ptr, ptr %60
  %62 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %59, i32 0, i32 1
  %63 = load ptr addrspace(1), ptr %f.4
  %64 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %63, i64 4)
  %65 = icmp ne ptr addrspace(1) %64, null
  br i1 %65, label %70, label %74
66:
  %67 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %67), !dbg !50
  unreachable
68:
  %69 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !18
  call void @_bal_panic(ptr addrspace(1) %69), !dbg !19
  unreachable
70:
  %71 = load ptr addrspace(1), ptr %f.4
  %72 = call i1 @_bal_function_is_closure(ptr addrspace(1) %71), !dbg !24
  %73 = call i1 @llvm.expect.i1(i1 %72, i1 0)
  br i1 %73, label %107, label %113
74:
  %75 = load i64, ptr %p
  %76 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %75), !dbg !27
  %77 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %76), !dbg !28
  %78 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !29
  %79 = getelementptr inbounds ptr addrspace(1), ptr %78, i64 0
  store ptr addrspace(1) %77, ptr %79
  %80 = load ptr addrspace(1), ptr %f.4
  %81 = call i1 @_bal_function_is_closure(ptr addrspace(1) %80), !dbg !30
  %82 = call i1 @llvm.expect.i1(i1 %81, i1 0)
  br i1 %82, label %117, label %123
83:
  %84 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !35
  %85 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %84, i64 0, i32 3
  %86 = load ptr addrspace(1), ptr addrspace(1) %85, align 8
  %87 = bitcast ptr addrspace(1) %86 to ptr addrspace(1)
  %88 = load i64, ptr %5
  %89 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %88), !dbg !36
  %90 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %87, i64 0, i64 0
  store ptr addrspace(1) %89, ptr addrspace(1) %90
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %84, i64 0, i32 1
  store i64 1, ptr addrspace(1) %91
  %92 = bitcast ptr addrspace(1) %84 to ptr addrspace(1)
  %93 = getelementptr i8, ptr addrspace(1) %92, i64 864691128455135236
  store ptr addrspace(1) %93, ptr %6
  %94 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %94), !dbg !37
  store ptr addrspace(1) null, ptr %7
  %95 = load i64, ptr addrspace(1) %val
  store i64 %95, ptr %8
  %96 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !38
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %96, i64 0, i32 3
  %98 = load ptr addrspace(1), ptr addrspace(1) %97, align 8
  %99 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %100 = load i64, ptr %8
  %101 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %100), !dbg !39
  %102 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %99, i64 0, i64 0
  store ptr addrspace(1) %101, ptr addrspace(1) %102
  %103 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %96, i64 0, i32 1
  store i64 1, ptr addrspace(1) %103
  %104 = bitcast ptr addrspace(1) %96 to ptr addrspace(1)
  %105 = getelementptr i8, ptr addrspace(1) %104, i64 864691128455135236
  store ptr addrspace(1) %105, ptr %9
  %106 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %106), !dbg !40
  store ptr addrspace(1) null, ptr %10
  ret void
107:
  %108 = bitcast ptr %57 to ptr
  %109 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %108, i32 0, i32 3
  %110 = load i64, ptr %p
  %111 = bitcast ptr %61 to ptr
  %112 = call i64 %111(ptr %109, i64 %110), !dbg !25
  store i64 %112, ptr %5
  br label %116
113:
  %114 = load i64, ptr %p
  %115 = call i64 %61(i64 %114), !dbg !26
  store i64 %115, ptr %5
  br label %116
116:
  br label %83
117:
  %118 = bitcast ptr %57 to ptr
  %119 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %118, i32 0, i32 3
  %120 = load ptr, ptr %62
  %121 = call ptr addrspace(1) %120(ptr %61, ptr %78, i64 1, i1 1, ptr %119), !dbg !31
  %122 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %121), !dbg !32
  store i64 %122, ptr %5
  br label %128
123:
  %124 = addrspacecast ptr addrspace(1) null to ptr
  %125 = load ptr, ptr %62
  %126 = call ptr addrspace(1) %125(ptr %61, ptr %78, i64 1, i1 0, ptr %124), !dbg !33
  %127 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %126), !dbg !34
  store i64 %127, ptr %5
  br label %128
128:
  br label %83
129:
  %130 = load ptr addrspace(1), ptr %f.1
  %131 = call i1 @_bal_function_is_closure(ptr addrspace(1) %130), !dbg !41
  %132 = call i1 @llvm.expect.i1(i1 %131, i1 0)
  br i1 %132, label %147, label %153
133:
  %134 = load i64, ptr %p
  %135 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %134), !dbg !44
  %136 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %135), !dbg !45
  %137 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !46
  %138 = getelementptr inbounds ptr addrspace(1), ptr %137, i64 0
  store ptr addrspace(1) %136, ptr %138
  %139 = load ptr addrspace(1), ptr %f.1
  %140 = call i1 @_bal_function_is_closure(ptr addrspace(1) %139), !dbg !47
  %141 = call i1 @llvm.expect.i1(i1 %140, i1 0)
  br i1 %141, label %157, label %162
142:
  %143 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %143, ptr %f
  %144 = load i64, ptr %p
  %145 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %144, i64 1)
  %146 = extractvalue {i64, i1} %145, 1
  br i1 %146, label %170, label %167
147:
  %148 = bitcast ptr %36 to ptr
  %149 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %148, i32 0, i32 3
  %150 = load i64, ptr %p
  %151 = bitcast ptr %40 to ptr
  %152 = call ptr addrspace(1) %151(ptr %149, i64 %150), !dbg !42
  store ptr addrspace(1) %152, ptr %3
  br label %156
153:
  %154 = load i64, ptr %p
  %155 = call ptr addrspace(1) %40(i64 %154), !dbg !43
  store ptr addrspace(1) %155, ptr %3
  br label %156
156:
  br label %142
157:
  %158 = bitcast ptr %36 to ptr
  %159 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %158, i32 0, i32 3
  %160 = load ptr, ptr %41
  %161 = call ptr addrspace(1) %160(ptr %40, ptr %137, i64 1, i1 1, ptr %159), !dbg !48
  store ptr addrspace(1) %161, ptr %3
  br label %166
162:
  %163 = addrspacecast ptr addrspace(1) null to ptr
  %164 = load ptr, ptr %41
  %165 = call ptr addrspace(1) %164(ptr %40, ptr %137, i64 1, i1 0, ptr %163), !dbg !49
  store ptr addrspace(1) %165, ptr %3
  br label %166
166:
  br label %142
167:
  %168 = extractvalue {i64, i1} %145, 0
  store i64 %168, ptr %4
  %169 = load i64, ptr %4
  store i64 %169, ptr %p
  br label %28
170:
  %171 = call ptr addrspace(1) @_bal_panic_construct(i64 6145), !dbg !18
  store ptr addrspace(1) %171, ptr %11
  br label %66
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !51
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
  %12 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !54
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
  %24 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %23), !dbg !55
  ret ptr addrspace(1) %24
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !52
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !53
  unreachable
}
define internal ptr addrspace(1) @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !56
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
  %15 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 3), !dbg !59
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64}}, ptr %16, i32 0, i32 3
  %18 = getelementptr inbounds {ptr addrspace(1), i64, i64}, ptr %17, i32 0, i32 0
  store ptr addrspace(1) %10, ptr %18
  %19 = getelementptr inbounds {ptr addrspace(1), i64, i64}, ptr %17, i32 0, i32 1
  store i64 %13, ptr %19
  %20 = getelementptr inbounds {ptr addrspace(1), i64, i64}, ptr %17, i32 0, i32 2
  store i64 %14, ptr %20
  %21 = bitcast ptr @_Bi04root4 to ptr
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
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %27), !dbg !60
  ret ptr addrspace(1) %28
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !58
  unreachable
}
define internal ptr addrspace(1) @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !61
  %p3 = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !62
  %a = bitcast ptr addrspace(1) %4 to ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %p1 = alloca i64
  %p2 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %53, label %10
10:
  store i64 %1, ptr addrspace(1) %p3
  %11 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  %13 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %14 = load i64, ptr addrspace(1) %13
  store i64 %14, ptr %p1
  %15 = getelementptr {ptr addrspace(1), i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %16 = load i64, ptr addrspace(1) %15
  store i64 %16, ptr %p2
  %17 = load i64, ptr %p1
  %18 = load i64, ptr %p2
  %19 = load i64, ptr addrspace(1) %p3
  %20 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 4), !dbg !65
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %21, i32 0, i32 3
  %23 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %22, i32 0, i32 0
  store ptr addrspace(1) %12, ptr %23
  %24 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %22, i32 0, i32 1
  store i64 %17, ptr %24
  %25 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %22, i32 0, i32 2
  store i64 %18, ptr %25
  %26 = getelementptr inbounds {ptr addrspace(1), i64, i64, i64}, ptr %22, i32 0, i32 3
  store i64 %19, ptr %26
  %27 = bitcast ptr @_Bi04root5 to ptr
  %28 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %21, i32 0, i32 0
  store ptr %27, ptr %28
  %29 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %21, i32 0, i32 1
  store ptr @.anonFunction4, ptr %29
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), i64, i64, i64}}, ptr %21, i32 0, i32 2
  store i64 4, ptr %30
  %31 = addrspacecast ptr %21 to ptr addrspace(1)
  %32 = getelementptr i8, ptr addrspace(1) %31, i64 648518346341351429
  store ptr addrspace(1) %32, ptr %5
  %33 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %33, ptr addrspace(1) %a
  %34 = load ptr addrspace(1), ptr addrspace(1) %a
  %35 = load i64, ptr addrspace(1) %p3
  %36 = load i64, ptr %p1
  %37 = load i64, ptr %p2
  %38 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 5), !dbg !66
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %39, i32 0, i32 3
  %41 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %40, i32 0, i32 0
  store ptr addrspace(1) %12, ptr %41
  %42 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %40, i32 0, i32 1
  store ptr addrspace(1) %34, ptr %42
  %43 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %40, i32 0, i32 2
  store i64 %35, ptr %43
  %44 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %40, i32 0, i32 3
  store i64 %36, ptr %44
  %45 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr %40, i32 0, i32 4
  store i64 %37, ptr %45
  %46 = bitcast ptr @_Bi04root5 to ptr
  %47 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %39, i32 0, i32 0
  store ptr %46, ptr %47
  %48 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %39, i32 0, i32 1
  store ptr @.anonFunction5, ptr %48
  %49 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}}, ptr %39, i32 0, i32 2
  store i64 5, ptr %49
  %50 = addrspacecast ptr %39 to ptr addrspace(1)
  %51 = getelementptr i8, ptr addrspace(1) %50, i64 648518346341351429
  store ptr addrspace(1) %51, ptr %6
  %52 = load ptr addrspace(1), ptr %6
  ret ptr addrspace(1) %52
53:
  %54 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !63
  call void @_bal_panic(ptr addrspace(1) %54), !dbg !64
  unreachable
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
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !69
  unreachable
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !67
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !68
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
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !67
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
  %46 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !67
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
  %54 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !67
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
  %62 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !67
  store ptr addrspace(1) %62, ptr %9
  br label %25
63:
  %64 = extractvalue {i64, i1} %59, 0
  store i64 %64, ptr %8
  %65 = load i64, ptr %8
  ret i64 %65
66:
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !67
  store ptr addrspace(1) %67, ptr %9
  br label %25
}
define internal i64 @.anonFunction5(ptr addrspace(1) %0, i64 %1) !dbg !15 {
  %p4 = alloca i64
  %3 = alloca i64
  %a = alloca ptr addrspace(1)
  %p3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %p1 = alloca i64
  %7 = alloca i64
  %p2 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %41, label %15
15:
  store i64 %1, ptr %p4
  %16 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 0
  %17 = load ptr addrspace(1), ptr addrspace(1) %16
  %18 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 1
  %19 = load ptr addrspace(1), ptr addrspace(1) %18
  store ptr addrspace(1) %19, ptr %a
  %20 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 2
  %21 = load i64, ptr addrspace(1) %20
  store i64 %21, ptr %p3
  %22 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 3
  %23 = load i64, ptr addrspace(1) %22
  store i64 %23, ptr %p1
  %24 = getelementptr {ptr addrspace(1), ptr addrspace(1), i64, i64, i64}, ptr addrspace(1) %0, i32 0, i32 4
  %25 = load i64, ptr addrspace(1) %24
  store i64 %25, ptr %p2
  %26 = load i64, ptr addrspace(1) %17
  store i64 %26, ptr %3
  %27 = load ptr addrspace(1), ptr %a
  %28 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %27, i64 72057594037927928)
  %29 = addrspacecast ptr addrspace(1) %28 to ptr
  %30 = bitcast ptr %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr}, ptr %30, i32 0, i32 0
  %32 = load ptr, ptr %31
  %33 = getelementptr inbounds {ptr, ptr}, ptr %30, i32 0, i32 1
  %34 = load ptr, ptr %33
  %35 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %32, i32 0, i32 1
  %36 = load ptr addrspace(1), ptr %a
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 4)
  %38 = icmp ne ptr addrspace(1) %37, null
  br i1 %38, label %43, label %47
39:
  %40 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %40), !dbg !83
  unreachable
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !70
  call void @_bal_panic(ptr addrspace(1) %42), !dbg !71
  unreachable
43:
  %44 = load ptr addrspace(1), ptr %a
  %45 = call i1 @_bal_function_is_closure(ptr addrspace(1) %44), !dbg !72
  %46 = call i1 @llvm.expect.i1(i1 %45, i1 0)
  br i1 %46, label %61, label %67
47:
  %48 = load i64, ptr %p3
  %49 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %48), !dbg !75
  %50 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %49), !dbg !76
  %51 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !77
  %52 = getelementptr inbounds ptr addrspace(1), ptr %51, i64 0
  store ptr addrspace(1) %50, ptr %52
  %53 = load ptr addrspace(1), ptr %a
  %54 = call i1 @_bal_function_is_closure(ptr addrspace(1) %53), !dbg !78
  %55 = call i1 @llvm.expect.i1(i1 %54, i1 0)
  br i1 %55, label %71, label %77
56:
  %57 = load i64, ptr %3
  %58 = load i64, ptr %4
  %59 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %57, i64 %58)
  %60 = extractvalue {i64, i1} %59, 1
  br i1 %60, label %91, label %83
61:
  %62 = bitcast ptr %30 to ptr
  %63 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %62, i32 0, i32 3
  %64 = load i64, ptr %p3
  %65 = bitcast ptr %34 to ptr
  %66 = call i64 %65(ptr %63, i64 %64), !dbg !73
  store i64 %66, ptr %4
  br label %70
67:
  %68 = load i64, ptr %p3
  %69 = call i64 %34(i64 %68), !dbg !74
  store i64 %69, ptr %4
  br label %70
70:
  br label %56
71:
  %72 = bitcast ptr %30 to ptr
  %73 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %72, i32 0, i32 3
  %74 = load ptr, ptr %35
  %75 = call ptr addrspace(1) %74(ptr %34, ptr %51, i64 1, i1 1, ptr %73), !dbg !79
  %76 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %75), !dbg !80
  store i64 %76, ptr %4
  br label %82
77:
  %78 = addrspacecast ptr addrspace(1) null to ptr
  %79 = load ptr, ptr %35
  %80 = call ptr addrspace(1) %79(ptr %34, ptr %51, i64 1, i1 0, ptr %78), !dbg !81
  %81 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %80), !dbg !82
  store i64 %81, ptr %4
  br label %82
82:
  br label %56
83:
  %84 = extractvalue {i64, i1} %59, 0
  store i64 %84, ptr %5
  %85 = load i64, ptr %5
  store i64 %85, ptr addrspace(1) %17
  %86 = load i64, ptr addrspace(1) %17
  store i64 %86, ptr %6
  %87 = load i64, ptr %6
  %88 = load i64, ptr %p1
  %89 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %87, i64 %88)
  %90 = extractvalue {i64, i1} %89, 1
  br i1 %90, label %99, label %93
91:
  %92 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !70
  store ptr addrspace(1) %92, ptr %11
  br label %39
93:
  %94 = extractvalue {i64, i1} %89, 0
  store i64 %94, ptr %7
  %95 = load i64, ptr %7
  %96 = load i64, ptr %p2
  %97 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %95, i64 %96)
  %98 = extractvalue {i64, i1} %97, 1
  br i1 %98, label %107, label %101
99:
  %100 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !70
  store ptr addrspace(1) %100, ptr %11
  br label %39
101:
  %102 = extractvalue {i64, i1} %97, 0
  store i64 %102, ptr %8
  %103 = load i64, ptr %8
  %104 = load i64, ptr %p3
  %105 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %103, i64 %104)
  %106 = extractvalue {i64, i1} %105, 1
  br i1 %106, label %115, label %109
107:
  %108 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !70
  store ptr addrspace(1) %108, ptr %11
  br label %39
109:
  %110 = extractvalue {i64, i1} %105, 0
  store i64 %110, ptr %9
  %111 = load i64, ptr %9
  %112 = load i64, ptr %p4
  %113 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %111, i64 %112)
  %114 = extractvalue {i64, i1} %113, 1
  br i1 %114, label %120, label %117
115:
  %116 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !70
  store ptr addrspace(1) %116, ptr %11
  br label %39
117:
  %118 = extractvalue {i64, i1} %113, 0
  store i64 %118, ptr %10
  %119 = load i64, ptr %10
  ret i64 %119
120:
  %121 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !70
  store ptr addrspace(1) %121, ptr %11
  br label %39
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/func2-v.bal", directory:".")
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
!15 = distinct !DISubprogram(name:".anonFunction5", linkageName:".anonFunction5", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !16)
!16 = !{}
!17 = !DILocation(line: 5, column: 16, scope: !5)
!18 = !DILocation(line: 0, column: 0, scope: !5)
!19 = !DILocation(line: 5, column: 16, scope: !5)
!20 = !DILocation(line: 7, column: 13, scope: !5)
!21 = !DILocation(line: 7, column: 11, scope: !5)
!22 = !DILocation(line: 22, column: 12, scope: !5)
!23 = !DILocation(line: 26, column: 10, scope: !5)
!24 = !DILocation(line: 29, column: 15, scope: !5)
!25 = !DILocation(line: 29, column: 15, scope: !5)
!26 = !DILocation(line: 29, column: 15, scope: !5)
!27 = !DILocation(line: 29, column: 15, scope: !5)
!28 = !DILocation(line: 29, column: 15, scope: !5)
!29 = !DILocation(line: 29, column: 15, scope: !5)
!30 = !DILocation(line: 29, column: 15, scope: !5)
!31 = !DILocation(line: 29, column: 15, scope: !5)
!32 = !DILocation(line: 29, column: 15, scope: !5)
!33 = !DILocation(line: 29, column: 15, scope: !5)
!34 = !DILocation(line: 29, column: 15, scope: !5)
!35 = !DILocation(line: 29, column: 15, scope: !5)
!36 = !DILocation(line: 29, column: 15, scope: !5)
!37 = !DILocation(line: 29, column: 4, scope: !5)
!38 = !DILocation(line: 30, column: 15, scope: !5)
!39 = !DILocation(line: 30, column: 15, scope: !5)
!40 = !DILocation(line: 30, column: 4, scope: !5)
!41 = !DILocation(line: 23, column: 12, scope: !5)
!42 = !DILocation(line: 23, column: 12, scope: !5)
!43 = !DILocation(line: 23, column: 12, scope: !5)
!44 = !DILocation(line: 23, column: 12, scope: !5)
!45 = !DILocation(line: 23, column: 12, scope: !5)
!46 = !DILocation(line: 23, column: 12, scope: !5)
!47 = !DILocation(line: 23, column: 12, scope: !5)
!48 = !DILocation(line: 23, column: 12, scope: !5)
!49 = !DILocation(line: 23, column: 12, scope: !5)
!50 = !DILocation(line: 31, column: 0, scope: !5)
!51 = !DILocation(line: 7, column: 13, scope: !7)
!52 = !DILocation(line: 0, column: 0, scope: !7)
!53 = !DILocation(line: 7, column: 13, scope: !7)
!54 = !DILocation(line: 8, column: 15, scope: !7)
!55 = !DILocation(line: 8, column: 8, scope: !7)
!56 = !DILocation(line: 8, column: 15, scope: !9)
!57 = !DILocation(line: 0, column: 0, scope: !9)
!58 = !DILocation(line: 8, column: 15, scope: !9)
!59 = !DILocation(line: 9, column: 19, scope: !9)
!60 = !DILocation(line: 9, column: 12, scope: !9)
!61 = !DILocation(line: 9, column: 19, scope: !11)
!62 = !DILocation(line: 9, column: 19, scope: !11)
!63 = !DILocation(line: 0, column: 0, scope: !11)
!64 = !DILocation(line: 9, column: 19, scope: !11)
!65 = !DILocation(line: 10, column: 22, scope: !11)
!66 = !DILocation(line: 14, column: 23, scope: !11)
!67 = !DILocation(line: 0, column: 0, scope: !13)
!68 = !DILocation(line: 10, column: 22, scope: !13)
!69 = !DILocation(line: 13, column: 16, scope: !13)
!70 = !DILocation(line: 0, column: 0, scope: !15)
!71 = !DILocation(line: 14, column: 23, scope: !15)
!72 = !DILocation(line: 15, column: 32, scope: !15)
!73 = !DILocation(line: 15, column: 32, scope: !15)
!74 = !DILocation(line: 15, column: 32, scope: !15)
!75 = !DILocation(line: 15, column: 32, scope: !15)
!76 = !DILocation(line: 15, column: 32, scope: !15)
!77 = !DILocation(line: 15, column: 32, scope: !15)
!78 = !DILocation(line: 15, column: 32, scope: !15)
!79 = !DILocation(line: 15, column: 32, scope: !15)
!80 = !DILocation(line: 15, column: 32, scope: !15)
!81 = !DILocation(line: 15, column: 32, scope: !15)
!82 = !DILocation(line: 15, column: 32, scope: !15)
!83 = !DILocation(line: 17, column: 16, scope: !15)
