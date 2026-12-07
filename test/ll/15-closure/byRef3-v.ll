@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_function_alloc_heap_capture()
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_function_alloc_closure_val(i32)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = call ptr addrspace(1) @_bal_function_alloc_heap_capture(), !dbg !11
  %a = bitcast ptr addrspace(1) %1 to ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %b = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %c = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %d = alloca i64
  %12 = alloca i64
  %13 = alloca i64
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca i64
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca i64
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca ptr addrspace(1)
  %25 = alloca i8
  %26 = load ptr, ptr @_bal_stack_guard
  %27 = icmp ult ptr %25, %26
  br i1 %27, label %57, label %28
28:
  store i64 5, ptr addrspace(1) %a
  %29 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !14
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %30, i32 0, i32 3
  %32 = getelementptr inbounds {ptr addrspace(1)}, ptr %31, i32 0, i32 0
  store ptr addrspace(1) %a, ptr %32
  %33 = bitcast ptr @_Bi04root0 to ptr
  %34 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %30, i32 0, i32 0
  store ptr %33, ptr %34
  %35 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %30, i32 0, i32 1
  store ptr @.anonFunction1, ptr %35
  %36 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %30, i32 0, i32 2
  store i64 1, ptr %36
  %37 = addrspacecast ptr %30 to ptr addrspace(1)
  %38 = getelementptr i8, ptr addrspace(1) %37, i64 648518346341351429
  store ptr addrspace(1) %38, ptr %2
  %39 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %39, ptr %f
  store i64 10, ptr addrspace(1) %a
  %40 = call ptr addrspace(1) @_bal_function_alloc_closure_val(i32 1), !dbg !15
  %41 = addrspacecast ptr addrspace(1) %40 to ptr
  %42 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %41, i32 0, i32 3
  %43 = getelementptr inbounds {ptr addrspace(1)}, ptr %42, i32 0, i32 0
  store ptr addrspace(1) %a, ptr %43
  %44 = bitcast ptr @_Bi04root0 to ptr
  %45 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %41, i32 0, i32 0
  store ptr %44, ptr %45
  %46 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %41, i32 0, i32 1
  store ptr @.anonFunction2, ptr %46
  %47 = getelementptr inbounds {ptr, ptr, i64, {ptr addrspace(1)}}, ptr %41, i32 0, i32 2
  store i64 1, ptr %47
  %48 = addrspacecast ptr %41 to ptr addrspace(1)
  %49 = getelementptr i8, ptr addrspace(1) %48, i64 648518346341351429
  store ptr addrspace(1) %49, ptr %3
  %50 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %50, ptr %f1
  %51 = load i64, ptr addrspace(1) %a
  store i64 %51, ptr %4
  %52 = load i64, ptr %4
  %53 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %52, i64 5)
  %54 = extractvalue {i64, i1} %53, 1
  br i1 %54, label %74, label %59
55:
  %56 = load ptr addrspace(1), ptr %24
  call void @_bal_panic(ptr addrspace(1) %56), !dbg !65
  unreachable
57:
  %58 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !12
  call void @_bal_panic(ptr addrspace(1) %58), !dbg !13
  unreachable
59:
  %60 = extractvalue {i64, i1} %53, 0
  store i64 %60, ptr %5
  %61 = load i64, ptr %5
  store i64 %61, ptr %b
  %62 = load ptr addrspace(1), ptr %f
  %63 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %62, i64 72057594037927928)
  %64 = addrspacecast ptr addrspace(1) %63 to ptr
  %65 = bitcast ptr %64 to ptr
  %66 = getelementptr inbounds {ptr, ptr}, ptr %65, i32 0, i32 0
  %67 = load ptr, ptr %66
  %68 = getelementptr inbounds {ptr, ptr}, ptr %65, i32 0, i32 1
  %69 = load ptr, ptr %68
  %70 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %67, i32 0, i32 1
  %71 = load ptr addrspace(1), ptr %f
  %72 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %71, i64 4)
  %73 = icmp ne ptr addrspace(1) %72, null
  br i1 %73, label %76, label %80
74:
  %75 = call ptr addrspace(1) @_bal_panic_construct(i64 3585), !dbg !12
  store ptr addrspace(1) %75, ptr %24
  br label %55
76:
  %77 = load ptr addrspace(1), ptr %f
  %78 = call i1 @_bal_function_is_closure(ptr addrspace(1) %77), !dbg !16
  %79 = call i1 @llvm.expect.i1(i1 %78, i1 0)
  br i1 %79, label %126, label %132
80:
  %81 = load i64, ptr %b
  %82 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %81), !dbg !19
  %83 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %82), !dbg !20
  %84 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !21
  %85 = getelementptr inbounds ptr addrspace(1), ptr %84, i64 0
  store ptr addrspace(1) %83, ptr %85
  %86 = load ptr addrspace(1), ptr %f
  %87 = call i1 @_bal_function_is_closure(ptr addrspace(1) %86), !dbg !22
  %88 = call i1 @llvm.expect.i1(i1 %87, i1 0)
  br i1 %88, label %136, label %142
89:
  %90 = load i64, ptr %6
  store i64 %90, ptr %c
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !27
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = load i64, ptr %c
  %96 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %95), !dbg !28
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %7
  %101 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !29
  store ptr addrspace(1) null, ptr %8
  %102 = load i64, ptr addrspace(1) %a
  store i64 %102, ptr %9
  %103 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !30
  %104 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %103, i64 0, i32 3
  %105 = load ptr addrspace(1), ptr addrspace(1) %104, align 8
  %106 = bitcast ptr addrspace(1) %105 to ptr addrspace(1)
  %107 = load i64, ptr %9
  %108 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %107), !dbg !31
  %109 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %106, i64 0, i64 0
  store ptr addrspace(1) %108, ptr addrspace(1) %109
  %110 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %103, i64 0, i32 1
  store i64 1, ptr addrspace(1) %110
  %111 = bitcast ptr addrspace(1) %103 to ptr addrspace(1)
  %112 = getelementptr i8, ptr addrspace(1) %111, i64 864691128455135236
  store ptr addrspace(1) %112, ptr %10
  %113 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %113), !dbg !32
  store ptr addrspace(1) null, ptr %11
  %114 = load ptr addrspace(1), ptr %f1
  %115 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %114, i64 72057594037927928)
  %116 = addrspacecast ptr addrspace(1) %115 to ptr
  %117 = bitcast ptr %116 to ptr
  %118 = getelementptr inbounds {ptr, ptr}, ptr %117, i32 0, i32 0
  %119 = load ptr, ptr %118
  %120 = getelementptr inbounds {ptr, ptr}, ptr %117, i32 0, i32 1
  %121 = load ptr, ptr %120
  %122 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %119, i32 0, i32 1
  %123 = load ptr addrspace(1), ptr %f1
  %124 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %123, i64 4)
  %125 = icmp ne ptr addrspace(1) %124, null
  br i1 %125, label %148, label %152
126:
  %127 = bitcast ptr %65 to ptr
  %128 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %127, i32 0, i32 3
  %129 = load i64, ptr %b
  %130 = bitcast ptr %69 to ptr
  %131 = call i64 %130(ptr %128, i64 %129), !dbg !17
  store i64 %131, ptr %6
  br label %135
132:
  %133 = load i64, ptr %b
  %134 = call i64 %69(i64 %133), !dbg !18
  store i64 %134, ptr %6
  br label %135
135:
  br label %89
136:
  %137 = bitcast ptr %65 to ptr
  %138 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %137, i32 0, i32 3
  %139 = load ptr, ptr %70
  %140 = call ptr addrspace(1) %139(ptr %69, ptr %84, i64 1, i1 1, ptr %138), !dbg !23
  %141 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %140), !dbg !24
  store i64 %141, ptr %6
  br label %147
142:
  %143 = addrspacecast ptr addrspace(1) null to ptr
  %144 = load ptr, ptr %70
  %145 = call ptr addrspace(1) %144(ptr %69, ptr %84, i64 1, i1 0, ptr %143), !dbg !25
  %146 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %145), !dbg !26
  store i64 %146, ptr %6
  br label %147
147:
  br label %89
148:
  %149 = load ptr addrspace(1), ptr %f1
  %150 = call i1 @_bal_function_is_closure(ptr addrspace(1) %149), !dbg !33
  %151 = call i1 @llvm.expect.i1(i1 %150, i1 0)
  br i1 %151, label %199, label %204
152:
  %153 = and i64 72057594037927935, 10
  %154 = or i64 2449958197289549824, %153
  %155 = getelementptr i8, ptr addrspace(1) null, i64 %154
  %156 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %155), !dbg !36
  %157 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !37
  %158 = getelementptr inbounds ptr addrspace(1), ptr %157, i64 0
  store ptr addrspace(1) %156, ptr %158
  %159 = load ptr addrspace(1), ptr %f1
  %160 = call i1 @_bal_function_is_closure(ptr addrspace(1) %159), !dbg !38
  %161 = call i1 @llvm.expect.i1(i1 %160, i1 0)
  br i1 %161, label %207, label %213
162:
  %163 = load i64, ptr %12
  store i64 %163, ptr %d
  %164 = load i64, ptr addrspace(1) %a
  store i64 %164, ptr %13
  %165 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !43
  %166 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %165, i64 0, i32 3
  %167 = load ptr addrspace(1), ptr addrspace(1) %166, align 8
  %168 = bitcast ptr addrspace(1) %167 to ptr addrspace(1)
  %169 = load i64, ptr %13
  %170 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %169), !dbg !44
  %171 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %168, i64 0, i64 0
  store ptr addrspace(1) %170, ptr addrspace(1) %171
  %172 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %165, i64 0, i32 1
  store i64 1, ptr addrspace(1) %172
  %173 = bitcast ptr addrspace(1) %165 to ptr addrspace(1)
  %174 = getelementptr i8, ptr addrspace(1) %173, i64 864691128455135236
  store ptr addrspace(1) %174, ptr %14
  %175 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %175), !dbg !45
  store ptr addrspace(1) null, ptr %15
  %176 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !46
  %177 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %176, i64 0, i32 3
  %178 = load ptr addrspace(1), ptr addrspace(1) %177, align 8
  %179 = bitcast ptr addrspace(1) %178 to ptr addrspace(1)
  %180 = load i64, ptr %d
  %181 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %180), !dbg !47
  %182 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %179, i64 0, i64 0
  store ptr addrspace(1) %181, ptr addrspace(1) %182
  %183 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %176, i64 0, i32 1
  store i64 1, ptr addrspace(1) %183
  %184 = bitcast ptr addrspace(1) %176 to ptr addrspace(1)
  %185 = getelementptr i8, ptr addrspace(1) %184, i64 864691128455135236
  store ptr addrspace(1) %185, ptr %16
  %186 = load ptr addrspace(1), ptr %16
  call void @_Bb02ioprintln(ptr addrspace(1) %186), !dbg !48
  store ptr addrspace(1) null, ptr %17
  %187 = load ptr addrspace(1), ptr %f
  %188 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %187, i64 72057594037927928)
  %189 = addrspacecast ptr addrspace(1) %188 to ptr
  %190 = bitcast ptr %189 to ptr
  %191 = getelementptr inbounds {ptr, ptr}, ptr %190, i32 0, i32 0
  %192 = load ptr, ptr %191
  %193 = getelementptr inbounds {ptr, ptr}, ptr %190, i32 0, i32 1
  %194 = load ptr, ptr %193
  %195 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %192, i32 0, i32 1
  %196 = load ptr addrspace(1), ptr %f
  %197 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %196, i64 4)
  %198 = icmp ne ptr addrspace(1) %197, null
  br i1 %198, label %219, label %223
199:
  %200 = bitcast ptr %117 to ptr
  %201 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %200, i32 0, i32 3
  %202 = bitcast ptr %121 to ptr
  %203 = call i64 %202(ptr %201, i64 10), !dbg !34
  store i64 %203, ptr %12
  br label %206
204:
  %205 = call i64 %121(i64 10), !dbg !35
  store i64 %205, ptr %12
  br label %206
206:
  br label %162
207:
  %208 = bitcast ptr %117 to ptr
  %209 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %208, i32 0, i32 3
  %210 = load ptr, ptr %122
  %211 = call ptr addrspace(1) %210(ptr %121, ptr %157, i64 1, i1 1, ptr %209), !dbg !39
  %212 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %211), !dbg !40
  store i64 %212, ptr %12
  br label %218
213:
  %214 = addrspacecast ptr addrspace(1) null to ptr
  %215 = load ptr, ptr %122
  %216 = call ptr addrspace(1) %215(ptr %121, ptr %157, i64 1, i1 0, ptr %214), !dbg !41
  %217 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %216), !dbg !42
  store i64 %217, ptr %12
  br label %218
218:
  br label %162
219:
  %220 = load ptr addrspace(1), ptr %f
  %221 = call i1 @_bal_function_is_closure(ptr addrspace(1) %220), !dbg !49
  %222 = call i1 @llvm.expect.i1(i1 %221, i1 0)
  br i1 %222, label %257, label %262
223:
  %224 = and i64 72057594037927935, 6
  %225 = or i64 2449958197289549824, %224
  %226 = getelementptr i8, ptr addrspace(1) null, i64 %225
  %227 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %226), !dbg !52
  %228 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !53
  %229 = getelementptr inbounds ptr addrspace(1), ptr %228, i64 0
  store ptr addrspace(1) %227, ptr %229
  %230 = load ptr addrspace(1), ptr %f
  %231 = call i1 @_bal_function_is_closure(ptr addrspace(1) %230), !dbg !54
  %232 = call i1 @llvm.expect.i1(i1 %231, i1 0)
  br i1 %232, label %265, label %271
233:
  %234 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !59
  %235 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %234, i64 0, i32 3
  %236 = load ptr addrspace(1), ptr addrspace(1) %235, align 8
  %237 = bitcast ptr addrspace(1) %236 to ptr addrspace(1)
  %238 = load i64, ptr %18
  %239 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %238), !dbg !60
  %240 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %237, i64 0, i64 0
  store ptr addrspace(1) %239, ptr addrspace(1) %240
  %241 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %234, i64 0, i32 1
  store i64 1, ptr addrspace(1) %241
  %242 = bitcast ptr addrspace(1) %234 to ptr addrspace(1)
  %243 = getelementptr i8, ptr addrspace(1) %242, i64 864691128455135236
  store ptr addrspace(1) %243, ptr %19
  %244 = load ptr addrspace(1), ptr %19
  call void @_Bb02ioprintln(ptr addrspace(1) %244), !dbg !61
  store ptr addrspace(1) null, ptr %20
  %245 = load i64, ptr addrspace(1) %a
  store i64 %245, ptr %21
  %246 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !62
  %247 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %246, i64 0, i32 3
  %248 = load ptr addrspace(1), ptr addrspace(1) %247, align 8
  %249 = bitcast ptr addrspace(1) %248 to ptr addrspace(1)
  %250 = load i64, ptr %21
  %251 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %250), !dbg !63
  %252 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %249, i64 0, i64 0
  store ptr addrspace(1) %251, ptr addrspace(1) %252
  %253 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %246, i64 0, i32 1
  store i64 1, ptr addrspace(1) %253
  %254 = bitcast ptr addrspace(1) %246 to ptr addrspace(1)
  %255 = getelementptr i8, ptr addrspace(1) %254, i64 864691128455135236
  store ptr addrspace(1) %255, ptr %22
  %256 = load ptr addrspace(1), ptr %22
  call void @_Bb02ioprintln(ptr addrspace(1) %256), !dbg !64
  store ptr addrspace(1) null, ptr %23
  ret void
257:
  %258 = bitcast ptr %190 to ptr
  %259 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %258, i32 0, i32 3
  %260 = bitcast ptr %194 to ptr
  %261 = call i64 %260(ptr %259, i64 6), !dbg !50
  store i64 %261, ptr %18
  br label %264
262:
  %263 = call i64 %194(i64 6), !dbg !51
  store i64 %263, ptr %18
  br label %264
264:
  br label %233
265:
  %266 = bitcast ptr %190 to ptr
  %267 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %266, i32 0, i32 3
  %268 = load ptr, ptr %195
  %269 = call ptr addrspace(1) %268(ptr %194, ptr %228, i64 1, i1 1, ptr %267), !dbg !55
  %270 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %269), !dbg !56
  store i64 %270, ptr %18
  br label %276
271:
  %272 = addrspacecast ptr addrspace(1) null to ptr
  %273 = load ptr, ptr %195
  %274 = call ptr addrspace(1) %273(ptr %194, ptr %228, i64 1, i1 0, ptr %272), !dbg !57
  %275 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %274), !dbg !58
  store i64 %275, ptr %18
  br label %276
276:
  br label %233
}
define internal i64 @.anonFunction1(ptr addrspace(1) %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %18, label %10
10:
  store i64 %1, ptr %x
  %11 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  %13 = load i64, ptr addrspace(1) %12
  %14 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 1)
  %15 = extractvalue {i64, i1} %14, 1
  br i1 %15, label %28, label %20
16:
  %17 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !68
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !66
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !67
  unreachable
20:
  %21 = extractvalue {i64, i1} %14, 0
  store i64 %21, ptr %3
  %22 = load i64, ptr %3
  store i64 %22, ptr addrspace(1) %12
  %23 = load i64, ptr addrspace(1) %12
  store i64 %23, ptr %4
  %24 = load i64, ptr %x
  %25 = load i64, ptr %4
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %24, i64 %25)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %33, label %30
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 1537), !dbg !66
  store ptr addrspace(1) %29, ptr %6
  br label %16
30:
  %31 = extractvalue {i64, i1} %26, 0
  store i64 %31, ptr %5
  %32 = load i64, ptr %5
  ret i64 %32
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 1793), !dbg !66
  store ptr addrspace(1) %34, ptr %6
  br label %16
}
define internal i64 @.anonFunction2(ptr addrspace(1) %0, i64 %1) !dbg !9 {
  %x = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i8
  %8 = load ptr, ptr @_bal_stack_guard
  %9 = icmp ult ptr %7, %8
  br i1 %9, label %18, label %10
10:
  store i64 %1, ptr %x
  %11 = getelementptr {ptr addrspace(1)}, ptr addrspace(1) %0, i32 0, i32 0
  %12 = load ptr addrspace(1), ptr addrspace(1) %11
  %13 = load i64, ptr addrspace(1) %12
  %14 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %13, i64 2)
  %15 = extractvalue {i64, i1} %14, 1
  br i1 %15, label %28, label %20
16:
  %17 = load ptr addrspace(1), ptr %6
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !71
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !69
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !70
  unreachable
20:
  %21 = extractvalue {i64, i1} %14, 0
  store i64 %21, ptr %3
  %22 = load i64, ptr %3
  store i64 %22, ptr addrspace(1) %12
  %23 = load i64, ptr addrspace(1) %12
  store i64 %23, ptr %4
  %24 = load i64, ptr %x
  %25 = load i64, ptr %4
  %26 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %24, i64 %25)
  %27 = extractvalue {i64, i1} %26, 1
  br i1 %27, label %33, label %30
28:
  %29 = call ptr addrspace(1) @_bal_panic_construct(i64 2817), !dbg !69
  store ptr addrspace(1) %29, ptr %6
  br label %16
30:
  %31 = extractvalue {i64, i1} %26, 0
  store i64 %31, ptr %5
  %32 = load i64, ptr %5
  ret i64 %32
33:
  %34 = call ptr addrspace(1) @_bal_panic_construct(i64 3073), !dbg !69
  store ptr addrspace(1) %34, ptr %6
  br label %16
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-closure/byRef3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:".anonFunction1", linkageName:".anonFunction1", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 3, column: 16, scope: !5)
!12 = !DILocation(line: 0, column: 0, scope: !5)
!13 = !DILocation(line: 3, column: 16, scope: !5)
!14 = !DILocation(line: 5, column: 10, scope: !5)
!15 = !DILocation(line: 10, column: 11, scope: !5)
!16 = !DILocation(line: 15, column: 12, scope: !5)
!17 = !DILocation(line: 15, column: 12, scope: !5)
!18 = !DILocation(line: 15, column: 12, scope: !5)
!19 = !DILocation(line: 15, column: 12, scope: !5)
!20 = !DILocation(line: 15, column: 12, scope: !5)
!21 = !DILocation(line: 15, column: 12, scope: !5)
!22 = !DILocation(line: 15, column: 12, scope: !5)
!23 = !DILocation(line: 15, column: 12, scope: !5)
!24 = !DILocation(line: 15, column: 12, scope: !5)
!25 = !DILocation(line: 15, column: 12, scope: !5)
!26 = !DILocation(line: 15, column: 12, scope: !5)
!27 = !DILocation(line: 16, column: 15, scope: !5)
!28 = !DILocation(line: 16, column: 15, scope: !5)
!29 = !DILocation(line: 16, column: 4, scope: !5)
!30 = !DILocation(line: 17, column: 15, scope: !5)
!31 = !DILocation(line: 17, column: 15, scope: !5)
!32 = !DILocation(line: 17, column: 4, scope: !5)
!33 = !DILocation(line: 18, column: 12, scope: !5)
!34 = !DILocation(line: 18, column: 12, scope: !5)
!35 = !DILocation(line: 18, column: 12, scope: !5)
!36 = !DILocation(line: 18, column: 12, scope: !5)
!37 = !DILocation(line: 18, column: 12, scope: !5)
!38 = !DILocation(line: 18, column: 12, scope: !5)
!39 = !DILocation(line: 18, column: 12, scope: !5)
!40 = !DILocation(line: 18, column: 12, scope: !5)
!41 = !DILocation(line: 18, column: 12, scope: !5)
!42 = !DILocation(line: 18, column: 12, scope: !5)
!43 = !DILocation(line: 19, column: 15, scope: !5)
!44 = !DILocation(line: 19, column: 15, scope: !5)
!45 = !DILocation(line: 19, column: 4, scope: !5)
!46 = !DILocation(line: 20, column: 15, scope: !5)
!47 = !DILocation(line: 20, column: 15, scope: !5)
!48 = !DILocation(line: 20, column: 4, scope: !5)
!49 = !DILocation(line: 21, column: 15, scope: !5)
!50 = !DILocation(line: 21, column: 15, scope: !5)
!51 = !DILocation(line: 21, column: 15, scope: !5)
!52 = !DILocation(line: 21, column: 15, scope: !5)
!53 = !DILocation(line: 21, column: 15, scope: !5)
!54 = !DILocation(line: 21, column: 15, scope: !5)
!55 = !DILocation(line: 21, column: 15, scope: !5)
!56 = !DILocation(line: 21, column: 15, scope: !5)
!57 = !DILocation(line: 21, column: 15, scope: !5)
!58 = !DILocation(line: 21, column: 15, scope: !5)
!59 = !DILocation(line: 21, column: 15, scope: !5)
!60 = !DILocation(line: 21, column: 15, scope: !5)
!61 = !DILocation(line: 21, column: 4, scope: !5)
!62 = !DILocation(line: 22, column: 15, scope: !5)
!63 = !DILocation(line: 22, column: 15, scope: !5)
!64 = !DILocation(line: 22, column: 4, scope: !5)
!65 = !DILocation(line: 23, column: 0, scope: !5)
!66 = !DILocation(line: 0, column: 0, scope: !7)
!67 = !DILocation(line: 5, column: 10, scope: !7)
!68 = !DILocation(line: 8, column: 4, scope: !7)
!69 = !DILocation(line: 0, column: 0, scope: !9)
!70 = !DILocation(line: 10, column: 11, scope: !9)
!71 = !DILocation(line: 13, column: 4, scope: !9)
