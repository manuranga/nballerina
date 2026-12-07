@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %c = alloca ptr addrspace(1)
  %v1 = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca i64
  %b.1 = alloca ptr addrspace(1)
  %b.2 = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %a.3 = alloca ptr addrspace(1)
  %a.4 = alloca i64
  %b.3 = alloca ptr addrspace(1)
  %b.4 = alloca i64
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %c.1 = alloca ptr addrspace(1)
  %c.2 = alloca i64
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %d = alloca ptr addrspace(1)
  %v2 = alloca ptr addrspace(1)
  %a.5 = alloca ptr addrspace(1)
  %a.6 = alloca i64
  %d.1 = alloca ptr addrspace(1)
  %d.2 = alloca i64
  %13 = alloca i64
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %a.7 = alloca ptr addrspace(1)
  %a.8 = alloca i64
  %b.5 = alloca ptr addrspace(1)
  %b.6 = alloca i64
  %17 = alloca i64
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca i64
  %c.3 = alloca ptr addrspace(1)
  %c.4 = alloca i64
  %21 = alloca i64
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca i64
  %d.3 = alloca ptr addrspace(1)
  %d.4 = alloca i64
  %25 = alloca i64
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %v3 = alloca ptr addrspace(1)
  %c.5 = alloca ptr addrspace(1)
  %c.6 = alloca i64
  %b.7 = alloca ptr addrspace(1)
  %b.8 = alloca i64
  %29 = alloca i64
  %30 = alloca ptr addrspace(1)
  %31 = alloca ptr addrspace(1)
  %32 = alloca ptr addrspace(1)
  %33 = alloca i8
  %34 = load ptr, ptr @_bal_stack_guard
  %35 = icmp ult ptr %33, %34
  br i1 %35, label %308, label %36
36:
  %37 = and i64 72057594037927935, 4
  %38 = or i64 2449958197289549824, %37
  %39 = getelementptr i8, ptr addrspace(1) null, i64 %38
  store ptr addrspace(1) %39, ptr %a
  %40 = and i64 72057594037927935, 2
  %41 = or i64 2449958197289549824, %40
  %42 = getelementptr i8, ptr addrspace(1) null, i64 %41
  store ptr addrspace(1) %42, ptr %b
  %43 = and i64 72057594037927935, 1
  %44 = or i64 2449958197289549824, %43
  %45 = getelementptr i8, ptr addrspace(1) null, i64 %44
  store ptr addrspace(1) %45, ptr %c
  %46 = load ptr addrspace(1), ptr %a
  %47 = addrspacecast ptr addrspace(1) %46 to ptr
  %48 = ptrtoint ptr %47 to i64
  %49 = and i64 %48, 2233785415175766016
  %50 = icmp eq i64 %49, 0
  br i1 %50, label %59, label %51
51:
  %52 = load ptr addrspace(1), ptr %a
  %53 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %52), !dbg !9
  store i64 %53, ptr %a.2
  %54 = load ptr addrspace(1), ptr %b
  %55 = addrspacecast ptr addrspace(1) %54 to ptr
  %56 = ptrtoint ptr %55 to i64
  %57 = and i64 %56, 2233785415175766016
  %58 = icmp eq i64 %57, 0
  br i1 %58, label %69, label %61
59:
  %60 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %60, ptr %a.1
  store ptr addrspace(1) null, ptr %2
  br label %71
61:
  %62 = load ptr addrspace(1), ptr %b
  %63 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %62), !dbg !10
  store i64 %63, ptr %b.2
  %64 = load i64, ptr %a.2
  %65 = load i64, ptr %b.2
  %66 = or i64 %64, %65
  store i64 %66, ptr %1
  %67 = load i64, ptr %1
  %68 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %67), !dbg !11
  store ptr addrspace(1) %68, ptr %2
  br label %71
69:
  %70 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %70, ptr %b.1
  store ptr addrspace(1) null, ptr %2
  br label %71
71:
  %72 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %72, ptr %v1
  %73 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !12
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %73, i64 0, i32 3
  %75 = load ptr addrspace(1), ptr addrspace(1) %74, align 8
  %76 = bitcast ptr addrspace(1) %75 to ptr addrspace(1)
  %77 = load ptr addrspace(1), ptr %v1
  %78 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %76, i64 0, i64 0
  store ptr addrspace(1) %77, ptr addrspace(1) %78
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %73, i64 0, i32 1
  store i64 1, ptr addrspace(1) %79
  %80 = bitcast ptr addrspace(1) %73 to ptr addrspace(1)
  %81 = getelementptr i8, ptr addrspace(1) %80, i64 864691128455135236
  store ptr addrspace(1) %81, ptr %3
  %82 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %82), !dbg !13
  store ptr addrspace(1) null, ptr %4
  %83 = load ptr addrspace(1), ptr %a
  %84 = addrspacecast ptr addrspace(1) %83 to ptr
  %85 = ptrtoint ptr %84 to i64
  %86 = and i64 %85, 2233785415175766016
  %87 = icmp eq i64 %86, 0
  br i1 %87, label %96, label %88
88:
  %89 = load ptr addrspace(1), ptr %a
  %90 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %89), !dbg !14
  store i64 %90, ptr %a.4
  %91 = load ptr addrspace(1), ptr %b
  %92 = addrspacecast ptr addrspace(1) %91 to ptr
  %93 = ptrtoint ptr %92 to i64
  %94 = and i64 %93, 2233785415175766016
  %95 = icmp eq i64 %94, 0
  br i1 %95, label %106, label %98
96:
  %97 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %97, ptr %a.3
  store ptr addrspace(1) null, ptr %6
  br label %108
98:
  %99 = load ptr addrspace(1), ptr %b
  %100 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %99), !dbg !15
  store i64 %100, ptr %b.4
  %101 = load i64, ptr %a.4
  %102 = load i64, ptr %b.4
  %103 = or i64 %101, %102
  store i64 %103, ptr %5
  %104 = load i64, ptr %5
  %105 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %104), !dbg !16
  store ptr addrspace(1) %105, ptr %6
  br label %108
106:
  %107 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %107, ptr %b.3
  store ptr addrspace(1) null, ptr %6
  br label %108
108:
  %109 = load ptr addrspace(1), ptr %6
  %110 = addrspacecast ptr addrspace(1) %109 to ptr
  %111 = ptrtoint ptr %110 to i64
  %112 = and i64 %111, 2233785415175766016
  %113 = icmp eq i64 %112, 0
  br i1 %113, label %122, label %114
114:
  %115 = load ptr addrspace(1), ptr %6
  %116 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %115), !dbg !17
  store i64 %116, ptr %8
  %117 = load ptr addrspace(1), ptr %c
  %118 = addrspacecast ptr addrspace(1) %117 to ptr
  %119 = ptrtoint ptr %118 to i64
  %120 = and i64 %119, 2233785415175766016
  %121 = icmp eq i64 %120, 0
  br i1 %121, label %132, label %124
122:
  %123 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %123, ptr %7
  store ptr addrspace(1) null, ptr %10
  br label %134
124:
  %125 = load ptr addrspace(1), ptr %c
  %126 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %125), !dbg !18
  store i64 %126, ptr %c.2
  %127 = load i64, ptr %8
  %128 = load i64, ptr %c.2
  %129 = or i64 %127, %128
  store i64 %129, ptr %9
  %130 = load i64, ptr %9
  %131 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %130), !dbg !19
  store ptr addrspace(1) %131, ptr %10
  br label %134
132:
  %133 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %133, ptr %c.1
  store ptr addrspace(1) null, ptr %10
  br label %134
134:
  %135 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !20
  %136 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %135, i64 0, i32 3
  %137 = load ptr addrspace(1), ptr addrspace(1) %136, align 8
  %138 = bitcast ptr addrspace(1) %137 to ptr addrspace(1)
  %139 = load ptr addrspace(1), ptr %10
  %140 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %138, i64 0, i64 0
  store ptr addrspace(1) %139, ptr addrspace(1) %140
  %141 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %135, i64 0, i32 1
  store i64 1, ptr addrspace(1) %141
  %142 = bitcast ptr addrspace(1) %135 to ptr addrspace(1)
  %143 = getelementptr i8, ptr addrspace(1) %142, i64 864691128455135236
  store ptr addrspace(1) %143, ptr %11
  %144 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %144), !dbg !21
  store ptr addrspace(1) null, ptr %12
  store ptr addrspace(1) null, ptr %d
  %145 = load ptr addrspace(1), ptr %a
  %146 = addrspacecast ptr addrspace(1) %145 to ptr
  %147 = ptrtoint ptr %146 to i64
  %148 = and i64 %147, 2233785415175766016
  %149 = icmp eq i64 %148, 0
  br i1 %149, label %158, label %150
150:
  %151 = load ptr addrspace(1), ptr %a
  %152 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %151), !dbg !22
  store i64 %152, ptr %a.6
  %153 = load ptr addrspace(1), ptr %d
  %154 = addrspacecast ptr addrspace(1) %153 to ptr
  %155 = ptrtoint ptr %154 to i64
  %156 = and i64 %155, 2233785415175766016
  %157 = icmp eq i64 %156, 0
  br i1 %157, label %168, label %160
158:
  %159 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %159, ptr %a.5
  store ptr addrspace(1) null, ptr %14
  br label %170
160:
  %161 = load ptr addrspace(1), ptr %d
  %162 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %161), !dbg !23
  store i64 %162, ptr %d.2
  %163 = load i64, ptr %a.6
  %164 = load i64, ptr %d.2
  %165 = or i64 %163, %164
  store i64 %165, ptr %13
  %166 = load i64, ptr %13
  %167 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %166), !dbg !24
  store ptr addrspace(1) %167, ptr %14
  br label %170
168:
  %169 = load ptr addrspace(1), ptr %d
  store ptr addrspace(1) %169, ptr %d.1
  store ptr addrspace(1) null, ptr %14
  br label %170
170:
  %171 = load ptr addrspace(1), ptr %14
  store ptr addrspace(1) %171, ptr %v2
  %172 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !25
  %173 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %172, i64 0, i32 3
  %174 = load ptr addrspace(1), ptr addrspace(1) %173, align 8
  %175 = bitcast ptr addrspace(1) %174 to ptr addrspace(1)
  %176 = load ptr addrspace(1), ptr %v2
  %177 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %175, i64 0, i64 0
  store ptr addrspace(1) %176, ptr addrspace(1) %177
  %178 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %172, i64 0, i32 1
  store i64 1, ptr addrspace(1) %178
  %179 = bitcast ptr addrspace(1) %172 to ptr addrspace(1)
  %180 = getelementptr i8, ptr addrspace(1) %179, i64 864691128455135236
  store ptr addrspace(1) %180, ptr %15
  %181 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %181), !dbg !26
  store ptr addrspace(1) null, ptr %16
  %182 = load ptr addrspace(1), ptr %a
  %183 = addrspacecast ptr addrspace(1) %182 to ptr
  %184 = ptrtoint ptr %183 to i64
  %185 = and i64 %184, 2233785415175766016
  %186 = icmp eq i64 %185, 0
  br i1 %186, label %195, label %187
187:
  %188 = load ptr addrspace(1), ptr %a
  %189 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %188), !dbg !27
  store i64 %189, ptr %a.8
  %190 = load ptr addrspace(1), ptr %b
  %191 = addrspacecast ptr addrspace(1) %190 to ptr
  %192 = ptrtoint ptr %191 to i64
  %193 = and i64 %192, 2233785415175766016
  %194 = icmp eq i64 %193, 0
  br i1 %194, label %205, label %197
195:
  %196 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %196, ptr %a.7
  store ptr addrspace(1) null, ptr %18
  br label %207
197:
  %198 = load ptr addrspace(1), ptr %b
  %199 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %198), !dbg !28
  store i64 %199, ptr %b.6
  %200 = load i64, ptr %a.8
  %201 = load i64, ptr %b.6
  %202 = or i64 %200, %201
  store i64 %202, ptr %17
  %203 = load i64, ptr %17
  %204 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %203), !dbg !29
  store ptr addrspace(1) %204, ptr %18
  br label %207
205:
  %206 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %206, ptr %b.5
  store ptr addrspace(1) null, ptr %18
  br label %207
207:
  %208 = load ptr addrspace(1), ptr %18
  %209 = addrspacecast ptr addrspace(1) %208 to ptr
  %210 = ptrtoint ptr %209 to i64
  %211 = and i64 %210, 2233785415175766016
  %212 = icmp eq i64 %211, 0
  br i1 %212, label %221, label %213
213:
  %214 = load ptr addrspace(1), ptr %18
  %215 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %214), !dbg !30
  store i64 %215, ptr %20
  %216 = load ptr addrspace(1), ptr %c
  %217 = addrspacecast ptr addrspace(1) %216 to ptr
  %218 = ptrtoint ptr %217 to i64
  %219 = and i64 %218, 2233785415175766016
  %220 = icmp eq i64 %219, 0
  br i1 %220, label %231, label %223
221:
  %222 = load ptr addrspace(1), ptr %18
  store ptr addrspace(1) %222, ptr %19
  store ptr addrspace(1) null, ptr %22
  br label %233
223:
  %224 = load ptr addrspace(1), ptr %c
  %225 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %224), !dbg !31
  store i64 %225, ptr %c.4
  %226 = load i64, ptr %20
  %227 = load i64, ptr %c.4
  %228 = or i64 %226, %227
  store i64 %228, ptr %21
  %229 = load i64, ptr %21
  %230 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %229), !dbg !32
  store ptr addrspace(1) %230, ptr %22
  br label %233
231:
  %232 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %232, ptr %c.3
  store ptr addrspace(1) null, ptr %22
  br label %233
233:
  %234 = load ptr addrspace(1), ptr %22
  %235 = addrspacecast ptr addrspace(1) %234 to ptr
  %236 = ptrtoint ptr %235 to i64
  %237 = and i64 %236, 2233785415175766016
  %238 = icmp eq i64 %237, 0
  br i1 %238, label %247, label %239
239:
  %240 = load ptr addrspace(1), ptr %22
  %241 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %240), !dbg !33
  store i64 %241, ptr %24
  %242 = load ptr addrspace(1), ptr %d
  %243 = addrspacecast ptr addrspace(1) %242 to ptr
  %244 = ptrtoint ptr %243 to i64
  %245 = and i64 %244, 2233785415175766016
  %246 = icmp eq i64 %245, 0
  br i1 %246, label %257, label %249
247:
  %248 = load ptr addrspace(1), ptr %22
  store ptr addrspace(1) %248, ptr %23
  store ptr addrspace(1) null, ptr %26
  br label %259
249:
  %250 = load ptr addrspace(1), ptr %d
  %251 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %250), !dbg !34
  store i64 %251, ptr %d.4
  %252 = load i64, ptr %24
  %253 = load i64, ptr %d.4
  %254 = or i64 %252, %253
  store i64 %254, ptr %25
  %255 = load i64, ptr %25
  %256 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %255), !dbg !35
  store ptr addrspace(1) %256, ptr %26
  br label %259
257:
  %258 = load ptr addrspace(1), ptr %d
  store ptr addrspace(1) %258, ptr %d.3
  store ptr addrspace(1) null, ptr %26
  br label %259
259:
  %260 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !36
  %261 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %260, i64 0, i32 3
  %262 = load ptr addrspace(1), ptr addrspace(1) %261, align 8
  %263 = bitcast ptr addrspace(1) %262 to ptr addrspace(1)
  %264 = load ptr addrspace(1), ptr %26
  %265 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %263, i64 0, i64 0
  store ptr addrspace(1) %264, ptr addrspace(1) %265
  %266 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %260, i64 0, i32 1
  store i64 1, ptr addrspace(1) %266
  %267 = bitcast ptr addrspace(1) %260 to ptr addrspace(1)
  %268 = getelementptr i8, ptr addrspace(1) %267, i64 864691128455135236
  store ptr addrspace(1) %268, ptr %27
  %269 = load ptr addrspace(1), ptr %27
  call void @_Bb02ioprintln(ptr addrspace(1) %269), !dbg !37
  store ptr addrspace(1) null, ptr %28
  %270 = load ptr addrspace(1), ptr %c
  %271 = addrspacecast ptr addrspace(1) %270 to ptr
  %272 = ptrtoint ptr %271 to i64
  %273 = and i64 %272, 2233785415175766016
  %274 = icmp eq i64 %273, 0
  br i1 %274, label %283, label %275
275:
  %276 = load ptr addrspace(1), ptr %c
  %277 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %276), !dbg !38
  store i64 %277, ptr %c.6
  %278 = load ptr addrspace(1), ptr %b
  %279 = addrspacecast ptr addrspace(1) %278 to ptr
  %280 = ptrtoint ptr %279 to i64
  %281 = and i64 %280, 2233785415175766016
  %282 = icmp eq i64 %281, 0
  br i1 %282, label %294, label %285
283:
  %284 = load ptr addrspace(1), ptr %c
  store ptr addrspace(1) %284, ptr %c.5
  store ptr addrspace(1) null, ptr %30
  br label %296
285:
  %286 = load ptr addrspace(1), ptr %b
  %287 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %286), !dbg !39
  store i64 %287, ptr %b.8
  %288 = load i64, ptr %c.6
  %289 = load i64, ptr %b.8
  %290 = and i64 63, %289
  %291 = shl i64 %288, %290
  store i64 %291, ptr %29
  %292 = load i64, ptr %29
  %293 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %292), !dbg !40
  store ptr addrspace(1) %293, ptr %30
  br label %296
294:
  %295 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %295, ptr %b.7
  store ptr addrspace(1) null, ptr %30
  br label %296
296:
  %297 = load ptr addrspace(1), ptr %30
  store ptr addrspace(1) %297, ptr %v3
  %298 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !41
  %299 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %298, i64 0, i32 3
  %300 = load ptr addrspace(1), ptr addrspace(1) %299, align 8
  %301 = bitcast ptr addrspace(1) %300 to ptr addrspace(1)
  %302 = load ptr addrspace(1), ptr %v3
  %303 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %301, i64 0, i64 0
  store ptr addrspace(1) %302, ptr addrspace(1) %303
  %304 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %298, i64 0, i32 1
  store i64 1, ptr addrspace(1) %304
  %305 = bitcast ptr addrspace(1) %298 to ptr addrspace(1)
  %306 = getelementptr i8, ptr addrspace(1) %305, i64 864691128455135236
  store ptr addrspace(1) %306, ptr %31
  %307 = load ptr addrspace(1), ptr %31
  call void @_Bb02ioprintln(ptr addrspace(1) %307), !dbg !42
  store ptr addrspace(1) null, ptr %32
  ret void
308:
  %309 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %309), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-nillift/3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 2, column: 16, scope: !5)
!9 = !DILocation(line: 7, column: 16, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 7, column: 16, scope: !5)
!12 = !DILocation(line: 8, column: 15, scope: !5)
!13 = !DILocation(line: 8, column: 4, scope: !5)
!14 = !DILocation(line: 9, column: 17, scope: !5)
!15 = !DILocation(line: 9, column: 17, scope: !5)
!16 = !DILocation(line: 9, column: 17, scope: !5)
!17 = !DILocation(line: 9, column: 21, scope: !5)
!18 = !DILocation(line: 9, column: 21, scope: !5)
!19 = !DILocation(line: 9, column: 21, scope: !5)
!20 = !DILocation(line: 9, column: 15, scope: !5)
!21 = !DILocation(line: 9, column: 4, scope: !5)
!22 = !DILocation(line: 12, column: 16, scope: !5)
!23 = !DILocation(line: 12, column: 16, scope: !5)
!24 = !DILocation(line: 12, column: 16, scope: !5)
!25 = !DILocation(line: 13, column: 15, scope: !5)
!26 = !DILocation(line: 13, column: 4, scope: !5)
!27 = !DILocation(line: 14, column: 17, scope: !5)
!28 = !DILocation(line: 14, column: 17, scope: !5)
!29 = !DILocation(line: 14, column: 17, scope: !5)
!30 = !DILocation(line: 14, column: 21, scope: !5)
!31 = !DILocation(line: 14, column: 21, scope: !5)
!32 = !DILocation(line: 14, column: 21, scope: !5)
!33 = !DILocation(line: 14, column: 25, scope: !5)
!34 = !DILocation(line: 14, column: 25, scope: !5)
!35 = !DILocation(line: 14, column: 25, scope: !5)
!36 = !DILocation(line: 14, column: 15, scope: !5)
!37 = !DILocation(line: 14, column: 4, scope: !5)
!38 = !DILocation(line: 16, column: 16, scope: !5)
!39 = !DILocation(line: 16, column: 16, scope: !5)
!40 = !DILocation(line: 16, column: 16, scope: !5)
!41 = !DILocation(line: 17, column: 15, scope: !5)
!42 = !DILocation(line: 17, column: 4, scope: !5)
