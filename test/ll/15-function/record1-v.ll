@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_add}, align 8
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_mul}, align 8
@_Bi04root3 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_addAny}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i64 @_bal_mapping_indexed_set(ptr addrspace(1), i64, ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) readonly, i64)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %c = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i64
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i64
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca i8
  %21 = load ptr, ptr @_bal_stack_guard
  %22 = icmp ult ptr %20, %21
  br i1 %22, label %93, label %23
23:
  %24 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !17
  %25 = and i64 72057594037927935, 1
  %26 = or i64 2449958197289549824, %25
  %27 = getelementptr i8, ptr addrspace(1) null, i64 %26
  call void @_bal_mapping_init_member(ptr addrspace(1) %24, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188571099161964), ptr addrspace(1) %27), !dbg !18
  call void @_bal_mapping_init_member(ptr addrspace(1) %24, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !19
  %28 = and i64 72057594037927935, 2
  %29 = or i64 2449958197289549824, %28
  %30 = getelementptr i8, ptr addrspace(1) null, i64 %29
  call void @_bal_mapping_init_member(ptr addrspace(1) %24, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187973897447794), ptr addrspace(1) %30), !dbg !20
  store ptr addrspace(1) %24, ptr %1
  %31 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %31, ptr %a
  %32 = load ptr addrspace(1), ptr %a
  %33 = call i64 @_B_exec(ptr addrspace(1) %32), !dbg !21
  store i64 %33, ptr %2
  %34 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !22
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 3
  %36 = load ptr addrspace(1), ptr addrspace(1) %35, align 8
  %37 = bitcast ptr addrspace(1) %36 to ptr addrspace(1)
  %38 = load i64, ptr %2
  %39 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %38), !dbg !23
  %40 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %37, i64 0, i64 0
  store ptr addrspace(1) %39, ptr addrspace(1) %40
  %41 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 1
  store i64 1, ptr addrspace(1) %41
  %42 = bitcast ptr addrspace(1) %34 to ptr addrspace(1)
  %43 = getelementptr i8, ptr addrspace(1) %42, i64 864691128455135236
  store ptr addrspace(1) %43, ptr %3
  %44 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %44), !dbg !24
  store ptr addrspace(1) null, ptr %4
  %45 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !25
  %46 = and i64 72057594037927935, 1
  %47 = or i64 2449958197289549824, %46
  %48 = getelementptr i8, ptr addrspace(1) null, i64 %47
  call void @_bal_mapping_init_member(ptr addrspace(1) %45, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188571099161964), ptr addrspace(1) %48), !dbg !26
  call void @_bal_mapping_init_member(ptr addrspace(1) %45, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !27
  %49 = and i64 72057594037927935, 2
  %50 = or i64 2449958197289549824, %49
  %51 = getelementptr i8, ptr addrspace(1) null, i64 %50
  call void @_bal_mapping_init_member(ptr addrspace(1) %45, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187973897447794), ptr addrspace(1) %51), !dbg !28
  store ptr addrspace(1) %45, ptr %5
  %52 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %52, ptr %b
  %53 = load ptr addrspace(1), ptr %b
  %54 = call i64 @_B_exec(ptr addrspace(1) %53), !dbg !29
  store i64 %54, ptr %6
  %55 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !30
  %56 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %55, i64 0, i32 3
  %57 = load ptr addrspace(1), ptr addrspace(1) %56, align 8
  %58 = bitcast ptr addrspace(1) %57 to ptr addrspace(1)
  %59 = load i64, ptr %6
  %60 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %59), !dbg !31
  %61 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %58, i64 0, i64 0
  store ptr addrspace(1) %60, ptr addrspace(1) %61
  %62 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %55, i64 0, i32 1
  store i64 1, ptr addrspace(1) %62
  %63 = bitcast ptr addrspace(1) %55 to ptr addrspace(1)
  %64 = getelementptr i8, ptr addrspace(1) %63, i64 864691128455135236
  store ptr addrspace(1) %64, ptr %7
  %65 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %65), !dbg !32
  store ptr addrspace(1) null, ptr %8
  %66 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !33
  %67 = and i64 72057594037927935, 2
  %68 = or i64 2449958197289549824, %67
  %69 = getelementptr i8, ptr addrspace(1) null, i64 %68
  call void @_bal_mapping_init_member(ptr addrspace(1) %66, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188571099161964), ptr addrspace(1) %69), !dbg !34
  %70 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !35
  call void @_bal_mapping_init_member(ptr addrspace(1) %66, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224815), ptr addrspace(1) %70), !dbg !36
  %71 = and i64 72057594037927935, 2
  %72 = or i64 2449958197289549824, %71
  %73 = getelementptr i8, ptr addrspace(1) null, i64 %72
  call void @_bal_mapping_init_member(ptr addrspace(1) %66, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187973897447794), ptr addrspace(1) %73), !dbg !37
  store ptr addrspace(1) %66, ptr %9
  %74 = load ptr addrspace(1), ptr %9
  store ptr addrspace(1) %74, ptr %c
  %75 = load ptr addrspace(1), ptr %c
  %76 = call i64 @_B_exec(ptr addrspace(1) %75), !dbg !38
  store i64 %76, ptr %10
  %77 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !39
  %78 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 3
  %79 = load ptr addrspace(1), ptr addrspace(1) %78, align 8
  %80 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %81 = load i64, ptr %10
  %82 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %81), !dbg !40
  %83 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %80, i64 0, i64 0
  store ptr addrspace(1) %82, ptr addrspace(1) %83
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 1
  store i64 1, ptr addrspace(1) %84
  %85 = bitcast ptr addrspace(1) %77 to ptr addrspace(1)
  %86 = getelementptr i8, ptr addrspace(1) %85, i64 864691128455135236
  store ptr addrspace(1) %86, ptr %11
  %87 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %87), !dbg !41
  store ptr addrspace(1) null, ptr %12
  %88 = load ptr addrspace(1), ptr %c
  %89 = call i64 @_bal_mapping_indexed_set(ptr addrspace(1) %88, i64 1, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !42
  %90 = icmp eq i64 %89, 0
  br i1 %90, label %95, label %113
91:
  %92 = load ptr addrspace(1), ptr %19
  call void @_bal_panic(ptr addrspace(1) %92), !dbg !53
  unreachable
93:
  %94 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %94), !dbg !16
  unreachable
95:
  %96 = load ptr addrspace(1), ptr %c
  %97 = call i64 @_B_exec(ptr addrspace(1) %96), !dbg !43
  store i64 %97, ptr %13
  %98 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !44
  %99 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 3
  %100 = load ptr addrspace(1), ptr addrspace(1) %99, align 8
  %101 = bitcast ptr addrspace(1) %100 to ptr addrspace(1)
  %102 = load i64, ptr %13
  %103 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %102), !dbg !45
  %104 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %101, i64 0, i64 0
  store ptr addrspace(1) %103, ptr addrspace(1) %104
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 1
  store i64 1, ptr addrspace(1) %105
  %106 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %107 = getelementptr i8, ptr addrspace(1) %106, i64 864691128455135236
  store ptr addrspace(1) %107, ptr %14
  %108 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %108), !dbg !46
  store ptr addrspace(1) null, ptr %15
  %109 = load ptr addrspace(1), ptr %a
  %110 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !47
  %111 = call i64 @_bal_mapping_indexed_set(ptr addrspace(1) %109, i64 1, ptr addrspace(1) %110), !dbg !48
  %112 = icmp eq i64 %111, 0
  br i1 %112, label %116, label %130
113:
  %114 = or i64 %89, 4352
  %115 = call ptr addrspace(1) @_bal_panic_construct(i64 %114), !dbg !15
  store ptr addrspace(1) %115, ptr %19
  br label %91
116:
  %117 = load ptr addrspace(1), ptr %a
  %118 = call i64 @_B_exec(ptr addrspace(1) %117), !dbg !49
  store i64 %118, ptr %16
  %119 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !50
  %120 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %119, i64 0, i32 3
  %121 = load ptr addrspace(1), ptr addrspace(1) %120, align 8
  %122 = bitcast ptr addrspace(1) %121 to ptr addrspace(1)
  %123 = load i64, ptr %16
  %124 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %123), !dbg !51
  %125 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %122, i64 0, i64 0
  store ptr addrspace(1) %124, ptr addrspace(1) %125
  %126 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %119, i64 0, i32 1
  store i64 1, ptr addrspace(1) %126
  %127 = bitcast ptr addrspace(1) %119 to ptr addrspace(1)
  %128 = getelementptr i8, ptr addrspace(1) %127, i64 864691128455135236
  store ptr addrspace(1) %128, ptr %17
  %129 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %129), !dbg !52
  store ptr addrspace(1) null, ptr %18
  ret void
130:
  %131 = or i64 %111, 4864
  %132 = call ptr addrspace(1) @_bal_panic_construct(i64 %131), !dbg !15
  store ptr addrspace(1) %132, ptr %19
  br label %91
}
define internal i64 @_B_exec(ptr addrspace(1) %0) !dbg !7 {
  %op = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %32, label %9
9:
  store ptr addrspace(1) %0, ptr %op
  %10 = load ptr addrspace(1), ptr %op
  %11 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %10, i64 1), !dbg !56
  %12 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %10, ptr addrspace(1) %11), !dbg !57
  store ptr addrspace(1) %12, ptr %2
  %13 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %13, ptr %f
  %14 = load ptr addrspace(1), ptr %op
  %15 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %14, i64 0), !dbg !58
  %16 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %15), !dbg !59
  store i64 %16, ptr %3
  %17 = load ptr addrspace(1), ptr %op
  %18 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %17, i64 2), !dbg !60
  %19 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %18), !dbg !61
  store i64 %19, ptr %4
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
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !54
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !55
  unreachable
34:
  %35 = load ptr addrspace(1), ptr %f
  %36 = call i1 @_bal_function_is_closure(ptr addrspace(1) %35), !dbg !62
  %37 = call i1 @llvm.expect.i1(i1 %36, i1 0)
  br i1 %37, label %53, label %60
38:
  %39 = load i64, ptr %3
  %40 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %39), !dbg !65
  %41 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %40), !dbg !66
  %42 = load i64, ptr %4
  %43 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %42), !dbg !67
  %44 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %43), !dbg !68
  %45 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !69
  %46 = getelementptr inbounds ptr addrspace(1), ptr %45, i64 0
  store ptr addrspace(1) %41, ptr %46
  %47 = getelementptr inbounds ptr addrspace(1), ptr %45, i64 1
  store ptr addrspace(1) %44, ptr %47
  %48 = load ptr addrspace(1), ptr %f
  %49 = call i1 @_bal_function_is_closure(ptr addrspace(1) %48), !dbg !70
  %50 = call i1 @llvm.expect.i1(i1 %49, i1 0)
  br i1 %50, label %65, label %71
51:
  %52 = load i64, ptr %5
  ret i64 %52
53:
  %54 = bitcast ptr %23 to ptr
  %55 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %54, i32 0, i32 3
  %56 = load i64, ptr %3
  %57 = load i64, ptr %4
  %58 = bitcast ptr %27 to ptr
  %59 = call i64 %58(ptr %55, i64 %56, i64 %57), !dbg !63
  store i64 %59, ptr %5
  br label %64
60:
  %61 = load i64, ptr %3
  %62 = load i64, ptr %4
  %63 = call i64 %27(i64 %61, i64 %62), !dbg !64
  store i64 %63, ptr %5
  br label %64
64:
  br label %51
65:
  %66 = bitcast ptr %23 to ptr
  %67 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %66, i32 0, i32 3
  %68 = load ptr, ptr %28
  %69 = call ptr addrspace(1) %68(ptr %27, ptr %45, i64 2, i1 1, ptr %67), !dbg !71
  %70 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %69), !dbg !72
  store i64 %70, ptr %5
  br label %76
71:
  %72 = addrspacecast ptr addrspace(1) null to ptr
  %73 = load ptr, ptr %28
  %74 = call ptr addrspace(1) %73(ptr %27, ptr %45, i64 2, i1 0, ptr %72), !dbg !73
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !74
  store i64 %75, ptr %5
  br label %76
76:
  br label %51
}
define internal i64 @_B_add(i64 %0, i64 %1) !dbg !9 {
  %left = alloca i64
  %right = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %left
  store i64 %1, ptr %right
  %9 = load i64, ptr %left
  %10 = load i64, ptr %right
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !77
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 7172), !dbg !75
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !76
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 7425), !dbg !75
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @_B_mul(i64 %0, i64 %1) !dbg !11 {
  %left = alloca i64
  %right = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %left
  store i64 %1, ptr %right
  %9 = load i64, ptr %left
  %10 = load i64, ptr %right
  %11 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !80
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 8196), !dbg !78
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !79
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 8449), !dbg !78
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @_B_addAny(i64 %0, ptr addrspace(1) %1) !dbg !13 {
  %init = alloca i64
  %rest = alloca ptr addrspace(1)
  %sum = alloca i64
  %3 = alloca i64
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %38, label %12
12:
  store i64 %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %13 = load i64, ptr %init
  store i64 %13, ptr %sum
  %14 = load ptr addrspace(1), ptr %rest
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %14), !dbg !83
  %16 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %15), !dbg !84
  store i64 %16, ptr %3
  store i64 0, ptr %i
  br label %17
17:
  %18 = load i64, ptr %i
  %19 = load i64, ptr %3
  %20 = icmp slt i64 %18, %19
  store i1 %20, ptr %4
  %21 = load i1, ptr %4
  br i1 %21, label %24, label %22
22:
  %23 = load i64, ptr %sum
  ret i64 %23
24:
  %25 = load ptr addrspace(1), ptr %rest
  %26 = load i64, ptr %i
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 72057594037927928)
  %28 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %29 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %28, i64 0, i32 1
  %30 = load i64, ptr addrspace(1) %29, align 8
  %31 = icmp ult i64 %26, %30
  br i1 %31, label %40, label %43
32:
  %33 = load i64, ptr %i
  %34 = add nsw i64 %33, 1
  store i64 %34, ptr %7
  %35 = load i64, ptr %7
  store i64 %35, ptr %i
  br label %17
36:
  %37 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !85
  unreachable
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 9220), !dbg !81
  call void @_bal_panic(ptr addrspace(1) %39), !dbg !82
  unreachable
40:
  %41 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 4)
  %42 = icmp ne ptr addrspace(1) %41, null
  br i1 %42, label %45, label %51
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 9989), !dbg !81
  store ptr addrspace(1) %44, ptr %8
  br label %36
45:
  %46 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %28, i64 0, i32 3
  %47 = load ptr addrspace(1), ptr addrspace(1) %46, align 8
  %48 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %49 = getelementptr inbounds [0 x i64], ptr addrspace(1) %48, i64 0, i64 %26
  %50 = load i64, ptr addrspace(1) %49, align 8
  store i64 %50, ptr %5
  br label %57
51:
  %52 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %28, i64 0, i32 0
  %53 = load ptr, ptr addrspace(1) %52, align 8
  %54 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %53, i64 0, i32 6
  %55 = load ptr, ptr %54, align 8
  %56 = call i64 %55(ptr addrspace(1) %25, i64 %26)
  store i64 %56, ptr %5
  br label %57
57:
  %58 = load i64, ptr %sum
  %59 = load i64, ptr %5
  %60 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %58, i64 %59)
  %61 = extractvalue {i64, i1} %60, 1
  br i1 %61, label %65, label %62
62:
  %63 = extractvalue {i64, i1} %60, 0
  store i64 %63, ptr %6
  %64 = load i64, ptr %6
  store i64 %64, ptr %sum
  br label %32
65:
  %66 = call ptr addrspace(1) @_bal_panic_construct(i64 9985), !dbg !81
  store ptr addrspace(1) %66, ptr %8
  br label %36
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/record1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"exec", linkageName:"_B_exec", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"add", linkageName:"_B_add", scope: !1, file: !1, line: 28, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"mul", linkageName:"_B_mul", scope: !1, file: !1, line: 32, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"addAny", linkageName:"_B_addAny", scope: !1, file: !1, line: 36, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 10, column: 16, scope: !5)
!17 = !DILocation(line: 11, column: 24, scope: !5)
!18 = !DILocation(line: 11, column: 24, scope: !5)
!19 = !DILocation(line: 11, column: 24, scope: !5)
!20 = !DILocation(line: 11, column: 24, scope: !5)
!21 = !DILocation(line: 12, column: 15, scope: !5)
!22 = !DILocation(line: 12, column: 15, scope: !5)
!23 = !DILocation(line: 12, column: 15, scope: !5)
!24 = !DILocation(line: 12, column: 4, scope: !5)
!25 = !DILocation(line: 13, column: 24, scope: !5)
!26 = !DILocation(line: 13, column: 24, scope: !5)
!27 = !DILocation(line: 13, column: 24, scope: !5)
!28 = !DILocation(line: 13, column: 24, scope: !5)
!29 = !DILocation(line: 14, column: 15, scope: !5)
!30 = !DILocation(line: 14, column: 15, scope: !5)
!31 = !DILocation(line: 14, column: 15, scope: !5)
!32 = !DILocation(line: 14, column: 4, scope: !5)
!33 = !DILocation(line: 15, column: 24, scope: !5)
!34 = !DILocation(line: 15, column: 24, scope: !5)
!35 = !DILocation(line: 15, column: 24, scope: !5)
!36 = !DILocation(line: 15, column: 24, scope: !5)
!37 = !DILocation(line: 15, column: 24, scope: !5)
!38 = !DILocation(line: 16, column: 15, scope: !5)
!39 = !DILocation(line: 16, column: 15, scope: !5)
!40 = !DILocation(line: 16, column: 15, scope: !5)
!41 = !DILocation(line: 16, column: 4, scope: !5)
!42 = !DILocation(line: 17, column: 5, scope: !5)
!43 = !DILocation(line: 18, column: 15, scope: !5)
!44 = !DILocation(line: 18, column: 15, scope: !5)
!45 = !DILocation(line: 18, column: 15, scope: !5)
!46 = !DILocation(line: 18, column: 4, scope: !5)
!47 = !DILocation(line: 19, column: 5, scope: !5)
!48 = !DILocation(line: 19, column: 5, scope: !5)
!49 = !DILocation(line: 20, column: 15, scope: !5)
!50 = !DILocation(line: 20, column: 15, scope: !5)
!51 = !DILocation(line: 20, column: 15, scope: !5)
!52 = !DILocation(line: 20, column: 4, scope: !5)
!53 = !DILocation(line: 21, column: 0, scope: !5)
!54 = !DILocation(line: 0, column: 0, scope: !7)
!55 = !DILocation(line: 23, column: 9, scope: !7)
!56 = !DILocation(line: 24, column: 13, scope: !7)
!57 = !DILocation(line: 24, column: 13, scope: !7)
!58 = !DILocation(line: 25, column: 15, scope: !7)
!59 = !DILocation(line: 25, column: 15, scope: !7)
!60 = !DILocation(line: 25, column: 24, scope: !7)
!61 = !DILocation(line: 25, column: 24, scope: !7)
!62 = !DILocation(line: 25, column: 11, scope: !7)
!63 = !DILocation(line: 25, column: 11, scope: !7)
!64 = !DILocation(line: 25, column: 11, scope: !7)
!65 = !DILocation(line: 25, column: 11, scope: !7)
!66 = !DILocation(line: 25, column: 11, scope: !7)
!67 = !DILocation(line: 25, column: 11, scope: !7)
!68 = !DILocation(line: 25, column: 11, scope: !7)
!69 = !DILocation(line: 25, column: 11, scope: !7)
!70 = !DILocation(line: 25, column: 11, scope: !7)
!71 = !DILocation(line: 25, column: 11, scope: !7)
!72 = !DILocation(line: 25, column: 11, scope: !7)
!73 = !DILocation(line: 25, column: 11, scope: !7)
!74 = !DILocation(line: 25, column: 11, scope: !7)
!75 = !DILocation(line: 0, column: 0, scope: !9)
!76 = !DILocation(line: 28, column: 9, scope: !9)
!77 = !DILocation(line: 30, column: 0, scope: !9)
!78 = !DILocation(line: 0, column: 0, scope: !11)
!79 = !DILocation(line: 32, column: 9, scope: !11)
!80 = !DILocation(line: 34, column: 0, scope: !11)
!81 = !DILocation(line: 0, column: 0, scope: !13)
!82 = !DILocation(line: 36, column: 9, scope: !13)
!83 = !DILocation(line: 38, column: 32, scope: !13)
!84 = !DILocation(line: 38, column: 32, scope: !13)
!85 = !DILocation(line: 42, column: 0, scope: !13)
