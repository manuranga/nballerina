@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) readnone
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind readnone speculatable willreturn
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !13
  %val = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %2 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !14
  %a = bitcast ptr addrspace(1) %2 to ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %c = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i64
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca i64
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca i8
  %19 = load ptr, ptr @_bal_stack_guard
  %20 = icmp ult ptr %18, %19
  br i1 %20, label %69, label %21
21:
  store i64 10, ptr addrspace(1) %val
  %22 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !17
  %23 = addrspacecast ptr addrspace(1) %22 to ptr
  %24 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %23, i32 0, i32 3
  %25 = getelementptr inbounds {ptr addrspace(1)}, ptr %24, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %25
  %26 = bitcast ptr @_Bi04root0 to ptr
  %27 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %23, i32 0, i32 0
  store ptr %26, ptr %27
  %28 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %23, i32 0, i32 1
  store ptr @.anonFunction1, ptr %28
  %29 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %23, i32 0, i32 2
  store i64 1, ptr %29
  %30 = addrspacecast ptr %23 to ptr addrspace(1)
  %31 = getelementptr i8, ptr addrspace(1) %30, i64 648518346341351429
  store ptr addrspace(1) %31, ptr %3
  %32 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %32, ptr addrspace(1) %a
  %33 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !18
  %34 = addrspacecast ptr addrspace(1) %33 to ptr
  %35 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %34, i32 0, i32 3
  %36 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %35, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %36
  %37 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %35, i32 0, i32 1
  store ptr addrspace(1) %a, ptr %37
  %38 = bitcast ptr @_Bi04root0 to ptr
  %39 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %34, i32 0, i32 0
  store ptr %38, ptr %39
  %40 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %34, i32 0, i32 1
  store ptr @.anonFunction2, ptr %40
  %41 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %34, i32 0, i32 2
  store i64 2, ptr %41
  %42 = addrspacecast ptr %34 to ptr addrspace(1)
  %43 = getelementptr i8, ptr addrspace(1) %42, i64 648518346341351429
  store ptr addrspace(1) %43, ptr %4
  %44 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %44, ptr %b
  %45 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !19
  %46 = addrspacecast ptr addrspace(1) %45 to ptr
  %47 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %46, i32 0, i32 3
  %48 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %47, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %48
  %49 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %47, i32 0, i32 1
  store ptr addrspace(1) %a, ptr %49
  %50 = bitcast ptr @_Bi04root0 to ptr
  %51 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %46, i32 0, i32 0
  store ptr %50, ptr %51
  %52 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %46, i32 0, i32 1
  store ptr @.anonFunction3, ptr %52
  %53 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %46, i32 0, i32 2
  store i64 2, ptr %53
  %54 = addrspacecast ptr %46 to ptr addrspace(1)
  %55 = getelementptr i8, ptr addrspace(1) %54, i64 648518346341351429
  store ptr addrspace(1) %55, ptr %5
  %56 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %56, ptr %c
  %57 = load ptr addrspace(1), ptr %b
  %58 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %57, i64 72057594037927928)
  %59 = addrspacecast ptr addrspace(1) %58 to ptr
  %60 = bitcast ptr %59 to ptr
  %61 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 0
  %62 = load ptr, ptr %61
  %63 = getelementptr inbounds {ptr, ptr}, ptr %60, i32 0, i32 1
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr addrspace(1), ptr %b
  %67 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %66, i64 4)
  %68 = icmp ne ptr addrspace(1) %67, null
  br i1 %68, label %71, label %75
69:
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %70), !dbg !16
  unreachable
71:
  %72 = load ptr addrspace(1), ptr %b
  %73 = call i1 @_bal_function_is_closure(ptr addrspace(1) %72), !dbg !20
  %74 = call i1 @llvm.expect.i1(i1 %73, i1 0)
  br i1 %74, label %121, label %126
75:
  %76 = and i64 72057594037927935, 3
  %77 = or i64 2449958197289549824, %76
  %78 = getelementptr i8, ptr addrspace(1) null, i64 %77
  %79 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %78), !dbg !23
  %80 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !24
  %81 = getelementptr inbounds ptr addrspace(1), ptr %80, i64 0
  store ptr addrspace(1) %79, ptr %81
  %82 = load ptr addrspace(1), ptr %b
  %83 = call i1 @_bal_function_is_closure(ptr addrspace(1) %82), !dbg !25
  %84 = call i1 @llvm.expect.i1(i1 %83, i1 0)
  br i1 %84, label %129, label %135
85:
  %86 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !30
  %87 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %86, i64 0, i32 3
  %88 = load ptr addrspace(1), ptr addrspace(1) %87, align 8
  %89 = bitcast ptr addrspace(1) %88 to ptr addrspace(1)
  %90 = load i64, ptr %6
  %91 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %90), !dbg !31
  %92 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %89, i64 0, i64 0
  store ptr addrspace(1) %91, ptr addrspace(1) %92
  %93 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %86, i64 0, i32 1
  store i64 1, ptr addrspace(1) %93
  %94 = bitcast ptr addrspace(1) %86 to ptr addrspace(1)
  %95 = getelementptr i8, ptr addrspace(1) %94, i64 864691128455135236
  store ptr addrspace(1) %95, ptr %7
  %96 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %96), !dbg !32
  store ptr addrspace(1) null, ptr %8
  %97 = load i64, ptr addrspace(1) %val
  store i64 %97, ptr %9
  %98 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %99 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 3
  %100 = load ptr addrspace(1), ptr addrspace(1) %99, align 8
  %101 = bitcast ptr addrspace(1) %100 to ptr addrspace(1)
  %102 = load i64, ptr %9
  %103 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %102), !dbg !34
  %104 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %101, i64 0, i64 0
  store ptr addrspace(1) %103, ptr addrspace(1) %104
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 1
  store i64 1, ptr addrspace(1) %105
  %106 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %107 = getelementptr i8, ptr addrspace(1) %106, i64 864691128455135236
  store ptr addrspace(1) %107, ptr %10
  %108 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %108), !dbg !35
  store ptr addrspace(1) null, ptr %11
  store i64 10, ptr addrspace(1) %val
  %109 = load ptr addrspace(1), ptr %c
  %110 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %109, i64 72057594037927928)
  %111 = addrspacecast ptr addrspace(1) %110 to ptr
  %112 = bitcast ptr %111 to ptr
  %113 = getelementptr inbounds {ptr, ptr}, ptr %112, i32 0, i32 0
  %114 = load ptr, ptr %113
  %115 = getelementptr inbounds {ptr, ptr}, ptr %112, i32 0, i32 1
  %116 = load ptr, ptr %115
  %117 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %114, i32 0, i32 1
  %118 = load ptr addrspace(1), ptr %c
  %119 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %118, i64 4)
  %120 = icmp ne ptr addrspace(1) %119, null
  br i1 %120, label %141, label %145
121:
  %122 = bitcast ptr %60 to ptr
  %123 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %122, i32 0, i32 3
  %124 = bitcast ptr %64 to ptr
  %125 = call i64 %124(ptr %123, i64 3), !dbg !21
  store i64 %125, ptr %6
  br label %128
126:
  %127 = call i64 %64(i64 3), !dbg !22
  store i64 %127, ptr %6
  br label %128
128:
  br label %85
129:
  %130 = bitcast ptr %60 to ptr
  %131 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %130, i32 0, i32 3
  %132 = load ptr, ptr %65
  %133 = call ptr addrspace(1) %132(ptr %64, ptr %80, i64 1, i1 1, ptr %131), !dbg !26
  %134 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %133), !dbg !27
  store i64 %134, ptr %6
  br label %140
135:
  %136 = addrspacecast ptr addrspace(1) null to ptr
  %137 = load ptr, ptr %65
  %138 = call ptr addrspace(1) %137(ptr %64, ptr %80, i64 1, i1 0, ptr %136), !dbg !28
  %139 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %138), !dbg !29
  store i64 %139, ptr %6
  br label %140
140:
  br label %85
141:
  %142 = load ptr addrspace(1), ptr %c
  %143 = call i1 @_bal_function_is_closure(ptr addrspace(1) %142), !dbg !36
  %144 = call i1 @llvm.expect.i1(i1 %143, i1 0)
  br i1 %144, label %179, label %184
145:
  %146 = and i64 72057594037927935, 3
  %147 = or i64 2449958197289549824, %146
  %148 = getelementptr i8, ptr addrspace(1) null, i64 %147
  %149 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %148), !dbg !39
  %150 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !40
  %151 = getelementptr inbounds ptr addrspace(1), ptr %150, i64 0
  store ptr addrspace(1) %149, ptr %151
  %152 = load ptr addrspace(1), ptr %c
  %153 = call i1 @_bal_function_is_closure(ptr addrspace(1) %152), !dbg !41
  %154 = call i1 @llvm.expect.i1(i1 %153, i1 0)
  br i1 %154, label %187, label %193
155:
  %156 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !46
  %157 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %156, i64 0, i32 3
  %158 = load ptr addrspace(1), ptr addrspace(1) %157, align 8
  %159 = bitcast ptr addrspace(1) %158 to ptr addrspace(1)
  %160 = load i64, ptr %12
  %161 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %160), !dbg !47
  %162 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %159, i64 0, i64 0
  store ptr addrspace(1) %161, ptr addrspace(1) %162
  %163 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %156, i64 0, i32 1
  store i64 1, ptr addrspace(1) %163
  %164 = bitcast ptr addrspace(1) %156 to ptr addrspace(1)
  %165 = getelementptr i8, ptr addrspace(1) %164, i64 864691128455135236
  store ptr addrspace(1) %165, ptr %13
  %166 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %166), !dbg !48
  store ptr addrspace(1) null, ptr %14
  %167 = load i64, ptr addrspace(1) %val
  store i64 %167, ptr %15
  %168 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !49
  %169 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %168, i64 0, i32 3
  %170 = load ptr addrspace(1), ptr addrspace(1) %169, align 8
  %171 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %172 = load i64, ptr %15
  %173 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %172), !dbg !50
  %174 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %171, i64 0, i64 0
  store ptr addrspace(1) %173, ptr addrspace(1) %174
  %175 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %168, i64 0, i32 1
  store i64 1, ptr addrspace(1) %175
  %176 = bitcast ptr addrspace(1) %168 to ptr addrspace(1)
  %177 = getelementptr i8, ptr addrspace(1) %176, i64 864691128455135236
  store ptr addrspace(1) %177, ptr %16
  %178 = load ptr addrspace(1), ptr %16
  call void @_Bb02ioprintln(ptr addrspace(1) %178), !dbg !51
  store ptr addrspace(1) null, ptr %17
  ret void
179:
  %180 = bitcast ptr %112 to ptr
  %181 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %180, i32 0, i32 3
  %182 = bitcast ptr %116 to ptr
  %183 = call i64 %182(ptr %181, i64 3), !dbg !37
  store i64 %183, ptr %12
  br label %186
184:
  %185 = call i64 %116(i64 3), !dbg !38
  store i64 %185, ptr %12
  br label %186
186:
  br label %155
187:
  %188 = bitcast ptr %112 to ptr
  %189 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %188, i32 0, i32 3
  %190 = load ptr, ptr %117
  %191 = call ptr addrspace(1) %190(ptr %116, ptr %150, i64 1, i1 1, ptr %189), !dbg !42
  %192 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %191), !dbg !43
  store i64 %192, ptr %12
  br label %198
193:
  %194 = addrspacecast ptr addrspace(1) null to ptr
  %195 = load ptr, ptr %117
  %196 = call ptr addrspace(1) %195(ptr %116, ptr %150, i64 1, i1 0, ptr %194), !dbg !44
  %197 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %196), !dbg !45
  store i64 %197, ptr %12
  br label %198
198:
  br label %155
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %p = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %18, label %10
10:
  store i64 %1, ptr %p
  %11 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  %13 = load i64, ptr addrspace(1) %12
  %14 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %13, i64 2)
  %15 = extractvalue {i64, i1} %14, 1
  br i1 %15, label %28, label %20
16:
  %17 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !54
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !52
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !53
  unreachable
20:
  %21 = extractvalue {i64, i1} %14, 0
  store i64 %21, ptr %3
  %22 = load i64, ptr %3
  store i64 %22, ptr addrspace(1) %12
  %23 = load i64, ptr addrspace(1) %12
  store i64 %23, ptr %4
  %24 = load i64, ptr %4
  %25 = load i64, ptr %p
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %24, i64 %25)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %33, label %30
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !52
  store ptr addrspace(1) %29, ptr %6
  br label %16
30:
  %31 = extractvalue {i64, i1} %26, 0
  store i64 %31, ptr %5
  %32 = load i64, ptr %5
  ret i64 %32
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 2049), !dbg !52
  store ptr addrspace(1) %34, ptr %6
  br label %16
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %p = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %31, label %11
11:
  store i64 %1, ptr %p
  %12 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load ptr addrspace(1), ptr addrspace(1) %12
  %14 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load ptr addrspace(1), ptr addrspace(1) %14
  %16 = load i64, ptr addrspace(1) %13
  store i64 %16, ptr %3
  %17 = load ptr addrspace(1), ptr addrspace(1) %15
  %18 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %17, i64 72057594037927928)
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = bitcast ptr %19 to ptr
  %21 = getelementptr inbounds {ptr, ptr}, ptr %20, i32 0, i32 0
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {ptr, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr addrspace(1), ptr addrspace(1) %15
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 4)
  %28 = icmp ne ptr addrspace(1) %27, null
  br i1 %28, label %33, label %37
29:
  %30 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !68
  unreachable
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !55
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !56
  unreachable
33:
  %34 = load ptr addrspace(1), ptr addrspace(1) %15
  %35 = call i1 @_bal_function_is_closure(ptr addrspace(1) %34), !dbg !57
  %36 = call i1 @llvm.expect.i1(i1 %35, i1 0)
  br i1 %36, label %51, label %57
37:
  %38 = load i64, ptr %p
  %39 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %38), !dbg !60
  %40 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %39), !dbg !61
  %41 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !62
  %42 = getelementptr inbounds ptr addrspace(1), ptr %41, i64 0
  store ptr addrspace(1) %40, ptr %42
  %43 = load ptr addrspace(1), ptr addrspace(1) %15
  %44 = call i1 @_bal_function_is_closure(ptr addrspace(1) %43), !dbg !63
  %45 = call i1 @llvm.expect.i1(i1 %44, i1 0)
  br i1 %45, label %61, label %67
46:
  %47 = load i64, ptr %3
  %48 = load i64, ptr %4
  %49 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %47, i64 %48)
  %50 = extractvalue {i64, i1} %49, 1
  br i1 %50, label %78, label %73
51:
  %52 = bitcast ptr %20 to ptr
  %53 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %52, i32 0, i32 3
  %54 = load i64, ptr %p
  %55 = bitcast ptr %24 to ptr
  %56 = call i64 %55(ptr %53, i64 %54), !dbg !58
  store i64 %56, ptr %4
  br label %60
57:
  %58 = load i64, ptr %p
  %59 = call i64 %24(i64 %58), !dbg !59
  store i64 %59, ptr %4
  br label %60
60:
  br label %46
61:
  %62 = bitcast ptr %20 to ptr
  %63 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %62, i32 0, i32 3
  %64 = load ptr, ptr %25
  %65 = call ptr addrspace(1) %64(ptr %24, ptr %41, i64 1, i1 1, ptr %63), !dbg !64
  %66 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %65), !dbg !65
  store i64 %66, ptr %4
  br label %72
67:
  %68 = addrspacecast ptr addrspace(1) null to ptr
  %69 = load ptr, ptr %25
  %70 = call ptr addrspace(1) %69(ptr %24, ptr %41, i64 1, i1 0, ptr %68), !dbg !66
  %71 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %70), !dbg !67
  store i64 %71, ptr %4
  br label %72
72:
  br label %46
73:
  %74 = extractvalue {i64, i1} %49, 0
  store i64 %74, ptr %5
  %75 = load i64, ptr %5
  store i64 %75, ptr addrspace(1) %13
  %76 = load i64, ptr addrspace(1) %13
  store i64 %76, ptr %6
  %77 = load i64, ptr %6
  ret i64 %77
78:
  %79 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !55
  store ptr addrspace(1) %79, ptr %7
  br label %29
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0, i64 %1) !dbg !11 {
  %p = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %30, label %11
11:
  store i64 %1, ptr %p
  %12 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %13 = load ptr addrspace(1), ptr addrspace(1) %12
  %14 = getelementptr {ptr addrspace(1), ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 1
  %15 = load ptr addrspace(1), ptr addrspace(1) %14
  %16 = load ptr addrspace(1), ptr addrspace(1) %15
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 72057594037927928)
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = bitcast ptr %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 0
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr, ptr %22
  %24 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %21, i32 0, i32 1
  %25 = load ptr addrspace(1), ptr addrspace(1) %15
  %26 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 4)
  %27 = icmp ne ptr addrspace(1) %26, null
  br i1 %27, label %32, label %36
28:
  %29 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %29), !dbg !82
  unreachable
30:
  %31 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !69
  call void @_bal_panic(ptr addrspace(1) %31), !dbg !70
  unreachable
32:
  %33 = load ptr addrspace(1), ptr addrspace(1) %15
  %34 = call i1 @_bal_function_is_closure(ptr addrspace(1) %33), !dbg !71
  %35 = call i1 @llvm.expect.i1(i1 %34, i1 0)
  br i1 %35, label %51, label %57
36:
  %37 = load i64, ptr %p
  %38 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %37), !dbg !74
  %39 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %38), !dbg !75
  %40 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !76
  %41 = getelementptr inbounds ptr addrspace(1), ptr %40, i64 0
  store ptr addrspace(1) %39, ptr %41
  %42 = load ptr addrspace(1), ptr addrspace(1) %15
  %43 = call i1 @_bal_function_is_closure(ptr addrspace(1) %42), !dbg !77
  %44 = call i1 @llvm.expect.i1(i1 %43, i1 0)
  br i1 %44, label %61, label %67
45:
  %46 = load i64, ptr addrspace(1) %13
  store i64 %46, ptr %4
  %47 = load i64, ptr %3
  %48 = load i64, ptr %4
  %49 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %47, i64 %48)
  %50 = extractvalue {i64, i1} %49, 1
  br i1 %50, label %78, label %73
51:
  %52 = bitcast ptr %19 to ptr
  %53 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %52, i32 0, i32 3
  %54 = load i64, ptr %p
  %55 = bitcast ptr %23 to ptr
  %56 = call i64 %55(ptr %53, i64 %54), !dbg !72
  store i64 %56, ptr %3
  br label %60
57:
  %58 = load i64, ptr %p
  %59 = call i64 %23(i64 %58), !dbg !73
  store i64 %59, ptr %3
  br label %60
60:
  br label %45
61:
  %62 = bitcast ptr %19 to ptr
  %63 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %62, i32 0, i32 3
  %64 = load ptr, ptr %24
  %65 = call ptr addrspace(1) %64(ptr %23, ptr %40, i64 1, i1 1, ptr %63), !dbg !78
  %66 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %65), !dbg !79
  store i64 %66, ptr %3
  br label %72
67:
  %68 = addrspacecast ptr addrspace(1) null to ptr
  %69 = load ptr, ptr %24
  %70 = call ptr addrspace(1) %69(ptr %23, ptr %40, i64 1, i1 0, ptr %68), !dbg !80
  %71 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %70), !dbg !81
  store i64 %71, ptr %3
  br label %72
72:
  br label %45
73:
  %74 = extractvalue {i64, i1} %49, 0
  store i64 %74, ptr %5
  %75 = load i64, ptr %5
  store i64 %75, ptr addrspace(1) %13
  %76 = load i64, ptr addrspace(1) %13
  store i64 %76, ptr %6
  %77 = load i64, ptr %6
  ret i64 %77
78:
  %79 = call ptr addrspace(1) @_bal_panic_construct(i64 3841), !dbg !69
  store ptr addrspace(1) %79, ptr %7
  br label %28
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/funcSimple-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 4, column: 16, scope: !5)
!14 = !DILocation(line: 4, column: 16, scope: !5)
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 4, column: 16, scope: !5)
!17 = !DILocation(line: 6, column: 10, scope: !5)
!18 = !DILocation(line: 10, column: 10, scope: !5)
!19 = !DILocation(line: 14, column: 10, scope: !5)
!20 = !DILocation(line: 18, column: 15, scope: !5)
!21 = !DILocation(line: 18, column: 15, scope: !5)
!22 = !DILocation(line: 18, column: 15, scope: !5)
!23 = !DILocation(line: 18, column: 15, scope: !5)
!24 = !DILocation(line: 18, column: 15, scope: !5)
!25 = !DILocation(line: 18, column: 15, scope: !5)
!26 = !DILocation(line: 18, column: 15, scope: !5)
!27 = !DILocation(line: 18, column: 15, scope: !5)
!28 = !DILocation(line: 18, column: 15, scope: !5)
!29 = !DILocation(line: 18, column: 15, scope: !5)
!30 = !DILocation(line: 18, column: 15, scope: !5)
!31 = !DILocation(line: 18, column: 15, scope: !5)
!32 = !DILocation(line: 18, column: 4, scope: !5)
!33 = !DILocation(line: 19, column: 15, scope: !5)
!34 = !DILocation(line: 19, column: 15, scope: !5)
!35 = !DILocation(line: 19, column: 4, scope: !5)
!36 = !DILocation(line: 21, column: 15, scope: !5)
!37 = !DILocation(line: 21, column: 15, scope: !5)
!38 = !DILocation(line: 21, column: 15, scope: !5)
!39 = !DILocation(line: 21, column: 15, scope: !5)
!40 = !DILocation(line: 21, column: 15, scope: !5)
!41 = !DILocation(line: 21, column: 15, scope: !5)
!42 = !DILocation(line: 21, column: 15, scope: !5)
!43 = !DILocation(line: 21, column: 15, scope: !5)
!44 = !DILocation(line: 21, column: 15, scope: !5)
!45 = !DILocation(line: 21, column: 15, scope: !5)
!46 = !DILocation(line: 21, column: 15, scope: !5)
!47 = !DILocation(line: 21, column: 15, scope: !5)
!48 = !DILocation(line: 21, column: 4, scope: !5)
!49 = !DILocation(line: 22, column: 15, scope: !5)
!50 = !DILocation(line: 22, column: 15, scope: !5)
!51 = !DILocation(line: 22, column: 4, scope: !5)
!52 = !DILocation(line: 0, column: 0, scope: !7)
!53 = !DILocation(line: 6, column: 10, scope: !7)
!54 = !DILocation(line: 9, column: 4, scope: !7)
!55 = !DILocation(line: 0, column: 0, scope: !9)
!56 = !DILocation(line: 10, column: 10, scope: !9)
!57 = !DILocation(line: 11, column: 20, scope: !9)
!58 = !DILocation(line: 11, column: 20, scope: !9)
!59 = !DILocation(line: 11, column: 20, scope: !9)
!60 = !DILocation(line: 11, column: 20, scope: !9)
!61 = !DILocation(line: 11, column: 20, scope: !9)
!62 = !DILocation(line: 11, column: 20, scope: !9)
!63 = !DILocation(line: 11, column: 20, scope: !9)
!64 = !DILocation(line: 11, column: 20, scope: !9)
!65 = !DILocation(line: 11, column: 20, scope: !9)
!66 = !DILocation(line: 11, column: 20, scope: !9)
!67 = !DILocation(line: 11, column: 20, scope: !9)
!68 = !DILocation(line: 13, column: 4, scope: !9)
!69 = !DILocation(line: 0, column: 0, scope: !11)
!70 = !DILocation(line: 14, column: 10, scope: !11)
!71 = !DILocation(line: 15, column: 14, scope: !11)
!72 = !DILocation(line: 15, column: 14, scope: !11)
!73 = !DILocation(line: 15, column: 14, scope: !11)
!74 = !DILocation(line: 15, column: 14, scope: !11)
!75 = !DILocation(line: 15, column: 14, scope: !11)
!76 = !DILocation(line: 15, column: 14, scope: !11)
!77 = !DILocation(line: 15, column: 14, scope: !11)
!78 = !DILocation(line: 15, column: 14, scope: !11)
!79 = !DILocation(line: 15, column: 14, scope: !11)
!80 = !DILocation(line: 15, column: 14, scope: !11)
!81 = !DILocation(line: 15, column: 14, scope: !11)
!82 = !DILocation(line: 17, column: 4, scope: !11)
