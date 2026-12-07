@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_bar}, align 8
@_Bi04root4 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root4, ptr @_B_baz}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @_Bb0m4lang5arraypush(ptr addrspace(1), ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %result = alloca i64
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %g = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca i64
  %13 = alloca ptr addrspace(1)
  %14 = alloca i64
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %h = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca i8
  %22 = load ptr, ptr @_bal_stack_guard
  %23 = icmp ult ptr %21, %22
  br i1 %23, label %48, label %24
24:
  %25 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !15
  store ptr addrspace(1) %25, ptr %f
  %26 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 3), !dbg !16
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %28 = load ptr addrspace(1), ptr addrspace(1) %27, align 8
  %29 = bitcast ptr addrspace(1) %28 to ptr addrspace(1)
  %30 = getelementptr inbounds [0 x i64], ptr addrspace(1) %29, i64 0, i64 0
  store i64 3, ptr addrspace(1) %30
  %31 = getelementptr inbounds [0 x i64], ptr addrspace(1) %29, i64 0, i64 1
  store i64 4, ptr addrspace(1) %31
  %32 = getelementptr inbounds [0 x i64], ptr addrspace(1) %29, i64 0, i64 2
  store i64 5, ptr addrspace(1) %32
  %33 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  store i64 3, ptr addrspace(1) %33
  %34 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %35 = getelementptr i8, ptr addrspace(1) %34, i64 864691128455135236
  store ptr addrspace(1) %35, ptr %1
  %36 = load ptr addrspace(1), ptr %f
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 72057594037927928)
  %38 = addrspacecast ptr addrspace(1) %37 to ptr
  %39 = bitcast ptr %38 to ptr
  %40 = getelementptr inbounds {ptr, ptr}, ptr %39, i32 0, i32 0
  %41 = load ptr, ptr %40
  %42 = getelementptr inbounds {ptr, ptr}, ptr %39, i32 0, i32 1
  %43 = load ptr, ptr %42
  %44 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %41, i32 0, i32 1
  %45 = load ptr addrspace(1), ptr %f
  %46 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %45, i64 4)
  %47 = icmp ne ptr addrspace(1) %46, null
  br i1 %47, label %50, label %54
48:
  %49 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !14
  unreachable
50:
  %51 = load ptr addrspace(1), ptr %f
  %52 = call i1 @_bal_function_is_closure(ptr addrspace(1) %51), !dbg !17
  %53 = call i1 @llvm.expect.i1(i1 %52, i1 0)
  br i1 %53, label %111, label %117
54:
  %55 = and i64 72057594037927935, 1
  %56 = or i64 2449958197289549824, %55
  %57 = getelementptr i8, ptr addrspace(1) null, i64 %56
  %58 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %57), !dbg !20
  %59 = and i64 72057594037927935, 2
  %60 = or i64 2449958197289549824, %59
  %61 = getelementptr i8, ptr addrspace(1) null, i64 %60
  %62 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %61), !dbg !21
  %63 = load ptr addrspace(1), ptr %1
  %64 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %63, i64 72057594037927928)
  %65 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i32 0, i32 1
  %67 = load i64, ptr addrspace(1) %66
  %68 = add i64 2, %67
  %69 = call ptr @_bal_function_alloc_uniform_args(i64 %68), !dbg !22
  %70 = getelementptr inbounds ptr addrspace(1), ptr %69, i64 0
  store ptr addrspace(1) %58, ptr %70
  %71 = getelementptr inbounds ptr addrspace(1), ptr %69, i64 1
  store ptr addrspace(1) %62, ptr %71
  call void @_bal_function_add_to_uniform_args(ptr %69, ptr addrspace(1) %65, i64 2), !dbg !23
  %72 = load ptr addrspace(1), ptr %f
  %73 = call i1 @_bal_function_is_closure(ptr addrspace(1) %72), !dbg !24
  %74 = call i1 @llvm.expect.i1(i1 %73, i1 0)
  br i1 %74, label %121, label %127
75:
  %76 = load i64, ptr %2
  store i64 %76, ptr %result
  %77 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !29
  %78 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 3
  %79 = load ptr addrspace(1), ptr addrspace(1) %78, align 8
  %80 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %81 = load i64, ptr %result
  %82 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %81), !dbg !30
  %83 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %80, i64 0, i64 0
  store ptr addrspace(1) %82, ptr addrspace(1) %83
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 1
  store i64 1, ptr addrspace(1) %84
  %85 = bitcast ptr addrspace(1) %77 to ptr addrspace(1)
  %86 = getelementptr i8, ptr addrspace(1) %85, i64 864691128455135236
  store ptr addrspace(1) %86, ptr %3
  %87 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %87), !dbg !31
  store ptr addrspace(1) null, ptr %4
  %88 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !32
  store ptr addrspace(1) %88, ptr %g
  %89 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 3), !dbg !33
  %90 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %89, i64 0, i32 3
  %91 = load ptr addrspace(1), ptr addrspace(1) %90, align 8
  %92 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %93 = getelementptr inbounds [0 x i64], ptr addrspace(1) %92, i64 0, i64 0
  store i64 3, ptr addrspace(1) %93
  %94 = getelementptr inbounds [0 x i64], ptr addrspace(1) %92, i64 0, i64 1
  store i64 4, ptr addrspace(1) %94
  %95 = getelementptr inbounds [0 x i64], ptr addrspace(1) %92, i64 0, i64 2
  store i64 5, ptr addrspace(1) %95
  %96 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %89, i64 0, i32 1
  store i64 3, ptr addrspace(1) %96
  %97 = bitcast ptr addrspace(1) %89 to ptr addrspace(1)
  %98 = getelementptr i8, ptr addrspace(1) %97, i64 864691128455135236
  store ptr addrspace(1) %98, ptr %5
  %99 = load ptr addrspace(1), ptr %g
  %100 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %99, i64 72057594037927928)
  %101 = addrspacecast ptr addrspace(1) %100 to ptr
  %102 = bitcast ptr %101 to ptr
  %103 = getelementptr inbounds {ptr, ptr}, ptr %102, i32 0, i32 0
  %104 = load ptr, ptr %103
  %105 = getelementptr inbounds {ptr, ptr}, ptr %102, i32 0, i32 1
  %106 = load ptr, ptr %105
  %107 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %104, i32 0, i32 1
  %108 = load ptr addrspace(1), ptr %g
  %109 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %108, i64 4)
  %110 = icmp ne ptr addrspace(1) %109, null
  br i1 %110, label %133, label %137
111:
  %112 = bitcast ptr %39 to ptr
  %113 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %112, i32 0, i32 3
  %114 = load ptr addrspace(1), ptr %1
  %115 = bitcast ptr %43 to ptr
  %116 = call i64 %115(ptr %113, i64 1, i64 2, ptr addrspace(1) %114), !dbg !18
  store i64 %116, ptr %2
  br label %120
117:
  %118 = load ptr addrspace(1), ptr %1
  %119 = call i64 %43(i64 1, i64 2, ptr addrspace(1) %118), !dbg !19
  store i64 %119, ptr %2
  br label %120
120:
  br label %75
121:
  %122 = bitcast ptr %39 to ptr
  %123 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %122, i32 0, i32 3
  %124 = load ptr, ptr %44
  %125 = call ptr addrspace(1) %124(ptr %43, ptr %69, i64 %68, i1 1, ptr %123), !dbg !25
  %126 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %125), !dbg !26
  store i64 %126, ptr %2
  br label %132
127:
  %128 = addrspacecast ptr addrspace(1) null to ptr
  %129 = load ptr, ptr %44
  %130 = call ptr addrspace(1) %129(ptr %43, ptr %69, i64 %68, i1 0, ptr %128), !dbg !27
  %131 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %130), !dbg !28
  store i64 %131, ptr %2
  br label %132
132:
  br label %75
133:
  %134 = load ptr addrspace(1), ptr %g
  %135 = call i1 @_bal_function_is_closure(ptr addrspace(1) %134), !dbg !34
  %136 = call i1 @llvm.expect.i1(i1 %135, i1 0)
  br i1 %136, label %185, label %191
137:
  %138 = and i64 72057594037927935, 1
  %139 = or i64 2449958197289549824, %138
  %140 = getelementptr i8, ptr addrspace(1) null, i64 %139
  %141 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %140), !dbg !37
  %142 = and i64 72057594037927935, 2
  %143 = or i64 2449958197289549824, %142
  %144 = getelementptr i8, ptr addrspace(1) null, i64 %143
  %145 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %144), !dbg !38
  %146 = load ptr addrspace(1), ptr %5
  %147 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %146, i64 72057594037927928)
  %148 = bitcast ptr addrspace(1) %147 to ptr addrspace(1)
  %149 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %148, i32 0, i32 1
  %150 = load i64, ptr addrspace(1) %149
  %151 = add i64 2, %150
  %152 = call ptr @_bal_function_alloc_uniform_args(i64 %151), !dbg !39
  %153 = getelementptr inbounds ptr addrspace(1), ptr %152, i64 0
  store ptr addrspace(1) %141, ptr %153
  %154 = getelementptr inbounds ptr addrspace(1), ptr %152, i64 1
  store ptr addrspace(1) %145, ptr %154
  call void @_bal_function_add_to_uniform_args(ptr %152, ptr addrspace(1) %148, i64 2), !dbg !40
  %155 = load ptr addrspace(1), ptr %g
  %156 = call i1 @_bal_function_is_closure(ptr addrspace(1) %155), !dbg !41
  %157 = call i1 @llvm.expect.i1(i1 %156, i1 0)
  br i1 %157, label %195, label %201
158:
  %159 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !46
  %160 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %159, i64 0, i32 3
  %161 = load ptr addrspace(1), ptr addrspace(1) %160, align 8
  %162 = bitcast ptr addrspace(1) %161 to ptr addrspace(1)
  %163 = load i64, ptr %6
  %164 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %163), !dbg !47
  %165 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %162, i64 0, i64 0
  store ptr addrspace(1) %164, ptr addrspace(1) %165
  %166 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %159, i64 0, i32 1
  store i64 1, ptr addrspace(1) %166
  %167 = bitcast ptr addrspace(1) %159 to ptr addrspace(1)
  %168 = getelementptr i8, ptr addrspace(1) %167, i64 864691128455135236
  store ptr addrspace(1) %168, ptr %7
  %169 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %169), !dbg !48
  store ptr addrspace(1) null, ptr %8
  %170 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 0), !dbg !49
  %171 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %172 = getelementptr i8, ptr addrspace(1) %171, i64 864691128455135236
  store ptr addrspace(1) %172, ptr %9
  %173 = load ptr addrspace(1), ptr %g
  %174 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %173, i64 72057594037927928)
  %175 = addrspacecast ptr addrspace(1) %174 to ptr
  %176 = bitcast ptr %175 to ptr
  %177 = getelementptr inbounds {ptr, ptr}, ptr %176, i32 0, i32 0
  %178 = load ptr, ptr %177
  %179 = getelementptr inbounds {ptr, ptr}, ptr %176, i32 0, i32 1
  %180 = load ptr, ptr %179
  %181 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %178, i32 0, i32 1
  %182 = load ptr addrspace(1), ptr %g
  %183 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %182, i64 4)
  %184 = icmp ne ptr addrspace(1) %183, null
  br i1 %184, label %207, label %211
185:
  %186 = bitcast ptr %102 to ptr
  %187 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %186, i32 0, i32 3
  %188 = load ptr addrspace(1), ptr %5
  %189 = bitcast ptr %106 to ptr
  %190 = call i64 %189(ptr %187, i64 1, i64 2, ptr addrspace(1) %188), !dbg !35
  store i64 %190, ptr %6
  br label %194
191:
  %192 = load ptr addrspace(1), ptr %5
  %193 = call i64 %106(i64 1, i64 2, ptr addrspace(1) %192), !dbg !36
  store i64 %193, ptr %6
  br label %194
194:
  br label %158
195:
  %196 = bitcast ptr %102 to ptr
  %197 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %196, i32 0, i32 3
  %198 = load ptr, ptr %107
  %199 = call ptr addrspace(1) %198(ptr %106, ptr %152, i64 %151, i1 1, ptr %197), !dbg !42
  %200 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %199), !dbg !43
  store i64 %200, ptr %6
  br label %206
201:
  %202 = addrspacecast ptr addrspace(1) null to ptr
  %203 = load ptr, ptr %107
  %204 = call ptr addrspace(1) %203(ptr %106, ptr %152, i64 %151, i1 0, ptr %202), !dbg !44
  %205 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %204), !dbg !45
  store i64 %205, ptr %6
  br label %206
206:
  br label %158
207:
  %208 = load ptr addrspace(1), ptr %g
  %209 = call i1 @_bal_function_is_closure(ptr addrspace(1) %208), !dbg !50
  %210 = call i1 @llvm.expect.i1(i1 %209, i1 0)
  br i1 %210, label %248, label %254
211:
  %212 = and i64 72057594037927935, 1
  %213 = or i64 2449958197289549824, %212
  %214 = getelementptr i8, ptr addrspace(1) null, i64 %213
  %215 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %214), !dbg !53
  %216 = and i64 72057594037927935, 2
  %217 = or i64 2449958197289549824, %216
  %218 = getelementptr i8, ptr addrspace(1) null, i64 %217
  %219 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %218), !dbg !54
  %220 = load ptr addrspace(1), ptr %9
  %221 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %220, i64 72057594037927928)
  %222 = bitcast ptr addrspace(1) %221 to ptr addrspace(1)
  %223 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i32 0, i32 1
  %224 = load i64, ptr addrspace(1) %223
  %225 = add i64 2, %224
  %226 = call ptr @_bal_function_alloc_uniform_args(i64 %225), !dbg !55
  %227 = getelementptr inbounds ptr addrspace(1), ptr %226, i64 0
  store ptr addrspace(1) %215, ptr %227
  %228 = getelementptr inbounds ptr addrspace(1), ptr %226, i64 1
  store ptr addrspace(1) %219, ptr %228
  call void @_bal_function_add_to_uniform_args(ptr %226, ptr addrspace(1) %222, i64 2), !dbg !56
  %229 = load ptr addrspace(1), ptr %g
  %230 = call i1 @_bal_function_is_closure(ptr addrspace(1) %229), !dbg !57
  %231 = call i1 @llvm.expect.i1(i1 %230, i1 0)
  br i1 %231, label %258, label %264
232:
  %233 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 0), !dbg !62
  %234 = bitcast ptr addrspace(1) %233 to ptr addrspace(1)
  %235 = getelementptr i8, ptr addrspace(1) %234, i64 864691128455135236
  store ptr addrspace(1) %235, ptr %11
  %236 = load ptr addrspace(1), ptr %g
  %237 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %236, i64 72057594037927928)
  %238 = addrspacecast ptr addrspace(1) %237 to ptr
  %239 = bitcast ptr %238 to ptr
  %240 = getelementptr inbounds {ptr, ptr}, ptr %239, i32 0, i32 0
  %241 = load ptr, ptr %240
  %242 = getelementptr inbounds {ptr, ptr}, ptr %239, i32 0, i32 1
  %243 = load ptr, ptr %242
  %244 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %241, i32 0, i32 1
  %245 = load ptr addrspace(1), ptr %g
  %246 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %245, i64 4)
  %247 = icmp ne ptr addrspace(1) %246, null
  br i1 %247, label %270, label %274
248:
  %249 = bitcast ptr %176 to ptr
  %250 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %249, i32 0, i32 3
  %251 = load ptr addrspace(1), ptr %9
  %252 = bitcast ptr %180 to ptr
  %253 = call i64 %252(ptr %250, i64 1, i64 2, ptr addrspace(1) %251), !dbg !51
  store i64 %253, ptr %10
  br label %257
254:
  %255 = load ptr addrspace(1), ptr %9
  %256 = call i64 %180(i64 1, i64 2, ptr addrspace(1) %255), !dbg !52
  store i64 %256, ptr %10
  br label %257
257:
  br label %232
258:
  %259 = bitcast ptr %176 to ptr
  %260 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %259, i32 0, i32 3
  %261 = load ptr, ptr %181
  %262 = call ptr addrspace(1) %261(ptr %180, ptr %226, i64 %225, i1 1, ptr %260), !dbg !58
  %263 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %262), !dbg !59
  store i64 %263, ptr %10
  br label %269
264:
  %265 = addrspacecast ptr addrspace(1) null to ptr
  %266 = load ptr, ptr %181
  %267 = call ptr addrspace(1) %266(ptr %180, ptr %226, i64 %225, i1 0, ptr %265), !dbg !60
  %268 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %267), !dbg !61
  store i64 %268, ptr %10
  br label %269
269:
  br label %232
270:
  %271 = load ptr addrspace(1), ptr %g
  %272 = call i1 @_bal_function_is_closure(ptr addrspace(1) %271), !dbg !63
  %273 = call i1 @llvm.expect.i1(i1 %272, i1 0)
  br i1 %273, label %316, label %322
274:
  %275 = and i64 72057594037927935, 3
  %276 = or i64 2449958197289549824, %275
  %277 = getelementptr i8, ptr addrspace(1) null, i64 %276
  %278 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %277), !dbg !66
  %279 = and i64 72057594037927935, 4
  %280 = or i64 2449958197289549824, %279
  %281 = getelementptr i8, ptr addrspace(1) null, i64 %280
  %282 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %281), !dbg !67
  %283 = load ptr addrspace(1), ptr %11
  %284 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %283, i64 72057594037927928)
  %285 = bitcast ptr addrspace(1) %284 to ptr addrspace(1)
  %286 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %285, i32 0, i32 1
  %287 = load i64, ptr addrspace(1) %286
  %288 = add i64 2, %287
  %289 = call ptr @_bal_function_alloc_uniform_args(i64 %288), !dbg !68
  %290 = getelementptr inbounds ptr addrspace(1), ptr %289, i64 0
  store ptr addrspace(1) %278, ptr %290
  %291 = getelementptr inbounds ptr addrspace(1), ptr %289, i64 1
  store ptr addrspace(1) %282, ptr %291
  call void @_bal_function_add_to_uniform_args(ptr %289, ptr addrspace(1) %285, i64 2), !dbg !69
  %292 = load ptr addrspace(1), ptr %g
  %293 = call i1 @_bal_function_is_closure(ptr addrspace(1) %292), !dbg !70
  %294 = call i1 @llvm.expect.i1(i1 %293, i1 0)
  br i1 %294, label %326, label %332
295:
  %296 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !75
  %297 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %296, i64 0, i32 3
  %298 = load ptr addrspace(1), ptr addrspace(1) %297, align 8
  %299 = bitcast ptr addrspace(1) %298 to ptr addrspace(1)
  %300 = getelementptr inbounds [0 x i64], ptr addrspace(1) %299, i64 0, i64 0
  store i64 5, ptr addrspace(1) %300
  %301 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %296, i64 0, i32 1
  store i64 1, ptr addrspace(1) %301
  %302 = bitcast ptr addrspace(1) %296 to ptr addrspace(1)
  %303 = getelementptr i8, ptr addrspace(1) %302, i64 864691128455135236
  store ptr addrspace(1) %303, ptr %13
  %304 = load ptr addrspace(1), ptr %f
  %305 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %304, i64 72057594037927928)
  %306 = addrspacecast ptr addrspace(1) %305 to ptr
  %307 = bitcast ptr %306 to ptr
  %308 = getelementptr inbounds {ptr, ptr}, ptr %307, i32 0, i32 0
  %309 = load ptr, ptr %308
  %310 = getelementptr inbounds {ptr, ptr}, ptr %307, i32 0, i32 1
  %311 = load ptr, ptr %310
  %312 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %309, i32 0, i32 1
  %313 = load ptr addrspace(1), ptr %f
  %314 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %313, i64 4)
  %315 = icmp ne ptr addrspace(1) %314, null
  br i1 %315, label %338, label %342
316:
  %317 = bitcast ptr %239 to ptr
  %318 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %317, i32 0, i32 3
  %319 = load ptr addrspace(1), ptr %11
  %320 = bitcast ptr %243 to ptr
  %321 = call i64 %320(ptr %318, i64 3, i64 4, ptr addrspace(1) %319), !dbg !64
  store i64 %321, ptr %12
  br label %325
322:
  %323 = load ptr addrspace(1), ptr %11
  %324 = call i64 %243(i64 3, i64 4, ptr addrspace(1) %323), !dbg !65
  store i64 %324, ptr %12
  br label %325
325:
  br label %295
326:
  %327 = bitcast ptr %239 to ptr
  %328 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %327, i32 0, i32 3
  %329 = load ptr, ptr %244
  %330 = call ptr addrspace(1) %329(ptr %243, ptr %289, i64 %288, i1 1, ptr %328), !dbg !71
  %331 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %330), !dbg !72
  store i64 %331, ptr %12
  br label %337
332:
  %333 = addrspacecast ptr addrspace(1) null to ptr
  %334 = load ptr, ptr %244
  %335 = call ptr addrspace(1) %334(ptr %243, ptr %289, i64 %288, i1 0, ptr %333), !dbg !73
  %336 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %335), !dbg !74
  store i64 %336, ptr %12
  br label %337
337:
  br label %295
338:
  %339 = load ptr addrspace(1), ptr %f
  %340 = call i1 @_bal_function_is_closure(ptr addrspace(1) %339), !dbg !76
  %341 = call i1 @llvm.expect.i1(i1 %340, i1 0)
  br i1 %341, label %394, label %402
342:
  %343 = load i64, ptr %10
  %344 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %343), !dbg !79
  %345 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %344), !dbg !80
  %346 = load i64, ptr %12
  %347 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %346), !dbg !81
  %348 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %347), !dbg !82
  %349 = load ptr addrspace(1), ptr %13
  %350 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %349, i64 72057594037927928)
  %351 = bitcast ptr addrspace(1) %350 to ptr addrspace(1)
  %352 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %351, i32 0, i32 1
  %353 = load i64, ptr addrspace(1) %352
  %354 = add i64 2, %353
  %355 = call ptr @_bal_function_alloc_uniform_args(i64 %354), !dbg !83
  %356 = getelementptr inbounds ptr addrspace(1), ptr %355, i64 0
  store ptr addrspace(1) %345, ptr %356
  %357 = getelementptr inbounds ptr addrspace(1), ptr %355, i64 1
  store ptr addrspace(1) %348, ptr %357
  call void @_bal_function_add_to_uniform_args(ptr %355, ptr addrspace(1) %351, i64 2), !dbg !84
  %358 = load ptr addrspace(1), ptr %f
  %359 = call i1 @_bal_function_is_closure(ptr addrspace(1) %358), !dbg !85
  %360 = call i1 @llvm.expect.i1(i1 %359, i1 0)
  br i1 %360, label %408, label %414
361:
  %362 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !90
  %363 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %362, i64 0, i32 3
  %364 = load ptr addrspace(1), ptr addrspace(1) %363, align 8
  %365 = bitcast ptr addrspace(1) %364 to ptr addrspace(1)
  %366 = load i64, ptr %14
  %367 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %366), !dbg !91
  %368 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %365, i64 0, i64 0
  store ptr addrspace(1) %367, ptr addrspace(1) %368
  %369 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %362, i64 0, i32 1
  store i64 1, ptr addrspace(1) %369
  %370 = bitcast ptr addrspace(1) %362 to ptr addrspace(1)
  %371 = getelementptr i8, ptr addrspace(1) %370, i64 864691128455135236
  store ptr addrspace(1) %371, ptr %15
  %372 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %372), !dbg !92
  store ptr addrspace(1) null, ptr %16
  %373 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !93
  store ptr addrspace(1) %373, ptr %h
  %374 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !94
  %375 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %374, i64 0, i32 3
  %376 = load ptr addrspace(1), ptr addrspace(1) %375, align 8
  %377 = bitcast ptr addrspace(1) %376 to ptr addrspace(1)
  %378 = getelementptr inbounds [0 x i64], ptr addrspace(1) %377, i64 0, i64 0
  store i64 3, ptr addrspace(1) %378
  %379 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %374, i64 0, i32 1
  store i64 1, ptr addrspace(1) %379
  %380 = bitcast ptr addrspace(1) %374 to ptr addrspace(1)
  %381 = getelementptr i8, ptr addrspace(1) %380, i64 864691128455135236
  store ptr addrspace(1) %381, ptr %17
  %382 = load ptr addrspace(1), ptr %h
  %383 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %382, i64 72057594037927928)
  %384 = addrspacecast ptr addrspace(1) %383 to ptr
  %385 = bitcast ptr %384 to ptr
  %386 = getelementptr inbounds {ptr, ptr}, ptr %385, i32 0, i32 0
  %387 = load ptr, ptr %386
  %388 = getelementptr inbounds {ptr, ptr}, ptr %385, i32 0, i32 1
  %389 = load ptr, ptr %388
  %390 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %387, i32 0, i32 1
  %391 = load ptr addrspace(1), ptr %h
  %392 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %391, i64 4)
  %393 = icmp ne ptr addrspace(1) %392, null
  br i1 %393, label %420, label %424
394:
  %395 = bitcast ptr %307 to ptr
  %396 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %395, i32 0, i32 3
  %397 = load i64, ptr %10
  %398 = load i64, ptr %12
  %399 = load ptr addrspace(1), ptr %13
  %400 = bitcast ptr %311 to ptr
  %401 = call i64 %400(ptr %396, i64 %397, i64 %398, ptr addrspace(1) %399), !dbg !77
  store i64 %401, ptr %14
  br label %407
402:
  %403 = load i64, ptr %10
  %404 = load i64, ptr %12
  %405 = load ptr addrspace(1), ptr %13
  %406 = call i64 %311(i64 %403, i64 %404, ptr addrspace(1) %405), !dbg !78
  store i64 %406, ptr %14
  br label %407
407:
  br label %361
408:
  %409 = bitcast ptr %307 to ptr
  %410 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %409, i32 0, i32 3
  %411 = load ptr, ptr %312
  %412 = call ptr addrspace(1) %411(ptr %311, ptr %355, i64 %354, i1 1, ptr %410), !dbg !86
  %413 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %412), !dbg !87
  store i64 %413, ptr %14
  br label %419
414:
  %415 = addrspacecast ptr addrspace(1) null to ptr
  %416 = load ptr, ptr %312
  %417 = call ptr addrspace(1) %416(ptr %311, ptr %355, i64 %354, i1 0, ptr %415), !dbg !88
  %418 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %417), !dbg !89
  store i64 %418, ptr %14
  br label %419
419:
  br label %361
420:
  %421 = load ptr addrspace(1), ptr %h
  %422 = call i1 @_bal_function_is_closure(ptr addrspace(1) %421), !dbg !95
  %423 = call i1 @llvm.expect.i1(i1 %422, i1 0)
  br i1 %423, label %457, label %463
424:
  %425 = and i64 72057594037927935, 1
  %426 = or i64 2449958197289549824, %425
  %427 = getelementptr i8, ptr addrspace(1) null, i64 %426
  %428 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %427), !dbg !98
  %429 = and i64 72057594037927935, 2
  %430 = or i64 2449958197289549824, %429
  %431 = getelementptr i8, ptr addrspace(1) null, i64 %430
  %432 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %431), !dbg !99
  %433 = load ptr addrspace(1), ptr %17
  %434 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %433, i64 72057594037927928)
  %435 = bitcast ptr addrspace(1) %434 to ptr addrspace(1)
  %436 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %435, i32 0, i32 1
  %437 = load i64, ptr addrspace(1) %436
  %438 = add i64 2, %437
  %439 = call ptr @_bal_function_alloc_uniform_args(i64 %438), !dbg !100
  %440 = getelementptr inbounds ptr addrspace(1), ptr %439, i64 0
  store ptr addrspace(1) %428, ptr %440
  %441 = getelementptr inbounds ptr addrspace(1), ptr %439, i64 1
  store ptr addrspace(1) %432, ptr %441
  call void @_bal_function_add_to_uniform_args(ptr %439, ptr addrspace(1) %435, i64 2), !dbg !101
  %442 = load ptr addrspace(1), ptr %h
  %443 = call i1 @_bal_function_is_closure(ptr addrspace(1) %442), !dbg !102
  %444 = call i1 @llvm.expect.i1(i1 %443, i1 0)
  br i1 %444, label %467, label %472
445:
  %446 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !105
  %447 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %446, i64 0, i32 3
  %448 = load ptr addrspace(1), ptr addrspace(1) %447, align 8
  %449 = bitcast ptr addrspace(1) %448 to ptr addrspace(1)
  %450 = load ptr addrspace(1), ptr %18
  %451 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %450), !dbg !106
  %452 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %449, i64 0, i64 0
  store ptr addrspace(1) %451, ptr addrspace(1) %452
  %453 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %446, i64 0, i32 1
  store i64 1, ptr addrspace(1) %453
  %454 = bitcast ptr addrspace(1) %446 to ptr addrspace(1)
  %455 = getelementptr i8, ptr addrspace(1) %454, i64 864691128455135236
  store ptr addrspace(1) %455, ptr %19
  %456 = load ptr addrspace(1), ptr %19
  call void @_Bb02ioprintln(ptr addrspace(1) %456), !dbg !107
  store ptr addrspace(1) null, ptr %20
  ret void
457:
  %458 = bitcast ptr %385 to ptr
  %459 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %458, i32 0, i32 3
  %460 = load ptr addrspace(1), ptr %17
  %461 = bitcast ptr %389 to ptr
  %462 = call ptr addrspace(1) %461(ptr %459, i64 1, i64 2, ptr addrspace(1) %460), !dbg !96
  store ptr addrspace(1) %462, ptr %18
  br label %466
463:
  %464 = load ptr addrspace(1), ptr %17
  %465 = call ptr addrspace(1) %389(i64 1, i64 2, ptr addrspace(1) %464), !dbg !97
  store ptr addrspace(1) %465, ptr %18
  br label %466
466:
  br label %445
467:
  %468 = bitcast ptr %385 to ptr
  %469 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %468, i32 0, i32 3
  %470 = load ptr, ptr %390
  %471 = call ptr addrspace(1) %470(ptr %389, ptr %439, i64 %438, i1 1, ptr %469), !dbg !103
  store ptr addrspace(1) %471, ptr %18
  br label %476
472:
  %473 = addrspacecast ptr addrspace(1) null to ptr
  %474 = load ptr, ptr %390
  %475 = call ptr addrspace(1) %474(ptr %389, ptr %439, i64 %438, i1 0, ptr %473), !dbg !104
  store ptr addrspace(1) %475, ptr %18
  br label %476
476:
  br label %445
}
define internal i64 @_B_foo(i64 %0, ptr addrspace(1) %1) !dbg !7 {
  %init = alloca i64
  %rest = alloca ptr addrspace(1)
  %result = alloca i64
  %3 = alloca i64
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i8
  %10 = load ptr, ptr @_bal_stack_guard
  %11 = icmp ult ptr %9, %10
  br i1 %11, label %38, label %12
12:
  store i64 %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %13 = load i64, ptr %init
  store i64 %13, ptr %result
  %14 = load ptr addrspace(1), ptr %rest
  %15 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %14), !dbg !110
  %16 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %15), !dbg !111
  store i64 %16, ptr %3
  store i64 0, ptr %i
  br label %17
17:
  %18 = load i64, ptr %i
  %19 = load i64, ptr %3
  %20 = icmp slt i64 %18, %19
  store i1 %20, ptr %4
  %21 = load i1, ptr %4
  br i1 %21, label %24, label %22
22:
  %23 = load i64, ptr %result
  ret i64 %23
24:
  %25 = load ptr addrspace(1), ptr %rest
  %26 = load i64, ptr %i
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 72057594037927928)
  %28 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %29 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %28, i64 0, i32 1
  %30 = load i64, ptr addrspace(1) %29, align 8
  %31 = icmp ult i64 %26, %30
  br i1 %31, label %40, label %43
32:
  %33 = load i64, ptr %i
  %34 = add nsw i64 %33, 1
  store i64 %34, ptr %7
  %35 = load i64, ptr %7
  store i64 %35, ptr %i
  br label %17
36:
  %37 = load ptr addrspace(1), ptr %8
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !112
  unreachable
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 4100), !dbg !108
  call void @_bal_panic(ptr addrspace(1) %39), !dbg !109
  unreachable
40:
  %41 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %25, i64 4)
  %42 = icmp ne ptr addrspace(1) %41, null
  br i1 %42, label %45, label %51
43:
  %44 = call ptr addrspace(1) @_bal_panic_construct(i64 4869), !dbg !108
  store ptr addrspace(1) %44, ptr %8
  br label %36
45:
  %46 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %28, i64 0, i32 3
  %47 = load ptr addrspace(1), ptr addrspace(1) %46, align 8
  %48 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %49 = getelementptr inbounds [0 x i64], ptr addrspace(1) %48, i64 0, i64 %26
  %50 = load i64, ptr addrspace(1) %49, align 8
  store i64 %50, ptr %5
  br label %57
51:
  %52 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %28, i64 0, i32 0
  %53 = load ptr, ptr addrspace(1) %52, align 8
  %54 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %53, i64 0, i32 6
  %55 = load ptr, ptr %54, align 8
  %56 = call i64 %55(ptr addrspace(1) %25, i64 %26)
  store i64 %56, ptr %5
  br label %57
57:
  %58 = load i64, ptr %result
  %59 = load i64, ptr %5
  %60 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %58, i64 %59)
  %61 = extractvalue {i64, i1} %60, 1
  br i1 %61, label %65, label %62
62:
  %63 = extractvalue {i64, i1} %60, 0
  store i64 %63, ptr %6
  %64 = load i64, ptr %6
  store i64 %64, ptr %result
  br label %32
65:
  %66 = call ptr addrspace(1) @_bal_panic_construct(i64 4865), !dbg !108
  store ptr addrspace(1) %66, ptr %8
  br label %36
}
define internal i64 @_B_bar(ptr addrspace(1) %0) !dbg !9 {
  %rest = alloca ptr addrspace(1)
  %result = alloca i64
  %2 = alloca i64
  %i = alloca i64
  %3 = alloca i1
  %4 = alloca i64
  %5 = alloca i64
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %36, label %11
11:
  store ptr addrspace(1) %0, ptr %rest
  store i64 1, ptr %result
  %12 = load ptr addrspace(1), ptr %rest
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %12), !dbg !115
  %14 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %13), !dbg !116
  store i64 %14, ptr %2
  store i64 0, ptr %i
  br label %15
15:
  %16 = load i64, ptr %i
  %17 = load i64, ptr %2
  %18 = icmp slt i64 %16, %17
  store i1 %18, ptr %3
  %19 = load i1, ptr %3
  br i1 %19, label %22, label %20
20:
  %21 = load i64, ptr %result
  ret i64 %21
22:
  %23 = load ptr addrspace(1), ptr %rest
  %24 = load i64, ptr %i
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 72057594037927928)
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  %28 = load i64, ptr addrspace(1) %27, align 8
  %29 = icmp ult i64 %24, %28
  br i1 %29, label %38, label %41
30:
  %31 = load i64, ptr %i
  %32 = add nsw i64 %31, 1
  store i64 %32, ptr %6
  %33 = load i64, ptr %6
  store i64 %33, ptr %i
  br label %15
34:
  %35 = load ptr addrspace(1), ptr %7
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !117
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 6148), !dbg !113
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !114
  unreachable
38:
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 4)
  %40 = icmp ne ptr addrspace(1) %39, null
  br i1 %40, label %43, label %49
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 6917), !dbg !113
  store ptr addrspace(1) %42, ptr %7
  br label %34
43:
  %44 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %45 = load ptr addrspace(1), ptr addrspace(1) %44, align 8
  %46 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %47 = getelementptr inbounds [0 x i64], ptr addrspace(1) %46, i64 0, i64 %24
  %48 = load i64, ptr addrspace(1) %47, align 8
  store i64 %48, ptr %4
  br label %55
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 0
  %51 = load ptr, ptr addrspace(1) %50, align 8
  %52 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %51, i64 0, i32 6
  %53 = load ptr, ptr %52, align 8
  %54 = call i64 %53(ptr addrspace(1) %23, i64 %24)
  store i64 %54, ptr %4
  br label %55
55:
  %56 = load i64, ptr %result
  %57 = load i64, ptr %4
  %58 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %56, i64 %57)
  %59 = extractvalue {i64, i1} %58, 1
  br i1 %59, label %63, label %60
60:
  %61 = extractvalue {i64, i1} %58, 0
  store i64 %61, ptr %5
  %62 = load i64, ptr %5
  store i64 %62, ptr %result
  br label %30
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 6913), !dbg !113
  store ptr addrspace(1) %64, ptr %7
  br label %34
}
define internal ptr addrspace(1) @_B_baz(i64 %0, ptr addrspace(1) %1) !dbg !11 {
  %init = alloca i64
  %rest = alloca ptr addrspace(1)
  %result = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %current = alloca i64
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %50, label %14
14:
  store i64 %0, ptr %init
  store ptr addrspace(1) %1, ptr %rest
  %15 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !120
  %16 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 3
  %17 = load ptr addrspace(1), ptr addrspace(1) %16, align 8
  %18 = bitcast ptr addrspace(1) %17 to ptr addrspace(1)
  %19 = load i64, ptr %init
  %20 = getelementptr inbounds [0 x i64], ptr addrspace(1) %18, i64 0, i64 0
  store i64 %19, ptr addrspace(1) %20
  %21 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 1
  store i64 1, ptr addrspace(1) %21
  %22 = bitcast ptr addrspace(1) %15 to ptr addrspace(1)
  %23 = getelementptr i8, ptr addrspace(1) %22, i64 864691128455135236
  store ptr addrspace(1) %23, ptr %3
  %24 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %24, ptr %result
  %25 = load i64, ptr %init
  store i64 %25, ptr %current
  %26 = load ptr addrspace(1), ptr %rest
  %27 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %26), !dbg !121
  %28 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %27), !dbg !122
  store i64 %28, ptr %4
  store i64 0, ptr %i
  br label %29
29:
  %30 = load i64, ptr %i
  %31 = load i64, ptr %4
  %32 = icmp slt i64 %30, %31
  store i1 %32, ptr %5
  %33 = load i1, ptr %5
  br i1 %33, label %36, label %34
34:
  %35 = load ptr addrspace(1), ptr %result
  ret ptr addrspace(1) %35
36:
  %37 = load ptr addrspace(1), ptr %rest
  %38 = load i64, ptr %i
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 72057594037927928)
  %40 = bitcast ptr addrspace(1) %39 to ptr addrspace(1)
  %41 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  %42 = load i64, ptr addrspace(1) %41, align 8
  %43 = icmp ult i64 %38, %42
  br i1 %43, label %52, label %55
44:
  %45 = load i64, ptr %i
  %46 = add nsw i64 %45, 1
  store i64 %46, ptr %9
  %47 = load i64, ptr %9
  store i64 %47, ptr %i
  br label %29
48:
  %49 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !125
  unreachable
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 8196), !dbg !118
  call void @_bal_panic(ptr addrspace(1) %51), !dbg !119
  unreachable
52:
  %53 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %54 = icmp ne ptr addrspace(1) %53, null
  br i1 %54, label %57, label %63
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 9221), !dbg !118
  store ptr addrspace(1) %56, ptr %10
  br label %48
57:
  %58 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %59 = load ptr addrspace(1), ptr addrspace(1) %58, align 8
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = getelementptr inbounds [0 x i64], ptr addrspace(1) %60, i64 0, i64 %38
  %62 = load i64, ptr addrspace(1) %61, align 8
  store i64 %62, ptr %6
  br label %69
63:
  %64 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 0
  %65 = load ptr, ptr addrspace(1) %64, align 8
  %66 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %65, i64 0, i32 6
  %67 = load ptr, ptr %66, align 8
  %68 = call i64 %67(ptr addrspace(1) %37, i64 %38)
  store i64 %68, ptr %6
  br label %69
69:
  %70 = load i64, ptr %current
  %71 = load i64, ptr %6
  %72 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %70, i64 %71)
  %73 = extractvalue {i64, i1} %72, 1
  br i1 %73, label %80, label %74
74:
  %75 = extractvalue {i64, i1} %72, 0
  store i64 %75, ptr %7
  %76 = load i64, ptr %7
  store i64 %76, ptr %current
  %77 = load ptr addrspace(1), ptr %result
  %78 = load i64, ptr %current
  %79 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %78), !dbg !123
  call void @_Bb0m4lang5arraypush(ptr addrspace(1) %77, ptr addrspace(1) %79), !dbg !124
  store ptr addrspace(1) null, ptr %8
  br label %44
80:
  %81 = call ptr addrspace(1) @_bal_panic_construct(i64 9217), !dbg !118
  store ptr addrspace(1) %81, ptr %10
  br label %48
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign21-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 16, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 24, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"baz", linkageName:"_B_baz", scope: !1, file: !1, line: 32, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 5, column: 16, scope: !5)
!15 = !DILocation(line: 6, column: 8, scope: !5)
!16 = !DILocation(line: 7, column: 25, scope: !5)
!17 = !DILocation(line: 7, column: 17, scope: !5)
!18 = !DILocation(line: 7, column: 17, scope: !5)
!19 = !DILocation(line: 7, column: 17, scope: !5)
!20 = !DILocation(line: 7, column: 17, scope: !5)
!21 = !DILocation(line: 7, column: 17, scope: !5)
!22 = !DILocation(line: 7, column: 17, scope: !5)
!23 = !DILocation(line: 7, column: 17, scope: !5)
!24 = !DILocation(line: 7, column: 17, scope: !5)
!25 = !DILocation(line: 7, column: 17, scope: !5)
!26 = !DILocation(line: 7, column: 17, scope: !5)
!27 = !DILocation(line: 7, column: 17, scope: !5)
!28 = !DILocation(line: 7, column: 17, scope: !5)
!29 = !DILocation(line: 8, column: 15, scope: !5)
!30 = !DILocation(line: 8, column: 15, scope: !5)
!31 = !DILocation(line: 8, column: 4, scope: !5)
!32 = !DILocation(line: 9, column: 8, scope: !5)
!33 = !DILocation(line: 10, column: 23, scope: !5)
!34 = !DILocation(line: 10, column: 15, scope: !5)
!35 = !DILocation(line: 10, column: 15, scope: !5)
!36 = !DILocation(line: 10, column: 15, scope: !5)
!37 = !DILocation(line: 10, column: 15, scope: !5)
!38 = !DILocation(line: 10, column: 15, scope: !5)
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
!49 = !DILocation(line: 11, column: 18, scope: !5)
!50 = !DILocation(line: 11, column: 17, scope: !5)
!51 = !DILocation(line: 11, column: 17, scope: !5)
!52 = !DILocation(line: 11, column: 17, scope: !5)
!53 = !DILocation(line: 11, column: 17, scope: !5)
!54 = !DILocation(line: 11, column: 17, scope: !5)
!55 = !DILocation(line: 11, column: 17, scope: !5)
!56 = !DILocation(line: 11, column: 17, scope: !5)
!57 = !DILocation(line: 11, column: 17, scope: !5)
!58 = !DILocation(line: 11, column: 17, scope: !5)
!59 = !DILocation(line: 11, column: 17, scope: !5)
!60 = !DILocation(line: 11, column: 17, scope: !5)
!61 = !DILocation(line: 11, column: 17, scope: !5)
!62 = !DILocation(line: 11, column: 26, scope: !5)
!63 = !DILocation(line: 11, column: 25, scope: !5)
!64 = !DILocation(line: 11, column: 25, scope: !5)
!65 = !DILocation(line: 11, column: 25, scope: !5)
!66 = !DILocation(line: 11, column: 25, scope: !5)
!67 = !DILocation(line: 11, column: 25, scope: !5)
!68 = !DILocation(line: 11, column: 25, scope: !5)
!69 = !DILocation(line: 11, column: 25, scope: !5)
!70 = !DILocation(line: 11, column: 25, scope: !5)
!71 = !DILocation(line: 11, column: 25, scope: !5)
!72 = !DILocation(line: 11, column: 25, scope: !5)
!73 = !DILocation(line: 11, column: 25, scope: !5)
!74 = !DILocation(line: 11, column: 25, scope: !5)
!75 = !DILocation(line: 11, column: 33, scope: !5)
!76 = !DILocation(line: 11, column: 15, scope: !5)
!77 = !DILocation(line: 11, column: 15, scope: !5)
!78 = !DILocation(line: 11, column: 15, scope: !5)
!79 = !DILocation(line: 11, column: 15, scope: !5)
!80 = !DILocation(line: 11, column: 15, scope: !5)
!81 = !DILocation(line: 11, column: 15, scope: !5)
!82 = !DILocation(line: 11, column: 15, scope: !5)
!83 = !DILocation(line: 11, column: 15, scope: !5)
!84 = !DILocation(line: 11, column: 15, scope: !5)
!85 = !DILocation(line: 11, column: 15, scope: !5)
!86 = !DILocation(line: 11, column: 15, scope: !5)
!87 = !DILocation(line: 11, column: 15, scope: !5)
!88 = !DILocation(line: 11, column: 15, scope: !5)
!89 = !DILocation(line: 11, column: 15, scope: !5)
!90 = !DILocation(line: 11, column: 15, scope: !5)
!91 = !DILocation(line: 11, column: 15, scope: !5)
!92 = !DILocation(line: 11, column: 4, scope: !5)
!93 = !DILocation(line: 12, column: 8, scope: !5)
!94 = !DILocation(line: 13, column: 23, scope: !5)
!95 = !DILocation(line: 13, column: 15, scope: !5)
!96 = !DILocation(line: 13, column: 15, scope: !5)
!97 = !DILocation(line: 13, column: 15, scope: !5)
!98 = !DILocation(line: 13, column: 15, scope: !5)
!99 = !DILocation(line: 13, column: 15, scope: !5)
!100 = !DILocation(line: 13, column: 15, scope: !5)
!101 = !DILocation(line: 13, column: 15, scope: !5)
!102 = !DILocation(line: 13, column: 15, scope: !5)
!103 = !DILocation(line: 13, column: 15, scope: !5)
!104 = !DILocation(line: 13, column: 15, scope: !5)
!105 = !DILocation(line: 13, column: 15, scope: !5)
!106 = !DILocation(line: 13, column: 15, scope: !5)
!107 = !DILocation(line: 13, column: 4, scope: !5)
!108 = !DILocation(line: 0, column: 0, scope: !7)
!109 = !DILocation(line: 16, column: 9, scope: !7)
!110 = !DILocation(line: 18, column: 31, scope: !7)
!111 = !DILocation(line: 18, column: 31, scope: !7)
!112 = !DILocation(line: 22, column: 0, scope: !7)
!113 = !DILocation(line: 0, column: 0, scope: !9)
!114 = !DILocation(line: 24, column: 9, scope: !9)
!115 = !DILocation(line: 26, column: 31, scope: !9)
!116 = !DILocation(line: 26, column: 31, scope: !9)
!117 = !DILocation(line: 30, column: 0, scope: !9)
!118 = !DILocation(line: 0, column: 0, scope: !11)
!119 = !DILocation(line: 32, column: 9, scope: !11)
!120 = !DILocation(line: 33, column: 19, scope: !11)
!121 = !DILocation(line: 35, column: 31, scope: !11)
!122 = !DILocation(line: 35, column: 31, scope: !11)
!123 = !DILocation(line: 37, column: 15, scope: !11)
!124 = !DILocation(line: 37, column: 15, scope: !11)
!125 = !DILocation(line: 40, column: 0, scope: !11)
