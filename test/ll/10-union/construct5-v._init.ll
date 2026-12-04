@_Bi04root0 = constant {i32, i32, i64, ptr, [1 x i64]} {i32 0, i32 1, i64 1, ptr null, [1 x i64] [i64 9]}
declare void @_B04rootmain()
define ptr addrspace(1) @_bal_main() {
  call void @_B04rootmain()
  ret ptr addrspace(1) null
}
