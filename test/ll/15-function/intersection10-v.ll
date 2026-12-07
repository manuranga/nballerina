@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_moveFn}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Be04root4 = external constant i32
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) readonly, ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_structure_exactify(ptr addrspace(1) readonly, ptr readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @_bal_mapping_set(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %fn = alloca ptr addrspace(1)
  %cp = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %cp2 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %p = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %p2 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %48, label %12
12:
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !15
  store ptr addrspace(1) %13, ptr %fn
  %14 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 3), !dbg !16
  call void @_bal_mapping_init_member(ptr addrspace(1) %14, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738032947170668387), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573431063922)), !dbg !17
  %15 = and i64 72057594037927935, 10
  %16 = or i64 2449958197289549824, %15
  %17 = getelementptr i8, ptr addrspace(1) null, i64 %16
  call void @_bal_mapping_init_member(ptr addrspace(1) %14, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %17), !dbg !18
  %18 = and i64 72057594037927935, 20
  %19 = or i64 2449958197289549824, %18
  %20 = getelementptr i8, ptr addrspace(1) null, i64 %19
  call void @_bal_mapping_init_member(ptr addrspace(1) %14, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433), ptr addrspace(1) %20), !dbg !19
  store ptr addrspace(1) %14, ptr %1
  %21 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %21, ptr %cp
  %22 = load ptr addrspace(1), ptr %fn
  %23 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %22, i64 72057594037927928)
  %24 = addrspacecast ptr addrspace(1) %23 to ptr
  %25 = bitcast ptr %24 to ptr
  %26 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26
  %28 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 1
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr addrspace(1), ptr %cp
  %32 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %31), !dbg !20
  %33 = and i64 72057594037927935, 10
  %34 = or i64 2449958197289549824, %33
  %35 = getelementptr i8, ptr addrspace(1) null, i64 %34
  %36 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %35), !dbg !21
  %37 = and i64 72057594037927935, 20
  %38 = or i64 2449958197289549824, %37
  %39 = getelementptr i8, ptr addrspace(1) null, i64 %38
  %40 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %39), !dbg !22
  %41 = call ptr @_bal_function_alloc_uniform_args(i64 3), !dbg !23
  %42 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 0
  store ptr addrspace(1) %32, ptr %42
  %43 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 1
  store ptr addrspace(1) %36, ptr %43
  %44 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 2
  store ptr addrspace(1) %40, ptr %44
  %45 = load ptr addrspace(1), ptr %fn
  %46 = call i1 @_bal_function_is_closure(ptr addrspace(1) %45), !dbg !24
  %47 = call i1 @llvm.expect.i1(i1 %46, i1 0)
  br i1 %47, label %50, label %55
48:
  %49 = call ptr addrspace(1) @_bal_panic_construct(i64 4612), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !14
  unreachable
50:
  %51 = bitcast ptr %25 to ptr
  %52 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %51, i32 0, i32 3
  %53 = load ptr, ptr %30
  %54 = call ptr addrspace(1) %53(ptr %29, ptr %41, i64 3, i1 1, ptr %52), !dbg !25
  store ptr addrspace(1) %54, ptr %2
  br label %59
55:
  %56 = addrspacecast ptr addrspace(1) null to ptr
  %57 = load ptr, ptr %30
  %58 = call ptr addrspace(1) %57(ptr %29, ptr %41, i64 3, i1 0, ptr %56), !dbg !26
  store ptr addrspace(1) %58, ptr %2
  br label %59
59:
  %60 = load ptr addrspace(1), ptr %2
  %61 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %60), !dbg !27
  store ptr addrspace(1) %61, ptr %cp2
  %62 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !28
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %62, i64 0, i32 3
  %64 = load ptr addrspace(1), ptr addrspace(1) %63, align 8
  %65 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %66 = load ptr addrspace(1), ptr %cp2
  %67 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %66), !dbg !29
  %68 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %65, i64 0, i64 0
  store ptr addrspace(1) %67, ptr addrspace(1) %68
  %69 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %62, i64 0, i32 1
  store i64 1, ptr addrspace(1) %69
  %70 = bitcast ptr addrspace(1) %62 to ptr addrspace(1)
  %71 = getelementptr i8, ptr addrspace(1) %70, i64 864691128455135236
  store ptr addrspace(1) %71, ptr %3
  %72 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %72), !dbg !30
  store ptr addrspace(1) null, ptr %4
  %73 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root3, i64 2), !dbg !31
  %74 = and i64 72057594037927935, 10
  %75 = or i64 2449958197289549824, %74
  %76 = getelementptr i8, ptr addrspace(1) null, i64 %75
  call void @_bal_mapping_init_member(ptr addrspace(1) %73, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %76), !dbg !32
  %77 = and i64 72057594037927935, 20
  %78 = or i64 2449958197289549824, %77
  %79 = getelementptr i8, ptr addrspace(1) null, i64 %78
  call void @_bal_mapping_init_member(ptr addrspace(1) %73, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433), ptr addrspace(1) %79), !dbg !33
  store ptr addrspace(1) %73, ptr %5
  %80 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %80, ptr %p
  %81 = load ptr addrspace(1), ptr %fn
  %82 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %81, i64 72057594037927928)
  %83 = addrspacecast ptr addrspace(1) %82 to ptr
  %84 = bitcast ptr %83 to ptr
  %85 = getelementptr inbounds {ptr, ptr}, ptr %84, i32 0, i32 0
  %86 = load ptr, ptr %85
  %87 = getelementptr inbounds {ptr, ptr}, ptr %84, i32 0, i32 1
  %88 = load ptr, ptr %87
  %89 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %86, i32 0, i32 1
  %90 = load ptr addrspace(1), ptr %p
  %91 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %90), !dbg !34
  %92 = and i64 72057594037927935, 10
  %93 = or i64 2449958197289549824, %92
  %94 = getelementptr i8, ptr addrspace(1) null, i64 %93
  %95 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %94), !dbg !35
  %96 = and i64 72057594037927935, 20
  %97 = or i64 2449958197289549824, %96
  %98 = getelementptr i8, ptr addrspace(1) null, i64 %97
  %99 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %98), !dbg !36
  %100 = call ptr @_bal_function_alloc_uniform_args(i64 3), !dbg !37
  %101 = getelementptr inbounds ptr addrspace(1), ptr %100, i64 0
  store ptr addrspace(1) %91, ptr %101
  %102 = getelementptr inbounds ptr addrspace(1), ptr %100, i64 1
  store ptr addrspace(1) %95, ptr %102
  %103 = getelementptr inbounds ptr addrspace(1), ptr %100, i64 2
  store ptr addrspace(1) %99, ptr %103
  %104 = load ptr addrspace(1), ptr %fn
  %105 = call i1 @_bal_function_is_closure(ptr addrspace(1) %104), !dbg !38
  %106 = call i1 @llvm.expect.i1(i1 %105, i1 0)
  br i1 %106, label %107, label %112
107:
  %108 = bitcast ptr %84 to ptr
  %109 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %108, i32 0, i32 3
  %110 = load ptr, ptr %89
  %111 = call ptr addrspace(1) %110(ptr %88, ptr %100, i64 3, i1 1, ptr %109), !dbg !39
  store ptr addrspace(1) %111, ptr %6
  br label %116
112:
  %113 = addrspacecast ptr addrspace(1) null to ptr
  %114 = load ptr, ptr %89
  %115 = call ptr addrspace(1) %114(ptr %88, ptr %100, i64 3, i1 0, ptr %113), !dbg !40
  store ptr addrspace(1) %115, ptr %6
  br label %116
116:
  %117 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %117, ptr %p2
  %118 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !41
  %119 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %118, i64 0, i32 3
  %120 = load ptr addrspace(1), ptr addrspace(1) %119, align 8
  %121 = bitcast ptr addrspace(1) %120 to ptr addrspace(1)
  %122 = load ptr addrspace(1), ptr %p2
  %123 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %122), !dbg !42
  %124 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %121, i64 0, i64 0
  store ptr addrspace(1) %123, ptr addrspace(1) %124
  %125 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %118, i64 0, i32 1
  store i64 1, ptr addrspace(1) %125
  %126 = bitcast ptr addrspace(1) %118 to ptr addrspace(1)
  %127 = getelementptr i8, ptr addrspace(1) %126, i64 864691128455135236
  store ptr addrspace(1) %127, ptr %7
  %128 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %128), !dbg !43
  store ptr addrspace(1) null, ptr %8
  ret void
}
define internal ptr addrspace(1) @_B_moveFn(ptr addrspace(1) %0, i64 %1, i64 %2) !dbg !7 {
  %p = alloca ptr addrspace(1)
  %dx = alloca i64
  %dy = alloca i64
  %p.1 = alloca ptr addrspace(1)
  %p.2 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %movedPoint = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %43, label %12
12:
  store ptr addrspace(1) %0, ptr %p
  store i64 %1, ptr %dx
  store i64 %2, ptr %dy
  %13 = load ptr addrspace(1), ptr %p
  %14 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %13), !dbg !46
  br i1 %14, label %15, label %23
15:
  %16 = load ptr addrspace(1), ptr %p
  %17 = call ptr addrspace(1) @_bal_structure_exactify(ptr addrspace(1) %16, ptr @_Be04root4), !dbg !59
  store ptr addrspace(1) %17, ptr %p.1
  %18 = load ptr addrspace(1), ptr %p.1
  %19 = load i64, ptr %dx
  %20 = load i64, ptr %dy
  %21 = call ptr addrspace(1) @_B_moveColoredPoint(ptr addrspace(1) %18, i64 %19, i64 %20), !dbg !60
  store ptr addrspace(1) %21, ptr %4
  %22 = load ptr addrspace(1), ptr %4
  ret ptr addrspace(1) %22
23:
  %24 = load ptr addrspace(1), ptr %p
  store ptr addrspace(1) %24, ptr %p.2
  %25 = load ptr addrspace(1), ptr %p.2
  %26 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %25), !dbg !47
  %27 = load i64, ptr %dx
  %28 = load i64, ptr %dy
  %29 = call ptr addrspace(1) @_B_movePoint(ptr addrspace(1) %26, i64 %27, i64 %28), !dbg !48
  store ptr addrspace(1) %29, ptr %5
  %30 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %30, ptr %movedPoint
  %31 = load ptr addrspace(1), ptr %movedPoint
  %32 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %31, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432)), !dbg !49
  %33 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %32), !dbg !50
  store i64 %33, ptr %6
  %34 = load ptr addrspace(1), ptr %movedPoint
  %35 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %34, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433)), !dbg !51
  %36 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %35), !dbg !52
  store i64 %36, ptr %7
  %37 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 3), !dbg !53
  call void @_bal_mapping_init_member(ptr addrspace(1) %37, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738032947170668387), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187909674395767)), !dbg !54
  %38 = load i64, ptr %6
  %39 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %38), !dbg !55
  call void @_bal_mapping_init_member(ptr addrspace(1) %37, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %39), !dbg !56
  %40 = load i64, ptr %7
  %41 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %40), !dbg !57
  call void @_bal_mapping_init_member(ptr addrspace(1) %37, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433), ptr addrspace(1) %41), !dbg !58
  store ptr addrspace(1) %37, ptr %8
  %42 = load ptr addrspace(1), ptr %8
  ret ptr addrspace(1) %42
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 7172), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %44), !dbg !45
  unreachable
}
define internal ptr addrspace(1) @_B_movePoint(ptr addrspace(1) %0, i64 %1, i64 %2) !dbg !9 {
  %p = alloca ptr addrspace(1)
  %dx = alloca i64
  %dy = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %22, label %12
12:
  store ptr addrspace(1) %0, ptr %p
  store i64 %1, ptr %dx
  store i64 %2, ptr %dy
  %13 = load ptr addrspace(1), ptr %p
  %14 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %13, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432)), !dbg !63
  %15 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %14), !dbg !64
  store i64 %15, ptr %4
  %16 = load i64, ptr %4
  %17 = load i64, ptr %dx
  %18 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %16, i64 %17)
  %19 = extractvalue {i64, i1} %18, 1
  br i1 %19, label %31, label %24
20:
  %21 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !71
  unreachable
22:
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 9220), !dbg !61
  call void @_bal_panic(ptr addrspace(1) %23), !dbg !62
  unreachable
24:
  %25 = extractvalue {i64, i1} %18, 0
  store i64 %25, ptr %5
  %26 = load ptr addrspace(1), ptr %p
  %27 = load i64, ptr %5
  %28 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %27), !dbg !65
  %29 = call i64 @_bal_mapping_set(ptr addrspace(1) %26, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %28), !dbg !66
  %30 = icmp eq i64 %29, 0
  br i1 %30, label %33, label %41
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 9473), !dbg !61
  store ptr addrspace(1) %32, ptr %8
  br label %20
33:
  %34 = load ptr addrspace(1), ptr %p
  %35 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %34, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433)), !dbg !67
  %36 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %35), !dbg !68
  store i64 %36, ptr %6
  %37 = load i64, ptr %6
  %38 = load i64, ptr %dy
  %39 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %37, i64 %38)
  %40 = extractvalue {i64, i1} %39, 1
  br i1 %40, label %51, label %44
41:
  %42 = or i64 %29, 9472
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 %42), !dbg !61
  store ptr addrspace(1) %43, ptr %8
  br label %20
44:
  %45 = extractvalue {i64, i1} %39, 0
  store i64 %45, ptr %7
  %46 = load ptr addrspace(1), ptr %p
  %47 = load i64, ptr %7
  %48 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %47), !dbg !69
  %49 = call i64 @_bal_mapping_set(ptr addrspace(1) %46, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433), ptr addrspace(1) %48), !dbg !70
  %50 = icmp eq i64 %49, 0
  br i1 %50, label %53, label %55
51:
  %52 = call ptr addrspace(1) @_bal_panic_construct(i64 9729), !dbg !61
  store ptr addrspace(1) %52, ptr %8
  br label %20
53:
  %54 = load ptr addrspace(1), ptr %p
  ret ptr addrspace(1) %54
55:
  %56 = or i64 %49, 9728
  %57 = call ptr addrspace(1) @_bal_panic_construct(i64 %56), !dbg !61
  store ptr addrspace(1) %57, ptr %8
  br label %20
}
define internal ptr addrspace(1) @_B_moveColoredPoint(ptr addrspace(1) %0, i64 %1, i64 %2) !dbg !11 {
  %p = alloca ptr addrspace(1)
  %dx = alloca i64
  %dy = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i1
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %32, label %14
14:
  store ptr addrspace(1) %0, ptr %p
  store i64 %1, ptr %dx
  store i64 %2, ptr %dy
  %15 = load ptr addrspace(1), ptr %p
  %16 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %15, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738032947170668387)), !dbg !74
  store ptr addrspace(1) %16, ptr %4
  %17 = load ptr addrspace(1), ptr %4
  %18 = icmp ne ptr addrspace(1) %17, getelementptr(i8, ptr addrspace(1) null, i64 2738187909674395767)
  store i1 %18, ptr %5
  %19 = load i1, ptr %5
  br i1 %19, label %20, label %28
20:
  %21 = load ptr addrspace(1), ptr %p
  %22 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %21, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432)), !dbg !75
  %23 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %22), !dbg !76
  store i64 %23, ptr %6
  %24 = load i64, ptr %6
  %25 = load i64, ptr %dx
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %24, i64 %25)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %41, label %34
28:
  %29 = load ptr addrspace(1), ptr %p
  ret ptr addrspace(1) %29
30:
  %31 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !83
  unreachable
32:
  %33 = call ptr addrspace(1) @_bal_panic_construct(i64 10756), !dbg !72
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !73
  unreachable
34:
  %35 = extractvalue {i64, i1} %26, 0
  store i64 %35, ptr %7
  %36 = load ptr addrspace(1), ptr %p
  %37 = load i64, ptr %7
  %38 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %37), !dbg !77
  %39 = call i64 @_bal_mapping_set(ptr addrspace(1) %36, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %38), !dbg !78
  %40 = icmp eq i64 %39, 0
  br i1 %40, label %43, label %51
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 11265), !dbg !72
  store ptr addrspace(1) %42, ptr %10
  br label %30
43:
  %44 = load ptr addrspace(1), ptr %p
  %45 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %44, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433)), !dbg !79
  %46 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %45), !dbg !80
  store i64 %46, ptr %8
  %47 = load i64, ptr %8
  %48 = load i64, ptr %dy
  %49 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %47, i64 %48)
  %50 = extractvalue {i64, i1} %49, 1
  br i1 %50, label %61, label %54
51:
  %52 = or i64 %39, 11264
  %53 = call ptr addrspace(1) @_bal_panic_construct(i64 %52), !dbg !72
  store ptr addrspace(1) %53, ptr %10
  br label %30
54:
  %55 = extractvalue {i64, i1} %49, 0
  store i64 %55, ptr %9
  %56 = load ptr addrspace(1), ptr %p
  %57 = load i64, ptr %9
  %58 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %57), !dbg !81
  %59 = call i64 @_bal_mapping_set(ptr addrspace(1) %56, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261433), ptr addrspace(1) %58), !dbg !82
  %60 = icmp eq i64 %59, 0
  br i1 %60, label %63, label %64
61:
  %62 = call ptr addrspace(1) @_bal_panic_construct(i64 11521), !dbg !72
  store ptr addrspace(1) %62, ptr %10
  br label %30
63:
  br label %28
64:
  %65 = or i64 %59, 11520
  %66 = call ptr addrspace(1) @_bal_panic_construct(i64 %65), !dbg !72
  store ptr addrspace(1) %66, ptr %10
  br label %30
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection10-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 18, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"moveFn", linkageName:"_B_moveFn", scope: !1, file: !1, line: 28, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"movePoint", linkageName:"_B_movePoint", scope: !1, file: !1, line: 36, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"moveColoredPoint", linkageName:"_B_moveColoredPoint", scope: !1, file: !1, line: 42, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 18, column: 16, scope: !5)
!15 = !DILocation(line: 19, column: 14, scope: !5)
!16 = !DILocation(line: 20, column: 23, scope: !5)
!17 = !DILocation(line: 20, column: 23, scope: !5)
!18 = !DILocation(line: 20, column: 23, scope: !5)
!19 = !DILocation(line: 20, column: 23, scope: !5)
!20 = !DILocation(line: 21, column: 16, scope: !5)
!21 = !DILocation(line: 21, column: 16, scope: !5)
!22 = !DILocation(line: 21, column: 16, scope: !5)
!23 = !DILocation(line: 21, column: 16, scope: !5)
!24 = !DILocation(line: 21, column: 16, scope: !5)
!25 = !DILocation(line: 21, column: 16, scope: !5)
!26 = !DILocation(line: 21, column: 16, scope: !5)
!27 = !DILocation(line: 21, column: 14, scope: !5)
!28 = !DILocation(line: 22, column: 15, scope: !5)
!29 = !DILocation(line: 22, column: 15, scope: !5)
!30 = !DILocation(line: 22, column: 4, scope: !5)
!31 = !DILocation(line: 23, column: 14, scope: !5)
!32 = !DILocation(line: 23, column: 14, scope: !5)
!33 = !DILocation(line: 23, column: 14, scope: !5)
!34 = !DILocation(line: 24, column: 15, scope: !5)
!35 = !DILocation(line: 24, column: 15, scope: !5)
!36 = !DILocation(line: 24, column: 15, scope: !5)
!37 = !DILocation(line: 24, column: 15, scope: !5)
!38 = !DILocation(line: 24, column: 15, scope: !5)
!39 = !DILocation(line: 24, column: 15, scope: !5)
!40 = !DILocation(line: 24, column: 15, scope: !5)
!41 = !DILocation(line: 25, column: 15, scope: !5)
!42 = !DILocation(line: 25, column: 15, scope: !5)
!43 = !DILocation(line: 25, column: 4, scope: !5)
!44 = !DILocation(line: 0, column: 0, scope: !7)
!45 = !DILocation(line: 28, column: 9, scope: !7)
!46 = !DILocation(line: 29, column: 9, scope: !7)
!47 = !DILocation(line: 32, column: 23, scope: !7)
!48 = !DILocation(line: 32, column: 23, scope: !7)
!49 = !DILocation(line: 33, column: 25, scope: !7)
!50 = !DILocation(line: 33, column: 25, scope: !7)
!51 = !DILocation(line: 33, column: 42, scope: !7)
!52 = !DILocation(line: 33, column: 42, scope: !7)
!53 = !DILocation(line: 33, column: 11, scope: !7)
!54 = !DILocation(line: 33, column: 11, scope: !7)
!55 = !DILocation(line: 33, column: 11, scope: !7)
!56 = !DILocation(line: 33, column: 11, scope: !7)
!57 = !DILocation(line: 33, column: 11, scope: !7)
!58 = !DILocation(line: 33, column: 11, scope: !7)
!59 = !DILocation(line: 33, column: 4, scope: !7)
!60 = !DILocation(line: 30, column: 15, scope: !7)
!61 = !DILocation(line: 0, column: 0, scope: !9)
!62 = !DILocation(line: 36, column: 9, scope: !9)
!63 = !DILocation(line: 37, column: 11, scope: !9)
!64 = !DILocation(line: 37, column: 11, scope: !9)
!65 = !DILocation(line: 37, column: 5, scope: !9)
!66 = !DILocation(line: 37, column: 5, scope: !9)
!67 = !DILocation(line: 38, column: 11, scope: !9)
!68 = !DILocation(line: 38, column: 11, scope: !9)
!69 = !DILocation(line: 38, column: 5, scope: !9)
!70 = !DILocation(line: 38, column: 5, scope: !9)
!71 = !DILocation(line: 40, column: 0, scope: !9)
!72 = !DILocation(line: 0, column: 0, scope: !11)
!73 = !DILocation(line: 42, column: 9, scope: !11)
!74 = !DILocation(line: 43, column: 8, scope: !11)
!75 = !DILocation(line: 44, column: 15, scope: !11)
!76 = !DILocation(line: 44, column: 15, scope: !11)
!77 = !DILocation(line: 44, column: 9, scope: !11)
!78 = !DILocation(line: 44, column: 9, scope: !11)
!79 = !DILocation(line: 45, column: 15, scope: !11)
!80 = !DILocation(line: 45, column: 15, scope: !11)
!81 = !DILocation(line: 45, column: 9, scope: !11)
!82 = !DILocation(line: 45, column: 9, scope: !11)
!83 = !DILocation(line: 48, column: 0, scope: !11)
