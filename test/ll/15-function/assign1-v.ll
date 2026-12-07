@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_notFoo}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
define void @_B04rootmain() !dbg !5 {
  %f = alloca ptr addrspace(1)
  %x = alloca i1
  %1 = alloca i1
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %y = alloca i1
  %4 = alloca i1
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i1
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i1
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca i1
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i1
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %b2 = alloca ptr addrspace(1)
  %19 = alloca i1
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca i8
  %23 = load ptr, ptr @_bal_stack_guard
  %24 = icmp ult ptr %22, %23
  br i1 %24, label %38, label %25
25:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %f
  %26 = load ptr addrspace(1), ptr %f
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 72057594037927928)
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = bitcast ptr %28 to ptr
  %30 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 0
  %31 = load ptr, ptr %30
  %32 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 1
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr addrspace(1), ptr %f
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 4)
  %37 = icmp ne ptr addrspace(1) %36, null
  br i1 %37, label %40, label %44
38:
  %39 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %39), !dbg !16
  unreachable
40:
  %41 = load ptr addrspace(1), ptr %f
  %42 = call i1 @_bal_function_is_closure(ptr addrspace(1) %41), !dbg !17
  %43 = call i1 @llvm.expect.i1(i1 %42, i1 0)
  br i1 %43, label %76, label %81
44:
  %45 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !20
  %46 = load ptr addrspace(1), ptr %f
  %47 = call i1 @_bal_function_is_closure(ptr addrspace(1) %46), !dbg !21
  %48 = call i1 @llvm.expect.i1(i1 %47, i1 0)
  br i1 %48, label %84, label %92
49:
  %50 = load i1, ptr %1
  store i1 %50, ptr %x
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !24
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i1, ptr %x
  %56 = zext i1 %55 to i64
  %57 = or i64 %56, 72057594037927936
  %58 = getelementptr i8, ptr addrspace(1) null, i64 %57
  %59 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %58, ptr addrspace(1) %59
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %60
  %61 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %62 = getelementptr i8, ptr addrspace(1) %61, i64 864691128455135236
  store ptr addrspace(1) %62, ptr %2
  %63 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %63), !dbg !25
  store ptr addrspace(1) null, ptr %3
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %b
  %64 = load ptr addrspace(1), ptr %b
  %65 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 72057594037927928)
  %66 = addrspacecast ptr addrspace(1) %65 to ptr
  %67 = bitcast ptr %66 to ptr
  %68 = getelementptr inbounds {ptr, ptr}, ptr %67, i32 0, i32 0
  %69 = load ptr, ptr %68
  %70 = getelementptr inbounds {ptr, ptr}, ptr %67, i32 0, i32 1
  %71 = load ptr, ptr %70
  %72 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %69, i32 0, i32 1
  %73 = load ptr addrspace(1), ptr %b
  %74 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %73, i64 4)
  %75 = icmp ne ptr addrspace(1) %74, null
  br i1 %75, label %100, label %104
76:
  %77 = bitcast ptr %29 to ptr
  %78 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %77, i32 0, i32 3
  %79 = bitcast ptr %33 to ptr
  %80 = call i1 %79(ptr %78), !dbg !18
  store i1 %80, ptr %1
  br label %83
81:
  %82 = call i1 %33(), !dbg !19
  store i1 %82, ptr %1
  br label %83
83:
  br label %49
84:
  %85 = bitcast ptr %29 to ptr
  %86 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %85, i32 0, i32 3
  %87 = load ptr, ptr %34
  %88 = call ptr addrspace(1) %87(ptr %33, ptr %45, i64 0, i1 1, ptr %86), !dbg !22
  %89 = addrspacecast ptr addrspace(1) %88 to ptr
  %90 = ptrtoint ptr %89 to i64
  %91 = trunc i64 %90 to i1
  store i1 %91, ptr %1
  br label %99
92:
  %93 = addrspacecast ptr addrspace(1) null to ptr
  %94 = load ptr, ptr %34
  %95 = call ptr addrspace(1) %94(ptr %33, ptr %45, i64 0, i1 0, ptr %93), !dbg !23
  %96 = addrspacecast ptr addrspace(1) %95 to ptr
  %97 = ptrtoint ptr %96 to i64
  %98 = trunc i64 %97 to i1
  store i1 %98, ptr %1
  br label %99
99:
  br label %49
100:
  %101 = load ptr addrspace(1), ptr %b
  %102 = call i1 @_bal_function_is_closure(ptr addrspace(1) %101), !dbg !26
  %103 = call i1 @llvm.expect.i1(i1 %102, i1 0)
  br i1 %103, label %146, label %151
104:
  %105 = and i64 72057594037927935, 1
  %106 = or i64 2449958197289549824, %105
  %107 = getelementptr i8, ptr addrspace(1) null, i64 %106
  %108 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %107), !dbg !29
  %109 = and i64 72057594037927935, 2
  %110 = or i64 2449958197289549824, %109
  %111 = getelementptr i8, ptr addrspace(1) null, i64 %110
  %112 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %111), !dbg !30
  %113 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !31
  %114 = getelementptr inbounds ptr addrspace(1), ptr %113, i64 0
  store ptr addrspace(1) %108, ptr %114
  %115 = getelementptr inbounds ptr addrspace(1), ptr %113, i64 1
  store ptr addrspace(1) %112, ptr %115
  %116 = load ptr addrspace(1), ptr %b
  %117 = call i1 @_bal_function_is_closure(ptr addrspace(1) %116), !dbg !32
  %118 = call i1 @llvm.expect.i1(i1 %117, i1 0)
  br i1 %118, label %154, label %162
119:
  %120 = load i1, ptr %4
  store i1 %120, ptr %y
  %121 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !35
  %122 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %121, i64 0, i32 3
  %123 = load ptr addrspace(1), ptr addrspace(1) %122, align 8
  %124 = bitcast ptr addrspace(1) %123 to ptr addrspace(1)
  %125 = load i1, ptr %y
  %126 = zext i1 %125 to i64
  %127 = or i64 %126, 72057594037927936
  %128 = getelementptr i8, ptr addrspace(1) null, i64 %127
  %129 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %124, i64 0, i64 0
  store ptr addrspace(1) %128, ptr addrspace(1) %129
  %130 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %121, i64 0, i32 1
  store i64 1, ptr addrspace(1) %130
  %131 = bitcast ptr addrspace(1) %121 to ptr addrspace(1)
  %132 = getelementptr i8, ptr addrspace(1) %131, i64 864691128455135236
  store ptr addrspace(1) %132, ptr %5
  %133 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %133), !dbg !36
  store ptr addrspace(1) null, ptr %6
  %134 = load ptr addrspace(1), ptr %b
  %135 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %134, i64 72057594037927928)
  %136 = addrspacecast ptr addrspace(1) %135 to ptr
  %137 = bitcast ptr %136 to ptr
  %138 = getelementptr inbounds {ptr, ptr}, ptr %137, i32 0, i32 0
  %139 = load ptr, ptr %138
  %140 = getelementptr inbounds {ptr, ptr}, ptr %137, i32 0, i32 1
  %141 = load ptr, ptr %140
  %142 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %139, i32 0, i32 1
  %143 = load ptr addrspace(1), ptr %b
  %144 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %143, i64 4)
  %145 = icmp ne ptr addrspace(1) %144, null
  br i1 %145, label %170, label %174
146:
  %147 = bitcast ptr %67 to ptr
  %148 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %147, i32 0, i32 3
  %149 = bitcast ptr %71 to ptr
  %150 = call i1 %149(ptr %148, i64 1, i64 2), !dbg !27
  store i1 %150, ptr %4
  br label %153
151:
  %152 = call i1 %71(i64 1, i64 2), !dbg !28
  store i1 %152, ptr %4
  br label %153
153:
  br label %119
154:
  %155 = bitcast ptr %67 to ptr
  %156 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %155, i32 0, i32 3
  %157 = load ptr, ptr %72
  %158 = call ptr addrspace(1) %157(ptr %71, ptr %113, i64 2, i1 1, ptr %156), !dbg !33
  %159 = addrspacecast ptr addrspace(1) %158 to ptr
  %160 = ptrtoint ptr %159 to i64
  %161 = trunc i64 %160 to i1
  store i1 %161, ptr %4
  br label %169
162:
  %163 = addrspacecast ptr addrspace(1) null to ptr
  %164 = load ptr, ptr %72
  %165 = call ptr addrspace(1) %164(ptr %71, ptr %113, i64 2, i1 0, ptr %163), !dbg !34
  %166 = addrspacecast ptr addrspace(1) %165 to ptr
  %167 = ptrtoint ptr %166 to i64
  %168 = trunc i64 %167 to i1
  store i1 %168, ptr %4
  br label %169
169:
  br label %119
170:
  %171 = load ptr addrspace(1), ptr %b
  %172 = call i1 @_bal_function_is_closure(ptr addrspace(1) %171), !dbg !37
  %173 = call i1 @llvm.expect.i1(i1 %172, i1 0)
  br i1 %173, label %257, label %262
174:
  %175 = and i64 72057594037927935, 2
  %176 = or i64 2449958197289549824, %175
  %177 = getelementptr i8, ptr addrspace(1) null, i64 %176
  %178 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %177), !dbg !40
  %179 = and i64 72057594037927935, 1
  %180 = or i64 2449958197289549824, %179
  %181 = getelementptr i8, ptr addrspace(1) null, i64 %180
  %182 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %181), !dbg !41
  %183 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !42
  %184 = getelementptr inbounds ptr addrspace(1), ptr %183, i64 0
  store ptr addrspace(1) %178, ptr %184
  %185 = getelementptr inbounds ptr addrspace(1), ptr %183, i64 1
  store ptr addrspace(1) %182, ptr %185
  %186 = load ptr addrspace(1), ptr %b
  %187 = call i1 @_bal_function_is_closure(ptr addrspace(1) %186), !dbg !43
  %188 = call i1 @llvm.expect.i1(i1 %187, i1 0)
  br i1 %188, label %265, label %273
189:
  %190 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !46
  %191 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %190, i64 0, i32 3
  %192 = load ptr addrspace(1), ptr addrspace(1) %191, align 8
  %193 = bitcast ptr addrspace(1) %192 to ptr addrspace(1)
  %194 = load i1, ptr %7
  %195 = zext i1 %194 to i64
  %196 = or i64 %195, 72057594037927936
  %197 = getelementptr i8, ptr addrspace(1) null, i64 %196
  %198 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %193, i64 0, i64 0
  store ptr addrspace(1) %197, ptr addrspace(1) %198
  %199 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %190, i64 0, i32 1
  store i64 1, ptr addrspace(1) %199
  %200 = bitcast ptr addrspace(1) %190 to ptr addrspace(1)
  %201 = getelementptr i8, ptr addrspace(1) %200, i64 864691128455135236
  store ptr addrspace(1) %201, ptr %8
  %202 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %202), !dbg !47
  store ptr addrspace(1) null, ptr %9
  %203 = call i1 @_B_FB(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, i64 2), !dbg !48
  store i1 %203, ptr %10
  %204 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !49
  %205 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %204, i64 0, i32 3
  %206 = load ptr addrspace(1), ptr addrspace(1) %205, align 8
  %207 = bitcast ptr addrspace(1) %206 to ptr addrspace(1)
  %208 = load i1, ptr %10
  %209 = zext i1 %208 to i64
  %210 = or i64 %209, 72057594037927936
  %211 = getelementptr i8, ptr addrspace(1) null, i64 %210
  %212 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %207, i64 0, i64 0
  store ptr addrspace(1) %211, ptr addrspace(1) %212
  %213 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %204, i64 0, i32 1
  store i64 1, ptr addrspace(1) %213
  %214 = bitcast ptr addrspace(1) %204 to ptr addrspace(1)
  %215 = getelementptr i8, ptr addrspace(1) %214, i64 864691128455135236
  store ptr addrspace(1) %215, ptr %11
  %216 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %216), !dbg !50
  store ptr addrspace(1) null, ptr %12
  %217 = call i1 @_B_FB(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, i64 2), !dbg !51
  store i1 %217, ptr %13
  %218 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !52
  %219 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %218, i64 0, i32 3
  %220 = load ptr addrspace(1), ptr addrspace(1) %219, align 8
  %221 = bitcast ptr addrspace(1) %220 to ptr addrspace(1)
  %222 = load i1, ptr %13
  %223 = zext i1 %222 to i64
  %224 = or i64 %223, 72057594037927936
  %225 = getelementptr i8, ptr addrspace(1) null, i64 %224
  %226 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %221, i64 0, i64 0
  store ptr addrspace(1) %225, ptr addrspace(1) %226
  %227 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %218, i64 0, i32 1
  store i64 1, ptr addrspace(1) %227
  %228 = bitcast ptr addrspace(1) %218 to ptr addrspace(1)
  %229 = getelementptr i8, ptr addrspace(1) %228, i64 864691128455135236
  store ptr addrspace(1) %229, ptr %14
  %230 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %230), !dbg !53
  store ptr addrspace(1) null, ptr %15
  %231 = call i1 @_B_FB(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 2, i64 1), !dbg !54
  store i1 %231, ptr %16
  %232 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !55
  %233 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %232, i64 0, i32 3
  %234 = load ptr addrspace(1), ptr addrspace(1) %233, align 8
  %235 = bitcast ptr addrspace(1) %234 to ptr addrspace(1)
  %236 = load i1, ptr %16
  %237 = zext i1 %236 to i64
  %238 = or i64 %237, 72057594037927936
  %239 = getelementptr i8, ptr addrspace(1) null, i64 %238
  %240 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %235, i64 0, i64 0
  store ptr addrspace(1) %239, ptr addrspace(1) %240
  %241 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %232, i64 0, i32 1
  store i64 1, ptr addrspace(1) %241
  %242 = bitcast ptr addrspace(1) %232 to ptr addrspace(1)
  %243 = getelementptr i8, ptr addrspace(1) %242, i64 864691128455135236
  store ptr addrspace(1) %243, ptr %17
  %244 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %244), !dbg !56
  store ptr addrspace(1) null, ptr %18
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %b2
  %245 = load ptr addrspace(1), ptr %b2
  %246 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %245, i64 72057594037927928)
  %247 = addrspacecast ptr addrspace(1) %246 to ptr
  %248 = bitcast ptr %247 to ptr
  %249 = getelementptr inbounds {ptr, ptr}, ptr %248, i32 0, i32 0
  %250 = load ptr, ptr %249
  %251 = getelementptr inbounds {ptr, ptr}, ptr %248, i32 0, i32 1
  %252 = load ptr, ptr %251
  %253 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %250, i32 0, i32 1
  %254 = load ptr addrspace(1), ptr %b2
  %255 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %254, i64 4)
  %256 = icmp ne ptr addrspace(1) %255, null
  br i1 %256, label %281, label %285
257:
  %258 = bitcast ptr %137 to ptr
  %259 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %258, i32 0, i32 3
  %260 = bitcast ptr %141 to ptr
  %261 = call i1 %260(ptr %259, i64 2, i64 1), !dbg !38
  store i1 %261, ptr %7
  br label %264
262:
  %263 = call i1 %141(i64 2, i64 1), !dbg !39
  store i1 %263, ptr %7
  br label %264
264:
  br label %189
265:
  %266 = bitcast ptr %137 to ptr
  %267 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %266, i32 0, i32 3
  %268 = load ptr, ptr %142
  %269 = call ptr addrspace(1) %268(ptr %141, ptr %183, i64 2, i1 1, ptr %267), !dbg !44
  %270 = addrspacecast ptr addrspace(1) %269 to ptr
  %271 = ptrtoint ptr %270 to i64
  %272 = trunc i64 %271 to i1
  store i1 %272, ptr %7
  br label %280
273:
  %274 = addrspacecast ptr addrspace(1) null to ptr
  %275 = load ptr, ptr %142
  %276 = call ptr addrspace(1) %275(ptr %141, ptr %183, i64 2, i1 0, ptr %274), !dbg !45
  %277 = addrspacecast ptr addrspace(1) %276 to ptr
  %278 = ptrtoint ptr %277 to i64
  %279 = trunc i64 %278 to i1
  store i1 %279, ptr %7
  br label %280
280:
  br label %189
281:
  %282 = load ptr addrspace(1), ptr %b2
  %283 = call i1 @_bal_function_is_closure(ptr addrspace(1) %282), !dbg !57
  %284 = call i1 @llvm.expect.i1(i1 %283, i1 0)
  br i1 %284, label %314, label %319
285:
  %286 = and i64 72057594037927935, 2
  %287 = or i64 2449958197289549824, %286
  %288 = getelementptr i8, ptr addrspace(1) null, i64 %287
  %289 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %288), !dbg !60
  %290 = and i64 72057594037927935, 1
  %291 = or i64 2449958197289549824, %290
  %292 = getelementptr i8, ptr addrspace(1) null, i64 %291
  %293 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %292), !dbg !61
  %294 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !62
  %295 = getelementptr inbounds ptr addrspace(1), ptr %294, i64 0
  store ptr addrspace(1) %289, ptr %295
  %296 = getelementptr inbounds ptr addrspace(1), ptr %294, i64 1
  store ptr addrspace(1) %293, ptr %296
  %297 = load ptr addrspace(1), ptr %b2
  %298 = call i1 @_bal_function_is_closure(ptr addrspace(1) %297), !dbg !63
  %299 = call i1 @llvm.expect.i1(i1 %298, i1 0)
  br i1 %299, label %322, label %330
300:
  %301 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !66
  %302 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %301, i64 0, i32 3
  %303 = load ptr addrspace(1), ptr addrspace(1) %302, align 8
  %304 = bitcast ptr addrspace(1) %303 to ptr addrspace(1)
  %305 = load i1, ptr %19
  %306 = zext i1 %305 to i64
  %307 = or i64 %306, 72057594037927936
  %308 = getelementptr i8, ptr addrspace(1) null, i64 %307
  %309 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %304, i64 0, i64 0
  store ptr addrspace(1) %308, ptr addrspace(1) %309
  %310 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %301, i64 0, i32 1
  store i64 1, ptr addrspace(1) %310
  %311 = bitcast ptr addrspace(1) %301 to ptr addrspace(1)
  %312 = getelementptr i8, ptr addrspace(1) %311, i64 864691128455135236
  store ptr addrspace(1) %312, ptr %20
  %313 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %313), !dbg !67
  store ptr addrspace(1) null, ptr %21
  ret void
314:
  %315 = bitcast ptr %248 to ptr
  %316 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %315, i32 0, i32 3
  %317 = bitcast ptr %252 to ptr
  %318 = call i1 %317(ptr %316, i64 2, i64 1), !dbg !58
  store i1 %318, ptr %19
  br label %321
319:
  %320 = call i1 %252(i64 2, i64 1), !dbg !59
  store i1 %320, ptr %19
  br label %321
321:
  br label %300
322:
  %323 = bitcast ptr %248 to ptr
  %324 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %323, i32 0, i32 3
  %325 = load ptr, ptr %253
  %326 = call ptr addrspace(1) %325(ptr %252, ptr %294, i64 2, i1 1, ptr %324), !dbg !64
  %327 = addrspacecast ptr addrspace(1) %326 to ptr
  %328 = ptrtoint ptr %327 to i64
  %329 = trunc i64 %328 to i1
  store i1 %329, ptr %19
  br label %337
330:
  %331 = addrspacecast ptr addrspace(1) null to ptr
  %332 = load ptr, ptr %253
  %333 = call ptr addrspace(1) %332(ptr %252, ptr %294, i64 2, i1 0, ptr %331), !dbg !65
  %334 = addrspacecast ptr addrspace(1) %333 to ptr
  %335 = ptrtoint ptr %334 to i64
  %336 = trunc i64 %335 to i1
  store i1 %336, ptr %19
  br label %337
337:
  br label %300
}
define internal i1 @_B_foo() !dbg !7 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i1 1
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 5636), !dbg !68
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !69
  unreachable
}
define internal i1 @_B_notFoo() !dbg !9 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i1 0
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !70
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !71
  unreachable
}
define internal i1 @_B_bar(i64 %0, i64 %1) !dbg !11 {
  %a = alloca i64
  %b = alloca i64
  %3 = alloca i1
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %12, label %7
7:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %8 = load i64, ptr %a
  %9 = load i64, ptr %b
  %10 = icmp sgt i64 %8, %9
  store i1 %10, ptr %3
  %11 = load i1, ptr %3
  ret i1 %11
12:
  %13 = call ptr addrspace(1) @_bal_panic_construct(i64 7684), !dbg !72
  call void @_bal_panic(ptr addrspace(1) %13), !dbg !73
  unreachable
}
define internal i1 @_B_FB(ptr addrspace(1) %0, ptr addrspace(1) %1, i64 %2, i64 %3) !dbg !13 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %x = alloca i64
  %y = alloca i64
  %5 = alloca i1
  %6 = alloca i1
  %7 = alloca i1
  %8 = alloca i8
  %9 = load ptr, ptr @_bal_stack_guard
  %10 = icmp ult ptr %8, %9
  br i1 %10, label %42, label %11
11:
  store ptr addrspace(1) %0, ptr %a
  store ptr addrspace(1) %1, ptr %b
  store i64 %2, ptr %x
  store i64 %3, ptr %y
  %12 = load ptr addrspace(1), ptr %a
  %13 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %12, i64 72057594037927928)
  %14 = addrspacecast ptr addrspace(1) %13 to ptr
  %15 = bitcast ptr %14 to ptr
  %16 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 0
  %17 = load ptr, ptr %16
  %18 = getelementptr inbounds {ptr, ptr}, ptr %15, i32 0, i32 1
  %19 = load ptr, ptr %18
  %20 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %17, i32 0, i32 1
  %21 = load ptr addrspace(1), ptr %a
  %22 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %21, i64 4)
  %23 = icmp ne ptr addrspace(1) %22, null
  br i1 %23, label %44, label %48
24:
  store i1 1, ptr %7
  br label %40
25:
  %26 = load ptr addrspace(1), ptr %b
  %27 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %26, i64 72057594037927928)
  %28 = addrspacecast ptr addrspace(1) %27 to ptr
  %29 = bitcast ptr %28 to ptr
  %30 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 0
  %31 = load ptr, ptr %30
  %32 = getelementptr inbounds {ptr, ptr}, ptr %29, i32 0, i32 1
  %33 = load ptr, ptr %32
  %34 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %31, i32 0, i32 1
  %35 = load ptr addrspace(1), ptr %b
  %36 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %35, i64 4)
  %37 = icmp ne ptr addrspace(1) %36, null
  br i1 %37, label %79, label %83
38:
  store i1 1, ptr %7
  br label %40
39:
  store i1 0, ptr %7
  br label %40
40:
  %41 = load i1, ptr %7
  ret i1 %41
42:
  %43 = call ptr addrspace(1) @_bal_panic_construct(i64 8708), !dbg !74
  call void @_bal_panic(ptr addrspace(1) %43), !dbg !75
  unreachable
44:
  %45 = load ptr addrspace(1), ptr %a
  %46 = call i1 @_bal_function_is_closure(ptr addrspace(1) %45), !dbg !76
  %47 = call i1 @llvm.expect.i1(i1 %46, i1 0)
  br i1 %47, label %55, label %60
48:
  %49 = call ptr @_bal_function_alloc_uniform_args(i64 0), !dbg !79
  %50 = load ptr addrspace(1), ptr %a
  %51 = call i1 @_bal_function_is_closure(ptr addrspace(1) %50), !dbg !80
  %52 = call i1 @llvm.expect.i1(i1 %51, i1 0)
  br i1 %52, label %63, label %71
53:
  %54 = load i1, ptr %5
  br i1 %54, label %24, label %25
55:
  %56 = bitcast ptr %15 to ptr
  %57 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %56, i32 0, i32 3
  %58 = bitcast ptr %19 to ptr
  %59 = call i1 %58(ptr %57), !dbg !77
  store i1 %59, ptr %5
  br label %62
60:
  %61 = call i1 %19(), !dbg !78
  store i1 %61, ptr %5
  br label %62
62:
  br label %53
63:
  %64 = bitcast ptr %15 to ptr
  %65 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %64, i32 0, i32 3
  %66 = load ptr, ptr %20
  %67 = call ptr addrspace(1) %66(ptr %19, ptr %49, i64 0, i1 1, ptr %65), !dbg !81
  %68 = addrspacecast ptr addrspace(1) %67 to ptr
  %69 = ptrtoint ptr %68 to i64
  %70 = trunc i64 %69 to i1
  store i1 %70, ptr %5
  br label %78
71:
  %72 = addrspacecast ptr addrspace(1) null to ptr
  %73 = load ptr, ptr %20
  %74 = call ptr addrspace(1) %73(ptr %19, ptr %49, i64 0, i1 0, ptr %72), !dbg !82
  %75 = addrspacecast ptr addrspace(1) %74 to ptr
  %76 = ptrtoint ptr %75 to i64
  %77 = trunc i64 %76 to i1
  store i1 %77, ptr %5
  br label %78
78:
  br label %53
79:
  %80 = load ptr addrspace(1), ptr %b
  %81 = call i1 @_bal_function_is_closure(ptr addrspace(1) %80), !dbg !83
  %82 = call i1 @llvm.expect.i1(i1 %81, i1 0)
  br i1 %82, label %98, label %105
83:
  %84 = load i64, ptr %x
  %85 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %84), !dbg !86
  %86 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %85), !dbg !87
  %87 = load i64, ptr %y
  %88 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %87), !dbg !88
  %89 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %88), !dbg !89
  %90 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !90
  %91 = getelementptr inbounds ptr addrspace(1), ptr %90, i64 0
  store ptr addrspace(1) %86, ptr %91
  %92 = getelementptr inbounds ptr addrspace(1), ptr %90, i64 1
  store ptr addrspace(1) %89, ptr %92
  %93 = load ptr addrspace(1), ptr %b
  %94 = call i1 @_bal_function_is_closure(ptr addrspace(1) %93), !dbg !91
  %95 = call i1 @llvm.expect.i1(i1 %94, i1 0)
  br i1 %95, label %110, label %118
96:
  %97 = load i1, ptr %6
  br i1 %97, label %38, label %39
98:
  %99 = bitcast ptr %29 to ptr
  %100 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %99, i32 0, i32 3
  %101 = load i64, ptr %x
  %102 = load i64, ptr %y
  %103 = bitcast ptr %33 to ptr
  %104 = call i1 %103(ptr %100, i64 %101, i64 %102), !dbg !84
  store i1 %104, ptr %6
  br label %109
105:
  %106 = load i64, ptr %x
  %107 = load i64, ptr %y
  %108 = call i1 %33(i64 %106, i64 %107), !dbg !85
  store i1 %108, ptr %6
  br label %109
109:
  br label %96
110:
  %111 = bitcast ptr %29 to ptr
  %112 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %111, i32 0, i32 3
  %113 = load ptr, ptr %34
  %114 = call ptr addrspace(1) %113(ptr %33, ptr %90, i64 2, i1 1, ptr %112), !dbg !92
  %115 = addrspacecast ptr addrspace(1) %114 to ptr
  %116 = ptrtoint ptr %115 to i64
  %117 = trunc i64 %116 to i1
  store i1 %117, ptr %6
  br label %125
118:
  %119 = addrspacecast ptr addrspace(1) null to ptr
  %120 = load ptr, ptr %34
  %121 = call ptr addrspace(1) %120(ptr %33, ptr %90, i64 2, i1 0, ptr %119), !dbg !93
  %122 = addrspacecast ptr addrspace(1) %121 to ptr
  %123 = ptrtoint ptr %122 to i64
  %124 = trunc i64 %123 to i1
  store i1 %124, ptr %6
  br label %125
125:
  br label %96
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 22, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"notFoo", linkageName:"_B_notFoo", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 30, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"FB", linkageName:"_B_FB", scope: !1, file: !1, line: 34, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 5, column: 16, scope: !5)
!17 = !DILocation(line: 7, column: 16, scope: !5)
!18 = !DILocation(line: 7, column: 16, scope: !5)
!19 = !DILocation(line: 7, column: 16, scope: !5)
!20 = !DILocation(line: 7, column: 16, scope: !5)
!21 = !DILocation(line: 7, column: 16, scope: !5)
!22 = !DILocation(line: 7, column: 16, scope: !5)
!23 = !DILocation(line: 7, column: 16, scope: !5)
!24 = !DILocation(line: 8, column: 15, scope: !5)
!25 = !DILocation(line: 8, column: 4, scope: !5)
!26 = !DILocation(line: 11, column: 16, scope: !5)
!27 = !DILocation(line: 11, column: 16, scope: !5)
!28 = !DILocation(line: 11, column: 16, scope: !5)
!29 = !DILocation(line: 11, column: 16, scope: !5)
!30 = !DILocation(line: 11, column: 16, scope: !5)
!31 = !DILocation(line: 11, column: 16, scope: !5)
!32 = !DILocation(line: 11, column: 16, scope: !5)
!33 = !DILocation(line: 11, column: 16, scope: !5)
!34 = !DILocation(line: 11, column: 16, scope: !5)
!35 = !DILocation(line: 12, column: 15, scope: !5)
!36 = !DILocation(line: 12, column: 4, scope: !5)
!37 = !DILocation(line: 13, column: 15, scope: !5)
!38 = !DILocation(line: 13, column: 15, scope: !5)
!39 = !DILocation(line: 13, column: 15, scope: !5)
!40 = !DILocation(line: 13, column: 15, scope: !5)
!41 = !DILocation(line: 13, column: 15, scope: !5)
!42 = !DILocation(line: 13, column: 15, scope: !5)
!43 = !DILocation(line: 13, column: 15, scope: !5)
!44 = !DILocation(line: 13, column: 15, scope: !5)
!45 = !DILocation(line: 13, column: 15, scope: !5)
!46 = !DILocation(line: 13, column: 15, scope: !5)
!47 = !DILocation(line: 13, column: 4, scope: !5)
!48 = !DILocation(line: 14, column: 15, scope: !5)
!49 = !DILocation(line: 14, column: 15, scope: !5)
!50 = !DILocation(line: 14, column: 4, scope: !5)
!51 = !DILocation(line: 15, column: 15, scope: !5)
!52 = !DILocation(line: 15, column: 15, scope: !5)
!53 = !DILocation(line: 15, column: 4, scope: !5)
!54 = !DILocation(line: 16, column: 15, scope: !5)
!55 = !DILocation(line: 16, column: 15, scope: !5)
!56 = !DILocation(line: 16, column: 4, scope: !5)
!57 = !DILocation(line: 19, column: 15, scope: !5)
!58 = !DILocation(line: 19, column: 15, scope: !5)
!59 = !DILocation(line: 19, column: 15, scope: !5)
!60 = !DILocation(line: 19, column: 15, scope: !5)
!61 = !DILocation(line: 19, column: 15, scope: !5)
!62 = !DILocation(line: 19, column: 15, scope: !5)
!63 = !DILocation(line: 19, column: 15, scope: !5)
!64 = !DILocation(line: 19, column: 15, scope: !5)
!65 = !DILocation(line: 19, column: 15, scope: !5)
!66 = !DILocation(line: 19, column: 15, scope: !5)
!67 = !DILocation(line: 19, column: 4, scope: !5)
!68 = !DILocation(line: 0, column: 0, scope: !7)
!69 = !DILocation(line: 22, column: 9, scope: !7)
!70 = !DILocation(line: 0, column: 0, scope: !9)
!71 = !DILocation(line: 26, column: 9, scope: !9)
!72 = !DILocation(line: 0, column: 0, scope: !11)
!73 = !DILocation(line: 30, column: 9, scope: !11)
!74 = !DILocation(line: 0, column: 0, scope: !13)
!75 = !DILocation(line: 34, column: 9, scope: !13)
!76 = !DILocation(line: 35, column: 11, scope: !13)
!77 = !DILocation(line: 35, column: 11, scope: !13)
!78 = !DILocation(line: 35, column: 11, scope: !13)
!79 = !DILocation(line: 35, column: 11, scope: !13)
!80 = !DILocation(line: 35, column: 11, scope: !13)
!81 = !DILocation(line: 35, column: 11, scope: !13)
!82 = !DILocation(line: 35, column: 11, scope: !13)
!83 = !DILocation(line: 35, column: 18, scope: !13)
!84 = !DILocation(line: 35, column: 18, scope: !13)
!85 = !DILocation(line: 35, column: 18, scope: !13)
!86 = !DILocation(line: 35, column: 18, scope: !13)
!87 = !DILocation(line: 35, column: 18, scope: !13)
!88 = !DILocation(line: 35, column: 18, scope: !13)
!89 = !DILocation(line: 35, column: 18, scope: !13)
!90 = !DILocation(line: 35, column: 18, scope: !13)
!91 = !DILocation(line: 35, column: 18, scope: !13)
!92 = !DILocation(line: 35, column: 18, scope: !13)
!93 = !DILocation(line: 35, column: 18, scope: !13)
