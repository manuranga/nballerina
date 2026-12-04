%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 0, ptr @.uniformFunction1, i64 3, i64 9, i64 1, [1 x i64] [i64 9]}
@_Bi04root4 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_int_array_get_tagged, ptr @_bal_list_int_array_set_tagged, ptr @_bal_list_int_array_set_tagged, ptr @_bal_list_int_array_get_int, ptr @_bal_list_int_array_set_int, ptr @_bal_list_int_array_set_int, ptr null, ptr @_bal_list_int_array_set_float, ptr @_bal_list_int_array_set_float, i64 9, ptr bitcast(ptr @_bal_int_zero_filler_desc to ptr), [0 x i64] []}
@_bal_int_zero_filler_desc = external global %FillerDesc
@_Bi04root2 = constant {i32, ptr, i64, i64, i64, [0 x i64]} {i32 1, ptr @.uniformFunction2, i64 3, i64 9, i64 0, [0 x i64] []}
@_Bi04root3 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 1, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root1 = alias {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr @_Bi04root4
declare i64 @_bal_tagged_to_int(ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_int_array_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_int_array_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_int_array_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_int_array_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_int_array_set_float(ptr addrspace(1), i64, double)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_bal_function_add_to_rest_args(ptr addrspace(1), ptr, i64, i64)
declare ptr addrspace(1) @_bal_list_generic_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_inexact_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_generic_inexact_set_int(ptr addrspace(1), i64, i64)
declare double @_bal_list_generic_get_float(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_float(ptr addrspace(1), i64, double)
declare i64 @_bal_list_generic_inexact_set_float(ptr addrspace(1), i64, double)
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %9 = load ptr addrspace(1), ptr %8
  %10 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %9)
  store i64 %10, ptr %6
  %11 = sub nsw i64 %2, 1
  %12 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 %11)
  %13 = bitcast ptr addrspace(1) %12 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %7
  %15 = load ptr addrspace(1), ptr %7
  call void @_bal_function_add_to_rest_args(ptr addrspace(1) %15, ptr %1, i64 1, i64 %11)
  %16 = load i64, ptr %6
  %17 = load ptr addrspace(1), ptr %7
  br i1 %3, label %18, label %20
18:
  %19 = bitcast ptr %0 to ptr
  call void %19(ptr %4, i64 %16, ptr addrspace(1) %17)
  ret ptr addrspace(1) null
20:
  %21 = bitcast ptr %0 to ptr
  call void %21(i64 %16, ptr addrspace(1) %17)
  ret ptr addrspace(1) null
}
define ptr addrspace(1) @.uniformFunction2(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = sub nsw i64 %2, 0
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 %7)
  %9 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %10 = getelementptr i8, ptr addrspace(1) %9, i64 864691128455135236
  store ptr addrspace(1) %10, ptr %6
  %11 = load ptr addrspace(1), ptr %6
  call void @_bal_function_add_to_rest_args(ptr addrspace(1) %11, ptr %1, i64 0, i64 %7)
  %12 = load ptr addrspace(1), ptr %6
  br i1 %3, label %13, label %15
13:
  %14 = bitcast ptr %0 to ptr
  call void %14(ptr %4, ptr addrspace(1) %12)
  ret ptr addrspace(1) null
15:
  %16 = bitcast ptr %0 to ptr
  call void %16(ptr addrspace(1) %12)
  ret ptr addrspace(1) null
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
