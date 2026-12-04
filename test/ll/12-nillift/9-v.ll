@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare i64 @_bal_mapping_set(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) readonly, ptr addrspace(1))
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %m = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca double
  %6 = alloca ptr addrspace(1)
  %7 = alloca double
  %8 = alloca double
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca double
  %16 = alloca ptr addrspace(1)
  %17 = alloca double
  %18 = alloca double
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca double
  %23 = alloca ptr addrspace(1)
  %24 = alloca double
  %25 = alloca double
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %29 = alloca ptr addrspace(1)
  %30 = alloca ptr addrspace(1)
  %31 = alloca ptr addrspace(1)
  %32 = alloca double
  %33 = alloca ptr addrspace(1)
  %34 = alloca double
  %35 = alloca double
  %36 = alloca ptr addrspace(1)
  %37 = alloca ptr addrspace(1)
  %38 = alloca ptr addrspace(1)
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %41 = alloca ptr addrspace(1)
  %42 = alloca double
  %43 = alloca ptr addrspace(1)
  %44 = alloca double
  %45 = alloca double
  %46 = alloca ptr addrspace(1)
  %47 = alloca ptr addrspace(1)
  %48 = alloca ptr addrspace(1)
  %49 = alloca double
  %50 = alloca ptr addrspace(1)
  %51 = alloca double
  %52 = alloca double
  %53 = alloca ptr addrspace(1)
  %54 = alloca ptr addrspace(1)
  %55 = alloca ptr addrspace(1)
  %56 = alloca ptr addrspace(1)
  %57 = alloca ptr addrspace(1)
  %58 = alloca ptr addrspace(1)
  %59 = alloca double
  %60 = alloca ptr addrspace(1)
  %61 = alloca double
  %62 = alloca double
  %63 = alloca ptr addrspace(1)
  %64 = alloca ptr addrspace(1)
  %65 = alloca ptr addrspace(1)
  %v5 = alloca ptr addrspace(1)
  %66 = alloca ptr addrspace(1)
  %67 = alloca ptr addrspace(1)
  %68 = alloca double
  %69 = alloca double
  %70 = alloca ptr addrspace(1)
  %71 = alloca ptr addrspace(1)
  %72 = alloca ptr addrspace(1)
  %v6 = alloca ptr addrspace(1)
  %73 = alloca ptr addrspace(1)
  %74 = alloca ptr addrspace(1)
  %75 = alloca double
  %76 = alloca double
  %77 = alloca ptr addrspace(1)
  %78 = alloca ptr addrspace(1)
  %79 = alloca ptr addrspace(1)
  %80 = alloca ptr addrspace(1)
  %81 = alloca ptr addrspace(1)
  %82 = alloca double
  %83 = alloca double
  %84 = alloca ptr addrspace(1)
  %85 = alloca ptr addrspace(1)
  %86 = alloca ptr addrspace(1)
  %d = alloca double
  %v7 = alloca ptr addrspace(1)
  %87 = alloca ptr addrspace(1)
  %88 = alloca ptr addrspace(1)
  %89 = alloca double
  %90 = alloca double
  %91 = alloca ptr addrspace(1)
  %92 = alloca ptr addrspace(1)
  %93 = alloca ptr addrspace(1)
  %94 = alloca ptr addrspace(1)
  %95 = alloca ptr addrspace(1)
  %96 = alloca ptr addrspace(1)
  %97 = alloca double
  %98 = alloca ptr addrspace(1)
  %99 = alloca double
  %100 = alloca double
  %101 = alloca ptr addrspace(1)
  %102 = alloca ptr addrspace(1)
  %103 = alloca ptr addrspace(1)
  %104 = alloca double
  %105 = alloca ptr addrspace(1)
  %106 = alloca double
  %107 = alloca double
  %108 = alloca ptr addrspace(1)
  %109 = alloca ptr addrspace(1)
  %110 = alloca double
  %111 = alloca double
  %112 = alloca ptr addrspace(1)
  %113 = alloca ptr addrspace(1)
  %114 = alloca ptr addrspace(1)
  %e = alloca ptr addrspace(1)
  %v8 = alloca ptr addrspace(1)
  %115 = alloca ptr addrspace(1)
  %116 = alloca ptr addrspace(1)
  %117 = alloca double
  %e.1 = alloca ptr addrspace(1)
  %e.2 = alloca double
  %118 = alloca double
  %119 = alloca ptr addrspace(1)
  %120 = alloca ptr addrspace(1)
  %121 = alloca ptr addrspace(1)
  %122 = alloca ptr addrspace(1)
  %123 = alloca ptr addrspace(1)
  %124 = alloca ptr addrspace(1)
  %125 = alloca double
  %126 = alloca ptr addrspace(1)
  %127 = alloca double
  %128 = alloca double
  %129 = alloca ptr addrspace(1)
  %130 = alloca ptr addrspace(1)
  %131 = alloca ptr addrspace(1)
  %132 = alloca double
  %133 = alloca ptr addrspace(1)
  %134 = alloca double
  %135 = alloca double
  %136 = alloca ptr addrspace(1)
  %137 = alloca ptr addrspace(1)
  %138 = alloca double
  %139 = alloca double
  %140 = alloca ptr addrspace(1)
  %141 = alloca ptr addrspace(1)
  %142 = alloca double
  %e.3 = alloca ptr addrspace(1)
  %e.4 = alloca double
  %143 = alloca double
  %144 = alloca ptr addrspace(1)
  %145 = alloca ptr addrspace(1)
  %146 = alloca ptr addrspace(1)
  %147 = alloca ptr addrspace(1)
  %148 = alloca ptr addrspace(1)
  %149 = alloca double
  %150 = alloca double
  %151 = alloca ptr addrspace(1)
  %152 = alloca ptr addrspace(1)
  %153 = alloca ptr addrspace(1)
  %154 = alloca ptr addrspace(1)
  %155 = alloca i8
  %156 = load ptr, ptr @_bal_stack_guard
  %157 = icmp ult ptr %155, %156
  br i1 %157, label %786, label %158
158:
  %159 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 0), !dbg !9
  store ptr addrspace(1) %159, ptr %1
  %160 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %160, ptr %m
  %161 = load ptr addrspace(1), ptr %m
  %162 = call ptr addrspace(1) @_bal_float_to_tagged(double 5.0), !dbg !10
  %163 = call i64 @_bal_mapping_set(ptr addrspace(1) %161, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %162), !dbg !11
  %164 = icmp eq i64 %163, 0
  br i1 %164, label %788, label %793
165:
  %166 = load ptr addrspace(1), ptr %2
  %167 = call double @_bal_tagged_to_float(ptr addrspace(1) %166), !dbg !18
  store double %167, ptr %5
  %168 = load ptr addrspace(1), ptr %3
  %169 = addrspacecast ptr addrspace(1) %168 to ptr
  %170 = ptrtoint ptr %169 to i64
  %171 = and i64 %170, 2233785415175766016
  %172 = icmp eq i64 %171, 0
  br i1 %172, label %183, label %175
173:
  %174 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %174, ptr %4
  store ptr addrspace(1) null, ptr %9
  br label %185
175:
  %176 = load ptr addrspace(1), ptr %3
  %177 = call double @_bal_tagged_to_float(ptr addrspace(1) %176), !dbg !19
  store double %177, ptr %7
  %178 = load double, ptr %5
  %179 = load double, ptr %7
  %180 = fadd double %178, %179
  store double %180, ptr %8
  %181 = load double, ptr %8
  %182 = call ptr addrspace(1) @_bal_float_to_tagged(double %181), !dbg !20
  store ptr addrspace(1) %182, ptr %9
  br label %185
183:
  %184 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %184, ptr %6
  store ptr addrspace(1) null, ptr %9
  br label %185
185:
  %186 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !21
  %187 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %186, i64 0, i32 3
  %188 = load ptr addrspace(1), ptr addrspace(1) %187, align 8
  %189 = bitcast ptr addrspace(1) %188 to ptr addrspace(1)
  %190 = load ptr addrspace(1), ptr %9
  %191 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %189, i64 0, i64 0
  store ptr addrspace(1) %190, ptr addrspace(1) %191
  %192 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %186, i64 0, i32 1
  store i64 1, ptr addrspace(1) %192
  %193 = bitcast ptr addrspace(1) %186 to ptr addrspace(1)
  %194 = getelementptr i8, ptr addrspace(1) %193, i64 864691128455135236
  store ptr addrspace(1) %194, ptr %10
  %195 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %195), !dbg !22
  store ptr addrspace(1) null, ptr %11
  %196 = load ptr addrspace(1), ptr %m
  %197 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %196, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !23
  store ptr addrspace(1) %197, ptr %12
  %198 = load ptr addrspace(1), ptr %m
  %199 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %198, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !24
  store ptr addrspace(1) %199, ptr %13
  %200 = load ptr addrspace(1), ptr %12
  %201 = addrspacecast ptr addrspace(1) %200 to ptr
  %202 = ptrtoint ptr %201 to i64
  %203 = and i64 %202, 2233785415175766016
  %204 = icmp eq i64 %203, 0
  br i1 %204, label %213, label %205
205:
  %206 = load ptr addrspace(1), ptr %12
  %207 = call double @_bal_tagged_to_float(ptr addrspace(1) %206), !dbg !25
  store double %207, ptr %15
  %208 = load ptr addrspace(1), ptr %13
  %209 = addrspacecast ptr addrspace(1) %208 to ptr
  %210 = ptrtoint ptr %209 to i64
  %211 = and i64 %210, 2233785415175766016
  %212 = icmp eq i64 %211, 0
  br i1 %212, label %223, label %215
213:
  %214 = load ptr addrspace(1), ptr %12
  store ptr addrspace(1) %214, ptr %14
  store ptr addrspace(1) null, ptr %19
  br label %225
215:
  %216 = load ptr addrspace(1), ptr %13
  %217 = call double @_bal_tagged_to_float(ptr addrspace(1) %216), !dbg !26
  store double %217, ptr %17
  %218 = load double, ptr %15
  %219 = load double, ptr %17
  %220 = fadd double %218, %219
  store double %220, ptr %18
  %221 = load double, ptr %18
  %222 = call ptr addrspace(1) @_bal_float_to_tagged(double %221), !dbg !27
  store ptr addrspace(1) %222, ptr %19
  br label %225
223:
  %224 = load ptr addrspace(1), ptr %13
  store ptr addrspace(1) %224, ptr %16
  store ptr addrspace(1) null, ptr %19
  br label %225
225:
  %226 = load ptr addrspace(1), ptr %m
  %227 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %226, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !28
  store ptr addrspace(1) %227, ptr %20
  %228 = load ptr addrspace(1), ptr %19
  %229 = addrspacecast ptr addrspace(1) %228 to ptr
  %230 = ptrtoint ptr %229 to i64
  %231 = and i64 %230, 2233785415175766016
  %232 = icmp eq i64 %231, 0
  br i1 %232, label %241, label %233
233:
  %234 = load ptr addrspace(1), ptr %19
  %235 = call double @_bal_tagged_to_float(ptr addrspace(1) %234), !dbg !29
  store double %235, ptr %22
  %236 = load ptr addrspace(1), ptr %20
  %237 = addrspacecast ptr addrspace(1) %236 to ptr
  %238 = ptrtoint ptr %237 to i64
  %239 = and i64 %238, 2233785415175766016
  %240 = icmp eq i64 %239, 0
  br i1 %240, label %251, label %243
241:
  %242 = load ptr addrspace(1), ptr %19
  store ptr addrspace(1) %242, ptr %21
  store ptr addrspace(1) null, ptr %26
  br label %253
243:
  %244 = load ptr addrspace(1), ptr %20
  %245 = call double @_bal_tagged_to_float(ptr addrspace(1) %244), !dbg !30
  store double %245, ptr %24
  %246 = load double, ptr %22
  %247 = load double, ptr %24
  %248 = fadd double %246, %247
  store double %248, ptr %25
  %249 = load double, ptr %25
  %250 = call ptr addrspace(1) @_bal_float_to_tagged(double %249), !dbg !31
  store ptr addrspace(1) %250, ptr %26
  br label %253
251:
  %252 = load ptr addrspace(1), ptr %20
  store ptr addrspace(1) %252, ptr %23
  store ptr addrspace(1) null, ptr %26
  br label %253
253:
  %254 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %255 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %254, i64 0, i32 3
  %256 = load ptr addrspace(1), ptr addrspace(1) %255, align 8
  %257 = bitcast ptr addrspace(1) %256 to ptr addrspace(1)
  %258 = load ptr addrspace(1), ptr %26
  %259 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %257, i64 0, i64 0
  store ptr addrspace(1) %258, ptr addrspace(1) %259
  %260 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %254, i64 0, i32 1
  store i64 1, ptr addrspace(1) %260
  %261 = bitcast ptr addrspace(1) %254 to ptr addrspace(1)
  %262 = getelementptr i8, ptr addrspace(1) %261, i64 864691128455135236
  store ptr addrspace(1) %262, ptr %27
  %263 = load ptr addrspace(1), ptr %27
  call void @_Bb02ioprintln(ptr addrspace(1) %263), !dbg !33
  store ptr addrspace(1) null, ptr %28
  %264 = load ptr addrspace(1), ptr %m
  %265 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %264, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !34
  store ptr addrspace(1) %265, ptr %29
  %266 = load ptr addrspace(1), ptr %m
  %267 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %266, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !35
  store ptr addrspace(1) %267, ptr %30
  %268 = load ptr addrspace(1), ptr %29
  %269 = addrspacecast ptr addrspace(1) %268 to ptr
  %270 = ptrtoint ptr %269 to i64
  %271 = and i64 %270, 2233785415175766016
  %272 = icmp eq i64 %271, 0
  br i1 %272, label %281, label %273
273:
  %274 = load ptr addrspace(1), ptr %29
  %275 = call double @_bal_tagged_to_float(ptr addrspace(1) %274), !dbg !36
  store double %275, ptr %32
  %276 = load ptr addrspace(1), ptr %30
  %277 = addrspacecast ptr addrspace(1) %276 to ptr
  %278 = ptrtoint ptr %277 to i64
  %279 = and i64 %278, 2233785415175766016
  %280 = icmp eq i64 %279, 0
  br i1 %280, label %291, label %283
281:
  %282 = load ptr addrspace(1), ptr %29
  store ptr addrspace(1) %282, ptr %31
  store ptr addrspace(1) null, ptr %36
  br label %293
283:
  %284 = load ptr addrspace(1), ptr %30
  %285 = call double @_bal_tagged_to_float(ptr addrspace(1) %284), !dbg !37
  store double %285, ptr %34
  %286 = load double, ptr %32
  %287 = load double, ptr %34
  %288 = fsub double %286, %287
  store double %288, ptr %35
  %289 = load double, ptr %35
  %290 = call ptr addrspace(1) @_bal_float_to_tagged(double %289), !dbg !38
  store ptr addrspace(1) %290, ptr %36
  br label %293
291:
  %292 = load ptr addrspace(1), ptr %30
  store ptr addrspace(1) %292, ptr %33
  store ptr addrspace(1) null, ptr %36
  br label %293
293:
  %294 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !39
  %295 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %294, i64 0, i32 3
  %296 = load ptr addrspace(1), ptr addrspace(1) %295, align 8
  %297 = bitcast ptr addrspace(1) %296 to ptr addrspace(1)
  %298 = load ptr addrspace(1), ptr %36
  %299 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %297, i64 0, i64 0
  store ptr addrspace(1) %298, ptr addrspace(1) %299
  %300 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %294, i64 0, i32 1
  store i64 1, ptr addrspace(1) %300
  %301 = bitcast ptr addrspace(1) %294 to ptr addrspace(1)
  %302 = getelementptr i8, ptr addrspace(1) %301, i64 864691128455135236
  store ptr addrspace(1) %302, ptr %37
  %303 = load ptr addrspace(1), ptr %37
  call void @_Bb02ioprintln(ptr addrspace(1) %303), !dbg !40
  store ptr addrspace(1) null, ptr %38
  %304 = load ptr addrspace(1), ptr %m
  %305 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %304, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !41
  store ptr addrspace(1) %305, ptr %39
  %306 = load ptr addrspace(1), ptr %m
  %307 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %306, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !42
  store ptr addrspace(1) %307, ptr %40
  %308 = load ptr addrspace(1), ptr %39
  %309 = addrspacecast ptr addrspace(1) %308 to ptr
  %310 = ptrtoint ptr %309 to i64
  %311 = and i64 %310, 2233785415175766016
  %312 = icmp eq i64 %311, 0
  br i1 %312, label %321, label %313
313:
  %314 = load ptr addrspace(1), ptr %39
  %315 = call double @_bal_tagged_to_float(ptr addrspace(1) %314), !dbg !43
  store double %315, ptr %42
  %316 = load ptr addrspace(1), ptr %40
  %317 = addrspacecast ptr addrspace(1) %316 to ptr
  %318 = ptrtoint ptr %317 to i64
  %319 = and i64 %318, 2233785415175766016
  %320 = icmp eq i64 %319, 0
  br i1 %320, label %331, label %323
321:
  %322 = load ptr addrspace(1), ptr %39
  store ptr addrspace(1) %322, ptr %41
  store ptr addrspace(1) null, ptr %46
  br label %333
323:
  %324 = load ptr addrspace(1), ptr %40
  %325 = call double @_bal_tagged_to_float(ptr addrspace(1) %324), !dbg !44
  store double %325, ptr %44
  %326 = load double, ptr %42
  %327 = load double, ptr %44
  %328 = fadd double %326, %327
  store double %328, ptr %45
  %329 = load double, ptr %45
  %330 = call ptr addrspace(1) @_bal_float_to_tagged(double %329), !dbg !45
  store ptr addrspace(1) %330, ptr %46
  br label %333
331:
  %332 = load ptr addrspace(1), ptr %40
  store ptr addrspace(1) %332, ptr %43
  store ptr addrspace(1) null, ptr %46
  br label %333
333:
  %334 = load ptr addrspace(1), ptr %m
  %335 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %334, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !46
  store ptr addrspace(1) %335, ptr %47
  %336 = load ptr addrspace(1), ptr %46
  %337 = addrspacecast ptr addrspace(1) %336 to ptr
  %338 = ptrtoint ptr %337 to i64
  %339 = and i64 %338, 2233785415175766016
  %340 = icmp eq i64 %339, 0
  br i1 %340, label %349, label %341
341:
  %342 = load ptr addrspace(1), ptr %46
  %343 = call double @_bal_tagged_to_float(ptr addrspace(1) %342), !dbg !47
  store double %343, ptr %49
  %344 = load ptr addrspace(1), ptr %47
  %345 = addrspacecast ptr addrspace(1) %344 to ptr
  %346 = ptrtoint ptr %345 to i64
  %347 = and i64 %346, 2233785415175766016
  %348 = icmp eq i64 %347, 0
  br i1 %348, label %359, label %351
349:
  %350 = load ptr addrspace(1), ptr %46
  store ptr addrspace(1) %350, ptr %48
  store ptr addrspace(1) null, ptr %53
  br label %361
351:
  %352 = load ptr addrspace(1), ptr %47
  %353 = call double @_bal_tagged_to_float(ptr addrspace(1) %352), !dbg !48
  store double %353, ptr %51
  %354 = load double, ptr %49
  %355 = load double, ptr %51
  %356 = fsub double %354, %355
  store double %356, ptr %52
  %357 = load double, ptr %52
  %358 = call ptr addrspace(1) @_bal_float_to_tagged(double %357), !dbg !49
  store ptr addrspace(1) %358, ptr %53
  br label %361
359:
  %360 = load ptr addrspace(1), ptr %47
  store ptr addrspace(1) %360, ptr %50
  store ptr addrspace(1) null, ptr %53
  br label %361
361:
  %362 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !50
  %363 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %362, i64 0, i32 3
  %364 = load ptr addrspace(1), ptr addrspace(1) %363, align 8
  %365 = bitcast ptr addrspace(1) %364 to ptr addrspace(1)
  %366 = load ptr addrspace(1), ptr %53
  %367 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %365, i64 0, i64 0
  store ptr addrspace(1) %366, ptr addrspace(1) %367
  %368 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %362, i64 0, i32 1
  store i64 1, ptr addrspace(1) %368
  %369 = bitcast ptr addrspace(1) %362 to ptr addrspace(1)
  %370 = getelementptr i8, ptr addrspace(1) %369, i64 864691128455135236
  store ptr addrspace(1) %370, ptr %54
  %371 = load ptr addrspace(1), ptr %54
  call void @_Bb02ioprintln(ptr addrspace(1) %371), !dbg !51
  store ptr addrspace(1) null, ptr %55
  %372 = load ptr addrspace(1), ptr %m
  %373 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %372, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !52
  store ptr addrspace(1) %373, ptr %56
  %374 = load ptr addrspace(1), ptr %m
  %375 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %374, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !53
  store ptr addrspace(1) %375, ptr %57
  %376 = load ptr addrspace(1), ptr %56
  %377 = addrspacecast ptr addrspace(1) %376 to ptr
  %378 = ptrtoint ptr %377 to i64
  %379 = and i64 %378, 2233785415175766016
  %380 = icmp eq i64 %379, 0
  br i1 %380, label %389, label %381
381:
  %382 = load ptr addrspace(1), ptr %56
  %383 = call double @_bal_tagged_to_float(ptr addrspace(1) %382), !dbg !54
  store double %383, ptr %59
  %384 = load ptr addrspace(1), ptr %57
  %385 = addrspacecast ptr addrspace(1) %384 to ptr
  %386 = ptrtoint ptr %385 to i64
  %387 = and i64 %386, 2233785415175766016
  %388 = icmp eq i64 %387, 0
  br i1 %388, label %399, label %391
389:
  %390 = load ptr addrspace(1), ptr %56
  store ptr addrspace(1) %390, ptr %58
  store ptr addrspace(1) null, ptr %63
  br label %401
391:
  %392 = load ptr addrspace(1), ptr %57
  %393 = call double @_bal_tagged_to_float(ptr addrspace(1) %392), !dbg !55
  store double %393, ptr %61
  %394 = load double, ptr %59
  %395 = load double, ptr %61
  %396 = fdiv double %394, %395
  store double %396, ptr %62
  %397 = load double, ptr %62
  %398 = call ptr addrspace(1) @_bal_float_to_tagged(double %397), !dbg !56
  store ptr addrspace(1) %398, ptr %63
  br label %401
399:
  %400 = load ptr addrspace(1), ptr %57
  store ptr addrspace(1) %400, ptr %60
  store ptr addrspace(1) null, ptr %63
  br label %401
401:
  %402 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !57
  %403 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %402, i64 0, i32 3
  %404 = load ptr addrspace(1), ptr addrspace(1) %403, align 8
  %405 = bitcast ptr addrspace(1) %404 to ptr addrspace(1)
  %406 = load ptr addrspace(1), ptr %63
  %407 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %405, i64 0, i64 0
  store ptr addrspace(1) %406, ptr addrspace(1) %407
  %408 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %402, i64 0, i32 1
  store i64 1, ptr addrspace(1) %408
  %409 = bitcast ptr addrspace(1) %402 to ptr addrspace(1)
  %410 = getelementptr i8, ptr addrspace(1) %409, i64 864691128455135236
  store ptr addrspace(1) %410, ptr %64
  %411 = load ptr addrspace(1), ptr %64
  call void @_Bb02ioprintln(ptr addrspace(1) %411), !dbg !58
  store ptr addrspace(1) null, ptr %65
  %412 = load ptr addrspace(1), ptr %m
  %413 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %412, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !59
  store ptr addrspace(1) %413, ptr %66
  %414 = load ptr addrspace(1), ptr %66
  %415 = addrspacecast ptr addrspace(1) %414 to ptr
  %416 = ptrtoint ptr %415 to i64
  %417 = and i64 %416, 2233785415175766016
  %418 = icmp eq i64 %417, 0
  br i1 %418, label %426, label %419
419:
  %420 = load ptr addrspace(1), ptr %66
  %421 = call double @_bal_tagged_to_float(ptr addrspace(1) %420), !dbg !60
  store double %421, ptr %68
  %422 = load double, ptr %68
  %423 = fdiv double %422, 3.0
  store double %423, ptr %69
  %424 = load double, ptr %69
  %425 = call ptr addrspace(1) @_bal_float_to_tagged(double %424), !dbg !61
  store ptr addrspace(1) %425, ptr %70
  br label %428
426:
  %427 = load ptr addrspace(1), ptr %66
  store ptr addrspace(1) %427, ptr %67
  store ptr addrspace(1) null, ptr %70
  br label %428
428:
  %429 = load ptr addrspace(1), ptr %70
  store ptr addrspace(1) %429, ptr %v5
  %430 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !62
  %431 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %430, i64 0, i32 3
  %432 = load ptr addrspace(1), ptr addrspace(1) %431, align 8
  %433 = bitcast ptr addrspace(1) %432 to ptr addrspace(1)
  %434 = load ptr addrspace(1), ptr %v5
  %435 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %433, i64 0, i64 0
  store ptr addrspace(1) %434, ptr addrspace(1) %435
  %436 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %430, i64 0, i32 1
  store i64 1, ptr addrspace(1) %436
  %437 = bitcast ptr addrspace(1) %430 to ptr addrspace(1)
  %438 = getelementptr i8, ptr addrspace(1) %437, i64 864691128455135236
  store ptr addrspace(1) %438, ptr %71
  %439 = load ptr addrspace(1), ptr %71
  call void @_Bb02ioprintln(ptr addrspace(1) %439), !dbg !63
  store ptr addrspace(1) null, ptr %72
  %440 = load ptr addrspace(1), ptr %m
  %441 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %440, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !64
  store ptr addrspace(1) %441, ptr %73
  %442 = load ptr addrspace(1), ptr %73
  %443 = addrspacecast ptr addrspace(1) %442 to ptr
  %444 = ptrtoint ptr %443 to i64
  %445 = and i64 %444, 2233785415175766016
  %446 = icmp eq i64 %445, 0
  br i1 %446, label %454, label %447
447:
  %448 = load ptr addrspace(1), ptr %73
  %449 = call double @_bal_tagged_to_float(ptr addrspace(1) %448), !dbg !65
  store double %449, ptr %75
  %450 = load double, ptr %75
  %451 = fneg double %450
  store double %451, ptr %76
  %452 = load double, ptr %76
  %453 = call ptr addrspace(1) @_bal_float_to_tagged(double %452), !dbg !66
  store ptr addrspace(1) %453, ptr %77
  br label %456
454:
  %455 = load ptr addrspace(1), ptr %73
  store ptr addrspace(1) %455, ptr %74
  store ptr addrspace(1) null, ptr %77
  br label %456
456:
  %457 = load ptr addrspace(1), ptr %77
  store ptr addrspace(1) %457, ptr %v6
  %458 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !67
  %459 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %458, i64 0, i32 3
  %460 = load ptr addrspace(1), ptr addrspace(1) %459, align 8
  %461 = bitcast ptr addrspace(1) %460 to ptr addrspace(1)
  %462 = load ptr addrspace(1), ptr %v6
  %463 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %461, i64 0, i64 0
  store ptr addrspace(1) %462, ptr addrspace(1) %463
  %464 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %458, i64 0, i32 1
  store i64 1, ptr addrspace(1) %464
  %465 = bitcast ptr addrspace(1) %458 to ptr addrspace(1)
  %466 = getelementptr i8, ptr addrspace(1) %465, i64 864691128455135236
  store ptr addrspace(1) %466, ptr %78
  %467 = load ptr addrspace(1), ptr %78
  call void @_Bb02ioprintln(ptr addrspace(1) %467), !dbg !68
  store ptr addrspace(1) null, ptr %79
  %468 = load ptr addrspace(1), ptr %m
  %469 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %468, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !69
  store ptr addrspace(1) %469, ptr %80
  %470 = load ptr addrspace(1), ptr %80
  %471 = addrspacecast ptr addrspace(1) %470 to ptr
  %472 = ptrtoint ptr %471 to i64
  %473 = and i64 %472, 2233785415175766016
  %474 = icmp eq i64 %473, 0
  br i1 %474, label %482, label %475
475:
  %476 = load ptr addrspace(1), ptr %80
  %477 = call double @_bal_tagged_to_float(ptr addrspace(1) %476), !dbg !70
  store double %477, ptr %82
  %478 = load double, ptr %82
  %479 = fneg double %478
  store double %479, ptr %83
  %480 = load double, ptr %83
  %481 = call ptr addrspace(1) @_bal_float_to_tagged(double %480), !dbg !71
  store ptr addrspace(1) %481, ptr %84
  br label %484
482:
  %483 = load ptr addrspace(1), ptr %80
  store ptr addrspace(1) %483, ptr %81
  store ptr addrspace(1) null, ptr %84
  br label %484
484:
  %485 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !72
  %486 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %485, i64 0, i32 3
  %487 = load ptr addrspace(1), ptr addrspace(1) %486, align 8
  %488 = bitcast ptr addrspace(1) %487 to ptr addrspace(1)
  %489 = load ptr addrspace(1), ptr %84
  %490 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %488, i64 0, i64 0
  store ptr addrspace(1) %489, ptr addrspace(1) %490
  %491 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %485, i64 0, i32 1
  store i64 1, ptr addrspace(1) %491
  %492 = bitcast ptr addrspace(1) %485 to ptr addrspace(1)
  %493 = getelementptr i8, ptr addrspace(1) %492, i64 864691128455135236
  store ptr addrspace(1) %493, ptr %85
  %494 = load ptr addrspace(1), ptr %85
  call void @_Bb02ioprintln(ptr addrspace(1) %494), !dbg !73
  store ptr addrspace(1) null, ptr %86
  store double 13.0, ptr %d
  %495 = load ptr addrspace(1), ptr %m
  %496 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %495, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !74
  store ptr addrspace(1) %496, ptr %87
  %497 = load ptr addrspace(1), ptr %87
  %498 = addrspacecast ptr addrspace(1) %497 to ptr
  %499 = ptrtoint ptr %498 to i64
  %500 = and i64 %499, 2233785415175766016
  %501 = icmp eq i64 %500, 0
  br i1 %501, label %510, label %502
502:
  %503 = load ptr addrspace(1), ptr %87
  %504 = call double @_bal_tagged_to_float(ptr addrspace(1) %503), !dbg !75
  store double %504, ptr %89
  %505 = load double, ptr %89
  %506 = load double, ptr %d
  %507 = fadd double %505, %506
  store double %507, ptr %90
  %508 = load double, ptr %90
  %509 = call ptr addrspace(1) @_bal_float_to_tagged(double %508), !dbg !76
  store ptr addrspace(1) %509, ptr %91
  br label %512
510:
  %511 = load ptr addrspace(1), ptr %87
  store ptr addrspace(1) %511, ptr %88
  store ptr addrspace(1) null, ptr %91
  br label %512
512:
  %513 = load ptr addrspace(1), ptr %91
  store ptr addrspace(1) %513, ptr %v7
  %514 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !77
  %515 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %514, i64 0, i32 3
  %516 = load ptr addrspace(1), ptr addrspace(1) %515, align 8
  %517 = bitcast ptr addrspace(1) %516 to ptr addrspace(1)
  %518 = load ptr addrspace(1), ptr %v7
  %519 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %517, i64 0, i64 0
  store ptr addrspace(1) %518, ptr addrspace(1) %519
  %520 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %514, i64 0, i32 1
  store i64 1, ptr addrspace(1) %520
  %521 = bitcast ptr addrspace(1) %514 to ptr addrspace(1)
  %522 = getelementptr i8, ptr addrspace(1) %521, i64 864691128455135236
  store ptr addrspace(1) %522, ptr %92
  %523 = load ptr addrspace(1), ptr %92
  call void @_Bb02ioprintln(ptr addrspace(1) %523), !dbg !78
  store ptr addrspace(1) null, ptr %93
  %524 = load ptr addrspace(1), ptr %m
  %525 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %524, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !79
  store ptr addrspace(1) %525, ptr %94
  %526 = load ptr addrspace(1), ptr %m
  %527 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %526, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !80
  store ptr addrspace(1) %527, ptr %95
  %528 = load ptr addrspace(1), ptr %94
  %529 = addrspacecast ptr addrspace(1) %528 to ptr
  %530 = ptrtoint ptr %529 to i64
  %531 = and i64 %530, 2233785415175766016
  %532 = icmp eq i64 %531, 0
  br i1 %532, label %541, label %533
533:
  %534 = load ptr addrspace(1), ptr %94
  %535 = call double @_bal_tagged_to_float(ptr addrspace(1) %534), !dbg !81
  store double %535, ptr %97
  %536 = load ptr addrspace(1), ptr %95
  %537 = addrspacecast ptr addrspace(1) %536 to ptr
  %538 = ptrtoint ptr %537 to i64
  %539 = and i64 %538, 2233785415175766016
  %540 = icmp eq i64 %539, 0
  br i1 %540, label %551, label %543
541:
  %542 = load ptr addrspace(1), ptr %94
  store ptr addrspace(1) %542, ptr %96
  store ptr addrspace(1) null, ptr %101
  br label %553
543:
  %544 = load ptr addrspace(1), ptr %95
  %545 = call double @_bal_tagged_to_float(ptr addrspace(1) %544), !dbg !82
  store double %545, ptr %99
  %546 = load double, ptr %97
  %547 = load double, ptr %99
  %548 = fadd double %546, %547
  store double %548, ptr %100
  %549 = load double, ptr %100
  %550 = call ptr addrspace(1) @_bal_float_to_tagged(double %549), !dbg !83
  store ptr addrspace(1) %550, ptr %101
  br label %553
551:
  %552 = load ptr addrspace(1), ptr %95
  store ptr addrspace(1) %552, ptr %98
  store ptr addrspace(1) null, ptr %101
  br label %553
553:
  %554 = load ptr addrspace(1), ptr %m
  %555 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %554, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !84
  store ptr addrspace(1) %555, ptr %102
  %556 = load ptr addrspace(1), ptr %101
  %557 = addrspacecast ptr addrspace(1) %556 to ptr
  %558 = ptrtoint ptr %557 to i64
  %559 = and i64 %558, 2233785415175766016
  %560 = icmp eq i64 %559, 0
  br i1 %560, label %569, label %561
561:
  %562 = load ptr addrspace(1), ptr %101
  %563 = call double @_bal_tagged_to_float(ptr addrspace(1) %562), !dbg !85
  store double %563, ptr %104
  %564 = load ptr addrspace(1), ptr %102
  %565 = addrspacecast ptr addrspace(1) %564 to ptr
  %566 = ptrtoint ptr %565 to i64
  %567 = and i64 %566, 2233785415175766016
  %568 = icmp eq i64 %567, 0
  br i1 %568, label %579, label %571
569:
  %570 = load ptr addrspace(1), ptr %101
  store ptr addrspace(1) %570, ptr %103
  store ptr addrspace(1) null, ptr %108
  br label %581
571:
  %572 = load ptr addrspace(1), ptr %102
  %573 = call double @_bal_tagged_to_float(ptr addrspace(1) %572), !dbg !86
  store double %573, ptr %106
  %574 = load double, ptr %104
  %575 = load double, ptr %106
  %576 = fadd double %574, %575
  store double %576, ptr %107
  %577 = load double, ptr %107
  %578 = call ptr addrspace(1) @_bal_float_to_tagged(double %577), !dbg !87
  store ptr addrspace(1) %578, ptr %108
  br label %581
579:
  %580 = load ptr addrspace(1), ptr %102
  store ptr addrspace(1) %580, ptr %105
  store ptr addrspace(1) null, ptr %108
  br label %581
581:
  %582 = load ptr addrspace(1), ptr %108
  %583 = addrspacecast ptr addrspace(1) %582 to ptr
  %584 = ptrtoint ptr %583 to i64
  %585 = and i64 %584, 2233785415175766016
  %586 = icmp eq i64 %585, 0
  br i1 %586, label %595, label %587
587:
  %588 = load ptr addrspace(1), ptr %108
  %589 = call double @_bal_tagged_to_float(ptr addrspace(1) %588), !dbg !88
  store double %589, ptr %110
  %590 = load double, ptr %110
  %591 = load double, ptr %d
  %592 = fadd double %590, %591
  store double %592, ptr %111
  %593 = load double, ptr %111
  %594 = call ptr addrspace(1) @_bal_float_to_tagged(double %593), !dbg !89
  store ptr addrspace(1) %594, ptr %112
  br label %597
595:
  %596 = load ptr addrspace(1), ptr %108
  store ptr addrspace(1) %596, ptr %109
  store ptr addrspace(1) null, ptr %112
  br label %597
597:
  %598 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !90
  %599 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %598, i64 0, i32 3
  %600 = load ptr addrspace(1), ptr addrspace(1) %599, align 8
  %601 = bitcast ptr addrspace(1) %600 to ptr addrspace(1)
  %602 = load ptr addrspace(1), ptr %112
  %603 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %601, i64 0, i64 0
  store ptr addrspace(1) %602, ptr addrspace(1) %603
  %604 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %598, i64 0, i32 1
  store i64 1, ptr addrspace(1) %604
  %605 = bitcast ptr addrspace(1) %598 to ptr addrspace(1)
  %606 = getelementptr i8, ptr addrspace(1) %605, i64 864691128455135236
  store ptr addrspace(1) %606, ptr %113
  %607 = load ptr addrspace(1), ptr %113
  call void @_Bb02ioprintln(ptr addrspace(1) %607), !dbg !91
  store ptr addrspace(1) null, ptr %114
  store ptr addrspace(1) null, ptr %e
  %608 = load ptr addrspace(1), ptr %m
  %609 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %608, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !92
  store ptr addrspace(1) %609, ptr %115
  %610 = load ptr addrspace(1), ptr %115
  %611 = addrspacecast ptr addrspace(1) %610 to ptr
  %612 = ptrtoint ptr %611 to i64
  %613 = and i64 %612, 2233785415175766016
  %614 = icmp eq i64 %613, 0
  br i1 %614, label %623, label %615
615:
  %616 = load ptr addrspace(1), ptr %115
  %617 = call double @_bal_tagged_to_float(ptr addrspace(1) %616), !dbg !93
  store double %617, ptr %117
  %618 = load ptr addrspace(1), ptr %e
  %619 = addrspacecast ptr addrspace(1) %618 to ptr
  %620 = ptrtoint ptr %619 to i64
  %621 = and i64 %620, 2233785415175766016
  %622 = icmp eq i64 %621, 0
  br i1 %622, label %633, label %625
623:
  %624 = load ptr addrspace(1), ptr %115
  store ptr addrspace(1) %624, ptr %116
  store ptr addrspace(1) null, ptr %119
  br label %635
625:
  %626 = load ptr addrspace(1), ptr %e
  %627 = call double @_bal_tagged_to_float(ptr addrspace(1) %626), !dbg !94
  store double %627, ptr %e.2
  %628 = load double, ptr %117
  %629 = load double, ptr %e.2
  %630 = fadd double %628, %629
  store double %630, ptr %118
  %631 = load double, ptr %118
  %632 = call ptr addrspace(1) @_bal_float_to_tagged(double %631), !dbg !95
  store ptr addrspace(1) %632, ptr %119
  br label %635
633:
  %634 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %634, ptr %e.1
  store ptr addrspace(1) null, ptr %119
  br label %635
635:
  %636 = load ptr addrspace(1), ptr %119
  store ptr addrspace(1) %636, ptr %v8
  %637 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !96
  %638 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %637, i64 0, i32 3
  %639 = load ptr addrspace(1), ptr addrspace(1) %638, align 8
  %640 = bitcast ptr addrspace(1) %639 to ptr addrspace(1)
  %641 = load ptr addrspace(1), ptr %v8
  %642 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %640, i64 0, i64 0
  store ptr addrspace(1) %641, ptr addrspace(1) %642
  %643 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %637, i64 0, i32 1
  store i64 1, ptr addrspace(1) %643
  %644 = bitcast ptr addrspace(1) %637 to ptr addrspace(1)
  %645 = getelementptr i8, ptr addrspace(1) %644, i64 864691128455135236
  store ptr addrspace(1) %645, ptr %120
  %646 = load ptr addrspace(1), ptr %120
  call void @_Bb02ioprintln(ptr addrspace(1) %646), !dbg !97
  store ptr addrspace(1) null, ptr %121
  %647 = load ptr addrspace(1), ptr %m
  %648 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %647, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !98
  store ptr addrspace(1) %648, ptr %122
  %649 = load ptr addrspace(1), ptr %m
  %650 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %649, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !99
  store ptr addrspace(1) %650, ptr %123
  %651 = load ptr addrspace(1), ptr %122
  %652 = addrspacecast ptr addrspace(1) %651 to ptr
  %653 = ptrtoint ptr %652 to i64
  %654 = and i64 %653, 2233785415175766016
  %655 = icmp eq i64 %654, 0
  br i1 %655, label %664, label %656
656:
  %657 = load ptr addrspace(1), ptr %122
  %658 = call double @_bal_tagged_to_float(ptr addrspace(1) %657), !dbg !100
  store double %658, ptr %125
  %659 = load ptr addrspace(1), ptr %123
  %660 = addrspacecast ptr addrspace(1) %659 to ptr
  %661 = ptrtoint ptr %660 to i64
  %662 = and i64 %661, 2233785415175766016
  %663 = icmp eq i64 %662, 0
  br i1 %663, label %674, label %666
664:
  %665 = load ptr addrspace(1), ptr %122
  store ptr addrspace(1) %665, ptr %124
  store ptr addrspace(1) null, ptr %129
  br label %676
666:
  %667 = load ptr addrspace(1), ptr %123
  %668 = call double @_bal_tagged_to_float(ptr addrspace(1) %667), !dbg !101
  store double %668, ptr %127
  %669 = load double, ptr %125
  %670 = load double, ptr %127
  %671 = fadd double %669, %670
  store double %671, ptr %128
  %672 = load double, ptr %128
  %673 = call ptr addrspace(1) @_bal_float_to_tagged(double %672), !dbg !102
  store ptr addrspace(1) %673, ptr %129
  br label %676
674:
  %675 = load ptr addrspace(1), ptr %123
  store ptr addrspace(1) %675, ptr %126
  store ptr addrspace(1) null, ptr %129
  br label %676
676:
  %677 = load ptr addrspace(1), ptr %m
  %678 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %677, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411)), !dbg !103
  store ptr addrspace(1) %678, ptr %130
  %679 = load ptr addrspace(1), ptr %129
  %680 = addrspacecast ptr addrspace(1) %679 to ptr
  %681 = ptrtoint ptr %680 to i64
  %682 = and i64 %681, 2233785415175766016
  %683 = icmp eq i64 %682, 0
  br i1 %683, label %692, label %684
684:
  %685 = load ptr addrspace(1), ptr %129
  %686 = call double @_bal_tagged_to_float(ptr addrspace(1) %685), !dbg !104
  store double %686, ptr %132
  %687 = load ptr addrspace(1), ptr %130
  %688 = addrspacecast ptr addrspace(1) %687 to ptr
  %689 = ptrtoint ptr %688 to i64
  %690 = and i64 %689, 2233785415175766016
  %691 = icmp eq i64 %690, 0
  br i1 %691, label %702, label %694
692:
  %693 = load ptr addrspace(1), ptr %129
  store ptr addrspace(1) %693, ptr %131
  store ptr addrspace(1) null, ptr %136
  br label %704
694:
  %695 = load ptr addrspace(1), ptr %130
  %696 = call double @_bal_tagged_to_float(ptr addrspace(1) %695), !dbg !105
  store double %696, ptr %134
  %697 = load double, ptr %132
  %698 = load double, ptr %134
  %699 = fadd double %697, %698
  store double %699, ptr %135
  %700 = load double, ptr %135
  %701 = call ptr addrspace(1) @_bal_float_to_tagged(double %700), !dbg !106
  store ptr addrspace(1) %701, ptr %136
  br label %704
702:
  %703 = load ptr addrspace(1), ptr %130
  store ptr addrspace(1) %703, ptr %133
  store ptr addrspace(1) null, ptr %136
  br label %704
704:
  %705 = load ptr addrspace(1), ptr %136
  %706 = addrspacecast ptr addrspace(1) %705 to ptr
  %707 = ptrtoint ptr %706 to i64
  %708 = and i64 %707, 2233785415175766016
  %709 = icmp eq i64 %708, 0
  br i1 %709, label %718, label %710
710:
  %711 = load ptr addrspace(1), ptr %136
  %712 = call double @_bal_tagged_to_float(ptr addrspace(1) %711), !dbg !107
  store double %712, ptr %138
  %713 = load double, ptr %138
  %714 = load double, ptr %d
  %715 = fadd double %713, %714
  store double %715, ptr %139
  %716 = load double, ptr %139
  %717 = call ptr addrspace(1) @_bal_float_to_tagged(double %716), !dbg !108
  store ptr addrspace(1) %717, ptr %140
  br label %720
718:
  %719 = load ptr addrspace(1), ptr %136
  store ptr addrspace(1) %719, ptr %137
  store ptr addrspace(1) null, ptr %140
  br label %720
720:
  %721 = load ptr addrspace(1), ptr %140
  %722 = addrspacecast ptr addrspace(1) %721 to ptr
  %723 = ptrtoint ptr %722 to i64
  %724 = and i64 %723, 2233785415175766016
  %725 = icmp eq i64 %724, 0
  br i1 %725, label %734, label %726
726:
  %727 = load ptr addrspace(1), ptr %140
  %728 = call double @_bal_tagged_to_float(ptr addrspace(1) %727), !dbg !109
  store double %728, ptr %142
  %729 = load ptr addrspace(1), ptr %e
  %730 = addrspacecast ptr addrspace(1) %729 to ptr
  %731 = ptrtoint ptr %730 to i64
  %732 = and i64 %731, 2233785415175766016
  %733 = icmp eq i64 %732, 0
  br i1 %733, label %744, label %736
734:
  %735 = load ptr addrspace(1), ptr %140
  store ptr addrspace(1) %735, ptr %141
  store ptr addrspace(1) null, ptr %144
  br label %746
736:
  %737 = load ptr addrspace(1), ptr %e
  %738 = call double @_bal_tagged_to_float(ptr addrspace(1) %737), !dbg !110
  store double %738, ptr %e.4
  %739 = load double, ptr %142
  %740 = load double, ptr %e.4
  %741 = fadd double %739, %740
  store double %741, ptr %143
  %742 = load double, ptr %143
  %743 = call ptr addrspace(1) @_bal_float_to_tagged(double %742), !dbg !111
  store ptr addrspace(1) %743, ptr %144
  br label %746
744:
  %745 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %745, ptr %e.3
  store ptr addrspace(1) null, ptr %144
  br label %746
746:
  %747 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !112
  %748 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %747, i64 0, i32 3
  %749 = load ptr addrspace(1), ptr addrspace(1) %748, align 8
  %750 = bitcast ptr addrspace(1) %749 to ptr addrspace(1)
  %751 = load ptr addrspace(1), ptr %144
  %752 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %750, i64 0, i64 0
  store ptr addrspace(1) %751, ptr addrspace(1) %752
  %753 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %747, i64 0, i32 1
  store i64 1, ptr addrspace(1) %753
  %754 = bitcast ptr addrspace(1) %747 to ptr addrspace(1)
  %755 = getelementptr i8, ptr addrspace(1) %754, i64 864691128455135236
  store ptr addrspace(1) %755, ptr %145
  %756 = load ptr addrspace(1), ptr %145
  call void @_Bb02ioprintln(ptr addrspace(1) %756), !dbg !113
  store ptr addrspace(1) null, ptr %146
  %757 = load ptr addrspace(1), ptr %m
  %758 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %757, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !114
  store ptr addrspace(1) %758, ptr %147
  %759 = load ptr addrspace(1), ptr %147
  %760 = addrspacecast ptr addrspace(1) %759 to ptr
  %761 = ptrtoint ptr %760 to i64
  %762 = and i64 %761, 2233785415175766016
  %763 = icmp eq i64 %762, 0
  br i1 %763, label %771, label %764
764:
  %765 = load ptr addrspace(1), ptr %147
  %766 = call double @_bal_tagged_to_float(ptr addrspace(1) %765), !dbg !115
  store double %766, ptr %149
  %767 = load double, ptr %149
  %768 = fneg double %767
  store double %768, ptr %150
  %769 = load double, ptr %150
  %770 = call ptr addrspace(1) @_bal_float_to_tagged(double %769), !dbg !116
  store ptr addrspace(1) %770, ptr %151
  br label %773
771:
  %772 = load ptr addrspace(1), ptr %147
  store ptr addrspace(1) %772, ptr %148
  store ptr addrspace(1) null, ptr %151
  br label %773
773:
  %774 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !117
  %775 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %774, i64 0, i32 3
  %776 = load ptr addrspace(1), ptr addrspace(1) %775, align 8
  %777 = bitcast ptr addrspace(1) %776 to ptr addrspace(1)
  %778 = load ptr addrspace(1), ptr %151
  %779 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %777, i64 0, i64 0
  store ptr addrspace(1) %778, ptr addrspace(1) %779
  %780 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %774, i64 0, i32 1
  store i64 1, ptr addrspace(1) %780
  %781 = bitcast ptr addrspace(1) %774 to ptr addrspace(1)
  %782 = getelementptr i8, ptr addrspace(1) %781, i64 864691128455135236
  store ptr addrspace(1) %782, ptr %152
  %783 = load ptr addrspace(1), ptr %152
  call void @_Bb02ioprintln(ptr addrspace(1) %783), !dbg !118
  store ptr addrspace(1) null, ptr %153
  ret void
784:
  %785 = load ptr addrspace(1), ptr %154
  call void @_bal_panic(ptr addrspace(1) %785), !dbg !119
  unreachable
786:
  %787 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %787), !dbg !8
  unreachable
788:
  %789 = load ptr addrspace(1), ptr %m
  %790 = call ptr addrspace(1) @_bal_float_to_tagged(double 6.0), !dbg !12
  %791 = call i64 @_bal_mapping_set(ptr addrspace(1) %789, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %790), !dbg !13
  %792 = icmp eq i64 %791, 0
  br i1 %792, label %796, label %801
793:
  %794 = or i64 %163, 1024
  %795 = call ptr addrspace(1) @_bal_panic_construct(i64 %794), !dbg !7
  store ptr addrspace(1) %795, ptr %154
  br label %784
796:
  %797 = load ptr addrspace(1), ptr %m
  %798 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !14
  %799 = call i64 @_bal_mapping_set(ptr addrspace(1) %797, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411), ptr addrspace(1) %798), !dbg !15
  %800 = icmp eq i64 %799, 0
  br i1 %800, label %804, label %814
801:
  %802 = or i64 %791, 1280
  %803 = call ptr addrspace(1) @_bal_panic_construct(i64 %802), !dbg !7
  store ptr addrspace(1) %803, ptr %154
  br label %784
804:
  %805 = load ptr addrspace(1), ptr %m
  %806 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %805, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !16
  store ptr addrspace(1) %806, ptr %2
  %807 = load ptr addrspace(1), ptr %m
  %808 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %807, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !17
  store ptr addrspace(1) %808, ptr %3
  %809 = load ptr addrspace(1), ptr %2
  %810 = addrspacecast ptr addrspace(1) %809 to ptr
  %811 = ptrtoint ptr %810 to i64
  %812 = and i64 %811, 2233785415175766016
  %813 = icmp eq i64 %812, 0
  br i1 %813, label %173, label %165
814:
  %815 = or i64 %799, 1536
  %816 = call ptr addrspace(1) @_bal_panic_construct(i64 %815), !dbg !7
  store ptr addrspace(1) %816, ptr %154
  br label %784
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-nillift/9-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 2, column: 16, scope: !5)
!9 = !DILocation(line: 3, column: 19, scope: !5)
!10 = !DILocation(line: 4, column: 5, scope: !5)
!11 = !DILocation(line: 4, column: 5, scope: !5)
!12 = !DILocation(line: 5, column: 5, scope: !5)
!13 = !DILocation(line: 5, column: 5, scope: !5)
!14 = !DILocation(line: 6, column: 5, scope: !5)
!15 = !DILocation(line: 6, column: 5, scope: !5)
!16 = !DILocation(line: 8, column: 16, scope: !5)
!17 = !DILocation(line: 8, column: 25, scope: !5)
!18 = !DILocation(line: 8, column: 22, scope: !5)
!19 = !DILocation(line: 8, column: 22, scope: !5)
!20 = !DILocation(line: 8, column: 22, scope: !5)
!21 = !DILocation(line: 8, column: 15, scope: !5)
!22 = !DILocation(line: 8, column: 4, scope: !5)
!23 = !DILocation(line: 10, column: 16, scope: !5)
!24 = !DILocation(line: 10, column: 25, scope: !5)
!25 = !DILocation(line: 10, column: 22, scope: !5)
!26 = !DILocation(line: 10, column: 22, scope: !5)
!27 = !DILocation(line: 10, column: 22, scope: !5)
!28 = !DILocation(line: 10, column: 34, scope: !5)
!29 = !DILocation(line: 10, column: 31, scope: !5)
!30 = !DILocation(line: 10, column: 31, scope: !5)
!31 = !DILocation(line: 10, column: 31, scope: !5)
!32 = !DILocation(line: 10, column: 15, scope: !5)
!33 = !DILocation(line: 10, column: 4, scope: !5)
!34 = !DILocation(line: 12, column: 16, scope: !5)
!35 = !DILocation(line: 12, column: 25, scope: !5)
!36 = !DILocation(line: 12, column: 22, scope: !5)
!37 = !DILocation(line: 12, column: 22, scope: !5)
!38 = !DILocation(line: 12, column: 22, scope: !5)
!39 = !DILocation(line: 12, column: 15, scope: !5)
!40 = !DILocation(line: 12, column: 4, scope: !5)
!41 = !DILocation(line: 14, column: 16, scope: !5)
!42 = !DILocation(line: 14, column: 25, scope: !5)
!43 = !DILocation(line: 14, column: 22, scope: !5)
!44 = !DILocation(line: 14, column: 22, scope: !5)
!45 = !DILocation(line: 14, column: 22, scope: !5)
!46 = !DILocation(line: 14, column: 34, scope: !5)
!47 = !DILocation(line: 14, column: 31, scope: !5)
!48 = !DILocation(line: 14, column: 31, scope: !5)
!49 = !DILocation(line: 14, column: 31, scope: !5)
!50 = !DILocation(line: 14, column: 15, scope: !5)
!51 = !DILocation(line: 14, column: 4, scope: !5)
!52 = !DILocation(line: 16, column: 16, scope: !5)
!53 = !DILocation(line: 16, column: 25, scope: !5)
!54 = !DILocation(line: 16, column: 22, scope: !5)
!55 = !DILocation(line: 16, column: 22, scope: !5)
!56 = !DILocation(line: 16, column: 22, scope: !5)
!57 = !DILocation(line: 16, column: 15, scope: !5)
!58 = !DILocation(line: 16, column: 4, scope: !5)
!59 = !DILocation(line: 18, column: 17, scope: !5)
!60 = !DILocation(line: 18, column: 23, scope: !5)
!61 = !DILocation(line: 18, column: 23, scope: !5)
!62 = !DILocation(line: 19, column: 15, scope: !5)
!63 = !DILocation(line: 19, column: 4, scope: !5)
!64 = !DILocation(line: 21, column: 18, scope: !5)
!65 = !DILocation(line: 21, column: 16, scope: !5)
!66 = !DILocation(line: 21, column: 16, scope: !5)
!67 = !DILocation(line: 22, column: 15, scope: !5)
!68 = !DILocation(line: 22, column: 4, scope: !5)
!69 = !DILocation(line: 23, column: 17, scope: !5)
!70 = !DILocation(line: 23, column: 15, scope: !5)
!71 = !DILocation(line: 23, column: 15, scope: !5)
!72 = !DILocation(line: 23, column: 15, scope: !5)
!73 = !DILocation(line: 23, column: 4, scope: !5)
!74 = !DILocation(line: 26, column: 17, scope: !5)
!75 = !DILocation(line: 26, column: 23, scope: !5)
!76 = !DILocation(line: 26, column: 23, scope: !5)
!77 = !DILocation(line: 27, column: 15, scope: !5)
!78 = !DILocation(line: 27, column: 4, scope: !5)
!79 = !DILocation(line: 28, column: 16, scope: !5)
!80 = !DILocation(line: 28, column: 25, scope: !5)
!81 = !DILocation(line: 28, column: 22, scope: !5)
!82 = !DILocation(line: 28, column: 22, scope: !5)
!83 = !DILocation(line: 28, column: 22, scope: !5)
!84 = !DILocation(line: 28, column: 34, scope: !5)
!85 = !DILocation(line: 28, column: 31, scope: !5)
!86 = !DILocation(line: 28, column: 31, scope: !5)
!87 = !DILocation(line: 28, column: 31, scope: !5)
!88 = !DILocation(line: 28, column: 40, scope: !5)
!89 = !DILocation(line: 28, column: 40, scope: !5)
!90 = !DILocation(line: 28, column: 15, scope: !5)
!91 = !DILocation(line: 28, column: 4, scope: !5)
!92 = !DILocation(line: 31, column: 17, scope: !5)
!93 = !DILocation(line: 31, column: 23, scope: !5)
!94 = !DILocation(line: 31, column: 23, scope: !5)
!95 = !DILocation(line: 31, column: 23, scope: !5)
!96 = !DILocation(line: 32, column: 15, scope: !5)
!97 = !DILocation(line: 32, column: 4, scope: !5)
!98 = !DILocation(line: 33, column: 16, scope: !5)
!99 = !DILocation(line: 33, column: 25, scope: !5)
!100 = !DILocation(line: 33, column: 22, scope: !5)
!101 = !DILocation(line: 33, column: 22, scope: !5)
!102 = !DILocation(line: 33, column: 22, scope: !5)
!103 = !DILocation(line: 33, column: 34, scope: !5)
!104 = !DILocation(line: 33, column: 31, scope: !5)
!105 = !DILocation(line: 33, column: 31, scope: !5)
!106 = !DILocation(line: 33, column: 31, scope: !5)
!107 = !DILocation(line: 33, column: 40, scope: !5)
!108 = !DILocation(line: 33, column: 40, scope: !5)
!109 = !DILocation(line: 33, column: 44, scope: !5)
!110 = !DILocation(line: 33, column: 44, scope: !5)
!111 = !DILocation(line: 33, column: 44, scope: !5)
!112 = !DILocation(line: 33, column: 15, scope: !5)
!113 = !DILocation(line: 33, column: 4, scope: !5)
!114 = !DILocation(line: 35, column: 17, scope: !5)
!115 = !DILocation(line: 35, column: 15, scope: !5)
!116 = !DILocation(line: 35, column: 15, scope: !5)
!117 = !DILocation(line: 35, column: 15, scope: !5)
!118 = !DILocation(line: 35, column: 4, scope: !5)
!119 = !DILocation(line: 36, column: 0, scope: !5)
