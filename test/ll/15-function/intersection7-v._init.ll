%BasicSubtype = type {ptr}
%Type0 = type {ptr, i64, [1 x {i64, i64}]}
%FillerDesc = type {ptr}
%Type1 = type {ptr, i64, [1 x {i64, i64}]}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 0, ptr @.uniformFunction1, i64 ptrtoint(ptr @.member0 to i64), i64 1, i64 1, [1 x i64] [i64 73]}
@.subtype0 = internal constant %Type0 {ptr @_bal_int_subtype_contains, i64 1, [1 x {i64, i64}] [{i64, i64} {i64 2, i64 2}]}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 4, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@_Bi04root1 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root2 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 1, ptr @.uniformFunction2, i64 ptrtoint(ptr @.member1 to i64), i64 1, i64 1, [1 x i64] [i64 73]}
@.subtype1 = internal constant %Type1 {ptr @_bal_int_subtype_contains, i64 1, [1 x {i64, i64}] [{i64, i64} {i64 2, i64 3}]}, align 8
@.member1 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 4, [1 x ptr] [ptr bitcast(ptr @.subtype1 to ptr)]}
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
declare i1 @_bal_int_subtype_contains(ptr, ptr addrspace(1))
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %8 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %8, ptr %6
  %9 = load ptr addrspace(1), ptr %6
  br i1 %3, label %10, label %14
10:
  %11 = bitcast ptr %0 to ptr
  %12 = call i64 %11(ptr %4, ptr addrspace(1) %9)
  %13 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %12)
  ret ptr addrspace(1) %13
14:
  %15 = bitcast ptr %0 to ptr
  %16 = call i64 %15(ptr addrspace(1) %9)
  %17 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %16)
  ret ptr addrspace(1) %17
}
define ptr addrspace(1) @.uniformFunction2(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %8 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %8, ptr %6
  %9 = load ptr addrspace(1), ptr %6
  br i1 %3, label %10, label %14
10:
  %11 = bitcast ptr %0 to ptr
  %12 = call i64 %11(ptr %4, ptr addrspace(1) %9)
  %13 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %12)
  ret ptr addrspace(1) %13
14:
  %15 = bitcast ptr %0 to ptr
  %16 = call i64 %15(ptr addrspace(1) %9)
  %17 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %16)
  ret ptr addrspace(1) %17
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
