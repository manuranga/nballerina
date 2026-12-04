%BasicSubtype = type {ptr}
%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 0, ptr @.uniformFunction1, i64 9, i64 1, i64 1, [1 x i64] [i64 9]}
@_Bi04root1 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root2 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 1, ptr @.uniformFunction2, i64 9, i64 1, i64 2, [2 x i64] [i64 9, i64 9]}
@_Bi04root3 = constant {i32, ptr, i64, i64, i64, [3 x i64]} {i32 2, ptr @.uniformFunction3, i64 9, i64 1, i64 3, [3 x i64] [i64 9, i64 9, i64 9]}
@.subtype0 = internal constant {ptr, i32, i32, [1 x i32]} {ptr @_bal_function_subtype_contains, i32 4, i32 1, [1 x i32] [i32 4]}, align 8
@_Bt04root0 = constant {i32, i32, [1 x ptr]} {i32 0, i32 512, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@.subtype1 = internal constant {ptr, i32, [0 x i32]} {ptr @_bal_precomputed_subtype_contains, i32 0, [0 x i32] []}, align 8
@_Bt04root4 = constant {i32, i32, [1 x ptr]} {i32 0, i32 512, [1 x ptr] [ptr bitcast(ptr @.subtype1 to ptr)]}
declare i64 @_bal_tagged_to_int(ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_list_generic_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_inexact_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_generic_inexact_set_int(ptr addrspace(1), i64, i64)
declare double @_bal_list_generic_get_float(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_float(ptr addrspace(1), i64, double)
declare i64 @_bal_list_generic_inexact_set_float(ptr addrspace(1), i64, double)
declare i1 @_bal_function_subtype_contains(ptr, ptr addrspace(1))
declare i1 @_bal_precomputed_subtype_contains(ptr, ptr addrspace(1))
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca i64
  %7 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %8 = load ptr addrspace(1), ptr %7
  %9 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %8)
  store i64 %9, ptr %6
  %10 = load i64, ptr %6
  br i1 %3, label %11, label %15
11:
  %12 = bitcast ptr %0 to ptr
  %13 = call i64 %12(ptr %4, i64 %10)
  %14 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %13)
  ret ptr addrspace(1) %14
15:
  %16 = bitcast ptr %0 to ptr
  %17 = call i64 %16(i64 %10)
  %18 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %17)
  ret ptr addrspace(1) %18
}
define ptr addrspace(1) @.uniformFunction2(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca i64
  %7 = alloca i64
  %8 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %9 = load ptr addrspace(1), ptr %8
  %10 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %9)
  store i64 %10, ptr %6
  %11 = getelementptr ptr addrspace(1), ptr %1, i32 1
  %12 = load ptr addrspace(1), ptr %11
  %13 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %12)
  store i64 %13, ptr %7
  %14 = load i64, ptr %6
  %15 = load i64, ptr %7
  br i1 %3, label %16, label %20
16:
  %17 = bitcast ptr %0 to ptr
  %18 = call i64 %17(ptr %4, i64 %14, i64 %15)
  %19 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %18)
  ret ptr addrspace(1) %19
20:
  %21 = bitcast ptr %0 to ptr
  %22 = call i64 %21(i64 %14, i64 %15)
  %23 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %22)
  ret ptr addrspace(1) %23
}
define ptr addrspace(1) @.uniformFunction3(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %10 = load ptr addrspace(1), ptr %9
  %11 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %10)
  store i64 %11, ptr %6
  %12 = getelementptr ptr addrspace(1), ptr %1, i32 1
  %13 = load ptr addrspace(1), ptr %12
  %14 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %13)
  store i64 %14, ptr %7
  %15 = getelementptr ptr addrspace(1), ptr %1, i32 2
  %16 = load ptr addrspace(1), ptr %15
  %17 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %16)
  store i64 %17, ptr %8
  %18 = load i64, ptr %6
  %19 = load i64, ptr %7
  %20 = load i64, ptr %8
  br i1 %3, label %21, label %25
21:
  %22 = bitcast ptr %0 to ptr
  %23 = call i64 %22(ptr %4, i64 %18, i64 %19, i64 %20)
  %24 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %23)
  ret ptr addrspace(1) %24
25:
  %26 = bitcast ptr %0 to ptr
  %27 = call i64 %26(i64 %18, i64 %19, i64 %20)
  %28 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %27)
  ret ptr addrspace(1) %28
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
