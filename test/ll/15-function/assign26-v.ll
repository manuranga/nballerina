@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
@_Bi04root3 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_foobar}, align 8
@_Bi04root4 = external constant {i32}
@.func3 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root4, ptr @_B_barbaz}, align 8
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
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %f1 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca i8
  %20 = load ptr, ptr @_bal_stack_guard
  %21 = icmp ult ptr %19, %20
  br i1 %21, label %36, label %22
22:
  %23 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !17
  store ptr addrspace(1) %23, ptr %f
  %24 = load ptr addrspace(1), ptr %f
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 72057594037927928)
  %26 = addrspacecast ptr addrspace(1) %25 to ptr
  %27 = bitcast ptr %26 to ptr
  %28 = getelementptr inbounds {ptr, ptr}, ptr %27, i32 0, i32 0
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {ptr, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr, ptr %30
  %32 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %29, i32 0, i32 1
  %33 = load ptr addrspace(1), ptr %f
  %34 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %33, i64 4)
  %35 = icmp ne ptr addrspace(1) %34, null
  br i1 %35, label %38, label %42
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !16
  unreachable
38:
  %39 = load ptr addrspace(1), ptr %f
  %40 = call i1 @_bal_function_is_closure(ptr addrspace(1) %39), !dbg !18
  %41 = call i1 @llvm.expect.i1(i1 %40, i1 0)
  br i1 %41, label %76, label %81
42:
  %43 = and i64 72057594037927935, 1
  %44 = or i64 2449958197289549824, %43
  %45 = getelementptr i8, ptr addrspace(1) null, i64 %44
  %46 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %45), !dbg !21
  %47 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !22
  %48 = getelementptr inbounds ptr addrspace(1), ptr %47, i64 0
  store ptr addrspace(1) %46, ptr %48
  %49 = load ptr addrspace(1), ptr %f
  %50 = call i1 @_bal_function_is_closure(ptr addrspace(1) %49), !dbg !23
  %51 = call i1 @llvm.expect.i1(i1 %50, i1 0)
  br i1 %51, label %84, label %89
52:
  %53 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !26
  %54 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %53, i64 0, i32 3
  %55 = load ptr addrspace(1), ptr addrspace(1) %54, align 8
  %56 = bitcast ptr addrspace(1) %55 to ptr addrspace(1)
  %57 = load ptr addrspace(1), ptr %1
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %56, i64 0, i64 0
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %53, i64 0, i32 1
  store i64 1, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %2
  %62 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %62), !dbg !27
  store ptr addrspace(1) null, ptr %3
  %63 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !28
  store ptr addrspace(1) %63, ptr %f
  %64 = load ptr addrspace(1), ptr %f
  %65 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 72057594037927928)
  %66 = addrspacecast ptr addrspace(1) %65 to ptr
  %67 = bitcast ptr %66 to ptr
  %68 = getelementptr inbounds {ptr, ptr}, ptr %67, i32 0, i32 0
  %69 = load ptr, ptr %68
  %70 = getelementptr inbounds {ptr, ptr}, ptr %67, i32 0, i32 1
  %71 = load ptr, ptr %70
  %72 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %69, i32 0, i32 1
  %73 = load ptr addrspace(1), ptr %f
  %74 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %73, i64 4)
  %75 = icmp ne ptr addrspace(1) %74, null
  br i1 %75, label %94, label %98
76:
  %77 = bitcast ptr %27 to ptr
  %78 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %77, i32 0, i32 3
  %79 = bitcast ptr %31 to ptr
  %80 = call ptr addrspace(1) %79(ptr %78, i64 1), !dbg !19
  store ptr addrspace(1) %80, ptr %1
  br label %83
81:
  %82 = call ptr addrspace(1) %31(i64 1), !dbg !20
  store ptr addrspace(1) %82, ptr %1
  br label %83
83:
  br label %52
84:
  %85 = bitcast ptr %27 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %32
  %88 = call ptr addrspace(1) %87(ptr %31, ptr %47, i64 1, i1 1, ptr %86), !dbg !24
  store ptr addrspace(1) %88, ptr %1
  br label %93
89:
  %90 = addrspacecast ptr addrspace(1) null to ptr
  %91 = load ptr, ptr %32
  %92 = call ptr addrspace(1) %91(ptr %31, ptr %47, i64 1, i1 0, ptr %90), !dbg !25
  store ptr addrspace(1) %92, ptr %1
  br label %93
93:
  br label %52
94:
  %95 = load ptr addrspace(1), ptr %f
  %96 = call i1 @_bal_function_is_closure(ptr addrspace(1) %95), !dbg !29
  %97 = call i1 @llvm.expect.i1(i1 %96, i1 0)
  br i1 %97, label %131, label %136
98:
  %99 = and i64 72057594037927935, 1
  %100 = or i64 2449958197289549824, %99
  %101 = getelementptr i8, ptr addrspace(1) null, i64 %100
  %102 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %101), !dbg !32
  %103 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !33
  %104 = getelementptr inbounds ptr addrspace(1), ptr %103, i64 0
  store ptr addrspace(1) %102, ptr %104
  %105 = load ptr addrspace(1), ptr %f
  %106 = call i1 @_bal_function_is_closure(ptr addrspace(1) %105), !dbg !34
  %107 = call i1 @llvm.expect.i1(i1 %106, i1 0)
  br i1 %107, label %139, label %144
108:
  %109 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !37
  %110 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %109, i64 0, i32 3
  %111 = load ptr addrspace(1), ptr addrspace(1) %110, align 8
  %112 = bitcast ptr addrspace(1) %111 to ptr addrspace(1)
  %113 = load ptr addrspace(1), ptr %4
  %114 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %112, i64 0, i64 0
  store ptr addrspace(1) %113, ptr addrspace(1) %114
  %115 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %109, i64 0, i32 1
  store i64 1, ptr addrspace(1) %115
  %116 = bitcast ptr addrspace(1) %109 to ptr addrspace(1)
  %117 = getelementptr i8, ptr addrspace(1) %116, i64 864691128455135236
  store ptr addrspace(1) %117, ptr %5
  %118 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %118), !dbg !38
  store ptr addrspace(1) null, ptr %6
  %119 = load ptr addrspace(1), ptr %f
  %120 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %119, i64 72057594037927928)
  %121 = addrspacecast ptr addrspace(1) %120 to ptr
  %122 = bitcast ptr %121 to ptr
  %123 = getelementptr inbounds {ptr, ptr}, ptr %122, i32 0, i32 0
  %124 = load ptr, ptr %123
  %125 = getelementptr inbounds {ptr, ptr}, ptr %122, i32 0, i32 1
  %126 = load ptr, ptr %125
  %127 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %124, i32 0, i32 1
  %128 = load ptr addrspace(1), ptr %f
  %129 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %128, i64 4)
  %130 = icmp ne ptr addrspace(1) %129, null
  br i1 %130, label %149, label %153
131:
  %132 = bitcast ptr %67 to ptr
  %133 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %132, i32 0, i32 3
  %134 = bitcast ptr %71 to ptr
  %135 = call ptr addrspace(1) %134(ptr %133, i64 1), !dbg !30
  store ptr addrspace(1) %135, ptr %4
  br label %138
136:
  %137 = call ptr addrspace(1) %71(i64 1), !dbg !31
  store ptr addrspace(1) %137, ptr %4
  br label %138
138:
  br label %108
139:
  %140 = bitcast ptr %67 to ptr
  %141 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %140, i32 0, i32 3
  %142 = load ptr, ptr %72
  %143 = call ptr addrspace(1) %142(ptr %71, ptr %103, i64 1, i1 1, ptr %141), !dbg !35
  store ptr addrspace(1) %143, ptr %4
  br label %148
144:
  %145 = addrspacecast ptr addrspace(1) null to ptr
  %146 = load ptr, ptr %72
  %147 = call ptr addrspace(1) %146(ptr %71, ptr %103, i64 1, i1 0, ptr %145), !dbg !36
  store ptr addrspace(1) %147, ptr %4
  br label %148
148:
  br label %108
149:
  %150 = load ptr addrspace(1), ptr %f
  %151 = call i1 @_bal_function_is_closure(ptr addrspace(1) %150), !dbg !39
  %152 = call i1 @llvm.expect.i1(i1 %151, i1 0)
  br i1 %152, label %187, label %192
153:
  %154 = and i64 72057594037927935, -1
  %155 = or i64 2449958197289549824, %154
  %156 = getelementptr i8, ptr addrspace(1) null, i64 %155
  %157 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %156), !dbg !42
  %158 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !43
  %159 = getelementptr inbounds ptr addrspace(1), ptr %158, i64 0
  store ptr addrspace(1) %157, ptr %159
  %160 = load ptr addrspace(1), ptr %f
  %161 = call i1 @_bal_function_is_closure(ptr addrspace(1) %160), !dbg !44
  %162 = call i1 @llvm.expect.i1(i1 %161, i1 0)
  br i1 %162, label %195, label %200
163:
  %164 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !47
  %165 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %164, i64 0, i32 3
  %166 = load ptr addrspace(1), ptr addrspace(1) %165, align 8
  %167 = bitcast ptr addrspace(1) %166 to ptr addrspace(1)
  %168 = load ptr addrspace(1), ptr %7
  %169 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %167, i64 0, i64 0
  store ptr addrspace(1) %168, ptr addrspace(1) %169
  %170 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %164, i64 0, i32 1
  store i64 1, ptr addrspace(1) %170
  %171 = bitcast ptr addrspace(1) %164 to ptr addrspace(1)
  %172 = getelementptr i8, ptr addrspace(1) %171, i64 864691128455135236
  store ptr addrspace(1) %172, ptr %8
  %173 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %173), !dbg !48
  store ptr addrspace(1) null, ptr %9
  %174 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !49
  store ptr addrspace(1) %174, ptr %f1
  %175 = load ptr addrspace(1), ptr %f1
  %176 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %175, i64 72057594037927928)
  %177 = addrspacecast ptr addrspace(1) %176 to ptr
  %178 = bitcast ptr %177 to ptr
  %179 = getelementptr inbounds {ptr, ptr}, ptr %178, i32 0, i32 0
  %180 = load ptr, ptr %179
  %181 = getelementptr inbounds {ptr, ptr}, ptr %178, i32 0, i32 1
  %182 = load ptr, ptr %181
  %183 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %180, i32 0, i32 1
  %184 = load ptr addrspace(1), ptr %f1
  %185 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %184, i64 4)
  %186 = icmp ne ptr addrspace(1) %185, null
  br i1 %186, label %205, label %209
187:
  %188 = bitcast ptr %122 to ptr
  %189 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %188, i32 0, i32 3
  %190 = bitcast ptr %126 to ptr
  %191 = call ptr addrspace(1) %190(ptr %189, i64 -1), !dbg !40
  store ptr addrspace(1) %191, ptr %7
  br label %194
192:
  %193 = call ptr addrspace(1) %126(i64 -1), !dbg !41
  store ptr addrspace(1) %193, ptr %7
  br label %194
194:
  br label %163
195:
  %196 = bitcast ptr %122 to ptr
  %197 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %196, i32 0, i32 3
  %198 = load ptr, ptr %127
  %199 = call ptr addrspace(1) %198(ptr %126, ptr %158, i64 1, i1 1, ptr %197), !dbg !45
  store ptr addrspace(1) %199, ptr %7
  br label %204
200:
  %201 = addrspacecast ptr addrspace(1) null to ptr
  %202 = load ptr, ptr %127
  %203 = call ptr addrspace(1) %202(ptr %126, ptr %158, i64 1, i1 0, ptr %201), !dbg !46
  store ptr addrspace(1) %203, ptr %7
  br label %204
204:
  br label %163
205:
  %206 = load ptr addrspace(1), ptr %f1
  %207 = call i1 @_bal_function_is_closure(ptr addrspace(1) %206), !dbg !50
  %208 = call i1 @llvm.expect.i1(i1 %207, i1 0)
  br i1 %208, label %243, label %248
209:
  %210 = and i64 72057594037927935, 1
  %211 = or i64 2449958197289549824, %210
  %212 = getelementptr i8, ptr addrspace(1) null, i64 %211
  %213 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %212), !dbg !53
  %214 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !54
  %215 = getelementptr inbounds ptr addrspace(1), ptr %214, i64 0
  store ptr addrspace(1) %213, ptr %215
  %216 = load ptr addrspace(1), ptr %f1
  %217 = call i1 @_bal_function_is_closure(ptr addrspace(1) %216), !dbg !55
  %218 = call i1 @llvm.expect.i1(i1 %217, i1 0)
  br i1 %218, label %251, label %256
219:
  %220 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !58
  %221 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %220, i64 0, i32 3
  %222 = load ptr addrspace(1), ptr addrspace(1) %221, align 8
  %223 = bitcast ptr addrspace(1) %222 to ptr addrspace(1)
  %224 = load ptr addrspace(1), ptr %10
  %225 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %223, i64 0, i64 0
  store ptr addrspace(1) %224, ptr addrspace(1) %225
  %226 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %220, i64 0, i32 1
  store i64 1, ptr addrspace(1) %226
  %227 = bitcast ptr addrspace(1) %220 to ptr addrspace(1)
  %228 = getelementptr i8, ptr addrspace(1) %227, i64 864691128455135236
  store ptr addrspace(1) %228, ptr %11
  %229 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %229), !dbg !59
  store ptr addrspace(1) null, ptr %12
  %230 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func3 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !60
  store ptr addrspace(1) %230, ptr %f1
  %231 = load ptr addrspace(1), ptr %f1
  %232 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %231, i64 72057594037927928)
  %233 = addrspacecast ptr addrspace(1) %232 to ptr
  %234 = bitcast ptr %233 to ptr
  %235 = getelementptr inbounds {ptr, ptr}, ptr %234, i32 0, i32 0
  %236 = load ptr, ptr %235
  %237 = getelementptr inbounds {ptr, ptr}, ptr %234, i32 0, i32 1
  %238 = load ptr, ptr %237
  %239 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %236, i32 0, i32 1
  %240 = load ptr addrspace(1), ptr %f1
  %241 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %240, i64 4)
  %242 = icmp ne ptr addrspace(1) %241, null
  br i1 %242, label %261, label %265
243:
  %244 = bitcast ptr %178 to ptr
  %245 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %244, i32 0, i32 3
  %246 = bitcast ptr %182 to ptr
  %247 = call ptr addrspace(1) %246(ptr %245, i64 1), !dbg !51
  store ptr addrspace(1) %247, ptr %10
  br label %250
248:
  %249 = call ptr addrspace(1) %182(i64 1), !dbg !52
  store ptr addrspace(1) %249, ptr %10
  br label %250
250:
  br label %219
251:
  %252 = bitcast ptr %178 to ptr
  %253 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %252, i32 0, i32 3
  %254 = load ptr, ptr %183
  %255 = call ptr addrspace(1) %254(ptr %182, ptr %214, i64 1, i1 1, ptr %253), !dbg !56
  store ptr addrspace(1) %255, ptr %10
  br label %260
256:
  %257 = addrspacecast ptr addrspace(1) null to ptr
  %258 = load ptr, ptr %183
  %259 = call ptr addrspace(1) %258(ptr %182, ptr %214, i64 1, i1 0, ptr %257), !dbg !57
  store ptr addrspace(1) %259, ptr %10
  br label %260
260:
  br label %219
261:
  %262 = load ptr addrspace(1), ptr %f1
  %263 = call i1 @_bal_function_is_closure(ptr addrspace(1) %262), !dbg !61
  %264 = call i1 @llvm.expect.i1(i1 %263, i1 0)
  br i1 %264, label %298, label %303
265:
  %266 = and i64 72057594037927935, 1
  %267 = or i64 2449958197289549824, %266
  %268 = getelementptr i8, ptr addrspace(1) null, i64 %267
  %269 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %268), !dbg !64
  %270 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !65
  %271 = getelementptr inbounds ptr addrspace(1), ptr %270, i64 0
  store ptr addrspace(1) %269, ptr %271
  %272 = load ptr addrspace(1), ptr %f1
  %273 = call i1 @_bal_function_is_closure(ptr addrspace(1) %272), !dbg !66
  %274 = call i1 @llvm.expect.i1(i1 %273, i1 0)
  br i1 %274, label %306, label %311
275:
  %276 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !69
  %277 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %276, i64 0, i32 3
  %278 = load ptr addrspace(1), ptr addrspace(1) %277, align 8
  %279 = bitcast ptr addrspace(1) %278 to ptr addrspace(1)
  %280 = load ptr addrspace(1), ptr %13
  %281 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %279, i64 0, i64 0
  store ptr addrspace(1) %280, ptr addrspace(1) %281
  %282 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %276, i64 0, i32 1
  store i64 1, ptr addrspace(1) %282
  %283 = bitcast ptr addrspace(1) %276 to ptr addrspace(1)
  %284 = getelementptr i8, ptr addrspace(1) %283, i64 864691128455135236
  store ptr addrspace(1) %284, ptr %14
  %285 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %285), !dbg !70
  store ptr addrspace(1) null, ptr %15
  %286 = load ptr addrspace(1), ptr %f1
  %287 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %286, i64 72057594037927928)
  %288 = addrspacecast ptr addrspace(1) %287 to ptr
  %289 = bitcast ptr %288 to ptr
  %290 = getelementptr inbounds {ptr, ptr}, ptr %289, i32 0, i32 0
  %291 = load ptr, ptr %290
  %292 = getelementptr inbounds {ptr, ptr}, ptr %289, i32 0, i32 1
  %293 = load ptr, ptr %292
  %294 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %291, i32 0, i32 1
  %295 = load ptr addrspace(1), ptr %f1
  %296 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %295, i64 4)
  %297 = icmp ne ptr addrspace(1) %296, null
  br i1 %297, label %316, label %320
298:
  %299 = bitcast ptr %234 to ptr
  %300 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %299, i32 0, i32 3
  %301 = bitcast ptr %238 to ptr
  %302 = call ptr addrspace(1) %301(ptr %300, i64 1), !dbg !62
  store ptr addrspace(1) %302, ptr %13
  br label %305
303:
  %304 = call ptr addrspace(1) %238(i64 1), !dbg !63
  store ptr addrspace(1) %304, ptr %13
  br label %305
305:
  br label %275
306:
  %307 = bitcast ptr %234 to ptr
  %308 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %307, i32 0, i32 3
  %309 = load ptr, ptr %239
  %310 = call ptr addrspace(1) %309(ptr %238, ptr %270, i64 1, i1 1, ptr %308), !dbg !67
  store ptr addrspace(1) %310, ptr %13
  br label %315
311:
  %312 = addrspacecast ptr addrspace(1) null to ptr
  %313 = load ptr, ptr %239
  %314 = call ptr addrspace(1) %313(ptr %238, ptr %270, i64 1, i1 0, ptr %312), !dbg !68
  store ptr addrspace(1) %314, ptr %13
  br label %315
315:
  br label %275
316:
  %317 = load ptr addrspace(1), ptr %f1
  %318 = call i1 @_bal_function_is_closure(ptr addrspace(1) %317), !dbg !71
  %319 = call i1 @llvm.expect.i1(i1 %318, i1 0)
  br i1 %319, label %341, label %346
320:
  %321 = and i64 72057594037927935, -1
  %322 = or i64 2449958197289549824, %321
  %323 = getelementptr i8, ptr addrspace(1) null, i64 %322
  %324 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %323), !dbg !74
  %325 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !75
  %326 = getelementptr inbounds ptr addrspace(1), ptr %325, i64 0
  store ptr addrspace(1) %324, ptr %326
  %327 = load ptr addrspace(1), ptr %f1
  %328 = call i1 @_bal_function_is_closure(ptr addrspace(1) %327), !dbg !76
  %329 = call i1 @llvm.expect.i1(i1 %328, i1 0)
  br i1 %329, label %349, label %354
330:
  %331 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !79
  %332 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %331, i64 0, i32 3
  %333 = load ptr addrspace(1), ptr addrspace(1) %332, align 8
  %334 = bitcast ptr addrspace(1) %333 to ptr addrspace(1)
  %335 = load ptr addrspace(1), ptr %16
  %336 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %334, i64 0, i64 0
  store ptr addrspace(1) %335, ptr addrspace(1) %336
  %337 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %331, i64 0, i32 1
  store i64 1, ptr addrspace(1) %337
  %338 = bitcast ptr addrspace(1) %331 to ptr addrspace(1)
  %339 = getelementptr i8, ptr addrspace(1) %338, i64 864691128455135236
  store ptr addrspace(1) %339, ptr %17
  %340 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %340), !dbg !80
  store ptr addrspace(1) null, ptr %18
  ret void
341:
  %342 = bitcast ptr %289 to ptr
  %343 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %342, i32 0, i32 3
  %344 = bitcast ptr %293 to ptr
  %345 = call ptr addrspace(1) %344(ptr %343, i64 -1), !dbg !72
  store ptr addrspace(1) %345, ptr %16
  br label %348
346:
  %347 = call ptr addrspace(1) %293(i64 -1), !dbg !73
  store ptr addrspace(1) %347, ptr %16
  br label %348
348:
  br label %330
349:
  %350 = bitcast ptr %289 to ptr
  %351 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %350, i32 0, i32 3
  %352 = load ptr, ptr %294
  %353 = call ptr addrspace(1) %352(ptr %293, ptr %325, i64 1, i1 1, ptr %351), !dbg !77
  store ptr addrspace(1) %353, ptr %16
  br label %358
354:
  %355 = addrspacecast ptr addrspace(1) null to ptr
  %356 = load ptr, ptr %294
  %357 = call ptr addrspace(1) %356(ptr %293, ptr %325, i64 1, i1 0, ptr %355), !dbg !78
  store ptr addrspace(1) %357, ptr %16
  br label %358
358:
  br label %330
}
define internal i64 @_B_foo(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %7, label %5
5:
  store i64 %0, ptr %a
  %6 = load i64, ptr %a
  ret i64 %6
7:
  %8 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !81
  call void @_bal_panic(ptr addrspace(1) %8), !dbg !82
  unreachable
}
define internal ptr addrspace(1) @_B_bar(i64 %0) !dbg !9 {
  %a = alloca i64
  %2 = alloca i1
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %17, label %6
6:
  store i64 %0, ptr %a
  %7 = load i64, ptr %a
  %8 = icmp slt i64 %7, 0
  store i1 %8, ptr %2
  %9 = load i1, ptr %2
  br i1 %9, label %10, label %13
10:
  %11 = load i64, ptr %a
  %12 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %11), !dbg !85
  ret ptr addrspace(1) %12
13:
  %14 = zext i1 1 to i64
  %15 = or i64 %14, 72057594037927936
  %16 = getelementptr i8, ptr addrspace(1) null, i64 %15
  ret ptr addrspace(1) %16
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !83
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !84
  unreachable
}
define internal i64 @_B_foobar(i64 %0) !dbg !11 {
  %a = alloca i64
  %a.1 = alloca i64
  %a.2 = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %15, label %5
5:
  store i64 %0, ptr %a
  %6 = load i64, ptr %a
  %7 = icmp sle i64 0, %6
  %8 = icmp sge i64 255, %6
  %9 = and i1 %7, %8
  br i1 %9, label %10, label %13
10:
  %11 = load i64, ptr %a
  store i64 %11, ptr %a.1
  %12 = load i64, ptr %a.1
  ret i64 %12
13:
  %14 = load i64, ptr %a
  store i64 %14, ptr %a.2
  ret i64 0
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 7684), !dbg !86
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !87
  unreachable
}
define internal ptr addrspace(1) @_B_barbaz(i64 %0) !dbg !13 {
  %a = alloca i64
  %a.1 = alloca i64
  %a.2 = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %21, label %5
5:
  store i64 %0, ptr %a
  %6 = load i64, ptr %a
  %7 = icmp sle i64 0, %6
  %8 = icmp sge i64 255, %6
  %9 = and i1 %7, %8
  br i1 %9, label %10, label %16
10:
  %11 = load i64, ptr %a
  store i64 %11, ptr %a.1
  %12 = load i64, ptr %a.1
  %13 = and i64 72057594037927935, %12
  %14 = or i64 2449958197289549824, %13
  %15 = getelementptr i8, ptr addrspace(1) null, i64 %14
  ret ptr addrspace(1) %15
16:
  %17 = load i64, ptr %a
  store i64 %17, ptr %a.2
  %18 = zext i1 1 to i64
  %19 = or i64 %18, 72057594037927936
  %20 = getelementptr i8, ptr addrspace(1) null, i64 %19
  ret ptr addrspace(1) %20
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 9476), !dbg !88
  call void @_bal_panic(ptr addrspace(1) %22), !dbg !89
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign26-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"foobar", linkageName:"_B_foobar", scope: !1, file: !1, line: 30, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"barbaz", linkageName:"_B_barbaz", scope: !1, file: !1, line: 37, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 5, column: 16, scope: !5)
!17 = !DILocation(line: 6, column: 8, scope: !5)
!18 = !DILocation(line: 7, column: 15, scope: !5)
!19 = !DILocation(line: 7, column: 15, scope: !5)
!20 = !DILocation(line: 7, column: 15, scope: !5)
!21 = !DILocation(line: 7, column: 15, scope: !5)
!22 = !DILocation(line: 7, column: 15, scope: !5)
!23 = !DILocation(line: 7, column: 15, scope: !5)
!24 = !DILocation(line: 7, column: 15, scope: !5)
!25 = !DILocation(line: 7, column: 15, scope: !5)
!26 = !DILocation(line: 7, column: 15, scope: !5)
!27 = !DILocation(line: 7, column: 4, scope: !5)
!28 = !DILocation(line: 8, column: 6, scope: !5)
!29 = !DILocation(line: 9, column: 15, scope: !5)
!30 = !DILocation(line: 9, column: 15, scope: !5)
!31 = !DILocation(line: 9, column: 15, scope: !5)
!32 = !DILocation(line: 9, column: 15, scope: !5)
!33 = !DILocation(line: 9, column: 15, scope: !5)
!34 = !DILocation(line: 9, column: 15, scope: !5)
!35 = !DILocation(line: 9, column: 15, scope: !5)
!36 = !DILocation(line: 9, column: 15, scope: !5)
!37 = !DILocation(line: 9, column: 15, scope: !5)
!38 = !DILocation(line: 9, column: 4, scope: !5)
!39 = !DILocation(line: 10, column: 15, scope: !5)
!40 = !DILocation(line: 10, column: 15, scope: !5)
!41 = !DILocation(line: 10, column: 15, scope: !5)
!42 = !DILocation(line: 10, column: 15, scope: !5)
!43 = !DILocation(line: 10, column: 15, scope: !5)
!44 = !DILocation(line: 10, column: 15, scope: !5)
!45 = !DILocation(line: 10, column: 15, scope: !5)
!46 = !DILocation(line: 10, column: 15, scope: !5)
!47 = !DILocation(line: 10, column: 15, scope: !5)
!48 = !DILocation(line: 10, column: 4, scope: !5)
!49 = !DILocation(line: 12, column: 10, scope: !5)
!50 = !DILocation(line: 13, column: 15, scope: !5)
!51 = !DILocation(line: 13, column: 15, scope: !5)
!52 = !DILocation(line: 13, column: 15, scope: !5)
!53 = !DILocation(line: 13, column: 15, scope: !5)
!54 = !DILocation(line: 13, column: 15, scope: !5)
!55 = !DILocation(line: 13, column: 15, scope: !5)
!56 = !DILocation(line: 13, column: 15, scope: !5)
!57 = !DILocation(line: 13, column: 15, scope: !5)
!58 = !DILocation(line: 13, column: 15, scope: !5)
!59 = !DILocation(line: 13, column: 4, scope: !5)
!60 = !DILocation(line: 14, column: 7, scope: !5)
!61 = !DILocation(line: 15, column: 15, scope: !5)
!62 = !DILocation(line: 15, column: 15, scope: !5)
!63 = !DILocation(line: 15, column: 15, scope: !5)
!64 = !DILocation(line: 15, column: 15, scope: !5)
!65 = !DILocation(line: 15, column: 15, scope: !5)
!66 = !DILocation(line: 15, column: 15, scope: !5)
!67 = !DILocation(line: 15, column: 15, scope: !5)
!68 = !DILocation(line: 15, column: 15, scope: !5)
!69 = !DILocation(line: 15, column: 15, scope: !5)
!70 = !DILocation(line: 15, column: 4, scope: !5)
!71 = !DILocation(line: 16, column: 15, scope: !5)
!72 = !DILocation(line: 16, column: 15, scope: !5)
!73 = !DILocation(line: 16, column: 15, scope: !5)
!74 = !DILocation(line: 16, column: 15, scope: !5)
!75 = !DILocation(line: 16, column: 15, scope: !5)
!76 = !DILocation(line: 16, column: 15, scope: !5)
!77 = !DILocation(line: 16, column: 15, scope: !5)
!78 = !DILocation(line: 16, column: 15, scope: !5)
!79 = !DILocation(line: 16, column: 15, scope: !5)
!80 = !DILocation(line: 16, column: 4, scope: !5)
!81 = !DILocation(line: 0, column: 0, scope: !7)
!82 = !DILocation(line: 19, column: 9, scope: !7)
!83 = !DILocation(line: 0, column: 0, scope: !9)
!84 = !DILocation(line: 23, column: 9, scope: !9)
!85 = !DILocation(line: 25, column: 8, scope: !9)
!86 = !DILocation(line: 0, column: 0, scope: !11)
!87 = !DILocation(line: 30, column: 9, scope: !11)
!88 = !DILocation(line: 0, column: 0, scope: !13)
!89 = !DILocation(line: 37, column: 9, scope: !13)
