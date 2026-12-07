@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare void @_Bb0m4lang5arraypush(ptr addrspace(1), ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %arr = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %i = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %49, label %15
15:
  %16 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !14
  %17 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 3
  %18 = load ptr addrspace(1), ptr addrspace(1) %17, align 8
  %19 = bitcast ptr addrspace(1) %18 to ptr addrspace(1)
  %20 = getelementptr inbounds [0 x i64], ptr addrspace(1) %19, i64 0, i64 0
  store i64 5, ptr addrspace(1) %20
  %21 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 1
  store i64 1, ptr addrspace(1) %21
  %22 = bitcast ptr addrspace(1) %16 to ptr addrspace(1)
  %23 = getelementptr i8, ptr addrspace(1) %22, i64 864691128455135236
  store ptr addrspace(1) %23, ptr %2
  %24 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %24, ptr addrspace(1) %arr
  %25 = load ptr addrspace(1), ptr addrspace(1) %arr
  %26 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !15
  %27 = addrspacecast ptr addrspace(1) %26 to ptr
  %28 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %27, i32 0, i32 3
  %29 = getelementptr inbounds {ptr addrspace(1)}, ptr %28, i32 0, i32 0
  store ptr addrspace(1) %25, ptr %29
  %30 = bitcast ptr @_Bi04root1 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %27, i32 0, i32 0
  store ptr %30, ptr %31
  %32 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %27, i32 0, i32 1
  store ptr @.anonFunction1, ptr %32
  %33 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %27, i32 0, i32 2
  store i64 1, ptr %33
  %34 = addrspacecast ptr %27 to ptr addrspace(1)
  %35 = getelementptr i8, ptr addrspace(1) %34, i64 648518346341351429
  store ptr addrspace(1) %35, ptr %3
  %36 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %36, ptr %f1
  %37 = load ptr addrspace(1), ptr %f1
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = bitcast ptr %39 to ptr
  %41 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 0
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {ptr, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr, ptr %43
  %45 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %42, i32 0, i32 1
  %46 = load ptr addrspace(1), ptr %f1
  %47 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %46, i64 4)
  %48 = icmp ne ptr addrspace(1) %47, null
  br i1 %48, label %51, label %55
49:
  %50 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %50), !dbg !13
  unreachable
51:
  %52 = load ptr addrspace(1), ptr %f1
  %53 = call i1 @_bal_function_is_closure(ptr addrspace(1) %52), !dbg !16
  %54 = call i1 @llvm.expect.i1(i1 %53, i1 0)
  br i1 %54, label %90, label %95
55:
  %56 = and i64 72057594037927935, 10
  %57 = or i64 2449958197289549824, %56
  %58 = getelementptr i8, ptr addrspace(1) null, i64 %57
  %59 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %58), !dbg !19
  %60 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %61 = getelementptr inbounds ptr addrspace(1), ptr %60, i64 0
  store ptr addrspace(1) %59, ptr %61
  %62 = load ptr addrspace(1), ptr %f1
  %63 = call i1 @_bal_function_is_closure(ptr addrspace(1) %62), !dbg !21
  %64 = call i1 @llvm.expect.i1(i1 %63, i1 0)
  br i1 %64, label %98, label %103
65:
  %66 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %66, ptr %f
  %67 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !24
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 3
  %69 = load ptr addrspace(1), ptr addrspace(1) %68, align 8
  %70 = bitcast ptr addrspace(1) %69 to ptr addrspace(1)
  %71 = load ptr addrspace(1), ptr addrspace(1) %arr
  %72 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %71), !dbg !25
  %73 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %70, i64 0, i64 0
  store ptr addrspace(1) %72, ptr addrspace(1) %73
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %67, i64 0, i32 1
  store i64 1, ptr addrspace(1) %74
  %75 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %76 = getelementptr i8, ptr addrspace(1) %75, i64 864691128455135236
  store ptr addrspace(1) %76, ptr %5
  %77 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %77), !dbg !26
  store ptr addrspace(1) null, ptr %6
  %78 = load ptr addrspace(1), ptr %f
  %79 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %78, i64 72057594037927928)
  %80 = addrspacecast ptr addrspace(1) %79 to ptr
  %81 = bitcast ptr %80 to ptr
  %82 = getelementptr inbounds {ptr, ptr}, ptr %81, i32 0, i32 0
  %83 = load ptr, ptr %82
  %84 = getelementptr inbounds {ptr, ptr}, ptr %81, i32 0, i32 1
  %85 = load ptr, ptr %84
  %86 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %83, i32 0, i32 1
  %87 = load ptr addrspace(1), ptr %f
  %88 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %87, i64 4)
  %89 = icmp ne ptr addrspace(1) %88, null
  br i1 %89, label %108, label %112
90:
  %91 = bitcast ptr %40 to ptr
  %92 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %91, i32 0, i32 3
  %93 = bitcast ptr %44 to ptr
  %94 = call ptr addrspace(1) %93(ptr %92, i64 10), !dbg !17
  store ptr addrspace(1) %94, ptr %4
  br label %97
95:
  %96 = call ptr addrspace(1) %44(i64 10), !dbg !18
  store ptr addrspace(1) %96, ptr %4
  br label %97
97:
  br label %65
98:
  %99 = bitcast ptr %40 to ptr
  %100 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %99, i32 0, i32 3
  %101 = load ptr, ptr %45
  %102 = call ptr addrspace(1) %101(ptr %44, ptr %60, i64 1, i1 1, ptr %100), !dbg !22
  store ptr addrspace(1) %102, ptr %4
  br label %107
103:
  %104 = addrspacecast ptr addrspace(1) null to ptr
  %105 = load ptr, ptr %45
  %106 = call ptr addrspace(1) %105(ptr %44, ptr %60, i64 1, i1 0, ptr %104), !dbg !23
  store ptr addrspace(1) %106, ptr %4
  br label %107
107:
  br label %65
108:
  %109 = load ptr addrspace(1), ptr %f
  %110 = call i1 @_bal_function_is_closure(ptr addrspace(1) %109), !dbg !27
  %111 = call i1 @llvm.expect.i1(i1 %110, i1 0)
  br i1 %111, label %146, label %151
112:
  %113 = and i64 72057594037927935, 20
  %114 = or i64 2449958197289549824, %113
  %115 = getelementptr i8, ptr addrspace(1) null, i64 %114
  %116 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %115), !dbg !30
  %117 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !31
  %118 = getelementptr inbounds ptr addrspace(1), ptr %117, i64 0
  store ptr addrspace(1) %116, ptr %118
  %119 = load ptr addrspace(1), ptr %f
  %120 = call i1 @_bal_function_is_closure(ptr addrspace(1) %119), !dbg !32
  %121 = call i1 @llvm.expect.i1(i1 %120, i1 0)
  br i1 %121, label %154, label %160
122:
  %123 = load i64, ptr %7
  store i64 %123, ptr %i
  %124 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !37
  %125 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %124, i64 0, i32 3
  %126 = load ptr addrspace(1), ptr addrspace(1) %125, align 8
  %127 = bitcast ptr addrspace(1) %126 to ptr addrspace(1)
  %128 = load i64, ptr %i
  %129 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %128), !dbg !38
  %130 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %127, i64 0, i64 0
  store ptr addrspace(1) %129, ptr addrspace(1) %130
  %131 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %124, i64 0, i32 1
  store i64 1, ptr addrspace(1) %131
  %132 = bitcast ptr addrspace(1) %124 to ptr addrspace(1)
  %133 = getelementptr i8, ptr addrspace(1) %132, i64 864691128455135236
  store ptr addrspace(1) %133, ptr %8
  %134 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %134), !dbg !39
  store ptr addrspace(1) null, ptr %9
  %135 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !40
  %136 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %135, i64 0, i32 3
  %137 = load ptr addrspace(1), ptr addrspace(1) %136, align 8
  %138 = bitcast ptr addrspace(1) %137 to ptr addrspace(1)
  %139 = load ptr addrspace(1), ptr addrspace(1) %arr
  %140 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %139), !dbg !41
  %141 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %138, i64 0, i64 0
  store ptr addrspace(1) %140, ptr addrspace(1) %141
  %142 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %135, i64 0, i32 1
  store i64 1, ptr addrspace(1) %142
  %143 = bitcast ptr addrspace(1) %135 to ptr addrspace(1)
  %144 = getelementptr i8, ptr addrspace(1) %143, i64 864691128455135236
  store ptr addrspace(1) %144, ptr %10
  %145 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %145), !dbg !42
  store ptr addrspace(1) null, ptr %11
  ret void
146:
  %147 = bitcast ptr %81 to ptr
  %148 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %147, i32 0, i32 3
  %149 = bitcast ptr %85 to ptr
  %150 = call i64 %149(ptr %148, i64 20), !dbg !28
  store i64 %150, ptr %7
  br label %153
151:
  %152 = call i64 %85(i64 20), !dbg !29
  store i64 %152, ptr %7
  br label %153
153:
  br label %122
154:
  %155 = bitcast ptr %81 to ptr
  %156 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %155, i32 0, i32 3
  %157 = load ptr, ptr %86
  %158 = call ptr addrspace(1) %157(ptr %85, ptr %117, i64 1, i1 1, ptr %156), !dbg !33
  %159 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %158), !dbg !34
  store i64 %159, ptr %7
  br label %165
160:
  %161 = addrspacecast ptr addrspace(1) null to ptr
  %162 = load ptr, ptr %86
  %163 = call ptr addrspace(1) %162(ptr %85, ptr %117, i64 1, i1 0, ptr %161), !dbg !35
  %164 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %163), !dbg !36
  store i64 %164, ptr %7
  br label %165
165:
  br label %122
}
define internal ptr addrspace(1) @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %y = alloca i64
  %3 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !43
  %b = bitcast ptr addrspace(1) %3 to ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %arr = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %18, label %10
10:
  store i64 %1, ptr %y
  %11 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  store ptr addrspace(1) %12, ptr %arr
  %13 = load i64, ptr %y
  %14 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %13, i64 2)
  %15 = extractvalue {i64, i1} %14, 1
  br i1 %15, label %36, label %20
16:
  %17 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !47
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !45
  unreachable
20:
  %21 = extractvalue {i64, i1} %14, 0
  store i64 %21, ptr %4
  %22 = load i64, ptr %4
  store i64 %22, ptr addrspace(1) %b
  %23 = load ptr addrspace(1), ptr %arr
  %24 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !46
  %25 = addrspacecast ptr addrspace(1) %24 to ptr
  %26 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %25, i32 0, i32 3
  %27 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %26, i32 0, i32 0
  store ptr addrspace(1) %23, ptr %27
  %28 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %26, i32 0, i32 1
  store ptr addrspace(1) %b, ptr %28
  %29 = bitcast ptr @_Bi04root3 to ptr
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %25, i32 0, i32 0
  store ptr %29, ptr %30
  %31 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %25, i32 0, i32 1
  store ptr @.anonFunction2, ptr %31
  %32 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %25, i32 0, i32 2
  store i64 2, ptr %32
  %33 = addrspacecast ptr %25 to ptr addrspace(1)
  %34 = getelementptr i8, ptr addrspace(1) %33, i64 648518346341351429
  store ptr addrspace(1) %34, ptr %5
  %35 = load ptr addrspace(1), ptr %5
  ret ptr addrspace(1) %35
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !44
  store ptr addrspace(1) %37, ptr %6
  br label %16
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %x = alloca i64
  %arr = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %25, label %13
13:
  store i64 %1, ptr %x
  %14 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load ptr addrspace(1), ptr addrspace(1) %14
  store ptr addrspace(1) %15, ptr %arr
  %16 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %17 = load ptr addrspace(1), ptr addrspace(1) %16
  %18 = load i64, ptr addrspace(1) %17
  store i64 %18, ptr %3
  %19 = load i64, ptr %x
  %20 = load i64, ptr %3
  %21 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %19, i64 %20)
  %22 = extractvalue {i64, i1} %21, 1
  br i1 %22, label %38, label %27
23:
  %24 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !52
  unreachable
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !48
  call void @_bal_panic(ptr addrspace(1) %26), !dbg !49
  unreachable
27:
  %28 = extractvalue {i64, i1} %21, 0
  store i64 %28, ptr %4
  %29 = load ptr addrspace(1), ptr %arr
  %30 = load i64, ptr %4
  %31 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %30), !dbg !50
  call void @_Bb0m4lang5arraypush(ptr addrspace(1) %29, ptr addrspace(1) %31), !dbg !51
  store ptr addrspace(1) null, ptr %5
  %32 = load ptr addrspace(1), ptr %arr
  %33 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %32, i64 72057594037927928)
  %34 = bitcast ptr addrspace(1) %33 to ptr addrspace(1)
  %35 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 1
  %36 = load i64, ptr addrspace(1) %35, align 8
  %37 = icmp ult i64 0, %36
  br i1 %37, label %40, label %43
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !48
  store ptr addrspace(1) %39, ptr %9
  br label %23
40:
  %41 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %32, i64 4)
  %42 = icmp ne ptr addrspace(1) %41, null
  br i1 %42, label %45, label %51
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !48
  store ptr addrspace(1) %44, ptr %9
  br label %23
45:
  %46 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 3
  %47 = load ptr addrspace(1), ptr addrspace(1) %46, align 8
  %48 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %49 = getelementptr inbounds [0 x i64], ptr addrspace(1) %48, i64 0, i64 0
  %50 = load i64, ptr addrspace(1) %49, align 8
  store i64 %50, ptr %6
  br label %57
51:
  %52 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 0
  %53 = load ptr, ptr addrspace(1) %52, align 8
  %54 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %53, i64 0, i32 6
  %55 = load ptr, ptr %54, align 8
  %56 = call i64 %55(ptr addrspace(1) %32, i64 0)
  store i64 %56, ptr %6
  br label %57
57:
  %58 = load ptr addrspace(1), ptr %arr
  %59 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %58, i64 72057594037927928)
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %60, i64 0, i32 1
  %62 = load i64, ptr addrspace(1) %61, align 8
  %63 = icmp ult i64 1, %62
  br i1 %63, label %64, label %67
64:
  %65 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %58, i64 4)
  %66 = icmp ne ptr addrspace(1) %65, null
  br i1 %66, label %69, label %75
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !48
  store ptr addrspace(1) %68, ptr %9
  br label %23
69:
  %70 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %60, i64 0, i32 3
  %71 = load ptr addrspace(1), ptr addrspace(1) %70, align 8
  %72 = bitcast ptr addrspace(1) %71 to ptr addrspace(1)
  %73 = getelementptr inbounds [0 x i64], ptr addrspace(1) %72, i64 0, i64 1
  %74 = load i64, ptr addrspace(1) %73, align 8
  store i64 %74, ptr %7
  br label %81
75:
  %76 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %60, i64 0, i32 0
  %77 = load ptr, ptr addrspace(1) %76, align 8
  %78 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %77, i64 0, i32 6
  %79 = load ptr, ptr %78, align 8
  %80 = call i64 %79(ptr addrspace(1) %58, i64 1)
  store i64 %80, ptr %7
  br label %81
81:
  %82 = load i64, ptr %6
  %83 = load i64, ptr %7
  %84 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %82, i64 %83)
  %85 = extractvalue {i64, i1} %84, 1
  br i1 %85, label %89, label %86
86:
  %87 = extractvalue {i64, i1} %84, 0
  store i64 %87, ptr %8
  %88 = load i64, ptr %8
  ret i64 %88
89:
  %90 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !48
  store ptr addrspace(1) %90, ptr %9
  br label %23
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/listCapture2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 4, column: 16, scope: !5)
!14 = !DILocation(line: 5, column: 22, scope: !5)
!15 = !DILocation(line: 6, column: 12, scope: !5)
!16 = !DILocation(line: 13, column: 10, scope: !5)
!17 = !DILocation(line: 13, column: 10, scope: !5)
!18 = !DILocation(line: 13, column: 10, scope: !5)
!19 = !DILocation(line: 13, column: 10, scope: !5)
!20 = !DILocation(line: 13, column: 10, scope: !5)
!21 = !DILocation(line: 13, column: 10, scope: !5)
!22 = !DILocation(line: 13, column: 10, scope: !5)
!23 = !DILocation(line: 13, column: 10, scope: !5)
!24 = !DILocation(line: 14, column: 15, scope: !5)
!25 = !DILocation(line: 14, column: 15, scope: !5)
!26 = !DILocation(line: 14, column: 4, scope: !5)
!27 = !DILocation(line: 15, column: 12, scope: !5)
!28 = !DILocation(line: 15, column: 12, scope: !5)
!29 = !DILocation(line: 15, column: 12, scope: !5)
!30 = !DILocation(line: 15, column: 12, scope: !5)
!31 = !DILocation(line: 15, column: 12, scope: !5)
!32 = !DILocation(line: 15, column: 12, scope: !5)
!33 = !DILocation(line: 15, column: 12, scope: !5)
!34 = !DILocation(line: 15, column: 12, scope: !5)
!35 = !DILocation(line: 15, column: 12, scope: !5)
!36 = !DILocation(line: 15, column: 12, scope: !5)
!37 = !DILocation(line: 16, column: 15, scope: !5)
!38 = !DILocation(line: 16, column: 15, scope: !5)
!39 = !DILocation(line: 16, column: 4, scope: !5)
!40 = !DILocation(line: 17, column: 15, scope: !5)
!41 = !DILocation(line: 17, column: 15, scope: !5)
!42 = !DILocation(line: 17, column: 4, scope: !5)
!43 = !DILocation(line: 6, column: 12, scope: !7)
!44 = !DILocation(line: 0, column: 0, scope: !7)
!45 = !DILocation(line: 6, column: 12, scope: !7)
!46 = !DILocation(line: 8, column: 15, scope: !7)
!47 = !DILocation(line: 12, column: 4, scope: !7)
!48 = !DILocation(line: 0, column: 0, scope: !9)
!49 = !DILocation(line: 8, column: 15, scope: !9)
!50 = !DILocation(line: 9, column: 16, scope: !9)
!51 = !DILocation(line: 9, column: 16, scope: !9)
!52 = !DILocation(line: 11, column: 8, scope: !9)
