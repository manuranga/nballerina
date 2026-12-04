@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bt04root2 = external constant {i32, i32, [0 x ptr]}
@.str0 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 10, i16 10, [12 x i8] c"unexpected\00\00"}, align 8
@_Bt04root3 = external constant {i32, i32, [0 x ptr]}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) readnone
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !9
  %base = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %f.3 = alloca ptr addrspace(1)
  %f.4 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %90, label %16
16:
  store i64 10, ptr addrspace(1) %base
  %17 = load i64, ptr addrspace(1) %base
  %18 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !12
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %19, i32 0, i32 3
  %21 = getelementptr inbounds {i64}, ptr %20, i32 0, i32 0
  store i64 %17, ptr %21
  %22 = bitcast ptr @_Bi04root0 to ptr
  %23 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %19, i32 0, i32 0
  store ptr %22, ptr %23
  %24 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %19, i32 0, i32 1
  store ptr @.anonFunction1, ptr %24
  %25 = getelementptr inbounds {ptr, ptr, i64, {i64}}, ptr %19, i32 0, i32 2
  store i64 1, ptr %25
  %26 = addrspacecast ptr %19 to ptr addrspace(1)
  %27 = getelementptr i8, ptr addrspace(1) %26, i64 648518346341351429
  store ptr addrspace(1) %27, ptr %2
  %28 = load ptr addrspace(1), ptr %2
  %29 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %28), !dbg !13
  store ptr addrspace(1) %29, ptr %f
  %30 = load ptr addrspace(1), ptr %f
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %30, i64 72057594037927928)
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = bitcast ptr %32 to ptr
  %34 = getelementptr inbounds {ptr, ptr}, ptr %33, i32 0, i32 0
  %35 = load ptr, ptr %34
  %36 = getelementptr inbounds {ptr, ptr}, ptr %33, i32 0, i32 1
  %37 = load ptr, ptr %36
  %38 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %35, i32 0, i32 1
  %39 = load ptr addrspace(1), ptr %f
  %40 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %39, i64 4)
  %41 = icmp ne ptr addrspace(1) %40, null
  br i1 %41, label %92, label %96
42:
  %43 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %43, ptr %f.1
  %44 = load ptr addrspace(1), ptr %f.1
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 72057594037927928)
  %46 = addrspacecast ptr addrspace(1) %45 to ptr
  %47 = bitcast ptr %46 to ptr
  %48 = getelementptr inbounds {ptr, ptr}, ptr %47, i32 0, i32 0
  %49 = load ptr, ptr %48
  %50 = getelementptr inbounds {ptr, ptr}, ptr %47, i32 0, i32 1
  %51 = load ptr, ptr %50
  %52 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %49, i32 0, i32 1
  %53 = and i64 72057594037927935, 1
  %54 = or i64 2449958197289549824, %53
  %55 = getelementptr i8, ptr addrspace(1) null, i64 %54
  %56 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %55), !dbg !31
  %57 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !32
  %58 = getelementptr inbounds ptr addrspace(1), ptr %57, i64 0
  store ptr addrspace(1) %56, ptr %58
  %59 = load ptr addrspace(1), ptr %f.1
  %60 = call i1 @_bal_function_is_closure(ptr addrspace(1) %59), !dbg !33
  %61 = call i1 @llvm.expect.i1(i1 %60, i1 0)
  br i1 %61, label %145, label %151
62:
  %63 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %63, ptr %f.2
  %64 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %65 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 3
  %66 = load ptr addrspace(1), ptr addrspace(1) %65, align 8
  %67 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %68 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %67, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %68
  %69 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 1
  store i64 1, ptr addrspace(1) %69
  %70 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %71 = getelementptr i8, ptr addrspace(1) %70, i64 864691128455135236
  store ptr addrspace(1) %71, ptr %9
  %72 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %72), !dbg !30
  store ptr addrspace(1) null, ptr %10
  br label %73
73:
  %74 = load ptr addrspace(1), ptr %f
  %75 = call i1 @_bal_type_contains(ptr @_Bt04root3, ptr addrspace(1) %74), !dbg !41
  br i1 %75, label %76, label %87
76:
  %77 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %77, ptr %f.3
  %78 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !42
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 3
  %80 = load ptr addrspace(1), ptr addrspace(1) %79, align 8
  %81 = bitcast ptr addrspace(1) %80 to ptr addrspace(1)
  %82 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %81, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %82
  %83 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 1
  store i64 1, ptr addrspace(1) %83
  %84 = bitcast ptr addrspace(1) %78 to ptr addrspace(1)
  %85 = getelementptr i8, ptr addrspace(1) %84, i64 864691128455135236
  store ptr addrspace(1) %85, ptr %11
  %86 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %86), !dbg !43
  store ptr addrspace(1) null, ptr %12
  br label %89
87:
  %88 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %88, ptr %f.4
  br label %89
89:
  ret void
90:
  %91 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !10
  call void @_bal_panic(ptr addrspace(1) %91), !dbg !11
  unreachable
92:
  %93 = load ptr addrspace(1), ptr %f
  %94 = call i1 @_bal_function_is_closure(ptr addrspace(1) %93), !dbg !14
  %95 = call i1 @llvm.expect.i1(i1 %94, i1 0)
  br i1 %95, label %125, label %130
96:
  %97 = and i64 72057594037927935, 2
  %98 = or i64 2449958197289549824, %97
  %99 = getelementptr i8, ptr addrspace(1) null, i64 %98
  %100 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %99), !dbg !17
  %101 = and i64 72057594037927935, 3
  %102 = or i64 2449958197289549824, %101
  %103 = getelementptr i8, ptr addrspace(1) null, i64 %102
  %104 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %103), !dbg !18
  %105 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !19
  %106 = getelementptr inbounds ptr addrspace(1), ptr %105, i64 0
  store ptr addrspace(1) %100, ptr %106
  %107 = getelementptr inbounds ptr addrspace(1), ptr %105, i64 1
  store ptr addrspace(1) %104, ptr %107
  %108 = load ptr addrspace(1), ptr %f
  %109 = call i1 @_bal_function_is_closure(ptr addrspace(1) %108), !dbg !20
  %110 = call i1 @llvm.expect.i1(i1 %109, i1 0)
  br i1 %110, label %133, label %139
111:
  %112 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %113 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %112, i64 0, i32 3
  %114 = load ptr addrspace(1), ptr addrspace(1) %113, align 8
  %115 = bitcast ptr addrspace(1) %114 to ptr addrspace(1)
  %116 = load i64, ptr %3
  %117 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %116), !dbg !26
  %118 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %115, i64 0, i64 0
  store ptr addrspace(1) %117, ptr addrspace(1) %118
  %119 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %112, i64 0, i32 1
  store i64 1, ptr addrspace(1) %119
  %120 = bitcast ptr addrspace(1) %112 to ptr addrspace(1)
  %121 = getelementptr i8, ptr addrspace(1) %120, i64 864691128455135236
  store ptr addrspace(1) %121, ptr %4
  %122 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %122), !dbg !27
  store ptr addrspace(1) null, ptr %5
  %123 = load ptr addrspace(1), ptr %f
  %124 = call i1 @_bal_type_contains(ptr @_Bt04root2, ptr addrspace(1) %123), !dbg !28
  br i1 %124, label %42, label %62
125:
  %126 = bitcast ptr %33 to ptr
  %127 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %126, i32 0, i32 3
  %128 = bitcast ptr %37 to ptr
  %129 = call i64 %128(ptr %127, i64 2, i64 3), !dbg !15
  store i64 %129, ptr %3
  br label %132
130:
  %131 = call i64 %37(i64 2, i64 3), !dbg !16
  store i64 %131, ptr %3
  br label %132
132:
  br label %111
133:
  %134 = bitcast ptr %33 to ptr
  %135 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %134, i32 0, i32 3
  %136 = load ptr, ptr %38
  %137 = call ptr addrspace(1) %136(ptr %37, ptr %105, i64 2, i1 1, ptr %135), !dbg !21
  %138 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %137), !dbg !22
  store i64 %138, ptr %3
  br label %144
139:
  %140 = addrspacecast ptr addrspace(1) null to ptr
  %141 = load ptr, ptr %38
  %142 = call ptr addrspace(1) %141(ptr %37, ptr %105, i64 2, i1 0, ptr %140), !dbg !23
  %143 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %142), !dbg !24
  store i64 %143, ptr %3
  br label %144
144:
  br label %111
145:
  %146 = bitcast ptr %47 to ptr
  %147 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %146, i32 0, i32 3
  %148 = load ptr, ptr %52
  %149 = call ptr addrspace(1) %148(ptr %51, ptr %57, i64 1, i1 1, ptr %147), !dbg !34
  %150 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %149), !dbg !35
  store i64 %150, ptr %6
  br label %156
151:
  %152 = addrspacecast ptr addrspace(1) null to ptr
  %153 = load ptr, ptr %52
  %154 = call ptr addrspace(1) %153(ptr %51, ptr %57, i64 1, i1 0, ptr %152), !dbg !36
  %155 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %154), !dbg !37
  store i64 %155, ptr %6
  br label %156
156:
  %157 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !38
  %158 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %157, i64 0, i32 3
  %159 = load ptr addrspace(1), ptr addrspace(1) %158, align 8
  %160 = bitcast ptr addrspace(1) %159 to ptr addrspace(1)
  %161 = load i64, ptr %6
  %162 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %161), !dbg !39
  %163 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %160, i64 0, i64 0
  store ptr addrspace(1) %162, ptr addrspace(1) %163
  %164 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %157, i64 0, i32 1
  store i64 1, ptr addrspace(1) %164
  %165 = bitcast ptr addrspace(1) %157 to ptr addrspace(1)
  %166 = getelementptr i8, ptr addrspace(1) %165, i64 864691128455135236
  store ptr addrspace(1) %166, ptr %7
  %167 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %167), !dbg !40
  store ptr addrspace(1) null, ptr %8
  br label %73
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !7 {
  %vals = alloca ptr addrspace(1)
  %sum = alloca i64
  %base = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %42, label %13
13:
  store ptr addrspace(1) %1, ptr %vals
  %14 = getelementptr {i64}, ptr addrspace(1) %0, i32 0, i32 0
  %15 = load i64, ptr addrspace(1) %14
  store i64 %15, ptr %base
  %16 = load i64, ptr %base
  store i64 %16, ptr %3
  %17 = load i64, ptr %3
  store i64 %17, ptr %sum
  %18 = load ptr addrspace(1), ptr %vals
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %18), !dbg !46
  %20 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %19), !dbg !47
  store i64 %20, ptr %4
  store i64 0, ptr %i
  br label %21
21:
  %22 = load i64, ptr %i
  %23 = load i64, ptr %4
  %24 = icmp slt i64 %22, %23
  store i1 %24, ptr %5
  %25 = load i1, ptr %5
  br i1 %25, label %28, label %26
26:
  %27 = load i64, ptr %sum
  ret i64 %27
28:
  %29 = load ptr addrspace(1), ptr %vals
  %30 = load i64, ptr %i
  %31 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %32 = bitcast ptr addrspace(1) %31 to ptr addrspace(1)
  %33 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 1
  %34 = load i64, ptr addrspace(1) %33, align 8
  %35 = icmp ult i64 %30, %34
  br i1 %35, label %44, label %47
36:
  %37 = load i64, ptr %i
  %38 = add nsw i64 %37, 1
  store i64 %38, ptr %8
  %39 = load i64, ptr %8
  store i64 %39, ptr %i
  br label %21
40:
  %41 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !48
  unreachable
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !44
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !45
  unreachable
44:
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %55
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 3077), !dbg !44
  store ptr addrspace(1) %48, ptr %9
  br label %40
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = getelementptr inbounds [0 x i64], ptr addrspace(1) %52, i64 0, i64 %30
  %54 = load i64, ptr addrspace(1) %53, align 8
  store i64 %54, ptr %6
  br label %61
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %32, i64 0, i32 0
  %57 = load ptr, ptr addrspace(1) %56, align 8
  %58 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %57, i64 0, i32 6
  %59 = load ptr, ptr %58, align 8
  %60 = call i64 %59(ptr addrspace(1) %29, i64 %30)
  store i64 %60, ptr %6
  br label %61
61:
  %62 = load i64, ptr %sum
  %63 = load i64, ptr %6
  %64 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %62, i64 %63)
  %65 = extractvalue {i64, i1} %64, 1
  br i1 %65, label %69, label %66
66:
  %67 = extractvalue {i64, i1} %64, 0
  store i64 %67, ptr %7
  %68 = load i64, ptr %7
  store i64 %68, ptr %sum
  br label %36
69:
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !44
  store ptr addrspace(1) %70, ptr %9
  br label %40
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/type-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 7, column: 16, scope: !5)
!10 = !DILocation(line: 0, column: 0, scope: !5)
!11 = !DILocation(line: 7, column: 16, scope: !5)
!12 = !DILocation(line: 9, column: 11, scope: !5)
!13 = !DILocation(line: 9, column: 9, scope: !5)
!14 = !DILocation(line: 16, column: 15, scope: !5)
!15 = !DILocation(line: 16, column: 15, scope: !5)
!16 = !DILocation(line: 16, column: 15, scope: !5)
!17 = !DILocation(line: 16, column: 15, scope: !5)
!18 = !DILocation(line: 16, column: 15, scope: !5)
!19 = !DILocation(line: 16, column: 15, scope: !5)
!20 = !DILocation(line: 16, column: 15, scope: !5)
!21 = !DILocation(line: 16, column: 15, scope: !5)
!22 = !DILocation(line: 16, column: 15, scope: !5)
!23 = !DILocation(line: 16, column: 15, scope: !5)
!24 = !DILocation(line: 16, column: 15, scope: !5)
!25 = !DILocation(line: 16, column: 15, scope: !5)
!26 = !DILocation(line: 16, column: 15, scope: !5)
!27 = !DILocation(line: 16, column: 4, scope: !5)
!28 = !DILocation(line: 17, column: 9, scope: !5)
!29 = !DILocation(line: 21, column: 19, scope: !5)
!30 = !DILocation(line: 21, column: 8, scope: !5)
!31 = !DILocation(line: 18, column: 19, scope: !5)
!32 = !DILocation(line: 18, column: 19, scope: !5)
!33 = !DILocation(line: 18, column: 19, scope: !5)
!34 = !DILocation(line: 18, column: 19, scope: !5)
!35 = !DILocation(line: 18, column: 19, scope: !5)
!36 = !DILocation(line: 18, column: 19, scope: !5)
!37 = !DILocation(line: 18, column: 19, scope: !5)
!38 = !DILocation(line: 18, column: 19, scope: !5)
!39 = !DILocation(line: 18, column: 19, scope: !5)
!40 = !DILocation(line: 18, column: 8, scope: !5)
!41 = !DILocation(line: 23, column: 9, scope: !5)
!42 = !DILocation(line: 24, column: 19, scope: !5)
!43 = !DILocation(line: 24, column: 8, scope: !5)
!44 = !DILocation(line: 0, column: 0, scope: !7)
!45 = !DILocation(line: 9, column: 11, scope: !7)
!46 = !DILocation(line: 11, column: 36, scope: !7)
!47 = !DILocation(line: 11, column: 36, scope: !7)
!48 = !DILocation(line: 15, column: 4, scope: !7)
