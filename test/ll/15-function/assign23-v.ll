@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
@_Bi04root3 = external constant {i32}
@_Bt04root4 = external constant {i32, i32, [0 x ptr]}
@_Bt04root5 = external constant {i32, i32, [0 x ptr]}
@.str2 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 10, i16 10, [12 x i8] c"unexpected\00\00"}, align 8
@_Bi04root6 = external constant {i32}
@_Bt04root7 = external constant {i32, i32, [0 x ptr]}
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
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
declare void @_Bb0m4lang5arraypush(ptr addrspace(1), ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %1 = alloca i1
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i1
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %g = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %g1 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca i8
  %24 = load ptr, ptr @_bal_stack_guard
  %25 = icmp ult ptr %23, %24
  br i1 %25, label %40, label %26
26:
  %27 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !13
  store ptr addrspace(1) %27, ptr %f
  %28 = load ptr addrspace(1), ptr %f
  %29 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %28, i64 72057594037927928)
  %30 = addrspacecast ptr addrspace(1) %29 to ptr
  %31 = bitcast ptr %30 to ptr
  %32 = getelementptr inbounds {ptr, ptr}, ptr %31, i32 0, i32 0
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {ptr, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr, ptr %34
  %36 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %33, i32 0, i32 1
  %37 = load ptr addrspace(1), ptr %f
  %38 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %37, i64 4)
  %39 = icmp ne ptr addrspace(1) %38, null
  br i1 %39, label %42, label %46
40:
  %41 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !12
  unreachable
42:
  %43 = load ptr addrspace(1), ptr %f
  %44 = call i1 @_bal_function_is_closure(ptr addrspace(1) %43), !dbg !14
  %45 = call i1 @llvm.expect.i1(i1 %44, i1 0)
  br i1 %45, label %79, label %84
46:
  %47 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !17
  %48 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !18
  %49 = getelementptr inbounds ptr addrspace(1), ptr %48, i64 0
  store ptr addrspace(1) %47, ptr %49
  %50 = load ptr addrspace(1), ptr %f
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !19
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %87, label %95
53:
  %54 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 3
  %56 = load ptr addrspace(1), ptr addrspace(1) %55, align 8
  %57 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %58 = load i1, ptr %1
  %59 = zext i1 %58 to i64
  %60 = or i64 %59, 72057594037927936
  %61 = getelementptr i8, ptr addrspace(1) null, i64 %60
  %62 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %57, i64 0, i64 0
  store ptr addrspace(1) %61, ptr addrspace(1) %62
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 1
  store i64 1, ptr addrspace(1) %63
  %64 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 864691128455135236
  store ptr addrspace(1) %65, ptr %2
  %66 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %66), !dbg !23
  store ptr addrspace(1) null, ptr %3
  %67 = load ptr addrspace(1), ptr %f
  %68 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %67, i64 72057594037927928)
  %69 = addrspacecast ptr addrspace(1) %68 to ptr
  %70 = bitcast ptr %69 to ptr
  %71 = getelementptr inbounds {ptr, ptr}, ptr %70, i32 0, i32 0
  %72 = load ptr, ptr %71
  %73 = getelementptr inbounds {ptr, ptr}, ptr %70, i32 0, i32 1
  %74 = load ptr, ptr %73
  %75 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %72, i32 0, i32 1
  %76 = load ptr addrspace(1), ptr %f
  %77 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %76, i64 4)
  %78 = icmp ne ptr addrspace(1) %77, null
  br i1 %78, label %103, label %107
79:
  %80 = bitcast ptr %31 to ptr
  %81 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %80, i32 0, i32 3
  %82 = bitcast ptr %35 to ptr
  %83 = call i1 %82(ptr %81, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !15
  store i1 %83, ptr %1
  br label %86
84:
  %85 = call i1 %35(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !16
  store i1 %85, ptr %1
  br label %86
86:
  br label %53
87:
  %88 = bitcast ptr %31 to ptr
  %89 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %88, i32 0, i32 3
  %90 = load ptr, ptr %36
  %91 = call ptr addrspace(1) %90(ptr %35, ptr %48, i64 1, i1 1, ptr %89), !dbg !20
  %92 = addrspacecast ptr addrspace(1) %91 to ptr
  %93 = ptrtoint ptr %92 to i64
  %94 = trunc i64 %93 to i1
  store i1 %94, ptr %1
  br label %102
95:
  %96 = addrspacecast ptr addrspace(1) null to ptr
  %97 = load ptr, ptr %36
  %98 = call ptr addrspace(1) %97(ptr %35, ptr %48, i64 1, i1 0, ptr %96), !dbg !21
  %99 = addrspacecast ptr addrspace(1) %98 to ptr
  %100 = ptrtoint ptr %99 to i64
  %101 = trunc i64 %100 to i1
  store i1 %101, ptr %1
  br label %102
102:
  br label %53
103:
  %104 = load ptr addrspace(1), ptr %f
  %105 = call i1 @_bal_function_is_closure(ptr addrspace(1) %104), !dbg !24
  %106 = call i1 @llvm.expect.i1(i1 %105, i1 0)
  br i1 %106, label %150, label %155
107:
  %108 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !27
  %109 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !28
  %110 = getelementptr inbounds ptr addrspace(1), ptr %109, i64 0
  store ptr addrspace(1) %108, ptr %110
  %111 = load ptr addrspace(1), ptr %f
  %112 = call i1 @_bal_function_is_closure(ptr addrspace(1) %111), !dbg !29
  %113 = call i1 @llvm.expect.i1(i1 %112, i1 0)
  br i1 %113, label %158, label %166
114:
  %115 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %116 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %115, i64 0, i32 3
  %117 = load ptr addrspace(1), ptr addrspace(1) %116, align 8
  %118 = bitcast ptr addrspace(1) %117 to ptr addrspace(1)
  %119 = load i1, ptr %4
  %120 = zext i1 %119 to i64
  %121 = or i64 %120, 72057594037927936
  %122 = getelementptr i8, ptr addrspace(1) null, i64 %121
  %123 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %118, i64 0, i64 0
  store ptr addrspace(1) %122, ptr addrspace(1) %123
  %124 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %115, i64 0, i32 1
  store i64 1, ptr addrspace(1) %124
  %125 = bitcast ptr addrspace(1) %115 to ptr addrspace(1)
  %126 = getelementptr i8, ptr addrspace(1) %125, i64 864691128455135236
  store ptr addrspace(1) %126, ptr %5
  %127 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %127), !dbg !33
  store ptr addrspace(1) null, ptr %6
  %128 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !34
  store ptr addrspace(1) %128, ptr %g
  %129 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 2), !dbg !35
  %130 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %129, i64 0, i32 3
  %131 = load ptr addrspace(1), ptr addrspace(1) %130, align 8
  %132 = bitcast ptr addrspace(1) %131 to ptr addrspace(1)
  %133 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %132, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %133
  %134 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %132, i64 0, i64 1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %134
  %135 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %129, i64 0, i32 1
  store i64 2, ptr addrspace(1) %135
  %136 = bitcast ptr addrspace(1) %129 to ptr addrspace(1)
  %137 = getelementptr i8, ptr addrspace(1) %136, i64 864691128455135236
  store ptr addrspace(1) %137, ptr %7
  %138 = load ptr addrspace(1), ptr %g
  %139 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %138, i64 72057594037927928)
  %140 = addrspacecast ptr addrspace(1) %139 to ptr
  %141 = bitcast ptr %140 to ptr
  %142 = getelementptr inbounds {ptr, ptr}, ptr %141, i32 0, i32 0
  %143 = load ptr, ptr %142
  %144 = getelementptr inbounds {ptr, ptr}, ptr %141, i32 0, i32 1
  %145 = load ptr, ptr %144
  %146 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %143, i32 0, i32 1
  %147 = load ptr addrspace(1), ptr %g
  %148 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %147, i64 4)
  %149 = icmp ne ptr addrspace(1) %148, null
  br i1 %149, label %174, label %178
150:
  %151 = bitcast ptr %70 to ptr
  %152 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %151, i32 0, i32 3
  %153 = bitcast ptr %74 to ptr
  %154 = call i1 %153(ptr %152, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !25
  store i1 %154, ptr %4
  br label %157
155:
  %156 = call i1 %74(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !26
  store i1 %156, ptr %4
  br label %157
157:
  br label %114
158:
  %159 = bitcast ptr %70 to ptr
  %160 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %159, i32 0, i32 3
  %161 = load ptr, ptr %75
  %162 = call ptr addrspace(1) %161(ptr %74, ptr %109, i64 1, i1 1, ptr %160), !dbg !30
  %163 = addrspacecast ptr addrspace(1) %162 to ptr
  %164 = ptrtoint ptr %163 to i64
  %165 = trunc i64 %164 to i1
  store i1 %165, ptr %4
  br label %173
166:
  %167 = addrspacecast ptr addrspace(1) null to ptr
  %168 = load ptr, ptr %75
  %169 = call ptr addrspace(1) %168(ptr %74, ptr %109, i64 1, i1 0, ptr %167), !dbg !31
  %170 = addrspacecast ptr addrspace(1) %169 to ptr
  %171 = ptrtoint ptr %170 to i64
  %172 = trunc i64 %171 to i1
  store i1 %172, ptr %4
  br label %173
173:
  br label %114
174:
  %175 = load ptr addrspace(1), ptr %g
  %176 = call i1 @_bal_function_is_closure(ptr addrspace(1) %175), !dbg !36
  %177 = call i1 @llvm.expect.i1(i1 %176, i1 0)
  br i1 %177, label %225, label %232
178:
  %179 = load ptr addrspace(1), ptr %f
  %180 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %179), !dbg !39
  %181 = load ptr addrspace(1), ptr %7
  %182 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %181, i64 72057594037927928)
  %183 = bitcast ptr addrspace(1) %182 to ptr addrspace(1)
  %184 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i32 0, i32 1
  %185 = load i64, ptr addrspace(1) %184
  %186 = add i64 1, %185
  %187 = call ptr @_bal_function_alloc_uniform_args(i64 %186), !dbg !40
  %188 = getelementptr inbounds ptr addrspace(1), ptr %187, i64 0
  store ptr addrspace(1) %180, ptr %188
  call void @_bal_function_add_to_uniform_args(ptr %187, ptr addrspace(1) %183, i64 1), !dbg !41
  %189 = load ptr addrspace(1), ptr %g
  %190 = call i1 @_bal_function_is_closure(ptr addrspace(1) %189), !dbg !42
  %191 = call i1 @llvm.expect.i1(i1 %190, i1 0)
  br i1 %191, label %237, label %242
192:
  %193 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !45
  %194 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %193, i64 0, i32 3
  %195 = load ptr addrspace(1), ptr addrspace(1) %194, align 8
  %196 = bitcast ptr addrspace(1) %195 to ptr addrspace(1)
  %197 = load ptr addrspace(1), ptr %8
  %198 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %197), !dbg !46
  %199 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %196, i64 0, i64 0
  store ptr addrspace(1) %198, ptr addrspace(1) %199
  %200 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %193, i64 0, i32 1
  store i64 1, ptr addrspace(1) %200
  %201 = bitcast ptr addrspace(1) %193 to ptr addrspace(1)
  %202 = getelementptr i8, ptr addrspace(1) %201, i64 864691128455135236
  store ptr addrspace(1) %202, ptr %9
  %203 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %203), !dbg !47
  store ptr addrspace(1) null, ptr %10
  %204 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !48
  store ptr addrspace(1) %204, ptr %g1
  %205 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !49
  %206 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %205, i64 0, i32 3
  %207 = load ptr addrspace(1), ptr addrspace(1) %206, align 8
  %208 = bitcast ptr addrspace(1) %207 to ptr addrspace(1)
  %209 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %208, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %209
  %210 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %205, i64 0, i32 1
  store i64 1, ptr addrspace(1) %210
  %211 = bitcast ptr addrspace(1) %205 to ptr addrspace(1)
  %212 = getelementptr i8, ptr addrspace(1) %211, i64 864691128455135236
  store ptr addrspace(1) %212, ptr %11
  %213 = load ptr addrspace(1), ptr %g1
  %214 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %213, i64 72057594037927928)
  %215 = addrspacecast ptr addrspace(1) %214 to ptr
  %216 = bitcast ptr %215 to ptr
  %217 = getelementptr inbounds {ptr, ptr}, ptr %216, i32 0, i32 0
  %218 = load ptr, ptr %217
  %219 = getelementptr inbounds {ptr, ptr}, ptr %216, i32 0, i32 1
  %220 = load ptr, ptr %219
  %221 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %218, i32 0, i32 1
  %222 = load ptr addrspace(1), ptr %g1
  %223 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %222, i64 4)
  %224 = icmp ne ptr addrspace(1) %223, null
  br i1 %224, label %247, label %251
225:
  %226 = bitcast ptr %141 to ptr
  %227 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %226, i32 0, i32 3
  %228 = load ptr addrspace(1), ptr %f
  %229 = load ptr addrspace(1), ptr %7
  %230 = bitcast ptr %145 to ptr
  %231 = call ptr addrspace(1) %230(ptr %227, ptr addrspace(1) %228, ptr addrspace(1) %229), !dbg !37
  store ptr addrspace(1) %231, ptr %8
  br label %236
232:
  %233 = load ptr addrspace(1), ptr %f
  %234 = load ptr addrspace(1), ptr %7
  %235 = call ptr addrspace(1) %145(ptr addrspace(1) %233, ptr addrspace(1) %234), !dbg !38
  store ptr addrspace(1) %235, ptr %8
  br label %236
236:
  br label %192
237:
  %238 = bitcast ptr %141 to ptr
  %239 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %238, i32 0, i32 3
  %240 = load ptr, ptr %146
  %241 = call ptr addrspace(1) %240(ptr %145, ptr %187, i64 %186, i1 1, ptr %239), !dbg !43
  store ptr addrspace(1) %241, ptr %8
  br label %246
242:
  %243 = addrspacecast ptr addrspace(1) null to ptr
  %244 = load ptr, ptr %146
  %245 = call ptr addrspace(1) %244(ptr %145, ptr %187, i64 %186, i1 0, ptr %243), !dbg !44
  store ptr addrspace(1) %245, ptr %8
  br label %246
246:
  br label %192
247:
  %248 = load ptr addrspace(1), ptr %g1
  %249 = call i1 @_bal_function_is_closure(ptr addrspace(1) %248), !dbg !50
  %250 = call i1 @llvm.expect.i1(i1 %249, i1 0)
  br i1 %250, label %300, label %307
251:
  %252 = load ptr addrspace(1), ptr %f
  %253 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %252), !dbg !53
  %254 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !54
  %255 = load ptr addrspace(1), ptr %11
  %256 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %255, i64 72057594037927928)
  %257 = bitcast ptr addrspace(1) %256 to ptr addrspace(1)
  %258 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %257, i32 0, i32 1
  %259 = load i64, ptr addrspace(1) %258
  %260 = add i64 2, %259
  %261 = call ptr @_bal_function_alloc_uniform_args(i64 %260), !dbg !55
  %262 = getelementptr inbounds ptr addrspace(1), ptr %261, i64 0
  store ptr addrspace(1) %253, ptr %262
  %263 = getelementptr inbounds ptr addrspace(1), ptr %261, i64 1
  store ptr addrspace(1) %254, ptr %263
  call void @_bal_function_add_to_uniform_args(ptr %261, ptr addrspace(1) %257, i64 2), !dbg !56
  %264 = load ptr addrspace(1), ptr %g1
  %265 = call i1 @_bal_function_is_closure(ptr addrspace(1) %264), !dbg !57
  %266 = call i1 @llvm.expect.i1(i1 %265, i1 0)
  br i1 %266, label %312, label %317
267:
  %268 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !60
  %269 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %268, i64 0, i32 3
  %270 = load ptr addrspace(1), ptr addrspace(1) %269, align 8
  %271 = bitcast ptr addrspace(1) %270 to ptr addrspace(1)
  %272 = load ptr addrspace(1), ptr %12
  %273 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %272), !dbg !61
  %274 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %271, i64 0, i64 0
  store ptr addrspace(1) %273, ptr addrspace(1) %274
  %275 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %268, i64 0, i32 1
  store i64 1, ptr addrspace(1) %275
  %276 = bitcast ptr addrspace(1) %268 to ptr addrspace(1)
  %277 = getelementptr i8, ptr addrspace(1) %276, i64 864691128455135236
  store ptr addrspace(1) %277, ptr %13
  %278 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %278), !dbg !62
  store ptr addrspace(1) null, ptr %14
  %279 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 2), !dbg !63
  %280 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %279, i64 0, i32 3
  %281 = load ptr addrspace(1), ptr addrspace(1) %280, align 8
  %282 = bitcast ptr addrspace(1) %281 to ptr addrspace(1)
  %283 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %282, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %283
  %284 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %282, i64 0, i64 1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410), ptr addrspace(1) %284
  %285 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %279, i64 0, i32 1
  store i64 2, ptr addrspace(1) %285
  %286 = bitcast ptr addrspace(1) %279 to ptr addrspace(1)
  %287 = getelementptr i8, ptr addrspace(1) %286, i64 864691128455135236
  store ptr addrspace(1) %287, ptr %15
  %288 = load ptr addrspace(1), ptr %g1
  %289 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %288, i64 72057594037927928)
  %290 = addrspacecast ptr addrspace(1) %289 to ptr
  %291 = bitcast ptr %290 to ptr
  %292 = getelementptr inbounds {ptr, ptr}, ptr %291, i32 0, i32 0
  %293 = load ptr, ptr %292
  %294 = getelementptr inbounds {ptr, ptr}, ptr %291, i32 0, i32 1
  %295 = load ptr, ptr %294
  %296 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %293, i32 0, i32 1
  %297 = load ptr addrspace(1), ptr %g1
  %298 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %297, i64 4)
  %299 = icmp ne ptr addrspace(1) %298, null
  br i1 %299, label %322, label %326
300:
  %301 = bitcast ptr %216 to ptr
  %302 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %301, i32 0, i32 3
  %303 = load ptr addrspace(1), ptr %f
  %304 = load ptr addrspace(1), ptr %11
  %305 = bitcast ptr %220 to ptr
  %306 = call ptr addrspace(1) %305(ptr %302, ptr addrspace(1) %303, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %304), !dbg !51
  store ptr addrspace(1) %306, ptr %12
  br label %311
307:
  %308 = load ptr addrspace(1), ptr %f
  %309 = load ptr addrspace(1), ptr %11
  %310 = call ptr addrspace(1) %220(ptr addrspace(1) %308, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %309), !dbg !52
  store ptr addrspace(1) %310, ptr %12
  br label %311
311:
  br label %267
312:
  %313 = bitcast ptr %216 to ptr
  %314 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %313, i32 0, i32 3
  %315 = load ptr, ptr %221
  %316 = call ptr addrspace(1) %315(ptr %220, ptr %261, i64 %260, i1 1, ptr %314), !dbg !58
  store ptr addrspace(1) %316, ptr %12
  br label %321
317:
  %318 = addrspacecast ptr addrspace(1) null to ptr
  %319 = load ptr, ptr %221
  %320 = call ptr addrspace(1) %319(ptr %220, ptr %261, i64 %260, i1 0, ptr %318), !dbg !59
  store ptr addrspace(1) %320, ptr %12
  br label %321
321:
  br label %267
322:
  %323 = load ptr addrspace(1), ptr %g1
  %324 = call i1 @_bal_function_is_closure(ptr addrspace(1) %323), !dbg !64
  %325 = call i1 @llvm.expect.i1(i1 %324, i1 0)
  br i1 %325, label %369, label %376
326:
  %327 = load ptr addrspace(1), ptr %f
  %328 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %327), !dbg !67
  %329 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !68
  %330 = load ptr addrspace(1), ptr %15
  %331 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %330, i64 72057594037927928)
  %332 = bitcast ptr addrspace(1) %331 to ptr addrspace(1)
  %333 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %332, i32 0, i32 1
  %334 = load i64, ptr addrspace(1) %333
  %335 = add i64 2, %334
  %336 = call ptr @_bal_function_alloc_uniform_args(i64 %335), !dbg !69
  %337 = getelementptr inbounds ptr addrspace(1), ptr %336, i64 0
  store ptr addrspace(1) %328, ptr %337
  %338 = getelementptr inbounds ptr addrspace(1), ptr %336, i64 1
  store ptr addrspace(1) %329, ptr %338
  call void @_bal_function_add_to_uniform_args(ptr %336, ptr addrspace(1) %332, i64 2), !dbg !70
  %339 = load ptr addrspace(1), ptr %g1
  %340 = call i1 @_bal_function_is_closure(ptr addrspace(1) %339), !dbg !71
  %341 = call i1 @llvm.expect.i1(i1 %340, i1 0)
  br i1 %341, label %381, label %386
342:
  %343 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !74
  %344 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %343, i64 0, i32 3
  %345 = load ptr addrspace(1), ptr addrspace(1) %344, align 8
  %346 = bitcast ptr addrspace(1) %345 to ptr addrspace(1)
  %347 = load ptr addrspace(1), ptr %16
  %348 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %347), !dbg !75
  %349 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %346, i64 0, i64 0
  store ptr addrspace(1) %348, ptr addrspace(1) %349
  %350 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %343, i64 0, i32 1
  store i64 1, ptr addrspace(1) %350
  %351 = bitcast ptr addrspace(1) %343 to ptr addrspace(1)
  %352 = getelementptr i8, ptr addrspace(1) %351, i64 864691128455135236
  store ptr addrspace(1) %352, ptr %17
  %353 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %353), !dbg !76
  store ptr addrspace(1) null, ptr %18
  %354 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 0), !dbg !77
  %355 = bitcast ptr addrspace(1) %354 to ptr addrspace(1)
  %356 = getelementptr i8, ptr addrspace(1) %355, i64 864691128455135236
  store ptr addrspace(1) %356, ptr %19
  %357 = load ptr addrspace(1), ptr %g1
  %358 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %357, i64 72057594037927928)
  %359 = addrspacecast ptr addrspace(1) %358 to ptr
  %360 = bitcast ptr %359 to ptr
  %361 = getelementptr inbounds {ptr, ptr}, ptr %360, i32 0, i32 0
  %362 = load ptr, ptr %361
  %363 = getelementptr inbounds {ptr, ptr}, ptr %360, i32 0, i32 1
  %364 = load ptr, ptr %363
  %365 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %362, i32 0, i32 1
  %366 = load ptr addrspace(1), ptr %g1
  %367 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %366, i64 4)
  %368 = icmp ne ptr addrspace(1) %367, null
  br i1 %368, label %391, label %395
369:
  %370 = bitcast ptr %291 to ptr
  %371 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %370, i32 0, i32 3
  %372 = load ptr addrspace(1), ptr %f
  %373 = load ptr addrspace(1), ptr %15
  %374 = bitcast ptr %295 to ptr
  %375 = call ptr addrspace(1) %374(ptr %371, ptr addrspace(1) %372, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %373), !dbg !65
  store ptr addrspace(1) %375, ptr %16
  br label %380
376:
  %377 = load ptr addrspace(1), ptr %f
  %378 = load ptr addrspace(1), ptr %15
  %379 = call ptr addrspace(1) %295(ptr addrspace(1) %377, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %378), !dbg !66
  store ptr addrspace(1) %379, ptr %16
  br label %380
380:
  br label %342
381:
  %382 = bitcast ptr %291 to ptr
  %383 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %382, i32 0, i32 3
  %384 = load ptr, ptr %296
  %385 = call ptr addrspace(1) %384(ptr %295, ptr %336, i64 %335, i1 1, ptr %383), !dbg !72
  store ptr addrspace(1) %385, ptr %16
  br label %390
386:
  %387 = addrspacecast ptr addrspace(1) null to ptr
  %388 = load ptr, ptr %296
  %389 = call ptr addrspace(1) %388(ptr %295, ptr %336, i64 %335, i1 0, ptr %387), !dbg !73
  store ptr addrspace(1) %389, ptr %16
  br label %390
390:
  br label %342
391:
  %392 = load ptr addrspace(1), ptr %g1
  %393 = call i1 @_bal_function_is_closure(ptr addrspace(1) %392), !dbg !78
  %394 = call i1 @llvm.expect.i1(i1 %393, i1 0)
  br i1 %394, label %423, label %430
395:
  %396 = load ptr addrspace(1), ptr %f
  %397 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %396), !dbg !81
  %398 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !82
  %399 = load ptr addrspace(1), ptr %19
  %400 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %399, i64 72057594037927928)
  %401 = bitcast ptr addrspace(1) %400 to ptr addrspace(1)
  %402 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %401, i32 0, i32 1
  %403 = load i64, ptr addrspace(1) %402
  %404 = add i64 2, %403
  %405 = call ptr @_bal_function_alloc_uniform_args(i64 %404), !dbg !83
  %406 = getelementptr inbounds ptr addrspace(1), ptr %405, i64 0
  store ptr addrspace(1) %397, ptr %406
  %407 = getelementptr inbounds ptr addrspace(1), ptr %405, i64 1
  store ptr addrspace(1) %398, ptr %407
  call void @_bal_function_add_to_uniform_args(ptr %405, ptr addrspace(1) %401, i64 2), !dbg !84
  %408 = load ptr addrspace(1), ptr %g1
  %409 = call i1 @_bal_function_is_closure(ptr addrspace(1) %408), !dbg !85
  %410 = call i1 @llvm.expect.i1(i1 %409, i1 0)
  br i1 %410, label %435, label %440
411:
  %412 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !88
  %413 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %412, i64 0, i32 3
  %414 = load ptr addrspace(1), ptr addrspace(1) %413, align 8
  %415 = bitcast ptr addrspace(1) %414 to ptr addrspace(1)
  %416 = load ptr addrspace(1), ptr %20
  %417 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %416), !dbg !89
  %418 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %415, i64 0, i64 0
  store ptr addrspace(1) %417, ptr addrspace(1) %418
  %419 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %412, i64 0, i32 1
  store i64 1, ptr addrspace(1) %419
  %420 = bitcast ptr addrspace(1) %412 to ptr addrspace(1)
  %421 = getelementptr i8, ptr addrspace(1) %420, i64 864691128455135236
  store ptr addrspace(1) %421, ptr %21
  %422 = load ptr addrspace(1), ptr %21
  call void @_Bb02ioprintln(ptr addrspace(1) %422), !dbg !90
  store ptr addrspace(1) null, ptr %22
  ret void
423:
  %424 = bitcast ptr %360 to ptr
  %425 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %424, i32 0, i32 3
  %426 = load ptr addrspace(1), ptr %f
  %427 = load ptr addrspace(1), ptr %19
  %428 = bitcast ptr %364 to ptr
  %429 = call ptr addrspace(1) %428(ptr %425, ptr addrspace(1) %426, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %427), !dbg !79
  store ptr addrspace(1) %429, ptr %20
  br label %434
430:
  %431 = load ptr addrspace(1), ptr %f
  %432 = load ptr addrspace(1), ptr %19
  %433 = call ptr addrspace(1) %364(ptr addrspace(1) %431, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %432), !dbg !80
  store ptr addrspace(1) %433, ptr %20
  br label %434
434:
  br label %411
435:
  %436 = bitcast ptr %360 to ptr
  %437 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %436, i32 0, i32 3
  %438 = load ptr, ptr %365
  %439 = call ptr addrspace(1) %438(ptr %364, ptr %405, i64 %404, i1 1, ptr %437), !dbg !86
  store ptr addrspace(1) %439, ptr %20
  br label %444
440:
  %441 = addrspacecast ptr addrspace(1) null to ptr
  %442 = load ptr, ptr %365
  %443 = call ptr addrspace(1) %442(ptr %364, ptr %405, i64 %404, i1 0, ptr %441), !dbg !87
  store ptr addrspace(1) %443, ptr %20
  br label %444
444:
  br label %411
}
define internal i1 @_B_foo(ptr addrspace(1) %0) !dbg !7 {
  %value = alloca ptr addrspace(1)
  %value.1 = alloca ptr addrspace(1)
  %value.2 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %31, label %9
9:
  store ptr addrspace(1) %0, ptr %value
  %10 = load ptr addrspace(1), ptr %value
  %11 = call i1 @_bal_type_contains(ptr @_Bt04root4, ptr addrspace(1) %10), !dbg !93
  br i1 %11, label %12, label %14
12:
  %13 = load ptr addrspace(1), ptr %value
  store ptr addrspace(1) %13, ptr %value.1
  ret i1 1
14:
  %15 = load ptr addrspace(1), ptr %value
  store ptr addrspace(1) %15, ptr %value.2
  %16 = load ptr addrspace(1), ptr %value.2
  %17 = call i1 @_bal_type_contains(ptr @_Bt04root5, ptr addrspace(1) %16), !dbg !94
  br i1 %17, label %18, label %20
18:
  %19 = load ptr addrspace(1), ptr %value.2
  store ptr addrspace(1) %19, ptr %2
  ret i1 0
20:
  %21 = load ptr addrspace(1), ptr %value.2
  store ptr addrspace(1) %21, ptr %3
  %22 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !95
  %23 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %22, i64 0, i32 3
  %24 = load ptr addrspace(1), ptr addrspace(1) %23, align 8
  %25 = bitcast ptr addrspace(1) %24 to ptr addrspace(1)
  %26 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %25, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str2 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %26
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %22, i64 0, i32 1
  store i64 1, ptr addrspace(1) %27
  %28 = bitcast ptr addrspace(1) %22 to ptr addrspace(1)
  %29 = getelementptr i8, ptr addrspace(1) %28, i64 864691128455135236
  store ptr addrspace(1) %29, ptr %4
  %30 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %30), !dbg !96
  store ptr addrspace(1) null, ptr %5
  ret i1 1
31:
  %32 = call ptr addrspace(1) @_bal_panic_construct(i64 4612), !dbg !91
  call void @_bal_panic(ptr addrspace(1) %32), !dbg !92
  unreachable
}
define internal ptr addrspace(1) @_B_bar(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !9 {
  %func = alloca ptr addrspace(1)
  %vals = alloca ptr addrspace(1)
  %result = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %i = alloca i64
  %5 = alloca i1
  %val = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %val.1 = alloca ptr addrspace(1)
  %val.2 = alloca ptr addrspace(1)
  %7 = alloca i1
  %8 = alloca ptr addrspace(1)
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %59, label %14
14:
  store ptr addrspace(1) %0, ptr %func
  store ptr addrspace(1) %1, ptr %vals
  %15 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root6, i64 0), !dbg !99
  %16 = bitcast ptr addrspace(1) %15 to ptr addrspace(1)
  %17 = getelementptr i8, ptr addrspace(1) %16, i64 864691128455135236
  store ptr addrspace(1) %17, ptr %3
  %18 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %18, ptr %result
  %19 = load ptr addrspace(1), ptr %vals
  %20 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %19), !dbg !100
  %21 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %20), !dbg !101
  store i64 %21, ptr %4
  store i64 0, ptr %i
  br label %22
22:
  %23 = load i64, ptr %i
  %24 = load i64, ptr %4
  %25 = icmp slt i64 %23, %24
  store i1 %25, ptr %5
  %26 = load i1, ptr %5
  br i1 %26, label %29, label %27
27:
  %28 = load ptr addrspace(1), ptr %result
  ret ptr addrspace(1) %28
29:
  %30 = load ptr addrspace(1), ptr %vals
  %31 = load i64, ptr %i
  %32 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %30, i64 72057594037927928)
  %33 = bitcast ptr addrspace(1) %32 to ptr addrspace(1)
  %34 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 1
  %35 = load i64, ptr addrspace(1) %34, align 8
  %36 = icmp ult i64 %31, %35
  br i1 %36, label %61, label %70
37:
  %38 = load ptr addrspace(1), ptr %val
  store ptr addrspace(1) %38, ptr %val.1
  br label %53
39:
  %40 = load ptr addrspace(1), ptr %val
  store ptr addrspace(1) %40, ptr %val.2
  %41 = load ptr addrspace(1), ptr %func
  %42 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %41, i64 72057594037927928)
  %43 = addrspacecast ptr addrspace(1) %42 to ptr
  %44 = bitcast ptr %43 to ptr
  %45 = getelementptr inbounds {ptr, ptr}, ptr %44, i32 0, i32 0
  %46 = load ptr, ptr %45
  %47 = getelementptr inbounds {ptr, ptr}, ptr %44, i32 0, i32 1
  %48 = load ptr, ptr %47
  %49 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %46, i32 0, i32 1
  %50 = load ptr addrspace(1), ptr %func
  %51 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %50, i64 4)
  %52 = icmp ne ptr addrspace(1) %51, null
  br i1 %52, label %72, label %76
53:
  %54 = load i64, ptr %i
  %55 = add nsw i64 %54, 1
  store i64 %55, ptr %9
  %56 = load i64, ptr %9
  store i64 %56, ptr %i
  br label %22
57:
  %58 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %58), !dbg !112
  unreachable
59:
  %60 = call ptr addrspace(1) @_bal_panic_construct(i64 7428), !dbg !97
  call void @_bal_panic(ptr addrspace(1) %60), !dbg !98
  unreachable
61:
  %62 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %33, i64 0, i32 0
  %63 = load ptr, ptr addrspace(1) %62, align 8
  %64 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %63, i64 0, i32 3
  %65 = load ptr, ptr %64, align 8
  %66 = call ptr addrspace(1) %65(ptr addrspace(1) %30, i64 %31)
  store ptr addrspace(1) %66, ptr %6
  %67 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %67, ptr %val
  %68 = load ptr addrspace(1), ptr %val
  %69 = call i1 @_bal_type_contains(ptr @_Bt04root7, ptr addrspace(1) %68), !dbg !102
  br i1 %69, label %37, label %39
70:
  %71 = call ptr addrspace(1) @_bal_panic_construct(i64 8197), !dbg !97
  store ptr addrspace(1) %71, ptr %10
  br label %57
72:
  %73 = load ptr addrspace(1), ptr %func
  %74 = call i1 @_bal_function_is_closure(ptr addrspace(1) %73), !dbg !103
  %75 = call i1 @llvm.expect.i1(i1 %74, i1 0)
  br i1 %75, label %90, label %96
76:
  %77 = load ptr addrspace(1), ptr %val.2
  %78 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %77), !dbg !106
  %79 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !107
  %80 = getelementptr inbounds ptr addrspace(1), ptr %79, i64 0
  store ptr addrspace(1) %78, ptr %80
  %81 = load ptr addrspace(1), ptr %func
  %82 = call i1 @_bal_function_is_closure(ptr addrspace(1) %81), !dbg !108
  %83 = call i1 @llvm.expect.i1(i1 %82, i1 0)
  br i1 %83, label %100, label %108
84:
  %85 = load ptr addrspace(1), ptr %result
  %86 = load i1, ptr %7
  %87 = zext i1 %86 to i64
  %88 = or i64 %87, 72057594037927936
  %89 = getelementptr i8, ptr addrspace(1) null, i64 %88
  call void @_Bb0m4lang5arraypush(ptr addrspace(1) %85, ptr addrspace(1) %89), !dbg !111
  store ptr addrspace(1) null, ptr %8
  br label %53
90:
  %91 = bitcast ptr %44 to ptr
  %92 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %91, i32 0, i32 3
  %93 = load ptr addrspace(1), ptr %val.2
  %94 = bitcast ptr %48 to ptr
  %95 = call i1 %94(ptr %92, ptr addrspace(1) %93), !dbg !104
  store i1 %95, ptr %7
  br label %99
96:
  %97 = load ptr addrspace(1), ptr %val.2
  %98 = call i1 %48(ptr addrspace(1) %97), !dbg !105
  store i1 %98, ptr %7
  br label %99
99:
  br label %84
100:
  %101 = bitcast ptr %44 to ptr
  %102 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %101, i32 0, i32 3
  %103 = load ptr, ptr %49
  %104 = call ptr addrspace(1) %103(ptr %48, ptr %79, i64 1, i1 1, ptr %102), !dbg !109
  %105 = addrspacecast ptr addrspace(1) %104 to ptr
  %106 = ptrtoint ptr %105 to i64
  %107 = trunc i64 %106 to i1
  store i1 %107, ptr %7
  br label %115
108:
  %109 = addrspacecast ptr addrspace(1) null to ptr
  %110 = load ptr, ptr %49
  %111 = call ptr addrspace(1) %110(ptr %48, ptr %79, i64 1, i1 0, ptr %109), !dbg !110
  %112 = addrspacecast ptr addrspace(1) %111 to ptr
  %113 = ptrtoint ptr %112 to i64
  %114 = trunc i64 %113 to i1
  store i1 %114, ptr %7
  br label %115
115:
  br label %84
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign23-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 18, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 29, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 6, column: 16, scope: !5)
!13 = !DILocation(line: 7, column: 8, scope: !5)
!14 = !DILocation(line: 8, column: 15, scope: !5)
!15 = !DILocation(line: 8, column: 15, scope: !5)
!16 = !DILocation(line: 8, column: 15, scope: !5)
!17 = !DILocation(line: 8, column: 15, scope: !5)
!18 = !DILocation(line: 8, column: 15, scope: !5)
!19 = !DILocation(line: 8, column: 15, scope: !5)
!20 = !DILocation(line: 8, column: 15, scope: !5)
!21 = !DILocation(line: 8, column: 15, scope: !5)
!22 = !DILocation(line: 8, column: 15, scope: !5)
!23 = !DILocation(line: 8, column: 4, scope: !5)
!24 = !DILocation(line: 9, column: 15, scope: !5)
!25 = !DILocation(line: 9, column: 15, scope: !5)
!26 = !DILocation(line: 9, column: 15, scope: !5)
!27 = !DILocation(line: 9, column: 15, scope: !5)
!28 = !DILocation(line: 9, column: 15, scope: !5)
!29 = !DILocation(line: 9, column: 15, scope: !5)
!30 = !DILocation(line: 9, column: 15, scope: !5)
!31 = !DILocation(line: 9, column: 15, scope: !5)
!32 = !DILocation(line: 9, column: 15, scope: !5)
!33 = !DILocation(line: 9, column: 4, scope: !5)
!34 = !DILocation(line: 10, column: 8, scope: !5)
!35 = !DILocation(line: 11, column: 20, scope: !5)
!36 = !DILocation(line: 11, column: 15, scope: !5)
!37 = !DILocation(line: 11, column: 15, scope: !5)
!38 = !DILocation(line: 11, column: 15, scope: !5)
!39 = !DILocation(line: 11, column: 15, scope: !5)
!40 = !DILocation(line: 11, column: 15, scope: !5)
!41 = !DILocation(line: 11, column: 15, scope: !5)
!42 = !DILocation(line: 11, column: 15, scope: !5)
!43 = !DILocation(line: 11, column: 15, scope: !5)
!44 = !DILocation(line: 11, column: 15, scope: !5)
!45 = !DILocation(line: 11, column: 15, scope: !5)
!46 = !DILocation(line: 11, column: 15, scope: !5)
!47 = !DILocation(line: 11, column: 4, scope: !5)
!48 = !DILocation(line: 12, column: 10, scope: !5)
!49 = !DILocation(line: 13, column: 26, scope: !5)
!50 = !DILocation(line: 13, column: 15, scope: !5)
!51 = !DILocation(line: 13, column: 15, scope: !5)
!52 = !DILocation(line: 13, column: 15, scope: !5)
!53 = !DILocation(line: 13, column: 15, scope: !5)
!54 = !DILocation(line: 13, column: 15, scope: !5)
!55 = !DILocation(line: 13, column: 15, scope: !5)
!56 = !DILocation(line: 13, column: 15, scope: !5)
!57 = !DILocation(line: 13, column: 15, scope: !5)
!58 = !DILocation(line: 13, column: 15, scope: !5)
!59 = !DILocation(line: 13, column: 15, scope: !5)
!60 = !DILocation(line: 13, column: 15, scope: !5)
!61 = !DILocation(line: 13, column: 15, scope: !5)
!62 = !DILocation(line: 13, column: 4, scope: !5)
!63 = !DILocation(line: 14, column: 26, scope: !5)
!64 = !DILocation(line: 14, column: 15, scope: !5)
!65 = !DILocation(line: 14, column: 15, scope: !5)
!66 = !DILocation(line: 14, column: 15, scope: !5)
!67 = !DILocation(line: 14, column: 15, scope: !5)
!68 = !DILocation(line: 14, column: 15, scope: !5)
!69 = !DILocation(line: 14, column: 15, scope: !5)
!70 = !DILocation(line: 14, column: 15, scope: !5)
!71 = !DILocation(line: 14, column: 15, scope: !5)
!72 = !DILocation(line: 14, column: 15, scope: !5)
!73 = !DILocation(line: 14, column: 15, scope: !5)
!74 = !DILocation(line: 14, column: 15, scope: !5)
!75 = !DILocation(line: 14, column: 15, scope: !5)
!76 = !DILocation(line: 14, column: 4, scope: !5)
!77 = !DILocation(line: 15, column: 17, scope: !5)
!78 = !DILocation(line: 15, column: 15, scope: !5)
!79 = !DILocation(line: 15, column: 15, scope: !5)
!80 = !DILocation(line: 15, column: 15, scope: !5)
!81 = !DILocation(line: 15, column: 15, scope: !5)
!82 = !DILocation(line: 15, column: 15, scope: !5)
!83 = !DILocation(line: 15, column: 15, scope: !5)
!84 = !DILocation(line: 15, column: 15, scope: !5)
!85 = !DILocation(line: 15, column: 15, scope: !5)
!86 = !DILocation(line: 15, column: 15, scope: !5)
!87 = !DILocation(line: 15, column: 15, scope: !5)
!88 = !DILocation(line: 15, column: 15, scope: !5)
!89 = !DILocation(line: 15, column: 15, scope: !5)
!90 = !DILocation(line: 15, column: 4, scope: !5)
!91 = !DILocation(line: 0, column: 0, scope: !7)
!92 = !DILocation(line: 18, column: 9, scope: !7)
!93 = !DILocation(line: 19, column: 13, scope: !7)
!94 = !DILocation(line: 21, column: 20, scope: !7)
!95 = !DILocation(line: 24, column: 19, scope: !7)
!96 = !DILocation(line: 24, column: 8, scope: !7)
!97 = !DILocation(line: 0, column: 0, scope: !9)
!98 = !DILocation(line: 29, column: 9, scope: !9)
!99 = !DILocation(line: 30, column: 23, scope: !9)
!100 = !DILocation(line: 31, column: 32, scope: !9)
!101 = !DILocation(line: 31, column: 32, scope: !9)
!102 = !DILocation(line: 33, column: 15, scope: !9)
!103 = !DILocation(line: 36, column: 20, scope: !9)
!104 = !DILocation(line: 36, column: 20, scope: !9)
!105 = !DILocation(line: 36, column: 20, scope: !9)
!106 = !DILocation(line: 36, column: 20, scope: !9)
!107 = !DILocation(line: 36, column: 20, scope: !9)
!108 = !DILocation(line: 36, column: 20, scope: !9)
!109 = !DILocation(line: 36, column: 20, scope: !9)
!110 = !DILocation(line: 36, column: 20, scope: !9)
!111 = !DILocation(line: 36, column: 15, scope: !9)
!112 = !DILocation(line: 39, column: 0, scope: !9)
