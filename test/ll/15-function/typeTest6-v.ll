@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_f1}, align 8
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_f2}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %f.3 = alloca ptr addrspace(1)
  %f.4 = alloca ptr addrspace(1)
  %f.5 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %f.6 = alloca ptr addrspace(1)
  %13 = alloca i8
  %14 = load ptr, ptr @_bal_stack_guard
  %15 = icmp ult ptr %13, %14
  br i1 %15, label %105, label %16
16:
  %17 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %17, ptr %f
  %18 = load ptr addrspace(1), ptr %f
  %19 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %18), !dbg !14
  br i1 %19, label %20, label %34
20:
  %21 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %21, ptr %f.1
  %22 = load ptr addrspace(1), ptr %f.1
  %23 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %22, i64 72057594037927928)
  %24 = addrspacecast ptr addrspace(1) %23 to ptr
  %25 = bitcast ptr %24 to ptr
  %26 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 0
  %27 = load ptr, ptr %26
  %28 = getelementptr inbounds {ptr, ptr}, ptr %25, i32 0, i32 1
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr addrspace(1), ptr %f.1
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %31, i64 4)
  %33 = icmp ne ptr addrspace(1) %32, null
  br i1 %33, label %130, label %134
34:
  %35 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %35, ptr %f.2
  %36 = load ptr addrspace(1), ptr %f.2
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 72057594037927928)
  %38 = addrspacecast ptr addrspace(1) %37 to ptr
  %39 = bitcast ptr %38 to ptr
  %40 = getelementptr inbounds {ptr, ptr}, ptr %39, i32 0, i32 0
  %41 = load ptr, ptr %40
  %42 = getelementptr inbounds {ptr, ptr}, ptr %39, i32 0, i32 1
  %43 = load ptr, ptr %42
  %44 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %41, i32 0, i32 1
  %45 = and i64 72057594037927935, 1
  %46 = or i64 2449958197289549824, %45
  %47 = getelementptr i8, ptr addrspace(1) null, i64 %46
  %48 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %47), !dbg !15
  %49 = and i64 72057594037927935, 2
  %50 = or i64 2449958197289549824, %49
  %51 = getelementptr i8, ptr addrspace(1) null, i64 %50
  %52 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %51), !dbg !16
  %53 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !17
  %54 = getelementptr inbounds ptr addrspace(1), ptr %53, i64 0
  store ptr addrspace(1) %48, ptr %54
  %55 = getelementptr inbounds ptr addrspace(1), ptr %53, i64 1
  store ptr addrspace(1) %52, ptr %55
  %56 = load ptr addrspace(1), ptr %f.2
  %57 = call i1 @_bal_function_is_closure(ptr addrspace(1) %56), !dbg !18
  %58 = call i1 @llvm.expect.i1(i1 %57, i1 0)
  br i1 %58, label %107, label %113
59:
  %60 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %60, ptr %f.3
  %61 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !39
  store ptr addrspace(1) %61, ptr %f
  %62 = load ptr addrspace(1), ptr %f
  %63 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %62), !dbg !40
  br i1 %63, label %64, label %78
64:
  %65 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %65, ptr %f.4
  %66 = load ptr addrspace(1), ptr %f.4
  %67 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %66, i64 72057594037927928)
  %68 = addrspacecast ptr addrspace(1) %67 to ptr
  %69 = bitcast ptr %68 to ptr
  %70 = getelementptr inbounds {ptr, ptr}, ptr %69, i32 0, i32 0
  %71 = load ptr, ptr %70
  %72 = getelementptr inbounds {ptr, ptr}, ptr %69, i32 0, i32 1
  %73 = load ptr, ptr %72
  %74 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %71, i32 0, i32 1
  %75 = load ptr addrspace(1), ptr %f.4
  %76 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %75, i64 4)
  %77 = icmp ne ptr addrspace(1) %76, null
  br i1 %77, label %199, label %203
78:
  %79 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %79, ptr %f.5
  %80 = load ptr addrspace(1), ptr %f.5
  %81 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %80, i64 72057594037927928)
  %82 = addrspacecast ptr addrspace(1) %81 to ptr
  %83 = bitcast ptr %82 to ptr
  %84 = getelementptr inbounds {ptr, ptr}, ptr %83, i32 0, i32 0
  %85 = load ptr, ptr %84
  %86 = getelementptr inbounds {ptr, ptr}, ptr %83, i32 0, i32 1
  %87 = load ptr, ptr %86
  %88 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %85, i32 0, i32 1
  %89 = and i64 72057594037927935, 1
  %90 = or i64 2449958197289549824, %89
  %91 = getelementptr i8, ptr addrspace(1) null, i64 %90
  %92 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %91), !dbg !41
  %93 = and i64 72057594037927935, 2
  %94 = or i64 2449958197289549824, %93
  %95 = getelementptr i8, ptr addrspace(1) null, i64 %94
  %96 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %95), !dbg !42
  %97 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !43
  %98 = getelementptr inbounds ptr addrspace(1), ptr %97, i64 0
  store ptr addrspace(1) %92, ptr %98
  %99 = getelementptr inbounds ptr addrspace(1), ptr %97, i64 1
  store ptr addrspace(1) %96, ptr %99
  %100 = load ptr addrspace(1), ptr %f.5
  %101 = call i1 @_bal_function_is_closure(ptr addrspace(1) %100), !dbg !44
  %102 = call i1 @llvm.expect.i1(i1 %101, i1 0)
  br i1 %102, label %176, label %182
103:
  %104 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %104, ptr %f.6
  ret void
105:
  %106 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %106), !dbg !12
  unreachable
107:
  %108 = bitcast ptr %39 to ptr
  %109 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %108, i32 0, i32 3
  %110 = load ptr, ptr %44
  %111 = call ptr addrspace(1) %110(ptr %43, ptr %53, i64 2, i1 1, ptr %109), !dbg !19
  %112 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %111), !dbg !20
  store i64 %112, ptr %4
  br label %118
113:
  %114 = addrspacecast ptr addrspace(1) null to ptr
  %115 = load ptr, ptr %44
  %116 = call ptr addrspace(1) %115(ptr %43, ptr %53, i64 2, i1 0, ptr %114), !dbg !21
  %117 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %116), !dbg !22
  store i64 %117, ptr %4
  br label %118
118:
  %119 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !23
  %120 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %119, i64 0, i32 3
  %121 = load ptr addrspace(1), ptr addrspace(1) %120, align 8
  %122 = bitcast ptr addrspace(1) %121 to ptr addrspace(1)
  %123 = load i64, ptr %4
  %124 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %123), !dbg !24
  %125 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %122, i64 0, i64 0
  store ptr addrspace(1) %124, ptr addrspace(1) %125
  %126 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %119, i64 0, i32 1
  store i64 1, ptr addrspace(1) %126
  %127 = bitcast ptr addrspace(1) %119 to ptr addrspace(1)
  %128 = getelementptr i8, ptr addrspace(1) %127, i64 864691128455135236
  store ptr addrspace(1) %128, ptr %5
  %129 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %129), !dbg !25
  store ptr addrspace(1) null, ptr %6
  br label %59
130:
  %131 = load ptr addrspace(1), ptr %f.1
  %132 = call i1 @_bal_function_is_closure(ptr addrspace(1) %131), !dbg !26
  %133 = call i1 @llvm.expect.i1(i1 %132, i1 0)
  br i1 %133, label %156, label %161
134:
  %135 = and i64 72057594037927935, 1
  %136 = or i64 2449958197289549824, %135
  %137 = getelementptr i8, ptr addrspace(1) null, i64 %136
  %138 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %137), !dbg !29
  %139 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !30
  %140 = getelementptr inbounds ptr addrspace(1), ptr %139, i64 0
  store ptr addrspace(1) %138, ptr %140
  %141 = load ptr addrspace(1), ptr %f.1
  %142 = call i1 @_bal_function_is_closure(ptr addrspace(1) %141), !dbg !31
  %143 = call i1 @llvm.expect.i1(i1 %142, i1 0)
  br i1 %143, label %164, label %170
144:
  %145 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %146 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %145, i64 0, i32 3
  %147 = load ptr addrspace(1), ptr addrspace(1) %146, align 8
  %148 = bitcast ptr addrspace(1) %147 to ptr addrspace(1)
  %149 = load i64, ptr %1
  %150 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %149), !dbg !37
  %151 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %148, i64 0, i64 0
  store ptr addrspace(1) %150, ptr addrspace(1) %151
  %152 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %145, i64 0, i32 1
  store i64 1, ptr addrspace(1) %152
  %153 = bitcast ptr addrspace(1) %145 to ptr addrspace(1)
  %154 = getelementptr i8, ptr addrspace(1) %153, i64 864691128455135236
  store ptr addrspace(1) %154, ptr %2
  %155 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %155), !dbg !38
  store ptr addrspace(1) null, ptr %3
  br label %59
156:
  %157 = bitcast ptr %25 to ptr
  %158 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %157, i32 0, i32 3
  %159 = bitcast ptr %29 to ptr
  %160 = call i64 %159(ptr %158, i64 1), !dbg !27
  store i64 %160, ptr %1
  br label %163
161:
  %162 = call i64 %29(i64 1), !dbg !28
  store i64 %162, ptr %1
  br label %163
163:
  br label %144
164:
  %165 = bitcast ptr %25 to ptr
  %166 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %165, i32 0, i32 3
  %167 = load ptr, ptr %30
  %168 = call ptr addrspace(1) %167(ptr %29, ptr %139, i64 1, i1 1, ptr %166), !dbg !32
  %169 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %168), !dbg !33
  store i64 %169, ptr %1
  br label %175
170:
  %171 = addrspacecast ptr addrspace(1) null to ptr
  %172 = load ptr, ptr %30
  %173 = call ptr addrspace(1) %172(ptr %29, ptr %139, i64 1, i1 0, ptr %171), !dbg !34
  %174 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %173), !dbg !35
  store i64 %174, ptr %1
  br label %175
175:
  br label %144
176:
  %177 = bitcast ptr %83 to ptr
  %178 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %177, i32 0, i32 3
  %179 = load ptr, ptr %88
  %180 = call ptr addrspace(1) %179(ptr %87, ptr %97, i64 2, i1 1, ptr %178), !dbg !45
  %181 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %180), !dbg !46
  store i64 %181, ptr %10
  br label %187
182:
  %183 = addrspacecast ptr addrspace(1) null to ptr
  %184 = load ptr, ptr %88
  %185 = call ptr addrspace(1) %184(ptr %87, ptr %97, i64 2, i1 0, ptr %183), !dbg !47
  %186 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %185), !dbg !48
  store i64 %186, ptr %10
  br label %187
187:
  %188 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !49
  %189 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %188, i64 0, i32 3
  %190 = load ptr addrspace(1), ptr addrspace(1) %189, align 8
  %191 = bitcast ptr addrspace(1) %190 to ptr addrspace(1)
  %192 = load i64, ptr %10
  %193 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %192), !dbg !50
  %194 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %191, i64 0, i64 0
  store ptr addrspace(1) %193, ptr addrspace(1) %194
  %195 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %188, i64 0, i32 1
  store i64 1, ptr addrspace(1) %195
  %196 = bitcast ptr addrspace(1) %188 to ptr addrspace(1)
  %197 = getelementptr i8, ptr addrspace(1) %196, i64 864691128455135236
  store ptr addrspace(1) %197, ptr %11
  %198 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %198), !dbg !51
  store ptr addrspace(1) null, ptr %12
  br label %103
199:
  %200 = load ptr addrspace(1), ptr %f.4
  %201 = call i1 @_bal_function_is_closure(ptr addrspace(1) %200), !dbg !52
  %202 = call i1 @llvm.expect.i1(i1 %201, i1 0)
  br i1 %202, label %225, label %230
203:
  %204 = and i64 72057594037927935, 1
  %205 = or i64 2449958197289549824, %204
  %206 = getelementptr i8, ptr addrspace(1) null, i64 %205
  %207 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %206), !dbg !55
  %208 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !56
  %209 = getelementptr inbounds ptr addrspace(1), ptr %208, i64 0
  store ptr addrspace(1) %207, ptr %209
  %210 = load ptr addrspace(1), ptr %f.4
  %211 = call i1 @_bal_function_is_closure(ptr addrspace(1) %210), !dbg !57
  %212 = call i1 @llvm.expect.i1(i1 %211, i1 0)
  br i1 %212, label %233, label %239
213:
  %214 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !62
  %215 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %214, i64 0, i32 3
  %216 = load ptr addrspace(1), ptr addrspace(1) %215, align 8
  %217 = bitcast ptr addrspace(1) %216 to ptr addrspace(1)
  %218 = load i64, ptr %7
  %219 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %218), !dbg !63
  %220 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %217, i64 0, i64 0
  store ptr addrspace(1) %219, ptr addrspace(1) %220
  %221 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %214, i64 0, i32 1
  store i64 1, ptr addrspace(1) %221
  %222 = bitcast ptr addrspace(1) %214 to ptr addrspace(1)
  %223 = getelementptr i8, ptr addrspace(1) %222, i64 864691128455135236
  store ptr addrspace(1) %223, ptr %8
  %224 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %224), !dbg !64
  store ptr addrspace(1) null, ptr %9
  br label %103
225:
  %226 = bitcast ptr %69 to ptr
  %227 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %226, i32 0, i32 3
  %228 = bitcast ptr %73 to ptr
  %229 = call i64 %228(ptr %227, i64 1), !dbg !53
  store i64 %229, ptr %7
  br label %232
230:
  %231 = call i64 %73(i64 1), !dbg !54
  store i64 %231, ptr %7
  br label %232
232:
  br label %213
233:
  %234 = bitcast ptr %69 to ptr
  %235 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %234, i32 0, i32 3
  %236 = load ptr, ptr %74
  %237 = call ptr addrspace(1) %236(ptr %73, ptr %208, i64 1, i1 1, ptr %235), !dbg !58
  %238 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %237), !dbg !59
  store i64 %238, ptr %7
  br label %244
239:
  %240 = addrspacecast ptr addrspace(1) null to ptr
  %241 = load ptr, ptr %74
  %242 = call ptr addrspace(1) %241(ptr %73, ptr %208, i64 1, i1 0, ptr %240), !dbg !60
  %243 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %242), !dbg !61
  store i64 %243, ptr %7
  br label %244
244:
  br label %213
}
define internal i64 @_B_f1(i64 %0) !dbg !7 {
  %i = alloca i64
  %2 = alloca i8
  %3 = load ptr, ptr @_bal_stack_guard
  %4 = icmp ult ptr %2, %3
  br i1 %4, label %7, label %5
5:
  store i64 %0, ptr %i
  %6 = load i64, ptr %i
  ret i64 %6
7:
  %8 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !65
  call void @_bal_panic(ptr addrspace(1) %8), !dbg !66
  unreachable
}
define internal i64 @_B_f2(i64 %0, i64 %1) !dbg !9 {
  %i = alloca i64
  %j = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %i
  store i64 %1, ptr %j
  %9 = load i64, ptr %i
  %10 = load i64, ptr %j
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !69
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !67
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !68
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 6913), !dbg !67
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/typeTest6-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"f1", linkageName:"_B_f1", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"f2", linkageName:"_B_f2", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 5, column: 16, scope: !5)
!13 = !DILocation(line: 6, column: 11, scope: !5)
!14 = !DILocation(line: 7, column: 9, scope: !5)
!15 = !DILocation(line: 11, column: 19, scope: !5)
!16 = !DILocation(line: 11, column: 19, scope: !5)
!17 = !DILocation(line: 11, column: 19, scope: !5)
!18 = !DILocation(line: 11, column: 19, scope: !5)
!19 = !DILocation(line: 11, column: 19, scope: !5)
!20 = !DILocation(line: 11, column: 19, scope: !5)
!21 = !DILocation(line: 11, column: 19, scope: !5)
!22 = !DILocation(line: 11, column: 19, scope: !5)
!23 = !DILocation(line: 11, column: 19, scope: !5)
!24 = !DILocation(line: 11, column: 19, scope: !5)
!25 = !DILocation(line: 11, column: 8, scope: !5)
!26 = !DILocation(line: 8, column: 19, scope: !5)
!27 = !DILocation(line: 8, column: 19, scope: !5)
!28 = !DILocation(line: 8, column: 19, scope: !5)
!29 = !DILocation(line: 8, column: 19, scope: !5)
!30 = !DILocation(line: 8, column: 19, scope: !5)
!31 = !DILocation(line: 8, column: 19, scope: !5)
!32 = !DILocation(line: 8, column: 19, scope: !5)
!33 = !DILocation(line: 8, column: 19, scope: !5)
!34 = !DILocation(line: 8, column: 19, scope: !5)
!35 = !DILocation(line: 8, column: 19, scope: !5)
!36 = !DILocation(line: 8, column: 19, scope: !5)
!37 = !DILocation(line: 8, column: 19, scope: !5)
!38 = !DILocation(line: 8, column: 8, scope: !5)
!39 = !DILocation(line: 13, column: 6, scope: !5)
!40 = !DILocation(line: 14, column: 9, scope: !5)
!41 = !DILocation(line: 18, column: 19, scope: !5)
!42 = !DILocation(line: 18, column: 19, scope: !5)
!43 = !DILocation(line: 18, column: 19, scope: !5)
!44 = !DILocation(line: 18, column: 19, scope: !5)
!45 = !DILocation(line: 18, column: 19, scope: !5)
!46 = !DILocation(line: 18, column: 19, scope: !5)
!47 = !DILocation(line: 18, column: 19, scope: !5)
!48 = !DILocation(line: 18, column: 19, scope: !5)
!49 = !DILocation(line: 18, column: 19, scope: !5)
!50 = !DILocation(line: 18, column: 19, scope: !5)
!51 = !DILocation(line: 18, column: 8, scope: !5)
!52 = !DILocation(line: 15, column: 19, scope: !5)
!53 = !DILocation(line: 15, column: 19, scope: !5)
!54 = !DILocation(line: 15, column: 19, scope: !5)
!55 = !DILocation(line: 15, column: 19, scope: !5)
!56 = !DILocation(line: 15, column: 19, scope: !5)
!57 = !DILocation(line: 15, column: 19, scope: !5)
!58 = !DILocation(line: 15, column: 19, scope: !5)
!59 = !DILocation(line: 15, column: 19, scope: !5)
!60 = !DILocation(line: 15, column: 19, scope: !5)
!61 = !DILocation(line: 15, column: 19, scope: !5)
!62 = !DILocation(line: 15, column: 19, scope: !5)
!63 = !DILocation(line: 15, column: 19, scope: !5)
!64 = !DILocation(line: 15, column: 8, scope: !5)
!65 = !DILocation(line: 0, column: 0, scope: !7)
!66 = !DILocation(line: 22, column: 9, scope: !7)
!67 = !DILocation(line: 0, column: 0, scope: !9)
!68 = !DILocation(line: 26, column: 9, scope: !9)
!69 = !DILocation(line: 28, column: 0, scope: !9)
