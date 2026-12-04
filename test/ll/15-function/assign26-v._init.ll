%BasicSubtype = type {ptr}
%FillerDesc = type {ptr}
%Type0 = type {ptr, i64, [1 x {i64, i64}]}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 0, ptr @.uniformFunction1, i64 9, i64 1, i64 1, [1 x i64] [i64 9]}
@_Bi04root1 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root2 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 1, ptr @.uniformFunction2, i64 13, i64 1, i64 1, [1 x i64] [i64 9]}
@_Bi04root3 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 2, ptr @.uniformFunction3, i64 ptrtoint(ptr @.member0 to i64), i64 1, i64 1, [1 x i64] [i64 9]}
@.subtype0 = internal constant %Type0 {ptr @_bal_int_subtype_contains, i64 1, [1 x {i64, i64}] [{i64, i64} {i64 0, i64 255}]}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 4, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@_Bi04root4 = constant {i32, ptr, i64, i64, i64, [1 x i64]} {i32 3, ptr @.uniformFunction4, i64 ptrtoint(ptr @.member1 to i64), i64 1, i64 1, [1 x i64] [i64 9]}
@.member1 = internal constant {i32, i32, [1 x ptr]} {i32 2, i32 4, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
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
declare i1 @_bal_int_subtype_contains(ptr, ptr addrspace(1))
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
  %7 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %8 = load ptr addrspace(1), ptr %7
  %9 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %8)
  store i64 %9, ptr %6
  %10 = load i64, ptr %6
  br i1 %3, label %11, label %14
11:
  %12 = bitcast ptr %0 to ptr
  %13 = call ptr addrspace(1) %12(ptr %4, i64 %10)
  ret ptr addrspace(1) %13
14:
  %15 = bitcast ptr %0 to ptr
  %16 = call ptr addrspace(1) %15(i64 %10)
  ret ptr addrspace(1) %16
}
define ptr addrspace(1) @.uniformFunction3(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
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
define ptr addrspace(1) @.uniformFunction4(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca i64
  %7 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %8 = load ptr addrspace(1), ptr %7
  %9 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %8)
  store i64 %9, ptr %6
  %10 = load i64, ptr %6
  br i1 %3, label %11, label %14
11:
  %12 = bitcast ptr %0 to ptr
  %13 = call ptr addrspace(1) %12(ptr %4, i64 %10)
  ret ptr addrspace(1) %13
14:
  %15 = bitcast ptr %0 to ptr
  %16 = call ptr addrspace(1) %15(i64 %10)
  ret ptr addrspace(1) %16
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
