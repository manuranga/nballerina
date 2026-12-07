@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_foo}, align 8
@_Bt04root0 = external constant {i32, i32, [0 x ptr]}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_bar}, align 8
@_Bi04root3 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_fooBar}, align 8
@_Bt04root3 = external constant {i32, i32, [0 x ptr]}
@_Bt04root4 = external constant {i32, i32, [0 x ptr]}
@_Bi04root5 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %x = alloca ptr addrspace(1)
  %x.1 = alloca ptr addrspace(1)
  %x.2 = alloca ptr addrspace(1)
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %x.3 = alloca ptr addrspace(1)
  %x.4 = alloca ptr addrspace(1)
  %x.5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %x.6 = alloca ptr addrspace(1)
  %x.7 = alloca ptr addrspace(1)
  %x.8 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i64
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca i64
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca i64
  %25 = alloca ptr addrspace(1)
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca i64
  %29 = alloca ptr addrspace(1)
  %30 = alloca ptr addrspace(1)
  %31 = alloca ptr addrspace(1)
  %32 = alloca ptr addrspace(1)
  %33 = alloca ptr addrspace(1)
  %34 = alloca ptr addrspace(1)
  %35 = alloca ptr addrspace(1)
  %36 = alloca i64
  %37 = alloca ptr addrspace(1)
  %38 = alloca ptr addrspace(1)
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %x.9 = alloca ptr addrspace(1)
  %x.10 = alloca ptr addrspace(1)
  %41 = alloca i8
  %42 = load ptr, ptr @_bal_stack_guard
  %43 = icmp ult ptr %41, %42
  br i1 %43, label %205, label %44
44:
  %45 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !15
  store ptr addrspace(1) %45, ptr %x
  %46 = load ptr addrspace(1), ptr %x
  %47 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %46), !dbg !16
  br i1 %47, label %48, label %62
48:
  %49 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %49, ptr %x.1
  %50 = load ptr addrspace(1), ptr %x.1
  %51 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %50, i64 72057594037927928)
  %52 = addrspacecast ptr addrspace(1) %51 to ptr
  %53 = bitcast ptr %52 to ptr
  %54 = getelementptr inbounds {ptr, ptr}, ptr %53, i32 0, i32 0
  %55 = load ptr, ptr %54
  %56 = getelementptr inbounds {ptr, ptr}, ptr %53, i32 0, i32 1
  %57 = load ptr, ptr %56
  %58 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %55, i32 0, i32 1
  %59 = load ptr addrspace(1), ptr %x.1
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 4)
  %61 = icmp ne ptr addrspace(1) %60, null
  br i1 %61, label %207, label %211
62:
  %63 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %63, ptr %x.2
  %64 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !17
  %65 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 3
  %66 = load ptr addrspace(1), ptr addrspace(1) %65, align 8
  %67 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %68 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %67, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187965425676901), ptr addrspace(1) %68
  %69 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %64, i64 0, i32 1
  store i64 1, ptr addrspace(1) %69
  %70 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %71 = getelementptr i8, ptr addrspace(1) %70, i64 864691128455135236
  store ptr addrspace(1) %71, ptr %4
  %72 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %72), !dbg !18
  store ptr addrspace(1) null, ptr %5
  br label %73
73:
  %74 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %74, ptr %x.3
  %75 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !32
  store ptr addrspace(1) %75, ptr %x
  %76 = load ptr addrspace(1), ptr %x
  %77 = call i1 @_bal_type_contains(ptr @_Bt04root0, ptr addrspace(1) %76), !dbg !33
  br i1 %77, label %78, label %89
78:
  %79 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %79, ptr %x.4
  %80 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !47
  %81 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %80, i64 0, i32 3
  %82 = load ptr addrspace(1), ptr addrspace(1) %81, align 8
  %83 = bitcast ptr addrspace(1) %82 to ptr addrspace(1)
  %84 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %83, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187965425676901), ptr addrspace(1) %84
  %85 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %80, i64 0, i32 1
  store i64 1, ptr addrspace(1) %85
  %86 = bitcast ptr addrspace(1) %80 to ptr addrspace(1)
  %87 = getelementptr i8, ptr addrspace(1) %86, i64 864691128455135236
  store ptr addrspace(1) %87, ptr %6
  %88 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %88), !dbg !48
  store ptr addrspace(1) null, ptr %7
  br label %133
89:
  %90 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %90, ptr %x.5
  %91 = load ptr addrspace(1), ptr %x.5
  %92 = addrspacecast ptr addrspace(1) %91 to ptr
  %93 = ptrtoint ptr %92 to i64
  %94 = and i64 %93, 2233785415175766016
  %95 = icmp eq i64 %94, 648518346341351424
  br i1 %95, label %96, label %121
96:
  %97 = load ptr addrspace(1), ptr %x.5
  store ptr addrspace(1) %97, ptr %8
  %98 = load ptr addrspace(1), ptr %8
  %99 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %98, i64 72057594037927928)
  %100 = addrspacecast ptr addrspace(1) %99 to ptr
  %101 = bitcast ptr %100 to ptr
  %102 = getelementptr inbounds {ptr, ptr}, ptr %101, i32 0, i32 0
  %103 = load ptr, ptr %102
  %104 = getelementptr inbounds {ptr, ptr}, ptr %101, i32 0, i32 1
  %105 = load ptr, ptr %104
  %106 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %103, i32 0, i32 1
  %107 = and i64 72057594037927935, 5
  %108 = or i64 2449958197289549824, %107
  %109 = getelementptr i8, ptr addrspace(1) null, i64 %108
  %110 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %109), !dbg !36
  %111 = and i64 72057594037927935, 6
  %112 = or i64 2449958197289549824, %111
  %113 = getelementptr i8, ptr addrspace(1) null, i64 %112
  %114 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %113), !dbg !37
  %115 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !38
  %116 = getelementptr inbounds ptr addrspace(1), ptr %115, i64 0
  store ptr addrspace(1) %110, ptr %116
  %117 = getelementptr inbounds ptr addrspace(1), ptr %115, i64 1
  store ptr addrspace(1) %114, ptr %117
  %118 = load ptr addrspace(1), ptr %8
  %119 = call i1 @_bal_function_is_closure(ptr addrspace(1) %118), !dbg !39
  %120 = call i1 @llvm.expect.i1(i1 %119, i1 0)
  br i1 %120, label %253, label %259
121:
  %122 = load ptr addrspace(1), ptr %x.5
  store ptr addrspace(1) %122, ptr %9
  %123 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !34
  %124 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %123, i64 0, i32 3
  %125 = load ptr addrspace(1), ptr addrspace(1) %124, align 8
  %126 = bitcast ptr addrspace(1) %125 to ptr addrspace(1)
  %127 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %126, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187965425676901), ptr addrspace(1) %127
  %128 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %123, i64 0, i32 1
  store i64 1, ptr addrspace(1) %128
  %129 = bitcast ptr addrspace(1) %123 to ptr addrspace(1)
  %130 = getelementptr i8, ptr addrspace(1) %129, i64 864691128455135236
  store ptr addrspace(1) %130, ptr %13
  %131 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %131), !dbg !35
  store ptr addrspace(1) null, ptr %14
  br label %132
132:
  br label %133
133:
  %134 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %134, ptr %x.6
  %135 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !49
  store ptr addrspace(1) %135, ptr %x
  %136 = load ptr addrspace(1), ptr %x
  %137 = call i1 @_bal_type_contains(ptr @_Bt04root3, ptr addrspace(1) %136), !dbg !50
  br i1 %137, label %138, label %155
138:
  %139 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %139, ptr %x.7
  %140 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 0), !dbg !59
  %141 = bitcast ptr addrspace(1) %140 to ptr addrspace(1)
  %142 = getelementptr i8, ptr addrspace(1) %141, i64 864691128455135236
  store ptr addrspace(1) %142, ptr %15
  %143 = load ptr addrspace(1), ptr %x.7
  %144 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %143, i64 72057594037927928)
  %145 = addrspacecast ptr addrspace(1) %144 to ptr
  %146 = bitcast ptr %145 to ptr
  %147 = getelementptr inbounds {ptr, ptr}, ptr %146, i32 0, i32 0
  %148 = load ptr, ptr %147
  %149 = getelementptr inbounds {ptr, ptr}, ptr %146, i32 0, i32 1
  %150 = load ptr, ptr %149
  %151 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %148, i32 0, i32 1
  %152 = load ptr addrspace(1), ptr %x.7
  %153 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %152, i64 4)
  %154 = icmp ne ptr addrspace(1) %153, null
  br i1 %154, label %276, label %280
155:
  %156 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %156, ptr %x.8
  %157 = load ptr addrspace(1), ptr %x.8
  %158 = call i1 @_bal_type_contains(ptr @_Bt04root4, ptr addrspace(1) %157), !dbg !51
  br i1 %158, label %159, label %170
159:
  %160 = load ptr addrspace(1), ptr %x.8
  store ptr addrspace(1) %160, ptr %31
  %161 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !57
  %162 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %161, i64 0, i32 3
  %163 = load ptr addrspace(1), ptr addrspace(1) %162, align 8
  %164 = bitcast ptr addrspace(1) %163 to ptr addrspace(1)
  %165 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %164, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187965425676901), ptr addrspace(1) %165
  %166 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %161, i64 0, i32 1
  store i64 1, ptr addrspace(1) %166
  %167 = bitcast ptr addrspace(1) %161 to ptr addrspace(1)
  %168 = getelementptr i8, ptr addrspace(1) %167, i64 864691128455135236
  store ptr addrspace(1) %168, ptr %33
  %169 = load ptr addrspace(1), ptr %33
  call void @_Bb02ioprintln(ptr addrspace(1) %169), !dbg !58
  store ptr addrspace(1) null, ptr %34
  br label %201
170:
  %171 = load ptr addrspace(1), ptr %x.8
  store ptr addrspace(1) %171, ptr %32
  %172 = load ptr addrspace(1), ptr %32
  %173 = addrspacecast ptr addrspace(1) %172 to ptr
  %174 = ptrtoint ptr %173 to i64
  %175 = and i64 %174, 2233785415175766016
  %176 = icmp eq i64 %175, 648518346341351424
  br i1 %176, label %177, label %188
177:
  %178 = load ptr addrspace(1), ptr %32
  store ptr addrspace(1) %178, ptr %35
  %179 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !55
  %180 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %179, i64 0, i32 3
  %181 = load ptr addrspace(1), ptr addrspace(1) %180, align 8
  %182 = bitcast ptr addrspace(1) %181 to ptr addrspace(1)
  %183 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %182, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187965425676901), ptr addrspace(1) %183
  %184 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %179, i64 0, i32 1
  store i64 1, ptr addrspace(1) %184
  %185 = bitcast ptr addrspace(1) %179 to ptr addrspace(1)
  %186 = getelementptr i8, ptr addrspace(1) %185, i64 864691128455135236
  store ptr addrspace(1) %186, ptr %37
  %187 = load ptr addrspace(1), ptr %37
  call void @_Bb02ioprintln(ptr addrspace(1) %187), !dbg !56
  store ptr addrspace(1) null, ptr %38
  br label %200
188:
  %189 = load ptr addrspace(1), ptr %32
  %190 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %189), !dbg !52
  store i64 %190, ptr %36
  %191 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !53
  %192 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %191, i64 0, i32 3
  %193 = load ptr addrspace(1), ptr addrspace(1) %192, align 8
  %194 = bitcast ptr addrspace(1) %193 to ptr addrspace(1)
  %195 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %194, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187965425676901), ptr addrspace(1) %195
  %196 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %191, i64 0, i32 1
  store i64 1, ptr addrspace(1) %196
  %197 = bitcast ptr addrspace(1) %191 to ptr addrspace(1)
  %198 = getelementptr i8, ptr addrspace(1) %197, i64 864691128455135236
  store ptr addrspace(1) %198, ptr %39
  %199 = load ptr addrspace(1), ptr %39
  call void @_Bb02ioprintln(ptr addrspace(1) %199), !dbg !54
  store ptr addrspace(1) null, ptr %40
  br label %200
200:
  br label %201
201:
  %202 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %202, ptr %x.9
  br label %203
203:
  %204 = load ptr addrspace(1), ptr %x
  store ptr addrspace(1) %204, ptr %x.10
  ret void
205:
  %206 = call ptr addrspace(1) @_bal_panic_construct(i64 1540), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %206), !dbg !14
  unreachable
207:
  %208 = load ptr addrspace(1), ptr %x.1
  %209 = call i1 @_bal_function_is_closure(ptr addrspace(1) %208), !dbg !19
  %210 = call i1 @llvm.expect.i1(i1 %209, i1 0)
  br i1 %210, label %233, label %238
211:
  %212 = and i64 72057594037927935, 1
  %213 = or i64 2449958197289549824, %212
  %214 = getelementptr i8, ptr addrspace(1) null, i64 %213
  %215 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %214), !dbg !22
  %216 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !23
  %217 = getelementptr inbounds ptr addrspace(1), ptr %216, i64 0
  store ptr addrspace(1) %215, ptr %217
  %218 = load ptr addrspace(1), ptr %x.1
  %219 = call i1 @_bal_function_is_closure(ptr addrspace(1) %218), !dbg !24
  %220 = call i1 @llvm.expect.i1(i1 %219, i1 0)
  br i1 %220, label %241, label %247
221:
  %222 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %223 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 3
  %224 = load ptr addrspace(1), ptr addrspace(1) %223, align 8
  %225 = bitcast ptr addrspace(1) %224 to ptr addrspace(1)
  %226 = load i64, ptr %1
  %227 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %226), !dbg !30
  %228 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %225, i64 0, i64 0
  store ptr addrspace(1) %227, ptr addrspace(1) %228
  %229 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 1
  store i64 1, ptr addrspace(1) %229
  %230 = bitcast ptr addrspace(1) %222 to ptr addrspace(1)
  %231 = getelementptr i8, ptr addrspace(1) %230, i64 864691128455135236
  store ptr addrspace(1) %231, ptr %2
  %232 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %232), !dbg !31
  store ptr addrspace(1) null, ptr %3
  br label %73
233:
  %234 = bitcast ptr %53 to ptr
  %235 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %234, i32 0, i32 3
  %236 = bitcast ptr %57 to ptr
  %237 = call i64 %236(ptr %235, i64 1), !dbg !20
  store i64 %237, ptr %1
  br label %240
238:
  %239 = call i64 %57(i64 1), !dbg !21
  store i64 %239, ptr %1
  br label %240
240:
  br label %221
241:
  %242 = bitcast ptr %53 to ptr
  %243 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %242, i32 0, i32 3
  %244 = load ptr, ptr %58
  %245 = call ptr addrspace(1) %244(ptr %57, ptr %216, i64 1, i1 1, ptr %243), !dbg !25
  %246 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %245), !dbg !26
  store i64 %246, ptr %1
  br label %252
247:
  %248 = addrspacecast ptr addrspace(1) null to ptr
  %249 = load ptr, ptr %58
  %250 = call ptr addrspace(1) %249(ptr %57, ptr %216, i64 1, i1 0, ptr %248), !dbg !27
  %251 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %250), !dbg !28
  store i64 %251, ptr %1
  br label %252
252:
  br label %221
253:
  %254 = bitcast ptr %101 to ptr
  %255 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %254, i32 0, i32 3
  %256 = load ptr, ptr %106
  %257 = call ptr addrspace(1) %256(ptr %105, ptr %115, i64 2, i1 1, ptr %255), !dbg !40
  %258 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %257), !dbg !41
  store i64 %258, ptr %10
  br label %264
259:
  %260 = addrspacecast ptr addrspace(1) null to ptr
  %261 = load ptr, ptr %106
  %262 = call ptr addrspace(1) %261(ptr %105, ptr %115, i64 2, i1 0, ptr %260), !dbg !42
  %263 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %262), !dbg !43
  store i64 %263, ptr %10
  br label %264
264:
  %265 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !44
  %266 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %265, i64 0, i32 3
  %267 = load ptr addrspace(1), ptr addrspace(1) %266, align 8
  %268 = bitcast ptr addrspace(1) %267 to ptr addrspace(1)
  %269 = load i64, ptr %10
  %270 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %269), !dbg !45
  %271 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %268, i64 0, i64 0
  store ptr addrspace(1) %270, ptr addrspace(1) %271
  %272 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %265, i64 0, i32 1
  store i64 1, ptr addrspace(1) %272
  %273 = bitcast ptr addrspace(1) %265 to ptr addrspace(1)
  %274 = getelementptr i8, ptr addrspace(1) %273, i64 864691128455135236
  store ptr addrspace(1) %274, ptr %11
  %275 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %275), !dbg !46
  store ptr addrspace(1) null, ptr %12
  br label %132
276:
  %277 = load ptr addrspace(1), ptr %x.7
  %278 = call i1 @_bal_function_is_closure(ptr addrspace(1) %277), !dbg !60
  %279 = call i1 @llvm.expect.i1(i1 %278, i1 0)
  br i1 %279, label %328, label %334
280:
  %281 = and i64 72057594037927935, 1
  %282 = or i64 2449958197289549824, %281
  %283 = getelementptr i8, ptr addrspace(1) null, i64 %282
  %284 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %283), !dbg !63
  %285 = load ptr addrspace(1), ptr %15
  %286 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %285, i64 72057594037927928)
  %287 = bitcast ptr addrspace(1) %286 to ptr addrspace(1)
  %288 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %287, i32 0, i32 1
  %289 = load i64, ptr addrspace(1) %288
  %290 = add i64 1, %289
  %291 = call ptr @_bal_function_alloc_uniform_args(i64 %290), !dbg !64
  %292 = getelementptr inbounds ptr addrspace(1), ptr %291, i64 0
  store ptr addrspace(1) %284, ptr %292
  call void @_bal_function_add_to_uniform_args(ptr %291, ptr addrspace(1) %287, i64 1), !dbg !65
  %293 = load ptr addrspace(1), ptr %x.7
  %294 = call i1 @_bal_function_is_closure(ptr addrspace(1) %293), !dbg !66
  %295 = call i1 @llvm.expect.i1(i1 %294, i1 0)
  br i1 %295, label %338, label %344
296:
  %297 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !71
  %298 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %297, i64 0, i32 3
  %299 = load ptr addrspace(1), ptr addrspace(1) %298, align 8
  %300 = bitcast ptr addrspace(1) %299 to ptr addrspace(1)
  %301 = load i64, ptr %16
  %302 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %301), !dbg !72
  %303 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %300, i64 0, i64 0
  store ptr addrspace(1) %302, ptr addrspace(1) %303
  %304 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %297, i64 0, i32 1
  store i64 1, ptr addrspace(1) %304
  %305 = bitcast ptr addrspace(1) %297 to ptr addrspace(1)
  %306 = getelementptr i8, ptr addrspace(1) %305, i64 864691128455135236
  store ptr addrspace(1) %306, ptr %17
  %307 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %307), !dbg !73
  store ptr addrspace(1) null, ptr %18
  %308 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !74
  %309 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %308, i64 0, i32 3
  %310 = load ptr addrspace(1), ptr addrspace(1) %309, align 8
  %311 = bitcast ptr addrspace(1) %310 to ptr addrspace(1)
  %312 = getelementptr inbounds [0 x i64], ptr addrspace(1) %311, i64 0, i64 0
  store i64 2, ptr addrspace(1) %312
  %313 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %308, i64 0, i32 1
  store i64 1, ptr addrspace(1) %313
  %314 = bitcast ptr addrspace(1) %308 to ptr addrspace(1)
  %315 = getelementptr i8, ptr addrspace(1) %314, i64 864691128455135236
  store ptr addrspace(1) %315, ptr %19
  %316 = load ptr addrspace(1), ptr %x.7
  %317 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %316, i64 72057594037927928)
  %318 = addrspacecast ptr addrspace(1) %317 to ptr
  %319 = bitcast ptr %318 to ptr
  %320 = getelementptr inbounds {ptr, ptr}, ptr %319, i32 0, i32 0
  %321 = load ptr, ptr %320
  %322 = getelementptr inbounds {ptr, ptr}, ptr %319, i32 0, i32 1
  %323 = load ptr, ptr %322
  %324 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %321, i32 0, i32 1
  %325 = load ptr addrspace(1), ptr %x.7
  %326 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %325, i64 4)
  %327 = icmp ne ptr addrspace(1) %326, null
  br i1 %327, label %350, label %354
328:
  %329 = bitcast ptr %146 to ptr
  %330 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %329, i32 0, i32 3
  %331 = load ptr addrspace(1), ptr %15
  %332 = bitcast ptr %150 to ptr
  %333 = call i64 %332(ptr %330, i64 1, ptr addrspace(1) %331), !dbg !61
  store i64 %333, ptr %16
  br label %337
334:
  %335 = load ptr addrspace(1), ptr %15
  %336 = call i64 %150(i64 1, ptr addrspace(1) %335), !dbg !62
  store i64 %336, ptr %16
  br label %337
337:
  br label %296
338:
  %339 = bitcast ptr %146 to ptr
  %340 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %339, i32 0, i32 3
  %341 = load ptr, ptr %151
  %342 = call ptr addrspace(1) %341(ptr %150, ptr %291, i64 %290, i1 1, ptr %340), !dbg !67
  %343 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %342), !dbg !68
  store i64 %343, ptr %16
  br label %349
344:
  %345 = addrspacecast ptr addrspace(1) null to ptr
  %346 = load ptr, ptr %151
  %347 = call ptr addrspace(1) %346(ptr %150, ptr %291, i64 %290, i1 0, ptr %345), !dbg !69
  %348 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %347), !dbg !70
  store i64 %348, ptr %16
  br label %349
349:
  br label %296
350:
  %351 = load ptr addrspace(1), ptr %x.7
  %352 = call i1 @_bal_function_is_closure(ptr addrspace(1) %351), !dbg !75
  %353 = call i1 @llvm.expect.i1(i1 %352, i1 0)
  br i1 %353, label %403, label %409
354:
  %355 = and i64 72057594037927935, 1
  %356 = or i64 2449958197289549824, %355
  %357 = getelementptr i8, ptr addrspace(1) null, i64 %356
  %358 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %357), !dbg !78
  %359 = load ptr addrspace(1), ptr %19
  %360 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %359, i64 72057594037927928)
  %361 = bitcast ptr addrspace(1) %360 to ptr addrspace(1)
  %362 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %361, i32 0, i32 1
  %363 = load i64, ptr addrspace(1) %362
  %364 = add i64 1, %363
  %365 = call ptr @_bal_function_alloc_uniform_args(i64 %364), !dbg !79
  %366 = getelementptr inbounds ptr addrspace(1), ptr %365, i64 0
  store ptr addrspace(1) %358, ptr %366
  call void @_bal_function_add_to_uniform_args(ptr %365, ptr addrspace(1) %361, i64 1), !dbg !80
  %367 = load ptr addrspace(1), ptr %x.7
  %368 = call i1 @_bal_function_is_closure(ptr addrspace(1) %367), !dbg !81
  %369 = call i1 @llvm.expect.i1(i1 %368, i1 0)
  br i1 %369, label %413, label %419
370:
  %371 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !86
  %372 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %371, i64 0, i32 3
  %373 = load ptr addrspace(1), ptr addrspace(1) %372, align 8
  %374 = bitcast ptr addrspace(1) %373 to ptr addrspace(1)
  %375 = load i64, ptr %20
  %376 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %375), !dbg !87
  %377 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %374, i64 0, i64 0
  store ptr addrspace(1) %376, ptr addrspace(1) %377
  %378 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %371, i64 0, i32 1
  store i64 1, ptr addrspace(1) %378
  %379 = bitcast ptr addrspace(1) %371 to ptr addrspace(1)
  %380 = getelementptr i8, ptr addrspace(1) %379, i64 864691128455135236
  store ptr addrspace(1) %380, ptr %21
  %381 = load ptr addrspace(1), ptr %21
  call void @_Bb02ioprintln(ptr addrspace(1) %381), !dbg !88
  store ptr addrspace(1) null, ptr %22
  %382 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 2), !dbg !89
  %383 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %382, i64 0, i32 3
  %384 = load ptr addrspace(1), ptr addrspace(1) %383, align 8
  %385 = bitcast ptr addrspace(1) %384 to ptr addrspace(1)
  %386 = getelementptr inbounds [0 x i64], ptr addrspace(1) %385, i64 0, i64 0
  store i64 2, ptr addrspace(1) %386
  %387 = getelementptr inbounds [0 x i64], ptr addrspace(1) %385, i64 0, i64 1
  store i64 3, ptr addrspace(1) %387
  %388 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %382, i64 0, i32 1
  store i64 2, ptr addrspace(1) %388
  %389 = bitcast ptr addrspace(1) %382 to ptr addrspace(1)
  %390 = getelementptr i8, ptr addrspace(1) %389, i64 864691128455135236
  store ptr addrspace(1) %390, ptr %23
  %391 = load ptr addrspace(1), ptr %x.7
  %392 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %391, i64 72057594037927928)
  %393 = addrspacecast ptr addrspace(1) %392 to ptr
  %394 = bitcast ptr %393 to ptr
  %395 = getelementptr inbounds {ptr, ptr}, ptr %394, i32 0, i32 0
  %396 = load ptr, ptr %395
  %397 = getelementptr inbounds {ptr, ptr}, ptr %394, i32 0, i32 1
  %398 = load ptr, ptr %397
  %399 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %396, i32 0, i32 1
  %400 = load ptr addrspace(1), ptr %x.7
  %401 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %400, i64 4)
  %402 = icmp ne ptr addrspace(1) %401, null
  br i1 %402, label %425, label %429
403:
  %404 = bitcast ptr %319 to ptr
  %405 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %404, i32 0, i32 3
  %406 = load ptr addrspace(1), ptr %19
  %407 = bitcast ptr %323 to ptr
  %408 = call i64 %407(ptr %405, i64 1, ptr addrspace(1) %406), !dbg !76
  store i64 %408, ptr %20
  br label %412
409:
  %410 = load ptr addrspace(1), ptr %19
  %411 = call i64 %323(i64 1, ptr addrspace(1) %410), !dbg !77
  store i64 %411, ptr %20
  br label %412
412:
  br label %370
413:
  %414 = bitcast ptr %319 to ptr
  %415 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %414, i32 0, i32 3
  %416 = load ptr, ptr %324
  %417 = call ptr addrspace(1) %416(ptr %323, ptr %365, i64 %364, i1 1, ptr %415), !dbg !82
  %418 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %417), !dbg !83
  store i64 %418, ptr %20
  br label %424
419:
  %420 = addrspacecast ptr addrspace(1) null to ptr
  %421 = load ptr, ptr %324
  %422 = call ptr addrspace(1) %421(ptr %323, ptr %365, i64 %364, i1 0, ptr %420), !dbg !84
  %423 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %422), !dbg !85
  store i64 %423, ptr %20
  br label %424
424:
  br label %370
425:
  %426 = load ptr addrspace(1), ptr %x.7
  %427 = call i1 @_bal_function_is_closure(ptr addrspace(1) %426), !dbg !90
  %428 = call i1 @llvm.expect.i1(i1 %427, i1 0)
  br i1 %428, label %479, label %485
429:
  %430 = and i64 72057594037927935, 1
  %431 = or i64 2449958197289549824, %430
  %432 = getelementptr i8, ptr addrspace(1) null, i64 %431
  %433 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %432), !dbg !93
  %434 = load ptr addrspace(1), ptr %23
  %435 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %434, i64 72057594037927928)
  %436 = bitcast ptr addrspace(1) %435 to ptr addrspace(1)
  %437 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %436, i32 0, i32 1
  %438 = load i64, ptr addrspace(1) %437
  %439 = add i64 1, %438
  %440 = call ptr @_bal_function_alloc_uniform_args(i64 %439), !dbg !94
  %441 = getelementptr inbounds ptr addrspace(1), ptr %440, i64 0
  store ptr addrspace(1) %433, ptr %441
  call void @_bal_function_add_to_uniform_args(ptr %440, ptr addrspace(1) %436, i64 1), !dbg !95
  %442 = load ptr addrspace(1), ptr %x.7
  %443 = call i1 @_bal_function_is_closure(ptr addrspace(1) %442), !dbg !96
  %444 = call i1 @llvm.expect.i1(i1 %443, i1 0)
  br i1 %444, label %489, label %495
445:
  %446 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !101
  %447 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %446, i64 0, i32 3
  %448 = load ptr addrspace(1), ptr addrspace(1) %447, align 8
  %449 = bitcast ptr addrspace(1) %448 to ptr addrspace(1)
  %450 = load i64, ptr %24
  %451 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %450), !dbg !102
  %452 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %449, i64 0, i64 0
  store ptr addrspace(1) %451, ptr addrspace(1) %452
  %453 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %446, i64 0, i32 1
  store i64 1, ptr addrspace(1) %453
  %454 = bitcast ptr addrspace(1) %446 to ptr addrspace(1)
  %455 = getelementptr i8, ptr addrspace(1) %454, i64 864691128455135236
  store ptr addrspace(1) %455, ptr %25
  %456 = load ptr addrspace(1), ptr %25
  call void @_Bb02ioprintln(ptr addrspace(1) %456), !dbg !103
  store ptr addrspace(1) null, ptr %26
  %457 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 3), !dbg !104
  %458 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %457, i64 0, i32 3
  %459 = load ptr addrspace(1), ptr addrspace(1) %458, align 8
  %460 = bitcast ptr addrspace(1) %459 to ptr addrspace(1)
  %461 = getelementptr inbounds [0 x i64], ptr addrspace(1) %460, i64 0, i64 0
  store i64 2, ptr addrspace(1) %461
  %462 = getelementptr inbounds [0 x i64], ptr addrspace(1) %460, i64 0, i64 1
  store i64 3, ptr addrspace(1) %462
  %463 = getelementptr inbounds [0 x i64], ptr addrspace(1) %460, i64 0, i64 2
  store i64 4, ptr addrspace(1) %463
  %464 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %457, i64 0, i32 1
  store i64 3, ptr addrspace(1) %464
  %465 = bitcast ptr addrspace(1) %457 to ptr addrspace(1)
  %466 = getelementptr i8, ptr addrspace(1) %465, i64 864691128455135236
  store ptr addrspace(1) %466, ptr %27
  %467 = load ptr addrspace(1), ptr %x.7
  %468 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %467, i64 72057594037927928)
  %469 = addrspacecast ptr addrspace(1) %468 to ptr
  %470 = bitcast ptr %469 to ptr
  %471 = getelementptr inbounds {ptr, ptr}, ptr %470, i32 0, i32 0
  %472 = load ptr, ptr %471
  %473 = getelementptr inbounds {ptr, ptr}, ptr %470, i32 0, i32 1
  %474 = load ptr, ptr %473
  %475 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %472, i32 0, i32 1
  %476 = load ptr addrspace(1), ptr %x.7
  %477 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %476, i64 4)
  %478 = icmp ne ptr addrspace(1) %477, null
  br i1 %478, label %501, label %505
479:
  %480 = bitcast ptr %394 to ptr
  %481 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %480, i32 0, i32 3
  %482 = load ptr addrspace(1), ptr %23
  %483 = bitcast ptr %398 to ptr
  %484 = call i64 %483(ptr %481, i64 1, ptr addrspace(1) %482), !dbg !91
  store i64 %484, ptr %24
  br label %488
485:
  %486 = load ptr addrspace(1), ptr %23
  %487 = call i64 %398(i64 1, ptr addrspace(1) %486), !dbg !92
  store i64 %487, ptr %24
  br label %488
488:
  br label %445
489:
  %490 = bitcast ptr %394 to ptr
  %491 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %490, i32 0, i32 3
  %492 = load ptr, ptr %399
  %493 = call ptr addrspace(1) %492(ptr %398, ptr %440, i64 %439, i1 1, ptr %491), !dbg !97
  %494 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %493), !dbg !98
  store i64 %494, ptr %24
  br label %500
495:
  %496 = addrspacecast ptr addrspace(1) null to ptr
  %497 = load ptr, ptr %399
  %498 = call ptr addrspace(1) %497(ptr %398, ptr %440, i64 %439, i1 0, ptr %496), !dbg !99
  %499 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %498), !dbg !100
  store i64 %499, ptr %24
  br label %500
500:
  br label %445
501:
  %502 = load ptr addrspace(1), ptr %x.7
  %503 = call i1 @_bal_function_is_closure(ptr addrspace(1) %502), !dbg !105
  %504 = call i1 @llvm.expect.i1(i1 %503, i1 0)
  br i1 %504, label %533, label %539
505:
  %506 = and i64 72057594037927935, 1
  %507 = or i64 2449958197289549824, %506
  %508 = getelementptr i8, ptr addrspace(1) null, i64 %507
  %509 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %508), !dbg !108
  %510 = load ptr addrspace(1), ptr %27
  %511 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %510, i64 72057594037927928)
  %512 = bitcast ptr addrspace(1) %511 to ptr addrspace(1)
  %513 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %512, i32 0, i32 1
  %514 = load i64, ptr addrspace(1) %513
  %515 = add i64 1, %514
  %516 = call ptr @_bal_function_alloc_uniform_args(i64 %515), !dbg !109
  %517 = getelementptr inbounds ptr addrspace(1), ptr %516, i64 0
  store ptr addrspace(1) %509, ptr %517
  call void @_bal_function_add_to_uniform_args(ptr %516, ptr addrspace(1) %512, i64 1), !dbg !110
  %518 = load ptr addrspace(1), ptr %x.7
  %519 = call i1 @_bal_function_is_closure(ptr addrspace(1) %518), !dbg !111
  %520 = call i1 @llvm.expect.i1(i1 %519, i1 0)
  br i1 %520, label %543, label %549
521:
  %522 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !116
  %523 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %522, i64 0, i32 3
  %524 = load ptr addrspace(1), ptr addrspace(1) %523, align 8
  %525 = bitcast ptr addrspace(1) %524 to ptr addrspace(1)
  %526 = load i64, ptr %28
  %527 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %526), !dbg !117
  %528 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %525, i64 0, i64 0
  store ptr addrspace(1) %527, ptr addrspace(1) %528
  %529 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %522, i64 0, i32 1
  store i64 1, ptr addrspace(1) %529
  %530 = bitcast ptr addrspace(1) %522 to ptr addrspace(1)
  %531 = getelementptr i8, ptr addrspace(1) %530, i64 864691128455135236
  store ptr addrspace(1) %531, ptr %29
  %532 = load ptr addrspace(1), ptr %29
  call void @_Bb02ioprintln(ptr addrspace(1) %532), !dbg !118
  store ptr addrspace(1) null, ptr %30
  br label %203
533:
  %534 = bitcast ptr %470 to ptr
  %535 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %534, i32 0, i32 3
  %536 = load ptr addrspace(1), ptr %27
  %537 = bitcast ptr %474 to ptr
  %538 = call i64 %537(ptr %535, i64 1, ptr addrspace(1) %536), !dbg !106
  store i64 %538, ptr %28
  br label %542
539:
  %540 = load ptr addrspace(1), ptr %27
  %541 = call i64 %474(i64 1, ptr addrspace(1) %540), !dbg !107
  store i64 %541, ptr %28
  br label %542
542:
  br label %521
543:
  %544 = bitcast ptr %470 to ptr
  %545 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %544, i32 0, i32 3
  %546 = load ptr, ptr %475
  %547 = call ptr addrspace(1) %546(ptr %474, ptr %516, i64 %515, i1 1, ptr %545), !dbg !112
  %548 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %547), !dbg !113
  store i64 %548, ptr %28
  br label %554
549:
  %550 = addrspacecast ptr addrspace(1) null to ptr
  %551 = load ptr, ptr %475
  %552 = call ptr addrspace(1) %551(ptr %474, ptr %516, i64 %515, i1 0, ptr %550), !dbg !114
  %553 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %552), !dbg !115
  store i64 %553, ptr %28
  br label %554
554:
  br label %521
}
define internal i64 @_B_bar(i64 %0, i64 %1) !dbg !7 {
  %x = alloca i64
  %y = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %x
  store i64 %1, ptr %y
  %9 = load i64, ptr %x
  %10 = load i64, ptr %y
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !121
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 10756), !dbg !119
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !120
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 11009), !dbg !119
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @_B_foo(i64 %0) !dbg !9 {
  %x = alloca i64
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %13, label %7
7:
  store i64 %0, ptr %x
  %8 = load i64, ptr %x
  %9 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %8, i64 1)
  %10 = extractvalue {i64, i1} %9, 1
  br i1 %10, label %18, label %15
11:
  %12 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !124
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 11780), !dbg !122
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !123
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 12033), !dbg !122
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
define internal i64 @_B_fooBar(i64 %0, ptr addrspace(1) %1) !dbg !11 {
  %x = alloca i64
  %y = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca i1
  %5 = alloca i64
  %curr = alloca i64
  %6 = alloca i64
  %7 = alloca i64
  %8 = alloca i64
  %i = alloca i64
  %9 = alloca i1
  %10 = alloca i64
  %11 = alloca i64
  %12 = alloca i64
  %13 = alloca ptr addrspace(1)
  %14 = alloca i8
  %15 = load ptr, ptr @_bal_stack_guard
  %16 = icmp ult ptr %14, %15
  br i1 %16, label %56, label %17
17:
  store i64 %0, ptr %x
  store ptr addrspace(1) %1, ptr %y
  %18 = load ptr addrspace(1), ptr %y
  %19 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %18), !dbg !127
  %20 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %19), !dbg !128
  store i64 %20, ptr %3
  %21 = load i64, ptr %3
  %22 = icmp eq i64 %21, 0
  store i1 %22, ptr %4
  %23 = load i1, ptr %4
  br i1 %23, label %24, label %28
24:
  %25 = load i64, ptr %x
  %26 = call i64 @_B_foo(i64 %25), !dbg !134
  store i64 %26, ptr %5
  %27 = load i64, ptr %5
  ret i64 %27
28:
  %29 = load ptr addrspace(1), ptr %y
  %30 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 72057594037927928)
  %31 = bitcast ptr addrspace(1) %30 to ptr addrspace(1)
  %32 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 1
  %33 = load i64, ptr addrspace(1) %32, align 8
  %34 = icmp ult i64 0, %33
  br i1 %34, label %58, label %61
35:
  %36 = load i64, ptr %i
  %37 = load i64, ptr %8
  %38 = icmp slt i64 %36, %37
  store i1 %38, ptr %9
  %39 = load i1, ptr %9
  br i1 %39, label %42, label %40
40:
  %41 = load i64, ptr %curr
  ret i64 %41
42:
  %43 = load ptr addrspace(1), ptr %y
  %44 = load i64, ptr %i
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %43, i64 72057594037927928)
  %46 = bitcast ptr addrspace(1) %45 to ptr addrspace(1)
  %47 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 1
  %48 = load i64, ptr addrspace(1) %47, align 8
  %49 = icmp ult i64 %44, %48
  br i1 %49, label %83, label %86
50:
  %51 = load i64, ptr %i
  %52 = add nsw i64 %51, 1
  store i64 %52, ptr %12
  %53 = load i64, ptr %12
  store i64 %53, ptr %i
  br label %35
54:
  %55 = load ptr addrspace(1), ptr %13
  call void @_bal_panic(ptr addrspace(1) %55), !dbg !133
  unreachable
56:
  %57 = call ptr addrspace(1) @_bal_panic_construct(i64 12804), !dbg !125
  call void @_bal_panic(ptr addrspace(1) %57), !dbg !126
  unreachable
58:
  %59 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %29, i64 4)
  %60 = icmp ne ptr addrspace(1) %59, null
  br i1 %60, label %63, label %69
61:
  %62 = call ptr addrspace(1) @_bal_panic_construct(i64 13829), !dbg !125
  store ptr addrspace(1) %62, ptr %13
  br label %54
63:
  %64 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 3
  %65 = load ptr addrspace(1), ptr addrspace(1) %64, align 8
  %66 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %67 = getelementptr inbounds [0 x i64], ptr addrspace(1) %66, i64 0, i64 0
  %68 = load i64, ptr addrspace(1) %67, align 8
  store i64 %68, ptr %6
  br label %75
69:
  %70 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %31, i64 0, i32 0
  %71 = load ptr, ptr addrspace(1) %70, align 8
  %72 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %71, i64 0, i32 6
  %73 = load ptr, ptr %72, align 8
  %74 = call i64 %73(ptr addrspace(1) %29, i64 0)
  store i64 %74, ptr %6
  br label %75
75:
  %76 = load i64, ptr %x
  %77 = load i64, ptr %6
  %78 = call i64 @_B_bar(i64 %76, i64 %77), !dbg !129
  store i64 %78, ptr %7
  %79 = load i64, ptr %7
  store i64 %79, ptr %curr
  %80 = load ptr addrspace(1), ptr %y
  %81 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %80), !dbg !130
  %82 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %81), !dbg !131
  store i64 %82, ptr %8
  store i64 1, ptr %i
  br label %35
83:
  %84 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %43, i64 4)
  %85 = icmp ne ptr addrspace(1) %84, null
  br i1 %85, label %88, label %94
86:
  %87 = call ptr addrspace(1) @_bal_panic_construct(i64 14341), !dbg !125
  store ptr addrspace(1) %87, ptr %13
  br label %54
88:
  %89 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 3
  %90 = load ptr addrspace(1), ptr addrspace(1) %89, align 8
  %91 = bitcast ptr addrspace(1) %90 to ptr addrspace(1)
  %92 = getelementptr inbounds [0 x i64], ptr addrspace(1) %91, i64 0, i64 %44
  %93 = load i64, ptr addrspace(1) %92, align 8
  store i64 %93, ptr %10
  br label %100
94:
  %95 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %46, i64 0, i32 0
  %96 = load ptr, ptr addrspace(1) %95, align 8
  %97 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %96, i64 0, i32 6
  %98 = load ptr, ptr %97, align 8
  %99 = call i64 %98(ptr addrspace(1) %43, i64 %44)
  store i64 %99, ptr %10
  br label %100
100:
  %101 = load i64, ptr %curr
  %102 = load i64, ptr %10
  %103 = call i64 @_B_bar(i64 %101, i64 %102), !dbg !132
  store i64 %103, ptr %11
  %104 = load i64, ptr %11
  store i64 %104, ptr %curr
  br label %50
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 6, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 42, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 46, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"fooBar", linkageName:"_B_fooBar", scope: !1, file: !1, line: 50, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 6, column: 16, scope: !5)
!15 = !DILocation(line: 7, column: 16, scope: !5)
!16 = !DILocation(line: 8, column: 9, scope: !5)
!17 = !DILocation(line: 12, column: 19, scope: !5)
!18 = !DILocation(line: 12, column: 8, scope: !5)
!19 = !DILocation(line: 9, column: 19, scope: !5)
!20 = !DILocation(line: 9, column: 19, scope: !5)
!21 = !DILocation(line: 9, column: 19, scope: !5)
!22 = !DILocation(line: 9, column: 19, scope: !5)
!23 = !DILocation(line: 9, column: 19, scope: !5)
!24 = !DILocation(line: 9, column: 19, scope: !5)
!25 = !DILocation(line: 9, column: 19, scope: !5)
!26 = !DILocation(line: 9, column: 19, scope: !5)
!27 = !DILocation(line: 9, column: 19, scope: !5)
!28 = !DILocation(line: 9, column: 19, scope: !5)
!29 = !DILocation(line: 9, column: 19, scope: !5)
!30 = !DILocation(line: 9, column: 19, scope: !5)
!31 = !DILocation(line: 9, column: 8, scope: !5)
!32 = !DILocation(line: 14, column: 6, scope: !5)
!33 = !DILocation(line: 15, column: 9, scope: !5)
!34 = !DILocation(line: 22, column: 19, scope: !5)
!35 = !DILocation(line: 22, column: 8, scope: !5)
!36 = !DILocation(line: 19, column: 19, scope: !5)
!37 = !DILocation(line: 19, column: 19, scope: !5)
!38 = !DILocation(line: 19, column: 19, scope: !5)
!39 = !DILocation(line: 19, column: 19, scope: !5)
!40 = !DILocation(line: 19, column: 19, scope: !5)
!41 = !DILocation(line: 19, column: 19, scope: !5)
!42 = !DILocation(line: 19, column: 19, scope: !5)
!43 = !DILocation(line: 19, column: 19, scope: !5)
!44 = !DILocation(line: 19, column: 19, scope: !5)
!45 = !DILocation(line: 19, column: 19, scope: !5)
!46 = !DILocation(line: 19, column: 8, scope: !5)
!47 = !DILocation(line: 16, column: 19, scope: !5)
!48 = !DILocation(line: 16, column: 8, scope: !5)
!49 = !DILocation(line: 24, column: 6, scope: !5)
!50 = !DILocation(line: 25, column: 9, scope: !5)
!51 = !DILocation(line: 31, column: 14, scope: !5)
!52 = !DILocation(line: 34, column: 14, scope: !5)
!53 = !DILocation(line: 38, column: 19, scope: !5)
!54 = !DILocation(line: 38, column: 8, scope: !5)
!55 = !DILocation(line: 35, column: 19, scope: !5)
!56 = !DILocation(line: 35, column: 8, scope: !5)
!57 = !DILocation(line: 32, column: 19, scope: !5)
!58 = !DILocation(line: 32, column: 8, scope: !5)
!59 = !DILocation(line: 26, column: 20, scope: !5)
!60 = !DILocation(line: 26, column: 19, scope: !5)
!61 = !DILocation(line: 26, column: 19, scope: !5)
!62 = !DILocation(line: 26, column: 19, scope: !5)
!63 = !DILocation(line: 26, column: 19, scope: !5)
!64 = !DILocation(line: 26, column: 19, scope: !5)
!65 = !DILocation(line: 26, column: 19, scope: !5)
!66 = !DILocation(line: 26, column: 19, scope: !5)
!67 = !DILocation(line: 26, column: 19, scope: !5)
!68 = !DILocation(line: 26, column: 19, scope: !5)
!69 = !DILocation(line: 26, column: 19, scope: !5)
!70 = !DILocation(line: 26, column: 19, scope: !5)
!71 = !DILocation(line: 26, column: 19, scope: !5)
!72 = !DILocation(line: 26, column: 19, scope: !5)
!73 = !DILocation(line: 26, column: 8, scope: !5)
!74 = !DILocation(line: 27, column: 24, scope: !5)
!75 = !DILocation(line: 27, column: 19, scope: !5)
!76 = !DILocation(line: 27, column: 19, scope: !5)
!77 = !DILocation(line: 27, column: 19, scope: !5)
!78 = !DILocation(line: 27, column: 19, scope: !5)
!79 = !DILocation(line: 27, column: 19, scope: !5)
!80 = !DILocation(line: 27, column: 19, scope: !5)
!81 = !DILocation(line: 27, column: 19, scope: !5)
!82 = !DILocation(line: 27, column: 19, scope: !5)
!83 = !DILocation(line: 27, column: 19, scope: !5)
!84 = !DILocation(line: 27, column: 19, scope: !5)
!85 = !DILocation(line: 27, column: 19, scope: !5)
!86 = !DILocation(line: 27, column: 19, scope: !5)
!87 = !DILocation(line: 27, column: 19, scope: !5)
!88 = !DILocation(line: 27, column: 8, scope: !5)
!89 = !DILocation(line: 28, column: 24, scope: !5)
!90 = !DILocation(line: 28, column: 19, scope: !5)
!91 = !DILocation(line: 28, column: 19, scope: !5)
!92 = !DILocation(line: 28, column: 19, scope: !5)
!93 = !DILocation(line: 28, column: 19, scope: !5)
!94 = !DILocation(line: 28, column: 19, scope: !5)
!95 = !DILocation(line: 28, column: 19, scope: !5)
!96 = !DILocation(line: 28, column: 19, scope: !5)
!97 = !DILocation(line: 28, column: 19, scope: !5)
!98 = !DILocation(line: 28, column: 19, scope: !5)
!99 = !DILocation(line: 28, column: 19, scope: !5)
!100 = !DILocation(line: 28, column: 19, scope: !5)
!101 = !DILocation(line: 28, column: 19, scope: !5)
!102 = !DILocation(line: 28, column: 19, scope: !5)
!103 = !DILocation(line: 28, column: 8, scope: !5)
!104 = !DILocation(line: 29, column: 24, scope: !5)
!105 = !DILocation(line: 29, column: 19, scope: !5)
!106 = !DILocation(line: 29, column: 19, scope: !5)
!107 = !DILocation(line: 29, column: 19, scope: !5)
!108 = !DILocation(line: 29, column: 19, scope: !5)
!109 = !DILocation(line: 29, column: 19, scope: !5)
!110 = !DILocation(line: 29, column: 19, scope: !5)
!111 = !DILocation(line: 29, column: 19, scope: !5)
!112 = !DILocation(line: 29, column: 19, scope: !5)
!113 = !DILocation(line: 29, column: 19, scope: !5)
!114 = !DILocation(line: 29, column: 19, scope: !5)
!115 = !DILocation(line: 29, column: 19, scope: !5)
!116 = !DILocation(line: 29, column: 19, scope: !5)
!117 = !DILocation(line: 29, column: 19, scope: !5)
!118 = !DILocation(line: 29, column: 8, scope: !5)
!119 = !DILocation(line: 0, column: 0, scope: !7)
!120 = !DILocation(line: 42, column: 9, scope: !7)
!121 = !DILocation(line: 44, column: 0, scope: !7)
!122 = !DILocation(line: 0, column: 0, scope: !9)
!123 = !DILocation(line: 46, column: 9, scope: !9)
!124 = !DILocation(line: 48, column: 0, scope: !9)
!125 = !DILocation(line: 0, column: 0, scope: !11)
!126 = !DILocation(line: 50, column: 9, scope: !11)
!127 = !DILocation(line: 51, column: 9, scope: !11)
!128 = !DILocation(line: 51, column: 9, scope: !11)
!129 = !DILocation(line: 54, column: 15, scope: !11)
!130 = !DILocation(line: 55, column: 29, scope: !11)
!131 = !DILocation(line: 55, column: 29, scope: !11)
!132 = !DILocation(line: 56, column: 15, scope: !11)
!133 = !DILocation(line: 59, column: 0, scope: !11)
!134 = !DILocation(line: 52, column: 15, scope: !11)
