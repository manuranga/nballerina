@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_sum}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_max}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %a = alloca i64
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %g = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i64
  %13 = alloca ptr addrspace(1)
  %14 = alloca i64
  %15 = alloca ptr addrspace(1)
  %16 = alloca i64
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca i8
  %20 = load ptr, ptr @_bal_stack_guard
  %21 = icmp ult ptr %19, %20
  br i1 %21, label %47, label %22
22:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %23 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 5), !dbg !13
  %24 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 3
  %25 = load ptr addrspace(1), ptr addrspace(1) %24, align 8
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = getelementptr inbounds [0 x i64], ptr addrspace(1) %26, i64 0, i64 0
  store i64 1, ptr addrspace(1) %27
  %28 = getelementptr inbounds [0 x i64], ptr addrspace(1) %26, i64 0, i64 1
  store i64 2, ptr addrspace(1) %28
  %29 = getelementptr inbounds [0 x i64], ptr addrspace(1) %26, i64 0, i64 2
  store i64 3, ptr addrspace(1) %29
  %30 = getelementptr inbounds [0 x i64], ptr addrspace(1) %26, i64 0, i64 3
  store i64 4, ptr addrspace(1) %30
  %31 = getelementptr inbounds [0 x i64], ptr addrspace(1) %26, i64 0, i64 4
  store i64 5, ptr addrspace(1) %31
  %32 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %23, i64 0, i32 1
  store i64 5, ptr addrspace(1) %32
  %33 = bitcast ptr addrspace(1) %23 to ptr addrspace(1)
  %34 = getelementptr i8, ptr addrspace(1) %33, i64 864691128455135236
  store ptr addrspace(1) %34, ptr %1
  %35 = load ptr addrspace(1), ptr %f
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 72057594037927928)
  %37 = addrspacecast ptr addrspace(1) %36 to ptr
  %38 = bitcast ptr %37 to ptr
  %39 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 0
  %40 = load ptr, ptr %39
  %41 = getelementptr inbounds {ptr, ptr}, ptr %38, i32 0, i32 1
  %42 = load ptr, ptr %41
  %43 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %40, i32 0, i32 1
  %44 = load ptr addrspace(1), ptr %f
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %44, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %53
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %48), !dbg !12
  unreachable
49:
  %50 = load ptr addrspace(1), ptr %f
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !14
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %101, label %107
53:
  %54 = load ptr addrspace(1), ptr %1
  %55 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 72057594037927928)
  %56 = bitcast ptr addrspace(1) %55 to ptr addrspace(1)
  %57 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %56, i32 0, i32 1
  %58 = load i64, ptr addrspace(1) %57
  %59 = add i64 0, %58
  %60 = call ptr @_bal_function_alloc_uniform_args(i64 %59), !dbg !17
  call void @_bal_function_add_to_uniform_args(ptr %60, ptr addrspace(1) %56, i64 0), !dbg !18
  %61 = load ptr addrspace(1), ptr %f
  %62 = call i1 @_bal_function_is_closure(ptr addrspace(1) %61), !dbg !19
  %63 = call i1 @llvm.expect.i1(i1 %62, i1 0)
  br i1 %63, label %111, label %117
64:
  %65 = load i64, ptr %2
  store i64 %65, ptr %a
  %66 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !24
  %67 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 3
  %68 = load ptr addrspace(1), ptr addrspace(1) %67, align 8
  %69 = bitcast ptr addrspace(1) %68 to ptr addrspace(1)
  %70 = load i64, ptr %a
  %71 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %70), !dbg !25
  %72 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %69, i64 0, i64 0
  store ptr addrspace(1) %71, ptr addrspace(1) %72
  %73 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 1
  store i64 1, ptr addrspace(1) %73
  %74 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %75 = getelementptr i8, ptr addrspace(1) %74, i64 864691128455135236
  store ptr addrspace(1) %75, ptr %3
  %76 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %76), !dbg !26
  store ptr addrspace(1) null, ptr %4
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %g
  %77 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 5), !dbg !27
  %78 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 3
  %79 = load ptr addrspace(1), ptr addrspace(1) %78, align 8
  %80 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %81 = getelementptr inbounds [0 x i64], ptr addrspace(1) %80, i64 0, i64 0
  store i64 1, ptr addrspace(1) %81
  %82 = getelementptr inbounds [0 x i64], ptr addrspace(1) %80, i64 0, i64 1
  store i64 2, ptr addrspace(1) %82
  %83 = getelementptr inbounds [0 x i64], ptr addrspace(1) %80, i64 0, i64 2
  store i64 3, ptr addrspace(1) %83
  %84 = getelementptr inbounds [0 x i64], ptr addrspace(1) %80, i64 0, i64 3
  store i64 4, ptr addrspace(1) %84
  %85 = getelementptr inbounds [0 x i64], ptr addrspace(1) %80, i64 0, i64 4
  store i64 5, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 1
  store i64 5, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %77 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %5
  %89 = load ptr addrspace(1), ptr %g
  %90 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %89, i64 72057594037927928)
  %91 = addrspacecast ptr addrspace(1) %90 to ptr
  %92 = bitcast ptr %91 to ptr
  %93 = getelementptr inbounds {ptr, ptr}, ptr %92, i32 0, i32 0
  %94 = load ptr, ptr %93
  %95 = getelementptr inbounds {ptr, ptr}, ptr %92, i32 0, i32 1
  %96 = load ptr, ptr %95
  %97 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %94, i32 0, i32 1
  %98 = load ptr addrspace(1), ptr %g
  %99 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %98, i64 4)
  %100 = icmp ne ptr addrspace(1) %99, null
  br i1 %100, label %123, label %127
101:
  %102 = bitcast ptr %38 to ptr
  %103 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %102, i32 0, i32 3
  %104 = load ptr addrspace(1), ptr %1
  %105 = bitcast ptr %42 to ptr
  %106 = call i64 %105(ptr %103, ptr addrspace(1) %104), !dbg !15
  store i64 %106, ptr %2
  br label %110
107:
  %108 = load ptr addrspace(1), ptr %1
  %109 = call i64 %42(ptr addrspace(1) %108), !dbg !16
  store i64 %109, ptr %2
  br label %110
110:
  br label %64
111:
  %112 = bitcast ptr %38 to ptr
  %113 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %112, i32 0, i32 3
  %114 = load ptr, ptr %43
  %115 = call ptr addrspace(1) %114(ptr %42, ptr %60, i64 %59, i1 1, ptr %113), !dbg !20
  %116 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %115), !dbg !21
  store i64 %116, ptr %2
  br label %122
117:
  %118 = addrspacecast ptr addrspace(1) null to ptr
  %119 = load ptr, ptr %43
  %120 = call ptr addrspace(1) %119(ptr %42, ptr %60, i64 %59, i1 0, ptr %118), !dbg !22
  %121 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %120), !dbg !23
  store i64 %121, ptr %2
  br label %122
122:
  br label %64
123:
  %124 = load ptr addrspace(1), ptr %g
  %125 = call i1 @_bal_function_is_closure(ptr addrspace(1) %124), !dbg !28
  %126 = call i1 @llvm.expect.i1(i1 %125, i1 0)
  br i1 %126, label %160, label %166
127:
  %128 = load ptr addrspace(1), ptr %5
  %129 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %128, i64 72057594037927928)
  %130 = bitcast ptr addrspace(1) %129 to ptr addrspace(1)
  %131 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %130, i32 0, i32 1
  %132 = load i64, ptr addrspace(1) %131
  %133 = add i64 0, %132
  %134 = call ptr @_bal_function_alloc_uniform_args(i64 %133), !dbg !31
  call void @_bal_function_add_to_uniform_args(ptr %134, ptr addrspace(1) %130, i64 0), !dbg !32
  %135 = load ptr addrspace(1), ptr %g
  %136 = call i1 @_bal_function_is_closure(ptr addrspace(1) %135), !dbg !33
  %137 = call i1 @llvm.expect.i1(i1 %136, i1 0)
  br i1 %137, label %170, label %176
138:
  %139 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !38
  %140 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %139, i64 0, i32 3
  %141 = load ptr addrspace(1), ptr addrspace(1) %140, align 8
  %142 = bitcast ptr addrspace(1) %141 to ptr addrspace(1)
  %143 = load i64, ptr %6
  %144 = getelementptr inbounds [0 x i64], ptr addrspace(1) %142, i64 0, i64 0
  store i64 %143, ptr addrspace(1) %144
  %145 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %139, i64 0, i32 1
  store i64 1, ptr addrspace(1) %145
  %146 = bitcast ptr addrspace(1) %139 to ptr addrspace(1)
  %147 = getelementptr i8, ptr addrspace(1) %146, i64 864691128455135236
  store ptr addrspace(1) %147, ptr %7
  %148 = load ptr addrspace(1), ptr %f
  %149 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %148, i64 72057594037927928)
  %150 = addrspacecast ptr addrspace(1) %149 to ptr
  %151 = bitcast ptr %150 to ptr
  %152 = getelementptr inbounds {ptr, ptr}, ptr %151, i32 0, i32 0
  %153 = load ptr, ptr %152
  %154 = getelementptr inbounds {ptr, ptr}, ptr %151, i32 0, i32 1
  %155 = load ptr, ptr %154
  %156 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %153, i32 0, i32 1
  %157 = load ptr addrspace(1), ptr %f
  %158 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %157, i64 4)
  %159 = icmp ne ptr addrspace(1) %158, null
  br i1 %159, label %182, label %186
160:
  %161 = bitcast ptr %92 to ptr
  %162 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %161, i32 0, i32 3
  %163 = load ptr addrspace(1), ptr %5
  %164 = bitcast ptr %96 to ptr
  %165 = call i64 %164(ptr %162, ptr addrspace(1) %163), !dbg !29
  store i64 %165, ptr %6
  br label %169
166:
  %167 = load ptr addrspace(1), ptr %5
  %168 = call i64 %96(ptr addrspace(1) %167), !dbg !30
  store i64 %168, ptr %6
  br label %169
169:
  br label %138
170:
  %171 = bitcast ptr %92 to ptr
  %172 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %171, i32 0, i32 3
  %173 = load ptr, ptr %97
  %174 = call ptr addrspace(1) %173(ptr %96, ptr %134, i64 %133, i1 1, ptr %172), !dbg !34
  %175 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %174), !dbg !35
  store i64 %175, ptr %6
  br label %181
176:
  %177 = addrspacecast ptr addrspace(1) null to ptr
  %178 = load ptr, ptr %97
  %179 = call ptr addrspace(1) %178(ptr %96, ptr %134, i64 %133, i1 0, ptr %177), !dbg !36
  %180 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %179), !dbg !37
  store i64 %180, ptr %6
  br label %181
181:
  br label %138
182:
  %183 = load ptr addrspace(1), ptr %f
  %184 = call i1 @_bal_function_is_closure(ptr addrspace(1) %183), !dbg !39
  %185 = call i1 @llvm.expect.i1(i1 %184, i1 0)
  br i1 %185, label %233, label %239
186:
  %187 = load ptr addrspace(1), ptr %7
  %188 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %187, i64 72057594037927928)
  %189 = bitcast ptr addrspace(1) %188 to ptr addrspace(1)
  %190 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %189, i32 0, i32 1
  %191 = load i64, ptr addrspace(1) %190
  %192 = add i64 0, %191
  %193 = call ptr @_bal_function_alloc_uniform_args(i64 %192), !dbg !42
  call void @_bal_function_add_to_uniform_args(ptr %193, ptr addrspace(1) %189, i64 0), !dbg !43
  %194 = load ptr addrspace(1), ptr %f
  %195 = call i1 @_bal_function_is_closure(ptr addrspace(1) %194), !dbg !44
  %196 = call i1 @llvm.expect.i1(i1 %195, i1 0)
  br i1 %196, label %243, label %249
197:
  %198 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !49
  %199 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %198, i64 0, i32 3
  %200 = load ptr addrspace(1), ptr addrspace(1) %199, align 8
  %201 = bitcast ptr addrspace(1) %200 to ptr addrspace(1)
  %202 = load i64, ptr %8
  %203 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %202), !dbg !50
  %204 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %201, i64 0, i64 0
  store ptr addrspace(1) %203, ptr addrspace(1) %204
  %205 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %198, i64 0, i32 1
  store i64 1, ptr addrspace(1) %205
  %206 = bitcast ptr addrspace(1) %198 to ptr addrspace(1)
  %207 = getelementptr i8, ptr addrspace(1) %206, i64 864691128455135236
  store ptr addrspace(1) %207, ptr %9
  %208 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %208), !dbg !51
  store ptr addrspace(1) null, ptr %10
  %209 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 5), !dbg !52
  %210 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 3
  %211 = load ptr addrspace(1), ptr addrspace(1) %210, align 8
  %212 = bitcast ptr addrspace(1) %211 to ptr addrspace(1)
  %213 = getelementptr inbounds [0 x i64], ptr addrspace(1) %212, i64 0, i64 0
  store i64 1, ptr addrspace(1) %213
  %214 = getelementptr inbounds [0 x i64], ptr addrspace(1) %212, i64 0, i64 1
  store i64 2, ptr addrspace(1) %214
  %215 = getelementptr inbounds [0 x i64], ptr addrspace(1) %212, i64 0, i64 2
  store i64 3, ptr addrspace(1) %215
  %216 = getelementptr inbounds [0 x i64], ptr addrspace(1) %212, i64 0, i64 3
  store i64 4, ptr addrspace(1) %216
  %217 = getelementptr inbounds [0 x i64], ptr addrspace(1) %212, i64 0, i64 4
  store i64 5, ptr addrspace(1) %217
  %218 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 1
  store i64 5, ptr addrspace(1) %218
  %219 = bitcast ptr addrspace(1) %209 to ptr addrspace(1)
  %220 = getelementptr i8, ptr addrspace(1) %219, i64 864691128455135236
  store ptr addrspace(1) %220, ptr %11
  %221 = load ptr addrspace(1), ptr %g
  %222 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %221, i64 72057594037927928)
  %223 = addrspacecast ptr addrspace(1) %222 to ptr
  %224 = bitcast ptr %223 to ptr
  %225 = getelementptr inbounds {ptr, ptr}, ptr %224, i32 0, i32 0
  %226 = load ptr, ptr %225
  %227 = getelementptr inbounds {ptr, ptr}, ptr %224, i32 0, i32 1
  %228 = load ptr, ptr %227
  %229 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %226, i32 0, i32 1
  %230 = load ptr addrspace(1), ptr %g
  %231 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %230, i64 4)
  %232 = icmp ne ptr addrspace(1) %231, null
  br i1 %232, label %255, label %259
233:
  %234 = bitcast ptr %151 to ptr
  %235 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %234, i32 0, i32 3
  %236 = load ptr addrspace(1), ptr %7
  %237 = bitcast ptr %155 to ptr
  %238 = call i64 %237(ptr %235, ptr addrspace(1) %236), !dbg !40
  store i64 %238, ptr %8
  br label %242
239:
  %240 = load ptr addrspace(1), ptr %7
  %241 = call i64 %155(ptr addrspace(1) %240), !dbg !41
  store i64 %241, ptr %8
  br label %242
242:
  br label %197
243:
  %244 = bitcast ptr %151 to ptr
  %245 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %244, i32 0, i32 3
  %246 = load ptr, ptr %156
  %247 = call ptr addrspace(1) %246(ptr %155, ptr %193, i64 %192, i1 1, ptr %245), !dbg !45
  %248 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %247), !dbg !46
  store i64 %248, ptr %8
  br label %254
249:
  %250 = addrspacecast ptr addrspace(1) null to ptr
  %251 = load ptr, ptr %156
  %252 = call ptr addrspace(1) %251(ptr %155, ptr %193, i64 %192, i1 0, ptr %250), !dbg !47
  %253 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %252), !dbg !48
  store i64 %253, ptr %8
  br label %254
254:
  br label %197
255:
  %256 = load ptr addrspace(1), ptr %g
  %257 = call i1 @_bal_function_is_closure(ptr addrspace(1) %256), !dbg !53
  %258 = call i1 @llvm.expect.i1(i1 %257, i1 0)
  br i1 %258, label %293, label %299
259:
  %260 = load ptr addrspace(1), ptr %11
  %261 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %260, i64 72057594037927928)
  %262 = bitcast ptr addrspace(1) %261 to ptr addrspace(1)
  %263 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %262, i32 0, i32 1
  %264 = load i64, ptr addrspace(1) %263
  %265 = add i64 0, %264
  %266 = call ptr @_bal_function_alloc_uniform_args(i64 %265), !dbg !56
  call void @_bal_function_add_to_uniform_args(ptr %266, ptr addrspace(1) %262, i64 0), !dbg !57
  %267 = load ptr addrspace(1), ptr %g
  %268 = call i1 @_bal_function_is_closure(ptr addrspace(1) %267), !dbg !58
  %269 = call i1 @llvm.expect.i1(i1 %268, i1 0)
  br i1 %269, label %303, label %309
270:
  %271 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 3), !dbg !63
  %272 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %271, i64 0, i32 3
  %273 = load ptr addrspace(1), ptr addrspace(1) %272, align 8
  %274 = bitcast ptr addrspace(1) %273 to ptr addrspace(1)
  %275 = getelementptr inbounds [0 x i64], ptr addrspace(1) %274, i64 0, i64 0
  store i64 1, ptr addrspace(1) %275
  %276 = getelementptr inbounds [0 x i64], ptr addrspace(1) %274, i64 0, i64 1
  store i64 2, ptr addrspace(1) %276
  %277 = getelementptr inbounds [0 x i64], ptr addrspace(1) %274, i64 0, i64 2
  store i64 3, ptr addrspace(1) %277
  %278 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %271, i64 0, i32 1
  store i64 3, ptr addrspace(1) %278
  %279 = bitcast ptr addrspace(1) %271 to ptr addrspace(1)
  %280 = getelementptr i8, ptr addrspace(1) %279, i64 864691128455135236
  store ptr addrspace(1) %280, ptr %13
  %281 = load ptr addrspace(1), ptr %g
  %282 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %281, i64 72057594037927928)
  %283 = addrspacecast ptr addrspace(1) %282 to ptr
  %284 = bitcast ptr %283 to ptr
  %285 = getelementptr inbounds {ptr, ptr}, ptr %284, i32 0, i32 0
  %286 = load ptr, ptr %285
  %287 = getelementptr inbounds {ptr, ptr}, ptr %284, i32 0, i32 1
  %288 = load ptr, ptr %287
  %289 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %286, i32 0, i32 1
  %290 = load ptr addrspace(1), ptr %g
  %291 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %290, i64 4)
  %292 = icmp ne ptr addrspace(1) %291, null
  br i1 %292, label %315, label %319
293:
  %294 = bitcast ptr %224 to ptr
  %295 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %294, i32 0, i32 3
  %296 = load ptr addrspace(1), ptr %11
  %297 = bitcast ptr %228 to ptr
  %298 = call i64 %297(ptr %295, ptr addrspace(1) %296), !dbg !54
  store i64 %298, ptr %12
  br label %302
299:
  %300 = load ptr addrspace(1), ptr %11
  %301 = call i64 %228(ptr addrspace(1) %300), !dbg !55
  store i64 %301, ptr %12
  br label %302
302:
  br label %270
303:
  %304 = bitcast ptr %224 to ptr
  %305 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %304, i32 0, i32 3
  %306 = load ptr, ptr %229
  %307 = call ptr addrspace(1) %306(ptr %228, ptr %266, i64 %265, i1 1, ptr %305), !dbg !59
  %308 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %307), !dbg !60
  store i64 %308, ptr %12
  br label %314
309:
  %310 = addrspacecast ptr addrspace(1) null to ptr
  %311 = load ptr, ptr %229
  %312 = call ptr addrspace(1) %311(ptr %228, ptr %266, i64 %265, i1 0, ptr %310), !dbg !61
  %313 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %312), !dbg !62
  store i64 %313, ptr %12
  br label %314
314:
  br label %270
315:
  %316 = load ptr addrspace(1), ptr %g
  %317 = call i1 @_bal_function_is_closure(ptr addrspace(1) %316), !dbg !64
  %318 = call i1 @llvm.expect.i1(i1 %317, i1 0)
  br i1 %318, label %354, label %360
319:
  %320 = load ptr addrspace(1), ptr %13
  %321 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %320, i64 72057594037927928)
  %322 = bitcast ptr addrspace(1) %321 to ptr addrspace(1)
  %323 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %322, i32 0, i32 1
  %324 = load i64, ptr addrspace(1) %323
  %325 = add i64 0, %324
  %326 = call ptr @_bal_function_alloc_uniform_args(i64 %325), !dbg !67
  call void @_bal_function_add_to_uniform_args(ptr %326, ptr addrspace(1) %322, i64 0), !dbg !68
  %327 = load ptr addrspace(1), ptr %g
  %328 = call i1 @_bal_function_is_closure(ptr addrspace(1) %327), !dbg !69
  %329 = call i1 @llvm.expect.i1(i1 %328, i1 0)
  br i1 %329, label %364, label %370
330:
  %331 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 2), !dbg !74
  %332 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %331, i64 0, i32 3
  %333 = load ptr addrspace(1), ptr addrspace(1) %332, align 8
  %334 = bitcast ptr addrspace(1) %333 to ptr addrspace(1)
  %335 = load i64, ptr %12
  %336 = getelementptr inbounds [0 x i64], ptr addrspace(1) %334, i64 0, i64 0
  store i64 %335, ptr addrspace(1) %336
  %337 = load i64, ptr %14
  %338 = getelementptr inbounds [0 x i64], ptr addrspace(1) %334, i64 0, i64 1
  store i64 %337, ptr addrspace(1) %338
  %339 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %331, i64 0, i32 1
  store i64 2, ptr addrspace(1) %339
  %340 = bitcast ptr addrspace(1) %331 to ptr addrspace(1)
  %341 = getelementptr i8, ptr addrspace(1) %340, i64 864691128455135236
  store ptr addrspace(1) %341, ptr %15
  %342 = load ptr addrspace(1), ptr %f
  %343 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %342, i64 72057594037927928)
  %344 = addrspacecast ptr addrspace(1) %343 to ptr
  %345 = bitcast ptr %344 to ptr
  %346 = getelementptr inbounds {ptr, ptr}, ptr %345, i32 0, i32 0
  %347 = load ptr, ptr %346
  %348 = getelementptr inbounds {ptr, ptr}, ptr %345, i32 0, i32 1
  %349 = load ptr, ptr %348
  %350 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %347, i32 0, i32 1
  %351 = load ptr addrspace(1), ptr %f
  %352 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %351, i64 4)
  %353 = icmp ne ptr addrspace(1) %352, null
  br i1 %353, label %376, label %380
354:
  %355 = bitcast ptr %284 to ptr
  %356 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %355, i32 0, i32 3
  %357 = load ptr addrspace(1), ptr %13
  %358 = bitcast ptr %288 to ptr
  %359 = call i64 %358(ptr %356, ptr addrspace(1) %357), !dbg !65
  store i64 %359, ptr %14
  br label %363
360:
  %361 = load ptr addrspace(1), ptr %13
  %362 = call i64 %288(ptr addrspace(1) %361), !dbg !66
  store i64 %362, ptr %14
  br label %363
363:
  br label %330
364:
  %365 = bitcast ptr %284 to ptr
  %366 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %365, i32 0, i32 3
  %367 = load ptr, ptr %289
  %368 = call ptr addrspace(1) %367(ptr %288, ptr %326, i64 %325, i1 1, ptr %366), !dbg !70
  %369 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %368), !dbg !71
  store i64 %369, ptr %14
  br label %375
370:
  %371 = addrspacecast ptr addrspace(1) null to ptr
  %372 = load ptr, ptr %289
  %373 = call ptr addrspace(1) %372(ptr %288, ptr %326, i64 %325, i1 0, ptr %371), !dbg !72
  %374 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %373), !dbg !73
  store i64 %374, ptr %14
  br label %375
375:
  br label %330
376:
  %377 = load ptr addrspace(1), ptr %f
  %378 = call i1 @_bal_function_is_closure(ptr addrspace(1) %377), !dbg !75
  %379 = call i1 @llvm.expect.i1(i1 %378, i1 0)
  br i1 %379, label %403, label %409
380:
  %381 = load ptr addrspace(1), ptr %15
  %382 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %381, i64 72057594037927928)
  %383 = bitcast ptr addrspace(1) %382 to ptr addrspace(1)
  %384 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %383, i32 0, i32 1
  %385 = load i64, ptr addrspace(1) %384
  %386 = add i64 0, %385
  %387 = call ptr @_bal_function_alloc_uniform_args(i64 %386), !dbg !78
  call void @_bal_function_add_to_uniform_args(ptr %387, ptr addrspace(1) %383, i64 0), !dbg !79
  %388 = load ptr addrspace(1), ptr %f
  %389 = call i1 @_bal_function_is_closure(ptr addrspace(1) %388), !dbg !80
  %390 = call i1 @llvm.expect.i1(i1 %389, i1 0)
  br i1 %390, label %413, label %419
391:
  %392 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !85
  %393 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %392, i64 0, i32 3
  %394 = load ptr addrspace(1), ptr addrspace(1) %393, align 8
  %395 = bitcast ptr addrspace(1) %394 to ptr addrspace(1)
  %396 = load i64, ptr %16
  %397 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %396), !dbg !86
  %398 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %395, i64 0, i64 0
  store ptr addrspace(1) %397, ptr addrspace(1) %398
  %399 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %392, i64 0, i32 1
  store i64 1, ptr addrspace(1) %399
  %400 = bitcast ptr addrspace(1) %392 to ptr addrspace(1)
  %401 = getelementptr i8, ptr addrspace(1) %400, i64 864691128455135236
  store ptr addrspace(1) %401, ptr %17
  %402 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %402), !dbg !87
  store ptr addrspace(1) null, ptr %18
  ret void
403:
  %404 = bitcast ptr %345 to ptr
  %405 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %404, i32 0, i32 3
  %406 = load ptr addrspace(1), ptr %15
  %407 = bitcast ptr %349 to ptr
  %408 = call i64 %407(ptr %405, ptr addrspace(1) %406), !dbg !76
  store i64 %408, ptr %16
  br label %412
409:
  %410 = load ptr addrspace(1), ptr %15
  %411 = call i64 %349(ptr addrspace(1) %410), !dbg !77
  store i64 %411, ptr %16
  br label %412
412:
  br label %391
413:
  %414 = bitcast ptr %345 to ptr
  %415 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %414, i32 0, i32 3
  %416 = load ptr, ptr %350
  %417 = call ptr addrspace(1) %416(ptr %349, ptr %387, i64 %386, i1 1, ptr %415), !dbg !81
  %418 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %417), !dbg !82
  store i64 %418, ptr %16
  br label %424
419:
  %420 = addrspacecast ptr addrspace(1) null to ptr
  %421 = load ptr, ptr %350
  %422 = call ptr addrspace(1) %421(ptr %349, ptr %387, i64 %386, i1 0, ptr %420), !dbg !83
  %423 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %422), !dbg !84
  store i64 %423, ptr %16
  br label %424
424:
  br label %391
}
define internal i64 @_B_sum(ptr addrspace(1) %0) !dbg !7 {
  %values = alloca ptr addrspace(1)
  %sum = alloca i64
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
  store ptr addrspace(1) %0, ptr %values
  store i64 0, ptr %sum
  %12 = load ptr addrspace(1), ptr %values
  %13 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %12), !dbg !90
  %14 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %13), !dbg !91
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
  %21 = load i64, ptr %sum
  ret i64 %21
22:
  %23 = load ptr addrspace(1), ptr %values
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
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !92
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !88
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !89
  unreachable
38:
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %23, i64 4)
  %40 = icmp ne ptr addrspace(1) %39, null
  br i1 %40, label %43, label %49
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 4357), !dbg !88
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
  %56 = load i64, ptr %sum
  %57 = load i64, ptr %4
  %58 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %56, i64 %57)
  %59 = extractvalue {i64, i1} %58, 1
  br i1 %59, label %63, label %60
60:
  %61 = extractvalue {i64, i1} %58, 0
  store i64 %61, ptr %5
  %62 = load i64, ptr %5
  store i64 %62, ptr %sum
  br label %30
63:
  %64 = call ptr addrspace(1) @_bal_panic_construct(i64 4353), !dbg !88
  store ptr addrspace(1) %64, ptr %7
  br label %34
}
define internal i64 @_B_max(ptr addrspace(1) %0) !dbg !9 {
  %values = alloca ptr addrspace(1)
  %max = alloca i64
  %2 = alloca i64
  %3 = alloca i64
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %6 = alloca i1
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca i8
  %11 = load ptr, ptr @_bal_stack_guard
  %12 = icmp ult ptr %10, %11
  br i1 %12, label %50, label %13
13:
  store ptr addrspace(1) %0, ptr %values
  %14 = load ptr addrspace(1), ptr %values
  %15 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %14, i64 72057594037927928)
  %16 = bitcast ptr addrspace(1) %15 to ptr addrspace(1)
  %17 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 1
  %18 = load i64, ptr addrspace(1) %17, align 8
  %19 = icmp ult i64 0, %18
  br i1 %19, label %52, label %55
20:
  %21 = load i64, ptr %i
  %22 = load i64, ptr %3
  %23 = icmp slt i64 %21, %22
  store i1 %23, ptr %4
  %24 = load i1, ptr %4
  br i1 %24, label %27, label %25
25:
  %26 = load i64, ptr %max
  ret i64 %26
27:
  %28 = load ptr addrspace(1), ptr %values
  %29 = load i64, ptr %i
  %30 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 72057594037927928)
  %31 = bitcast ptr addrspace(1) %30 to ptr addrspace(1)
  %32 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 1
  %33 = load i64, ptr addrspace(1) %32, align 8
  %34 = icmp ult i64 %29, %33
  br i1 %34, label %74, label %77
35:
  %36 = load ptr addrspace(1), ptr %values
  %37 = load i64, ptr %i
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 72057594037927928)
  %39 = bitcast ptr addrspace(1) %38 to ptr addrspace(1)
  %40 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 1
  %41 = load i64, ptr addrspace(1) %40, align 8
  %42 = icmp ult i64 %37, %41
  br i1 %42, label %96, label %99
43:
  br label %44
44:
  %45 = load i64, ptr %i
  %46 = add nsw i64 %45, 1
  store i64 %46, ptr %8
  %47 = load i64, ptr %8
  store i64 %47, ptr %i
  br label %20
48:
  %49 = load ptr addrspace(1), ptr %9
  call void @_bal_panic(ptr addrspace(1) %49), !dbg !97
  unreachable
50:
  %51 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !93
  call void @_bal_panic(ptr addrspace(1) %51), !dbg !94
  unreachable
52:
  %53 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %14, i64 4)
  %54 = icmp ne ptr addrspace(1) %53, null
  br i1 %54, label %57, label %63
55:
  %56 = call ptr addrspace(1) @_bal_panic_construct(i64 5893), !dbg !93
  store ptr addrspace(1) %56, ptr %9
  br label %48
57:
  %58 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 3
  %59 = load ptr addrspace(1), ptr addrspace(1) %58, align 8
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = getelementptr inbounds [0 x i64], ptr addrspace(1) %60, i64 0, i64 0
  %62 = load i64, ptr addrspace(1) %61, align 8
  store i64 %62, ptr %2
  br label %69
63:
  %64 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %16, i64 0, i32 0
  %65 = load ptr, ptr addrspace(1) %64, align 8
  %66 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %65, i64 0, i32 6
  %67 = load ptr, ptr %66, align 8
  %68 = call i64 %67(ptr addrspace(1) %14, i64 0)
  store i64 %68, ptr %2
  br label %69
69:
  %70 = load i64, ptr %2
  store i64 %70, ptr %max
  %71 = load ptr addrspace(1), ptr %values
  %72 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %71), !dbg !95
  %73 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %72), !dbg !96
  store i64 %73, ptr %3
  store i64 0, ptr %i
  br label %20
74:
  %75 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 4)
  %76 = icmp ne ptr addrspace(1) %75, null
  br i1 %76, label %79, label %85
77:
  %78 = call ptr addrspace(1) @_bal_panic_construct(i64 6405), !dbg !93
  store ptr addrspace(1) %78, ptr %9
  br label %48
79:
  %80 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = getelementptr inbounds [0 x i64], ptr addrspace(1) %82, i64 0, i64 %29
  %84 = load i64, ptr addrspace(1) %83, align 8
  store i64 %84, ptr %5
  br label %91
85:
  %86 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 0
  %87 = load ptr, ptr addrspace(1) %86, align 8
  %88 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %87, i64 0, i32 6
  %89 = load ptr, ptr %88, align 8
  %90 = call i64 %89(ptr addrspace(1) %28, i64 %29)
  store i64 %90, ptr %5
  br label %91
91:
  %92 = load i64, ptr %5
  %93 = load i64, ptr %max
  %94 = icmp sgt i64 %92, %93
  store i1 %94, ptr %6
  %95 = load i1, ptr %6
  br i1 %95, label %35, label %43
96:
  %97 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 4)
  %98 = icmp ne ptr addrspace(1) %97, null
  br i1 %98, label %101, label %107
99:
  %100 = call ptr addrspace(1) @_bal_panic_construct(i64 6661), !dbg !93
  store ptr addrspace(1) %100, ptr %9
  br label %48
101:
  %102 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 3
  %103 = load ptr addrspace(1), ptr addrspace(1) %102, align 8
  %104 = bitcast ptr addrspace(1) %103 to ptr addrspace(1)
  %105 = getelementptr inbounds [0 x i64], ptr addrspace(1) %104, i64 0, i64 %37
  %106 = load i64, ptr addrspace(1) %105, align 8
  store i64 %106, ptr %7
  br label %113
107:
  %108 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %39, i64 0, i32 0
  %109 = load ptr, ptr addrspace(1) %108, align 8
  %110 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %109, i64 0, i32 6
  %111 = load ptr, ptr %110, align 8
  %112 = call i64 %111(ptr addrspace(1) %36, i64 %37)
  store i64 %112, ptr %7
  br label %113
113:
  %114 = load i64, ptr %7
  store i64 %114, ptr %max
  br label %43
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"sum", linkageName:"_B_sum", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"max", linkageName:"_B_max", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 5, column: 16, scope: !5)
!13 = !DILocation(line: 7, column: 14, scope: !5)
!14 = !DILocation(line: 7, column: 12, scope: !5)
!15 = !DILocation(line: 7, column: 12, scope: !5)
!16 = !DILocation(line: 7, column: 12, scope: !5)
!17 = !DILocation(line: 7, column: 12, scope: !5)
!18 = !DILocation(line: 7, column: 12, scope: !5)
!19 = !DILocation(line: 7, column: 12, scope: !5)
!20 = !DILocation(line: 7, column: 12, scope: !5)
!21 = !DILocation(line: 7, column: 12, scope: !5)
!22 = !DILocation(line: 7, column: 12, scope: !5)
!23 = !DILocation(line: 7, column: 12, scope: !5)
!24 = !DILocation(line: 8, column: 15, scope: !5)
!25 = !DILocation(line: 8, column: 15, scope: !5)
!26 = !DILocation(line: 8, column: 4, scope: !5)
!27 = !DILocation(line: 10, column: 19, scope: !5)
!28 = !DILocation(line: 10, column: 17, scope: !5)
!29 = !DILocation(line: 10, column: 17, scope: !5)
!30 = !DILocation(line: 10, column: 17, scope: !5)
!31 = !DILocation(line: 10, column: 17, scope: !5)
!32 = !DILocation(line: 10, column: 17, scope: !5)
!33 = !DILocation(line: 10, column: 17, scope: !5)
!34 = !DILocation(line: 10, column: 17, scope: !5)
!35 = !DILocation(line: 10, column: 17, scope: !5)
!36 = !DILocation(line: 10, column: 17, scope: !5)
!37 = !DILocation(line: 10, column: 17, scope: !5)
!38 = !DILocation(line: 10, column: 17, scope: !5)
!39 = !DILocation(line: 10, column: 15, scope: !5)
!40 = !DILocation(line: 10, column: 15, scope: !5)
!41 = !DILocation(line: 10, column: 15, scope: !5)
!42 = !DILocation(line: 10, column: 15, scope: !5)
!43 = !DILocation(line: 10, column: 15, scope: !5)
!44 = !DILocation(line: 10, column: 15, scope: !5)
!45 = !DILocation(line: 10, column: 15, scope: !5)
!46 = !DILocation(line: 10, column: 15, scope: !5)
!47 = !DILocation(line: 10, column: 15, scope: !5)
!48 = !DILocation(line: 10, column: 15, scope: !5)
!49 = !DILocation(line: 10, column: 15, scope: !5)
!50 = !DILocation(line: 10, column: 15, scope: !5)
!51 = !DILocation(line: 10, column: 4, scope: !5)
!52 = !DILocation(line: 11, column: 19, scope: !5)
!53 = !DILocation(line: 11, column: 17, scope: !5)
!54 = !DILocation(line: 11, column: 17, scope: !5)
!55 = !DILocation(line: 11, column: 17, scope: !5)
!56 = !DILocation(line: 11, column: 17, scope: !5)
!57 = !DILocation(line: 11, column: 17, scope: !5)
!58 = !DILocation(line: 11, column: 17, scope: !5)
!59 = !DILocation(line: 11, column: 17, scope: !5)
!60 = !DILocation(line: 11, column: 17, scope: !5)
!61 = !DILocation(line: 11, column: 17, scope: !5)
!62 = !DILocation(line: 11, column: 17, scope: !5)
!63 = !DILocation(line: 11, column: 37, scope: !5)
!64 = !DILocation(line: 11, column: 35, scope: !5)
!65 = !DILocation(line: 11, column: 35, scope: !5)
!66 = !DILocation(line: 11, column: 35, scope: !5)
!67 = !DILocation(line: 11, column: 35, scope: !5)
!68 = !DILocation(line: 11, column: 35, scope: !5)
!69 = !DILocation(line: 11, column: 35, scope: !5)
!70 = !DILocation(line: 11, column: 35, scope: !5)
!71 = !DILocation(line: 11, column: 35, scope: !5)
!72 = !DILocation(line: 11, column: 35, scope: !5)
!73 = !DILocation(line: 11, column: 35, scope: !5)
!74 = !DILocation(line: 11, column: 17, scope: !5)
!75 = !DILocation(line: 11, column: 15, scope: !5)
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
!87 = !DILocation(line: 11, column: 4, scope: !5)
!88 = !DILocation(line: 0, column: 0, scope: !7)
!89 = !DILocation(line: 14, column: 9, scope: !7)
!90 = !DILocation(line: 16, column: 34, scope: !7)
!91 = !DILocation(line: 16, column: 34, scope: !7)
!92 = !DILocation(line: 20, column: 0, scope: !7)
!93 = !DILocation(line: 0, column: 0, scope: !9)
!94 = !DILocation(line: 22, column: 9, scope: !9)
!95 = !DILocation(line: 24, column: 34, scope: !9)
!96 = !DILocation(line: 24, column: 34, scope: !9)
!97 = !DILocation(line: 30, column: 0, scope: !9)
