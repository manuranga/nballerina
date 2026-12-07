declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) memory(none) speculatable

define ptr addrspace(1) @_bal_ptr_mask(ptr addrspace(1) %ptr, i64 %mask) alwaysinline memory(none) {
  %result = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %ptr, i64 %mask)
  ret ptr addrspace(1) %result
}
