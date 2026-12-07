@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B0m4root9functionssum}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B0m4root9functionsfoo}, align 8
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_foo}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_B0m4root9functionssum(i64, i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_B0m4root9functionsfoo(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %x = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %y = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %29, label %16
16:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %x
  %17 = load ptr addrspace(1), ptr %x
  %18 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %17, i64 72057594037927928)
  %19 = addrspacecast ptr addrspace(1) %18 to ptr
  %20 = bitcast ptr %19 to ptr
  %21 = getelementptr inbounds {ptr, ptr}, ptr %20, i32 0, i32 0
  %22 = load ptr, ptr %21
  %23 = getelementptr inbounds {ptr, ptr}, ptr %20, i32 0, i32 1
  %24 = load ptr, ptr %23
  %25 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %22, i32 0, i32 1
  %26 = load ptr addrspace(1), ptr %x
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 4)
  %28 = icmp ne ptr addrspace(1) %27, null
  br i1 %28, label %31, label %35
29:
  %30 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %30), !dbg !10
  unreachable
31:
  %32 = load ptr addrspace(1), ptr %x
  %33 = call i1 @_bal_function_is_closure(ptr addrspace(1) %32), !dbg !11
  %34 = call i1 @llvm.expect.i1(i1 %33, i1 0)
  br i1 %34, label %74, label %79
35:
  %36 = and i64 72057594037927935, 1
  %37 = or i64 2449958197289549824, %36
  %38 = getelementptr i8, ptr addrspace(1) null, i64 %37
  %39 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %38), !dbg !14
  %40 = and i64 72057594037927935, 2
  %41 = or i64 2449958197289549824, %40
  %42 = getelementptr i8, ptr addrspace(1) null, i64 %41
  %43 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %42), !dbg !15
  %44 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !16
  %45 = getelementptr inbounds ptr addrspace(1), ptr %44, i64 0
  store ptr addrspace(1) %39, ptr %45
  %46 = getelementptr inbounds ptr addrspace(1), ptr %44, i64 1
  store ptr addrspace(1) %43, ptr %46
  %47 = load ptr addrspace(1), ptr %x
  %48 = call i1 @_bal_function_is_closure(ptr addrspace(1) %47), !dbg !17
  %49 = call i1 @llvm.expect.i1(i1 %48, i1 0)
  br i1 %49, label %82, label %88
50:
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i64, ptr %1
  %56 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %55), !dbg !23
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %2
  %61 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !24
  store ptr addrspace(1) null, ptr %3
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %y
  %62 = load ptr addrspace(1), ptr %y
  %63 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %62, i64 72057594037927928)
  %64 = addrspacecast ptr addrspace(1) %63 to ptr
  %65 = bitcast ptr %64 to ptr
  %66 = getelementptr inbounds {ptr, ptr}, ptr %65, i32 0, i32 0
  %67 = load ptr, ptr %66
  %68 = getelementptr inbounds {ptr, ptr}, ptr %65, i32 0, i32 1
  %69 = load ptr, ptr %68
  %70 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %67, i32 0, i32 1
  %71 = load ptr addrspace(1), ptr %y
  %72 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %71, i64 4)
  %73 = icmp ne ptr addrspace(1) %72, null
  br i1 %73, label %94, label %98
74:
  %75 = bitcast ptr %20 to ptr
  %76 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %75, i32 0, i32 3
  %77 = bitcast ptr %24 to ptr
  %78 = call i64 %77(ptr %76, i64 1, i64 2), !dbg !12
  store i64 %78, ptr %1
  br label %81
79:
  %80 = call i64 %24(i64 1, i64 2), !dbg !13
  store i64 %80, ptr %1
  br label %81
81:
  br label %50
82:
  %83 = bitcast ptr %20 to ptr
  %84 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %83, i32 0, i32 3
  %85 = load ptr, ptr %25
  %86 = call ptr addrspace(1) %85(ptr %24, ptr %44, i64 2, i1 1, ptr %84), !dbg !18
  %87 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %86), !dbg !19
  store i64 %87, ptr %1
  br label %93
88:
  %89 = addrspacecast ptr addrspace(1) null to ptr
  %90 = load ptr, ptr %25
  %91 = call ptr addrspace(1) %90(ptr %24, ptr %44, i64 2, i1 0, ptr %89), !dbg !20
  %92 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %91), !dbg !21
  store i64 %92, ptr %1
  br label %93
93:
  br label %50
94:
  %95 = load ptr addrspace(1), ptr %y
  %96 = call i1 @_bal_function_is_closure(ptr addrspace(1) %95), !dbg !25
  %97 = call i1 @llvm.expect.i1(i1 %96, i1 0)
  br i1 %97, label %137, label %142
98:
  %99 = and i64 72057594037927935, 2
  %100 = or i64 2449958197289549824, %99
  %101 = getelementptr i8, ptr addrspace(1) null, i64 %100
  %102 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %101), !dbg !28
  %103 = and i64 72057594037927935, 2
  %104 = or i64 2449958197289549824, %103
  %105 = getelementptr i8, ptr addrspace(1) null, i64 %104
  %106 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %105), !dbg !29
  %107 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !30
  %108 = getelementptr inbounds ptr addrspace(1), ptr %107, i64 0
  store ptr addrspace(1) %102, ptr %108
  %109 = getelementptr inbounds ptr addrspace(1), ptr %107, i64 1
  store ptr addrspace(1) %106, ptr %109
  %110 = load ptr addrspace(1), ptr %y
  %111 = call i1 @_bal_function_is_closure(ptr addrspace(1) %110), !dbg !31
  %112 = call i1 @llvm.expect.i1(i1 %111, i1 0)
  br i1 %112, label %145, label %151
113:
  %114 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %115 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 3
  %116 = load ptr addrspace(1), ptr addrspace(1) %115, align 8
  %117 = bitcast ptr addrspace(1) %116 to ptr addrspace(1)
  %118 = load i64, ptr %4
  %119 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %118), !dbg !37
  %120 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %117, i64 0, i64 0
  store ptr addrspace(1) %119, ptr addrspace(1) %120
  %121 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 1
  store i64 1, ptr addrspace(1) %121
  %122 = bitcast ptr addrspace(1) %114 to ptr addrspace(1)
  %123 = getelementptr i8, ptr addrspace(1) %122, i64 864691128455135236
  store ptr addrspace(1) %123, ptr %5
  %124 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %124), !dbg !38
  store ptr addrspace(1) null, ptr %6
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %125 = load ptr addrspace(1), ptr %f
  %126 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %125, i64 72057594037927928)
  %127 = addrspacecast ptr addrspace(1) %126 to ptr
  %128 = bitcast ptr %127 to ptr
  %129 = getelementptr inbounds {ptr, ptr}, ptr %128, i32 0, i32 0
  %130 = load ptr, ptr %129
  %131 = getelementptr inbounds {ptr, ptr}, ptr %128, i32 0, i32 1
  %132 = load ptr, ptr %131
  %133 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %130, i32 0, i32 1
  %134 = load ptr addrspace(1), ptr %f
  %135 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %134, i64 4)
  %136 = icmp ne ptr addrspace(1) %135, null
  br i1 %136, label %157, label %161
137:
  %138 = bitcast ptr %65 to ptr
  %139 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %138, i32 0, i32 3
  %140 = bitcast ptr %69 to ptr
  %141 = call i64 %140(ptr %139, i64 2, i64 2), !dbg !26
  store i64 %141, ptr %4
  br label %144
142:
  %143 = call i64 %69(i64 2, i64 2), !dbg !27
  store i64 %143, ptr %4
  br label %144
144:
  br label %113
145:
  %146 = bitcast ptr %65 to ptr
  %147 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %146, i32 0, i32 3
  %148 = load ptr, ptr %70
  %149 = call ptr addrspace(1) %148(ptr %69, ptr %107, i64 2, i1 1, ptr %147), !dbg !32
  %150 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %149), !dbg !33
  store i64 %150, ptr %4
  br label %156
151:
  %152 = addrspacecast ptr addrspace(1) null to ptr
  %153 = load ptr, ptr %70
  %154 = call ptr addrspace(1) %153(ptr %69, ptr %107, i64 2, i1 0, ptr %152), !dbg !34
  %155 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %154), !dbg !35
  store i64 %155, ptr %4
  br label %156
156:
  br label %113
157:
  %158 = load ptr addrspace(1), ptr %f
  %159 = call i1 @_bal_function_is_closure(ptr addrspace(1) %158), !dbg !39
  %160 = call i1 @llvm.expect.i1(i1 %159, i1 0)
  br i1 %160, label %195, label %200
161:
  %162 = and i64 72057594037927935, 1
  %163 = or i64 2449958197289549824, %162
  %164 = getelementptr i8, ptr addrspace(1) null, i64 %163
  %165 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %164), !dbg !42
  %166 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !43
  %167 = getelementptr inbounds ptr addrspace(1), ptr %166, i64 0
  store ptr addrspace(1) %165, ptr %167
  %168 = load ptr addrspace(1), ptr %f
  %169 = call i1 @_bal_function_is_closure(ptr addrspace(1) %168), !dbg !44
  %170 = call i1 @llvm.expect.i1(i1 %169, i1 0)
  br i1 %170, label %203, label %209
171:
  %172 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !49
  %173 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %172, i64 0, i32 3
  %174 = load ptr addrspace(1), ptr addrspace(1) %173, align 8
  %175 = bitcast ptr addrspace(1) %174 to ptr addrspace(1)
  %176 = load i64, ptr %7
  %177 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %176), !dbg !50
  %178 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %175, i64 0, i64 0
  store ptr addrspace(1) %177, ptr addrspace(1) %178
  %179 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %172, i64 0, i32 1
  store i64 1, ptr addrspace(1) %179
  %180 = bitcast ptr addrspace(1) %172 to ptr addrspace(1)
  %181 = getelementptr i8, ptr addrspace(1) %180, i64 864691128455135236
  store ptr addrspace(1) %181, ptr %8
  %182 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %182), !dbg !51
  store ptr addrspace(1) null, ptr %9
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %183 = load ptr addrspace(1), ptr %f
  %184 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %183, i64 72057594037927928)
  %185 = addrspacecast ptr addrspace(1) %184 to ptr
  %186 = bitcast ptr %185 to ptr
  %187 = getelementptr inbounds {ptr, ptr}, ptr %186, i32 0, i32 0
  %188 = load ptr, ptr %187
  %189 = getelementptr inbounds {ptr, ptr}, ptr %186, i32 0, i32 1
  %190 = load ptr, ptr %189
  %191 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %188, i32 0, i32 1
  %192 = load ptr addrspace(1), ptr %f
  %193 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %192, i64 4)
  %194 = icmp ne ptr addrspace(1) %193, null
  br i1 %194, label %215, label %219
195:
  %196 = bitcast ptr %128 to ptr
  %197 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %196, i32 0, i32 3
  %198 = bitcast ptr %132 to ptr
  %199 = call i64 %198(ptr %197, i64 1), !dbg !40
  store i64 %199, ptr %7
  br label %202
200:
  %201 = call i64 %132(i64 1), !dbg !41
  store i64 %201, ptr %7
  br label %202
202:
  br label %171
203:
  %204 = bitcast ptr %128 to ptr
  %205 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %204, i32 0, i32 3
  %206 = load ptr, ptr %133
  %207 = call ptr addrspace(1) %206(ptr %132, ptr %166, i64 1, i1 1, ptr %205), !dbg !45
  %208 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %207), !dbg !46
  store i64 %208, ptr %7
  br label %214
209:
  %210 = addrspacecast ptr addrspace(1) null to ptr
  %211 = load ptr, ptr %133
  %212 = call ptr addrspace(1) %211(ptr %132, ptr %166, i64 1, i1 0, ptr %210), !dbg !47
  %213 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %212), !dbg !48
  store i64 %213, ptr %7
  br label %214
214:
  br label %171
215:
  %216 = load ptr addrspace(1), ptr %f
  %217 = call i1 @_bal_function_is_closure(ptr addrspace(1) %216), !dbg !52
  %218 = call i1 @llvm.expect.i1(i1 %217, i1 0)
  br i1 %218, label %241, label %246
219:
  %220 = and i64 72057594037927935, 1
  %221 = or i64 2449958197289549824, %220
  %222 = getelementptr i8, ptr addrspace(1) null, i64 %221
  %223 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %222), !dbg !55
  %224 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !56
  %225 = getelementptr inbounds ptr addrspace(1), ptr %224, i64 0
  store ptr addrspace(1) %223, ptr %225
  %226 = load ptr addrspace(1), ptr %f
  %227 = call i1 @_bal_function_is_closure(ptr addrspace(1) %226), !dbg !57
  %228 = call i1 @llvm.expect.i1(i1 %227, i1 0)
  br i1 %228, label %249, label %255
229:
  %230 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !62
  %231 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %230, i64 0, i32 3
  %232 = load ptr addrspace(1), ptr addrspace(1) %231, align 8
  %233 = bitcast ptr addrspace(1) %232 to ptr addrspace(1)
  %234 = load i64, ptr %10
  %235 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %234), !dbg !63
  %236 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %233, i64 0, i64 0
  store ptr addrspace(1) %235, ptr addrspace(1) %236
  %237 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %230, i64 0, i32 1
  store i64 1, ptr addrspace(1) %237
  %238 = bitcast ptr addrspace(1) %230 to ptr addrspace(1)
  %239 = getelementptr i8, ptr addrspace(1) %238, i64 864691128455135236
  store ptr addrspace(1) %239, ptr %11
  %240 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %240), !dbg !64
  store ptr addrspace(1) null, ptr %12
  ret void
241:
  %242 = bitcast ptr %186 to ptr
  %243 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %242, i32 0, i32 3
  %244 = bitcast ptr %190 to ptr
  %245 = call i64 %244(ptr %243, i64 1), !dbg !53
  store i64 %245, ptr %10
  br label %248
246:
  %247 = call i64 %190(i64 1), !dbg !54
  store i64 %247, ptr %10
  br label %248
248:
  br label %229
249:
  %250 = bitcast ptr %186 to ptr
  %251 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %250, i32 0, i32 3
  %252 = load ptr, ptr %191
  %253 = call ptr addrspace(1) %252(ptr %190, ptr %224, i64 1, i1 1, ptr %251), !dbg !58
  %254 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %253), !dbg !59
  store i64 %254, ptr %10
  br label %260
255:
  %256 = addrspacecast ptr addrspace(1) null to ptr
  %257 = load ptr, ptr %191
  %258 = call ptr addrspace(1) %257(ptr %190, ptr %224, i64 1, i1 0, ptr %256), !dbg !60
  %259 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %258), !dbg !61
  store i64 %259, ptr %10
  br label %260
260:
  br label %229
}
define internal i64 @_B_foo(i64 %0) !dbg !7 {
  %i = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %i
  %8 = load i64, ptr %i
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 2)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !67
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 4612), !dbg !65
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !66
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 4865), !dbg !65
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign10-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 18, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 6, column: 16, scope: !5)
!11 = !DILocation(line: 8, column: 15, scope: !5)
!12 = !DILocation(line: 8, column: 15, scope: !5)
!13 = !DILocation(line: 8, column: 15, scope: !5)
!14 = !DILocation(line: 8, column: 15, scope: !5)
!15 = !DILocation(line: 8, column: 15, scope: !5)
!16 = !DILocation(line: 8, column: 15, scope: !5)
!17 = !DILocation(line: 8, column: 15, scope: !5)
!18 = !DILocation(line: 8, column: 15, scope: !5)
!19 = !DILocation(line: 8, column: 15, scope: !5)
!20 = !DILocation(line: 8, column: 15, scope: !5)
!21 = !DILocation(line: 8, column: 15, scope: !5)
!22 = !DILocation(line: 8, column: 15, scope: !5)
!23 = !DILocation(line: 8, column: 15, scope: !5)
!24 = !DILocation(line: 8, column: 4, scope: !5)
!25 = !DILocation(line: 10, column: 15, scope: !5)
!26 = !DILocation(line: 10, column: 15, scope: !5)
!27 = !DILocation(line: 10, column: 15, scope: !5)
!28 = !DILocation(line: 10, column: 15, scope: !5)
!29 = !DILocation(line: 10, column: 15, scope: !5)
!30 = !DILocation(line: 10, column: 15, scope: !5)
!31 = !DILocation(line: 10, column: 15, scope: !5)
!32 = !DILocation(line: 10, column: 15, scope: !5)
!33 = !DILocation(line: 10, column: 15, scope: !5)
!34 = !DILocation(line: 10, column: 15, scope: !5)
!35 = !DILocation(line: 10, column: 15, scope: !5)
!36 = !DILocation(line: 10, column: 15, scope: !5)
!37 = !DILocation(line: 10, column: 15, scope: !5)
!38 = !DILocation(line: 10, column: 4, scope: !5)
!39 = !DILocation(line: 13, column: 15, scope: !5)
!40 = !DILocation(line: 13, column: 15, scope: !5)
!41 = !DILocation(line: 13, column: 15, scope: !5)
!42 = !DILocation(line: 13, column: 15, scope: !5)
!43 = !DILocation(line: 13, column: 15, scope: !5)
!44 = !DILocation(line: 13, column: 15, scope: !5)
!45 = !DILocation(line: 13, column: 15, scope: !5)
!46 = !DILocation(line: 13, column: 15, scope: !5)
!47 = !DILocation(line: 13, column: 15, scope: !5)
!48 = !DILocation(line: 13, column: 15, scope: !5)
!49 = !DILocation(line: 13, column: 15, scope: !5)
!50 = !DILocation(line: 13, column: 15, scope: !5)
!51 = !DILocation(line: 13, column: 4, scope: !5)
!52 = !DILocation(line: 15, column: 15, scope: !5)
!53 = !DILocation(line: 15, column: 15, scope: !5)
!54 = !DILocation(line: 15, column: 15, scope: !5)
!55 = !DILocation(line: 15, column: 15, scope: !5)
!56 = !DILocation(line: 15, column: 15, scope: !5)
!57 = !DILocation(line: 15, column: 15, scope: !5)
!58 = !DILocation(line: 15, column: 15, scope: !5)
!59 = !DILocation(line: 15, column: 15, scope: !5)
!60 = !DILocation(line: 15, column: 15, scope: !5)
!61 = !DILocation(line: 15, column: 15, scope: !5)
!62 = !DILocation(line: 15, column: 15, scope: !5)
!63 = !DILocation(line: 15, column: 15, scope: !5)
!64 = !DILocation(line: 15, column: 4, scope: !5)
!65 = !DILocation(line: 0, column: 0, scope: !7)
!66 = !DILocation(line: 18, column: 9, scope: !7)
!67 = !DILocation(line: 20, column: 0, scope: !7)
