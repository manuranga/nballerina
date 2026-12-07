@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root0, ptr @_B_fooBar}, align 8
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @_B_foo}, align 8
@_Bi04root3 = external constant {i32}
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root3, ptr @_B_bar}, align 8
@_Bi04root4 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare void @_bal_function_add_to_uniform_args(ptr, ptr addrspace(1), i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @_Bb0m4lang5arraylength(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %x = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca i64
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca i8
  %18 = load ptr, ptr @_bal_stack_guard
  %19 = icmp ult ptr %17, %18
  br i1 %19, label %36, label %20
20:
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr %x
  %21 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 0), !dbg !15
  %22 = bitcast ptr addrspace(1) %21 to ptr addrspace(1)
  %23 = getelementptr i8, ptr addrspace(1) %22, i64 864691128455135236
  store ptr addrspace(1) %23, ptr %1
  %24 = load ptr addrspace(1), ptr %x
  %25 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %24, i64 72057594037927928)
  %26 = addrspacecast ptr addrspace(1) %25 to ptr
  %27 = bitcast ptr %26 to ptr
  %28 = getelementptr inbounds {ptr, ptr}, ptr %27, i32 0, i32 0
  %29 = load ptr, ptr %28
  %30 = getelementptr inbounds {ptr, ptr}, ptr %27, i32 0, i32 1
  %31 = load ptr, ptr %30
  %32 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %29, i32 0, i32 1
  %33 = load ptr addrspace(1), ptr %x
  %34 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %33, i64 4)
  %35 = icmp ne ptr addrspace(1) %34, null
  br i1 %35, label %38, label %42
36:
  %37 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %37), !dbg !14
  unreachable
38:
  %39 = load ptr addrspace(1), ptr %x
  %40 = call i1 @_bal_function_is_closure(ptr addrspace(1) %39), !dbg !16
  %41 = call i1 @llvm.expect.i1(i1 %40, i1 0)
  br i1 %41, label %94, label %100
42:
  %43 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !19
  %44 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !20
  %45 = and i64 72057594037927935, 1
  %46 = or i64 2449958197289549824, %45
  %47 = getelementptr i8, ptr addrspace(1) null, i64 %46
  %48 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %47), !dbg !21
  %49 = load ptr addrspace(1), ptr %1
  %50 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %49, i64 72057594037927928)
  %51 = bitcast ptr addrspace(1) %50 to ptr addrspace(1)
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i32 0, i32 1
  %53 = load i64, ptr addrspace(1) %52
  %54 = add i64 3, %53
  %55 = call ptr @_bal_function_alloc_uniform_args(i64 %54), !dbg !22
  %56 = getelementptr inbounds ptr addrspace(1), ptr %55, i64 0
  store ptr addrspace(1) %43, ptr %56
  %57 = getelementptr inbounds ptr addrspace(1), ptr %55, i64 1
  store ptr addrspace(1) %44, ptr %57
  %58 = getelementptr inbounds ptr addrspace(1), ptr %55, i64 2
  store ptr addrspace(1) %48, ptr %58
  call void @_bal_function_add_to_uniform_args(ptr %55, ptr addrspace(1) %51, i64 3), !dbg !23
  %59 = load ptr addrspace(1), ptr %x
  %60 = call i1 @_bal_function_is_closure(ptr addrspace(1) %59), !dbg !24
  %61 = call i1 @llvm.expect.i1(i1 %60, i1 0)
  br i1 %61, label %104, label %110
62:
  %63 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 1), !dbg !29
  %64 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %63, i64 0, i32 3
  %65 = load ptr addrspace(1), ptr addrspace(1) %64, align 8
  %66 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %67 = load i64, ptr %2
  %68 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %67), !dbg !30
  %69 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %66, i64 0, i64 0
  store ptr addrspace(1) %68, ptr addrspace(1) %69
  %70 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %63, i64 0, i32 1
  store i64 1, ptr addrspace(1) %70
  %71 = bitcast ptr addrspace(1) %63 to ptr addrspace(1)
  %72 = getelementptr i8, ptr addrspace(1) %71, i64 864691128455135236
  store ptr addrspace(1) %72, ptr %3
  %73 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %73), !dbg !31
  store ptr addrspace(1) null, ptr %4
  %74 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %75 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %74, i64 0, i32 3
  %76 = load ptr addrspace(1), ptr addrspace(1) %75, align 8
  %77 = bitcast ptr addrspace(1) %76 to ptr addrspace(1)
  %78 = getelementptr inbounds [0 x i64], ptr addrspace(1) %77, i64 0, i64 0
  store i64 2, ptr addrspace(1) %78
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %74, i64 0, i32 1
  store i64 1, ptr addrspace(1) %79
  %80 = bitcast ptr addrspace(1) %74 to ptr addrspace(1)
  %81 = getelementptr i8, ptr addrspace(1) %80, i64 864691128455135236
  store ptr addrspace(1) %81, ptr %5
  %82 = load ptr addrspace(1), ptr %x
  %83 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %82, i64 72057594037927928)
  %84 = addrspacecast ptr addrspace(1) %83 to ptr
  %85 = bitcast ptr %84 to ptr
  %86 = getelementptr inbounds {ptr, ptr}, ptr %85, i32 0, i32 0
  %87 = load ptr, ptr %86
  %88 = getelementptr inbounds {ptr, ptr}, ptr %85, i32 0, i32 1
  %89 = load ptr, ptr %88
  %90 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %87, i32 0, i32 1
  %91 = load ptr addrspace(1), ptr %x
  %92 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %91, i64 4)
  %93 = icmp ne ptr addrspace(1) %92, null
  br i1 %93, label %116, label %120
94:
  %95 = bitcast ptr %27 to ptr
  %96 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %95, i32 0, i32 3
  %97 = load ptr addrspace(1), ptr %1
  %98 = bitcast ptr %31 to ptr
  %99 = call i64 %98(ptr %96, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %97), !dbg !17
  store i64 %99, ptr %2
  br label %103
100:
  %101 = load ptr addrspace(1), ptr %1
  %102 = call i64 %31(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %101), !dbg !18
  store i64 %102, ptr %2
  br label %103
103:
  br label %62
104:
  %105 = bitcast ptr %27 to ptr
  %106 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %105, i32 0, i32 3
  %107 = load ptr, ptr %32
  %108 = call ptr addrspace(1) %107(ptr %31, ptr %55, i64 %54, i1 1, ptr %106), !dbg !25
  %109 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %108), !dbg !26
  store i64 %109, ptr %2
  br label %115
110:
  %111 = addrspacecast ptr addrspace(1) null to ptr
  %112 = load ptr, ptr %32
  %113 = call ptr addrspace(1) %112(ptr %31, ptr %55, i64 %54, i1 0, ptr %111), !dbg !27
  %114 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %113), !dbg !28
  store i64 %114, ptr %2
  br label %115
115:
  br label %62
116:
  %117 = load ptr addrspace(1), ptr %x
  %118 = call i1 @_bal_function_is_closure(ptr addrspace(1) %117), !dbg !33
  %119 = call i1 @llvm.expect.i1(i1 %118, i1 0)
  br i1 %119, label %173, label %179
120:
  %121 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !36
  %122 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !37
  %123 = and i64 72057594037927935, 1
  %124 = or i64 2449958197289549824, %123
  %125 = getelementptr i8, ptr addrspace(1) null, i64 %124
  %126 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %125), !dbg !38
  %127 = load ptr addrspace(1), ptr %5
  %128 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %127, i64 72057594037927928)
  %129 = bitcast ptr addrspace(1) %128 to ptr addrspace(1)
  %130 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %129, i32 0, i32 1
  %131 = load i64, ptr addrspace(1) %130
  %132 = add i64 3, %131
  %133 = call ptr @_bal_function_alloc_uniform_args(i64 %132), !dbg !39
  %134 = getelementptr inbounds ptr addrspace(1), ptr %133, i64 0
  store ptr addrspace(1) %121, ptr %134
  %135 = getelementptr inbounds ptr addrspace(1), ptr %133, i64 1
  store ptr addrspace(1) %122, ptr %135
  %136 = getelementptr inbounds ptr addrspace(1), ptr %133, i64 2
  store ptr addrspace(1) %126, ptr %136
  call void @_bal_function_add_to_uniform_args(ptr %133, ptr addrspace(1) %129, i64 3), !dbg !40
  %137 = load ptr addrspace(1), ptr %x
  %138 = call i1 @_bal_function_is_closure(ptr addrspace(1) %137), !dbg !41
  %139 = call i1 @llvm.expect.i1(i1 %138, i1 0)
  br i1 %139, label %183, label %189
140:
  %141 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 1), !dbg !46
  %142 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %141, i64 0, i32 3
  %143 = load ptr addrspace(1), ptr addrspace(1) %142, align 8
  %144 = bitcast ptr addrspace(1) %143 to ptr addrspace(1)
  %145 = load i64, ptr %6
  %146 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %145), !dbg !47
  %147 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %144, i64 0, i64 0
  store ptr addrspace(1) %146, ptr addrspace(1) %147
  %148 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %141, i64 0, i32 1
  store i64 1, ptr addrspace(1) %148
  %149 = bitcast ptr addrspace(1) %141 to ptr addrspace(1)
  %150 = getelementptr i8, ptr addrspace(1) %149, i64 864691128455135236
  store ptr addrspace(1) %150, ptr %7
  %151 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %151), !dbg !48
  store ptr addrspace(1) null, ptr %8
  %152 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 2), !dbg !49
  %153 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %152, i64 0, i32 3
  %154 = load ptr addrspace(1), ptr addrspace(1) %153, align 8
  %155 = bitcast ptr addrspace(1) %154 to ptr addrspace(1)
  %156 = getelementptr inbounds [0 x i64], ptr addrspace(1) %155, i64 0, i64 0
  store i64 2, ptr addrspace(1) %156
  %157 = getelementptr inbounds [0 x i64], ptr addrspace(1) %155, i64 0, i64 1
  store i64 3, ptr addrspace(1) %157
  %158 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %152, i64 0, i32 1
  store i64 2, ptr addrspace(1) %158
  %159 = bitcast ptr addrspace(1) %152 to ptr addrspace(1)
  %160 = getelementptr i8, ptr addrspace(1) %159, i64 864691128455135236
  store ptr addrspace(1) %160, ptr %9
  %161 = load ptr addrspace(1), ptr %x
  %162 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %161, i64 72057594037927928)
  %163 = addrspacecast ptr addrspace(1) %162 to ptr
  %164 = bitcast ptr %163 to ptr
  %165 = getelementptr inbounds {ptr, ptr}, ptr %164, i32 0, i32 0
  %166 = load ptr, ptr %165
  %167 = getelementptr inbounds {ptr, ptr}, ptr %164, i32 0, i32 1
  %168 = load ptr, ptr %167
  %169 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %166, i32 0, i32 1
  %170 = load ptr addrspace(1), ptr %x
  %171 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %170, i64 4)
  %172 = icmp ne ptr addrspace(1) %171, null
  br i1 %172, label %195, label %199
173:
  %174 = bitcast ptr %85 to ptr
  %175 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %174, i32 0, i32 3
  %176 = load ptr addrspace(1), ptr %5
  %177 = bitcast ptr %89 to ptr
  %178 = call i64 %177(ptr %175, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %176), !dbg !34
  store i64 %178, ptr %6
  br label %182
179:
  %180 = load ptr addrspace(1), ptr %5
  %181 = call i64 %89(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %180), !dbg !35
  store i64 %181, ptr %6
  br label %182
182:
  br label %140
183:
  %184 = bitcast ptr %85 to ptr
  %185 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %184, i32 0, i32 3
  %186 = load ptr, ptr %90
  %187 = call ptr addrspace(1) %186(ptr %89, ptr %133, i64 %132, i1 1, ptr %185), !dbg !42
  %188 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %187), !dbg !43
  store i64 %188, ptr %6
  br label %194
189:
  %190 = addrspacecast ptr addrspace(1) null to ptr
  %191 = load ptr, ptr %90
  %192 = call ptr addrspace(1) %191(ptr %89, ptr %133, i64 %132, i1 0, ptr %190), !dbg !44
  %193 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %192), !dbg !45
  store i64 %193, ptr %6
  br label %194
194:
  br label %140
195:
  %196 = load ptr addrspace(1), ptr %x
  %197 = call i1 @_bal_function_is_closure(ptr addrspace(1) %196), !dbg !50
  %198 = call i1 @llvm.expect.i1(i1 %197, i1 0)
  br i1 %198, label %253, label %259
199:
  %200 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !53
  %201 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !54
  %202 = and i64 72057594037927935, 1
  %203 = or i64 2449958197289549824, %202
  %204 = getelementptr i8, ptr addrspace(1) null, i64 %203
  %205 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %204), !dbg !55
  %206 = load ptr addrspace(1), ptr %9
  %207 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %206, i64 72057594037927928)
  %208 = bitcast ptr addrspace(1) %207 to ptr addrspace(1)
  %209 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %208, i32 0, i32 1
  %210 = load i64, ptr addrspace(1) %209
  %211 = add i64 3, %210
  %212 = call ptr @_bal_function_alloc_uniform_args(i64 %211), !dbg !56
  %213 = getelementptr inbounds ptr addrspace(1), ptr %212, i64 0
  store ptr addrspace(1) %200, ptr %213
  %214 = getelementptr inbounds ptr addrspace(1), ptr %212, i64 1
  store ptr addrspace(1) %201, ptr %214
  %215 = getelementptr inbounds ptr addrspace(1), ptr %212, i64 2
  store ptr addrspace(1) %205, ptr %215
  call void @_bal_function_add_to_uniform_args(ptr %212, ptr addrspace(1) %208, i64 3), !dbg !57
  %216 = load ptr addrspace(1), ptr %x
  %217 = call i1 @_bal_function_is_closure(ptr addrspace(1) %216), !dbg !58
  %218 = call i1 @llvm.expect.i1(i1 %217, i1 0)
  br i1 %218, label %263, label %269
219:
  %220 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 1), !dbg !63
  %221 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %220, i64 0, i32 3
  %222 = load ptr addrspace(1), ptr addrspace(1) %221, align 8
  %223 = bitcast ptr addrspace(1) %222 to ptr addrspace(1)
  %224 = load i64, ptr %10
  %225 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %224), !dbg !64
  %226 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %223, i64 0, i64 0
  store ptr addrspace(1) %225, ptr addrspace(1) %226
  %227 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %220, i64 0, i32 1
  store i64 1, ptr addrspace(1) %227
  %228 = bitcast ptr addrspace(1) %220 to ptr addrspace(1)
  %229 = getelementptr i8, ptr addrspace(1) %228, i64 864691128455135236
  store ptr addrspace(1) %229, ptr %11
  %230 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %230), !dbg !65
  store ptr addrspace(1) null, ptr %12
  %231 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 3), !dbg !66
  %232 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %231, i64 0, i32 3
  %233 = load ptr addrspace(1), ptr addrspace(1) %232, align 8
  %234 = bitcast ptr addrspace(1) %233 to ptr addrspace(1)
  %235 = getelementptr inbounds [0 x i64], ptr addrspace(1) %234, i64 0, i64 0
  store i64 2, ptr addrspace(1) %235
  %236 = getelementptr inbounds [0 x i64], ptr addrspace(1) %234, i64 0, i64 1
  store i64 3, ptr addrspace(1) %236
  %237 = getelementptr inbounds [0 x i64], ptr addrspace(1) %234, i64 0, i64 2
  store i64 4, ptr addrspace(1) %237
  %238 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %231, i64 0, i32 1
  store i64 3, ptr addrspace(1) %238
  %239 = bitcast ptr addrspace(1) %231 to ptr addrspace(1)
  %240 = getelementptr i8, ptr addrspace(1) %239, i64 864691128455135236
  store ptr addrspace(1) %240, ptr %13
  %241 = load ptr addrspace(1), ptr %x
  %242 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %241, i64 72057594037927928)
  %243 = addrspacecast ptr addrspace(1) %242 to ptr
  %244 = bitcast ptr %243 to ptr
  %245 = getelementptr inbounds {ptr, ptr}, ptr %244, i32 0, i32 0
  %246 = load ptr, ptr %245
  %247 = getelementptr inbounds {ptr, ptr}, ptr %244, i32 0, i32 1
  %248 = load ptr, ptr %247
  %249 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %246, i32 0, i32 1
  %250 = load ptr addrspace(1), ptr %x
  %251 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %250, i64 4)
  %252 = icmp ne ptr addrspace(1) %251, null
  br i1 %252, label %275, label %279
253:
  %254 = bitcast ptr %164 to ptr
  %255 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %254, i32 0, i32 3
  %256 = load ptr addrspace(1), ptr %9
  %257 = bitcast ptr %168 to ptr
  %258 = call i64 %257(ptr %255, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %256), !dbg !51
  store i64 %258, ptr %10
  br label %262
259:
  %260 = load ptr addrspace(1), ptr %9
  %261 = call i64 %168(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %260), !dbg !52
  store i64 %261, ptr %10
  br label %262
262:
  br label %219
263:
  %264 = bitcast ptr %164 to ptr
  %265 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %264, i32 0, i32 3
  %266 = load ptr, ptr %169
  %267 = call ptr addrspace(1) %266(ptr %168, ptr %212, i64 %211, i1 1, ptr %265), !dbg !59
  %268 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %267), !dbg !60
  store i64 %268, ptr %10
  br label %274
269:
  %270 = addrspacecast ptr addrspace(1) null to ptr
  %271 = load ptr, ptr %169
  %272 = call ptr addrspace(1) %271(ptr %168, ptr %212, i64 %211, i1 0, ptr %270), !dbg !61
  %273 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %272), !dbg !62
  store i64 %273, ptr %10
  br label %274
274:
  br label %219
275:
  %276 = load ptr addrspace(1), ptr %x
  %277 = call i1 @_bal_function_is_closure(ptr addrspace(1) %276), !dbg !67
  %278 = call i1 @llvm.expect.i1(i1 %277, i1 0)
  br i1 %278, label %311, label %317
279:
  %280 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !70
  %281 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !71
  %282 = and i64 72057594037927935, 1
  %283 = or i64 2449958197289549824, %282
  %284 = getelementptr i8, ptr addrspace(1) null, i64 %283
  %285 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %284), !dbg !72
  %286 = load ptr addrspace(1), ptr %13
  %287 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %286, i64 72057594037927928)
  %288 = bitcast ptr addrspace(1) %287 to ptr addrspace(1)
  %289 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %288, i32 0, i32 1
  %290 = load i64, ptr addrspace(1) %289
  %291 = add i64 3, %290
  %292 = call ptr @_bal_function_alloc_uniform_args(i64 %291), !dbg !73
  %293 = getelementptr inbounds ptr addrspace(1), ptr %292, i64 0
  store ptr addrspace(1) %280, ptr %293
  %294 = getelementptr inbounds ptr addrspace(1), ptr %292, i64 1
  store ptr addrspace(1) %281, ptr %294
  %295 = getelementptr inbounds ptr addrspace(1), ptr %292, i64 2
  store ptr addrspace(1) %285, ptr %295
  call void @_bal_function_add_to_uniform_args(ptr %292, ptr addrspace(1) %288, i64 3), !dbg !74
  %296 = load ptr addrspace(1), ptr %x
  %297 = call i1 @_bal_function_is_closure(ptr addrspace(1) %296), !dbg !75
  %298 = call i1 @llvm.expect.i1(i1 %297, i1 0)
  br i1 %298, label %321, label %327
299:
  %300 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 1), !dbg !80
  %301 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %300, i64 0, i32 3
  %302 = load ptr addrspace(1), ptr addrspace(1) %301, align 8
  %303 = bitcast ptr addrspace(1) %302 to ptr addrspace(1)
  %304 = load i64, ptr %14
  %305 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %304), !dbg !81
  %306 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %303, i64 0, i64 0
  store ptr addrspace(1) %305, ptr addrspace(1) %306
  %307 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %300, i64 0, i32 1
  store i64 1, ptr addrspace(1) %307
  %308 = bitcast ptr addrspace(1) %300 to ptr addrspace(1)
  %309 = getelementptr i8, ptr addrspace(1) %308, i64 864691128455135236
  store ptr addrspace(1) %309, ptr %15
  %310 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %310), !dbg !82
  store ptr addrspace(1) null, ptr %16
  ret void
311:
  %312 = bitcast ptr %244 to ptr
  %313 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %312, i32 0, i32 3
  %314 = load ptr addrspace(1), ptr %13
  %315 = bitcast ptr %248 to ptr
  %316 = call i64 %315(ptr %313, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %314), !dbg !68
  store i64 %316, ptr %14
  br label %320
317:
  %318 = load ptr addrspace(1), ptr %13
  %319 = call i64 %248(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428), i64 1, ptr addrspace(1) %318), !dbg !69
  store i64 %319, ptr %14
  br label %320
320:
  br label %299
321:
  %322 = bitcast ptr %244 to ptr
  %323 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %322, i32 0, i32 3
  %324 = load ptr, ptr %249
  %325 = call ptr addrspace(1) %324(ptr %248, ptr %292, i64 %291, i1 1, ptr %323), !dbg !76
  %326 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %325), !dbg !77
  store i64 %326, ptr %14
  br label %332
327:
  %328 = addrspacecast ptr addrspace(1) null to ptr
  %329 = load ptr, ptr %249
  %330 = call ptr addrspace(1) %329(ptr %248, ptr %292, i64 %291, i1 0, ptr %328), !dbg !78
  %331 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %330), !dbg !79
  store i64 %331, ptr %14
  br label %332
332:
  br label %299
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
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !85
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 3844), !dbg !83
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !84
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 4097), !dbg !83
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
  call void @_bal_panic(ptr addrspace(1) %12), !dbg !88
  unreachable
13:
  %14 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !86
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !87
  unreachable
15:
  %16 = extractvalue {i64, i1} %9, 0
  store i64 %16, ptr %2
  %17 = load i64, ptr %2
  ret i64 %17
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 5121), !dbg !86
  store ptr addrspace(1) %19, ptr %3
  br label %11
}
define internal i64 @_B_fooBar(ptr addrspace(1) %0, ptr addrspace(1) %1, i64 %2, ptr addrspace(1) %3) !dbg !11 {
  %single = alloca ptr addrspace(1)
  %pair = alloca ptr addrspace(1)
  %x = alloca i64
  %y = alloca ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca i1
  %7 = alloca i64
  %curr = alloca i64
  %8 = alloca i64
  %9 = alloca i64
  %10 = alloca i64
  %i = alloca i64
  %11 = alloca i1
  %12 = alloca i64
  %13 = alloca i64
  %14 = alloca i64
  %15 = alloca ptr addrspace(1)
  %16 = alloca i8
  %17 = load ptr, ptr @_bal_stack_guard
  %18 = icmp ult ptr %16, %17
  br i1 %18, label %67, label %19
19:
  store ptr addrspace(1) %0, ptr %single
  store ptr addrspace(1) %1, ptr %pair
  store i64 %2, ptr %x
  store ptr addrspace(1) %3, ptr %y
  %20 = load ptr addrspace(1), ptr %y
  %21 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %20), !dbg !91
  %22 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %21), !dbg !92
  store i64 %22, ptr %5
  %23 = load i64, ptr %5
  %24 = icmp eq i64 %23, 0
  store i1 %24, ptr %6
  %25 = load i1, ptr %6
  br i1 %25, label %26, label %39
26:
  %27 = load ptr addrspace(1), ptr %single
  %28 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %27, i64 72057594037927928)
  %29 = addrspacecast ptr addrspace(1) %28 to ptr
  %30 = bitcast ptr %29 to ptr
  %31 = getelementptr inbounds {ptr, ptr}, ptr %30, i32 0, i32 0
  %32 = load ptr, ptr %31
  %33 = getelementptr inbounds {ptr, ptr}, ptr %30, i32 0, i32 1
  %34 = load ptr, ptr %33
  %35 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %32, i32 0, i32 1
  %36 = load ptr addrspace(1), ptr %single
  %37 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %36, i64 4)
  %38 = icmp ne ptr addrspace(1) %37, null
  br i1 %38, label %218, label %222
39:
  %40 = load ptr addrspace(1), ptr %y
  %41 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %40, i64 72057594037927928)
  %42 = bitcast ptr addrspace(1) %41 to ptr addrspace(1)
  %43 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 1
  %44 = load i64, ptr addrspace(1) %43, align 8
  %45 = icmp ult i64 0, %44
  br i1 %45, label %69, label %72
46:
  %47 = load i64, ptr %i
  %48 = load i64, ptr %10
  %49 = icmp slt i64 %47, %48
  store i1 %49, ptr %11
  %50 = load i1, ptr %11
  br i1 %50, label %53, label %51
51:
  %52 = load i64, ptr %curr
  ret i64 %52
53:
  %54 = load ptr addrspace(1), ptr %y
  %55 = load i64, ptr %i
  %56 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 72057594037927928)
  %57 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %58 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 1
  %59 = load i64, ptr addrspace(1) %58, align 8
  %60 = icmp ult i64 %55, %59
  br i1 %60, label %145, label %148
61:
  %62 = load i64, ptr %i
  %63 = add nsw i64 %62, 1
  store i64 %63, ptr %14
  %64 = load i64, ptr %14
  store i64 %64, ptr %i
  br label %46
65:
  %66 = load ptr addrspace(1), ptr %15
  call void @_bal_panic(ptr addrspace(1) %66), !dbg !121
  unreachable
67:
  %68 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !89
  call void @_bal_panic(ptr addrspace(1) %68), !dbg !90
  unreachable
69:
  %70 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %40, i64 4)
  %71 = icmp ne ptr addrspace(1) %70, null
  br i1 %71, label %74, label %80
72:
  %73 = call ptr addrspace(1) @_bal_panic_construct(i64 6917), !dbg !89
  store ptr addrspace(1) %73, ptr %15
  br label %65
74:
  %75 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 3
  %76 = load ptr addrspace(1), ptr addrspace(1) %75, align 8
  %77 = bitcast ptr addrspace(1) %76 to ptr addrspace(1)
  %78 = getelementptr inbounds [0 x i64], ptr addrspace(1) %77, i64 0, i64 0
  %79 = load i64, ptr addrspace(1) %78, align 8
  store i64 %79, ptr %8
  br label %86
80:
  %81 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %42, i64 0, i32 0
  %82 = load ptr, ptr addrspace(1) %81, align 8
  %83 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %82, i64 0, i32 6
  %84 = load ptr, ptr %83, align 8
  %85 = call i64 %84(ptr addrspace(1) %40, i64 0)
  store i64 %85, ptr %8
  br label %86
86:
  %87 = load ptr addrspace(1), ptr %pair
  %88 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %87, i64 72057594037927928)
  %89 = addrspacecast ptr addrspace(1) %88 to ptr
  %90 = bitcast ptr %89 to ptr
  %91 = getelementptr inbounds {ptr, ptr}, ptr %90, i32 0, i32 0
  %92 = load ptr, ptr %91
  %93 = getelementptr inbounds {ptr, ptr}, ptr %90, i32 0, i32 1
  %94 = load ptr, ptr %93
  %95 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %92, i32 0, i32 1
  %96 = load ptr addrspace(1), ptr %pair
  %97 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %96, i64 4)
  %98 = icmp ne ptr addrspace(1) %97, null
  br i1 %98, label %99, label %103
99:
  %100 = load ptr addrspace(1), ptr %pair
  %101 = call i1 @_bal_function_is_closure(ptr addrspace(1) %100), !dbg !93
  %102 = call i1 @llvm.expect.i1(i1 %101, i1 0)
  br i1 %102, label %121, label %128
103:
  %104 = load i64, ptr %x
  %105 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %104), !dbg !96
  %106 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %105), !dbg !97
  %107 = load i64, ptr %8
  %108 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %107), !dbg !98
  %109 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %108), !dbg !99
  %110 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !100
  %111 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 0
  store ptr addrspace(1) %106, ptr %111
  %112 = getelementptr inbounds ptr addrspace(1), ptr %110, i64 1
  store ptr addrspace(1) %109, ptr %112
  %113 = load ptr addrspace(1), ptr %pair
  %114 = call i1 @_bal_function_is_closure(ptr addrspace(1) %113), !dbg !101
  %115 = call i1 @llvm.expect.i1(i1 %114, i1 0)
  br i1 %115, label %133, label %139
116:
  %117 = load i64, ptr %9
  store i64 %117, ptr %curr
  %118 = load ptr addrspace(1), ptr %y
  %119 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) %118), !dbg !106
  %120 = call i64 @_Bb0m4lang5arraylength(ptr addrspace(1) %119), !dbg !107
  store i64 %120, ptr %10
  store i64 1, ptr %i
  br label %46
121:
  %122 = bitcast ptr %90 to ptr
  %123 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %122, i32 0, i32 3
  %124 = load i64, ptr %x
  %125 = load i64, ptr %8
  %126 = bitcast ptr %94 to ptr
  %127 = call i64 %126(ptr %123, i64 %124, i64 %125), !dbg !94
  store i64 %127, ptr %9
  br label %132
128:
  %129 = load i64, ptr %x
  %130 = load i64, ptr %8
  %131 = call i64 %94(i64 %129, i64 %130), !dbg !95
  store i64 %131, ptr %9
  br label %132
132:
  br label %116
133:
  %134 = bitcast ptr %90 to ptr
  %135 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %134, i32 0, i32 3
  %136 = load ptr, ptr %95
  %137 = call ptr addrspace(1) %136(ptr %94, ptr %110, i64 2, i1 1, ptr %135), !dbg !102
  %138 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %137), !dbg !103
  store i64 %138, ptr %9
  br label %144
139:
  %140 = addrspacecast ptr addrspace(1) null to ptr
  %141 = load ptr, ptr %95
  %142 = call ptr addrspace(1) %141(ptr %94, ptr %110, i64 2, i1 0, ptr %140), !dbg !104
  %143 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %142), !dbg !105
  store i64 %143, ptr %9
  br label %144
144:
  br label %116
145:
  %146 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %54, i64 4)
  %147 = icmp ne ptr addrspace(1) %146, null
  br i1 %147, label %150, label %156
148:
  %149 = call ptr addrspace(1) @_bal_panic_construct(i64 7429), !dbg !89
  store ptr addrspace(1) %149, ptr %15
  br label %65
150:
  %151 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 3
  %152 = load ptr addrspace(1), ptr addrspace(1) %151, align 8
  %153 = bitcast ptr addrspace(1) %152 to ptr addrspace(1)
  %154 = getelementptr inbounds [0 x i64], ptr addrspace(1) %153, i64 0, i64 %55
  %155 = load i64, ptr addrspace(1) %154, align 8
  store i64 %155, ptr %12
  br label %162
156:
  %157 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 0
  %158 = load ptr, ptr addrspace(1) %157, align 8
  %159 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %158, i64 0, i32 6
  %160 = load ptr, ptr %159, align 8
  %161 = call i64 %160(ptr addrspace(1) %54, i64 %55)
  store i64 %161, ptr %12
  br label %162
162:
  %163 = load ptr addrspace(1), ptr %pair
  %164 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %163, i64 72057594037927928)
  %165 = addrspacecast ptr addrspace(1) %164 to ptr
  %166 = bitcast ptr %165 to ptr
  %167 = getelementptr inbounds {ptr, ptr}, ptr %166, i32 0, i32 0
  %168 = load ptr, ptr %167
  %169 = getelementptr inbounds {ptr, ptr}, ptr %166, i32 0, i32 1
  %170 = load ptr, ptr %169
  %171 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %168, i32 0, i32 1
  %172 = load ptr addrspace(1), ptr %pair
  %173 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %172, i64 4)
  %174 = icmp ne ptr addrspace(1) %173, null
  br i1 %174, label %175, label %179
175:
  %176 = load ptr addrspace(1), ptr %pair
  %177 = call i1 @_bal_function_is_closure(ptr addrspace(1) %176), !dbg !108
  %178 = call i1 @llvm.expect.i1(i1 %177, i1 0)
  br i1 %178, label %194, label %201
179:
  %180 = load i64, ptr %curr
  %181 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %180), !dbg !111
  %182 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %181), !dbg !112
  %183 = load i64, ptr %12
  %184 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %183), !dbg !113
  %185 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %184), !dbg !114
  %186 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !115
  %187 = getelementptr inbounds ptr addrspace(1), ptr %186, i64 0
  store ptr addrspace(1) %182, ptr %187
  %188 = getelementptr inbounds ptr addrspace(1), ptr %186, i64 1
  store ptr addrspace(1) %185, ptr %188
  %189 = load ptr addrspace(1), ptr %pair
  %190 = call i1 @_bal_function_is_closure(ptr addrspace(1) %189), !dbg !116
  %191 = call i1 @llvm.expect.i1(i1 %190, i1 0)
  br i1 %191, label %206, label %212
192:
  %193 = load i64, ptr %13
  store i64 %193, ptr %curr
  br label %61
194:
  %195 = bitcast ptr %166 to ptr
  %196 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %195, i32 0, i32 3
  %197 = load i64, ptr %curr
  %198 = load i64, ptr %12
  %199 = bitcast ptr %170 to ptr
  %200 = call i64 %199(ptr %196, i64 %197, i64 %198), !dbg !109
  store i64 %200, ptr %13
  br label %205
201:
  %202 = load i64, ptr %curr
  %203 = load i64, ptr %12
  %204 = call i64 %170(i64 %202, i64 %203), !dbg !110
  store i64 %204, ptr %13
  br label %205
205:
  br label %192
206:
  %207 = bitcast ptr %166 to ptr
  %208 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %207, i32 0, i32 3
  %209 = load ptr, ptr %171
  %210 = call ptr addrspace(1) %209(ptr %170, ptr %186, i64 2, i1 1, ptr %208), !dbg !117
  %211 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %210), !dbg !118
  store i64 %211, ptr %13
  br label %217
212:
  %213 = addrspacecast ptr addrspace(1) null to ptr
  %214 = load ptr, ptr %171
  %215 = call ptr addrspace(1) %214(ptr %170, ptr %186, i64 2, i1 0, ptr %213), !dbg !119
  %216 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %215), !dbg !120
  store i64 %216, ptr %13
  br label %217
217:
  br label %192
218:
  %219 = load ptr addrspace(1), ptr %single
  %220 = call i1 @_bal_function_is_closure(ptr addrspace(1) %219), !dbg !122
  %221 = call i1 @llvm.expect.i1(i1 %220, i1 0)
  br i1 %221, label %233, label %239
222:
  %223 = load i64, ptr %x
  %224 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %223), !dbg !125
  %225 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %224), !dbg !126
  %226 = call ptr @_bal_function_alloc_uniform_args(i64 1), !dbg !127
  %227 = getelementptr inbounds ptr addrspace(1), ptr %226, i64 0
  store ptr addrspace(1) %225, ptr %227
  %228 = load ptr addrspace(1), ptr %single
  %229 = call i1 @_bal_function_is_closure(ptr addrspace(1) %228), !dbg !128
  %230 = call i1 @llvm.expect.i1(i1 %229, i1 0)
  br i1 %230, label %243, label %249
231:
  %232 = load i64, ptr %7
  ret i64 %232
233:
  %234 = bitcast ptr %30 to ptr
  %235 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %234, i32 0, i32 3
  %236 = load i64, ptr %x
  %237 = bitcast ptr %34 to ptr
  %238 = call i64 %237(ptr %235, i64 %236), !dbg !123
  store i64 %238, ptr %7
  br label %242
239:
  %240 = load i64, ptr %x
  %241 = call i64 %34(i64 %240), !dbg !124
  store i64 %241, ptr %7
  br label %242
242:
  br label %231
243:
  %244 = bitcast ptr %30 to ptr
  %245 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %244, i32 0, i32 3
  %246 = load ptr, ptr %35
  %247 = call ptr addrspace(1) %246(ptr %34, ptr %226, i64 1, i1 1, ptr %245), !dbg !129
  %248 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %247), !dbg !130
  store i64 %248, ptr %7
  br label %254
249:
  %250 = addrspacecast ptr addrspace(1) null to ptr
  %251 = load ptr, ptr %35
  %252 = call ptr addrspace(1) %251(ptr %34, ptr %226, i64 1, i1 0, ptr %250), !dbg !131
  %253 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %252), !dbg !132
  store i64 %253, ptr %7
  br label %254
254:
  br label %231
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/assign4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"bar", linkageName:"_B_bar", scope: !1, file: !1, line: 15, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"fooBar", linkageName:"_B_fooBar", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 7, column: 16, scope: !5)
!15 = !DILocation(line: 9, column: 16, scope: !5)
!16 = !DILocation(line: 9, column: 15, scope: !5)
!17 = !DILocation(line: 9, column: 15, scope: !5)
!18 = !DILocation(line: 9, column: 15, scope: !5)
!19 = !DILocation(line: 9, column: 15, scope: !5)
!20 = !DILocation(line: 9, column: 15, scope: !5)
!21 = !DILocation(line: 9, column: 15, scope: !5)
!22 = !DILocation(line: 9, column: 15, scope: !5)
!23 = !DILocation(line: 9, column: 15, scope: !5)
!24 = !DILocation(line: 9, column: 15, scope: !5)
!25 = !DILocation(line: 9, column: 15, scope: !5)
!26 = !DILocation(line: 9, column: 15, scope: !5)
!27 = !DILocation(line: 9, column: 15, scope: !5)
!28 = !DILocation(line: 9, column: 15, scope: !5)
!29 = !DILocation(line: 9, column: 15, scope: !5)
!30 = !DILocation(line: 9, column: 15, scope: !5)
!31 = !DILocation(line: 9, column: 4, scope: !5)
!32 = !DILocation(line: 10, column: 30, scope: !5)
!33 = !DILocation(line: 10, column: 15, scope: !5)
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
!49 = !DILocation(line: 11, column: 30, scope: !5)
!50 = !DILocation(line: 11, column: 15, scope: !5)
!51 = !DILocation(line: 11, column: 15, scope: !5)
!52 = !DILocation(line: 11, column: 15, scope: !5)
!53 = !DILocation(line: 11, column: 15, scope: !5)
!54 = !DILocation(line: 11, column: 15, scope: !5)
!55 = !DILocation(line: 11, column: 15, scope: !5)
!56 = !DILocation(line: 11, column: 15, scope: !5)
!57 = !DILocation(line: 11, column: 15, scope: !5)
!58 = !DILocation(line: 11, column: 15, scope: !5)
!59 = !DILocation(line: 11, column: 15, scope: !5)
!60 = !DILocation(line: 11, column: 15, scope: !5)
!61 = !DILocation(line: 11, column: 15, scope: !5)
!62 = !DILocation(line: 11, column: 15, scope: !5)
!63 = !DILocation(line: 11, column: 15, scope: !5)
!64 = !DILocation(line: 11, column: 15, scope: !5)
!65 = !DILocation(line: 11, column: 4, scope: !5)
!66 = !DILocation(line: 12, column: 30, scope: !5)
!67 = !DILocation(line: 12, column: 15, scope: !5)
!68 = !DILocation(line: 12, column: 15, scope: !5)
!69 = !DILocation(line: 12, column: 15, scope: !5)
!70 = !DILocation(line: 12, column: 15, scope: !5)
!71 = !DILocation(line: 12, column: 15, scope: !5)
!72 = !DILocation(line: 12, column: 15, scope: !5)
!73 = !DILocation(line: 12, column: 15, scope: !5)
!74 = !DILocation(line: 12, column: 15, scope: !5)
!75 = !DILocation(line: 12, column: 15, scope: !5)
!76 = !DILocation(line: 12, column: 15, scope: !5)
!77 = !DILocation(line: 12, column: 15, scope: !5)
!78 = !DILocation(line: 12, column: 15, scope: !5)
!79 = !DILocation(line: 12, column: 15, scope: !5)
!80 = !DILocation(line: 12, column: 15, scope: !5)
!81 = !DILocation(line: 12, column: 15, scope: !5)
!82 = !DILocation(line: 12, column: 4, scope: !5)
!83 = !DILocation(line: 0, column: 0, scope: !7)
!84 = !DILocation(line: 15, column: 9, scope: !7)
!85 = !DILocation(line: 17, column: 0, scope: !7)
!86 = !DILocation(line: 0, column: 0, scope: !9)
!87 = !DILocation(line: 19, column: 9, scope: !9)
!88 = !DILocation(line: 21, column: 0, scope: !9)
!89 = !DILocation(line: 0, column: 0, scope: !11)
!90 = !DILocation(line: 23, column: 9, scope: !11)
!91 = !DILocation(line: 24, column: 9, scope: !11)
!92 = !DILocation(line: 24, column: 9, scope: !11)
!93 = !DILocation(line: 27, column: 15, scope: !11)
!94 = !DILocation(line: 27, column: 15, scope: !11)
!95 = !DILocation(line: 27, column: 15, scope: !11)
!96 = !DILocation(line: 27, column: 15, scope: !11)
!97 = !DILocation(line: 27, column: 15, scope: !11)
!98 = !DILocation(line: 27, column: 15, scope: !11)
!99 = !DILocation(line: 27, column: 15, scope: !11)
!100 = !DILocation(line: 27, column: 15, scope: !11)
!101 = !DILocation(line: 27, column: 15, scope: !11)
!102 = !DILocation(line: 27, column: 15, scope: !11)
!103 = !DILocation(line: 27, column: 15, scope: !11)
!104 = !DILocation(line: 27, column: 15, scope: !11)
!105 = !DILocation(line: 27, column: 15, scope: !11)
!106 = !DILocation(line: 28, column: 29, scope: !11)
!107 = !DILocation(line: 28, column: 29, scope: !11)
!108 = !DILocation(line: 29, column: 15, scope: !11)
!109 = !DILocation(line: 29, column: 15, scope: !11)
!110 = !DILocation(line: 29, column: 15, scope: !11)
!111 = !DILocation(line: 29, column: 15, scope: !11)
!112 = !DILocation(line: 29, column: 15, scope: !11)
!113 = !DILocation(line: 29, column: 15, scope: !11)
!114 = !DILocation(line: 29, column: 15, scope: !11)
!115 = !DILocation(line: 29, column: 15, scope: !11)
!116 = !DILocation(line: 29, column: 15, scope: !11)
!117 = !DILocation(line: 29, column: 15, scope: !11)
!118 = !DILocation(line: 29, column: 15, scope: !11)
!119 = !DILocation(line: 29, column: 15, scope: !11)
!120 = !DILocation(line: 29, column: 15, scope: !11)
!121 = !DILocation(line: 32, column: 0, scope: !11)
!122 = !DILocation(line: 25, column: 15, scope: !11)
!123 = !DILocation(line: 25, column: 15, scope: !11)
!124 = !DILocation(line: 25, column: 15, scope: !11)
!125 = !DILocation(line: 25, column: 15, scope: !11)
!126 = !DILocation(line: 25, column: 15, scope: !11)
!127 = !DILocation(line: 25, column: 15, scope: !11)
!128 = !DILocation(line: 25, column: 15, scope: !11)
!129 = !DILocation(line: 25, column: 15, scope: !11)
!130 = !DILocation(line: 25, column: 15, scope: !11)
!131 = !DILocation(line: 25, column: 15, scope: !11)
!132 = !DILocation(line: 25, column: 15, scope: !11)
