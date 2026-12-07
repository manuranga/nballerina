@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_f1}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_f2}, align 8
@_Bi04root3 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_f3}, align 8
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Bt04root4 = external constant {i32, i32, [0 x ptr]}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %56, label %13
13:
  %14 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !17
  store ptr addrspace(1) %14, ptr %f
  %15 = load ptr addrspace(1), ptr %f
  %16 = call i64 @_B_call(ptr addrspace(1) %15), !dbg !18
  store i64 %16, ptr %1
  %17 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !19
  %18 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %17, i64 0, i32 3
  %19 = load ptr addrspace(1), ptr addrspace(1) %18, align 8
  %20 = bitcast ptr addrspace(1) %19 to ptr addrspace(1)
  %21 = load i64, ptr %1
  %22 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %21), !dbg !20
  %23 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %20, i64 0, i64 0
  store ptr addrspace(1) %22, ptr addrspace(1) %23
  %24 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %17, i64 0, i32 1
  store i64 1, ptr addrspace(1) %24
  %25 = bitcast ptr addrspace(1) %17 to ptr addrspace(1)
  %26 = getelementptr i8, ptr addrspace(1) %25, i64 864691128455135236
  store ptr addrspace(1) %26, ptr %2
  %27 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %27), !dbg !21
  store ptr addrspace(1) null, ptr %3
  %28 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !22
  store ptr addrspace(1) %28, ptr %f
  %29 = load ptr addrspace(1), ptr %f
  %30 = call i64 @_B_call(ptr addrspace(1) %29), !dbg !23
  store i64 %30, ptr %4
  %31 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 3
  %33 = load ptr addrspace(1), ptr addrspace(1) %32, align 8
  %34 = bitcast ptr addrspace(1) %33 to ptr addrspace(1)
  %35 = load i64, ptr %4
  %36 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %35), !dbg !25
  %37 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %34, i64 0, i64 0
  store ptr addrspace(1) %36, ptr addrspace(1) %37
  %38 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 1
  store i64 1, ptr addrspace(1) %38
  %39 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %40 = getelementptr i8, ptr addrspace(1) %39, i64 864691128455135236
  store ptr addrspace(1) %40, ptr %5
  %41 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %41), !dbg !26
  store ptr addrspace(1) null, ptr %6
  %42 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !27
  store ptr addrspace(1) %42, ptr %f
  %43 = load ptr addrspace(1), ptr %f
  %44 = call i64 @_B_call(ptr addrspace(1) %43), !dbg !28
  store i64 %44, ptr %7
  %45 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %46 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %45, i64 0, i32 3
  %47 = load ptr addrspace(1), ptr addrspace(1) %46, align 8
  %48 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %49 = load i64, ptr %7
  %50 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %49), !dbg !30
  %51 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %48, i64 0, i64 0
  store ptr addrspace(1) %50, ptr addrspace(1) %51
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %45, i64 0, i32 1
  store i64 1, ptr addrspace(1) %52
  %53 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %54 = getelementptr i8, ptr addrspace(1) %53, i64 864691128455135236
  store ptr addrspace(1) %54, ptr %8
  %55 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %55), !dbg !31
  store ptr addrspace(1) null, ptr %9
  ret void
56:
  %57 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %57), !dbg !16
  unreachable
}
define internal i64 @_B_call(ptr addrspace(1) %0) !dbg !7 {
  %f = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %86, label %10
10:
  store ptr addrspace(1) %0, ptr %f
  %11 = load ptr addrspace(1), ptr %f
  %12 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %11), !dbg !34
  br i1 %12, label %13, label %27
13:
  %14 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %14, ptr %f.1
  %15 = load ptr addrspace(1), ptr %f.1
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr addrspace(1), ptr %f.1
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 4)
  %26 = icmp ne ptr addrspace(1) %25, null
  br i1 %26, label %114, label %118
27:
  %28 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %28, ptr %f.2
  %29 = load ptr addrspace(1), ptr %f.2
  %30 = call i1 @_bal_type_contains(ptr @_Bt04root4, ptr addrspace(1) %29), !dbg !35
  br i1 %30, label %31, label %56
31:
  %32 = load ptr addrspace(1), ptr %f.2
  store ptr addrspace(1) %32, ptr %3
  %33 = load ptr addrspace(1), ptr %3
  %34 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %33, i64 72057594037927928)
  %35 = addrspacecast ptr addrspace(1) %34 to ptr
  %36 = bitcast ptr %35 to ptr
  %37 = getelementptr inbounds {ptr, ptr}, ptr %36, i32 0, i32 0
  %38 = load ptr, ptr %37
  %39 = getelementptr inbounds {ptr, ptr}, ptr %36, i32 0, i32 1
  %40 = load ptr, ptr %39
  %41 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %38, i32 0, i32 1
  %42 = and i64 72057594037927935, 1
  %43 = or i64 2449958197289549824, %42
  %44 = getelementptr i8, ptr addrspace(1) null, i64 %43
  %45 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %44), !dbg !45
  %46 = and i64 72057594037927935, 2
  %47 = or i64 2449958197289549824, %46
  %48 = getelementptr i8, ptr addrspace(1) null, i64 %47
  %49 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %48), !dbg !46
  %50 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !47
  %51 = getelementptr inbounds ptr addrspace(1), ptr %50, i64 0
  store ptr addrspace(1) %45, ptr %51
  %52 = getelementptr inbounds ptr addrspace(1), ptr %50, i64 1
  store ptr addrspace(1) %49, ptr %52
  %53 = load ptr addrspace(1), ptr %3
  %54 = call i1 @_bal_function_is_closure(ptr addrspace(1) %53), !dbg !48
  %55 = call i1 @llvm.expect.i1(i1 %54, i1 0)
  br i1 %55, label %101, label %107
56:
  %57 = load ptr addrspace(1), ptr %f.2
  store ptr addrspace(1) %57, ptr %4
  %58 = load ptr addrspace(1), ptr %4
  %59 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %58, i64 72057594037927928)
  %60 = addrspacecast ptr addrspace(1) %59 to ptr
  %61 = bitcast ptr %60 to ptr
  %62 = getelementptr inbounds {ptr, ptr}, ptr %61, i32 0, i32 0
  %63 = load ptr, ptr %62
  %64 = getelementptr inbounds {ptr, ptr}, ptr %61, i32 0, i32 1
  %65 = load ptr, ptr %64
  %66 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %63, i32 0, i32 1
  %67 = and i64 72057594037927935, 1
  %68 = or i64 2449958197289549824, %67
  %69 = getelementptr i8, ptr addrspace(1) null, i64 %68
  %70 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %69), !dbg !36
  %71 = and i64 72057594037927935, 2
  %72 = or i64 2449958197289549824, %71
  %73 = getelementptr i8, ptr addrspace(1) null, i64 %72
  %74 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %73), !dbg !37
  %75 = and i64 72057594037927935, 3
  %76 = or i64 2449958197289549824, %75
  %77 = getelementptr i8, ptr addrspace(1) null, i64 %76
  %78 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %77), !dbg !38
  %79 = call ptr @_bal_function_alloc_uniform_args(i64 3), !dbg !39
  %80 = getelementptr inbounds ptr addrspace(1), ptr %79, i64 0
  store ptr addrspace(1) %70, ptr %80
  %81 = getelementptr inbounds ptr addrspace(1), ptr %79, i64 1
  store ptr addrspace(1) %74, ptr %81
  %82 = getelementptr inbounds ptr addrspace(1), ptr %79, i64 2
  store ptr addrspace(1) %78, ptr %82
  %83 = load ptr addrspace(1), ptr %4
  %84 = call i1 @_bal_function_is_closure(ptr addrspace(1) %83), !dbg !40
  %85 = call i1 @llvm.expect.i1(i1 %84, i1 0)
  br i1 %85, label %88, label %94
86:
  %87 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !32
  call void @_bal_panic(ptr addrspace(1) %87), !dbg !33
  unreachable
88:
  %89 = bitcast ptr %61 to ptr
  %90 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %89, i32 0, i32 3
  %91 = load ptr, ptr %66
  %92 = call ptr addrspace(1) %91(ptr %65, ptr %79, i64 3, i1 1, ptr %90), !dbg !41
  %93 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %92), !dbg !42
  store i64 %93, ptr %6
  br label %99
94:
  %95 = addrspacecast ptr addrspace(1) null to ptr
  %96 = load ptr, ptr %66
  %97 = call ptr addrspace(1) %96(ptr %65, ptr %79, i64 3, i1 0, ptr %95), !dbg !43
  %98 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %97), !dbg !44
  store i64 %98, ptr %6
  br label %99
99:
  %100 = load i64, ptr %6
  ret i64 %100
101:
  %102 = bitcast ptr %36 to ptr
  %103 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %102, i32 0, i32 3
  %104 = load ptr, ptr %41
  %105 = call ptr addrspace(1) %104(ptr %40, ptr %50, i64 2, i1 1, ptr %103), !dbg !49
  %106 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %105), !dbg !50
  store i64 %106, ptr %5
  br label %112
107:
  %108 = addrspacecast ptr addrspace(1) null to ptr
  %109 = load ptr, ptr %41
  %110 = call ptr addrspace(1) %109(ptr %40, ptr %50, i64 2, i1 0, ptr %108), !dbg !51
  %111 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %110), !dbg !52
  store i64 %111, ptr %5
  br label %112
112:
  %113 = load i64, ptr %5
  ret i64 %113
114:
  %115 = load ptr addrspace(1), ptr %f.1
  %116 = call i1 @_bal_function_is_closure(ptr addrspace(1) %115), !dbg !53
  %117 = call i1 @llvm.expect.i1(i1 %116, i1 0)
  br i1 %117, label %130, label %135
118:
  %119 = and i64 72057594037927935, 1
  %120 = or i64 2449958197289549824, %119
  %121 = getelementptr i8, ptr addrspace(1) null, i64 %120
  %122 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %121), !dbg !56
  %123 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !57
  %124 = getelementptr inbounds ptr addrspace(1), ptr %123, i64 0
  store ptr addrspace(1) %122, ptr %124
  %125 = load ptr addrspace(1), ptr %f.1
  %126 = call i1 @_bal_function_is_closure(ptr addrspace(1) %125), !dbg !58
  %127 = call i1 @llvm.expect.i1(i1 %126, i1 0)
  br i1 %127, label %138, label %144
128:
  %129 = load i64, ptr %2
  ret i64 %129
130:
  %131 = bitcast ptr %18 to ptr
  %132 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %131, i32 0, i32 3
  %133 = bitcast ptr %22 to ptr
  %134 = call i64 %133(ptr %132, i64 1), !dbg !54
  store i64 %134, ptr %2
  br label %137
135:
  %136 = call i64 %22(i64 1), !dbg !55
  store i64 %136, ptr %2
  br label %137
137:
  br label %128
138:
  %139 = bitcast ptr %18 to ptr
  %140 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %139, i32 0, i32 3
  %141 = load ptr, ptr %23
  %142 = call ptr addrspace(1) %141(ptr %22, ptr %123, i64 1, i1 1, ptr %140), !dbg !59
  %143 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %142), !dbg !60
  store i64 %143, ptr %2
  br label %149
144:
  %145 = addrspacecast ptr addrspace(1) null to ptr
  %146 = load ptr, ptr %23
  %147 = call ptr addrspace(1) %146(ptr %22, ptr %123, i64 1, i1 0, ptr %145), !dbg !61
  %148 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %147), !dbg !62
  store i64 %148, ptr %2
  br label %149
149:
  br label %128
}
define internal i64 @_B_f1(i64 %0) !dbg !9 {
  %i = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %7, label %5
5:
  store i64 %0, ptr %i
  %6 = load i64, ptr %i
  ret i64 %6
7:
  %8 = call ptr addrspace(1) @_bal_panic_construct(i64 6916), !dbg !63
  call void @_bal_panic(ptr addrspace(1) %8), !dbg !64
  unreachable
}
define internal i64 @_B_f2(i64 %0, i64 %1) !dbg !11 {
  %i = alloca i64
  %j = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %i
  store i64 %1, ptr %j
  %9 = load i64, ptr %i
  %10 = load i64, ptr %j
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !67
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 7940), !dbg !65
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !66
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 8193), !dbg !65
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @_B_f3(i64 %0, i64 %1, i64 %2) !dbg !13 {
  %i = alloca i64
  %j = alloca i64
  %k = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %17, label %10
10:
  store i64 %0, ptr %i
  store i64 %1, ptr %j
  store i64 %2, ptr %k
  %11 = load i64, ptr %i
  %12 = load i64, ptr %j
  %13 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %11, i64 %12)
  %14 = extractvalue {i64, i1} %13, 1
  br i1 %14, label %25, label %19
15:
  %16 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !70
  unreachable
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 8964), !dbg !68
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !69
  unreachable
19:
  %20 = extractvalue {i64, i1} %13, 0
  store i64 %20, ptr %4
  %21 = load i64, ptr %4
  %22 = load i64, ptr %k
  %23 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %21, i64 %22)
  %24 = extractvalue {i64, i1} %23, 1
  br i1 %24, label %30, label %27
25:
  %26 = call ptr addrspace(1) @_bal_panic_construct(i64 9217), !dbg !68
  store ptr addrspace(1) %26, ptr %6
  br label %15
27:
  %28 = extractvalue {i64, i1} %23, 0
  store i64 %28, ptr %5
  %29 = load i64, ptr %5
  ret i64 %29
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 9217), !dbg !68
  store ptr addrspace(1) %31, ptr %6
  br label %15
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeTest7-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"call", linkageName:"_B_call", scope: !1, file: !1, line: 15, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"f1", linkageName:"_B_f1", scope: !1, file: !1, line: 27, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"f2", linkageName:"_B_f2", scope: !1, file: !1, line: 31, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"f3", linkageName:"_B_f3", scope: !1, file: !1, line: 35, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 6, column: 16, scope: !5)
!17 = !DILocation(line: 7, column: 14, scope: !5)
!18 = !DILocation(line: 8, column: 15, scope: !5)
!19 = !DILocation(line: 8, column: 15, scope: !5)
!20 = !DILocation(line: 8, column: 15, scope: !5)
!21 = !DILocation(line: 8, column: 4, scope: !5)
!22 = !DILocation(line: 9, column: 6, scope: !5)
!23 = !DILocation(line: 10, column: 15, scope: !5)
!24 = !DILocation(line: 10, column: 15, scope: !5)
!25 = !DILocation(line: 10, column: 15, scope: !5)
!26 = !DILocation(line: 10, column: 4, scope: !5)
!27 = !DILocation(line: 11, column: 6, scope: !5)
!28 = !DILocation(line: 12, column: 15, scope: !5)
!29 = !DILocation(line: 12, column: 15, scope: !5)
!30 = !DILocation(line: 12, column: 15, scope: !5)
!31 = !DILocation(line: 12, column: 4, scope: !5)
!32 = !DILocation(line: 0, column: 0, scope: !7)
!33 = !DILocation(line: 15, column: 9, scope: !7)
!34 = !DILocation(line: 16, column: 9, scope: !7)
!35 = !DILocation(line: 19, column: 14, scope: !7)
!36 = !DILocation(line: 23, column: 15, scope: !7)
!37 = !DILocation(line: 23, column: 15, scope: !7)
!38 = !DILocation(line: 23, column: 15, scope: !7)
!39 = !DILocation(line: 23, column: 15, scope: !7)
!40 = !DILocation(line: 23, column: 15, scope: !7)
!41 = !DILocation(line: 23, column: 15, scope: !7)
!42 = !DILocation(line: 23, column: 15, scope: !7)
!43 = !DILocation(line: 23, column: 15, scope: !7)
!44 = !DILocation(line: 23, column: 15, scope: !7)
!45 = !DILocation(line: 20, column: 15, scope: !7)
!46 = !DILocation(line: 20, column: 15, scope: !7)
!47 = !DILocation(line: 20, column: 15, scope: !7)
!48 = !DILocation(line: 20, column: 15, scope: !7)
!49 = !DILocation(line: 20, column: 15, scope: !7)
!50 = !DILocation(line: 20, column: 15, scope: !7)
!51 = !DILocation(line: 20, column: 15, scope: !7)
!52 = !DILocation(line: 20, column: 15, scope: !7)
!53 = !DILocation(line: 17, column: 15, scope: !7)
!54 = !DILocation(line: 17, column: 15, scope: !7)
!55 = !DILocation(line: 17, column: 15, scope: !7)
!56 = !DILocation(line: 17, column: 15, scope: !7)
!57 = !DILocation(line: 17, column: 15, scope: !7)
!58 = !DILocation(line: 17, column: 15, scope: !7)
!59 = !DILocation(line: 17, column: 15, scope: !7)
!60 = !DILocation(line: 17, column: 15, scope: !7)
!61 = !DILocation(line: 17, column: 15, scope: !7)
!62 = !DILocation(line: 17, column: 15, scope: !7)
!63 = !DILocation(line: 0, column: 0, scope: !9)
!64 = !DILocation(line: 27, column: 9, scope: !9)
!65 = !DILocation(line: 0, column: 0, scope: !11)
!66 = !DILocation(line: 31, column: 9, scope: !11)
!67 = !DILocation(line: 33, column: 0, scope: !11)
!68 = !DILocation(line: 0, column: 0, scope: !13)
!69 = !DILocation(line: 35, column: 9, scope: !13)
!70 = !DILocation(line: 37, column: 0, scope: !13)
