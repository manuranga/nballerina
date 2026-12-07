@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bt04root2 = external constant {i32, i32, [0 x ptr]}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
define internal ptr addrspace(1) @_B_foo(i64 %0) !dbg !5 {
  %a = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %6, label %5
5:
  store i64 %0, ptr %a
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)
6:
  %7 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %7), !dbg !10
  unreachable
}
define void @_B04rootmain() !dbg !7 {
  %fx = alloca ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %f2 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %f11 = alloca ptr addrspace(1)
  %fxx = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i8
  %13 = load ptr, ptr @_bal_stack_guard
  %14 = icmp ult ptr %12, %13
  br i1 %14, label %33, label %15
15:
  %16 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %16, ptr %fx
  %17 = load ptr addrspace(1), ptr %fx
  %18 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %17), !dbg !14
  store ptr addrspace(1) %18, ptr %f1
  %19 = load ptr addrspace(1), ptr %f1
  %20 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %19, i64 72057594037927928)
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = bitcast ptr %21 to ptr
  %23 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 0
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {ptr, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr, ptr %25
  %27 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %24, i32 0, i32 1
  %28 = load ptr addrspace(1), ptr %f1
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 4)
  %30 = icmp ne ptr addrspace(1) %29, null
  br i1 %30, label %35, label %39
31:
  %32 = load ptr addrspace(1), ptr %11
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !45
  unreachable
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 3076), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %34), !dbg !12
  unreachable
35:
  %36 = load ptr addrspace(1), ptr %f1
  %37 = call i1 @_bal_function_is_closure(ptr addrspace(1) %36), !dbg !15
  %38 = call i1 @llvm.expect.i1(i1 %37, i1 0)
  br i1 %38, label %74, label %79
39:
  %40 = and i64 72057594037927935, 1
  %41 = or i64 2449958197289549824, %40
  %42 = getelementptr i8, ptr addrspace(1) null, i64 %41
  %43 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %42), !dbg !18
  %44 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !19
  %45 = getelementptr inbounds ptr addrspace(1), ptr %44, i64 0
  store ptr addrspace(1) %43, ptr %45
  %46 = load ptr addrspace(1), ptr %f1
  %47 = call i1 @_bal_function_is_closure(ptr addrspace(1) %46), !dbg !20
  %48 = call i1 @llvm.expect.i1(i1 %47, i1 0)
  br i1 %48, label %82, label %87
49:
  %50 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 3
  %52 = load ptr addrspace(1), ptr addrspace(1) %51, align 8
  %53 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %54 = load ptr addrspace(1), ptr %1
  %55 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %53, i64 0, i64 0
  store ptr addrspace(1) %54, ptr addrspace(1) %55
  %56 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %50, i64 0, i32 1
  store i64 1, ptr addrspace(1) %56
  %57 = bitcast ptr addrspace(1) %50 to ptr addrspace(1)
  %58 = getelementptr i8, ptr addrspace(1) %57, i64 864691128455135236
  store ptr addrspace(1) %58, ptr %2
  %59 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %59), !dbg !24
  store ptr addrspace(1) null, ptr %3
  %60 = load ptr addrspace(1), ptr %fx
  %61 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %60), !dbg !25
  store ptr addrspace(1) %61, ptr %f2
  %62 = load ptr addrspace(1), ptr %f2
  %63 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %62, i64 72057594037927928)
  %64 = addrspacecast ptr addrspace(1) %63 to ptr
  %65 = bitcast ptr %64 to ptr
  %66 = getelementptr inbounds {ptr, ptr}, ptr %65, i32 0, i32 0
  %67 = load ptr, ptr %66
  %68 = getelementptr inbounds {ptr, ptr}, ptr %65, i32 0, i32 1
  %69 = load ptr, ptr %68
  %70 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %67, i32 0, i32 1
  %71 = load ptr addrspace(1), ptr %f2
  %72 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %71, i64 4)
  %73 = icmp ne ptr addrspace(1) %72, null
  br i1 %73, label %92, label %96
74:
  %75 = bitcast ptr %22 to ptr
  %76 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %75, i32 0, i32 3
  %77 = bitcast ptr %26 to ptr
  %78 = call ptr addrspace(1) %77(ptr %76, i64 1), !dbg !16
  store ptr addrspace(1) %78, ptr %1
  br label %81
79:
  %80 = call ptr addrspace(1) %26(i64 1), !dbg !17
  store ptr addrspace(1) %80, ptr %1
  br label %81
81:
  br label %49
82:
  %83 = bitcast ptr %22 to ptr
  %84 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %83, i32 0, i32 3
  %85 = load ptr, ptr %27
  %86 = call ptr addrspace(1) %85(ptr %26, ptr %44, i64 1, i1 1, ptr %84), !dbg !21
  store ptr addrspace(1) %86, ptr %1
  br label %91
87:
  %88 = addrspacecast ptr addrspace(1) null to ptr
  %89 = load ptr, ptr %27
  %90 = call ptr addrspace(1) %89(ptr %26, ptr %44, i64 1, i1 0, ptr %88), !dbg !22
  store ptr addrspace(1) %90, ptr %1
  br label %91
91:
  br label %49
92:
  %93 = load ptr addrspace(1), ptr %f2
  %94 = call i1 @_bal_function_is_closure(ptr addrspace(1) %93), !dbg !26
  %95 = call i1 @llvm.expect.i1(i1 %94, i1 0)
  br i1 %95, label %120, label %125
96:
  %97 = and i64 72057594037927935, 3
  %98 = or i64 2449958197289549824, %97
  %99 = getelementptr i8, ptr addrspace(1) null, i64 %98
  %100 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %99), !dbg !29
  %101 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !30
  %102 = getelementptr inbounds ptr addrspace(1), ptr %101, i64 0
  store ptr addrspace(1) %100, ptr %102
  %103 = load ptr addrspace(1), ptr %f2
  %104 = call i1 @_bal_function_is_closure(ptr addrspace(1) %103), !dbg !31
  %105 = call i1 @llvm.expect.i1(i1 %104, i1 0)
  br i1 %105, label %128, label %133
106:
  %107 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !34
  %108 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %107, i64 0, i32 3
  %109 = load ptr addrspace(1), ptr addrspace(1) %108, align 8
  %110 = bitcast ptr addrspace(1) %109 to ptr addrspace(1)
  %111 = load ptr addrspace(1), ptr %4
  %112 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %110, i64 0, i64 0
  store ptr addrspace(1) %111, ptr addrspace(1) %112
  %113 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %107, i64 0, i32 1
  store i64 1, ptr addrspace(1) %113
  %114 = bitcast ptr addrspace(1) %107 to ptr addrspace(1)
  %115 = getelementptr i8, ptr addrspace(1) %114, i64 864691128455135236
  store ptr addrspace(1) %115, ptr %5
  %116 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %116), !dbg !35
  store ptr addrspace(1) null, ptr %6
  %117 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !36
  store ptr addrspace(1) %117, ptr %f11
  %118 = load ptr addrspace(1), ptr %f11
  %119 = call i1 @_bal_type_contains(ptr @_Bt04root2, ptr addrspace(1) %118), !dbg !37
  br i1 %119, label %138, label %158
120:
  %121 = bitcast ptr %65 to ptr
  %122 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %121, i32 0, i32 3
  %123 = bitcast ptr %69 to ptr
  %124 = call ptr addrspace(1) %123(ptr %122, i64 3), !dbg !27
  store ptr addrspace(1) %124, ptr %4
  br label %127
125:
  %126 = call ptr addrspace(1) %69(i64 3), !dbg !28
  store ptr addrspace(1) %126, ptr %4
  br label %127
127:
  br label %106
128:
  %129 = bitcast ptr %65 to ptr
  %130 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %129, i32 0, i32 3
  %131 = load ptr, ptr %70
  %132 = call ptr addrspace(1) %131(ptr %69, ptr %101, i64 1, i1 1, ptr %130), !dbg !32
  store ptr addrspace(1) %132, ptr %4
  br label %137
133:
  %134 = addrspacecast ptr addrspace(1) null to ptr
  %135 = load ptr, ptr %70
  %136 = call ptr addrspace(1) %135(ptr %69, ptr %101, i64 1, i1 0, ptr %134), !dbg !33
  store ptr addrspace(1) %136, ptr %4
  br label %137
137:
  br label %106
138:
  store ptr addrspace(1) %118, ptr %7
  %139 = load ptr addrspace(1), ptr %7
  store ptr addrspace(1) %139, ptr %fxx
  %140 = load ptr addrspace(1), ptr %fxx
  %141 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %140, i64 72057594037927928)
  %142 = addrspacecast ptr addrspace(1) %141 to ptr
  %143 = bitcast ptr %142 to ptr
  %144 = getelementptr inbounds {ptr, ptr}, ptr %143, i32 0, i32 0
  %145 = load ptr, ptr %144
  %146 = getelementptr inbounds {ptr, ptr}, ptr %143, i32 0, i32 1
  %147 = load ptr, ptr %146
  %148 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %145, i32 0, i32 1
  %149 = and i64 72057594037927935, 3
  %150 = or i64 2449958197289549824, %149
  %151 = getelementptr i8, ptr addrspace(1) null, i64 %150
  %152 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %151), !dbg !38
  %153 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !39
  %154 = getelementptr inbounds ptr addrspace(1), ptr %153, i64 0
  store ptr addrspace(1) %152, ptr %154
  %155 = load ptr addrspace(1), ptr %fxx
  %156 = call i1 @_bal_function_is_closure(ptr addrspace(1) %155), !dbg !40
  %157 = call i1 @llvm.expect.i1(i1 %156, i1 0)
  br i1 %157, label %160, label %165
158:
  %159 = call ptr addrspace(1) @_bal_panic_construct(i64 5379), !dbg !11
  store ptr addrspace(1) %159, ptr %11
  br label %31
160:
  %161 = bitcast ptr %143 to ptr
  %162 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %161, i32 0, i32 3
  %163 = load ptr, ptr %148
  %164 = call ptr addrspace(1) %163(ptr %147, ptr %153, i64 1, i1 1, ptr %162), !dbg !41
  store ptr addrspace(1) %164, ptr %8
  br label %169
165:
  %166 = addrspacecast ptr addrspace(1) null to ptr
  %167 = load ptr, ptr %148
  %168 = call ptr addrspace(1) %167(ptr %147, ptr %153, i64 1, i1 0, ptr %166), !dbg !42
  store ptr addrspace(1) %168, ptr %8
  br label %169
169:
  %170 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !43
  %171 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 3
  %172 = load ptr addrspace(1), ptr addrspace(1) %171, align 8
  %173 = bitcast ptr addrspace(1) %172 to ptr addrspace(1)
  %174 = load ptr addrspace(1), ptr %8
  %175 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %173, i64 0, i64 0
  store ptr addrspace(1) %174, ptr addrspace(1) %175
  %176 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 1
  store i64 1, ptr addrspace(1) %176
  %177 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %178 = getelementptr i8, ptr addrspace(1) %177, i64 864691128455135236
  store ptr addrspace(1) %178, ptr %9
  %179 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %179), !dbg !44
  store ptr addrspace(1) null, ptr %10
  ret void
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeCast2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 12, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 8, column: 9, scope: !5)
!11 = !DILocation(line: 0, column: 0, scope: !7)
!12 = !DILocation(line: 12, column: 16, scope: !7)
!13 = !DILocation(line: 13, column: 10, scope: !7)
!14 = !DILocation(line: 14, column: 10, scope: !7)
!15 = !DILocation(line: 15, column: 15, scope: !7)
!16 = !DILocation(line: 15, column: 15, scope: !7)
!17 = !DILocation(line: 15, column: 15, scope: !7)
!18 = !DILocation(line: 15, column: 15, scope: !7)
!19 = !DILocation(line: 15, column: 15, scope: !7)
!20 = !DILocation(line: 15, column: 15, scope: !7)
!21 = !DILocation(line: 15, column: 15, scope: !7)
!22 = !DILocation(line: 15, column: 15, scope: !7)
!23 = !DILocation(line: 15, column: 15, scope: !7)
!24 = !DILocation(line: 15, column: 4, scope: !7)
!25 = !DILocation(line: 17, column: 10, scope: !7)
!26 = !DILocation(line: 18, column: 15, scope: !7)
!27 = !DILocation(line: 18, column: 15, scope: !7)
!28 = !DILocation(line: 18, column: 15, scope: !7)
!29 = !DILocation(line: 18, column: 15, scope: !7)
!30 = !DILocation(line: 18, column: 15, scope: !7)
!31 = !DILocation(line: 18, column: 15, scope: !7)
!32 = !DILocation(line: 18, column: 15, scope: !7)
!33 = !DILocation(line: 18, column: 15, scope: !7)
!34 = !DILocation(line: 18, column: 15, scope: !7)
!35 = !DILocation(line: 18, column: 4, scope: !7)
!36 = !DILocation(line: 20, column: 11, scope: !7)
!37 = !DILocation(line: 21, column: 13, scope: !7)
!38 = !DILocation(line: 22, column: 15, scope: !7)
!39 = !DILocation(line: 22, column: 15, scope: !7)
!40 = !DILocation(line: 22, column: 15, scope: !7)
!41 = !DILocation(line: 22, column: 15, scope: !7)
!42 = !DILocation(line: 22, column: 15, scope: !7)
!43 = !DILocation(line: 22, column: 15, scope: !7)
!44 = !DILocation(line: 22, column: 4, scope: !7)
!45 = !DILocation(line: 23, column: 0, scope: !7)
