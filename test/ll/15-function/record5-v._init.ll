%BasicSubtype = type {ptr}
%Type0 = type {ptr, i32, i32, [2 x i32]}
%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, i32, i64, ptr, [3 x i64]} {i32 0, i32 3, i64 1, ptr null, [3 x i64] [i64 89, i64 ptrtoint(ptr @.member0 to i64), i64 89]}
@.subtype0 = internal constant %Type0 {ptr @_bal_function_subtype_contains, i32 44, i32 2, [2 x i32] [i32 44, i32 44]}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 512, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@_Bi04root1 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 0, ptr @.uniformFunction1, i64 9, i64 1, i64 2, [2 x i64] [i64 89, i64 89]}
@_Bi04root2 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root3 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 1, ptr @.uniformFunction2, i64 17, i64 1, i64 2, [2 x i64] [i64 89, i64 89]}
@_Bi04root4 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 2, ptr @.uniformFunction3, i64 73, i64 1, i64 2, [2 x i64] [i64 89, i64 89]}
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
declare ptr addrspace(1) @_bal_float_to_tagged(double)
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
  %16 = call double %15(ptr %4, ptr addrspace(1) %12, ptr addrspace(1) %13)
  %17 = call ptr addrspace(1) @_bal_float_to_tagged(double %16)
  ret ptr addrspace(1) %17
18:
  %19 = bitcast ptr %0 to ptr
  %20 = call double %19(ptr addrspace(1) %12, ptr addrspace(1) %13)
  %21 = call ptr addrspace(1) @_bal_float_to_tagged(double %20)
  ret ptr addrspace(1) %21
}
define ptr addrspace(1) @.uniformFunction3(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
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
  br i1 %3, label %14, label %17
14:
  %15 = bitcast ptr %0 to ptr
  %16 = call ptr addrspace(1) %15(ptr %4, ptr addrspace(1) %12, ptr addrspace(1) %13)
  ret ptr addrspace(1) %16
17:
  %18 = bitcast ptr %0 to ptr
  %19 = call ptr addrspace(1) %18(ptr addrspace(1) %12, ptr addrspace(1) %13)
  ret ptr addrspace(1) %19
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
