@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_foo}, align 8
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_bar}, align 8
@_Bi04root4 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root4, ptr @_B_baz}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) readonly, i64)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_string_concat(ptr addrspace(1), ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %op = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca i8
  %22 = load ptr, ptr @_bal_stack_guard
  %23 = icmp ult ptr %21, %22
  br i1 %23, label %112, label %24
24:
  %25 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !17
  %26 = and i64 72057594037927935, 1
  %27 = or i64 2449958197289549824, %26
  %28 = getelementptr i8, ptr addrspace(1) null, i64 %27
  call void @_bal_mapping_init_member(ptr addrspace(1) %25, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047724), ptr addrspace(1) %28), !dbg !18
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !19
  call void @_bal_mapping_init_member(ptr addrspace(1) %25, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) %29), !dbg !20
  %30 = and i64 72057594037927935, 2
  %31 = or i64 2449958197289549824, %30
  %32 = getelementptr i8, ptr addrspace(1) null, i64 %31
  call void @_bal_mapping_init_member(ptr addrspace(1) %25, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047730), ptr addrspace(1) %32), !dbg !21
  store ptr addrspace(1) %25, ptr %1
  %33 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %33, ptr %op
  %34 = load ptr addrspace(1), ptr %op
  %35 = call ptr addrspace(1) @_B_exec(ptr addrspace(1) %34), !dbg !22
  store ptr addrspace(1) %35, ptr %2
  %36 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !23
  %37 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %36, i64 0, i32 3
  %38 = load ptr addrspace(1), ptr addrspace(1) %37, align 8
  %39 = bitcast ptr addrspace(1) %38 to ptr addrspace(1)
  %40 = load ptr addrspace(1), ptr %2
  %41 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %39, i64 0, i64 0
  store ptr addrspace(1) %40, ptr addrspace(1) %41
  %42 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %36, i64 0, i32 1
  store i64 1, ptr addrspace(1) %42
  %43 = bitcast ptr addrspace(1) %36 to ptr addrspace(1)
  %44 = getelementptr i8, ptr addrspace(1) %43, i64 864691128455135236
  store ptr addrspace(1) %44, ptr %3
  %45 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %45), !dbg !24
  store ptr addrspace(1) null, ptr %4
  %46 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !25
  %47 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !26
  call void @_bal_mapping_init_member(ptr addrspace(1) %46, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047724), ptr addrspace(1) %47), !dbg !27
  %48 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !28
  call void @_bal_mapping_init_member(ptr addrspace(1) %46, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) %48), !dbg !29
  %49 = call ptr addrspace(1) @_bal_float_to_tagged(double 2.0), !dbg !30
  call void @_bal_mapping_init_member(ptr addrspace(1) %46, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047730), ptr addrspace(1) %49), !dbg !31
  store ptr addrspace(1) %46, ptr %5
  %50 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %50, ptr %op
  %51 = load ptr addrspace(1), ptr %op
  %52 = call ptr addrspace(1) @_B_exec(ptr addrspace(1) %51), !dbg !32
  store ptr addrspace(1) %52, ptr %6
  %53 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !33
  %54 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %53, i64 0, i32 3
  %55 = load ptr addrspace(1), ptr addrspace(1) %54, align 8
  %56 = bitcast ptr addrspace(1) %55 to ptr addrspace(1)
  %57 = load ptr addrspace(1), ptr %6
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %56, i64 0, i64 0
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %53, i64 0, i32 1
  store i64 1, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %7
  %62 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %62), !dbg !34
  store ptr addrspace(1) null, ptr %8
  %63 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !35
  %64 = and i64 72057594037927935, 1
  %65 = or i64 2449958197289549824, %64
  %66 = getelementptr i8, ptr addrspace(1) null, i64 %65
  call void @_bal_mapping_init_member(ptr addrspace(1) %63, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047724), ptr addrspace(1) %66), !dbg !36
  %67 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !37
  call void @_bal_mapping_init_member(ptr addrspace(1) %63, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) %67), !dbg !38
  %68 = call ptr addrspace(1) @_bal_float_to_tagged(double 2.0), !dbg !39
  call void @_bal_mapping_init_member(ptr addrspace(1) %63, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047730), ptr addrspace(1) %68), !dbg !40
  store ptr addrspace(1) %63, ptr %9
  %69 = load ptr addrspace(1), ptr %9
  %70 = call ptr addrspace(1) @_B_exec(ptr addrspace(1) %69), !dbg !41
  store ptr addrspace(1) %70, ptr %10
  %71 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !42
  %72 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %71, i64 0, i32 3
  %73 = load ptr addrspace(1), ptr addrspace(1) %72, align 8
  %74 = bitcast ptr addrspace(1) %73 to ptr addrspace(1)
  %75 = load ptr addrspace(1), ptr %10
  %76 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %74, i64 0, i64 0
  store ptr addrspace(1) %75, ptr addrspace(1) %76
  %77 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %71, i64 0, i32 1
  store i64 1, ptr addrspace(1) %77
  %78 = bitcast ptr addrspace(1) %71 to ptr addrspace(1)
  %79 = getelementptr i8, ptr addrspace(1) %78, i64 864691128455135236
  store ptr addrspace(1) %79, ptr %11
  %80 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %80), !dbg !43
  store ptr addrspace(1) null, ptr %12
  %81 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !44
  call void @_bal_mapping_init_member(ptr addrspace(1) %81, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047724), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !45
  %82 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !46
  call void @_bal_mapping_init_member(ptr addrspace(1) %81, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) %82), !dbg !47
  call void @_bal_mapping_init_member(ptr addrspace(1) %81, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047730), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !48
  store ptr addrspace(1) %81, ptr %13
  %83 = load ptr addrspace(1), ptr %13
  %84 = call ptr addrspace(1) @_B_exec(ptr addrspace(1) %83), !dbg !49
  store ptr addrspace(1) %84, ptr %14
  %85 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !50
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %85, i64 0, i32 3
  %87 = load ptr addrspace(1), ptr addrspace(1) %86, align 8
  %88 = bitcast ptr addrspace(1) %87 to ptr addrspace(1)
  %89 = load ptr addrspace(1), ptr %14
  %90 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %88, i64 0, i64 0
  store ptr addrspace(1) %89, ptr addrspace(1) %90
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %85, i64 0, i32 1
  store i64 1, ptr addrspace(1) %91
  %92 = bitcast ptr addrspace(1) %85 to ptr addrspace(1)
  %93 = getelementptr i8, ptr addrspace(1) %92, i64 864691128455135236
  store ptr addrspace(1) %93, ptr %15
  %94 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %94), !dbg !51
  store ptr addrspace(1) null, ptr %16
  %95 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !52
  call void @_bal_mapping_init_member(ptr addrspace(1) %95, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047724), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !53
  %96 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !54
  call void @_bal_mapping_init_member(ptr addrspace(1) %95, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) %96), !dbg !55
  %97 = and i64 72057594037927935, 1
  %98 = or i64 2449958197289549824, %97
  %99 = getelementptr i8, ptr addrspace(1) null, i64 %98
  call void @_bal_mapping_init_member(ptr addrspace(1) %95, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047730), ptr addrspace(1) %99), !dbg !56
  store ptr addrspace(1) %95, ptr %17
  %100 = load ptr addrspace(1), ptr %17
  %101 = call ptr addrspace(1) @_B_exec(ptr addrspace(1) %100), !dbg !57
  store ptr addrspace(1) %101, ptr %18
  %102 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !58
  %103 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 3
  %104 = load ptr addrspace(1), ptr addrspace(1) %103, align 8
  %105 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %106 = load ptr addrspace(1), ptr %18
  %107 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %105, i64 0, i64 0
  store ptr addrspace(1) %106, ptr addrspace(1) %107
  %108 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 1
  store i64 1, ptr addrspace(1) %108
  %109 = bitcast ptr addrspace(1) %102 to ptr addrspace(1)
  %110 = getelementptr i8, ptr addrspace(1) %109, i64 864691128455135236
  store ptr addrspace(1) %110, ptr %19
  %111 = load ptr addrspace(1), ptr %19
  call void @_Bb02ioprintln(ptr addrspace(1) %111), !dbg !59
  store ptr addrspace(1) null, ptr %20
  ret void
112:
  %113 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %113), !dbg !16
  unreachable
}
define internal ptr addrspace(1) @_B_exec(ptr addrspace(1) %0) !dbg !7 {
  %op = alloca ptr addrspace(1)
  %fn = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %30, label %9
9:
  store ptr addrspace(1) %0, ptr %op
  %10 = load ptr addrspace(1), ptr %op
  %11 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %10, i64 1), !dbg !62
  %12 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %10, ptr addrspace(1) %11), !dbg !63
  store ptr addrspace(1) %12, ptr %2
  %13 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %13, ptr %fn
  %14 = load ptr addrspace(1), ptr %op
  %15 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %14, i64 0), !dbg !64
  store ptr addrspace(1) %15, ptr %3
  %16 = load ptr addrspace(1), ptr %op
  %17 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %16, i64 2), !dbg !65
  store ptr addrspace(1) %17, ptr %4
  %18 = load ptr addrspace(1), ptr %fn
  %19 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %18, i64 72057594037927928)
  %20 = addrspacecast ptr addrspace(1) %19 to ptr
  %21 = bitcast ptr %20 to ptr
  %22 = getelementptr inbounds {ptr, ptr}, ptr %21, i32 0, i32 0
  %23 = load ptr, ptr %22
  %24 = getelementptr inbounds {ptr, ptr}, ptr %21, i32 0, i32 1
  %25 = load ptr, ptr %24
  %26 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %23, i32 0, i32 1
  %27 = load ptr addrspace(1), ptr %fn
  %28 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %27, i64 4)
  %29 = icmp ne ptr addrspace(1) %28, null
  br i1 %29, label %32, label %36
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !60
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !61
  unreachable
32:
  %33 = load ptr addrspace(1), ptr %fn
  %34 = call i1 @_bal_function_is_closure(ptr addrspace(1) %33), !dbg !66
  %35 = call i1 @llvm.expect.i1(i1 %34, i1 0)
  br i1 %35, label %49, label %56
36:
  %37 = load ptr addrspace(1), ptr %3
  %38 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %37), !dbg !69
  %39 = load ptr addrspace(1), ptr %4
  %40 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %39), !dbg !70
  %41 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !71
  %42 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 0
  store ptr addrspace(1) %38, ptr %42
  %43 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 1
  store ptr addrspace(1) %40, ptr %43
  %44 = load ptr addrspace(1), ptr %fn
  %45 = call i1 @_bal_function_is_closure(ptr addrspace(1) %44), !dbg !72
  %46 = call i1 @llvm.expect.i1(i1 %45, i1 0)
  br i1 %46, label %61, label %66
47:
  %48 = load ptr addrspace(1), ptr %5
  ret ptr addrspace(1) %48
49:
  %50 = bitcast ptr %21 to ptr
  %51 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %50, i32 0, i32 3
  %52 = load ptr addrspace(1), ptr %3
  %53 = load ptr addrspace(1), ptr %4
  %54 = bitcast ptr %25 to ptr
  %55 = call ptr addrspace(1) %54(ptr %51, ptr addrspace(1) %52, ptr addrspace(1) %53), !dbg !67
  store ptr addrspace(1) %55, ptr %5
  br label %60
56:
  %57 = load ptr addrspace(1), ptr %3
  %58 = load ptr addrspace(1), ptr %4
  %59 = call ptr addrspace(1) %25(ptr addrspace(1) %57, ptr addrspace(1) %58), !dbg !68
  store ptr addrspace(1) %59, ptr %5
  br label %60
60:
  br label %47
61:
  %62 = bitcast ptr %21 to ptr
  %63 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %62, i32 0, i32 3
  %64 = load ptr, ptr %26
  %65 = call ptr addrspace(1) %64(ptr %25, ptr %41, i64 2, i1 1, ptr %63), !dbg !73
  store ptr addrspace(1) %65, ptr %5
  br label %70
66:
  %67 = addrspacecast ptr addrspace(1) null to ptr
  %68 = load ptr, ptr %26
  %69 = call ptr addrspace(1) %68(ptr %25, ptr %41, i64 2, i1 0, ptr %67), !dbg !74
  store ptr addrspace(1) %69, ptr %5
  br label %70
70:
  br label %47
}
define internal i64 @_B_foo(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !9 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %a.1 = alloca i64
  %a.2 = alloca ptr addrspace(1)
  %b.1 = alloca i64
  %b.2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %36, label %8
8:
  store ptr addrspace(1) %0, ptr %a
  store ptr addrspace(1) %1, ptr %b
  %9 = load ptr addrspace(1), ptr %a
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = ptrtoint ptr %10 to i64
  %12 = and i64 %11, 2233785415175766016
  %13 = icmp eq i64 %12, 144115188075855872
  br i1 %13, label %14, label %22
14:
  %15 = load ptr addrspace(1), ptr %a
  %16 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %15), !dbg !77
  store i64 %16, ptr %a.1
  %17 = load ptr addrspace(1), ptr %b
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = ptrtoint ptr %18 to i64
  %20 = and i64 %19, 2233785415175766016
  %21 = icmp eq i64 %20, 144115188075855872
  br i1 %21, label %24, label %31
22:
  %23 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %23, ptr %a.2
  br label %33
24:
  %25 = load ptr addrspace(1), ptr %b
  %26 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %25), !dbg !78
  store i64 %26, ptr %b.1
  %27 = load i64, ptr %a.1
  %28 = load i64, ptr %b.1
  %29 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %27, i64 %28)
  %30 = extractvalue {i64, i1} %29, 1
  br i1 %30, label %41, label %38
31:
  %32 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %32, ptr %b.2
  br label %33
33:
  ret i64 -1
34:
  %35 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !79
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 7940), !dbg !75
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !76
  unreachable
38:
  %39 = extractvalue {i64, i1} %29, 0
  store i64 %39, ptr %3
  %40 = load i64, ptr %3
  ret i64 %40
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 8449), !dbg !75
  store ptr addrspace(1) %42, ptr %4
  br label %34
}
define internal double @_B_bar(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !11 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %a.1 = alloca double
  %a.2 = alloca ptr addrspace(1)
  %b.1 = alloca double
  %b.2 = alloca ptr addrspace(1)
  %3 = alloca double
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %33, label %7
7:
  store ptr addrspace(1) %0, ptr %a
  store ptr addrspace(1) %1, ptr %b
  %8 = load ptr addrspace(1), ptr %a
  %9 = addrspacecast ptr addrspace(1) %8 to ptr
  %10 = ptrtoint ptr %9 to i64
  %11 = and i64 %10, 2233785415175766016
  %12 = icmp eq i64 %11, 216172782113783808
  br i1 %12, label %13, label %21
13:
  %14 = load ptr addrspace(1), ptr %a
  %15 = call double @_bal_tagged_to_float(ptr addrspace(1) %14), !dbg !82
  store double %15, ptr %a.1
  %16 = load ptr addrspace(1), ptr %b
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = ptrtoint ptr %17 to i64
  %19 = and i64 %18, 2233785415175766016
  %20 = icmp eq i64 %19, 216172782113783808
  br i1 %20, label %23, label %30
21:
  %22 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %22, ptr %a.2
  br label %32
23:
  %24 = load ptr addrspace(1), ptr %b
  %25 = call double @_bal_tagged_to_float(ptr addrspace(1) %24), !dbg !83
  store double %25, ptr %b.1
  %26 = load double, ptr %a.1
  %27 = load double, ptr %b.1
  %28 = fadd double %26, %27
  store double %28, ptr %3
  %29 = load double, ptr %3
  ret double %29
30:
  %31 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %31, ptr %b.2
  br label %32
32:
  ret double -1.0
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 9732), !dbg !80
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !81
  unreachable
}
define internal ptr addrspace(1) @_B_baz(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !13 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca ptr addrspace(1)
  %b.1 = alloca ptr addrspace(1)
  %b.2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %34, label %7
7:
  store ptr addrspace(1) %0, ptr %a
  store ptr addrspace(1) %1, ptr %b
  %8 = load ptr addrspace(1), ptr %a
  %9 = addrspacecast ptr addrspace(1) %8 to ptr
  %10 = ptrtoint ptr %9 to i64
  %11 = and i64 %10, 2233785415175766016
  %12 = icmp eq i64 %11, 360287970189639680
  br i1 %12, label %13, label %20
13:
  %14 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %14, ptr %a.1
  %15 = load ptr addrspace(1), ptr %b
  %16 = addrspacecast ptr addrspace(1) %15 to ptr
  %17 = ptrtoint ptr %16 to i64
  %18 = and i64 %17, 2233785415175766016
  %19 = icmp eq i64 %18, 360287970189639680
  br i1 %19, label %22, label %28
20:
  %21 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %21, ptr %a.2
  br label %30
22:
  %23 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %23, ptr %b.1
  %24 = load ptr addrspace(1), ptr %a.1
  %25 = load ptr addrspace(1), ptr %b.1
  %26 = call ptr addrspace(1) @_bal_string_concat(ptr addrspace(1) %24, ptr addrspace(1) %25), !dbg !86
  store ptr addrspace(1) %26, ptr %3
  %27 = load ptr addrspace(1), ptr %3
  ret ptr addrspace(1) %27
28:
  %29 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %29, ptr %b.2
  br label %30
30:
  %31 = and i64 72057594037927935, -1
  %32 = or i64 2449958197289549824, %31
  %33 = getelementptr i8, ptr addrspace(1) null, i64 %32
  ret ptr addrspace(1) %33
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 11524), !dbg !84
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !85
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/record5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"exec", linkageName:"_B_exec", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 31, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 38, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"baz", linkageName:"_B_baz", scope: !1, file: !1, line: 45, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 14, column: 16, scope: !5)
!17 = !DILocation(line: 15, column: 18, scope: !5)
!18 = !DILocation(line: 15, column: 18, scope: !5)
!19 = !DILocation(line: 15, column: 18, scope: !5)
!20 = !DILocation(line: 15, column: 18, scope: !5)
!21 = !DILocation(line: 15, column: 18, scope: !5)
!22 = !DILocation(line: 16, column: 15, scope: !5)
!23 = !DILocation(line: 16, column: 15, scope: !5)
!24 = !DILocation(line: 16, column: 4, scope: !5)
!25 = !DILocation(line: 18, column: 9, scope: !5)
!26 = !DILocation(line: 18, column: 9, scope: !5)
!27 = !DILocation(line: 18, column: 9, scope: !5)
!28 = !DILocation(line: 18, column: 9, scope: !5)
!29 = !DILocation(line: 18, column: 9, scope: !5)
!30 = !DILocation(line: 18, column: 9, scope: !5)
!31 = !DILocation(line: 18, column: 9, scope: !5)
!32 = !DILocation(line: 19, column: 15, scope: !5)
!33 = !DILocation(line: 19, column: 15, scope: !5)
!34 = !DILocation(line: 19, column: 4, scope: !5)
!35 = !DILocation(line: 21, column: 20, scope: !5)
!36 = !DILocation(line: 21, column: 20, scope: !5)
!37 = !DILocation(line: 21, column: 20, scope: !5)
!38 = !DILocation(line: 21, column: 20, scope: !5)
!39 = !DILocation(line: 21, column: 20, scope: !5)
!40 = !DILocation(line: 21, column: 20, scope: !5)
!41 = !DILocation(line: 21, column: 15, scope: !5)
!42 = !DILocation(line: 21, column: 15, scope: !5)
!43 = !DILocation(line: 21, column: 4, scope: !5)
!44 = !DILocation(line: 22, column: 20, scope: !5)
!45 = !DILocation(line: 22, column: 20, scope: !5)
!46 = !DILocation(line: 22, column: 20, scope: !5)
!47 = !DILocation(line: 22, column: 20, scope: !5)
!48 = !DILocation(line: 22, column: 20, scope: !5)
!49 = !DILocation(line: 22, column: 15, scope: !5)
!50 = !DILocation(line: 22, column: 15, scope: !5)
!51 = !DILocation(line: 22, column: 4, scope: !5)
!52 = !DILocation(line: 23, column: 20, scope: !5)
!53 = !DILocation(line: 23, column: 20, scope: !5)
!54 = !DILocation(line: 23, column: 20, scope: !5)
!55 = !DILocation(line: 23, column: 20, scope: !5)
!56 = !DILocation(line: 23, column: 20, scope: !5)
!57 = !DILocation(line: 23, column: 15, scope: !5)
!58 = !DILocation(line: 23, column: 15, scope: !5)
!59 = !DILocation(line: 23, column: 4, scope: !5)
!60 = !DILocation(line: 0, column: 0, scope: !7)
!61 = !DILocation(line: 26, column: 9, scope: !7)
!62 = !DILocation(line: 27, column: 16, scope: !7)
!63 = !DILocation(line: 27, column: 16, scope: !7)
!64 = !DILocation(line: 28, column: 16, scope: !7)
!65 = !DILocation(line: 28, column: 24, scope: !7)
!66 = !DILocation(line: 28, column: 11, scope: !7)
!67 = !DILocation(line: 28, column: 11, scope: !7)
!68 = !DILocation(line: 28, column: 11, scope: !7)
!69 = !DILocation(line: 28, column: 11, scope: !7)
!70 = !DILocation(line: 28, column: 11, scope: !7)
!71 = !DILocation(line: 28, column: 11, scope: !7)
!72 = !DILocation(line: 28, column: 11, scope: !7)
!73 = !DILocation(line: 28, column: 11, scope: !7)
!74 = !DILocation(line: 28, column: 11, scope: !7)
!75 = !DILocation(line: 0, column: 0, scope: !9)
!76 = !DILocation(line: 31, column: 9, scope: !9)
!77 = !DILocation(line: 34, column: 5, scope: !9)
!78 = !DILocation(line: 35, column: 4, scope: !9)
!79 = !DILocation(line: 36, column: 0, scope: !9)
!80 = !DILocation(line: 0, column: 0, scope: !11)
!81 = !DILocation(line: 38, column: 9, scope: !11)
!82 = !DILocation(line: 41, column: 5, scope: !11)
!83 = !DILocation(line: 42, column: 4, scope: !11)
!84 = !DILocation(line: 0, column: 0, scope: !13)
!85 = !DILocation(line: 45, column: 9, scope: !13)
!86 = !DILocation(line: 47, column: 17, scope: !13)
