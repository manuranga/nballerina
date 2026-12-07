@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_foo}, align 8
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
@_Bi04root3 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_baz}, align 8
@_Bi04root4 = external constant {i32}
@_Bi04root5 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare void @_Bb0m4lang5arraypush(ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %funcs = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %results = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %37, label %8
8:
  %9 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 3), !dbg !17
  %10 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 3
  %11 = load ptr addrspace(1), ptr addrspace(1) %10, align 8
  %12 = bitcast ptr addrspace(1) %11 to ptr addrspace(1)
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !18
  %14 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 0
  store ptr addrspace(1) %13, ptr addrspace(1) %14
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !19
  %16 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 1
  store ptr addrspace(1) %15, ptr addrspace(1) %16
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !20
  %18 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %12, i64 0, i64 2
  store ptr addrspace(1) %17, ptr addrspace(1) %18
  %19 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %9, i64 0, i32 1
  store i64 3, ptr addrspace(1) %19
  %20 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %21 = getelementptr i8, ptr addrspace(1) %20, i64 864691128455135236
  store ptr addrspace(1) %21, ptr %1
  %22 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %22, ptr %funcs
  %23 = load ptr addrspace(1), ptr %funcs
  %24 = call ptr addrspace(1) @_B_exec(ptr addrspace(1) %23, i64 2, i64 3), !dbg !21
  store ptr addrspace(1) %24, ptr %2
  %25 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %25, ptr %results
  %26 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 1), !dbg !22
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %28 = load ptr addrspace(1), ptr addrspace(1) %27, align 8
  %29 = bitcast ptr addrspace(1) %28 to ptr addrspace(1)
  %30 = load ptr addrspace(1), ptr %results
  %31 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %30), !dbg !23
  %32 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %29, i64 0, i64 0
  store ptr addrspace(1) %31, ptr addrspace(1) %32
  %33 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  store i64 1, ptr addrspace(1) %33
  %34 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %35 = getelementptr i8, ptr addrspace(1) %34, i64 864691128455135236
  store ptr addrspace(1) %35, ptr %3
  %36 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %36), !dbg !24
  store ptr addrspace(1) null, ptr %4
  ret void
37:
  %38 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %38), !dbg !16
  unreachable
}
define internal ptr addrspace(1) @_B_exec(ptr addrspace(1) %0, i64 %1, i64 %2) !dbg !7 {
  %funcs = alloca ptr addrspace(1)
  %a = alloca i64
  %b = alloca i64
  %results = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i64
  %i = alloca i64
  %6 = alloca i1
  %func = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %44, label %15
15:
  store ptr addrspace(1) %0, ptr %funcs
  store i64 %1, ptr %a
  store i64 %2, ptr %b
  %16 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 0), !dbg !27
  %17 = bitcast ptr addrspace(1) %16 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 864691128455135236
  store ptr addrspace(1) %18, ptr %4
  %19 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %19, ptr %results
  %20 = load ptr addrspace(1), ptr %funcs
  %21 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %20), !dbg !28
  %22 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %21), !dbg !29
  store i64 %22, ptr %5
  store i64 0, ptr %i
  br label %23
23:
  %24 = load i64, ptr %i
  %25 = load i64, ptr %5
  %26 = icmp slt i64 %24, %25
  store i1 %26, ptr %6
  %27 = load i1, ptr %6
  br i1 %27, label %30, label %28
28:
  %29 = load ptr addrspace(1), ptr %results
  ret ptr addrspace(1) %29
30:
  %31 = load ptr addrspace(1), ptr %funcs
  %32 = load i64, ptr %i
  %33 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 72057594037927928)
  %34 = bitcast ptr addrspace(1) %33 to ptr addrspace(1)
  %35 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 1
  %36 = load i64, ptr addrspace(1) %35, align 8
  %37 = icmp ult i64 %32, %36
  br i1 %37, label %46, label %66
38:
  %39 = load i64, ptr %i
  %40 = add nsw i64 %39, 1
  store i64 %40, ptr %10
  %41 = load i64, ptr %10
  store i64 %41, ptr %i
  br label %23
42:
  %43 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !44
  unreachable
44:
  %45 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !25
  call void @_bal_panic(ptr addrspace(1) %45), !dbg !26
  unreachable
46:
  %47 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 0
  %48 = load ptr, ptr addrspace(1) %47, align 8
  %49 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %48, i64 0, i32 3
  %50 = load ptr, ptr %49, align 8
  %51 = call ptr addrspace(1) %50(ptr addrspace(1) %31, i64 %32)
  %52 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %31, ptr addrspace(1) %51), !dbg !30
  store ptr addrspace(1) %52, ptr %7
  %53 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %53, ptr %func
  %54 = load ptr addrspace(1), ptr %func
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 72057594037927928)
  %56 = addrspacecast ptr addrspace(1) %55 to ptr
  %57 = bitcast ptr %56 to ptr
  %58 = getelementptr inbounds {ptr, ptr}, ptr %57, i32 0, i32 0
  %59 = load ptr, ptr %58
  %60 = getelementptr inbounds {ptr, ptr}, ptr %57, i32 0, i32 1
  %61 = load ptr, ptr %60
  %62 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %59, i32 0, i32 1
  %63 = load ptr addrspace(1), ptr %func
  %64 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %63, i64 4)
  %65 = icmp ne ptr addrspace(1) %64, null
  br i1 %65, label %68, label %72
66:
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 3333), !dbg !25
  store ptr addrspace(1) %67, ptr %11
  br label %42
68:
  %69 = load ptr addrspace(1), ptr %func
  %70 = call i1 @_bal_function_is_closure(ptr addrspace(1) %69), !dbg !31
  %71 = call i1 @llvm.expect.i1(i1 %70, i1 0)
  br i1 %71, label %93, label %100
72:
  %73 = load i64, ptr %a
  %74 = and i64 72057594037927935, %73
  %75 = or i64 2449958197289549824, %74
  %76 = getelementptr i8, ptr addrspace(1) null, i64 %75
  %77 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %76), !dbg !34
  %78 = load i64, ptr %b
  %79 = and i64 72057594037927935, %78
  %80 = or i64 2449958197289549824, %79
  %81 = getelementptr i8, ptr addrspace(1) null, i64 %80
  %82 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %81), !dbg !35
  %83 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !36
  %84 = getelementptr inbounds ptr addrspace(1), ptr %83, i64 0
  store ptr addrspace(1) %77, ptr %84
  %85 = getelementptr inbounds ptr addrspace(1), ptr %83, i64 1
  store ptr addrspace(1) %82, ptr %85
  %86 = load ptr addrspace(1), ptr %func
  %87 = call i1 @_bal_function_is_closure(ptr addrspace(1) %86), !dbg !37
  %88 = call i1 @llvm.expect.i1(i1 %87, i1 0)
  br i1 %88, label %105, label %111
89:
  %90 = load ptr addrspace(1), ptr %results
  %91 = load i64, ptr %8
  %92 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %91), !dbg !42
  call void @_Bb0m4lang5arraypush(ptr addrspace(1) %90, ptr addrspace(1) %92), !dbg !43
  store ptr addrspace(1) null, ptr %9
  br label %38
93:
  %94 = bitcast ptr %57 to ptr
  %95 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %94, i32 0, i32 3
  %96 = load i64, ptr %a
  %97 = load i64, ptr %b
  %98 = bitcast ptr %61 to ptr
  %99 = call i64 %98(ptr %95, i64 %96, i64 %97), !dbg !32
  store i64 %99, ptr %8
  br label %104
100:
  %101 = load i64, ptr %a
  %102 = load i64, ptr %b
  %103 = call i64 %61(i64 %101, i64 %102), !dbg !33
  store i64 %103, ptr %8
  br label %104
104:
  br label %89
105:
  %106 = bitcast ptr %57 to ptr
  %107 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %106, i32 0, i32 3
  %108 = load ptr, ptr %62
  %109 = call ptr addrspace(1) %108(ptr %61, ptr %83, i64 2, i1 1, ptr %107), !dbg !38
  %110 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %109), !dbg !39
  store i64 %110, ptr %8
  br label %116
111:
  %112 = addrspacecast ptr addrspace(1) null to ptr
  %113 = load ptr, ptr %62
  %114 = call ptr addrspace(1) %113(ptr %61, ptr %83, i64 2, i1 0, ptr %112), !dbg !40
  %115 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %114), !dbg !41
  store i64 %115, ptr %8
  br label %116
116:
  br label %89
}
define internal i64 @_B_foo(i64 %0, i64 %1) !dbg !9 {
  %a = alloca i64
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %9 = load i64, ptr %a
  %10 = load i64, ptr %b
  %11 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !47
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !45
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !46
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 5121), !dbg !45
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @_B_bar(ptr addrspace(1) %0) !dbg !11 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %36, label %11
11:
  store ptr addrspace(1) %0, ptr %vals
  store i64 0, ptr %sum
  %12 = load ptr addrspace(1), ptr %vals
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %12), !dbg !50
  %14 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %13), !dbg !51
  store i64 %14, ptr %2
  store i64 0, ptr %i
  br label %15
15:
  %16 = load i64, ptr %i
  %17 = load i64, ptr %2
  %18 = icmp slt i64 %16, %17
  store i1 %18, ptr %3
  %19 = load i1, ptr %3
  br i1 %19, label %22, label %20
20:
  %21 = load i64, ptr %sum
  ret i64 %21
22:
  %23 = load ptr addrspace(1), ptr %vals
  %24 = load i64, ptr %i
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 72057594037927928)
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  %28 = load i64, ptr addrspace(1) %27, align 8
  %29 = icmp ult i64 %24, %28
  br i1 %29, label %38, label %41
30:
  %31 = load i64, ptr %i
  %32 = add nsw i64 %31, 1
  store i64 %32, ptr %6
  %33 = load i64, ptr %6
  store i64 %33, ptr %i
  br label %15
34:
  %35 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !52
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !48
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !49
  unreachable
38:
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 4)
  %40 = icmp ne ptr addrspace(1) %39, null
  br i1 %40, label %43, label %50
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 6661), !dbg !48
  store ptr addrspace(1) %42, ptr %7
  br label %34
43:
  %44 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %45 = load ptr addrspace(1), ptr addrspace(1) %44, align 8
  %46 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %47 = getelementptr inbounds [0 x i8], ptr addrspace(1) %46, i64 0, i64 %24
  %48 = load i8, ptr addrspace(1) %47, align 8
  %49 = zext i8 %48 to i64
  store i64 %49, ptr %4
  br label %56
50:
  %51 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 0
  %52 = load ptr, ptr addrspace(1) %51, align 8
  %53 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %52, i64 0, i32 6
  %54 = load ptr, ptr %53, align 8
  %55 = call i64 %54(ptr addrspace(1) %23, i64 %24)
  store i64 %55, ptr %4
  br label %56
56:
  %57 = load i64, ptr %sum
  %58 = load i64, ptr %4
  %59 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %57, i64 %58)
  %60 = extractvalue {i64, i1} %59, 1
  br i1 %60, label %64, label %61
61:
  %62 = extractvalue {i64, i1} %59, 0
  store i64 %62, ptr %5
  %63 = load i64, ptr %5
  store i64 %63, ptr %sum
  br label %30
64:
  %65 = call ptr addrspace(1) @_bal_panic_construct(i64 6657), !dbg !48
  store ptr addrspace(1) %65, ptr %7
  br label %34
}
define internal i64 @_B_baz(ptr addrspace(1) %0) !dbg !13 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %36, label %11
11:
  store ptr addrspace(1) %0, ptr %vals
  store i64 0, ptr %sum
  %12 = load ptr addrspace(1), ptr %vals
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %12), !dbg !55
  %14 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %13), !dbg !56
  store i64 %14, ptr %2
  store i64 0, ptr %i
  br label %15
15:
  %16 = load i64, ptr %i
  %17 = load i64, ptr %2
  %18 = icmp slt i64 %16, %17
  store i1 %18, ptr %3
  %19 = load i1, ptr %3
  br i1 %19, label %22, label %20
20:
  %21 = load i64, ptr %sum
  ret i64 %21
22:
  %23 = load ptr addrspace(1), ptr %vals
  %24 = load i64, ptr %i
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 72057594037927928)
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  %28 = load i64, ptr addrspace(1) %27, align 8
  %29 = icmp ult i64 %24, %28
  br i1 %29, label %38, label %41
30:
  %31 = load i64, ptr %i
  %32 = add nsw i64 %31, 1
  store i64 %32, ptr %6
  %33 = load i64, ptr %6
  store i64 %33, ptr %i
  br label %15
34:
  %35 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !57
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 7940), !dbg !53
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !54
  unreachable
38:
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 4)
  %40 = icmp ne ptr addrspace(1) %39, null
  br i1 %40, label %43, label %49
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 8709), !dbg !53
  store ptr addrspace(1) %42, ptr %7
  br label %34
43:
  %44 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %45 = load ptr addrspace(1), ptr addrspace(1) %44, align 8
  %46 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %47 = getelementptr inbounds [0 x i64], ptr addrspace(1) %46, i64 0, i64 %24
  %48 = load i64, ptr addrspace(1) %47, align 8
  store i64 %48, ptr %4
  br label %55
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 0
  %51 = load ptr, ptr addrspace(1) %50, align 8
  %52 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %51, i64 0, i32 6
  %53 = load ptr, ptr %52, align 8
  %54 = call i64 %53(ptr addrspace(1) %23, i64 %24)
  store i64 %54, ptr %4
  br label %55
55:
  %56 = load i64, ptr %sum
  %57 = load i64, ptr %4
  %58 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %56, i64 %57)
  %59 = extractvalue {i64, i1} %58, 1
  br i1 %59, label %63, label %60
60:
  %61 = extractvalue {i64, i1} %58, 0
  store i64 %61, ptr %5
  %62 = load i64, ptr %5
  store i64 %62, ptr %sum
  br label %30
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 8705), !dbg !53
  store ptr addrspace(1) %64, ptr %7
  br label %34
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/arr3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"exec", linkageName:"_B_exec", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"baz", linkageName:"_B_baz", scope: !1, file: !1, line: 31, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 4, column: 16, scope: !5)
!17 = !DILocation(line: 5, column: 16, scope: !5)
!18 = !DILocation(line: 5, column: 16, scope: !5)
!19 = !DILocation(line: 5, column: 16, scope: !5)
!20 = !DILocation(line: 5, column: 16, scope: !5)
!21 = !DILocation(line: 6, column: 20, scope: !5)
!22 = !DILocation(line: 7, column: 15, scope: !5)
!23 = !DILocation(line: 7, column: 15, scope: !5)
!24 = !DILocation(line: 7, column: 4, scope: !5)
!25 = !DILocation(line: 0, column: 0, scope: !7)
!26 = !DILocation(line: 10, column: 9, scope: !7)
!27 = !DILocation(line: 11, column: 20, scope: !7)
!28 = !DILocation(line: 12, column: 32, scope: !7)
!29 = !DILocation(line: 12, column: 32, scope: !7)
!30 = !DILocation(line: 13, column: 22, scope: !7)
!31 = !DILocation(line: 14, column: 21, scope: !7)
!32 = !DILocation(line: 14, column: 21, scope: !7)
!33 = !DILocation(line: 14, column: 21, scope: !7)
!34 = !DILocation(line: 14, column: 21, scope: !7)
!35 = !DILocation(line: 14, column: 21, scope: !7)
!36 = !DILocation(line: 14, column: 21, scope: !7)
!37 = !DILocation(line: 14, column: 21, scope: !7)
!38 = !DILocation(line: 14, column: 21, scope: !7)
!39 = !DILocation(line: 14, column: 21, scope: !7)
!40 = !DILocation(line: 14, column: 21, scope: !7)
!41 = !DILocation(line: 14, column: 21, scope: !7)
!42 = !DILocation(line: 14, column: 16, scope: !7)
!43 = !DILocation(line: 14, column: 16, scope: !7)
!44 = !DILocation(line: 17, column: 0, scope: !7)
!45 = !DILocation(line: 0, column: 0, scope: !9)
!46 = !DILocation(line: 19, column: 9, scope: !9)
!47 = !DILocation(line: 21, column: 0, scope: !9)
!48 = !DILocation(line: 0, column: 0, scope: !11)
!49 = !DILocation(line: 23, column: 9, scope: !11)
!50 = !DILocation(line: 25, column: 32, scope: !11)
!51 = !DILocation(line: 25, column: 32, scope: !11)
!52 = !DILocation(line: 29, column: 0, scope: !11)
!53 = !DILocation(line: 0, column: 0, scope: !13)
!54 = !DILocation(line: 31, column: 9, scope: !13)
!55 = !DILocation(line: 33, column: 32, scope: !13)
!56 = !DILocation(line: 33, column: 32, scope: !13)
!57 = !DILocation(line: 37, column: 0, scope: !13)
