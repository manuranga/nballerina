%BasicSubtype = type {ptr}
%Type0 = type {ptr, i32, i32, [2 x i32]}
%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 ptrtoint(ptr @.member0 to i64), ptr null, [0 x i64] []}
@.subtype0 = internal constant %Type0 {ptr @_bal_function_subtype_contains, i32 4, i32 2, [2 x i32] [i32 4, i32 4]}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 512, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@_Bi04root1 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 0, ptr @.uniformFunction1, i64 9, i64 1, i64 2, [2 x i64] [i64 73, i64 73]}
@_Bi04root2 = constant {i32, ptr, i64, i64, i64, [0 x i64]} {i32 1, ptr @.uniformFunction2, i64 9, i64 9, i64 0, [0 x i64] []}
@_Bi04root6 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 1, i32 0, i64 0, ptr @_bal_list_int_array_get_tagged, ptr @_bal_list_int_array_set_tagged, ptr @_bal_list_int_array_set_tagged, ptr @_bal_list_int_array_get_int, ptr @_bal_list_int_array_set_int, ptr @_bal_list_int_array_set_int, ptr null, ptr @_bal_list_int_array_set_float, ptr @_bal_list_int_array_set_float, i64 9, ptr bitcast(ptr @_bal_int_zero_filler_desc to ptr), [0 x i64] []}
@_bal_int_zero_filler_desc = external global %FillerDesc
@_Bi04root3 = constant {i32, ptr, i64, i64, i64, [0 x i64]} {i32 2, ptr @.uniformFunction3, i64 9, i64 73, i64 0, [0 x i64] []}
@_Bi04root7 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 2, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 73, ptr null, [0 x i64] []}
@_Bi04root4 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 3, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root5 = alias {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr @_Bi04root6
declare ptr addrspace(1) @_bal_list_generic_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_inexact_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_generic_inexact_set_int(ptr addrspace(1), i64, i64)
declare double @_bal_list_generic_get_float(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_float(ptr addrspace(1), i64, double)
declare i64 @_bal_list_generic_inexact_set_float(ptr addrspace(1), i64, double)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_list_int_array_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_int_array_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_int_array_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_int_array_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_int_array_set_float(ptr addrspace(1), i64, double)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_bal_function_add_to_rest_args(ptr addrspace(1), ptr, i64, i64)
declare i1 @_bal_function_subtype_contains(ptr, ptr addrspace(1))
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %9 = load ptr addrspace(1), ptr %8
  store ptr addrspace(1) %9, ptr %6
  %10 = getelementptr ptr addrspace(1), ptr %1, i32 1
  %11 = load ptr addrspace(1), ptr %10
  store ptr addrspace(1) %11, ptr %7
  %12 = load ptr addrspace(1), ptr %6
  %13 = load ptr addrspace(1), ptr %7
  br i1 %3, label %14, label %18
14:
  %15 = bitcast ptr %0 to ptr
  %16 = call i64 %15(ptr %4, ptr addrspace(1) %12, ptr addrspace(1) %13)
  %17 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %16)
  ret ptr addrspace(1) %17
18:
  %19 = bitcast ptr %0 to ptr
  %20 = call i64 %19(ptr addrspace(1) %12, ptr addrspace(1) %13)
  %21 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %20)
  ret ptr addrspace(1) %21
}
define ptr addrspace(1) @.uniformFunction2(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = sub nsw i64 %2, 0
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root6, i64 %7)
  %9 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %10 = getelementptr i8, ptr addrspace(1) %9, i64 864691128455135236
  store ptr addrspace(1) %10, ptr %6
  %11 = load ptr addrspace(1), ptr %6
  call void @_bal_function_add_to_rest_args(ptr addrspace(1) %11, ptr %1, i64 0, i64 %7)
  %12 = load ptr addrspace(1), ptr %6
  br i1 %3, label %13, label %17
13:
  %14 = bitcast ptr %0 to ptr
  %15 = call i64 %14(ptr %4, ptr addrspace(1) %12)
  %16 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %15)
  ret ptr addrspace(1) %16
17:
  %18 = bitcast ptr %0 to ptr
  %19 = call i64 %18(ptr addrspace(1) %12)
  %20 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %19)
  ret ptr addrspace(1) %20
}
define ptr addrspace(1) @.uniformFunction3(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = sub nsw i64 %2, 0
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root7, i64 %7)
  %9 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %10 = getelementptr i8, ptr addrspace(1) %9, i64 864691128455135236
  store ptr addrspace(1) %10, ptr %6
  %11 = load ptr addrspace(1), ptr %6
  call void @_bal_function_add_to_rest_args(ptr addrspace(1) %11, ptr %1, i64 0, i64 %7)
  %12 = load ptr addrspace(1), ptr %6
  br i1 %3, label %13, label %17
13:
  %14 = bitcast ptr %0 to ptr
  %15 = call i64 %14(ptr %4, ptr addrspace(1) %12)
  %16 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %15)
  ret ptr addrspace(1) %16
17:
  %18 = bitcast ptr %0 to ptr
  %19 = call i64 %18(ptr addrspace(1) %12)
  %20 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %19)
  ret ptr addrspace(1) %20
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
