%BasicSubtype = type {ptr}
%Type0 = type {ptr, i32, [1 x i32]}
%Type1 = type {ptr, i32, [2 x i32]}
%Type2 = type {ptr, i32, [0 x i32]}
%Type3 = type {ptr, i32, [2 x i32]}
%FillerDesc = type {ptr}
@_Bi04root0 = constant {i32, ptr, i64, i64, i64, [3 x i64]} {i32 0, ptr @.uniformFunction1, i64 ptrtoint(ptr @.member0 to i64), i64 1, i64 3, [3 x i64] [i64 ptrtoint(ptr @.member1 to i64), i64 9, i64 9]}
@.subtype0 = internal constant %Type0 {ptr @_bal_precomputed_subtype_contains, i32 1, [1 x i32] [i32 0]}, align 8
@.member0 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 8192, [1 x ptr] [ptr bitcast(ptr @.subtype0 to ptr)]}
@.subtype1 = internal constant %Type1 {ptr @_bal_precomputed_subtype_contains, i32 2, [2 x i32] [i32 0, i32 1]}, align 8
@.member1 = internal constant {i32, i32, [1 x ptr]} {i32 0, i32 8192, [1 x ptr] [ptr bitcast(ptr @.subtype1 to ptr)]}
@_Bi04root1 = constant {i32, i32, i64, ptr, [3 x i64]} {i32 0, i32 3, i64 ptrtoint(ptr @.member2 to i64), ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [3 x i64] [i64 65, i64 9, i64 9]}
@.subtype2 = internal constant %Type2 {ptr @_bal_precomputed_subtype_contains, i32 0, [0 x i32] []}, align 8
@.subtype3 = internal constant %Type3 {ptr @_bal_precomputed_subtype_contains, i32 2, [2 x i32] [i32 0, i32 1]}, align 8
@.member2 = internal constant {i32, i32, [2 x ptr]} {i32 32831, i32 12288, [2 x ptr] [ptr bitcast(ptr @.subtype2 to ptr), ptr bitcast(ptr @.subtype3 to ptr)]}
@_bal_nil_filler_desc = external global %FillerDesc
@_Bi04root2 = constant {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]} {i32 0, i32 0, i64 0, ptr @_bal_list_generic_get_tagged, ptr @_bal_list_generic_set_tagged, ptr @_bal_list_generic_inexact_set_tagged, ptr @_bal_list_generic_get_int, ptr @_bal_list_generic_set_int, ptr @_bal_list_generic_inexact_set_int, ptr @_bal_list_generic_get_float, ptr @_bal_list_generic_set_float, ptr @_bal_list_generic_inexact_set_float, i64 262143, ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [0 x i64] []}
@_Bi04root3 = constant {i32, i32, i64, ptr, [2 x i64]} {i32 1, i32 2, i64 ptrtoint(ptr @.member2 to i64), ptr bitcast(ptr @_bal_nil_filler_desc to ptr), [2 x i64] [i64 9, i64 9]}
@_Be04root4 = constant i32 -1
@_Bt04root1 = alias {i32, i32, [1 x ptr]}, ptr @.member0
declare i64 @_bal_tagged_to_int(ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_generic_get_tagged(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_inexact_set_tagged(ptr addrspace(1), i64, ptr addrspace(1))
declare i64 @_bal_list_generic_get_int(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_int(ptr addrspace(1), i64, i64)
declare i64 @_bal_list_generic_inexact_set_int(ptr addrspace(1), i64, i64)
declare double @_bal_list_generic_get_float(ptr addrspace(1), i64)
declare i64 @_bal_list_generic_set_float(ptr addrspace(1), i64, double)
declare i64 @_bal_list_generic_inexact_set_float(ptr addrspace(1), i64, double)
declare i1 @_bal_precomputed_subtype_contains(ptr, ptr addrspace(1))
declare void @_B04rootmain()
define ptr addrspace(1) @.uniformFunction1(ptr %0, ptr %1, i64 %2, i1 %3, ptr %4) {
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca i64
  %9 = getelementptr ptr addrspace(1), ptr %1, i32 0
  %10 = load ptr addrspace(1), ptr %9
  store ptr addrspace(1) %10, ptr %6
  %11 = getelementptr ptr addrspace(1), ptr %1, i32 1
  %12 = load ptr addrspace(1), ptr %11
  %13 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %12)
  store i64 %13, ptr %7
  %14 = getelementptr ptr addrspace(1), ptr %1, i32 2
  %15 = load ptr addrspace(1), ptr %14
  %16 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %15)
  store i64 %16, ptr %8
  %17 = load ptr addrspace(1), ptr %6
  %18 = load i64, ptr %7
  %19 = load i64, ptr %8
  br i1 %3, label %20, label %23
20:
  %21 = bitcast ptr %0 to ptr
  %22 = call ptr addrspace(1) %21(ptr %4, ptr addrspace(1) %17, i64 %18, i64 %19)
  ret ptr addrspace(1) %22
23:
  %24 = bitcast ptr %0 to ptr
  %25 = call ptr addrspace(1) %24(ptr addrspace(1) %17, i64 %18, i64 %19)
  ret ptr addrspace(1) %25
}
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
