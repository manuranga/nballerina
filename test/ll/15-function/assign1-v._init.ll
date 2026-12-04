%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [0 x i64]} {i32 0, ptr @.uniformFunction1, i64 5, i64 1, i64 0, [0 x i64] []}
@_Bi04root1 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root2 = constant {i32, ptr, i64, i64, i64, [2 x i64]} {i32 1, ptr @.uniformFunction2, i64 5, i64 1, i64 2, [2 x i64] [i64 9, i64 9]}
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
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  br i1 %3, label %6, label %12
6:
  %7 = bitcast ptr %0 to ptr
  %8 = call i1 %7(ptr %4)
  %9 = zext i1 %8 to i64
  %10 = or i64 %9, 72057594037927936
  %11 = getelementptr i8, ptr addrspace(1) null, i64 %10
  ret ptr addrspace(1) %11
12:
  %13 = bitcast ptr %0 to ptr
  %14 = call i1 %13()
  %15 = zext i1 %14 to i64
  %16 = or i64 %15, 72057594037927936
  %17 = getelementptr i8, ptr addrspace(1) null, i64 %16
  ret ptr addrspace(1) %17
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
  br i1 %3, label %16, label %22
16:
  %17 = bitcast ptr %0 to ptr
  %18 = call i1 %17(ptr %4, i64 %14, i64 %15)
  %19 = zext i1 %18 to i64
  %20 = or i64 %19, 72057594037927936
  %21 = getelementptr i8, ptr addrspace(1) null, i64 %20
  ret ptr addrspace(1) %21
22:
  %23 = bitcast ptr %0 to ptr
  %24 = call i1 %23(i64 %14, i64 %15)
  %25 = zext i1 %24 to i64
  %26 = or i64 %25, 72057594037927936
  %27 = getelementptr i8, ptr addrspace(1) null, i64 %26
  ret ptr addrspace(1) %27
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
