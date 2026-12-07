@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 10, i16 10, [12 x i8] c"unexpected\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %g = alloca ptr addrspace(1)
  %g.1 = alloca ptr addrspace(1)
  %g.2 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %h = alloca ptr addrspace(1)
  %h.1 = alloca ptr addrspace(1)
  %h.2 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i64
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i8
  %17 = load ptr, ptr @_bal_stack_guard
  %18 = icmp ult ptr %16, %17
  br i1 %18, label %114, label %19
19:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %20 = load ptr addrspace(1), ptr %f
  %21 = addrspacecast ptr addrspace(1) %20 to ptr
  %22 = ptrtoint ptr %21 to i64
  %23 = and i64 %22, 2233785415175766016
  %24 = icmp eq i64 %23, 648518346341351424
  br i1 %24, label %25, label %39
25:
  %26 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %26, ptr %f.1
  %27 = load ptr addrspace(1), ptr %f.1
  %28 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %27, i64 72057594037927928)
  %29 = addrspacecast ptr addrspace(1) %28 to ptr
  %30 = bitcast ptr %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr}, ptr %30, i32 0, i32 0
  %32 = load ptr, ptr %31
  %33 = getelementptr inbounds {ptr, ptr}, ptr %30, i32 0, i32 1
  %34 = load ptr, ptr %33
  %35 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %32, i32 0, i32 1
  %36 = load ptr addrspace(1), ptr %f.1
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 4)
  %38 = icmp ne ptr addrspace(1) %37, null
  br i1 %38, label %116, label %120
39:
  %40 = load ptr addrspace(1), ptr %f
  %41 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %40), !dbg !11
  store i64 %41, ptr %f.2
  %42 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !12
  %43 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 3
  %44 = load ptr addrspace(1), ptr addrspace(1) %43, align 8
  %45 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %46 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %45, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %46
  %47 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 1
  store i64 1, ptr addrspace(1) %47
  %48 = bitcast ptr addrspace(1) %42 to ptr addrspace(1)
  %49 = getelementptr i8, ptr addrspace(1) %48, i64 864691128455135236
  store ptr addrspace(1) %49, ptr %4
  %50 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %50), !dbg !13
  store ptr addrspace(1) null, ptr %5
  br label %51
51:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %g
  %52 = load ptr addrspace(1), ptr %g
  %53 = addrspacecast ptr addrspace(1) %52 to ptr
  %54 = ptrtoint ptr %53 to i64
  %55 = and i64 %54, 2233785415175766016
  %56 = icmp eq i64 %55, 0
  br i1 %56, label %57, label %68
57:
  %58 = load ptr addrspace(1), ptr %g
  store ptr addrspace(1) %58, ptr %g.1
  %59 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 3
  %61 = load ptr addrspace(1), ptr addrspace(1) %60, align 8
  %62 = bitcast ptr addrspace(1) %61 to ptr addrspace(1)
  %63 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %62, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %63
  %64 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %59, i64 0, i32 1
  store i64 1, ptr addrspace(1) %64
  %65 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %66 = getelementptr i8, ptr addrspace(1) %65, i64 864691128455135236
  store ptr addrspace(1) %66, ptr %6
  %67 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %67), !dbg !41
  store ptr addrspace(1) null, ptr %7
  br label %82
68:
  %69 = load ptr addrspace(1), ptr %g
  store ptr addrspace(1) %69, ptr %g.2
  %70 = load ptr addrspace(1), ptr %g.2
  %71 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %70, i64 72057594037927928)
  %72 = addrspacecast ptr addrspace(1) %71 to ptr
  %73 = bitcast ptr %72 to ptr
  %74 = getelementptr inbounds {ptr, ptr}, ptr %73, i32 0, i32 0
  %75 = load ptr, ptr %74
  %76 = getelementptr inbounds {ptr, ptr}, ptr %73, i32 0, i32 1
  %77 = load ptr, ptr %76
  %78 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %75, i32 0, i32 1
  %79 = load ptr addrspace(1), ptr %g.2
  %80 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %79, i64 4)
  %81 = icmp ne ptr addrspace(1) %80, null
  br i1 %81, label %162, label %166
82:
  store ptr addrspace(1) null, ptr %h
  %83 = load ptr addrspace(1), ptr %h
  %84 = addrspacecast ptr addrspace(1) %83 to ptr
  %85 = ptrtoint ptr %84 to i64
  %86 = and i64 %85, 2233785415175766016
  %87 = icmp eq i64 %86, 0
  br i1 %87, label %88, label %99
88:
  %89 = load ptr addrspace(1), ptr %h
  store ptr addrspace(1) %89, ptr %h.1
  %90 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !55
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 3
  %92 = load ptr addrspace(1), ptr addrspace(1) %91, align 8
  %93 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %94 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %93, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2695244301057814391), ptr addrspace(1) %94
  %95 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %90, i64 0, i32 1
  store i64 1, ptr addrspace(1) %95
  %96 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %97 = getelementptr i8, ptr addrspace(1) %96, i64 864691128455135236
  store ptr addrspace(1) %97, ptr %11
  %98 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %98), !dbg !56
  store ptr addrspace(1) null, ptr %12
  br label %113
99:
  %100 = load ptr addrspace(1), ptr %h
  store ptr addrspace(1) %100, ptr %h.2
  %101 = load ptr addrspace(1), ptr %h.2
  %102 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %101, i64 72057594037927928)
  %103 = addrspacecast ptr addrspace(1) %102 to ptr
  %104 = bitcast ptr %103 to ptr
  %105 = getelementptr inbounds {ptr, ptr}, ptr %104, i32 0, i32 0
  %106 = load ptr, ptr %105
  %107 = getelementptr inbounds {ptr, ptr}, ptr %104, i32 0, i32 1
  %108 = load ptr, ptr %107
  %109 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %106, i32 0, i32 1
  %110 = load ptr addrspace(1), ptr %h.2
  %111 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %110, i64 4)
  %112 = icmp ne ptr addrspace(1) %111, null
  br i1 %112, label %208, label %212
113:
  ret void
114:
  %115 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %115), !dbg !10
  unreachable
116:
  %117 = load ptr addrspace(1), ptr %f.1
  %118 = call i1 @_bal_function_is_closure(ptr addrspace(1) %117), !dbg !14
  %119 = call i1 @llvm.expect.i1(i1 %118, i1 0)
  br i1 %119, label %142, label %147
120:
  %121 = and i64 72057594037927935, 1
  %122 = or i64 2449958197289549824, %121
  %123 = getelementptr i8, ptr addrspace(1) null, i64 %122
  %124 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %123), !dbg !17
  %125 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !18
  %126 = getelementptr inbounds ptr addrspace(1), ptr %125, i64 0
  store ptr addrspace(1) %124, ptr %126
  %127 = load ptr addrspace(1), ptr %f.1
  %128 = call i1 @_bal_function_is_closure(ptr addrspace(1) %127), !dbg !19
  %129 = call i1 @llvm.expect.i1(i1 %128, i1 0)
  br i1 %129, label %150, label %156
130:
  %131 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %132 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %131, i64 0, i32 3
  %133 = load ptr addrspace(1), ptr addrspace(1) %132, align 8
  %134 = bitcast ptr addrspace(1) %133 to ptr addrspace(1)
  %135 = load i64, ptr %1
  %136 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %135), !dbg !25
  %137 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %134, i64 0, i64 0
  store ptr addrspace(1) %136, ptr addrspace(1) %137
  %138 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %131, i64 0, i32 1
  store i64 1, ptr addrspace(1) %138
  %139 = bitcast ptr addrspace(1) %131 to ptr addrspace(1)
  %140 = getelementptr i8, ptr addrspace(1) %139, i64 864691128455135236
  store ptr addrspace(1) %140, ptr %2
  %141 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %141), !dbg !26
  store ptr addrspace(1) null, ptr %3
  br label %51
142:
  %143 = bitcast ptr %30 to ptr
  %144 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %143, i32 0, i32 3
  %145 = bitcast ptr %34 to ptr
  %146 = call i64 %145(ptr %144, i64 1), !dbg !15
  store i64 %146, ptr %1
  br label %149
147:
  %148 = call i64 %34(i64 1), !dbg !16
  store i64 %148, ptr %1
  br label %149
149:
  br label %130
150:
  %151 = bitcast ptr %30 to ptr
  %152 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %151, i32 0, i32 3
  %153 = load ptr, ptr %35
  %154 = call ptr addrspace(1) %153(ptr %34, ptr %125, i64 1, i1 1, ptr %152), !dbg !20
  %155 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %154), !dbg !21
  store i64 %155, ptr %1
  br label %161
156:
  %157 = addrspacecast ptr addrspace(1) null to ptr
  %158 = load ptr, ptr %35
  %159 = call ptr addrspace(1) %158(ptr %34, ptr %125, i64 1, i1 0, ptr %157), !dbg !22
  %160 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %159), !dbg !23
  store i64 %160, ptr %1
  br label %161
161:
  br label %130
162:
  %163 = load ptr addrspace(1), ptr %g.2
  %164 = call i1 @_bal_function_is_closure(ptr addrspace(1) %163), !dbg !27
  %165 = call i1 @llvm.expect.i1(i1 %164, i1 0)
  br i1 %165, label %188, label %193
166:
  %167 = and i64 72057594037927935, 2
  %168 = or i64 2449958197289549824, %167
  %169 = getelementptr i8, ptr addrspace(1) null, i64 %168
  %170 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %169), !dbg !30
  %171 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !31
  %172 = getelementptr inbounds ptr addrspace(1), ptr %171, i64 0
  store ptr addrspace(1) %170, ptr %172
  %173 = load ptr addrspace(1), ptr %g.2
  %174 = call i1 @_bal_function_is_closure(ptr addrspace(1) %173), !dbg !32
  %175 = call i1 @llvm.expect.i1(i1 %174, i1 0)
  br i1 %175, label %196, label %202
176:
  %177 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !37
  %178 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %177, i64 0, i32 3
  %179 = load ptr addrspace(1), ptr addrspace(1) %178, align 8
  %180 = bitcast ptr addrspace(1) %179 to ptr addrspace(1)
  %181 = load i64, ptr %8
  %182 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %181), !dbg !38
  %183 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %180, i64 0, i64 0
  store ptr addrspace(1) %182, ptr addrspace(1) %183
  %184 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %177, i64 0, i32 1
  store i64 1, ptr addrspace(1) %184
  %185 = bitcast ptr addrspace(1) %177 to ptr addrspace(1)
  %186 = getelementptr i8, ptr addrspace(1) %185, i64 864691128455135236
  store ptr addrspace(1) %186, ptr %9
  %187 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %187), !dbg !39
  store ptr addrspace(1) null, ptr %10
  br label %82
188:
  %189 = bitcast ptr %73 to ptr
  %190 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %189, i32 0, i32 3
  %191 = bitcast ptr %77 to ptr
  %192 = call i64 %191(ptr %190, i64 2), !dbg !28
  store i64 %192, ptr %8
  br label %195
193:
  %194 = call i64 %77(i64 2), !dbg !29
  store i64 %194, ptr %8
  br label %195
195:
  br label %176
196:
  %197 = bitcast ptr %73 to ptr
  %198 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %197, i32 0, i32 3
  %199 = load ptr, ptr %78
  %200 = call ptr addrspace(1) %199(ptr %77, ptr %171, i64 1, i1 1, ptr %198), !dbg !33
  %201 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %200), !dbg !34
  store i64 %201, ptr %8
  br label %207
202:
  %203 = addrspacecast ptr addrspace(1) null to ptr
  %204 = load ptr, ptr %78
  %205 = call ptr addrspace(1) %204(ptr %77, ptr %171, i64 1, i1 0, ptr %203), !dbg !35
  %206 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %205), !dbg !36
  store i64 %206, ptr %8
  br label %207
207:
  br label %176
208:
  %209 = load ptr addrspace(1), ptr %h.2
  %210 = call i1 @_bal_function_is_closure(ptr addrspace(1) %209), !dbg !42
  %211 = call i1 @llvm.expect.i1(i1 %210, i1 0)
  br i1 %211, label %234, label %239
212:
  %213 = and i64 72057594037927935, 3
  %214 = or i64 2449958197289549824, %213
  %215 = getelementptr i8, ptr addrspace(1) null, i64 %214
  %216 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %215), !dbg !45
  %217 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !46
  %218 = getelementptr inbounds ptr addrspace(1), ptr %217, i64 0
  store ptr addrspace(1) %216, ptr %218
  %219 = load ptr addrspace(1), ptr %h.2
  %220 = call i1 @_bal_function_is_closure(ptr addrspace(1) %219), !dbg !47
  %221 = call i1 @llvm.expect.i1(i1 %220, i1 0)
  br i1 %221, label %242, label %248
222:
  %223 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !52
  %224 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %223, i64 0, i32 3
  %225 = load ptr addrspace(1), ptr addrspace(1) %224, align 8
  %226 = bitcast ptr addrspace(1) %225 to ptr addrspace(1)
  %227 = load i64, ptr %13
  %228 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %227), !dbg !53
  %229 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %226, i64 0, i64 0
  store ptr addrspace(1) %228, ptr addrspace(1) %229
  %230 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %223, i64 0, i32 1
  store i64 1, ptr addrspace(1) %230
  %231 = bitcast ptr addrspace(1) %223 to ptr addrspace(1)
  %232 = getelementptr i8, ptr addrspace(1) %231, i64 864691128455135236
  store ptr addrspace(1) %232, ptr %14
  %233 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %233), !dbg !54
  store ptr addrspace(1) null, ptr %15
  br label %113
234:
  %235 = bitcast ptr %104 to ptr
  %236 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %235, i32 0, i32 3
  %237 = bitcast ptr %108 to ptr
  %238 = call i64 %237(ptr %236, i64 3), !dbg !43
  store i64 %238, ptr %13
  br label %241
239:
  %240 = call i64 %108(i64 3), !dbg !44
  store i64 %240, ptr %13
  br label %241
241:
  br label %222
242:
  %243 = bitcast ptr %104 to ptr
  %244 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %243, i32 0, i32 3
  %245 = load ptr, ptr %109
  %246 = call ptr addrspace(1) %245(ptr %108, ptr %217, i64 1, i1 1, ptr %244), !dbg !48
  %247 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %246), !dbg !49
  store i64 %247, ptr %13
  br label %253
248:
  %249 = addrspacecast ptr addrspace(1) null to ptr
  %250 = load ptr, ptr %109
  %251 = call ptr addrspace(1) %250(ptr %108, ptr %217, i64 1, i1 0, ptr %249), !dbg !50
  %252 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %251), !dbg !51
  store i64 %252, ptr %13
  br label %253
253:
  br label %222
}
define internal i64 @_B_foo(i64 %0) !dbg !7 {
  %a = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %a
  %8 = load i64, ptr %a
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !59
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 7172), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !58
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 7425), !dbg !57
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeTest5-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 28, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 4, column: 16, scope: !5)
!11 = !DILocation(line: 6, column: 9, scope: !5)
!12 = !DILocation(line: 10, column: 19, scope: !5)
!13 = !DILocation(line: 10, column: 8, scope: !5)
!14 = !DILocation(line: 7, column: 19, scope: !5)
!15 = !DILocation(line: 7, column: 19, scope: !5)
!16 = !DILocation(line: 7, column: 19, scope: !5)
!17 = !DILocation(line: 7, column: 19, scope: !5)
!18 = !DILocation(line: 7, column: 19, scope: !5)
!19 = !DILocation(line: 7, column: 19, scope: !5)
!20 = !DILocation(line: 7, column: 19, scope: !5)
!21 = !DILocation(line: 7, column: 19, scope: !5)
!22 = !DILocation(line: 7, column: 19, scope: !5)
!23 = !DILocation(line: 7, column: 19, scope: !5)
!24 = !DILocation(line: 7, column: 19, scope: !5)
!25 = !DILocation(line: 7, column: 19, scope: !5)
!26 = !DILocation(line: 7, column: 8, scope: !5)
!27 = !DILocation(line: 17, column: 19, scope: !5)
!28 = !DILocation(line: 17, column: 19, scope: !5)
!29 = !DILocation(line: 17, column: 19, scope: !5)
!30 = !DILocation(line: 17, column: 19, scope: !5)
!31 = !DILocation(line: 17, column: 19, scope: !5)
!32 = !DILocation(line: 17, column: 19, scope: !5)
!33 = !DILocation(line: 17, column: 19, scope: !5)
!34 = !DILocation(line: 17, column: 19, scope: !5)
!35 = !DILocation(line: 17, column: 19, scope: !5)
!36 = !DILocation(line: 17, column: 19, scope: !5)
!37 = !DILocation(line: 17, column: 19, scope: !5)
!38 = !DILocation(line: 17, column: 19, scope: !5)
!39 = !DILocation(line: 17, column: 8, scope: !5)
!40 = !DILocation(line: 14, column: 19, scope: !5)
!41 = !DILocation(line: 14, column: 8, scope: !5)
!42 = !DILocation(line: 24, column: 19, scope: !5)
!43 = !DILocation(line: 24, column: 19, scope: !5)
!44 = !DILocation(line: 24, column: 19, scope: !5)
!45 = !DILocation(line: 24, column: 19, scope: !5)
!46 = !DILocation(line: 24, column: 19, scope: !5)
!47 = !DILocation(line: 24, column: 19, scope: !5)
!48 = !DILocation(line: 24, column: 19, scope: !5)
!49 = !DILocation(line: 24, column: 19, scope: !5)
!50 = !DILocation(line: 24, column: 19, scope: !5)
!51 = !DILocation(line: 24, column: 19, scope: !5)
!52 = !DILocation(line: 24, column: 19, scope: !5)
!53 = !DILocation(line: 24, column: 19, scope: !5)
!54 = !DILocation(line: 24, column: 8, scope: !5)
!55 = !DILocation(line: 21, column: 19, scope: !5)
!56 = !DILocation(line: 21, column: 8, scope: !5)
!57 = !DILocation(line: 0, column: 0, scope: !7)
!58 = !DILocation(line: 28, column: 9, scope: !7)
!59 = !DILocation(line: 30, column: 0, scope: !7)
