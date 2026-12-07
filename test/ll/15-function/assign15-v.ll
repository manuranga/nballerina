@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_bar}, align 8
@_Bi04root1 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_fooBar}, align 8
@_Bi04root2 = external constant {i32}
@.str1 = internal unnamed_addr constant {i16, i16, [20 x i8]} {i16 16, i16 16, [20 x i8] c"foo called with \00\00\00\00"}, align 8
@.str2 = internal unnamed_addr constant {i16, i16, [20 x i8]} {i16 16, i16 16, [20 x i8] c"bar called with \00\00\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %a = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %c = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %27, label %13
13:
  %14 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !15
  store ptr addrspace(1) %14, ptr %f
  %15 = load ptr addrspace(1), ptr %f
  %16 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %15, i64 72057594037927928)
  %17 = addrspacecast ptr addrspace(1) %16 to ptr
  %18 = bitcast ptr %17 to ptr
  %19 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19
  %21 = getelementptr inbounds {ptr, ptr}, ptr %18, i32 0, i32 1
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr addrspace(1), ptr %f
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 4)
  %26 = icmp ne ptr addrspace(1) %25, null
  br i1 %26, label %29, label %33
27:
  %28 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %28), !dbg !14
  unreachable
29:
  %30 = load ptr addrspace(1), ptr %f
  %31 = call i1 @_bal_function_is_closure(ptr addrspace(1) %30), !dbg !16
  %32 = call i1 @llvm.expect.i1(i1 %31, i1 0)
  br i1 %32, label %56, label %60
33:
  %34 = and i64 72057594037927935, 3
  %35 = or i64 2449958197289549824, %34
  %36 = getelementptr i8, ptr addrspace(1) null, i64 %35
  %37 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %36), !dbg !19
  %38 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !20
  %39 = getelementptr inbounds ptr addrspace(1), ptr %38, i64 0
  store ptr addrspace(1) %37, ptr %39
  %40 = load ptr addrspace(1), ptr %f
  %41 = call i1 @_bal_function_is_closure(ptr addrspace(1) %40), !dbg !21
  %42 = call i1 @llvm.expect.i1(i1 %41, i1 0)
  br i1 %42, label %62, label %67
43:
  %44 = load ptr addrspace(1), ptr %f
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 72057594037927928)
  %46 = addrspacecast ptr addrspace(1) %45 to ptr
  %47 = bitcast ptr %46 to ptr
  %48 = getelementptr inbounds {ptr, ptr}, ptr %47, i32 0, i32 0
  %49 = load ptr, ptr %48
  %50 = getelementptr inbounds {ptr, ptr}, ptr %47, i32 0, i32 1
  %51 = load ptr, ptr %50
  %52 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %49, i32 0, i32 1
  %53 = load ptr addrspace(1), ptr %f
  %54 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %53, i64 4)
  %55 = icmp ne ptr addrspace(1) %54, null
  br i1 %55, label %72, label %76
56:
  %57 = bitcast ptr %18 to ptr
  %58 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %57, i32 0, i32 3
  %59 = bitcast ptr %22 to ptr
  call void %59(ptr %58, i64 3), !dbg !17
  store ptr addrspace(1) null, ptr %1
  br label %61
60:
  call void %22(i64 3), !dbg !18
  store ptr addrspace(1) null, ptr %1
  br label %61
61:
  br label %43
62:
  %63 = bitcast ptr %18 to ptr
  %64 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %63, i32 0, i32 3
  %65 = load ptr, ptr %23
  %66 = call ptr addrspace(1) %65(ptr %22, ptr %38, i64 1, i1 1, ptr %64), !dbg !22
  store ptr addrspace(1) %66, ptr %1
  br label %71
67:
  %68 = addrspacecast ptr addrspace(1) null to ptr
  %69 = load ptr, ptr %23
  %70 = call ptr addrspace(1) %69(ptr %22, ptr %38, i64 1, i1 0, ptr %68), !dbg !23
  store ptr addrspace(1) %70, ptr %1
  br label %71
71:
  br label %43
72:
  %73 = load ptr addrspace(1), ptr %f
  %74 = call i1 @_bal_function_is_closure(ptr addrspace(1) %73), !dbg !24
  %75 = call i1 @llvm.expect.i1(i1 %74, i1 0)
  br i1 %75, label %100, label %104
76:
  %77 = and i64 72057594037927935, 10
  %78 = or i64 2449958197289549824, %77
  %79 = getelementptr i8, ptr addrspace(1) null, i64 %78
  %80 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %79), !dbg !27
  %81 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !28
  %82 = getelementptr inbounds ptr addrspace(1), ptr %81, i64 0
  store ptr addrspace(1) %80, ptr %82
  %83 = load ptr addrspace(1), ptr %f
  %84 = call i1 @_bal_function_is_closure(ptr addrspace(1) %83), !dbg !29
  %85 = call i1 @llvm.expect.i1(i1 %84, i1 0)
  br i1 %85, label %106, label %111
86:
  %87 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !32
  store ptr addrspace(1) %87, ptr %f
  %88 = load ptr addrspace(1), ptr %f
  %89 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %88, i64 72057594037927928)
  %90 = addrspacecast ptr addrspace(1) %89 to ptr
  %91 = bitcast ptr %90 to ptr
  %92 = getelementptr inbounds {ptr, ptr}, ptr %91, i32 0, i32 0
  %93 = load ptr, ptr %92
  %94 = getelementptr inbounds {ptr, ptr}, ptr %91, i32 0, i32 1
  %95 = load ptr, ptr %94
  %96 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %93, i32 0, i32 1
  %97 = load ptr addrspace(1), ptr %f
  %98 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %97, i64 4)
  %99 = icmp ne ptr addrspace(1) %98, null
  br i1 %99, label %116, label %120
100:
  %101 = bitcast ptr %47 to ptr
  %102 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %101, i32 0, i32 3
  %103 = bitcast ptr %51 to ptr
  call void %103(ptr %102, i64 10), !dbg !25
  store ptr addrspace(1) null, ptr %2
  br label %105
104:
  call void %51(i64 10), !dbg !26
  store ptr addrspace(1) null, ptr %2
  br label %105
105:
  br label %86
106:
  %107 = bitcast ptr %47 to ptr
  %108 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %107, i32 0, i32 3
  %109 = load ptr, ptr %52
  %110 = call ptr addrspace(1) %109(ptr %51, ptr %81, i64 1, i1 1, ptr %108), !dbg !30
  store ptr addrspace(1) %110, ptr %2
  br label %115
111:
  %112 = addrspacecast ptr addrspace(1) null to ptr
  %113 = load ptr, ptr %52
  %114 = call ptr addrspace(1) %113(ptr %51, ptr %81, i64 1, i1 0, ptr %112), !dbg !31
  store ptr addrspace(1) %114, ptr %2
  br label %115
115:
  br label %86
116:
  %117 = load ptr addrspace(1), ptr %f
  %118 = call i1 @_bal_function_is_closure(ptr addrspace(1) %117), !dbg !33
  %119 = call i1 @llvm.expect.i1(i1 %118, i1 0)
  br i1 %119, label %143, label %147
120:
  %121 = and i64 72057594037927935, 3
  %122 = or i64 2449958197289549824, %121
  %123 = getelementptr i8, ptr addrspace(1) null, i64 %122
  %124 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %123), !dbg !36
  %125 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !37
  %126 = getelementptr inbounds ptr addrspace(1), ptr %125, i64 0
  store ptr addrspace(1) %124, ptr %126
  %127 = load ptr addrspace(1), ptr %f
  %128 = call i1 @_bal_function_is_closure(ptr addrspace(1) %127), !dbg !38
  %129 = call i1 @llvm.expect.i1(i1 %128, i1 0)
  br i1 %129, label %149, label %154
130:
  %131 = load ptr addrspace(1), ptr %f
  %132 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %131, i64 72057594037927928)
  %133 = addrspacecast ptr addrspace(1) %132 to ptr
  %134 = bitcast ptr %133 to ptr
  %135 = getelementptr inbounds {ptr, ptr}, ptr %134, i32 0, i32 0
  %136 = load ptr, ptr %135
  %137 = getelementptr inbounds {ptr, ptr}, ptr %134, i32 0, i32 1
  %138 = load ptr, ptr %137
  %139 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %136, i32 0, i32 1
  %140 = load ptr addrspace(1), ptr %f
  %141 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %140, i64 4)
  %142 = icmp ne ptr addrspace(1) %141, null
  br i1 %142, label %159, label %163
143:
  %144 = bitcast ptr %91 to ptr
  %145 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %144, i32 0, i32 3
  %146 = bitcast ptr %95 to ptr
  call void %146(ptr %145, i64 3), !dbg !34
  store ptr addrspace(1) null, ptr %3
  br label %148
147:
  call void %95(i64 3), !dbg !35
  store ptr addrspace(1) null, ptr %3
  br label %148
148:
  br label %130
149:
  %150 = bitcast ptr %91 to ptr
  %151 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %150, i32 0, i32 3
  %152 = load ptr, ptr %96
  %153 = call ptr addrspace(1) %152(ptr %95, ptr %125, i64 1, i1 1, ptr %151), !dbg !39
  store ptr addrspace(1) %153, ptr %3
  br label %158
154:
  %155 = addrspacecast ptr addrspace(1) null to ptr
  %156 = load ptr, ptr %96
  %157 = call ptr addrspace(1) %156(ptr %95, ptr %125, i64 1, i1 0, ptr %155), !dbg !40
  store ptr addrspace(1) %157, ptr %3
  br label %158
158:
  br label %130
159:
  %160 = load ptr addrspace(1), ptr %f
  %161 = call i1 @_bal_function_is_closure(ptr addrspace(1) %160), !dbg !41
  %162 = call i1 @llvm.expect.i1(i1 %161, i1 0)
  br i1 %162, label %187, label %191
163:
  %164 = and i64 72057594037927935, 10
  %165 = or i64 2449958197289549824, %164
  %166 = getelementptr i8, ptr addrspace(1) null, i64 %165
  %167 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %166), !dbg !44
  %168 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !45
  %169 = getelementptr inbounds ptr addrspace(1), ptr %168, i64 0
  store ptr addrspace(1) %167, ptr %169
  %170 = load ptr addrspace(1), ptr %f
  %171 = call i1 @_bal_function_is_closure(ptr addrspace(1) %170), !dbg !46
  %172 = call i1 @llvm.expect.i1(i1 %171, i1 0)
  br i1 %172, label %193, label %198
173:
  %174 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !49
  store ptr addrspace(1) %174, ptr %a
  %175 = load ptr addrspace(1), ptr %a
  %176 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %175, i64 72057594037927928)
  %177 = addrspacecast ptr addrspace(1) %176 to ptr
  %178 = bitcast ptr %177 to ptr
  %179 = getelementptr inbounds {ptr, ptr}, ptr %178, i32 0, i32 0
  %180 = load ptr, ptr %179
  %181 = getelementptr inbounds {ptr, ptr}, ptr %178, i32 0, i32 1
  %182 = load ptr, ptr %181
  %183 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %180, i32 0, i32 1
  %184 = load ptr addrspace(1), ptr %a
  %185 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %184, i64 4)
  %186 = icmp ne ptr addrspace(1) %185, null
  br i1 %186, label %203, label %207
187:
  %188 = bitcast ptr %134 to ptr
  %189 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %188, i32 0, i32 3
  %190 = bitcast ptr %138 to ptr
  call void %190(ptr %189, i64 10), !dbg !42
  store ptr addrspace(1) null, ptr %4
  br label %192
191:
  call void %138(i64 10), !dbg !43
  store ptr addrspace(1) null, ptr %4
  br label %192
192:
  br label %173
193:
  %194 = bitcast ptr %134 to ptr
  %195 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %194, i32 0, i32 3
  %196 = load ptr, ptr %139
  %197 = call ptr addrspace(1) %196(ptr %138, ptr %168, i64 1, i1 1, ptr %195), !dbg !47
  store ptr addrspace(1) %197, ptr %4
  br label %202
198:
  %199 = addrspacecast ptr addrspace(1) null to ptr
  %200 = load ptr, ptr %139
  %201 = call ptr addrspace(1) %200(ptr %138, ptr %168, i64 1, i1 0, ptr %199), !dbg !48
  store ptr addrspace(1) %201, ptr %4
  br label %202
202:
  br label %173
203:
  %204 = load ptr addrspace(1), ptr %a
  %205 = call i1 @_bal_function_is_closure(ptr addrspace(1) %204), !dbg !50
  %206 = call i1 @llvm.expect.i1(i1 %205, i1 0)
  br i1 %206, label %231, label %235
207:
  %208 = and i64 72057594037927935, 1
  %209 = or i64 2449958197289549824, %208
  %210 = getelementptr i8, ptr addrspace(1) null, i64 %209
  %211 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %210), !dbg !53
  %212 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !54
  %213 = getelementptr inbounds ptr addrspace(1), ptr %212, i64 0
  store ptr addrspace(1) %211, ptr %213
  %214 = load ptr addrspace(1), ptr %a
  %215 = call i1 @_bal_function_is_closure(ptr addrspace(1) %214), !dbg !55
  %216 = call i1 @llvm.expect.i1(i1 %215, i1 0)
  br i1 %216, label %237, label %242
217:
  %218 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !58
  store ptr addrspace(1) %218, ptr %b
  %219 = load ptr addrspace(1), ptr %b
  %220 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %219, i64 72057594037927928)
  %221 = addrspacecast ptr addrspace(1) %220 to ptr
  %222 = bitcast ptr %221 to ptr
  %223 = getelementptr inbounds {ptr, ptr}, ptr %222, i32 0, i32 0
  %224 = load ptr, ptr %223
  %225 = getelementptr inbounds {ptr, ptr}, ptr %222, i32 0, i32 1
  %226 = load ptr, ptr %225
  %227 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %224, i32 0, i32 1
  %228 = load ptr addrspace(1), ptr %b
  %229 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %228, i64 4)
  %230 = icmp ne ptr addrspace(1) %229, null
  br i1 %230, label %247, label %251
231:
  %232 = bitcast ptr %178 to ptr
  %233 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %232, i32 0, i32 3
  %234 = bitcast ptr %182 to ptr
  call void %234(ptr %233, i64 1), !dbg !51
  store ptr addrspace(1) null, ptr %5
  br label %236
235:
  call void %182(i64 1), !dbg !52
  store ptr addrspace(1) null, ptr %5
  br label %236
236:
  br label %217
237:
  %238 = bitcast ptr %178 to ptr
  %239 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %238, i32 0, i32 3
  %240 = load ptr, ptr %183
  %241 = call ptr addrspace(1) %240(ptr %182, ptr %212, i64 1, i1 1, ptr %239), !dbg !56
  store ptr addrspace(1) %241, ptr %5
  br label %246
242:
  %243 = addrspacecast ptr addrspace(1) null to ptr
  %244 = load ptr, ptr %183
  %245 = call ptr addrspace(1) %244(ptr %182, ptr %212, i64 1, i1 0, ptr %243), !dbg !57
  store ptr addrspace(1) %245, ptr %5
  br label %246
246:
  br label %217
247:
  %248 = load ptr addrspace(1), ptr %b
  %249 = call i1 @_bal_function_is_closure(ptr addrspace(1) %248), !dbg !59
  %250 = call i1 @llvm.expect.i1(i1 %249, i1 0)
  br i1 %250, label %274, label %281
251:
  %252 = and i64 72057594037927935, 1
  %253 = or i64 2449958197289549824, %252
  %254 = getelementptr i8, ptr addrspace(1) null, i64 %253
  %255 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %254), !dbg !62
  %256 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !63
  %257 = getelementptr inbounds ptr addrspace(1), ptr %256, i64 0
  store ptr addrspace(1) %255, ptr %257
  %258 = load ptr addrspace(1), ptr %b
  %259 = call i1 @_bal_function_is_closure(ptr addrspace(1) %258), !dbg !64
  %260 = call i1 @llvm.expect.i1(i1 %259, i1 0)
  br i1 %260, label %286, label %291
261:
  %262 = load ptr addrspace(1), ptr %b
  %263 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %262, i64 72057594037927928)
  %264 = addrspacecast ptr addrspace(1) %263 to ptr
  %265 = bitcast ptr %264 to ptr
  %266 = getelementptr inbounds {ptr, ptr}, ptr %265, i32 0, i32 0
  %267 = load ptr, ptr %266
  %268 = getelementptr inbounds {ptr, ptr}, ptr %265, i32 0, i32 1
  %269 = load ptr, ptr %268
  %270 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %267, i32 0, i32 1
  %271 = load ptr addrspace(1), ptr %b
  %272 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %271, i64 4)
  %273 = icmp ne ptr addrspace(1) %272, null
  br i1 %273, label %296, label %300
274:
  %275 = bitcast ptr %222 to ptr
  %276 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %275, i32 0, i32 3
  %277 = and i64 72057594037927935, 1
  %278 = or i64 2449958197289549824, %277
  %279 = getelementptr i8, ptr addrspace(1) null, i64 %278
  %280 = bitcast ptr %226 to ptr
  call void %280(ptr %276, ptr addrspace(1) %279), !dbg !60
  store ptr addrspace(1) null, ptr %6
  br label %285
281:
  %282 = and i64 72057594037927935, 1
  %283 = or i64 2449958197289549824, %282
  %284 = getelementptr i8, ptr addrspace(1) null, i64 %283
  call void %226(ptr addrspace(1) %284), !dbg !61
  store ptr addrspace(1) null, ptr %6
  br label %285
285:
  br label %261
286:
  %287 = bitcast ptr %222 to ptr
  %288 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %287, i32 0, i32 3
  %289 = load ptr, ptr %227
  %290 = call ptr addrspace(1) %289(ptr %226, ptr %256, i64 1, i1 1, ptr %288), !dbg !65
  store ptr addrspace(1) %290, ptr %6
  br label %295
291:
  %292 = addrspacecast ptr addrspace(1) null to ptr
  %293 = load ptr, ptr %227
  %294 = call ptr addrspace(1) %293(ptr %226, ptr %256, i64 1, i1 0, ptr %292), !dbg !66
  store ptr addrspace(1) %294, ptr %6
  br label %295
295:
  br label %261
296:
  %297 = load ptr addrspace(1), ptr %b
  %298 = call i1 @_bal_function_is_closure(ptr addrspace(1) %297), !dbg !67
  %299 = call i1 @llvm.expect.i1(i1 %298, i1 0)
  br i1 %299, label %322, label %327
300:
  %301 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !72
  %302 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %301), !dbg !73
  %303 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !74
  %304 = getelementptr inbounds ptr addrspace(1), ptr %303, i64 0
  store ptr addrspace(1) %302, ptr %304
  %305 = load ptr addrspace(1), ptr %b
  %306 = call i1 @_bal_function_is_closure(ptr addrspace(1) %305), !dbg !75
  %307 = call i1 @llvm.expect.i1(i1 %306, i1 0)
  br i1 %307, label %330, label %335
308:
  %309 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !78
  store ptr addrspace(1) %309, ptr %c
  %310 = load ptr addrspace(1), ptr %c
  %311 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %310, i64 72057594037927928)
  %312 = addrspacecast ptr addrspace(1) %311 to ptr
  %313 = bitcast ptr %312 to ptr
  %314 = getelementptr inbounds {ptr, ptr}, ptr %313, i32 0, i32 0
  %315 = load ptr, ptr %314
  %316 = getelementptr inbounds {ptr, ptr}, ptr %313, i32 0, i32 1
  %317 = load ptr, ptr %316
  %318 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %315, i32 0, i32 1
  %319 = load ptr addrspace(1), ptr %c
  %320 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %319, i64 4)
  %321 = icmp ne ptr addrspace(1) %320, null
  br i1 %321, label %340, label %344
322:
  %323 = bitcast ptr %265 to ptr
  %324 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %323, i32 0, i32 3
  %325 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !68
  %326 = bitcast ptr %269 to ptr
  call void %326(ptr %324, ptr addrspace(1) %325), !dbg !69
  store ptr addrspace(1) null, ptr %7
  br label %329
327:
  %328 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !70
  call void %269(ptr addrspace(1) %328), !dbg !71
  store ptr addrspace(1) null, ptr %7
  br label %329
329:
  br label %308
330:
  %331 = bitcast ptr %265 to ptr
  %332 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %331, i32 0, i32 3
  %333 = load ptr, ptr %270
  %334 = call ptr addrspace(1) %333(ptr %269, ptr %303, i64 1, i1 1, ptr %332), !dbg !76
  store ptr addrspace(1) %334, ptr %7
  br label %339
335:
  %336 = addrspacecast ptr addrspace(1) null to ptr
  %337 = load ptr, ptr %270
  %338 = call ptr addrspace(1) %337(ptr %269, ptr %303, i64 1, i1 0, ptr %336), !dbg !77
  store ptr addrspace(1) %338, ptr %7
  br label %339
339:
  br label %308
340:
  %341 = load ptr addrspace(1), ptr %c
  %342 = call i1 @_bal_function_is_closure(ptr addrspace(1) %341), !dbg !79
  %343 = call i1 @llvm.expect.i1(i1 %342, i1 0)
  br i1 %343, label %367, label %374
344:
  %345 = and i64 72057594037927935, 1
  %346 = or i64 2449958197289549824, %345
  %347 = getelementptr i8, ptr addrspace(1) null, i64 %346
  %348 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %347), !dbg !82
  %349 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !83
  %350 = getelementptr inbounds ptr addrspace(1), ptr %349, i64 0
  store ptr addrspace(1) %348, ptr %350
  %351 = load ptr addrspace(1), ptr %c
  %352 = call i1 @_bal_function_is_closure(ptr addrspace(1) %351), !dbg !84
  %353 = call i1 @llvm.expect.i1(i1 %352, i1 0)
  br i1 %353, label %379, label %384
354:
  %355 = load ptr addrspace(1), ptr %c
  %356 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %355, i64 72057594037927928)
  %357 = addrspacecast ptr addrspace(1) %356 to ptr
  %358 = bitcast ptr %357 to ptr
  %359 = getelementptr inbounds {ptr, ptr}, ptr %358, i32 0, i32 0
  %360 = load ptr, ptr %359
  %361 = getelementptr inbounds {ptr, ptr}, ptr %358, i32 0, i32 1
  %362 = load ptr, ptr %361
  %363 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %360, i32 0, i32 1
  %364 = load ptr addrspace(1), ptr %c
  %365 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %364, i64 4)
  %366 = icmp ne ptr addrspace(1) %365, null
  br i1 %366, label %389, label %393
367:
  %368 = bitcast ptr %313 to ptr
  %369 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %368, i32 0, i32 3
  %370 = and i64 72057594037927935, 1
  %371 = or i64 2449958197289549824, %370
  %372 = getelementptr i8, ptr addrspace(1) null, i64 %371
  %373 = bitcast ptr %317 to ptr
  call void %373(ptr %369, ptr addrspace(1) %372), !dbg !80
  store ptr addrspace(1) null, ptr %8
  br label %378
374:
  %375 = and i64 72057594037927935, 1
  %376 = or i64 2449958197289549824, %375
  %377 = getelementptr i8, ptr addrspace(1) null, i64 %376
  call void %317(ptr addrspace(1) %377), !dbg !81
  store ptr addrspace(1) null, ptr %8
  br label %378
378:
  br label %354
379:
  %380 = bitcast ptr %313 to ptr
  %381 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %380, i32 0, i32 3
  %382 = load ptr, ptr %318
  %383 = call ptr addrspace(1) %382(ptr %317, ptr %349, i64 1, i1 1, ptr %381), !dbg !85
  store ptr addrspace(1) %383, ptr %8
  br label %388
384:
  %385 = addrspacecast ptr addrspace(1) null to ptr
  %386 = load ptr, ptr %318
  %387 = call ptr addrspace(1) %386(ptr %317, ptr %349, i64 1, i1 0, ptr %385), !dbg !86
  store ptr addrspace(1) %387, ptr %8
  br label %388
388:
  br label %354
389:
  %390 = load ptr addrspace(1), ptr %c
  %391 = call i1 @_bal_function_is_closure(ptr addrspace(1) %390), !dbg !87
  %392 = call i1 @llvm.expect.i1(i1 %391, i1 0)
  br i1 %392, label %401, label %405
393:
  %394 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !90
  %395 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !91
  %396 = getelementptr inbounds ptr addrspace(1), ptr %395, i64 0
  store ptr addrspace(1) %394, ptr %396
  %397 = load ptr addrspace(1), ptr %c
  %398 = call i1 @_bal_function_is_closure(ptr addrspace(1) %397), !dbg !92
  %399 = call i1 @llvm.expect.i1(i1 %398, i1 0)
  br i1 %399, label %407, label %412
400:
  ret void
401:
  %402 = bitcast ptr %358 to ptr
  %403 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %402, i32 0, i32 3
  %404 = bitcast ptr %362 to ptr
  call void %404(ptr %403, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !88
  store ptr addrspace(1) null, ptr %9
  br label %406
405:
  call void %362(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !89
  store ptr addrspace(1) null, ptr %9
  br label %406
406:
  br label %400
407:
  %408 = bitcast ptr %358 to ptr
  %409 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %408, i32 0, i32 3
  %410 = load ptr, ptr %363
  %411 = call ptr addrspace(1) %410(ptr %362, ptr %395, i64 1, i1 1, ptr %409), !dbg !93
  store ptr addrspace(1) %411, ptr %9
  br label %416
412:
  %413 = addrspacecast ptr addrspace(1) null to ptr
  %414 = load ptr, ptr %363
  %415 = call ptr addrspace(1) %414(ptr %362, ptr %395, i64 1, i1 0, ptr %413), !dbg !94
  store ptr addrspace(1) %415, ptr %9
  br label %416
416:
  br label %400
}
define internal void @_B_foo(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
7:
  store i64 %0, ptr %a
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 2), !dbg !97
  %9 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 3
  %10 = load ptr addrspace(1), ptr addrspace(1) %9, align 8
  %11 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %12 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str1 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %12
  %13 = load i64, ptr %a
  %14 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %13), !dbg !98
  %15 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 1
  store ptr addrspace(1) %14, ptr addrspace(1) %15
  %16 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 1
  store i64 2, ptr addrspace(1) %16
  %17 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 864691128455135236
  store ptr addrspace(1) %18, ptr %2
  %19 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %19), !dbg !99
  store ptr addrspace(1) null, ptr %3
  ret void
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 6148), !dbg !95
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !96
  unreachable
}
define internal void @_B_bar(i64 %0) !dbg !9 {
  %b = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %20, label %7
7:
  store i64 %0, ptr %b
  %8 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 2), !dbg !102
  %9 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 3
  %10 = load ptr addrspace(1), ptr addrspace(1) %9, align 8
  %11 = bitcast ptr addrspace(1) %10 to ptr addrspace(1)
  %12 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str2 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %12
  %13 = load i64, ptr %b
  %14 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %13), !dbg !103
  %15 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %11, i64 0, i64 1
  store ptr addrspace(1) %14, ptr addrspace(1) %15
  %16 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %8, i64 0, i32 1
  store i64 2, ptr addrspace(1) %16
  %17 = bitcast ptr addrspace(1) %8 to ptr addrspace(1)
  %18 = getelementptr i8, ptr addrspace(1) %17, i64 864691128455135236
  store ptr addrspace(1) %18, ptr %2
  %19 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %19), !dbg !104
  store ptr addrspace(1) null, ptr %3
  ret void
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 7172), !dbg !100
  call void @_bal_panic(ptr addrspace(1) %21), !dbg !101
  unreachable
}
define internal void @_B_fooBar(ptr addrspace(1) %0) !dbg !11 {
  %a = alloca ptr addrspace(1)
  %a.1 = alloca i64
  %a.2 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca double
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %63, label %13
13:
  store ptr addrspace(1) %0, ptr %a
  %14 = load ptr addrspace(1), ptr %a
  %15 = addrspacecast ptr addrspace(1) %14 to ptr
  %16 = ptrtoint ptr %15 to i64
  %17 = and i64 %16, 2233785415175766016
  %18 = icmp eq i64 %17, 144115188075855872
  br i1 %18, label %19, label %31
19:
  %20 = load ptr addrspace(1), ptr %a
  %21 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %20), !dbg !112
  store i64 %21, ptr %a.1
  %22 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !113
  %23 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %22, i64 0, i32 3
  %24 = load ptr addrspace(1), ptr addrspace(1) %23, align 8
  %25 = bitcast ptr addrspace(1) %24 to ptr addrspace(1)
  %26 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %25, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573432114793), ptr addrspace(1) %26
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %22, i64 0, i32 1
  store i64 1, ptr addrspace(1) %27
  %28 = bitcast ptr addrspace(1) %22 to ptr addrspace(1)
  %29 = getelementptr i8, ptr addrspace(1) %28, i64 864691128455135236
  store ptr addrspace(1) %29, ptr %2
  %30 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %30), !dbg !114
  store ptr addrspace(1) null, ptr %3
  br label %62
31:
  %32 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %32, ptr %a.2
  %33 = load ptr addrspace(1), ptr %a.2
  %34 = addrspacecast ptr addrspace(1) %33 to ptr
  %35 = ptrtoint ptr %34 to i64
  %36 = and i64 %35, 2233785415175766016
  %37 = icmp eq i64 %36, 216172782113783808
  br i1 %37, label %38, label %50
38:
  %39 = load ptr addrspace(1), ptr %a.2
  %40 = call double @_bal_tagged_to_float(ptr addrspace(1) %39), !dbg !109
  store double %40, ptr %4
  %41 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !110
  %42 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %41, i64 0, i32 3
  %43 = load ptr addrspace(1), ptr addrspace(1) %42, align 8
  %44 = bitcast ptr addrspace(1) %43 to ptr addrspace(1)
  %45 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %44, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187973780532326), ptr addrspace(1) %45
  %46 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %41, i64 0, i32 1
  store i64 1, ptr addrspace(1) %46
  %47 = bitcast ptr addrspace(1) %41 to ptr addrspace(1)
  %48 = getelementptr i8, ptr addrspace(1) %47, i64 864691128455135236
  store ptr addrspace(1) %48, ptr %6
  %49 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %49), !dbg !111
  store ptr addrspace(1) null, ptr %7
  br label %61
50:
  %51 = load ptr addrspace(1), ptr %a.2
  store ptr addrspace(1) %51, ptr %5
  %52 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !107
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 3
  %54 = load ptr addrspace(1), ptr addrspace(1) %53, align 8
  %55 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %56 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738020822377722995), ptr addrspace(1) %56
  %57 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 1
  store i64 1, ptr addrspace(1) %57
  %58 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %59 = getelementptr i8, ptr addrspace(1) %58, i64 864691128455135236
  store ptr addrspace(1) %59, ptr %8
  %60 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %60), !dbg !108
  store ptr addrspace(1) null, ptr %9
  br label %61
61:
  br label %62
62:
  ret void
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 8196), !dbg !105
  call void @_bal_panic(ptr addrspace(1) %64), !dbg !106
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign15-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 24, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 28, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"fooBar", linkageName:"_B_fooBar", scope: !1, file: !1, line: 32, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 7, column: 16, scope: !5)
!15 = !DILocation(line: 8, column: 8, scope: !5)
!16 = !DILocation(line: 9, column: 4, scope: !5)
!17 = !DILocation(line: 9, column: 4, scope: !5)
!18 = !DILocation(line: 9, column: 4, scope: !5)
!19 = !DILocation(line: 9, column: 4, scope: !5)
!20 = !DILocation(line: 9, column: 4, scope: !5)
!21 = !DILocation(line: 9, column: 4, scope: !5)
!22 = !DILocation(line: 9, column: 4, scope: !5)
!23 = !DILocation(line: 9, column: 4, scope: !5)
!24 = !DILocation(line: 10, column: 4, scope: !5)
!25 = !DILocation(line: 10, column: 4, scope: !5)
!26 = !DILocation(line: 10, column: 4, scope: !5)
!27 = !DILocation(line: 10, column: 4, scope: !5)
!28 = !DILocation(line: 10, column: 4, scope: !5)
!29 = !DILocation(line: 10, column: 4, scope: !5)
!30 = !DILocation(line: 10, column: 4, scope: !5)
!31 = !DILocation(line: 10, column: 4, scope: !5)
!32 = !DILocation(line: 11, column: 6, scope: !5)
!33 = !DILocation(line: 12, column: 4, scope: !5)
!34 = !DILocation(line: 12, column: 4, scope: !5)
!35 = !DILocation(line: 12, column: 4, scope: !5)
!36 = !DILocation(line: 12, column: 4, scope: !5)
!37 = !DILocation(line: 12, column: 4, scope: !5)
!38 = !DILocation(line: 12, column: 4, scope: !5)
!39 = !DILocation(line: 12, column: 4, scope: !5)
!40 = !DILocation(line: 12, column: 4, scope: !5)
!41 = !DILocation(line: 13, column: 4, scope: !5)
!42 = !DILocation(line: 13, column: 4, scope: !5)
!43 = !DILocation(line: 13, column: 4, scope: !5)
!44 = !DILocation(line: 13, column: 4, scope: !5)
!45 = !DILocation(line: 13, column: 4, scope: !5)
!46 = !DILocation(line: 13, column: 4, scope: !5)
!47 = !DILocation(line: 13, column: 4, scope: !5)
!48 = !DILocation(line: 13, column: 4, scope: !5)
!49 = !DILocation(line: 14, column: 9, scope: !5)
!50 = !DILocation(line: 15, column: 4, scope: !5)
!51 = !DILocation(line: 15, column: 4, scope: !5)
!52 = !DILocation(line: 15, column: 4, scope: !5)
!53 = !DILocation(line: 15, column: 4, scope: !5)
!54 = !DILocation(line: 15, column: 4, scope: !5)
!55 = !DILocation(line: 15, column: 4, scope: !5)
!56 = !DILocation(line: 15, column: 4, scope: !5)
!57 = !DILocation(line: 15, column: 4, scope: !5)
!58 = !DILocation(line: 16, column: 9, scope: !5)
!59 = !DILocation(line: 17, column: 4, scope: !5)
!60 = !DILocation(line: 17, column: 4, scope: !5)
!61 = !DILocation(line: 17, column: 4, scope: !5)
!62 = !DILocation(line: 17, column: 4, scope: !5)
!63 = !DILocation(line: 17, column: 4, scope: !5)
!64 = !DILocation(line: 17, column: 4, scope: !5)
!65 = !DILocation(line: 17, column: 4, scope: !5)
!66 = !DILocation(line: 17, column: 4, scope: !5)
!67 = !DILocation(line: 18, column: 4, scope: !5)
!68 = !DILocation(line: 18, column: 4, scope: !5)
!69 = !DILocation(line: 18, column: 4, scope: !5)
!70 = !DILocation(line: 18, column: 4, scope: !5)
!71 = !DILocation(line: 18, column: 4, scope: !5)
!72 = !DILocation(line: 18, column: 4, scope: !5)
!73 = !DILocation(line: 18, column: 4, scope: !5)
!74 = !DILocation(line: 18, column: 4, scope: !5)
!75 = !DILocation(line: 18, column: 4, scope: !5)
!76 = !DILocation(line: 18, column: 4, scope: !5)
!77 = !DILocation(line: 18, column: 4, scope: !5)
!78 = !DILocation(line: 19, column: 9, scope: !5)
!79 = !DILocation(line: 20, column: 4, scope: !5)
!80 = !DILocation(line: 20, column: 4, scope: !5)
!81 = !DILocation(line: 20, column: 4, scope: !5)
!82 = !DILocation(line: 20, column: 4, scope: !5)
!83 = !DILocation(line: 20, column: 4, scope: !5)
!84 = !DILocation(line: 20, column: 4, scope: !5)
!85 = !DILocation(line: 20, column: 4, scope: !5)
!86 = !DILocation(line: 20, column: 4, scope: !5)
!87 = !DILocation(line: 21, column: 4, scope: !5)
!88 = !DILocation(line: 21, column: 4, scope: !5)
!89 = !DILocation(line: 21, column: 4, scope: !5)
!90 = !DILocation(line: 21, column: 4, scope: !5)
!91 = !DILocation(line: 21, column: 4, scope: !5)
!92 = !DILocation(line: 21, column: 4, scope: !5)
!93 = !DILocation(line: 21, column: 4, scope: !5)
!94 = !DILocation(line: 21, column: 4, scope: !5)
!95 = !DILocation(line: 0, column: 0, scope: !7)
!96 = !DILocation(line: 24, column: 9, scope: !7)
!97 = !DILocation(line: 25, column: 15, scope: !7)
!98 = !DILocation(line: 25, column: 15, scope: !7)
!99 = !DILocation(line: 25, column: 4, scope: !7)
!100 = !DILocation(line: 0, column: 0, scope: !9)
!101 = !DILocation(line: 28, column: 9, scope: !9)
!102 = !DILocation(line: 29, column: 15, scope: !9)
!103 = !DILocation(line: 29, column: 15, scope: !9)
!104 = !DILocation(line: 29, column: 4, scope: !9)
!105 = !DILocation(line: 0, column: 0, scope: !11)
!106 = !DILocation(line: 32, column: 9, scope: !11)
!107 = !DILocation(line: 40, column: 19, scope: !11)
!108 = !DILocation(line: 40, column: 8, scope: !11)
!109 = !DILocation(line: 41, column: 4, scope: !11)
!110 = !DILocation(line: 37, column: 19, scope: !11)
!111 = !DILocation(line: 37, column: 8, scope: !11)
!112 = !DILocation(line: 38, column: 4, scope: !11)
!113 = !DILocation(line: 34, column: 19, scope: !11)
!114 = !DILocation(line: 34, column: 8, scope: !11)
