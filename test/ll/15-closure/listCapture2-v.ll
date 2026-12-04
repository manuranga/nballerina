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
  %7 = alloca ptr addrspace(1)
  %i = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca i8
  %15 = load ptr, ptr @_bal_stack_guard
  %16 = icmp ult ptr %14, %15
  br i1 %16, label %51, label %17
17:
  %18 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !14
  %19 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %18, i64 0, i32 3
  %20 = load ptr addrspace(1), ptr addrspace(1) %19, align 8
  %21 = bitcast ptr addrspace(1) %20 to ptr addrspace(1)
  %22 = getelementptr inbounds [0 x i64], ptr addrspace(1) %21, i64 0, i64 0
  store i64 5, ptr addrspace(1) %22
  %23 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %18, i64 0, i32 1
  store i64 1, ptr addrspace(1) %23
  %24 = bitcast ptr addrspace(1) %18 to ptr addrspace(1)
  %25 = getelementptr i8, ptr addrspace(1) %24, i64 864691128455135236
  store ptr addrspace(1) %25, ptr %2
  %26 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %26, ptr addrspace(1) %arr
  %27 = load ptr addrspace(1), ptr addrspace(1) %arr
  %28 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !15
  %29 = addrspacecast ptr addrspace(1) %28 to ptr
  %30 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 3
  %31 = getelementptr inbounds {ptr addrspace(1)}, ptr %30, i32 0, i32 0
  store ptr addrspace(1) %27, ptr %31
  %32 = bitcast ptr @_Bi04root1 to ptr
  %33 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 0
  store ptr %32, ptr %33
  %34 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 1
  store ptr @.anonFunction1, ptr %34
  %35 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %29, i32 0, i32 2
  store i64 1, ptr %35
  %36 = addrspacecast ptr %29 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 648518346341351429
  store ptr addrspace(1) %37, ptr %3
  %38 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %38, ptr %f1
  %39 = load ptr addrspace(1), ptr %f1
  %40 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %39, i64 72057594037927928)
  %41 = addrspacecast ptr addrspace(1) %40 to ptr
  %42 = bitcast ptr %41 to ptr
  %43 = getelementptr inbounds {ptr, ptr}, ptr %42, i32 0, i32 0
  %44 = load ptr, ptr %43
  %45 = getelementptr inbounds {ptr, ptr}, ptr %42, i32 0, i32 1
  %46 = load ptr, ptr %45
  %47 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %44, i32 0, i32 1
  %48 = load ptr addrspace(1), ptr %f1
  %49 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %48, i64 4)
  %50 = icmp ne ptr addrspace(1) %49, null
  br i1 %50, label %53, label %57
51:
  %52 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %52), !dbg !13
  unreachable
53:
  %54 = load ptr addrspace(1), ptr %f1
  %55 = call i1 @_bal_function_is_closure(ptr addrspace(1) %54), !dbg !16
  %56 = call i1 @llvm.expect.i1(i1 %55, i1 0)
  br i1 %56, label %93, label %98
57:
  %58 = and i64 72057594037927935, 10
  %59 = or i64 2449958197289549824, %58
  %60 = getelementptr i8, ptr addrspace(1) null, i64 %59
  %61 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %60), !dbg !19
  %62 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %63 = getelementptr inbounds ptr addrspace(1), ptr %62, i64 0
  store ptr addrspace(1) %61, ptr %63
  %64 = load ptr addrspace(1), ptr %f1
  %65 = call i1 @_bal_function_is_closure(ptr addrspace(1) %64), !dbg !21
  %66 = call i1 @llvm.expect.i1(i1 %65, i1 0)
  br i1 %66, label %101, label %106
67:
  %68 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %68, ptr %f
  %69 = load ptr addrspace(1), ptr addrspace(1) %arr
  store ptr addrspace(1) %69, ptr %5
  %70 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !24
  %71 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %70, i64 0, i32 3
  %72 = load ptr addrspace(1), ptr addrspace(1) %71, align 8
  %73 = bitcast ptr addrspace(1) %72 to ptr addrspace(1)
  %74 = load ptr addrspace(1), ptr %5
  %75 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %74), !dbg !25
  %76 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %73, i64 0, i64 0
  store ptr addrspace(1) %75, ptr addrspace(1) %76
  %77 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %70, i64 0, i32 1
  store i64 1, ptr addrspace(1) %77
  %78 = bitcast ptr addrspace(1) %70 to ptr addrspace(1)
  %79 = getelementptr i8, ptr addrspace(1) %78, i64 864691128455135236
  store ptr addrspace(1) %79, ptr %6
  %80 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %80), !dbg !26
  store ptr addrspace(1) null, ptr %7
  %81 = load ptr addrspace(1), ptr %f
  %82 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %81, i64 72057594037927928)
  %83 = addrspacecast ptr addrspace(1) %82 to ptr
  %84 = bitcast ptr %83 to ptr
  %85 = getelementptr inbounds {ptr, ptr}, ptr %84, i32 0, i32 0
  %86 = load ptr, ptr %85
  %87 = getelementptr inbounds {ptr, ptr}, ptr %84, i32 0, i32 1
  %88 = load ptr, ptr %87
  %89 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %86, i32 0, i32 1
  %90 = load ptr addrspace(1), ptr %f
  %91 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %90, i64 4)
  %92 = icmp ne ptr addrspace(1) %91, null
  br i1 %92, label %111, label %115
93:
  %94 = bitcast ptr %42 to ptr
  %95 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %94, i32 0, i32 3
  %96 = bitcast ptr %46 to ptr
  %97 = call ptr addrspace(1) %96(ptr %95, i64 10), !dbg !17
  store ptr addrspace(1) %97, ptr %4
  br label %100
98:
  %99 = call ptr addrspace(1) %46(i64 10), !dbg !18
  store ptr addrspace(1) %99, ptr %4
  br label %100
100:
  br label %67
101:
  %102 = bitcast ptr %42 to ptr
  %103 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %102, i32 0, i32 3
  %104 = load ptr, ptr %47
  %105 = call ptr addrspace(1) %104(ptr %46, ptr %62, i64 1, i1 1, ptr %103), !dbg !22
  store ptr addrspace(1) %105, ptr %4
  br label %110
106:
  %107 = addrspacecast ptr addrspace(1) null to ptr
  %108 = load ptr, ptr %47
  %109 = call ptr addrspace(1) %108(ptr %46, ptr %62, i64 1, i1 0, ptr %107), !dbg !23
  store ptr addrspace(1) %109, ptr %4
  br label %110
110:
  br label %67
111:
  %112 = load ptr addrspace(1), ptr %f
  %113 = call i1 @_bal_function_is_closure(ptr addrspace(1) %112), !dbg !27
  %114 = call i1 @llvm.expect.i1(i1 %113, i1 0)
  br i1 %114, label %150, label %155
115:
  %116 = and i64 72057594037927935, 20
  %117 = or i64 2449958197289549824, %116
  %118 = getelementptr i8, ptr addrspace(1) null, i64 %117
  %119 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %118), !dbg !30
  %120 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !31
  %121 = getelementptr inbounds ptr addrspace(1), ptr %120, i64 0
  store ptr addrspace(1) %119, ptr %121
  %122 = load ptr addrspace(1), ptr %f
  %123 = call i1 @_bal_function_is_closure(ptr addrspace(1) %122), !dbg !32
  %124 = call i1 @llvm.expect.i1(i1 %123, i1 0)
  br i1 %124, label %158, label %164
125:
  %126 = load i64, ptr %8
  store i64 %126, ptr %i
  %127 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !37
  %128 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %127, i64 0, i32 3
  %129 = load ptr addrspace(1), ptr addrspace(1) %128, align 8
  %130 = bitcast ptr addrspace(1) %129 to ptr addrspace(1)
  %131 = load i64, ptr %i
  %132 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %131), !dbg !38
  %133 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %130, i64 0, i64 0
  store ptr addrspace(1) %132, ptr addrspace(1) %133
  %134 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %127, i64 0, i32 1
  store i64 1, ptr addrspace(1) %134
  %135 = bitcast ptr addrspace(1) %127 to ptr addrspace(1)
  %136 = getelementptr i8, ptr addrspace(1) %135, i64 864691128455135236
  store ptr addrspace(1) %136, ptr %9
  %137 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %137), !dbg !39
  store ptr addrspace(1) null, ptr %10
  %138 = load ptr addrspace(1), ptr addrspace(1) %arr
  store ptr addrspace(1) %138, ptr %11
  %139 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !40
  %140 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %139, i64 0, i32 3
  %141 = load ptr addrspace(1), ptr addrspace(1) %140, align 8
  %142 = bitcast ptr addrspace(1) %141 to ptr addrspace(1)
  %143 = load ptr addrspace(1), ptr %11
  %144 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %143), !dbg !41
  %145 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %142, i64 0, i64 0
  store ptr addrspace(1) %144, ptr addrspace(1) %145
  %146 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %139, i64 0, i32 1
  store i64 1, ptr addrspace(1) %146
  %147 = bitcast ptr addrspace(1) %139 to ptr addrspace(1)
  %148 = getelementptr i8, ptr addrspace(1) %147, i64 864691128455135236
  store ptr addrspace(1) %148, ptr %12
  %149 = load ptr addrspace(1), ptr %12
  call void @_Bb02ioprintln(ptr addrspace(1) %149), !dbg !42
  store ptr addrspace(1) null, ptr %13
  ret void
150:
  %151 = bitcast ptr %84 to ptr
  %152 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %151, i32 0, i32 3
  %153 = bitcast ptr %88 to ptr
  %154 = call i64 %153(ptr %152, i64 20), !dbg !28
  store i64 %154, ptr %8
  br label %157
155:
  %156 = call i64 %88(i64 20), !dbg !29
  store i64 %156, ptr %8
  br label %157
157:
  br label %125
158:
  %159 = bitcast ptr %84 to ptr
  %160 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %159, i32 0, i32 3
  %161 = load ptr, ptr %89
  %162 = call ptr addrspace(1) %161(ptr %88, ptr %120, i64 1, i1 1, ptr %160), !dbg !33
  %163 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %162), !dbg !34
  store i64 %163, ptr %8
  br label %169
164:
  %165 = addrspacecast ptr addrspace(1) null to ptr
  %166 = load ptr, ptr %89
  %167 = call ptr addrspace(1) %166(ptr %88, ptr %120, i64 1, i1 0, ptr %165), !dbg !35
  %168 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %167), !dbg !36
  store i64 %168, ptr %8
  br label %169
169:
  br label %125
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
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca i64
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %29, label %16
16:
  store i64 %1, ptr %x
  %17 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %18 = load ptr addrspace(1), ptr addrspace(1) %17
  store ptr addrspace(1) %18, ptr %arr
  %19 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %20 = load ptr addrspace(1), ptr addrspace(1) %19
  %21 = load ptr addrspace(1), ptr %arr
  store ptr addrspace(1) %21, ptr %3
  %22 = load i64, ptr addrspace(1) %20
  store i64 %22, ptr %4
  %23 = load i64, ptr %x
  %24 = load i64, ptr %4
  %25 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %23, i64 %24)
  %26 = extractvalue {i64, i1} %25, 1
  br i1 %26, label %43, label %31
27:
  %28 = load ptr addrspace(1), ptr %12
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !52
  unreachable
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !48
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !49
  unreachable
31:
  %32 = extractvalue {i64, i1} %25, 0
  store i64 %32, ptr %5
  %33 = load ptr addrspace(1), ptr %3
  %34 = load i64, ptr %5
  %35 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %34), !dbg !50
  call void @_Bb0m4lang5arraypush(ptr addrspace(1) %33, ptr addrspace(1) %35), !dbg !51
  store ptr addrspace(1) null, ptr %6
  %36 = load ptr addrspace(1), ptr %arr
  store ptr addrspace(1) %36, ptr %7
  %37 = load ptr addrspace(1), ptr %7
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %39 = bitcast ptr addrspace(1) %38 to ptr addrspace(1)
  %40 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 1
  %41 = load i64, ptr addrspace(1) %40, align 8
  %42 = icmp ult i64 0, %41
  br i1 %42, label %45, label %48
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !48
  store ptr addrspace(1) %44, ptr %12
  br label %27
45:
  %46 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %47 = icmp ne ptr addrspace(1) %46, null
  br i1 %47, label %50, label %56
48:
  %49 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !48
  store ptr addrspace(1) %49, ptr %12
  br label %27
50:
  %51 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 3
  %52 = load ptr addrspace(1), ptr addrspace(1) %51, align 8
  %53 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %54 = getelementptr inbounds [0 x i64], ptr addrspace(1) %53, i64 0, i64 0
  %55 = load i64, ptr addrspace(1) %54, align 8
  store i64 %55, ptr %8
  br label %62
56:
  %57 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 0
  %58 = load ptr, ptr addrspace(1) %57, align 8
  %59 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %58, i64 0, i32 6
  %60 = load ptr, ptr %59, align 8
  %61 = call i64 %60(ptr addrspace(1) %37, i64 0)
  store i64 %61, ptr %8
  br label %62
62:
  %63 = load ptr addrspace(1), ptr %arr
  store ptr addrspace(1) %63, ptr %9
  %64 = load ptr addrspace(1), ptr %9
  %65 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 72057594037927928)
  %66 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %67 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 1
  %68 = load i64, ptr addrspace(1) %67, align 8
  %69 = icmp ult i64 1, %68
  br i1 %69, label %70, label %73
70:
  %71 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 4)
  %72 = icmp ne ptr addrspace(1) %71, null
  br i1 %72, label %75, label %81
73:
  %74 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !48
  store ptr addrspace(1) %74, ptr %12
  br label %27
75:
  %76 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 3
  %77 = load ptr addrspace(1), ptr addrspace(1) %76, align 8
  %78 = bitcast ptr addrspace(1) %77 to ptr addrspace(1)
  %79 = getelementptr inbounds [0 x i64], ptr addrspace(1) %78, i64 0, i64 1
  %80 = load i64, ptr addrspace(1) %79, align 8
  store i64 %80, ptr %10
  br label %87
81:
  %82 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 0
  %83 = load ptr, ptr addrspace(1) %82, align 8
  %84 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %83, i64 0, i32 6
  %85 = load ptr, ptr %84, align 8
  %86 = call i64 %85(ptr addrspace(1) %64, i64 1)
  store i64 %86, ptr %10
  br label %87
87:
  %88 = load i64, ptr %8
  %89 = load i64, ptr %10
  %90 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %88, i64 %89)
  %91 = extractvalue {i64, i1} %90, 1
  br i1 %91, label %95, label %92
92:
  %93 = extractvalue {i64, i1} %90, 0
  store i64 %93, ptr %11
  %94 = load i64, ptr %11
  ret i64 %94
95:
  %96 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !48
  store ptr addrspace(1) %96, ptr %12
  br label %27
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
