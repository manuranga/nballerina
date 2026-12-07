@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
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
  br i1 %20, label %71, label %21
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
  %33 = load ptr addrspace(1), ptr addrspace(1) %a
  %34 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !18
  %35 = addrspacecast ptr addrspace(1) %34 to ptr
  %36 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %35, i32 0, i32 3
  %37 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %36, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %37
  %38 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %36, i32 0, i32 1
  store ptr addrspace(1) %33, ptr %38
  %39 = bitcast ptr @_Bi04root0 to ptr
  %40 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %35, i32 0, i32 0
  store ptr %39, ptr %40
  %41 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %35, i32 0, i32 1
  store ptr @.anonFunction2, ptr %41
  %42 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %35, i32 0, i32 2
  store i64 2, ptr %42
  %43 = addrspacecast ptr %35 to ptr addrspace(1)
  %44 = getelementptr i8, ptr addrspace(1) %43, i64 648518346341351429
  store ptr addrspace(1) %44, ptr %4
  %45 = load ptr addrspace(1), ptr %4
  store ptr addrspace(1) %45, ptr %b
  %46 = load ptr addrspace(1), ptr addrspace(1) %a
  %47 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 2), !dbg !19
  %48 = addrspacecast ptr addrspace(1) %47 to ptr
  %49 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %48, i32 0, i32 3
  %50 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %49, i32 0, i32 0
  store ptr addrspace(1) %val, ptr %50
  %51 = getelementptr inbounds {ptr addrspace(1), ptr addrspace(1)}, ptr %49, i32 0, i32 1
  store ptr addrspace(1) %46, ptr %51
  %52 = bitcast ptr @_Bi04root0 to ptr
  %53 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %48, i32 0, i32 0
  store ptr %52, ptr %53
  %54 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %48, i32 0, i32 1
  store ptr @.anonFunction3, ptr %54
  %55 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1), ptr addrspace(1)}}, ptr %48, i32 0, i32 2
  store i64 2, ptr %55
  %56 = addrspacecast ptr %48 to ptr addrspace(1)
  %57 = getelementptr i8, ptr addrspace(1) %56, i64 648518346341351429
  store ptr addrspace(1) %57, ptr %5
  %58 = load ptr addrspace(1), ptr %5
  store ptr addrspace(1) %58, ptr %c
  %59 = load ptr addrspace(1), ptr %b
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 72057594037927928)
  %61 = addrspacecast ptr addrspace(1) %60 to ptr
  %62 = bitcast ptr %61 to ptr
  %63 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 0
  %64 = load ptr, ptr %63
  %65 = getelementptr inbounds {ptr, ptr}, ptr %62, i32 0, i32 1
  %66 = load ptr, ptr %65
  %67 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %64, i32 0, i32 1
  %68 = load ptr addrspace(1), ptr %b
  %69 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %68, i64 4)
  %70 = icmp ne ptr addrspace(1) %69, null
  br i1 %70, label %73, label %77
71:
  %72 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %72), !dbg !16
  unreachable
73:
  %74 = load ptr addrspace(1), ptr %b
  %75 = call i1 @_bal_function_is_closure(ptr addrspace(1) %74), !dbg !20
  %76 = call i1 @llvm.expect.i1(i1 %75, i1 0)
  br i1 %76, label %123, label %128
77:
  %78 = and i64 72057594037927935, 3
  %79 = or i64 2449958197289549824, %78
  %80 = getelementptr i8, ptr addrspace(1) null, i64 %79
  %81 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %80), !dbg !23
  %82 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !24
  %83 = getelementptr inbounds ptr addrspace(1), ptr %82, i64 0
  store ptr addrspace(1) %81, ptr %83
  %84 = load ptr addrspace(1), ptr %b
  %85 = call i1 @_bal_function_is_closure(ptr addrspace(1) %84), !dbg !25
  %86 = call i1 @llvm.expect.i1(i1 %85, i1 0)
  br i1 %86, label %131, label %137
87:
  %88 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !30
  %89 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %88, i64 0, i32 3
  %90 = load ptr addrspace(1), ptr addrspace(1) %89, align 8
  %91 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %92 = load i64, ptr %6
  %93 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %92), !dbg !31
  %94 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %91, i64 0, i64 0
  store ptr addrspace(1) %93, ptr addrspace(1) %94
  %95 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %88, i64 0, i32 1
  store i64 1, ptr addrspace(1) %95
  %96 = bitcast ptr addrspace(1) %88 to ptr addrspace(1)
  %97 = getelementptr i8, ptr addrspace(1) %96, i64 864691128455135236
  store ptr addrspace(1) %97, ptr %7
  %98 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %98), !dbg !32
  store ptr addrspace(1) null, ptr %8
  %99 = load i64, ptr addrspace(1) %val
  store i64 %99, ptr %9
  %100 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %101 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %100, i64 0, i32 3
  %102 = load ptr addrspace(1), ptr addrspace(1) %101, align 8
  %103 = bitcast ptr addrspace(1) %102 to ptr addrspace(1)
  %104 = load i64, ptr %9
  %105 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %104), !dbg !34
  %106 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %103, i64 0, i64 0
  store ptr addrspace(1) %105, ptr addrspace(1) %106
  %107 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %100, i64 0, i32 1
  store i64 1, ptr addrspace(1) %107
  %108 = bitcast ptr addrspace(1) %100 to ptr addrspace(1)
  %109 = getelementptr i8, ptr addrspace(1) %108, i64 864691128455135236
  store ptr addrspace(1) %109, ptr %10
  %110 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %110), !dbg !35
  store ptr addrspace(1) null, ptr %11
  store i64 10, ptr addrspace(1) %val
  %111 = load ptr addrspace(1), ptr %c
  %112 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %111, i64 72057594037927928)
  %113 = addrspacecast ptr addrspace(1) %112 to ptr
  %114 = bitcast ptr %113 to ptr
  %115 = getelementptr inbounds {ptr, ptr}, ptr %114, i32 0, i32 0
  %116 = load ptr, ptr %115
  %117 = getelementptr inbounds {ptr, ptr}, ptr %114, i32 0, i32 1
  %118 = load ptr, ptr %117
  %119 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %116, i32 0, i32 1
  %120 = load ptr addrspace(1), ptr %c
  %121 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %120, i64 4)
  %122 = icmp ne ptr addrspace(1) %121, null
  br i1 %122, label %143, label %147
123:
  %124 = bitcast ptr %62 to ptr
  %125 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %124, i32 0, i32 3
  %126 = bitcast ptr %66 to ptr
  %127 = call i64 %126(ptr %125, i64 3), !dbg !21
  store i64 %127, ptr %6
  br label %130
128:
  %129 = call i64 %66(i64 3), !dbg !22
  store i64 %129, ptr %6
  br label %130
130:
  br label %87
131:
  %132 = bitcast ptr %62 to ptr
  %133 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %132, i32 0, i32 3
  %134 = load ptr, ptr %67
  %135 = call ptr addrspace(1) %134(ptr %66, ptr %82, i64 1, i1 1, ptr %133), !dbg !26
  %136 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %135), !dbg !27
  store i64 %136, ptr %6
  br label %142
137:
  %138 = addrspacecast ptr addrspace(1) null to ptr
  %139 = load ptr, ptr %67
  %140 = call ptr addrspace(1) %139(ptr %66, ptr %82, i64 1, i1 0, ptr %138), !dbg !28
  %141 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %140), !dbg !29
  store i64 %141, ptr %6
  br label %142
142:
  br label %87
143:
  %144 = load ptr addrspace(1), ptr %c
  %145 = call i1 @_bal_function_is_closure(ptr addrspace(1) %144), !dbg !36
  %146 = call i1 @llvm.expect.i1(i1 %145, i1 0)
  br i1 %146, label %181, label %186
147:
  %148 = and i64 72057594037927935, 3
  %149 = or i64 2449958197289549824, %148
  %150 = getelementptr i8, ptr addrspace(1) null, i64 %149
  %151 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %150), !dbg !39
  %152 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !40
  %153 = getelementptr inbounds ptr addrspace(1), ptr %152, i64 0
  store ptr addrspace(1) %151, ptr %153
  %154 = load ptr addrspace(1), ptr %c
  %155 = call i1 @_bal_function_is_closure(ptr addrspace(1) %154), !dbg !41
  %156 = call i1 @llvm.expect.i1(i1 %155, i1 0)
  br i1 %156, label %189, label %195
157:
  %158 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !46
  %159 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %158, i64 0, i32 3
  %160 = load ptr addrspace(1), ptr addrspace(1) %159, align 8
  %161 = bitcast ptr addrspace(1) %160 to ptr addrspace(1)
  %162 = load i64, ptr %12
  %163 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %162), !dbg !47
  %164 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %161, i64 0, i64 0
  store ptr addrspace(1) %163, ptr addrspace(1) %164
  %165 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %158, i64 0, i32 1
  store i64 1, ptr addrspace(1) %165
  %166 = bitcast ptr addrspace(1) %158 to ptr addrspace(1)
  %167 = getelementptr i8, ptr addrspace(1) %166, i64 864691128455135236
  store ptr addrspace(1) %167, ptr %13
  %168 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %168), !dbg !48
  store ptr addrspace(1) null, ptr %14
  %169 = load i64, ptr addrspace(1) %val
  store i64 %169, ptr %15
  %170 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !49
  %171 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 3
  %172 = load ptr addrspace(1), ptr addrspace(1) %171, align 8
  %173 = bitcast ptr addrspace(1) %172 to ptr addrspace(1)
  %174 = load i64, ptr %15
  %175 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %174), !dbg !50
  %176 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %173, i64 0, i64 0
  store ptr addrspace(1) %175, ptr addrspace(1) %176
  %177 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 1
  store i64 1, ptr addrspace(1) %177
  %178 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %179 = getelementptr i8, ptr addrspace(1) %178, i64 864691128455135236
  store ptr addrspace(1) %179, ptr %16
  %180 = load ptr addrspace(1), ptr %16
  call void @_Bb02ioprintln(ptr addrspace(1) %180), !dbg !51
  store ptr addrspace(1) null, ptr %17
  ret void
181:
  %182 = bitcast ptr %114 to ptr
  %183 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %182, i32 0, i32 3
  %184 = bitcast ptr %118 to ptr
  %185 = call i64 %184(ptr %183, i64 3), !dbg !37
  store i64 %185, ptr %12
  br label %188
186:
  %187 = call i64 %118(i64 3), !dbg !38
  store i64 %187, ptr %12
  br label %188
188:
  br label %157
189:
  %190 = bitcast ptr %114 to ptr
  %191 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %190, i32 0, i32 3
  %192 = load ptr, ptr %119
  %193 = call ptr addrspace(1) %192(ptr %118, ptr %152, i64 1, i1 1, ptr %191), !dbg !42
  %194 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %193), !dbg !43
  store i64 %194, ptr %12
  br label %200
195:
  %196 = addrspacecast ptr addrspace(1) null to ptr
  %197 = load ptr, ptr %119
  %198 = call ptr addrspace(1) %197(ptr %118, ptr %152, i64 1, i1 0, ptr %196), !dbg !44
  %199 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %198), !dbg !45
  store i64 %199, ptr %12
  br label %200
200:
  br label %157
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
  %a = alloca ptr addrspace(1)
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
  store ptr addrspace(1) %15, ptr %a
  %16 = load i64, ptr addrspace(1) %13
  store i64 %16, ptr %3
  %17 = load ptr addrspace(1), ptr %a
  %18 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %17, i64 72057594037927928)
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = bitcast ptr %19 to ptr
  %21 = getelementptr inbounds {ptr, ptr}, ptr %20, i32 0, i32 0
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {ptr, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr addrspace(1), ptr %a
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
  %34 = load ptr addrspace(1), ptr %a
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
  %43 = load ptr addrspace(1), ptr %a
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
  %a = alloca ptr addrspace(1)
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
  store ptr addrspace(1) %15, ptr %a
  %16 = load ptr addrspace(1), ptr %a
  %17 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %16, i64 72057594037927928)
  %18 = addrspacecast ptr addrspace(1) %17 to ptr
  %19 = bitcast ptr %18 to ptr
  %20 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 0
  %21 = load ptr, ptr %20
  %22 = getelementptr inbounds {ptr, ptr}, ptr %19, i32 0, i32 1
  %23 = load ptr, ptr %22
  %24 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %21, i32 0, i32 1
  %25 = load ptr addrspace(1), ptr %a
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
  %33 = load ptr addrspace(1), ptr %a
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
  %42 = load ptr addrspace(1), ptr %a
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
