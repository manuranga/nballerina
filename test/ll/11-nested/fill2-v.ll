@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare i64 @_bal_mapping_set(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) readonly, ptr addrspace(1))
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %v = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %v0 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %iv = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %iv.1 = alloca ptr addrspace(1)
  %iv.2 = alloca ptr addrspace(1)
  %n = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %42, label %13
13:
  %14 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 0), !dbg !9
  %15 = bitcast ptr addrspace(1) %14 to ptr addrspace(1)
  %16 = getelementptr i8, ptr addrspace(1) %15, i64 864691128455135236
  store ptr addrspace(1) %16, ptr %1
  %17 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %17, ptr %v
  %18 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root1, i64 0), !dbg !10
  store ptr addrspace(1) %18, ptr %2
  %19 = load ptr addrspace(1), ptr %v
  %20 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %19, i64 72057594037927928), !dbg !11
  %21 = bitcast ptr addrspace(1) %20 to ptr addrspace(1)
  %22 = load ptr addrspace(1), ptr %2
  %23 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %21, i64 0, i32 0
  %24 = load ptr, ptr addrspace(1) %23, align 8
  %25 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %24, i64 0, i32 4
  %26 = load ptr, ptr %25, align 8
  %27 = call i64 %26(ptr addrspace(1) %19, i64 1, ptr addrspace(1) %22)
  %28 = icmp eq i64 %27, 0
  br i1 %28, label %44, label %51
29:
  %30 = load ptr addrspace(1), ptr %iv
  store ptr addrspace(1) %30, ptr %iv.1
  %31 = load ptr addrspace(1), ptr %iv.1
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 72057594037927928)
  %33 = bitcast ptr addrspace(1) %32 to ptr addrspace(1)
  %34 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 1
  %35 = load i64, ptr addrspace(1) %34, align 8
  %36 = icmp ult i64 1, %35
  br i1 %36, label %90, label %93
37:
  %38 = load ptr addrspace(1), ptr %iv
  store ptr addrspace(1) %38, ptr %iv.2
  br label %39
39:
  ret void
40:
  %41 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !20
  unreachable
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !8
  unreachable
44:
  %45 = load ptr addrspace(1), ptr %v
  %46 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %45, i64 72057594037927928)
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 1
  %49 = load i64, ptr addrspace(1) %48, align 8
  %50 = icmp ult i64 0, %49
  br i1 %50, label %54, label %75
51:
  %52 = or i64 %27, 1280
  %53 = call ptr addrspace(1) @_bal_panic_construct(i64 %52), !dbg !7
  store ptr addrspace(1) %53, ptr %9
  br label %40
54:
  %55 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 0
  %56 = load ptr, ptr addrspace(1) %55, align 8
  %57 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %56, i64 0, i32 3
  %58 = load ptr, ptr %57, align 8
  %59 = call ptr addrspace(1) %58(ptr addrspace(1) %45, i64 0)
  %60 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %45, ptr addrspace(1) %59), !dbg !12
  store ptr addrspace(1) %60, ptr %3
  %61 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %61, ptr %v0
  %62 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 2), !dbg !13
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %62, i64 0, i32 3
  %64 = load ptr addrspace(1), ptr addrspace(1) %63, align 8
  %65 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %66 = getelementptr inbounds [0 x i64], ptr addrspace(1) %65, i64 0, i64 0
  store i64 17, ptr addrspace(1) %66
  %67 = getelementptr inbounds [0 x i64], ptr addrspace(1) %65, i64 0, i64 1
  store i64 73, ptr addrspace(1) %67
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %62, i64 0, i32 1
  store i64 2, ptr addrspace(1) %68
  %69 = bitcast ptr addrspace(1) %62 to ptr addrspace(1)
  %70 = getelementptr i8, ptr addrspace(1) %69, i64 864691128455135236
  store ptr addrspace(1) %70, ptr %4
  %71 = load ptr addrspace(1), ptr %v0
  %72 = load ptr addrspace(1), ptr %4
  %73 = call i64 @_bal_mapping_set(ptr addrspace(1) %71, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432), ptr addrspace(1) %72), !dbg !14
  %74 = icmp eq i64 %73, 0
  br i1 %74, label %77, label %87
75:
  %76 = call ptr addrspace(1) @_bal_panic_construct(i64 1541), !dbg !7
  store ptr addrspace(1) %76, ptr %9
  br label %40
77:
  %78 = load ptr addrspace(1), ptr %v0
  %79 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %78, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261432)), !dbg !15
  %80 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %78, ptr addrspace(1) %79), !dbg !16
  store ptr addrspace(1) %80, ptr %5
  %81 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %81, ptr %iv
  %82 = load ptr addrspace(1), ptr %iv
  %83 = addrspacecast ptr addrspace(1) %82 to ptr
  %84 = ptrtoint ptr %83 to i64
  %85 = and i64 %84, 2233785415175766016
  %86 = icmp eq i64 %85, 864691128455135232
  br i1 %86, label %29, label %37
87:
  %88 = or i64 %73, 1792
  %89 = call ptr addrspace(1) @_bal_panic_construct(i64 %88), !dbg !7
  store ptr addrspace(1) %89, ptr %9
  br label %40
90:
  %91 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 4)
  %92 = icmp ne ptr addrspace(1) %91, null
  br i1 %92, label %95, label %101
93:
  %94 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !7
  store ptr addrspace(1) %94, ptr %9
  br label %40
95:
  %96 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 3
  %97 = load ptr addrspace(1), ptr addrspace(1) %96, align 8
  %98 = bitcast ptr addrspace(1) %97 to ptr addrspace(1)
  %99 = getelementptr inbounds [0 x i64], ptr addrspace(1) %98, i64 0, i64 1
  %100 = load i64, ptr addrspace(1) %99, align 8
  store i64 %100, ptr %6
  br label %107
101:
  %102 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 0
  %103 = load ptr, ptr addrspace(1) %102, align 8
  %104 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %103, i64 0, i32 6
  %105 = load ptr, ptr %104, align 8
  %106 = call i64 %105(ptr addrspace(1) %31, i64 1)
  store i64 %106, ptr %6
  br label %107
107:
  %108 = load i64, ptr %6
  store i64 %108, ptr %n
  %109 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !17
  %110 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %109, i64 0, i32 3
  %111 = load ptr addrspace(1), ptr addrspace(1) %110, align 8
  %112 = bitcast ptr addrspace(1) %111 to ptr addrspace(1)
  %113 = load i64, ptr %n
  %114 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %113), !dbg !18
  %115 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %112, i64 0, i64 0
  store ptr addrspace(1) %114, ptr addrspace(1) %115
  %116 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %109, i64 0, i32 1
  store i64 1, ptr addrspace(1) %116
  %117 = bitcast ptr addrspace(1) %109 to ptr addrspace(1)
  %118 = getelementptr i8, ptr addrspace(1) %117, i64 864691128455135236
  store ptr addrspace(1) %118, ptr %7
  %119 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %119), !dbg !19
  store ptr addrspace(1) null, ptr %8
  br label %39
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/11-nested/fill2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 4, column: 21, scope: !5)
!10 = !DILocation(line: 5, column: 11, scope: !5)
!11 = !DILocation(line: 5, column: 5, scope: !5)
!12 = !DILocation(line: 6, column: 21, scope: !5)
!13 = !DILocation(line: 7, column: 14, scope: !5)
!14 = !DILocation(line: 7, column: 6, scope: !5)
!15 = !DILocation(line: 8, column: 18, scope: !5)
!16 = !DILocation(line: 8, column: 18, scope: !5)
!17 = !DILocation(line: 11, column: 19, scope: !5)
!18 = !DILocation(line: 11, column: 19, scope: !5)
!19 = !DILocation(line: 11, column: 8, scope: !5)
!20 = !DILocation(line: 13, column: 0, scope: !5)
