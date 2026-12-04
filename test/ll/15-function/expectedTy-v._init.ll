%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 0, ptr @.uniformFunction1, i64 5, i64 1, i64 1, [1 x i64] [i64 81]}
@_Bi04root1 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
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
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %8 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %8, ptr %6
  %9 = load ptr addrspace(1), ptr %6
  br i1 %3, label %10, label %16
10:
  %11 = bitcast ptr %0 to ptr
  %12 = call i1 %11(ptr %4, ptr addrspace(1) %9)
  %13 = zext i1 %12 to i64
  %14 = or i64 %13, 72057594037927936
  %15 = getelementptr i8, ptr addrspace(1) null, i64 %14
  ret ptr addrspace(1) %15
16:
  %17 = bitcast ptr %0 to ptr
  %18 = call i1 %17(ptr addrspace(1) %9)
  %19 = zext i1 %18 to i64
  %20 = or i64 %19, 72057594037927936
  %21 = getelementptr i8, ptr addrspace(1) null, i64 %20
  ret ptr addrspace(1) %21
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
