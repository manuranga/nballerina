@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
@_Bi04root3 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %g = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %32, label %8
8:
  %9 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %9, ptr %f
  %10 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 3), !dbg !14
  %11 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 3
  %12 = load ptr addrspace(1), ptr addrspace(1) %11, align 8
  %13 = bitcast ptr addrspace(1) %12 to ptr addrspace(1)
  %14 = getelementptr inbounds [0 x i64], ptr addrspace(1) %13, i64 0, i64 0
  store i64 3, ptr addrspace(1) %14
  %15 = getelementptr inbounds [0 x i64], ptr addrspace(1) %13, i64 0, i64 1
  store i64 4, ptr addrspace(1) %15
  %16 = getelementptr inbounds [0 x i64], ptr addrspace(1) %13, i64 0, i64 2
  store i64 5, ptr addrspace(1) %16
  %17 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 1
  store i64 3, ptr addrspace(1) %17
  %18 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %19 = getelementptr i8, ptr addrspace(1) %18, i64 864691128455135236
  store ptr addrspace(1) %19, ptr %1
  %20 = load ptr addrspace(1), ptr %f
  %21 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %20, i64 72057594037927928)
  %22 = addrspacecast ptr addrspace(1) %21 to ptr
  %23 = bitcast ptr %22 to ptr
  %24 = getelementptr inbounds {ptr, ptr}, ptr %23, i32 0, i32 0
  %25 = load ptr, ptr %24
  %26 = getelementptr inbounds {ptr, ptr}, ptr %23, i32 0, i32 1
  %27 = load ptr, ptr %26
  %28 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %25, i32 0, i32 1
  %29 = load ptr addrspace(1), ptr %f
  %30 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %31 = icmp ne ptr addrspace(1) %30, null
  br i1 %31, label %34, label %38
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !12
  unreachable
34:
  %35 = load ptr addrspace(1), ptr %f
  %36 = call i1 @_bal_function_is_closure(ptr addrspace(1) %35), !dbg !15
  %37 = call i1 @llvm.expect.i1(i1 %36, i1 0)
  br i1 %37, label %83, label %88
38:
  %39 = and i64 72057594037927935, 1
  %40 = or i64 2449958197289549824, %39
  %41 = getelementptr i8, ptr addrspace(1) null, i64 %40
  %42 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %41), !dbg !18
  %43 = and i64 72057594037927935, 2
  %44 = or i64 2449958197289549824, %43
  %45 = getelementptr i8, ptr addrspace(1) null, i64 %44
  %46 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %45), !dbg !19
  %47 = load ptr addrspace(1), ptr %1
  %48 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %47, i64 72057594037927928)
  %49 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i32 0, i32 1
  %51 = load i64, ptr addrspace(1) %50
  %52 = add i64 2, %51
  %53 = call ptr @_bal_function_alloc_uniform_args(i64 %52), !dbg !20
  %54 = getelementptr inbounds ptr addrspace(1), ptr %53, i64 0
  store ptr addrspace(1) %42, ptr %54
  %55 = getelementptr inbounds ptr addrspace(1), ptr %53, i64 1
  store ptr addrspace(1) %46, ptr %55
  call void @_bal_function_add_to_uniform_args(ptr %53, ptr addrspace(1) %49, i64 2), !dbg !21
  %56 = load ptr addrspace(1), ptr %f
  %57 = call i1 @_bal_function_is_closure(ptr addrspace(1) %56), !dbg !22
  %58 = call i1 @llvm.expect.i1(i1 %57, i1 0)
  br i1 %58, label %91, label %96
59:
  %60 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !25
  store ptr addrspace(1) %60, ptr %g
  %61 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 3), !dbg !26
  %62 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %61, i64 0, i32 3
  %63 = load ptr addrspace(1), ptr addrspace(1) %62, align 8
  %64 = bitcast ptr addrspace(1) %63 to ptr addrspace(1)
  %65 = getelementptr inbounds [0 x i64], ptr addrspace(1) %64, i64 0, i64 0
  store i64 3, ptr addrspace(1) %65
  %66 = getelementptr inbounds [0 x i64], ptr addrspace(1) %64, i64 0, i64 1
  store i64 4, ptr addrspace(1) %66
  %67 = getelementptr inbounds [0 x i64], ptr addrspace(1) %64, i64 0, i64 2
  store i64 5, ptr addrspace(1) %67
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %61, i64 0, i32 1
  store i64 3, ptr addrspace(1) %68
  %69 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %70 = getelementptr i8, ptr addrspace(1) %69, i64 864691128455135236
  store ptr addrspace(1) %70, ptr %3
  %71 = load ptr addrspace(1), ptr %g
  %72 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %71, i64 72057594037927928)
  %73 = addrspacecast ptr addrspace(1) %72 to ptr
  %74 = bitcast ptr %73 to ptr
  %75 = getelementptr inbounds {ptr, ptr}, ptr %74, i32 0, i32 0
  %76 = load ptr, ptr %75
  %77 = getelementptr inbounds {ptr, ptr}, ptr %74, i32 0, i32 1
  %78 = load ptr, ptr %77
  %79 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %76, i32 0, i32 1
  %80 = load ptr addrspace(1), ptr %g
  %81 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %80, i64 4)
  %82 = icmp ne ptr addrspace(1) %81, null
  br i1 %82, label %101, label %105
83:
  %84 = bitcast ptr %23 to ptr
  %85 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %84, i32 0, i32 3
  %86 = load ptr addrspace(1), ptr %1
  %87 = bitcast ptr %27 to ptr
  call void %87(ptr %85, i64 1, i64 2, ptr addrspace(1) %86), !dbg !16
  store ptr addrspace(1) null, ptr %2
  br label %90
88:
  %89 = load ptr addrspace(1), ptr %1
  call void %27(i64 1, i64 2, ptr addrspace(1) %89), !dbg !17
  store ptr addrspace(1) null, ptr %2
  br label %90
90:
  br label %59
91:
  %92 = bitcast ptr %23 to ptr
  %93 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %92, i32 0, i32 3
  %94 = load ptr, ptr %28
  %95 = call ptr addrspace(1) %94(ptr %27, ptr %53, i64 %52, i1 1, ptr %93), !dbg !23
  store ptr addrspace(1) %95, ptr %2
  br label %100
96:
  %97 = addrspacecast ptr addrspace(1) null to ptr
  %98 = load ptr, ptr %28
  %99 = call ptr addrspace(1) %98(ptr %27, ptr %53, i64 %52, i1 0, ptr %97), !dbg !24
  store ptr addrspace(1) %99, ptr %2
  br label %100
100:
  br label %59
101:
  %102 = load ptr addrspace(1), ptr %g
  %103 = call i1 @_bal_function_is_closure(ptr addrspace(1) %102), !dbg !27
  %104 = call i1 @llvm.expect.i1(i1 %103, i1 0)
  br i1 %104, label %127, label %132
105:
  %106 = and i64 72057594037927935, 1
  %107 = or i64 2449958197289549824, %106
  %108 = getelementptr i8, ptr addrspace(1) null, i64 %107
  %109 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %108), !dbg !30
  %110 = and i64 72057594037927935, 2
  %111 = or i64 2449958197289549824, %110
  %112 = getelementptr i8, ptr addrspace(1) null, i64 %111
  %113 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %112), !dbg !31
  %114 = load ptr addrspace(1), ptr %3
  %115 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %114, i64 72057594037927928)
  %116 = bitcast ptr addrspace(1) %115 to ptr addrspace(1)
  %117 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %116, i32 0, i32 1
  %118 = load i64, ptr addrspace(1) %117
  %119 = add i64 2, %118
  %120 = call ptr @_bal_function_alloc_uniform_args(i64 %119), !dbg !32
  %121 = getelementptr inbounds ptr addrspace(1), ptr %120, i64 0
  store ptr addrspace(1) %109, ptr %121
  %122 = getelementptr inbounds ptr addrspace(1), ptr %120, i64 1
  store ptr addrspace(1) %113, ptr %122
  call void @_bal_function_add_to_uniform_args(ptr %120, ptr addrspace(1) %116, i64 2), !dbg !33
  %123 = load ptr addrspace(1), ptr %g
  %124 = call i1 @_bal_function_is_closure(ptr addrspace(1) %123), !dbg !34
  %125 = call i1 @llvm.expect.i1(i1 %124, i1 0)
  br i1 %125, label %135, label %140
126:
  ret void
127:
  %128 = bitcast ptr %74 to ptr
  %129 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %128, i32 0, i32 3
  %130 = load ptr addrspace(1), ptr %3
  %131 = bitcast ptr %78 to ptr
  call void %131(ptr %129, i64 1, i64 2, ptr addrspace(1) %130), !dbg !28
  store ptr addrspace(1) null, ptr %4
  br label %134
132:
  %133 = load ptr addrspace(1), ptr %3
  call void %78(i64 1, i64 2, ptr addrspace(1) %133), !dbg !29
  store ptr addrspace(1) null, ptr %4
  br label %134
134:
  br label %126
135:
  %136 = bitcast ptr %74 to ptr
  %137 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %136, i32 0, i32 3
  %138 = load ptr, ptr %79
  %139 = call ptr addrspace(1) %138(ptr %78, ptr %120, i64 %119, i1 1, ptr %137), !dbg !35
  store ptr addrspace(1) %139, ptr %4
  br label %144
140:
  %141 = addrspacecast ptr addrspace(1) null to ptr
  %142 = load ptr, ptr %79
  %143 = call ptr addrspace(1) %142(ptr %78, ptr %120, i64 %119, i1 0, ptr %141), !dbg !36
  store ptr addrspace(1) %143, ptr %4
  br label %144
144:
  br label %126
}
define internal void @_B_foo(i64 %0, ptr addrspace(1) %1) !dbg !7 {
  %init = alloca i64
  %rest = alloca ptr addrspace(1)
  %result = alloca i64
  %3 = alloca i64
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %50, label %14
14:
  store i64 %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %15 = load i64, ptr %init
  store i64 %15, ptr %result
  %16 = load ptr addrspace(1), ptr %rest
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %16), !dbg !39
  %18 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %17), !dbg !40
  store i64 %18, ptr %3
  store i64 0, ptr %i
  br label %19
19:
  %20 = load i64, ptr %i
  %21 = load i64, ptr %3
  %22 = icmp slt i64 %20, %21
  store i1 %22, ptr %4
  %23 = load i1, ptr %4
  br i1 %23, label %36, label %24
24:
  %25 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !41
  %26 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %25, i64 0, i32 3
  %27 = load ptr addrspace(1), ptr addrspace(1) %26, align 8
  %28 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %29 = load i64, ptr %result
  %30 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %29), !dbg !42
  %31 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %28, i64 0, i64 0
  store ptr addrspace(1) %30, ptr addrspace(1) %31
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %25, i64 0, i32 1
  store i64 1, ptr addrspace(1) %32
  %33 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %34 = getelementptr i8, ptr addrspace(1) %33, i64 864691128455135236
  store ptr addrspace(1) %34, ptr %8
  %35 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %35), !dbg !43
  store ptr addrspace(1) null, ptr %9
  ret void
36:
  %37 = load ptr addrspace(1), ptr %rest
  %38 = load i64, ptr %i
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %40 = bitcast ptr addrspace(1) %39 to ptr addrspace(1)
  %41 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  %42 = load i64, ptr addrspace(1) %41, align 8
  %43 = icmp ult i64 %38, %42
  br i1 %43, label %52, label %55
44:
  %45 = load i64, ptr %i
  %46 = add nsw i64 %45, 1
  store i64 %46, ptr %7
  %47 = load i64, ptr %7
  store i64 %47, ptr %i
  br label %19
48:
  %49 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !44
  unreachable
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !37
  call void @_bal_panic(ptr addrspace(1) %51), !dbg !38
  unreachable
52:
  %53 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %54 = icmp ne ptr addrspace(1) %53, null
  br i1 %54, label %57, label %63
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 3589), !dbg !37
  store ptr addrspace(1) %56, ptr %10
  br label %48
57:
  %58 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %59 = load ptr addrspace(1), ptr addrspace(1) %58, align 8
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = getelementptr inbounds [0 x i64], ptr addrspace(1) %60, i64 0, i64 %38
  %62 = load i64, ptr addrspace(1) %61, align 8
  store i64 %62, ptr %5
  br label %69
63:
  %64 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 0
  %65 = load ptr, ptr addrspace(1) %64, align 8
  %66 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %65, i64 0, i32 6
  %67 = load ptr, ptr %66, align 8
  %68 = call i64 %67(ptr addrspace(1) %37, i64 %38)
  store i64 %68, ptr %5
  br label %69
69:
  %70 = load i64, ptr %result
  %71 = load i64, ptr %5
  %72 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %70, i64 %71)
  %73 = extractvalue {i64, i1} %72, 1
  br i1 %73, label %77, label %74
74:
  %75 = extractvalue {i64, i1} %72, 0
  store i64 %75, ptr %6
  %76 = load i64, ptr %6
  store i64 %76, ptr %result
  br label %44
77:
  %78 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !37
  store ptr addrspace(1) %78, ptr %10
  br label %48
}
define internal void @_B_bar(ptr addrspace(1) %0) !dbg !9 {
  %rest = alloca ptr addrspace(1)
  %result = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %48, label %13
13:
  store ptr addrspace(1) %0, ptr %rest
  store i64 1, ptr %result
  %14 = load ptr addrspace(1), ptr %rest
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %14), !dbg !47
  %16 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %15), !dbg !48
  store i64 %16, ptr %2
  store i64 0, ptr %i
  br label %17
17:
  %18 = load i64, ptr %i
  %19 = load i64, ptr %2
  %20 = icmp slt i64 %18, %19
  store i1 %20, ptr %3
  %21 = load i1, ptr %3
  br i1 %21, label %34, label %22
22:
  %23 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !49
  %24 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 3
  %25 = load ptr addrspace(1), ptr addrspace(1) %24, align 8
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = load i64, ptr %result
  %28 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %27), !dbg !50
  %29 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %26, i64 0, i64 0
  store ptr addrspace(1) %28, ptr addrspace(1) %29
  %30 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 1
  store i64 1, ptr addrspace(1) %30
  %31 = bitcast ptr addrspace(1) %23 to ptr addrspace(1)
  %32 = getelementptr i8, ptr addrspace(1) %31, i64 864691128455135236
  store ptr addrspace(1) %32, ptr %7
  %33 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %33), !dbg !51
  store ptr addrspace(1) null, ptr %8
  ret void
34:
  %35 = load ptr addrspace(1), ptr %rest
  %36 = load i64, ptr %i
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 72057594037927928)
  %38 = bitcast ptr addrspace(1) %37 to ptr addrspace(1)
  %39 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 1
  %40 = load i64, ptr addrspace(1) %39, align 8
  %41 = icmp ult i64 %36, %40
  br i1 %41, label %50, label %53
42:
  %43 = load i64, ptr %i
  %44 = add nsw i64 %43, 1
  store i64 %44, ptr %6
  %45 = load i64, ptr %6
  store i64 %45, ptr %i
  br label %17
46:
  %47 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %47), !dbg !52
  unreachable
48:
  %49 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !45
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !46
  unreachable
50:
  %51 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 4)
  %52 = icmp ne ptr addrspace(1) %51, null
  br i1 %52, label %55, label %61
53:
  %54 = call ptr addrspace(1) @_bal_panic_construct(i64 5637), !dbg !45
  store ptr addrspace(1) %54, ptr %9
  br label %46
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 3
  %57 = load ptr addrspace(1), ptr addrspace(1) %56, align 8
  %58 = bitcast ptr addrspace(1) %57 to ptr addrspace(1)
  %59 = getelementptr inbounds [0 x i64], ptr addrspace(1) %58, i64 0, i64 %36
  %60 = load i64, ptr addrspace(1) %59, align 8
  store i64 %60, ptr %4
  br label %67
61:
  %62 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 0
  %63 = load ptr, ptr addrspace(1) %62, align 8
  %64 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %63, i64 0, i32 6
  %65 = load ptr, ptr %64, align 8
  %66 = call i64 %65(ptr addrspace(1) %35, i64 %36)
  store i64 %66, ptr %4
  br label %67
67:
  %68 = load i64, ptr %result
  %69 = load i64, ptr %4
  %70 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %68, i64 %69)
  %71 = extractvalue {i64, i1} %70, 1
  br i1 %71, label %75, label %72
72:
  %73 = extractvalue {i64, i1} %70, 0
  store i64 %73, ptr %5
  %74 = load i64, ptr %5
  store i64 %74, ptr %result
  br label %42
75:
  %76 = call ptr addrspace(1) @_bal_panic_construct(i64 5633), !dbg !45
  store ptr addrspace(1) %76, ptr %9
  br label %46
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign22-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 4, column: 16, scope: !5)
!13 = !DILocation(line: 5, column: 8, scope: !5)
!14 = !DILocation(line: 6, column: 12, scope: !5)
!15 = !DILocation(line: 6, column: 4, scope: !5)
!16 = !DILocation(line: 6, column: 4, scope: !5)
!17 = !DILocation(line: 6, column: 4, scope: !5)
!18 = !DILocation(line: 6, column: 4, scope: !5)
!19 = !DILocation(line: 6, column: 4, scope: !5)
!20 = !DILocation(line: 6, column: 4, scope: !5)
!21 = !DILocation(line: 6, column: 4, scope: !5)
!22 = !DILocation(line: 6, column: 4, scope: !5)
!23 = !DILocation(line: 6, column: 4, scope: !5)
!24 = !DILocation(line: 6, column: 4, scope: !5)
!25 = !DILocation(line: 7, column: 8, scope: !5)
!26 = !DILocation(line: 8, column: 12, scope: !5)
!27 = !DILocation(line: 8, column: 4, scope: !5)
!28 = !DILocation(line: 8, column: 4, scope: !5)
!29 = !DILocation(line: 8, column: 4, scope: !5)
!30 = !DILocation(line: 8, column: 4, scope: !5)
!31 = !DILocation(line: 8, column: 4, scope: !5)
!32 = !DILocation(line: 8, column: 4, scope: !5)
!33 = !DILocation(line: 8, column: 4, scope: !5)
!34 = !DILocation(line: 8, column: 4, scope: !5)
!35 = !DILocation(line: 8, column: 4, scope: !5)
!36 = !DILocation(line: 8, column: 4, scope: !5)
!37 = !DILocation(line: 0, column: 0, scope: !7)
!38 = !DILocation(line: 11, column: 9, scope: !7)
!39 = !DILocation(line: 13, column: 31, scope: !7)
!40 = !DILocation(line: 13, column: 31, scope: !7)
!41 = !DILocation(line: 16, column: 15, scope: !7)
!42 = !DILocation(line: 16, column: 15, scope: !7)
!43 = !DILocation(line: 16, column: 4, scope: !7)
!44 = !DILocation(line: 17, column: 0, scope: !7)
!45 = !DILocation(line: 0, column: 0, scope: !9)
!46 = !DILocation(line: 19, column: 9, scope: !9)
!47 = !DILocation(line: 21, column: 31, scope: !9)
!48 = !DILocation(line: 21, column: 31, scope: !9)
!49 = !DILocation(line: 24, column: 15, scope: !9)
!50 = !DILocation(line: 24, column: 15, scope: !9)
!51 = !DILocation(line: 24, column: 4, scope: !9)
!52 = !DILocation(line: 25, column: 0, scope: !9)
