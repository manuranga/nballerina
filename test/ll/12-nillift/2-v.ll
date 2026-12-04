@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %c = alloca ptr addrspace(1)
  %v1 = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca double
  %b.1 = alloca ptr addrspace(1)
  %b.2 = alloca double
  %1 = alloca double
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %a.3 = alloca ptr addrspace(1)
  %a.4 = alloca double
  %b.3 = alloca ptr addrspace(1)
  %b.4 = alloca double
  %5 = alloca double
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %v2 = alloca ptr addrspace(1)
  %a.5 = alloca ptr addrspace(1)
  %a.6 = alloca double
  %b.5 = alloca ptr addrspace(1)
  %b.6 = alloca double
  %9 = alloca double
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca double
  %c.1 = alloca ptr addrspace(1)
  %c.2 = alloca double
  %13 = alloca double
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %a.7 = alloca ptr addrspace(1)
  %a.8 = alloca double
  %b.7 = alloca ptr addrspace(1)
  %b.8 = alloca double
  %17 = alloca double
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca double
  %c.3 = alloca ptr addrspace(1)
  %c.4 = alloca double
  %21 = alloca double
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca ptr addrspace(1)
  %v3 = alloca ptr addrspace(1)
  %a.9 = alloca ptr addrspace(1)
  %a.10 = alloca double
  %b.9 = alloca ptr addrspace(1)
  %b.10 = alloca double
  %25 = alloca double
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %v4 = alloca ptr addrspace(1)
  %a.11 = alloca ptr addrspace(1)
  %a.12 = alloca double
  %b.11 = alloca ptr addrspace(1)
  %b.12 = alloca double
  %29 = alloca double
  %30 = alloca ptr addrspace(1)
  %31 = alloca ptr addrspace(1)
  %32 = alloca double
  %c.5 = alloca ptr addrspace(1)
  %c.6 = alloca double
  %33 = alloca double
  %34 = alloca ptr addrspace(1)
  %35 = alloca ptr addrspace(1)
  %36 = alloca ptr addrspace(1)
  %b.13 = alloca ptr addrspace(1)
  %b.14 = alloca double
  %c.7 = alloca ptr addrspace(1)
  %c.8 = alloca double
  %37 = alloca double
  %38 = alloca ptr addrspace(1)
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %v5 = alloca ptr addrspace(1)
  %b.15 = alloca ptr addrspace(1)
  %b.16 = alloca double
  %41 = alloca double
  %42 = alloca ptr addrspace(1)
  %43 = alloca ptr addrspace(1)
  %44 = alloca ptr addrspace(1)
  %v6 = alloca ptr addrspace(1)
  %a.13 = alloca ptr addrspace(1)
  %a.14 = alloca double
  %45 = alloca double
  %46 = alloca ptr addrspace(1)
  %47 = alloca ptr addrspace(1)
  %48 = alloca ptr addrspace(1)
  %c.9 = alloca ptr addrspace(1)
  %c.10 = alloca double
  %49 = alloca double
  %50 = alloca ptr addrspace(1)
  %51 = alloca ptr addrspace(1)
  %52 = alloca ptr addrspace(1)
  %d = alloca double
  %v7 = alloca ptr addrspace(1)
  %a.15 = alloca ptr addrspace(1)
  %a.16 = alloca double
  %53 = alloca double
  %54 = alloca ptr addrspace(1)
  %55 = alloca ptr addrspace(1)
  %56 = alloca ptr addrspace(1)
  %a.17 = alloca ptr addrspace(1)
  %a.18 = alloca double
  %b.17 = alloca ptr addrspace(1)
  %b.18 = alloca double
  %57 = alloca double
  %58 = alloca ptr addrspace(1)
  %59 = alloca ptr addrspace(1)
  %60 = alloca double
  %c.11 = alloca ptr addrspace(1)
  %c.12 = alloca double
  %61 = alloca double
  %62 = alloca ptr addrspace(1)
  %63 = alloca ptr addrspace(1)
  %64 = alloca double
  %65 = alloca double
  %66 = alloca ptr addrspace(1)
  %67 = alloca ptr addrspace(1)
  %68 = alloca ptr addrspace(1)
  %e = alloca ptr addrspace(1)
  %v8 = alloca ptr addrspace(1)
  %a.19 = alloca ptr addrspace(1)
  %a.20 = alloca double
  %e.1 = alloca ptr addrspace(1)
  %e.2 = alloca double
  %69 = alloca double
  %70 = alloca ptr addrspace(1)
  %71 = alloca ptr addrspace(1)
  %72 = alloca ptr addrspace(1)
  %a.21 = alloca ptr addrspace(1)
  %a.22 = alloca double
  %b.19 = alloca ptr addrspace(1)
  %b.20 = alloca double
  %73 = alloca double
  %74 = alloca ptr addrspace(1)
  %75 = alloca ptr addrspace(1)
  %76 = alloca double
  %c.13 = alloca ptr addrspace(1)
  %c.14 = alloca double
  %77 = alloca double
  %78 = alloca ptr addrspace(1)
  %79 = alloca ptr addrspace(1)
  %80 = alloca double
  %81 = alloca double
  %82 = alloca ptr addrspace(1)
  %83 = alloca ptr addrspace(1)
  %84 = alloca double
  %e.3 = alloca ptr addrspace(1)
  %e.4 = alloca double
  %85 = alloca double
  %86 = alloca ptr addrspace(1)
  %87 = alloca ptr addrspace(1)
  %88 = alloca ptr addrspace(1)
  %a.23 = alloca ptr addrspace(1)
  %a.24 = alloca double
  %89 = alloca double
  %90 = alloca ptr addrspace(1)
  %91 = alloca ptr addrspace(1)
  %92 = alloca ptr addrspace(1)
  %93 = alloca i8
  %94 = load ptr, ptr @_bal_stack_guard
  %95 = icmp ult ptr %93, %94
  br i1 %95, label %782, label %96
96:
  %97 = call ptr addrspace(1) @_bal_float_to_tagged(double 5.0), !dbg !9
  store ptr addrspace(1) %97, ptr %a
  %98 = call ptr addrspace(1) @_bal_float_to_tagged(double 6.0), !dbg !10
  store ptr addrspace(1) %98, ptr %b
  %99 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !11
  store ptr addrspace(1) %99, ptr %c
  %100 = load ptr addrspace(1), ptr %a
  %101 = addrspacecast ptr addrspace(1) %100 to ptr
  %102 = ptrtoint ptr %101 to i64
  %103 = and i64 %102, 2233785415175766016
  %104 = icmp eq i64 %103, 0
  br i1 %104, label %113, label %105
105:
  %106 = load ptr addrspace(1), ptr %a
  %107 = call double @_bal_tagged_to_float(ptr addrspace(1) %106), !dbg !12
  store double %107, ptr %a.2
  %108 = load ptr addrspace(1), ptr %b
  %109 = addrspacecast ptr addrspace(1) %108 to ptr
  %110 = ptrtoint ptr %109 to i64
  %111 = and i64 %110, 2233785415175766016
  %112 = icmp eq i64 %111, 0
  br i1 %112, label %123, label %115
113:
  %114 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %114, ptr %a.1
  store ptr addrspace(1) null, ptr %2
  br label %125
115:
  %116 = load ptr addrspace(1), ptr %b
  %117 = call double @_bal_tagged_to_float(ptr addrspace(1) %116), !dbg !13
  store double %117, ptr %b.2
  %118 = load double, ptr %a.2
  %119 = load double, ptr %b.2
  %120 = fadd double %118, %119
  store double %120, ptr %1
  %121 = load double, ptr %1
  %122 = call ptr addrspace(1) @_bal_float_to_tagged(double %121), !dbg !14
  store ptr addrspace(1) %122, ptr %2
  br label %125
123:
  %124 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %124, ptr %b.1
  store ptr addrspace(1) null, ptr %2
  br label %125
125:
  %126 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %126, ptr %v1
  %127 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !15
  %128 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %127, i64 0, i32 3
  %129 = load ptr addrspace(1), ptr addrspace(1) %128, align 8
  %130 = bitcast ptr addrspace(1) %129 to ptr addrspace(1)
  %131 = load ptr addrspace(1), ptr %v1
  %132 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %130, i64 0, i64 0
  store ptr addrspace(1) %131, ptr addrspace(1) %132
  %133 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %127, i64 0, i32 1
  store i64 1, ptr addrspace(1) %133
  %134 = bitcast ptr addrspace(1) %127 to ptr addrspace(1)
  %135 = getelementptr i8, ptr addrspace(1) %134, i64 864691128455135236
  store ptr addrspace(1) %135, ptr %3
  %136 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %136), !dbg !16
  store ptr addrspace(1) null, ptr %4
  %137 = load ptr addrspace(1), ptr %a
  %138 = addrspacecast ptr addrspace(1) %137 to ptr
  %139 = ptrtoint ptr %138 to i64
  %140 = and i64 %139, 2233785415175766016
  %141 = icmp eq i64 %140, 0
  br i1 %141, label %150, label %142
142:
  %143 = load ptr addrspace(1), ptr %a
  %144 = call double @_bal_tagged_to_float(ptr addrspace(1) %143), !dbg !17
  store double %144, ptr %a.4
  %145 = load ptr addrspace(1), ptr %b
  %146 = addrspacecast ptr addrspace(1) %145 to ptr
  %147 = ptrtoint ptr %146 to i64
  %148 = and i64 %147, 2233785415175766016
  %149 = icmp eq i64 %148, 0
  br i1 %149, label %160, label %152
150:
  %151 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %151, ptr %a.3
  store ptr addrspace(1) null, ptr %6
  br label %162
152:
  %153 = load ptr addrspace(1), ptr %b
  %154 = call double @_bal_tagged_to_float(ptr addrspace(1) %153), !dbg !18
  store double %154, ptr %b.4
  %155 = load double, ptr %a.4
  %156 = load double, ptr %b.4
  %157 = fadd double %155, %156
  store double %157, ptr %5
  %158 = load double, ptr %5
  %159 = call ptr addrspace(1) @_bal_float_to_tagged(double %158), !dbg !19
  store ptr addrspace(1) %159, ptr %6
  br label %162
160:
  %161 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %161, ptr %b.3
  store ptr addrspace(1) null, ptr %6
  br label %162
162:
  %163 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !20
  %164 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %163, i64 0, i32 3
  %165 = load ptr addrspace(1), ptr addrspace(1) %164, align 8
  %166 = bitcast ptr addrspace(1) %165 to ptr addrspace(1)
  %167 = load ptr addrspace(1), ptr %6
  %168 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %166, i64 0, i64 0
  store ptr addrspace(1) %167, ptr addrspace(1) %168
  %169 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %163, i64 0, i32 1
  store i64 1, ptr addrspace(1) %169
  %170 = bitcast ptr addrspace(1) %163 to ptr addrspace(1)
  %171 = getelementptr i8, ptr addrspace(1) %170, i64 864691128455135236
  store ptr addrspace(1) %171, ptr %7
  %172 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %172), !dbg !21
  store ptr addrspace(1) null, ptr %8
  %173 = load ptr addrspace(1), ptr %a
  %174 = addrspacecast ptr addrspace(1) %173 to ptr
  %175 = ptrtoint ptr %174 to i64
  %176 = and i64 %175, 2233785415175766016
  %177 = icmp eq i64 %176, 0
  br i1 %177, label %186, label %178
178:
  %179 = load ptr addrspace(1), ptr %a
  %180 = call double @_bal_tagged_to_float(ptr addrspace(1) %179), !dbg !22
  store double %180, ptr %a.6
  %181 = load ptr addrspace(1), ptr %b
  %182 = addrspacecast ptr addrspace(1) %181 to ptr
  %183 = ptrtoint ptr %182 to i64
  %184 = and i64 %183, 2233785415175766016
  %185 = icmp eq i64 %184, 0
  br i1 %185, label %196, label %188
186:
  %187 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %187, ptr %a.5
  store ptr addrspace(1) null, ptr %10
  br label %198
188:
  %189 = load ptr addrspace(1), ptr %b
  %190 = call double @_bal_tagged_to_float(ptr addrspace(1) %189), !dbg !23
  store double %190, ptr %b.6
  %191 = load double, ptr %a.6
  %192 = load double, ptr %b.6
  %193 = fadd double %191, %192
  store double %193, ptr %9
  %194 = load double, ptr %9
  %195 = call ptr addrspace(1) @_bal_float_to_tagged(double %194), !dbg !24
  store ptr addrspace(1) %195, ptr %10
  br label %198
196:
  %197 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %197, ptr %b.5
  store ptr addrspace(1) null, ptr %10
  br label %198
198:
  %199 = load ptr addrspace(1), ptr %10
  %200 = addrspacecast ptr addrspace(1) %199 to ptr
  %201 = ptrtoint ptr %200 to i64
  %202 = and i64 %201, 2233785415175766016
  %203 = icmp eq i64 %202, 0
  br i1 %203, label %212, label %204
204:
  %205 = load ptr addrspace(1), ptr %10
  %206 = call double @_bal_tagged_to_float(ptr addrspace(1) %205), !dbg !25
  store double %206, ptr %12
  %207 = load ptr addrspace(1), ptr %c
  %208 = addrspacecast ptr addrspace(1) %207 to ptr
  %209 = ptrtoint ptr %208 to i64
  %210 = and i64 %209, 2233785415175766016
  %211 = icmp eq i64 %210, 0
  br i1 %211, label %222, label %214
212:
  %213 = load ptr addrspace(1), ptr %10
  store ptr addrspace(1) %213, ptr %11
  store ptr addrspace(1) null, ptr %14
  br label %224
214:
  %215 = load ptr addrspace(1), ptr %c
  %216 = call double @_bal_tagged_to_float(ptr addrspace(1) %215), !dbg !26
  store double %216, ptr %c.2
  %217 = load double, ptr %12
  %218 = load double, ptr %c.2
  %219 = fadd double %217, %218
  store double %219, ptr %13
  %220 = load double, ptr %13
  %221 = call ptr addrspace(1) @_bal_float_to_tagged(double %220), !dbg !27
  store ptr addrspace(1) %221, ptr %14
  br label %224
222:
  %223 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %223, ptr %c.1
  store ptr addrspace(1) null, ptr %14
  br label %224
224:
  %225 = load ptr addrspace(1), ptr %14
  store ptr addrspace(1) %225, ptr %v2
  %226 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !28
  %227 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %226, i64 0, i32 3
  %228 = load ptr addrspace(1), ptr addrspace(1) %227, align 8
  %229 = bitcast ptr addrspace(1) %228 to ptr addrspace(1)
  %230 = load ptr addrspace(1), ptr %v2
  %231 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %229, i64 0, i64 0
  store ptr addrspace(1) %230, ptr addrspace(1) %231
  %232 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %226, i64 0, i32 1
  store i64 1, ptr addrspace(1) %232
  %233 = bitcast ptr addrspace(1) %226 to ptr addrspace(1)
  %234 = getelementptr i8, ptr addrspace(1) %233, i64 864691128455135236
  store ptr addrspace(1) %234, ptr %15
  %235 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %235), !dbg !29
  store ptr addrspace(1) null, ptr %16
  %236 = load ptr addrspace(1), ptr %a
  %237 = addrspacecast ptr addrspace(1) %236 to ptr
  %238 = ptrtoint ptr %237 to i64
  %239 = and i64 %238, 2233785415175766016
  %240 = icmp eq i64 %239, 0
  br i1 %240, label %249, label %241
241:
  %242 = load ptr addrspace(1), ptr %a
  %243 = call double @_bal_tagged_to_float(ptr addrspace(1) %242), !dbg !30
  store double %243, ptr %a.8
  %244 = load ptr addrspace(1), ptr %b
  %245 = addrspacecast ptr addrspace(1) %244 to ptr
  %246 = ptrtoint ptr %245 to i64
  %247 = and i64 %246, 2233785415175766016
  %248 = icmp eq i64 %247, 0
  br i1 %248, label %259, label %251
249:
  %250 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %250, ptr %a.7
  store ptr addrspace(1) null, ptr %18
  br label %261
251:
  %252 = load ptr addrspace(1), ptr %b
  %253 = call double @_bal_tagged_to_float(ptr addrspace(1) %252), !dbg !31
  store double %253, ptr %b.8
  %254 = load double, ptr %a.8
  %255 = load double, ptr %b.8
  %256 = fadd double %254, %255
  store double %256, ptr %17
  %257 = load double, ptr %17
  %258 = call ptr addrspace(1) @_bal_float_to_tagged(double %257), !dbg !32
  store ptr addrspace(1) %258, ptr %18
  br label %261
259:
  %260 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %260, ptr %b.7
  store ptr addrspace(1) null, ptr %18
  br label %261
261:
  %262 = load ptr addrspace(1), ptr %18
  %263 = addrspacecast ptr addrspace(1) %262 to ptr
  %264 = ptrtoint ptr %263 to i64
  %265 = and i64 %264, 2233785415175766016
  %266 = icmp eq i64 %265, 0
  br i1 %266, label %275, label %267
267:
  %268 = load ptr addrspace(1), ptr %18
  %269 = call double @_bal_tagged_to_float(ptr addrspace(1) %268), !dbg !33
  store double %269, ptr %20
  %270 = load ptr addrspace(1), ptr %c
  %271 = addrspacecast ptr addrspace(1) %270 to ptr
  %272 = ptrtoint ptr %271 to i64
  %273 = and i64 %272, 2233785415175766016
  %274 = icmp eq i64 %273, 0
  br i1 %274, label %285, label %277
275:
  %276 = load ptr addrspace(1), ptr %18
  store ptr addrspace(1) %276, ptr %19
  store ptr addrspace(1) null, ptr %22
  br label %287
277:
  %278 = load ptr addrspace(1), ptr %c
  %279 = call double @_bal_tagged_to_float(ptr addrspace(1) %278), !dbg !34
  store double %279, ptr %c.4
  %280 = load double, ptr %20
  %281 = load double, ptr %c.4
  %282 = fadd double %280, %281
  store double %282, ptr %21
  %283 = load double, ptr %21
  %284 = call ptr addrspace(1) @_bal_float_to_tagged(double %283), !dbg !35
  store ptr addrspace(1) %284, ptr %22
  br label %287
285:
  %286 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %286, ptr %c.3
  store ptr addrspace(1) null, ptr %22
  br label %287
287:
  %288 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !36
  %289 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %288, i64 0, i32 3
  %290 = load ptr addrspace(1), ptr addrspace(1) %289, align 8
  %291 = bitcast ptr addrspace(1) %290 to ptr addrspace(1)
  %292 = load ptr addrspace(1), ptr %22
  %293 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %291, i64 0, i64 0
  store ptr addrspace(1) %292, ptr addrspace(1) %293
  %294 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %288, i64 0, i32 1
  store i64 1, ptr addrspace(1) %294
  %295 = bitcast ptr addrspace(1) %288 to ptr addrspace(1)
  %296 = getelementptr i8, ptr addrspace(1) %295, i64 864691128455135236
  store ptr addrspace(1) %296, ptr %23
  %297 = load ptr addrspace(1), ptr %23
  call void @_Bb02ioprintln(ptr addrspace(1) %297), !dbg !37
  store ptr addrspace(1) null, ptr %24
  %298 = load ptr addrspace(1), ptr %a
  %299 = addrspacecast ptr addrspace(1) %298 to ptr
  %300 = ptrtoint ptr %299 to i64
  %301 = and i64 %300, 2233785415175766016
  %302 = icmp eq i64 %301, 0
  br i1 %302, label %311, label %303
303:
  %304 = load ptr addrspace(1), ptr %a
  %305 = call double @_bal_tagged_to_float(ptr addrspace(1) %304), !dbg !38
  store double %305, ptr %a.10
  %306 = load ptr addrspace(1), ptr %b
  %307 = addrspacecast ptr addrspace(1) %306 to ptr
  %308 = ptrtoint ptr %307 to i64
  %309 = and i64 %308, 2233785415175766016
  %310 = icmp eq i64 %309, 0
  br i1 %310, label %321, label %313
311:
  %312 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %312, ptr %a.9
  store ptr addrspace(1) null, ptr %26
  br label %323
313:
  %314 = load ptr addrspace(1), ptr %b
  %315 = call double @_bal_tagged_to_float(ptr addrspace(1) %314), !dbg !39
  store double %315, ptr %b.10
  %316 = load double, ptr %a.10
  %317 = load double, ptr %b.10
  %318 = fsub double %316, %317
  store double %318, ptr %25
  %319 = load double, ptr %25
  %320 = call ptr addrspace(1) @_bal_float_to_tagged(double %319), !dbg !40
  store ptr addrspace(1) %320, ptr %26
  br label %323
321:
  %322 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %322, ptr %b.9
  store ptr addrspace(1) null, ptr %26
  br label %323
323:
  %324 = load ptr addrspace(1), ptr %26
  store ptr addrspace(1) %324, ptr %v3
  %325 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !41
  %326 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %325, i64 0, i32 3
  %327 = load ptr addrspace(1), ptr addrspace(1) %326, align 8
  %328 = bitcast ptr addrspace(1) %327 to ptr addrspace(1)
  %329 = load ptr addrspace(1), ptr %v3
  %330 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %328, i64 0, i64 0
  store ptr addrspace(1) %329, ptr addrspace(1) %330
  %331 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %325, i64 0, i32 1
  store i64 1, ptr addrspace(1) %331
  %332 = bitcast ptr addrspace(1) %325 to ptr addrspace(1)
  %333 = getelementptr i8, ptr addrspace(1) %332, i64 864691128455135236
  store ptr addrspace(1) %333, ptr %27
  %334 = load ptr addrspace(1), ptr %27
  call void @_Bb02ioprintln(ptr addrspace(1) %334), !dbg !42
  store ptr addrspace(1) null, ptr %28
  %335 = load ptr addrspace(1), ptr %a
  %336 = addrspacecast ptr addrspace(1) %335 to ptr
  %337 = ptrtoint ptr %336 to i64
  %338 = and i64 %337, 2233785415175766016
  %339 = icmp eq i64 %338, 0
  br i1 %339, label %348, label %340
340:
  %341 = load ptr addrspace(1), ptr %a
  %342 = call double @_bal_tagged_to_float(ptr addrspace(1) %341), !dbg !43
  store double %342, ptr %a.12
  %343 = load ptr addrspace(1), ptr %b
  %344 = addrspacecast ptr addrspace(1) %343 to ptr
  %345 = ptrtoint ptr %344 to i64
  %346 = and i64 %345, 2233785415175766016
  %347 = icmp eq i64 %346, 0
  br i1 %347, label %358, label %350
348:
  %349 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %349, ptr %a.11
  store ptr addrspace(1) null, ptr %30
  br label %360
350:
  %351 = load ptr addrspace(1), ptr %b
  %352 = call double @_bal_tagged_to_float(ptr addrspace(1) %351), !dbg !44
  store double %352, ptr %b.12
  %353 = load double, ptr %a.12
  %354 = load double, ptr %b.12
  %355 = fadd double %353, %354
  store double %355, ptr %29
  %356 = load double, ptr %29
  %357 = call ptr addrspace(1) @_bal_float_to_tagged(double %356), !dbg !45
  store ptr addrspace(1) %357, ptr %30
  br label %360
358:
  %359 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %359, ptr %b.11
  store ptr addrspace(1) null, ptr %30
  br label %360
360:
  %361 = load ptr addrspace(1), ptr %30
  %362 = addrspacecast ptr addrspace(1) %361 to ptr
  %363 = ptrtoint ptr %362 to i64
  %364 = and i64 %363, 2233785415175766016
  %365 = icmp eq i64 %364, 0
  br i1 %365, label %374, label %366
366:
  %367 = load ptr addrspace(1), ptr %30
  %368 = call double @_bal_tagged_to_float(ptr addrspace(1) %367), !dbg !46
  store double %368, ptr %32
  %369 = load ptr addrspace(1), ptr %c
  %370 = addrspacecast ptr addrspace(1) %369 to ptr
  %371 = ptrtoint ptr %370 to i64
  %372 = and i64 %371, 2233785415175766016
  %373 = icmp eq i64 %372, 0
  br i1 %373, label %384, label %376
374:
  %375 = load ptr addrspace(1), ptr %30
  store ptr addrspace(1) %375, ptr %31
  store ptr addrspace(1) null, ptr %34
  br label %386
376:
  %377 = load ptr addrspace(1), ptr %c
  %378 = call double @_bal_tagged_to_float(ptr addrspace(1) %377), !dbg !47
  store double %378, ptr %c.6
  %379 = load double, ptr %32
  %380 = load double, ptr %c.6
  %381 = fsub double %379, %380
  store double %381, ptr %33
  %382 = load double, ptr %33
  %383 = call ptr addrspace(1) @_bal_float_to_tagged(double %382), !dbg !48
  store ptr addrspace(1) %383, ptr %34
  br label %386
384:
  %385 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %385, ptr %c.5
  store ptr addrspace(1) null, ptr %34
  br label %386
386:
  %387 = load ptr addrspace(1), ptr %34
  store ptr addrspace(1) %387, ptr %v4
  %388 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !49
  %389 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %388, i64 0, i32 3
  %390 = load ptr addrspace(1), ptr addrspace(1) %389, align 8
  %391 = bitcast ptr addrspace(1) %390 to ptr addrspace(1)
  %392 = load ptr addrspace(1), ptr %v4
  %393 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %391, i64 0, i64 0
  store ptr addrspace(1) %392, ptr addrspace(1) %393
  %394 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %388, i64 0, i32 1
  store i64 1, ptr addrspace(1) %394
  %395 = bitcast ptr addrspace(1) %388 to ptr addrspace(1)
  %396 = getelementptr i8, ptr addrspace(1) %395, i64 864691128455135236
  store ptr addrspace(1) %396, ptr %35
  %397 = load ptr addrspace(1), ptr %35
  call void @_Bb02ioprintln(ptr addrspace(1) %397), !dbg !50
  store ptr addrspace(1) null, ptr %36
  %398 = load ptr addrspace(1), ptr %b
  %399 = addrspacecast ptr addrspace(1) %398 to ptr
  %400 = ptrtoint ptr %399 to i64
  %401 = and i64 %400, 2233785415175766016
  %402 = icmp eq i64 %401, 0
  br i1 %402, label %411, label %403
403:
  %404 = load ptr addrspace(1), ptr %b
  %405 = call double @_bal_tagged_to_float(ptr addrspace(1) %404), !dbg !51
  store double %405, ptr %b.14
  %406 = load ptr addrspace(1), ptr %c
  %407 = addrspacecast ptr addrspace(1) %406 to ptr
  %408 = ptrtoint ptr %407 to i64
  %409 = and i64 %408, 2233785415175766016
  %410 = icmp eq i64 %409, 0
  br i1 %410, label %421, label %413
411:
  %412 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %412, ptr %b.13
  store ptr addrspace(1) null, ptr %38
  br label %423
413:
  %414 = load ptr addrspace(1), ptr %c
  %415 = call double @_bal_tagged_to_float(ptr addrspace(1) %414), !dbg !52
  store double %415, ptr %c.8
  %416 = load double, ptr %b.14
  %417 = load double, ptr %c.8
  %418 = fdiv double %416, %417
  store double %418, ptr %37
  %419 = load double, ptr %37
  %420 = call ptr addrspace(1) @_bal_float_to_tagged(double %419), !dbg !53
  store ptr addrspace(1) %420, ptr %38
  br label %423
421:
  %422 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %422, ptr %c.7
  store ptr addrspace(1) null, ptr %38
  br label %423
423:
  %424 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !54
  %425 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %424, i64 0, i32 3
  %426 = load ptr addrspace(1), ptr addrspace(1) %425, align 8
  %427 = bitcast ptr addrspace(1) %426 to ptr addrspace(1)
  %428 = load ptr addrspace(1), ptr %38
  %429 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %427, i64 0, i64 0
  store ptr addrspace(1) %428, ptr addrspace(1) %429
  %430 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %424, i64 0, i32 1
  store i64 1, ptr addrspace(1) %430
  %431 = bitcast ptr addrspace(1) %424 to ptr addrspace(1)
  %432 = getelementptr i8, ptr addrspace(1) %431, i64 864691128455135236
  store ptr addrspace(1) %432, ptr %39
  %433 = load ptr addrspace(1), ptr %39
  call void @_Bb02ioprintln(ptr addrspace(1) %433), !dbg !55
  store ptr addrspace(1) null, ptr %40
  %434 = load ptr addrspace(1), ptr %b
  %435 = addrspacecast ptr addrspace(1) %434 to ptr
  %436 = ptrtoint ptr %435 to i64
  %437 = and i64 %436, 2233785415175766016
  %438 = icmp eq i64 %437, 0
  br i1 %438, label %446, label %439
439:
  %440 = load ptr addrspace(1), ptr %b
  %441 = call double @_bal_tagged_to_float(ptr addrspace(1) %440), !dbg !56
  store double %441, ptr %b.16
  %442 = load double, ptr %b.16
  %443 = fdiv double %442, 3.0
  store double %443, ptr %41
  %444 = load double, ptr %41
  %445 = call ptr addrspace(1) @_bal_float_to_tagged(double %444), !dbg !57
  store ptr addrspace(1) %445, ptr %42
  br label %448
446:
  %447 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %447, ptr %b.15
  store ptr addrspace(1) null, ptr %42
  br label %448
448:
  %449 = load ptr addrspace(1), ptr %42
  store ptr addrspace(1) %449, ptr %v5
  %450 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !58
  %451 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %450, i64 0, i32 3
  %452 = load ptr addrspace(1), ptr addrspace(1) %451, align 8
  %453 = bitcast ptr addrspace(1) %452 to ptr addrspace(1)
  %454 = load ptr addrspace(1), ptr %v5
  %455 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %453, i64 0, i64 0
  store ptr addrspace(1) %454, ptr addrspace(1) %455
  %456 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %450, i64 0, i32 1
  store i64 1, ptr addrspace(1) %456
  %457 = bitcast ptr addrspace(1) %450 to ptr addrspace(1)
  %458 = getelementptr i8, ptr addrspace(1) %457, i64 864691128455135236
  store ptr addrspace(1) %458, ptr %43
  %459 = load ptr addrspace(1), ptr %43
  call void @_Bb02ioprintln(ptr addrspace(1) %459), !dbg !59
  store ptr addrspace(1) null, ptr %44
  %460 = load ptr addrspace(1), ptr %a
  %461 = addrspacecast ptr addrspace(1) %460 to ptr
  %462 = ptrtoint ptr %461 to i64
  %463 = and i64 %462, 2233785415175766016
  %464 = icmp eq i64 %463, 0
  br i1 %464, label %472, label %465
465:
  %466 = load ptr addrspace(1), ptr %a
  %467 = call double @_bal_tagged_to_float(ptr addrspace(1) %466), !dbg !60
  store double %467, ptr %a.14
  %468 = load double, ptr %a.14
  %469 = fneg double %468
  store double %469, ptr %45
  %470 = load double, ptr %45
  %471 = call ptr addrspace(1) @_bal_float_to_tagged(double %470), !dbg !61
  store ptr addrspace(1) %471, ptr %46
  br label %474
472:
  %473 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %473, ptr %a.13
  store ptr addrspace(1) null, ptr %46
  br label %474
474:
  %475 = load ptr addrspace(1), ptr %46
  store ptr addrspace(1) %475, ptr %v6
  %476 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !62
  %477 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %476, i64 0, i32 3
  %478 = load ptr addrspace(1), ptr addrspace(1) %477, align 8
  %479 = bitcast ptr addrspace(1) %478 to ptr addrspace(1)
  %480 = load ptr addrspace(1), ptr %v6
  %481 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %479, i64 0, i64 0
  store ptr addrspace(1) %480, ptr addrspace(1) %481
  %482 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %476, i64 0, i32 1
  store i64 1, ptr addrspace(1) %482
  %483 = bitcast ptr addrspace(1) %476 to ptr addrspace(1)
  %484 = getelementptr i8, ptr addrspace(1) %483, i64 864691128455135236
  store ptr addrspace(1) %484, ptr %47
  %485 = load ptr addrspace(1), ptr %47
  call void @_Bb02ioprintln(ptr addrspace(1) %485), !dbg !63
  store ptr addrspace(1) null, ptr %48
  %486 = load ptr addrspace(1), ptr %c
  %487 = addrspacecast ptr addrspace(1) %486 to ptr
  %488 = ptrtoint ptr %487 to i64
  %489 = and i64 %488, 2233785415175766016
  %490 = icmp eq i64 %489, 0
  br i1 %490, label %498, label %491
491:
  %492 = load ptr addrspace(1), ptr %c
  %493 = call double @_bal_tagged_to_float(ptr addrspace(1) %492), !dbg !64
  store double %493, ptr %c.10
  %494 = load double, ptr %c.10
  %495 = fneg double %494
  store double %495, ptr %49
  %496 = load double, ptr %49
  %497 = call ptr addrspace(1) @_bal_float_to_tagged(double %496), !dbg !65
  store ptr addrspace(1) %497, ptr %50
  br label %500
498:
  %499 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %499, ptr %c.9
  store ptr addrspace(1) null, ptr %50
  br label %500
500:
  %501 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !66
  %502 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %501, i64 0, i32 3
  %503 = load ptr addrspace(1), ptr addrspace(1) %502, align 8
  %504 = bitcast ptr addrspace(1) %503 to ptr addrspace(1)
  %505 = load ptr addrspace(1), ptr %50
  %506 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %504, i64 0, i64 0
  store ptr addrspace(1) %505, ptr addrspace(1) %506
  %507 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %501, i64 0, i32 1
  store i64 1, ptr addrspace(1) %507
  %508 = bitcast ptr addrspace(1) %501 to ptr addrspace(1)
  %509 = getelementptr i8, ptr addrspace(1) %508, i64 864691128455135236
  store ptr addrspace(1) %509, ptr %51
  %510 = load ptr addrspace(1), ptr %51
  call void @_Bb02ioprintln(ptr addrspace(1) %510), !dbg !67
  store ptr addrspace(1) null, ptr %52
  store double 13.0, ptr %d
  %511 = load ptr addrspace(1), ptr %a
  %512 = addrspacecast ptr addrspace(1) %511 to ptr
  %513 = ptrtoint ptr %512 to i64
  %514 = and i64 %513, 2233785415175766016
  %515 = icmp eq i64 %514, 0
  br i1 %515, label %524, label %516
516:
  %517 = load ptr addrspace(1), ptr %a
  %518 = call double @_bal_tagged_to_float(ptr addrspace(1) %517), !dbg !68
  store double %518, ptr %a.16
  %519 = load double, ptr %a.16
  %520 = load double, ptr %d
  %521 = fadd double %519, %520
  store double %521, ptr %53
  %522 = load double, ptr %53
  %523 = call ptr addrspace(1) @_bal_float_to_tagged(double %522), !dbg !69
  store ptr addrspace(1) %523, ptr %54
  br label %526
524:
  %525 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %525, ptr %a.15
  store ptr addrspace(1) null, ptr %54
  br label %526
526:
  %527 = load ptr addrspace(1), ptr %54
  store ptr addrspace(1) %527, ptr %v7
  %528 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !70
  %529 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %528, i64 0, i32 3
  %530 = load ptr addrspace(1), ptr addrspace(1) %529, align 8
  %531 = bitcast ptr addrspace(1) %530 to ptr addrspace(1)
  %532 = load ptr addrspace(1), ptr %v7
  %533 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %531, i64 0, i64 0
  store ptr addrspace(1) %532, ptr addrspace(1) %533
  %534 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %528, i64 0, i32 1
  store i64 1, ptr addrspace(1) %534
  %535 = bitcast ptr addrspace(1) %528 to ptr addrspace(1)
  %536 = getelementptr i8, ptr addrspace(1) %535, i64 864691128455135236
  store ptr addrspace(1) %536, ptr %55
  %537 = load ptr addrspace(1), ptr %55
  call void @_Bb02ioprintln(ptr addrspace(1) %537), !dbg !71
  store ptr addrspace(1) null, ptr %56
  %538 = load ptr addrspace(1), ptr %a
  %539 = addrspacecast ptr addrspace(1) %538 to ptr
  %540 = ptrtoint ptr %539 to i64
  %541 = and i64 %540, 2233785415175766016
  %542 = icmp eq i64 %541, 0
  br i1 %542, label %551, label %543
543:
  %544 = load ptr addrspace(1), ptr %a
  %545 = call double @_bal_tagged_to_float(ptr addrspace(1) %544), !dbg !72
  store double %545, ptr %a.18
  %546 = load ptr addrspace(1), ptr %b
  %547 = addrspacecast ptr addrspace(1) %546 to ptr
  %548 = ptrtoint ptr %547 to i64
  %549 = and i64 %548, 2233785415175766016
  %550 = icmp eq i64 %549, 0
  br i1 %550, label %561, label %553
551:
  %552 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %552, ptr %a.17
  store ptr addrspace(1) null, ptr %58
  br label %563
553:
  %554 = load ptr addrspace(1), ptr %b
  %555 = call double @_bal_tagged_to_float(ptr addrspace(1) %554), !dbg !73
  store double %555, ptr %b.18
  %556 = load double, ptr %a.18
  %557 = load double, ptr %b.18
  %558 = fadd double %556, %557
  store double %558, ptr %57
  %559 = load double, ptr %57
  %560 = call ptr addrspace(1) @_bal_float_to_tagged(double %559), !dbg !74
  store ptr addrspace(1) %560, ptr %58
  br label %563
561:
  %562 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %562, ptr %b.17
  store ptr addrspace(1) null, ptr %58
  br label %563
563:
  %564 = load ptr addrspace(1), ptr %58
  %565 = addrspacecast ptr addrspace(1) %564 to ptr
  %566 = ptrtoint ptr %565 to i64
  %567 = and i64 %566, 2233785415175766016
  %568 = icmp eq i64 %567, 0
  br i1 %568, label %577, label %569
569:
  %570 = load ptr addrspace(1), ptr %58
  %571 = call double @_bal_tagged_to_float(ptr addrspace(1) %570), !dbg !75
  store double %571, ptr %60
  %572 = load ptr addrspace(1), ptr %c
  %573 = addrspacecast ptr addrspace(1) %572 to ptr
  %574 = ptrtoint ptr %573 to i64
  %575 = and i64 %574, 2233785415175766016
  %576 = icmp eq i64 %575, 0
  br i1 %576, label %587, label %579
577:
  %578 = load ptr addrspace(1), ptr %58
  store ptr addrspace(1) %578, ptr %59
  store ptr addrspace(1) null, ptr %62
  br label %589
579:
  %580 = load ptr addrspace(1), ptr %c
  %581 = call double @_bal_tagged_to_float(ptr addrspace(1) %580), !dbg !76
  store double %581, ptr %c.12
  %582 = load double, ptr %60
  %583 = load double, ptr %c.12
  %584 = fadd double %582, %583
  store double %584, ptr %61
  %585 = load double, ptr %61
  %586 = call ptr addrspace(1) @_bal_float_to_tagged(double %585), !dbg !77
  store ptr addrspace(1) %586, ptr %62
  br label %589
587:
  %588 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %588, ptr %c.11
  store ptr addrspace(1) null, ptr %62
  br label %589
589:
  %590 = load ptr addrspace(1), ptr %62
  %591 = addrspacecast ptr addrspace(1) %590 to ptr
  %592 = ptrtoint ptr %591 to i64
  %593 = and i64 %592, 2233785415175766016
  %594 = icmp eq i64 %593, 0
  br i1 %594, label %603, label %595
595:
  %596 = load ptr addrspace(1), ptr %62
  %597 = call double @_bal_tagged_to_float(ptr addrspace(1) %596), !dbg !78
  store double %597, ptr %64
  %598 = load double, ptr %64
  %599 = load double, ptr %d
  %600 = fadd double %598, %599
  store double %600, ptr %65
  %601 = load double, ptr %65
  %602 = call ptr addrspace(1) @_bal_float_to_tagged(double %601), !dbg !79
  store ptr addrspace(1) %602, ptr %66
  br label %605
603:
  %604 = load ptr addrspace(1), ptr %62
  store ptr addrspace(1) %604, ptr %63
  store ptr addrspace(1) null, ptr %66
  br label %605
605:
  %606 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !80
  %607 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %606, i64 0, i32 3
  %608 = load ptr addrspace(1), ptr addrspace(1) %607, align 8
  %609 = bitcast ptr addrspace(1) %608 to ptr addrspace(1)
  %610 = load ptr addrspace(1), ptr %66
  %611 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %609, i64 0, i64 0
  store ptr addrspace(1) %610, ptr addrspace(1) %611
  %612 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %606, i64 0, i32 1
  store i64 1, ptr addrspace(1) %612
  %613 = bitcast ptr addrspace(1) %606 to ptr addrspace(1)
  %614 = getelementptr i8, ptr addrspace(1) %613, i64 864691128455135236
  store ptr addrspace(1) %614, ptr %67
  %615 = load ptr addrspace(1), ptr %67
  call void @_Bb02ioprintln(ptr addrspace(1) %615), !dbg !81
  store ptr addrspace(1) null, ptr %68
  store ptr addrspace(1) null, ptr %e
  %616 = load ptr addrspace(1), ptr %a
  %617 = addrspacecast ptr addrspace(1) %616 to ptr
  %618 = ptrtoint ptr %617 to i64
  %619 = and i64 %618, 2233785415175766016
  %620 = icmp eq i64 %619, 0
  br i1 %620, label %629, label %621
621:
  %622 = load ptr addrspace(1), ptr %a
  %623 = call double @_bal_tagged_to_float(ptr addrspace(1) %622), !dbg !82
  store double %623, ptr %a.20
  %624 = load ptr addrspace(1), ptr %e
  %625 = addrspacecast ptr addrspace(1) %624 to ptr
  %626 = ptrtoint ptr %625 to i64
  %627 = and i64 %626, 2233785415175766016
  %628 = icmp eq i64 %627, 0
  br i1 %628, label %639, label %631
629:
  %630 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %630, ptr %a.19
  store ptr addrspace(1) null, ptr %70
  br label %641
631:
  %632 = load ptr addrspace(1), ptr %e
  %633 = call double @_bal_tagged_to_float(ptr addrspace(1) %632), !dbg !83
  store double %633, ptr %e.2
  %634 = load double, ptr %a.20
  %635 = load double, ptr %e.2
  %636 = fadd double %634, %635
  store double %636, ptr %69
  %637 = load double, ptr %69
  %638 = call ptr addrspace(1) @_bal_float_to_tagged(double %637), !dbg !84
  store ptr addrspace(1) %638, ptr %70
  br label %641
639:
  %640 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %640, ptr %e.1
  store ptr addrspace(1) null, ptr %70
  br label %641
641:
  %642 = load ptr addrspace(1), ptr %70
  store ptr addrspace(1) %642, ptr %v8
  %643 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !85
  %644 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %643, i64 0, i32 3
  %645 = load ptr addrspace(1), ptr addrspace(1) %644, align 8
  %646 = bitcast ptr addrspace(1) %645 to ptr addrspace(1)
  %647 = load ptr addrspace(1), ptr %v8
  %648 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %646, i64 0, i64 0
  store ptr addrspace(1) %647, ptr addrspace(1) %648
  %649 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %643, i64 0, i32 1
  store i64 1, ptr addrspace(1) %649
  %650 = bitcast ptr addrspace(1) %643 to ptr addrspace(1)
  %651 = getelementptr i8, ptr addrspace(1) %650, i64 864691128455135236
  store ptr addrspace(1) %651, ptr %71
  %652 = load ptr addrspace(1), ptr %71
  call void @_Bb02ioprintln(ptr addrspace(1) %652), !dbg !86
  store ptr addrspace(1) null, ptr %72
  %653 = load ptr addrspace(1), ptr %a
  %654 = addrspacecast ptr addrspace(1) %653 to ptr
  %655 = ptrtoint ptr %654 to i64
  %656 = and i64 %655, 2233785415175766016
  %657 = icmp eq i64 %656, 0
  br i1 %657, label %666, label %658
658:
  %659 = load ptr addrspace(1), ptr %a
  %660 = call double @_bal_tagged_to_float(ptr addrspace(1) %659), !dbg !87
  store double %660, ptr %a.22
  %661 = load ptr addrspace(1), ptr %b
  %662 = addrspacecast ptr addrspace(1) %661 to ptr
  %663 = ptrtoint ptr %662 to i64
  %664 = and i64 %663, 2233785415175766016
  %665 = icmp eq i64 %664, 0
  br i1 %665, label %676, label %668
666:
  %667 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %667, ptr %a.21
  store ptr addrspace(1) null, ptr %74
  br label %678
668:
  %669 = load ptr addrspace(1), ptr %b
  %670 = call double @_bal_tagged_to_float(ptr addrspace(1) %669), !dbg !88
  store double %670, ptr %b.20
  %671 = load double, ptr %a.22
  %672 = load double, ptr %b.20
  %673 = fadd double %671, %672
  store double %673, ptr %73
  %674 = load double, ptr %73
  %675 = call ptr addrspace(1) @_bal_float_to_tagged(double %674), !dbg !89
  store ptr addrspace(1) %675, ptr %74
  br label %678
676:
  %677 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %677, ptr %b.19
  store ptr addrspace(1) null, ptr %74
  br label %678
678:
  %679 = load ptr addrspace(1), ptr %74
  %680 = addrspacecast ptr addrspace(1) %679 to ptr
  %681 = ptrtoint ptr %680 to i64
  %682 = and i64 %681, 2233785415175766016
  %683 = icmp eq i64 %682, 0
  br i1 %683, label %692, label %684
684:
  %685 = load ptr addrspace(1), ptr %74
  %686 = call double @_bal_tagged_to_float(ptr addrspace(1) %685), !dbg !90
  store double %686, ptr %76
  %687 = load ptr addrspace(1), ptr %c
  %688 = addrspacecast ptr addrspace(1) %687 to ptr
  %689 = ptrtoint ptr %688 to i64
  %690 = and i64 %689, 2233785415175766016
  %691 = icmp eq i64 %690, 0
  br i1 %691, label %702, label %694
692:
  %693 = load ptr addrspace(1), ptr %74
  store ptr addrspace(1) %693, ptr %75
  store ptr addrspace(1) null, ptr %78
  br label %704
694:
  %695 = load ptr addrspace(1), ptr %c
  %696 = call double @_bal_tagged_to_float(ptr addrspace(1) %695), !dbg !91
  store double %696, ptr %c.14
  %697 = load double, ptr %76
  %698 = load double, ptr %c.14
  %699 = fadd double %697, %698
  store double %699, ptr %77
  %700 = load double, ptr %77
  %701 = call ptr addrspace(1) @_bal_float_to_tagged(double %700), !dbg !92
  store ptr addrspace(1) %701, ptr %78
  br label %704
702:
  %703 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %703, ptr %c.13
  store ptr addrspace(1) null, ptr %78
  br label %704
704:
  %705 = load ptr addrspace(1), ptr %78
  %706 = addrspacecast ptr addrspace(1) %705 to ptr
  %707 = ptrtoint ptr %706 to i64
  %708 = and i64 %707, 2233785415175766016
  %709 = icmp eq i64 %708, 0
  br i1 %709, label %718, label %710
710:
  %711 = load ptr addrspace(1), ptr %78
  %712 = call double @_bal_tagged_to_float(ptr addrspace(1) %711), !dbg !93
  store double %712, ptr %80
  %713 = load double, ptr %80
  %714 = load double, ptr %d
  %715 = fadd double %713, %714
  store double %715, ptr %81
  %716 = load double, ptr %81
  %717 = call ptr addrspace(1) @_bal_float_to_tagged(double %716), !dbg !94
  store ptr addrspace(1) %717, ptr %82
  br label %720
718:
  %719 = load ptr addrspace(1), ptr %78
  store ptr addrspace(1) %719, ptr %79
  store ptr addrspace(1) null, ptr %82
  br label %720
720:
  %721 = load ptr addrspace(1), ptr %82
  %722 = addrspacecast ptr addrspace(1) %721 to ptr
  %723 = ptrtoint ptr %722 to i64
  %724 = and i64 %723, 2233785415175766016
  %725 = icmp eq i64 %724, 0
  br i1 %725, label %734, label %726
726:
  %727 = load ptr addrspace(1), ptr %82
  %728 = call double @_bal_tagged_to_float(ptr addrspace(1) %727), !dbg !95
  store double %728, ptr %84
  %729 = load ptr addrspace(1), ptr %e
  %730 = addrspacecast ptr addrspace(1) %729 to ptr
  %731 = ptrtoint ptr %730 to i64
  %732 = and i64 %731, 2233785415175766016
  %733 = icmp eq i64 %732, 0
  br i1 %733, label %744, label %736
734:
  %735 = load ptr addrspace(1), ptr %82
  store ptr addrspace(1) %735, ptr %83
  store ptr addrspace(1) null, ptr %86
  br label %746
736:
  %737 = load ptr addrspace(1), ptr %e
  %738 = call double @_bal_tagged_to_float(ptr addrspace(1) %737), !dbg !96
  store double %738, ptr %e.4
  %739 = load double, ptr %84
  %740 = load double, ptr %e.4
  %741 = fadd double %739, %740
  store double %741, ptr %85
  %742 = load double, ptr %85
  %743 = call ptr addrspace(1) @_bal_float_to_tagged(double %742), !dbg !97
  store ptr addrspace(1) %743, ptr %86
  br label %746
744:
  %745 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %745, ptr %e.3
  store ptr addrspace(1) null, ptr %86
  br label %746
746:
  %747 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !98
  %748 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %747, i64 0, i32 3
  %749 = load ptr addrspace(1), ptr addrspace(1) %748, align 8
  %750 = bitcast ptr addrspace(1) %749 to ptr addrspace(1)
  %751 = load ptr addrspace(1), ptr %86
  %752 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %750, i64 0, i64 0
  store ptr addrspace(1) %751, ptr addrspace(1) %752
  %753 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %747, i64 0, i32 1
  store i64 1, ptr addrspace(1) %753
  %754 = bitcast ptr addrspace(1) %747 to ptr addrspace(1)
  %755 = getelementptr i8, ptr addrspace(1) %754, i64 864691128455135236
  store ptr addrspace(1) %755, ptr %87
  %756 = load ptr addrspace(1), ptr %87
  call void @_Bb02ioprintln(ptr addrspace(1) %756), !dbg !99
  store ptr addrspace(1) null, ptr %88
  %757 = load ptr addrspace(1), ptr %a
  %758 = addrspacecast ptr addrspace(1) %757 to ptr
  %759 = ptrtoint ptr %758 to i64
  %760 = and i64 %759, 2233785415175766016
  %761 = icmp eq i64 %760, 0
  br i1 %761, label %769, label %762
762:
  %763 = load ptr addrspace(1), ptr %a
  %764 = call double @_bal_tagged_to_float(ptr addrspace(1) %763), !dbg !100
  store double %764, ptr %a.24
  %765 = load double, ptr %a.24
  %766 = fneg double %765
  store double %766, ptr %89
  %767 = load double, ptr %89
  %768 = call ptr addrspace(1) @_bal_float_to_tagged(double %767), !dbg !101
  store ptr addrspace(1) %768, ptr %90
  br label %771
769:
  %770 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %770, ptr %a.23
  store ptr addrspace(1) null, ptr %90
  br label %771
771:
  %772 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !102
  %773 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %772, i64 0, i32 3
  %774 = load ptr addrspace(1), ptr addrspace(1) %773, align 8
  %775 = bitcast ptr addrspace(1) %774 to ptr addrspace(1)
  %776 = load ptr addrspace(1), ptr %90
  %777 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %775, i64 0, i64 0
  store ptr addrspace(1) %776, ptr addrspace(1) %777
  %778 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %772, i64 0, i32 1
  store i64 1, ptr addrspace(1) %778
  %779 = bitcast ptr addrspace(1) %772 to ptr addrspace(1)
  %780 = getelementptr i8, ptr addrspace(1) %779, i64 864691128455135236
  store ptr addrspace(1) %780, ptr %91
  %781 = load ptr addrspace(1), ptr %91
  call void @_Bb02ioprintln(ptr addrspace(1) %781), !dbg !103
  store ptr addrspace(1) null, ptr %92
  ret void
782:
  %783 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %783), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-nillift/2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 2, column: 16, scope: !5)
!9 = !DILocation(line: 3, column: 13, scope: !5)
!10 = !DILocation(line: 4, column: 13, scope: !5)
!11 = !DILocation(line: 5, column: 13, scope: !5)
!12 = !DILocation(line: 7, column: 18, scope: !5)
!13 = !DILocation(line: 7, column: 18, scope: !5)
!14 = !DILocation(line: 7, column: 18, scope: !5)
!15 = !DILocation(line: 8, column: 15, scope: !5)
!16 = !DILocation(line: 8, column: 4, scope: !5)
!17 = !DILocation(line: 9, column: 17, scope: !5)
!18 = !DILocation(line: 9, column: 17, scope: !5)
!19 = !DILocation(line: 9, column: 17, scope: !5)
!20 = !DILocation(line: 9, column: 15, scope: !5)
!21 = !DILocation(line: 9, column: 4, scope: !5)
!22 = !DILocation(line: 11, column: 18, scope: !5)
!23 = !DILocation(line: 11, column: 18, scope: !5)
!24 = !DILocation(line: 11, column: 18, scope: !5)
!25 = !DILocation(line: 11, column: 22, scope: !5)
!26 = !DILocation(line: 11, column: 22, scope: !5)
!27 = !DILocation(line: 11, column: 22, scope: !5)
!28 = !DILocation(line: 12, column: 15, scope: !5)
!29 = !DILocation(line: 12, column: 4, scope: !5)
!30 = !DILocation(line: 13, column: 17, scope: !5)
!31 = !DILocation(line: 13, column: 17, scope: !5)
!32 = !DILocation(line: 13, column: 17, scope: !5)
!33 = !DILocation(line: 13, column: 21, scope: !5)
!34 = !DILocation(line: 13, column: 21, scope: !5)
!35 = !DILocation(line: 13, column: 21, scope: !5)
!36 = !DILocation(line: 13, column: 15, scope: !5)
!37 = !DILocation(line: 13, column: 4, scope: !5)
!38 = !DILocation(line: 15, column: 18, scope: !5)
!39 = !DILocation(line: 15, column: 18, scope: !5)
!40 = !DILocation(line: 15, column: 18, scope: !5)
!41 = !DILocation(line: 16, column: 15, scope: !5)
!42 = !DILocation(line: 16, column: 4, scope: !5)
!43 = !DILocation(line: 18, column: 18, scope: !5)
!44 = !DILocation(line: 18, column: 18, scope: !5)
!45 = !DILocation(line: 18, column: 18, scope: !5)
!46 = !DILocation(line: 18, column: 22, scope: !5)
!47 = !DILocation(line: 18, column: 22, scope: !5)
!48 = !DILocation(line: 18, column: 22, scope: !5)
!49 = !DILocation(line: 19, column: 15, scope: !5)
!50 = !DILocation(line: 19, column: 4, scope: !5)
!51 = !DILocation(line: 21, column: 17, scope: !5)
!52 = !DILocation(line: 21, column: 17, scope: !5)
!53 = !DILocation(line: 21, column: 17, scope: !5)
!54 = !DILocation(line: 21, column: 15, scope: !5)
!55 = !DILocation(line: 21, column: 4, scope: !5)
!56 = !DILocation(line: 23, column: 18, scope: !5)
!57 = !DILocation(line: 23, column: 18, scope: !5)
!58 = !DILocation(line: 24, column: 15, scope: !5)
!59 = !DILocation(line: 24, column: 4, scope: !5)
!60 = !DILocation(line: 26, column: 16, scope: !5)
!61 = !DILocation(line: 26, column: 16, scope: !5)
!62 = !DILocation(line: 27, column: 15, scope: !5)
!63 = !DILocation(line: 27, column: 4, scope: !5)
!64 = !DILocation(line: 28, column: 15, scope: !5)
!65 = !DILocation(line: 28, column: 15, scope: !5)
!66 = !DILocation(line: 28, column: 15, scope: !5)
!67 = !DILocation(line: 28, column: 4, scope: !5)
!68 = !DILocation(line: 31, column: 18, scope: !5)
!69 = !DILocation(line: 31, column: 18, scope: !5)
!70 = !DILocation(line: 32, column: 15, scope: !5)
!71 = !DILocation(line: 32, column: 4, scope: !5)
!72 = !DILocation(line: 33, column: 17, scope: !5)
!73 = !DILocation(line: 33, column: 17, scope: !5)
!74 = !DILocation(line: 33, column: 17, scope: !5)
!75 = !DILocation(line: 33, column: 21, scope: !5)
!76 = !DILocation(line: 33, column: 21, scope: !5)
!77 = !DILocation(line: 33, column: 21, scope: !5)
!78 = !DILocation(line: 33, column: 25, scope: !5)
!79 = !DILocation(line: 33, column: 25, scope: !5)
!80 = !DILocation(line: 33, column: 15, scope: !5)
!81 = !DILocation(line: 33, column: 4, scope: !5)
!82 = !DILocation(line: 36, column: 18, scope: !5)
!83 = !DILocation(line: 36, column: 18, scope: !5)
!84 = !DILocation(line: 36, column: 18, scope: !5)
!85 = !DILocation(line: 37, column: 15, scope: !5)
!86 = !DILocation(line: 37, column: 4, scope: !5)
!87 = !DILocation(line: 38, column: 17, scope: !5)
!88 = !DILocation(line: 38, column: 17, scope: !5)
!89 = !DILocation(line: 38, column: 17, scope: !5)
!90 = !DILocation(line: 38, column: 21, scope: !5)
!91 = !DILocation(line: 38, column: 21, scope: !5)
!92 = !DILocation(line: 38, column: 21, scope: !5)
!93 = !DILocation(line: 38, column: 25, scope: !5)
!94 = !DILocation(line: 38, column: 25, scope: !5)
!95 = !DILocation(line: 38, column: 29, scope: !5)
!96 = !DILocation(line: 38, column: 29, scope: !5)
!97 = !DILocation(line: 38, column: 29, scope: !5)
!98 = !DILocation(line: 38, column: 15, scope: !5)
!99 = !DILocation(line: 38, column: 4, scope: !5)
!100 = !DILocation(line: 40, column: 15, scope: !5)
!101 = !DILocation(line: 40, column: 15, scope: !5)
!102 = !DILocation(line: 40, column: 15, scope: !5)
!103 = !DILocation(line: 40, column: 4, scope: !5)
