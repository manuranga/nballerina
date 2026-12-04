%BasicSubtype = type {ptr}
%Type0 = type {ptr, i32}
%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [1 x i64]} {i32 0, i32 1, i64 2, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 1, ptr null, [1 x i64] [i64 9]}
@_Bi04root1 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 0, ptr @.uniformFunction1, i64 ptrtoint(ptr @.member0 to i64), i64 1, i64 2, [2 x i64] [i64 ptrtoint(ptr @.member0 to i64), i64 9]}
@.subtype0 = internal constant %Type0 {ptr @_bal_array_subtype_contains, i32 4}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 4096, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@_Bi04root2 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 1, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root3 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 2, i32 0, i64 0, ptr @_bal_list_int_array_get_tagged, ptr @_bal_list_int_array_set_tagged, ptr @_bal_list_int_array_set_tagged, ptr @_bal_list_int_array_get_int, ptr @_bal_list_int_array_set_int, ptr @_bal_list_int_array_set_int, ptr null, ptr @_bal_list_int_array_set_float, ptr @_bal_list_int_array_set_float, i64 9, ptr bitcast(ptr @_bal_int_zero_filler_desc to ptr), [0 x i64] []}
@_bal_int_zero_filler_desc = external global %FillerDesc
declare ptr addrspace(1) @_bal_list_generic_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_inexact_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_generic_inexact_set_int(ptr addrspace(1), i64, i64)
declare double @_bal_list_generic_get_float(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_float(ptr addrspace(1), i64, double)
declare i64 @_bal_list_generic_inexact_set_float(ptr addrspace(1), i64, double)
declare i64 @_bal_tagged_to_int(ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_int_array_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_int_array_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_int_array_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_int_array_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_int_array_set_float(ptr addrspace(1), i64, double)
declare i1 @_bal_array_subtype_contains(ptr, ptr addrspace(1))
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %9 = load ptr addrspace(1), ptr %8
  store ptr addrspace(1) %9, ptr %6
  %10 = getelementptr ptr addrspace(1), ptr %1, i32 1
  %11 = load ptr addrspace(1), ptr %10
  %12 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %11)
  store i64 %12, ptr %7
  %13 = load ptr addrspace(1), ptr %6
  %14 = load i64, ptr %7
  br i1 %3, label %15, label %18
15:
  %16 = bitcast ptr %0 to ptr
  %17 = call ptr addrspace(1) %16(ptr %4, ptr addrspace(1) %13, i64 %14)
  ret ptr addrspace(1) %17
18:
  %19 = bitcast ptr %0 to ptr
  %20 = call ptr addrspace(1) %19(ptr addrspace(1) %13, i64 %14)
  ret ptr addrspace(1) %20
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
