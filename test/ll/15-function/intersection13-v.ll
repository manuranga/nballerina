@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %v1 = alloca ptr addrspace(1)
  %r1 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %v2 = alloca ptr addrspace(1)
  %r2 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %v3 = alloca ptr addrspace(1)
  %r3 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %v4 = alloca ptr addrspace(1)
  %r4 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %35, label %16
16:
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !11
  store ptr addrspace(1) %17, ptr %f
  %18 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !12
  store ptr addrspace(1) %18, ptr %v1
  %19 = load ptr addrspace(1), ptr %f
  %20 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %19, i64 72057594037927928)
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = bitcast ptr %21 to ptr
  %23 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 0
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr, ptr %25
  %27 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %24, i32 0, i32 1
  %28 = load ptr addrspace(1), ptr %v1
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %28), !dbg !13
  %30 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !14
  %31 = getelementptr inbounds ptr addrspace(1), ptr %30, i64 0
  store ptr addrspace(1) %29, ptr %31
  %32 = load ptr addrspace(1), ptr %f
  %33 = call i1 @_bal_function_is_closure(ptr addrspace(1) %32), !dbg !15
  %34 = call i1 @llvm.expect.i1(i1 %33, i1 0)
  br i1 %34, label %37, label %42
35:
  %36 = call ptr addrspace(1) @_bal_panic_construct(i64 4100), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %36), !dbg !10
  unreachable
37:
  %38 = bitcast ptr %22 to ptr
  %39 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %38, i32 0, i32 3
  %40 = load ptr, ptr %27
  %41 = call ptr addrspace(1) %40(ptr %26, ptr %30, i64 1, i1 1, ptr %39), !dbg !16
  store ptr addrspace(1) %41, ptr %1
  br label %46
42:
  %43 = addrspacecast ptr addrspace(1) null to ptr
  %44 = load ptr, ptr %27
  %45 = call ptr addrspace(1) %44(ptr %26, ptr %30, i64 1, i1 0, ptr %43), !dbg !17
  store ptr addrspace(1) %45, ptr %1
  br label %46
46:
  %47 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %47, ptr %r1
  %48 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !18
  %49 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %48, i64 0, i32 3
  %50 = load ptr addrspace(1), ptr addrspace(1) %49, align 8
  %51 = bitcast ptr addrspace(1) %50 to ptr addrspace(1)
  %52 = load ptr addrspace(1), ptr %r1
  %53 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %52), !dbg !19
  %54 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %51, i64 0, i64 0
  store ptr addrspace(1) %53, ptr addrspace(1) %54
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %48, i64 0, i32 1
  store i64 1, ptr addrspace(1) %55
  %56 = bitcast ptr addrspace(1) %48 to ptr addrspace(1)
  %57 = getelementptr i8, ptr addrspace(1) %56, i64 864691128455135236
  store ptr addrspace(1) %57, ptr %2
  %58 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %58), !dbg !20
  store ptr addrspace(1) null, ptr %3
  %59 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !21
  store ptr addrspace(1) %59, ptr %v2
  %60 = load ptr addrspace(1), ptr %f
  %61 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %60, i64 72057594037927928)
  %62 = addrspacecast ptr addrspace(1) %61 to ptr
  %63 = bitcast ptr %62 to ptr
  %64 = getelementptr inbounds {ptr, ptr}, ptr %63, i32 0, i32 0
  %65 = load ptr, ptr %64
  %66 = getelementptr inbounds {ptr, ptr}, ptr %63, i32 0, i32 1
  %67 = load ptr, ptr %66
  %68 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %65, i32 0, i32 1
  %69 = load ptr addrspace(1), ptr %v2
  %70 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %69), !dbg !22
  %71 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !23
  %72 = getelementptr inbounds ptr addrspace(1), ptr %71, i64 0
  store ptr addrspace(1) %70, ptr %72
  %73 = load ptr addrspace(1), ptr %f
  %74 = call i1 @_bal_function_is_closure(ptr addrspace(1) %73), !dbg !24
  %75 = call i1 @llvm.expect.i1(i1 %74, i1 0)
  br i1 %75, label %76, label %81
76:
  %77 = bitcast ptr %63 to ptr
  %78 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %77, i32 0, i32 3
  %79 = load ptr, ptr %68
  %80 = call ptr addrspace(1) %79(ptr %67, ptr %71, i64 1, i1 1, ptr %78), !dbg !25
  store ptr addrspace(1) %80, ptr %4
  br label %85
81:
  %82 = addrspacecast ptr addrspace(1) null to ptr
  %83 = load ptr, ptr %68
  %84 = call ptr addrspace(1) %83(ptr %67, ptr %71, i64 1, i1 0, ptr %82), !dbg !26
  store ptr addrspace(1) %84, ptr %4
  br label %85
85:
  %86 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %86, ptr %r2
  %87 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !27
  %88 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %87, i64 0, i32 3
  %89 = load ptr addrspace(1), ptr addrspace(1) %88, align 8
  %90 = bitcast ptr addrspace(1) %89 to ptr addrspace(1)
  %91 = load ptr addrspace(1), ptr %r2
  %92 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %91), !dbg !28
  %93 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %90, i64 0, i64 0
  store ptr addrspace(1) %92, ptr addrspace(1) %93
  %94 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %87, i64 0, i32 1
  store i64 1, ptr addrspace(1) %94
  %95 = bitcast ptr addrspace(1) %87 to ptr addrspace(1)
  %96 = getelementptr i8, ptr addrspace(1) %95, i64 864691128455135236
  store ptr addrspace(1) %96, ptr %5
  %97 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %97), !dbg !29
  store ptr addrspace(1) null, ptr %6
  %98 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !30
  store ptr addrspace(1) %98, ptr %v3
  %99 = load ptr addrspace(1), ptr %f
  %100 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %99, i64 72057594037927928)
  %101 = addrspacecast ptr addrspace(1) %100 to ptr
  %102 = bitcast ptr %101 to ptr
  %103 = getelementptr inbounds {ptr, ptr}, ptr %102, i32 0, i32 0
  %104 = load ptr, ptr %103
  %105 = getelementptr inbounds {ptr, ptr}, ptr %102, i32 0, i32 1
  %106 = load ptr, ptr %105
  %107 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %104, i32 0, i32 1
  %108 = load ptr addrspace(1), ptr %v3
  %109 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %108), !dbg !31
  %110 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !32
  %111 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 0
  store ptr addrspace(1) %109, ptr %111
  %112 = load ptr addrspace(1), ptr %f
  %113 = call i1 @_bal_function_is_closure(ptr addrspace(1) %112), !dbg !33
  %114 = call i1 @llvm.expect.i1(i1 %113, i1 0)
  br i1 %114, label %115, label %120
115:
  %116 = bitcast ptr %102 to ptr
  %117 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %116, i32 0, i32 3
  %118 = load ptr, ptr %107
  %119 = call ptr addrspace(1) %118(ptr %106, ptr %110, i64 1, i1 1, ptr %117), !dbg !34
  store ptr addrspace(1) %119, ptr %7
  br label %124
120:
  %121 = addrspacecast ptr addrspace(1) null to ptr
  %122 = load ptr, ptr %107
  %123 = call ptr addrspace(1) %122(ptr %106, ptr %110, i64 1, i1 0, ptr %121), !dbg !35
  store ptr addrspace(1) %123, ptr %7
  br label %124
124:
  %125 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %125, ptr %r3
  %126 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %127 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %126, i64 0, i32 3
  %128 = load ptr addrspace(1), ptr addrspace(1) %127, align 8
  %129 = bitcast ptr addrspace(1) %128 to ptr addrspace(1)
  %130 = load ptr addrspace(1), ptr %r3
  %131 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %130), !dbg !37
  %132 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %129, i64 0, i64 0
  store ptr addrspace(1) %131, ptr addrspace(1) %132
  %133 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %126, i64 0, i32 1
  store i64 1, ptr addrspace(1) %133
  %134 = bitcast ptr addrspace(1) %126 to ptr addrspace(1)
  %135 = getelementptr i8, ptr addrspace(1) %134, i64 864691128455135236
  store ptr addrspace(1) %135, ptr %8
  %136 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %136), !dbg !38
  store ptr addrspace(1) null, ptr %9
  %137 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !39
  store ptr addrspace(1) %137, ptr %v4
  %138 = load ptr addrspace(1), ptr %f
  %139 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %138, i64 72057594037927928)
  %140 = addrspacecast ptr addrspace(1) %139 to ptr
  %141 = bitcast ptr %140 to ptr
  %142 = getelementptr inbounds {ptr, ptr}, ptr %141, i32 0, i32 0
  %143 = load ptr, ptr %142
  %144 = getelementptr inbounds {ptr, ptr}, ptr %141, i32 0, i32 1
  %145 = load ptr, ptr %144
  %146 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %143, i32 0, i32 1
  %147 = load ptr addrspace(1), ptr %v4
  %148 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %147), !dbg !40
  %149 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !41
  %150 = getelementptr inbounds ptr addrspace(1), ptr %149, i64 0
  store ptr addrspace(1) %148, ptr %150
  %151 = load ptr addrspace(1), ptr %f
  %152 = call i1 @_bal_function_is_closure(ptr addrspace(1) %151), !dbg !42
  %153 = call i1 @llvm.expect.i1(i1 %152, i1 0)
  br i1 %153, label %154, label %159
154:
  %155 = bitcast ptr %141 to ptr
  %156 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %155, i32 0, i32 3
  %157 = load ptr, ptr %146
  %158 = call ptr addrspace(1) %157(ptr %145, ptr %149, i64 1, i1 1, ptr %156), !dbg !43
  store ptr addrspace(1) %158, ptr %10
  br label %163
159:
  %160 = addrspacecast ptr addrspace(1) null to ptr
  %161 = load ptr, ptr %146
  %162 = call ptr addrspace(1) %161(ptr %145, ptr %149, i64 1, i1 0, ptr %160), !dbg !44
  store ptr addrspace(1) %162, ptr %10
  br label %163
163:
  %164 = load ptr addrspace(1), ptr %10
  store ptr addrspace(1) %164, ptr %r4
  %165 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !45
  %166 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %165, i64 0, i32 3
  %167 = load ptr addrspace(1), ptr addrspace(1) %166, align 8
  %168 = bitcast ptr addrspace(1) %167 to ptr addrspace(1)
  %169 = load ptr addrspace(1), ptr %r4
  %170 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %169), !dbg !46
  %171 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %168, i64 0, i64 0
  store ptr addrspace(1) %170, ptr addrspace(1) %171
  %172 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %165, i64 0, i32 1
  store i64 1, ptr addrspace(1) %172
  %173 = bitcast ptr addrspace(1) %165 to ptr addrspace(1)
  %174 = getelementptr i8, ptr addrspace(1) %173, i64 864691128455135236
  store ptr addrspace(1) %174, ptr %11
  %175 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %175), !dbg !47
  store ptr addrspace(1) null, ptr %12
  ret void
}
define internal ptr addrspace(1) @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %s = alloca ptr addrspace(1)
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %9, label %5
5:
  store ptr addrspace(1) %0, ptr %s
  %6 = and i64 72057594037927935, 3
  %7 = or i64 2449958197289549824, %6
  %8 = getelementptr i8, ptr addrspace(1) null, i64 %7
  ret ptr addrspace(1) %8
9:
  %10 = call ptr addrspace(1) @_bal_panic_construct(i64 8196), !dbg !48
  call void @_bal_panic(ptr addrspace(1) %10), !dbg !49
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/intersection13-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 16, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 32, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 16, column: 16, scope: !5)
!11 = !DILocation(line: 17, column: 8, scope: !5)
!12 = !DILocation(line: 18, column: 10, scope: !5)
!13 = !DILocation(line: 19, column: 12, scope: !5)
!14 = !DILocation(line: 19, column: 12, scope: !5)
!15 = !DILocation(line: 19, column: 12, scope: !5)
!16 = !DILocation(line: 19, column: 12, scope: !5)
!17 = !DILocation(line: 19, column: 12, scope: !5)
!18 = !DILocation(line: 20, column: 15, scope: !5)
!19 = !DILocation(line: 20, column: 15, scope: !5)
!20 = !DILocation(line: 20, column: 4, scope: !5)
!21 = !DILocation(line: 21, column: 11, scope: !5)
!22 = !DILocation(line: 22, column: 20, scope: !5)
!23 = !DILocation(line: 22, column: 20, scope: !5)
!24 = !DILocation(line: 22, column: 20, scope: !5)
!25 = !DILocation(line: 22, column: 20, scope: !5)
!26 = !DILocation(line: 22, column: 20, scope: !5)
!27 = !DILocation(line: 23, column: 15, scope: !5)
!28 = !DILocation(line: 23, column: 15, scope: !5)
!29 = !DILocation(line: 23, column: 4, scope: !5)
!30 = !DILocation(line: 24, column: 9, scope: !5)
!31 = !DILocation(line: 25, column: 12, scope: !5)
!32 = !DILocation(line: 25, column: 12, scope: !5)
!33 = !DILocation(line: 25, column: 12, scope: !5)
!34 = !DILocation(line: 25, column: 12, scope: !5)
!35 = !DILocation(line: 25, column: 12, scope: !5)
!36 = !DILocation(line: 26, column: 15, scope: !5)
!37 = !DILocation(line: 26, column: 15, scope: !5)
!38 = !DILocation(line: 26, column: 4, scope: !5)
!39 = !DILocation(line: 27, column: 9, scope: !5)
!40 = !DILocation(line: 28, column: 15, scope: !5)
!41 = !DILocation(line: 28, column: 15, scope: !5)
!42 = !DILocation(line: 28, column: 15, scope: !5)
!43 = !DILocation(line: 28, column: 15, scope: !5)
!44 = !DILocation(line: 28, column: 15, scope: !5)
!45 = !DILocation(line: 29, column: 15, scope: !5)
!46 = !DILocation(line: 29, column: 15, scope: !5)
!47 = !DILocation(line: 29, column: 4, scope: !5)
!48 = !DILocation(line: 0, column: 0, scope: !7)
!49 = !DILocation(line: 32, column: 9, scope: !7)
