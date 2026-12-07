@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_add}, align 8
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_nAdd}, align 8
@_Bi04root4 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root4, ptr @_B_increment}, align 8
@_Bt04root5 = external constant {i32, i32, [0 x ptr]}
@_Bt04root6 = external constant {i32, i32, [0 x ptr]}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_mapping_indexed_set(ptr addrspace(1), i64, ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) readonly, i64)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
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
  br i1 %14, label %44, label %15
15:
  %16 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 3), !dbg !17
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !18
  call void @_bal_mapping_init_member(ptr addrspace(1) %16, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441224294), ptr addrspace(1) %17), !dbg !19
  %18 = and i64 72057594037927935, 1
  %19 = or i64 2449958197289549824, %18
  %20 = getelementptr i8, ptr addrspace(1) null, i64 %19
  call void @_bal_mapping_init_member(ptr addrspace(1) %16, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047724), ptr addrspace(1) %20), !dbg !20
  %21 = and i64 72057594037927935, 2
  %22 = or i64 2449958197289549824, %21
  %23 = getelementptr i8, ptr addrspace(1) null, i64 %22
  call void @_bal_mapping_init_member(ptr addrspace(1) %16, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432047730), ptr addrspace(1) %23), !dbg !21
  store ptr addrspace(1) %16, ptr %1
  %24 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %24, ptr %a
  %25 = load ptr addrspace(1), ptr %a
  %26 = call i64 @_B_executeOp(ptr addrspace(1) %25), !dbg !22
  store i64 %26, ptr %2
  %27 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !23
  %28 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 3
  %29 = load ptr addrspace(1), ptr addrspace(1) %28, align 8
  %30 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %31 = load i64, ptr %2
  %32 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %31), !dbg !24
  %33 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %30, i64 0, i64 0
  store ptr addrspace(1) %32, ptr addrspace(1) %33
  %34 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 1
  store i64 1, ptr addrspace(1) %34
  %35 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %36 = getelementptr i8, ptr addrspace(1) %35, i64 864691128455135236
  store ptr addrspace(1) %36, ptr %3
  %37 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %37), !dbg !25
  store ptr addrspace(1) null, ptr %4
  %38 = load ptr addrspace(1), ptr %a
  %39 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !26
  %40 = call i64 @_bal_mapping_indexed_set(ptr addrspace(1) %38, i64 0, ptr addrspace(1) %39), !dbg !27
  %41 = icmp eq i64 %40, 0
  br i1 %41, label %46, label %64
42:
  %43 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !38
  unreachable
44:
  %45 = call ptr addrspace(1) @_bal_panic_construct(i64 2820), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %45), !dbg !16
  unreachable
46:
  %47 = load ptr addrspace(1), ptr %a
  %48 = call i64 @_B_executeOp(ptr addrspace(1) %47), !dbg !28
  store i64 %48, ptr %5
  %49 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !29
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = load i64, ptr %5
  %54 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %53), !dbg !30
  %55 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %52, i64 0, i64 0
  store ptr addrspace(1) %54, ptr addrspace(1) %55
  %56 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %49, i64 0, i32 1
  store i64 1, ptr addrspace(1) %56
  %57 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %58 = getelementptr i8, ptr addrspace(1) %57, i64 864691128455135236
  store ptr addrspace(1) %58, ptr %6
  %59 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %59), !dbg !31
  store ptr addrspace(1) null, ptr %7
  %60 = load ptr addrspace(1), ptr %a
  %61 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !32
  %62 = call i64 @_bal_mapping_indexed_set(ptr addrspace(1) %60, i64 0, ptr addrspace(1) %61), !dbg !33
  %63 = icmp eq i64 %62, 0
  br i1 %63, label %67, label %81
64:
  %65 = or i64 %40, 3584
  %66 = call ptr addrspace(1) @_bal_panic_construct(i64 %65), !dbg !15
  store ptr addrspace(1) %66, ptr %11
  br label %42
67:
  %68 = load ptr addrspace(1), ptr %a
  %69 = call i64 @_B_executeOp(ptr addrspace(1) %68), !dbg !34
  store i64 %69, ptr %8
  %70 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !35
  %71 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %70, i64 0, i32 3
  %72 = load ptr addrspace(1), ptr addrspace(1) %71, align 8
  %73 = bitcast ptr addrspace(1) %72 to ptr addrspace(1)
  %74 = load i64, ptr %8
  %75 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %74), !dbg !36
  %76 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %73, i64 0, i64 0
  store ptr addrspace(1) %75, ptr addrspace(1) %76
  %77 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %70, i64 0, i32 1
  store i64 1, ptr addrspace(1) %77
  %78 = bitcast ptr addrspace(1) %70 to ptr addrspace(1)
  %79 = getelementptr i8, ptr addrspace(1) %78, i64 864691128455135236
  store ptr addrspace(1) %79, ptr %9
  %80 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %80), !dbg !37
  store ptr addrspace(1) null, ptr %10
  ret void
81:
  %82 = or i64 %62, 4096
  %83 = call ptr addrspace(1) @_bal_panic_construct(i64 %82), !dbg !15
  store ptr addrspace(1) %83, ptr %11
  br label %42
}
define internal i64 @_B_executeOp(ptr addrspace(1) %0) !dbg !7 {
  %op = alloca ptr addrspace(1)
  %fn = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %fn.1 = alloca ptr addrspace(1)
  %fn.2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %f = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %57, label %11
11:
  store ptr addrspace(1) %0, ptr %op
  %12 = load ptr addrspace(1), ptr %op
  %13 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %12, i64 0), !dbg !41
  %14 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %12, ptr addrspace(1) %13), !dbg !42
  store ptr addrspace(1) %14, ptr %2
  %15 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %15, ptr %fn
  %16 = load ptr addrspace(1), ptr %fn
  %17 = call i1 @_bal_type_contains(ptr @_Bt04root5, ptr addrspace(1) %16), !dbg !43
  br i1 %17, label %18, label %38
18:
  %19 = load ptr addrspace(1), ptr %fn
  store ptr addrspace(1) %19, ptr %fn.1
  %20 = load ptr addrspace(1), ptr %op
  %21 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %20, i64 1), !dbg !58
  %22 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %21), !dbg !59
  store i64 %22, ptr %3
  %23 = load ptr addrspace(1), ptr %op
  %24 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %23, i64 2), !dbg !60
  %25 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %24), !dbg !61
  store i64 %25, ptr %4
  %26 = load ptr addrspace(1), ptr %fn.1
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 72057594037927928)
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = bitcast ptr %28 to ptr
  %30 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 0
  %31 = load ptr, ptr %30
  %32 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 1
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr addrspace(1), ptr %fn.1
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 4)
  %37 = icmp ne ptr addrspace(1) %36, null
  br i1 %37, label %96, label %100
38:
  %39 = load ptr addrspace(1), ptr %fn
  store ptr addrspace(1) %39, ptr %fn.2
  %40 = load ptr addrspace(1), ptr %fn.2
  %41 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %40), !dbg !44
  store ptr addrspace(1) %41, ptr %f
  %42 = load ptr addrspace(1), ptr %op
  %43 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %42, i64 1), !dbg !45
  %44 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %43), !dbg !46
  store i64 %44, ptr %6
  %45 = load ptr addrspace(1), ptr %f
  %46 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %45, i64 72057594037927928)
  %47 = addrspacecast ptr addrspace(1) %46 to ptr
  %48 = bitcast ptr %47 to ptr
  %49 = getelementptr inbounds {ptr, ptr}, ptr %48, i32 0, i32 0
  %50 = load ptr, ptr %49
  %51 = getelementptr inbounds {ptr, ptr}, ptr %48, i32 0, i32 1
  %52 = load ptr, ptr %51
  %53 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %50, i32 0, i32 1
  %54 = load ptr addrspace(1), ptr %f
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 4)
  %56 = icmp ne ptr addrspace(1) %55, null
  br i1 %56, label %59, label %63
57:
  %58 = call ptr addrspace(1) @_bal_panic_construct(i64 5124), !dbg !39
  call void @_bal_panic(ptr addrspace(1) %58), !dbg !40
  unreachable
59:
  %60 = load ptr addrspace(1), ptr %f
  %61 = call i1 @_bal_function_is_closure(ptr addrspace(1) %60), !dbg !47
  %62 = call i1 @llvm.expect.i1(i1 %61, i1 0)
  br i1 %62, label %74, label %80
63:
  %64 = load i64, ptr %6
  %65 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %64), !dbg !50
  %66 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %65), !dbg !51
  %67 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !52
  %68 = getelementptr inbounds ptr addrspace(1), ptr %67, i64 0
  store ptr addrspace(1) %66, ptr %68
  %69 = load ptr addrspace(1), ptr %f
  %70 = call i1 @_bal_function_is_closure(ptr addrspace(1) %69), !dbg !53
  %71 = call i1 @llvm.expect.i1(i1 %70, i1 0)
  br i1 %71, label %84, label %90
72:
  %73 = load i64, ptr %7
  ret i64 %73
74:
  %75 = bitcast ptr %48 to ptr
  %76 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %75, i32 0, i32 3
  %77 = load i64, ptr %6
  %78 = bitcast ptr %52 to ptr
  %79 = call i64 %78(ptr %76, i64 %77), !dbg !48
  store i64 %79, ptr %7
  br label %83
80:
  %81 = load i64, ptr %6
  %82 = call i64 %52(i64 %81), !dbg !49
  store i64 %82, ptr %7
  br label %83
83:
  br label %72
84:
  %85 = bitcast ptr %48 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %53
  %88 = call ptr addrspace(1) %87(ptr %52, ptr %67, i64 1, i1 1, ptr %86), !dbg !54
  %89 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %88), !dbg !55
  store i64 %89, ptr %7
  br label %95
90:
  %91 = addrspacecast ptr addrspace(1) null to ptr
  %92 = load ptr, ptr %53
  %93 = call ptr addrspace(1) %92(ptr %52, ptr %67, i64 1, i1 0, ptr %91), !dbg !56
  %94 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %93), !dbg !57
  store i64 %94, ptr %7
  br label %95
95:
  br label %72
96:
  %97 = load ptr addrspace(1), ptr %fn.1
  %98 = call i1 @_bal_function_is_closure(ptr addrspace(1) %97), !dbg !62
  %99 = call i1 @llvm.expect.i1(i1 %98, i1 0)
  br i1 %99, label %115, label %122
100:
  %101 = load i64, ptr %3
  %102 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %101), !dbg !65
  %103 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %102), !dbg !66
  %104 = load i64, ptr %4
  %105 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %104), !dbg !67
  %106 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %105), !dbg !68
  %107 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !69
  %108 = getelementptr inbounds ptr addrspace(1), ptr %107, i64 0
  store ptr addrspace(1) %103, ptr %108
  %109 = getelementptr inbounds ptr addrspace(1), ptr %107, i64 1
  store ptr addrspace(1) %106, ptr %109
  %110 = load ptr addrspace(1), ptr %fn.1
  %111 = call i1 @_bal_function_is_closure(ptr addrspace(1) %110), !dbg !70
  %112 = call i1 @llvm.expect.i1(i1 %111, i1 0)
  br i1 %112, label %127, label %133
113:
  %114 = load i64, ptr %5
  ret i64 %114
115:
  %116 = bitcast ptr %29 to ptr
  %117 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %116, i32 0, i32 3
  %118 = load i64, ptr %3
  %119 = load i64, ptr %4
  %120 = bitcast ptr %33 to ptr
  %121 = call i64 %120(ptr %117, i64 %118, i64 %119), !dbg !63
  store i64 %121, ptr %5
  br label %126
122:
  %123 = load i64, ptr %3
  %124 = load i64, ptr %4
  %125 = call i64 %33(i64 %123, i64 %124), !dbg !64
  store i64 %125, ptr %5
  br label %126
126:
  br label %113
127:
  %128 = bitcast ptr %29 to ptr
  %129 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %128, i32 0, i32 3
  %130 = load ptr, ptr %34
  %131 = call ptr addrspace(1) %130(ptr %33, ptr %107, i64 2, i1 1, ptr %129), !dbg !71
  %132 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %131), !dbg !72
  store i64 %132, ptr %5
  br label %138
133:
  %134 = addrspacecast ptr addrspace(1) null to ptr
  %135 = load ptr, ptr %34
  %136 = call ptr addrspace(1) %135(ptr %33, ptr %107, i64 2, i1 0, ptr %134), !dbg !73
  %137 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %136), !dbg !74
  store i64 %137, ptr %5
  br label %138
138:
  br label %113
}
define internal i64 @_B_add(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !9 {
  %lhs = alloca ptr addrspace(1)
  %rhs = alloca ptr addrspace(1)
  %lhs.1 = alloca ptr addrspace(1)
  %lhs.2 = alloca i64
  %rhs.1 = alloca ptr addrspace(1)
  %rhs.2 = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %36, label %8
8:
  store ptr addrspace(1) %0, ptr %lhs
  store ptr addrspace(1) %1, ptr %rhs
  %9 = load ptr addrspace(1), ptr %lhs
  %10 = addrspacecast ptr addrspace(1) %9 to ptr
  %11 = ptrtoint ptr %10 to i64
  %12 = and i64 %11, 2233785415175766016
  %13 = icmp eq i64 %12, 360287970189639680
  br i1 %13, label %14, label %16
14:
  %15 = load ptr addrspace(1), ptr %lhs
  store ptr addrspace(1) %15, ptr %lhs.1
  br label %33
16:
  %17 = load ptr addrspace(1), ptr %lhs
  %18 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %17), !dbg !77
  store i64 %18, ptr %lhs.2
  %19 = load ptr addrspace(1), ptr %rhs
  %20 = addrspacecast ptr addrspace(1) %19 to ptr
  %21 = ptrtoint ptr %20 to i64
  %22 = and i64 %21, 2233785415175766016
  %23 = icmp eq i64 %22, 360287970189639680
  br i1 %23, label %24, label %26
24:
  %25 = load ptr addrspace(1), ptr %rhs
  store ptr addrspace(1) %25, ptr %rhs.1
  br label %33
26:
  %27 = load ptr addrspace(1), ptr %rhs
  %28 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %27), !dbg !78
  store i64 %28, ptr %rhs.2
  %29 = load i64, ptr %lhs.2
  %30 = load i64, ptr %rhs.2
  %31 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %29, i64 %30)
  %32 = extractvalue {i64, i1} %31, 1
  br i1 %32, label %41, label %38
33:
  ret i64 0
34:
  %35 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !79
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 7684), !dbg !75
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !76
  unreachable
38:
  %39 = extractvalue {i64, i1} %31, 0
  store i64 %39, ptr %3
  %40 = load i64, ptr %3
  ret i64 %40
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 8705), !dbg !75
  store ptr addrspace(1) %42, ptr %4
  br label %34
}
define internal i64 @_B_nAdd(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !11 {
  %init = alloca ptr addrspace(1)
  %rest = alloca ptr addrspace(1)
  %init.1 = alloca ptr addrspace(1)
  %init.2 = alloca i64
  %rest.1 = alloca ptr addrspace(1)
  %rest.2 = alloca ptr addrspace(1)
  %result = alloca i64
  %3 = alloca i64
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %55, label %12
12:
  store ptr addrspace(1) %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %13 = load ptr addrspace(1), ptr %init
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = ptrtoint ptr %14 to i64
  %16 = and i64 %15, 2233785415175766016
  %17 = icmp eq i64 %16, 360287970189639680
  br i1 %17, label %18, label %20
18:
  %19 = load ptr addrspace(1), ptr %init
  store ptr addrspace(1) %19, ptr %init.1
  br label %33
20:
  %21 = load ptr addrspace(1), ptr %init
  %22 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %21), !dbg !82
  store i64 %22, ptr %init.2
  %23 = load ptr addrspace(1), ptr %rest
  %24 = call i1 @_bal_type_contains(ptr @_Bt04root6, ptr addrspace(1) %23), !dbg !83
  br i1 %24, label %25, label %27
25:
  %26 = load ptr addrspace(1), ptr %rest
  store ptr addrspace(1) %26, ptr %rest.1
  br label %33
27:
  %28 = load ptr addrspace(1), ptr %rest
  store ptr addrspace(1) %28, ptr %rest.2
  %29 = load i64, ptr %init.2
  store i64 %29, ptr %result
  %30 = load ptr addrspace(1), ptr %rest.2
  %31 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %30), !dbg !84
  %32 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %31), !dbg !85
  store i64 %32, ptr %3
  store i64 0, ptr %i
  br label %34
33:
  ret i64 -1
34:
  %35 = load i64, ptr %i
  %36 = load i64, ptr %3
  %37 = icmp slt i64 %35, %36
  store i1 %37, ptr %4
  %38 = load i1, ptr %4
  br i1 %38, label %41, label %39
39:
  %40 = load i64, ptr %result
  ret i64 %40
41:
  %42 = load ptr addrspace(1), ptr %rest.2
  %43 = load i64, ptr %i
  %44 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %42, i64 72057594037927928)
  %45 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %46 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %45, i64 0, i32 1
  %47 = load i64, ptr addrspace(1) %46, align 8
  %48 = icmp ult i64 %43, %47
  br i1 %48, label %57, label %68
49:
  %50 = load i64, ptr %i
  %51 = add nsw i64 %50, 1
  store i64 %51, ptr %7
  %52 = load i64, ptr %7
  store i64 %52, ptr %i
  br label %34
53:
  %54 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %54), !dbg !88
  unreachable
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 9476), !dbg !80
  call void @_bal_panic(ptr addrspace(1) %56), !dbg !81
  unreachable
57:
  %58 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %45, i64 0, i32 0
  %59 = load ptr, ptr addrspace(1) %58, align 8
  %60 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %59, i64 0, i32 3
  %61 = load ptr, ptr %60, align 8
  %62 = call ptr addrspace(1) %61(ptr addrspace(1) %42, i64 %43)
  store ptr addrspace(1) %62, ptr %5
  %63 = load i64, ptr %result
  %64 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %63), !dbg !86
  %65 = load ptr addrspace(1), ptr %5
  %66 = call i64 @_B_add(ptr addrspace(1) %64, ptr addrspace(1) %65), !dbg !87
  store i64 %66, ptr %6
  %67 = load i64, ptr %6
  store i64 %67, ptr %result
  br label %49
68:
  %69 = call ptr addrspace(1) @_bal_panic_construct(i64 11013), !dbg !80
  store ptr addrspace(1) %69, ptr %8
  br label %53
}
define internal i64 @_B_increment(ptr addrspace(1) %0) !dbg !13 {
  %lhs = alloca ptr addrspace(1)
  %lhs.1 = alloca ptr addrspace(1)
  %lhs.2 = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %23, label %7
7:
  store ptr addrspace(1) %0, ptr %lhs
  %8 = load ptr addrspace(1), ptr %lhs
  %9 = addrspacecast ptr addrspace(1) %8 to ptr
  %10 = ptrtoint ptr %9 to i64
  %11 = and i64 %10, 2233785415175766016
  %12 = icmp eq i64 %11, 360287970189639680
  br i1 %12, label %13, label %15
13:
  %14 = load ptr addrspace(1), ptr %lhs
  store ptr addrspace(1) %14, ptr %lhs.1
  ret i64 0
15:
  %16 = load ptr addrspace(1), ptr %lhs
  %17 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %16), !dbg !91
  store i64 %17, ptr %lhs.2
  %18 = load i64, ptr %lhs.2
  %19 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %18, i64 1)
  %20 = extractvalue {i64, i1} %19, 1
  br i1 %20, label %28, label %25
21:
  %22 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !92
  unreachable
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 12292), !dbg !89
  call void @_bal_panic(ptr addrspace(1) %24), !dbg !90
  unreachable
25:
  %26 = extractvalue {i64, i1} %19, 0
  store i64 %26, ptr %2
  %27 = load i64, ptr %2
  ret i64 %27
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 13313), !dbg !89
  store ptr addrspace(1) %29, ptr %3
  br label %21
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/record4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 11, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"executeOp", linkageName:"_B_executeOp", scope: !1, file: !1, line: 20, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"add", linkageName:"_B_add", scope: !1, file: !1, line: 30, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"nAdd", linkageName:"_B_nAdd", scope: !1, file: !1, line: 37, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"increment", linkageName:"_B_increment", scope: !1, file: !1, line: 48, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 11, column: 16, scope: !5)
!17 = !DILocation(line: 12, column: 11, scope: !5)
!18 = !DILocation(line: 12, column: 11, scope: !5)
!19 = !DILocation(line: 12, column: 11, scope: !5)
!20 = !DILocation(line: 12, column: 11, scope: !5)
!21 = !DILocation(line: 12, column: 11, scope: !5)
!22 = !DILocation(line: 13, column: 15, scope: !5)
!23 = !DILocation(line: 13, column: 15, scope: !5)
!24 = !DILocation(line: 13, column: 15, scope: !5)
!25 = !DILocation(line: 13, column: 4, scope: !5)
!26 = !DILocation(line: 14, column: 5, scope: !5)
!27 = !DILocation(line: 14, column: 5, scope: !5)
!28 = !DILocation(line: 15, column: 15, scope: !5)
!29 = !DILocation(line: 15, column: 15, scope: !5)
!30 = !DILocation(line: 15, column: 15, scope: !5)
!31 = !DILocation(line: 15, column: 4, scope: !5)
!32 = !DILocation(line: 16, column: 5, scope: !5)
!33 = !DILocation(line: 16, column: 5, scope: !5)
!34 = !DILocation(line: 17, column: 15, scope: !5)
!35 = !DILocation(line: 17, column: 15, scope: !5)
!36 = !DILocation(line: 17, column: 15, scope: !5)
!37 = !DILocation(line: 17, column: 4, scope: !5)
!38 = !DILocation(line: 18, column: 0, scope: !5)
!39 = !DILocation(line: 0, column: 0, scope: !7)
!40 = !DILocation(line: 20, column: 9, scope: !7)
!41 = !DILocation(line: 21, column: 28, scope: !7)
!42 = !DILocation(line: 21, column: 28, scope: !7)
!43 = !DILocation(line: 22, column: 10, scope: !7)
!44 = !DILocation(line: 25, column: 18, scope: !7)
!45 = !DILocation(line: 26, column: 19, scope: !7)
!46 = !DILocation(line: 26, column: 19, scope: !7)
!47 = !DILocation(line: 26, column: 15, scope: !7)
!48 = !DILocation(line: 26, column: 15, scope: !7)
!49 = !DILocation(line: 26, column: 15, scope: !7)
!50 = !DILocation(line: 26, column: 15, scope: !7)
!51 = !DILocation(line: 26, column: 15, scope: !7)
!52 = !DILocation(line: 26, column: 15, scope: !7)
!53 = !DILocation(line: 26, column: 15, scope: !7)
!54 = !DILocation(line: 26, column: 15, scope: !7)
!55 = !DILocation(line: 26, column: 15, scope: !7)
!56 = !DILocation(line: 26, column: 15, scope: !7)
!57 = !DILocation(line: 26, column: 15, scope: !7)
!58 = !DILocation(line: 23, column: 20, scope: !7)
!59 = !DILocation(line: 23, column: 20, scope: !7)
!60 = !DILocation(line: 23, column: 28, scope: !7)
!61 = !DILocation(line: 23, column: 28, scope: !7)
!62 = !DILocation(line: 23, column: 15, scope: !7)
!63 = !DILocation(line: 23, column: 15, scope: !7)
!64 = !DILocation(line: 23, column: 15, scope: !7)
!65 = !DILocation(line: 23, column: 15, scope: !7)
!66 = !DILocation(line: 23, column: 15, scope: !7)
!67 = !DILocation(line: 23, column: 15, scope: !7)
!68 = !DILocation(line: 23, column: 15, scope: !7)
!69 = !DILocation(line: 23, column: 15, scope: !7)
!70 = !DILocation(line: 23, column: 15, scope: !7)
!71 = !DILocation(line: 23, column: 15, scope: !7)
!72 = !DILocation(line: 23, column: 15, scope: !7)
!73 = !DILocation(line: 23, column: 15, scope: !7)
!74 = !DILocation(line: 23, column: 15, scope: !7)
!75 = !DILocation(line: 0, column: 0, scope: !9)
!76 = !DILocation(line: 30, column: 9, scope: !9)
!77 = !DILocation(line: 31, column: 11, scope: !9)
!78 = !DILocation(line: 31, column: 28, scope: !9)
!79 = !DILocation(line: 35, column: 0, scope: !9)
!80 = !DILocation(line: 0, column: 0, scope: !11)
!81 = !DILocation(line: 37, column: 9, scope: !11)
!82 = !DILocation(line: 38, column: 12, scope: !11)
!83 = !DILocation(line: 38, column: 30, scope: !11)
!84 = !DILocation(line: 42, column: 31, scope: !11)
!85 = !DILocation(line: 42, column: 31, scope: !11)
!86 = !DILocation(line: 43, column: 17, scope: !11)
!87 = !DILocation(line: 43, column: 17, scope: !11)
!88 = !DILocation(line: 46, column: 0, scope: !11)
!89 = !DILocation(line: 0, column: 0, scope: !13)
!90 = !DILocation(line: 48, column: 9, scope: !13)
!91 = !DILocation(line: 49, column: 11, scope: !13)
!92 = !DILocation(line: 53, column: 0, scope: !13)
