%BasicSubtype = type {ptr}
%Type0 = type {ptr, i32, i32, [0 x i32]}
%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 ptrtoint(ptr @.member0 to i64), ptr null, [0 x i64] []}
@.subtype0 = internal constant %Type0 {ptr @_bal_function_subtype_contains, i32 4, i32 0, [0 x i32] []}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 512, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@_Bi04root1 = constant {i32, ptr, i64, i64, i64, [0 x i64]} {i32 0, ptr @.uniformFunction1, i64 9, i64 1, i64 0, [0 x i64] []}
@_Bi04root2 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 1, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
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
declare i1 @_bal_function_subtype_contains(ptr, ptr addrspace(1))
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  br i1 %3, label %6, label %10
6:
  %7 = bitcast ptr %0 to ptr
  %8 = call i64 %7(ptr %4)
  %9 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %8)
  ret ptr addrspace(1) %9
10:
  %11 = bitcast ptr %0 to ptr
  %12 = call i64 %11()
  %13 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %12)
  ret ptr addrspace(1) %13
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
