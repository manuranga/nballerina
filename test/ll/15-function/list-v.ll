@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@.func0 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @_B_foo}, align 8
@_Bi04root2 = external constant {i32}
@.func1 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root2, ptr @.anonFunction2}, align 8
@.func2 = internal unnamed_addr constant {ptr, ptr} {ptr @_Bi04root1, ptr @.anonFunction3}, align 8
@_Bi04root3 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1)) memory(none)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1), ptr addrspace(1)) memory(none)
declare i1 @_bal_function_is_closure(ptr addrspace(1))
declare i1 @llvm.expect.i1(i1, i1) nocallback nofree nosync nounwind willreturn memory(none)
declare ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1)) memory(none)
declare ptr @_bal_function_alloc_uniform_args(i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.smul.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define internal i64 @_B_foo(ptr addrspace(1) %0) !dbg !5 {
  %vals = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca ptr addrspace(1)
  %4 = alloca i8
  %5 = load ptr, ptr @_bal_stack_guard
  %6 = icmp ult ptr %4, %5
  br i1 %6, label %16, label %7
7:
  store ptr addrspace(1) %0, ptr %vals
  %8 = load ptr addrspace(1), ptr %vals
  %9 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %8, i64 72057594037927928)
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 1
  %12 = load i64, ptr addrspace(1) %11, align 8
  %13 = icmp ult i64 0, %12
  br i1 %13, label %18, label %21
14:
  %15 = load ptr addrspace(1), ptr %3
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !15
  unreachable
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 1028), !dbg !13
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !14
  unreachable
18:
  %19 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %8, i64 4)
  %20 = icmp ne ptr addrspace(1) %19, null
  br i1 %20, label %23, label %29
21:
  %22 = call ptr addrspace(1) @_bal_panic_construct(i64 1285), !dbg !13
  store ptr addrspace(1) %22, ptr %3
  br label %14
23:
  %24 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 3
  %25 = load ptr addrspace(1), ptr addrspace(1) %24, align 8
  %26 = bitcast ptr addrspace(1) %25 to ptr addrspace(1)
  %27 = getelementptr inbounds [0 x i64], ptr addrspace(1) %26, i64 0, i64 0
  %28 = load i64, ptr addrspace(1) %27, align 8
  store i64 %28, ptr %2
  br label %35
29:
  %30 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %10, i64 0, i32 0
  %31 = load ptr, ptr addrspace(1) %30, align 8
  %32 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %31, i64 0, i32 6
  %33 = load ptr, ptr %32, align 8
  %34 = call i64 %33(ptr addrspace(1) %8, i64 0)
  store i64 %34, ptr %2
  br label %35
35:
  %36 = load i64, ptr %2
  ret i64 %36
}
define void @_B04rootmain() !dbg !7 {
  %fs = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i64
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca i8
  %16 = load ptr, ptr @_bal_stack_guard
  %17 = icmp ult ptr %15, %16
  br i1 %17, label %40, label %18
18:
  %19 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 3), !dbg !18
  %20 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %19, i64 0, i32 3
  %21 = load ptr addrspace(1), ptr addrspace(1) %20, align 8
  %22 = bitcast ptr addrspace(1) %21 to ptr addrspace(1)
  %23 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func0 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !19
  %24 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %22, i64 0, i64 0
  store ptr addrspace(1) %23, ptr addrspace(1) %24
  %25 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %22, i64 0, i64 1
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func1 to ptr) to ptr addrspace(1)), i64 648518346341351428), ptr addrspace(1) %25
  %26 = call ptr addrspace(1) @_bal_tagged_clear_exact_ptr(ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.func2 to ptr) to ptr addrspace(1)), i64 648518346341351428)), !dbg !20
  %27 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %22, i64 0, i64 2
  store ptr addrspace(1) %26, ptr addrspace(1) %27
  %28 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %19, i64 0, i32 1
  store i64 3, ptr addrspace(1) %28
  %29 = bitcast ptr addrspace(1) %19 to ptr addrspace(1)
  %30 = getelementptr i8, ptr addrspace(1) %29, i64 864691128455135236
  store ptr addrspace(1) %30, ptr %1
  %31 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %31, ptr %fs
  %32 = load ptr addrspace(1), ptr %fs
  %33 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %32, i64 72057594037927928)
  %34 = bitcast ptr addrspace(1) %33 to ptr addrspace(1)
  %35 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 1
  %36 = load i64, ptr addrspace(1) %35, align 8
  %37 = icmp ult i64 0, %36
  br i1 %37, label %42, label %62
38:
  %39 = load ptr addrspace(1), ptr %14
  call void @_bal_panic(ptr addrspace(1) %39), !dbg !66
  unreachable
40:
  %41 = call ptr addrspace(1) @_bal_panic_construct(i64 2052), !dbg !16
  call void @_bal_panic(ptr addrspace(1) %41), !dbg !17
  unreachable
42:
  %43 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 0
  %44 = load ptr, ptr addrspace(1) %43, align 8
  %45 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %44, i64 0, i32 3
  %46 = load ptr, ptr %45, align 8
  %47 = call ptr addrspace(1) %46(ptr addrspace(1) %32, i64 0)
  %48 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %32, ptr addrspace(1) %47), !dbg !21
  store ptr addrspace(1) %48, ptr %2
  %49 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %49, ptr %f
  %50 = load ptr addrspace(1), ptr %f
  %51 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %50, i64 72057594037927928)
  %52 = addrspacecast ptr addrspace(1) %51 to ptr
  %53 = bitcast ptr %52 to ptr
  %54 = getelementptr inbounds {ptr, ptr}, ptr %53, i32 0, i32 0
  %55 = load ptr, ptr %54
  %56 = getelementptr inbounds {ptr, ptr}, ptr %53, i32 0, i32 1
  %57 = load ptr, ptr %56
  %58 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %55, i32 0, i32 1
  %59 = load ptr addrspace(1), ptr %f
  %60 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %59, i64 4)
  %61 = icmp ne ptr addrspace(1) %60, null
  br i1 %61, label %64, label %68
62:
  %63 = call ptr addrspace(1) @_bal_panic_construct(i64 3077), !dbg !16
  store ptr addrspace(1) %63, ptr %14
  br label %38
64:
  %65 = load ptr addrspace(1), ptr %f
  %66 = call i1 @_bal_function_is_closure(ptr addrspace(1) %65), !dbg !22
  %67 = call i1 @llvm.expect.i1(i1 %66, i1 0)
  br i1 %67, label %101, label %106
68:
  %69 = and i64 72057594037927935, 1
  %70 = or i64 2449958197289549824, %69
  %71 = getelementptr i8, ptr addrspace(1) null, i64 %70
  %72 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %71), !dbg !25
  %73 = and i64 72057594037927935, 2
  %74 = or i64 2449958197289549824, %73
  %75 = getelementptr i8, ptr addrspace(1) null, i64 %74
  %76 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %75), !dbg !26
  %77 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !27
  %78 = getelementptr inbounds ptr addrspace(1), ptr %77, i64 0
  store ptr addrspace(1) %72, ptr %78
  %79 = getelementptr inbounds ptr addrspace(1), ptr %77, i64 1
  store ptr addrspace(1) %76, ptr %79
  %80 = load ptr addrspace(1), ptr %f
  %81 = call i1 @_bal_function_is_closure(ptr addrspace(1) %80), !dbg !28
  %82 = call i1 @llvm.expect.i1(i1 %81, i1 0)
  br i1 %82, label %109, label %115
83:
  %84 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !33
  %85 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %84, i64 0, i32 3
  %86 = load ptr addrspace(1), ptr addrspace(1) %85, align 8
  %87 = bitcast ptr addrspace(1) %86 to ptr addrspace(1)
  %88 = load i64, ptr %3
  %89 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %88), !dbg !34
  %90 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %87, i64 0, i64 0
  store ptr addrspace(1) %89, ptr addrspace(1) %90
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %84, i64 0, i32 1
  store i64 1, ptr addrspace(1) %91
  %92 = bitcast ptr addrspace(1) %84 to ptr addrspace(1)
  %93 = getelementptr i8, ptr addrspace(1) %92, i64 864691128455135236
  store ptr addrspace(1) %93, ptr %4
  %94 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %94), !dbg !35
  store ptr addrspace(1) null, ptr %5
  %95 = load ptr addrspace(1), ptr %fs
  %96 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %95, i64 72057594037927928)
  %97 = bitcast ptr addrspace(1) %96 to ptr addrspace(1)
  %98 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %97, i64 0, i32 1
  %99 = load i64, ptr addrspace(1) %98, align 8
  %100 = icmp ult i64 1, %99
  br i1 %100, label %121, label %141
101:
  %102 = bitcast ptr %53 to ptr
  %103 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %102, i32 0, i32 3
  %104 = bitcast ptr %57 to ptr
  %105 = call i64 %104(ptr %103, i64 1, i64 2), !dbg !23
  store i64 %105, ptr %3
  br label %108
106:
  %107 = call i64 %57(i64 1, i64 2), !dbg !24
  store i64 %107, ptr %3
  br label %108
108:
  br label %83
109:
  %110 = bitcast ptr %53 to ptr
  %111 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %110, i32 0, i32 3
  %112 = load ptr, ptr %58
  %113 = call ptr addrspace(1) %112(ptr %57, ptr %77, i64 2, i1 1, ptr %111), !dbg !29
  %114 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %113), !dbg !30
  store i64 %114, ptr %3
  br label %120
115:
  %116 = addrspacecast ptr addrspace(1) null to ptr
  %117 = load ptr, ptr %58
  %118 = call ptr addrspace(1) %117(ptr %57, ptr %77, i64 2, i1 0, ptr %116), !dbg !31
  %119 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %118), !dbg !32
  store i64 %119, ptr %3
  br label %120
120:
  br label %83
121:
  %122 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %97, i64 0, i32 0
  %123 = load ptr, ptr addrspace(1) %122, align 8
  %124 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %123, i64 0, i32 3
  %125 = load ptr, ptr %124, align 8
  %126 = call ptr addrspace(1) %125(ptr addrspace(1) %95, i64 1)
  %127 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %95, ptr addrspace(1) %126), !dbg !36
  store ptr addrspace(1) %127, ptr %6
  %128 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %128, ptr %f
  %129 = load ptr addrspace(1), ptr %f
  %130 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %129, i64 72057594037927928)
  %131 = addrspacecast ptr addrspace(1) %130 to ptr
  %132 = bitcast ptr %131 to ptr
  %133 = getelementptr inbounds {ptr, ptr}, ptr %132, i32 0, i32 0
  %134 = load ptr, ptr %133
  %135 = getelementptr inbounds {ptr, ptr}, ptr %132, i32 0, i32 1
  %136 = load ptr, ptr %135
  %137 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %134, i32 0, i32 1
  %138 = load ptr addrspace(1), ptr %f
  %139 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %138, i64 4)
  %140 = icmp ne ptr addrspace(1) %139, null
  br i1 %140, label %143, label %147
141:
  %142 = call ptr addrspace(1) @_bal_panic_construct(i64 3589), !dbg !16
  store ptr addrspace(1) %142, ptr %14
  br label %38
143:
  %144 = load ptr addrspace(1), ptr %f
  %145 = call i1 @_bal_function_is_closure(ptr addrspace(1) %144), !dbg !37
  %146 = call i1 @llvm.expect.i1(i1 %145, i1 0)
  br i1 %146, label %180, label %185
147:
  %148 = and i64 72057594037927935, 1
  %149 = or i64 2449958197289549824, %148
  %150 = getelementptr i8, ptr addrspace(1) null, i64 %149
  %151 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %150), !dbg !40
  %152 = and i64 72057594037927935, 2
  %153 = or i64 2449958197289549824, %152
  %154 = getelementptr i8, ptr addrspace(1) null, i64 %153
  %155 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %154), !dbg !41
  %156 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !42
  %157 = getelementptr inbounds ptr addrspace(1), ptr %156, i64 0
  store ptr addrspace(1) %151, ptr %157
  %158 = getelementptr inbounds ptr addrspace(1), ptr %156, i64 1
  store ptr addrspace(1) %155, ptr %158
  %159 = load ptr addrspace(1), ptr %f
  %160 = call i1 @_bal_function_is_closure(ptr addrspace(1) %159), !dbg !43
  %161 = call i1 @llvm.expect.i1(i1 %160, i1 0)
  br i1 %161, label %188, label %194
162:
  %163 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !48
  %164 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %163, i64 0, i32 3
  %165 = load ptr addrspace(1), ptr addrspace(1) %164, align 8
  %166 = bitcast ptr addrspace(1) %165 to ptr addrspace(1)
  %167 = load i64, ptr %7
  %168 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %167), !dbg !49
  %169 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %166, i64 0, i64 0
  store ptr addrspace(1) %168, ptr addrspace(1) %169
  %170 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %163, i64 0, i32 1
  store i64 1, ptr addrspace(1) %170
  %171 = bitcast ptr addrspace(1) %163 to ptr addrspace(1)
  %172 = getelementptr i8, ptr addrspace(1) %171, i64 864691128455135236
  store ptr addrspace(1) %172, ptr %8
  %173 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %173), !dbg !50
  store ptr addrspace(1) null, ptr %9
  %174 = load ptr addrspace(1), ptr %fs
  %175 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %174, i64 72057594037927928)
  %176 = bitcast ptr addrspace(1) %175 to ptr addrspace(1)
  %177 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %176, i64 0, i32 1
  %178 = load i64, ptr addrspace(1) %177, align 8
  %179 = icmp ult i64 2, %178
  br i1 %179, label %200, label %220
180:
  %181 = bitcast ptr %132 to ptr
  %182 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %181, i32 0, i32 3
  %183 = bitcast ptr %136 to ptr
  %184 = call i64 %183(ptr %182, i64 1, i64 2), !dbg !38
  store i64 %184, ptr %7
  br label %187
185:
  %186 = call i64 %136(i64 1, i64 2), !dbg !39
  store i64 %186, ptr %7
  br label %187
187:
  br label %162
188:
  %189 = bitcast ptr %132 to ptr
  %190 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %189, i32 0, i32 3
  %191 = load ptr, ptr %137
  %192 = call ptr addrspace(1) %191(ptr %136, ptr %156, i64 2, i1 1, ptr %190), !dbg !44
  %193 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %192), !dbg !45
  store i64 %193, ptr %7
  br label %199
194:
  %195 = addrspacecast ptr addrspace(1) null to ptr
  %196 = load ptr, ptr %137
  %197 = call ptr addrspace(1) %196(ptr %136, ptr %156, i64 2, i1 0, ptr %195), !dbg !46
  %198 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %197), !dbg !47
  store i64 %198, ptr %7
  br label %199
199:
  br label %162
200:
  %201 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %176, i64 0, i32 0
  %202 = load ptr, ptr addrspace(1) %201, align 8
  %203 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %202, i64 0, i32 3
  %204 = load ptr, ptr %203, align 8
  %205 = call ptr addrspace(1) %204(ptr addrspace(1) %174, i64 2)
  %206 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_ptr(ptr addrspace(1) %174, ptr addrspace(1) %205), !dbg !51
  store ptr addrspace(1) %206, ptr %10
  %207 = load ptr addrspace(1), ptr %10
  store ptr addrspace(1) %207, ptr %f
  %208 = load ptr addrspace(1), ptr %f
  %209 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %208, i64 72057594037927928)
  %210 = addrspacecast ptr addrspace(1) %209 to ptr
  %211 = bitcast ptr %210 to ptr
  %212 = getelementptr inbounds {ptr, ptr}, ptr %211, i32 0, i32 0
  %213 = load ptr, ptr %212
  %214 = getelementptr inbounds {ptr, ptr}, ptr %211, i32 0, i32 1
  %215 = load ptr, ptr %214
  %216 = getelementptr inbounds {i32, ptr, i64, i64, i64, ptr}, ptr %213, i32 0, i32 1
  %217 = load ptr addrspace(1), ptr %f
  %218 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %217, i64 4)
  %219 = icmp ne ptr addrspace(1) %218, null
  br i1 %219, label %222, label %226
220:
  %221 = call ptr addrspace(1) @_bal_panic_construct(i64 4101), !dbg !16
  store ptr addrspace(1) %221, ptr %14
  br label %38
222:
  %223 = load ptr addrspace(1), ptr %f
  %224 = call i1 @_bal_function_is_closure(ptr addrspace(1) %223), !dbg !52
  %225 = call i1 @llvm.expect.i1(i1 %224, i1 0)
  br i1 %225, label %253, label %258
226:
  %227 = and i64 72057594037927935, 1
  %228 = or i64 2449958197289549824, %227
  %229 = getelementptr i8, ptr addrspace(1) null, i64 %228
  %230 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %229), !dbg !55
  %231 = and i64 72057594037927935, 2
  %232 = or i64 2449958197289549824, %231
  %233 = getelementptr i8, ptr addrspace(1) null, i64 %232
  %234 = call ptr addrspace(1) @_bal_tagged_clear_exact_any(ptr addrspace(1) %233), !dbg !56
  %235 = call ptr @_bal_function_alloc_uniform_args(i64 2), !dbg !57
  %236 = getelementptr inbounds ptr addrspace(1), ptr %235, i64 0
  store ptr addrspace(1) %230, ptr %236
  %237 = getelementptr inbounds ptr addrspace(1), ptr %235, i64 1
  store ptr addrspace(1) %234, ptr %237
  %238 = load ptr addrspace(1), ptr %f
  %239 = call i1 @_bal_function_is_closure(ptr addrspace(1) %238), !dbg !58
  %240 = call i1 @llvm.expect.i1(i1 %239, i1 0)
  br i1 %240, label %261, label %267
241:
  %242 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root3, i64 1), !dbg !63
  %243 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %242, i64 0, i32 3
  %244 = load ptr addrspace(1), ptr addrspace(1) %243, align 8
  %245 = bitcast ptr addrspace(1) %244 to ptr addrspace(1)
  %246 = load i64, ptr %11
  %247 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %246), !dbg !64
  %248 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %245, i64 0, i64 0
  store ptr addrspace(1) %247, ptr addrspace(1) %248
  %249 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %242, i64 0, i32 1
  store i64 1, ptr addrspace(1) %249
  %250 = bitcast ptr addrspace(1) %242 to ptr addrspace(1)
  %251 = getelementptr i8, ptr addrspace(1) %250, i64 864691128455135236
  store ptr addrspace(1) %251, ptr %12
  %252 = load ptr addrspace(1), ptr %12
  call void @_Bb02ioprintln(ptr addrspace(1) %252), !dbg !65
  store ptr addrspace(1) null, ptr %13
  ret void
253:
  %254 = bitcast ptr %211 to ptr
  %255 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %254, i32 0, i32 3
  %256 = bitcast ptr %215 to ptr
  %257 = call i64 %256(ptr %255, i64 1, i64 2), !dbg !53
  store i64 %257, ptr %11
  br label %260
258:
  %259 = call i64 %215(i64 1, i64 2), !dbg !54
  store i64 %259, ptr %11
  br label %260
260:
  br label %241
261:
  %262 = bitcast ptr %211 to ptr
  %263 = getelementptr inbounds {ptr, ptr, i64, ptr addrspace(1)}, ptr %262, i32 0, i32 3
  %264 = load ptr, ptr %216
  %265 = call ptr addrspace(1) %264(ptr %215, ptr %235, i64 2, i1 1, ptr %263), !dbg !59
  %266 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %265), !dbg !60
  store i64 %266, ptr %11
  br label %272
267:
  %268 = addrspacecast ptr addrspace(1) null to ptr
  %269 = load ptr, ptr %216
  %270 = call ptr addrspace(1) %269(ptr %215, ptr %235, i64 2, i1 0, ptr %268), !dbg !61
  %271 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %270), !dbg !62
  store i64 %271, ptr %11
  br label %272
272:
  br label %241
}
define internal i64 @.anonFunction2(i64 %0, i64 %1) !dbg !9 {
  %a = alloca i64
  %b = alloca i64
  %3 = alloca i64
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %15, label %8
8:
  store i64 %0, ptr %a
  store i64 %1, ptr %b
  %9 = load i64, ptr %a
  %10 = load i64, ptr %b
  %11 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %9, i64 %10)
  %12 = extractvalue {i64, i1} %11, 1
  br i1 %12, label %20, label %17
13:
  %14 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %14), !dbg !69
  unreachable
15:
  %16 = call ptr addrspace(1) @_bal_panic_construct(i64 2308), !dbg !67
  call void @_bal_panic(ptr addrspace(1) %16), !dbg !68
  unreachable
17:
  %18 = extractvalue {i64, i1} %11, 0
  store i64 %18, ptr %3
  %19 = load i64, ptr %3
  ret i64 %19
20:
  %21 = call ptr addrspace(1) @_bal_panic_construct(i64 2305), !dbg !67
  store ptr addrspace(1) %21, ptr %4
  br label %13
}
define internal i64 @.anonFunction3(ptr addrspace(1) %0) !dbg !11 {
  %vals = alloca ptr addrspace(1)
  %2 = alloca i64
  %3 = alloca i64
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca i8
  %7 = load ptr, ptr @_bal_stack_guard
  %8 = icmp ult ptr %6, %7
  br i1 %8, label %18, label %9
9:
  store ptr addrspace(1) %0, ptr %vals
  %10 = load ptr addrspace(1), ptr %vals
  %11 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %10, i64 72057594037927928)
  %12 = bitcast ptr addrspace(1) %11 to ptr addrspace(1)
  %13 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %12, i64 0, i32 1
  %14 = load i64, ptr addrspace(1) %13, align 8
  %15 = icmp ult i64 0, %14
  br i1 %15, label %20, label %23
16:
  %17 = load ptr addrspace(1), ptr %5
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !72
  unreachable
18:
  %19 = call ptr addrspace(1) @_bal_panic_construct(i64 2564), !dbg !70
  call void @_bal_panic(ptr addrspace(1) %19), !dbg !71
  unreachable
20:
  %21 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %10, i64 4)
  %22 = icmp ne ptr addrspace(1) %21, null
  br i1 %22, label %25, label %31
23:
  %24 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !70
  store ptr addrspace(1) %24, ptr %5
  br label %16
25:
  %26 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %12, i64 0, i32 3
  %27 = load ptr addrspace(1), ptr addrspace(1) %26, align 8
  %28 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %29 = getelementptr inbounds [0 x i64], ptr addrspace(1) %28, i64 0, i64 0
  %30 = load i64, ptr addrspace(1) %29, align 8
  store i64 %30, ptr %2
  br label %37
31:
  %32 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %12, i64 0, i32 0
  %33 = load ptr, ptr addrspace(1) %32, align 8
  %34 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %33, i64 0, i32 6
  %35 = load ptr, ptr %34, align 8
  %36 = call i64 %35(ptr addrspace(1) %10, i64 0)
  store i64 %36, ptr %2
  br label %37
37:
  %38 = load ptr addrspace(1), ptr %vals
  %39 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %38, i64 72057594037927928)
  %40 = bitcast ptr addrspace(1) %39 to ptr addrspace(1)
  %41 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 1
  %42 = load i64, ptr addrspace(1) %41, align 8
  %43 = icmp ult i64 1, %42
  br i1 %43, label %44, label %47
44:
  %45 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %38, i64 4)
  %46 = icmp ne ptr addrspace(1) %45, null
  br i1 %46, label %49, label %55
47:
  %48 = call ptr addrspace(1) @_bal_panic_construct(i64 2565), !dbg !70
  store ptr addrspace(1) %48, ptr %5
  br label %16
49:
  %50 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 3
  %51 = load ptr addrspace(1), ptr addrspace(1) %50, align 8
  %52 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %53 = getelementptr inbounds [0 x i64], ptr addrspace(1) %52, i64 0, i64 1
  %54 = load i64, ptr addrspace(1) %53, align 8
  store i64 %54, ptr %3
  br label %61
55:
  %56 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %40, i64 0, i32 0
  %57 = load ptr, ptr addrspace(1) %56, align 8
  %58 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %57, i64 0, i32 6
  %59 = load ptr, ptr %58, align 8
  %60 = call i64 %59(ptr addrspace(1) %38, i64 1)
  store i64 %60, ptr %3
  br label %61
61:
  %62 = load i64, ptr %2
  %63 = load i64, ptr %3
  %64 = call {i64, i1} @llvm.smul.with.overflow.i64.i64(i64 %62, i64 %63)
  %65 = extractvalue {i64, i1} %64, 1
  br i1 %65, label %69, label %66
66:
  %67 = extractvalue {i64, i1} %64, 0
  store i64 %67, ptr %4
  %68 = load i64, ptr %4
  ret i64 %68
69:
  %70 = call ptr addrspace(1) @_bal_panic_construct(i64 2561), !dbg !70
  store ptr addrspace(1) %70, ptr %5
  br label %16
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-function/list-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"foo", linkageName:"_B_foo", scope: !1, file: !1, line: 4, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 8, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:".anonFunction2", linkageName:".anonFunction2", scope: !1, file: !1, line: 9, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:".anonFunction3", linkageName:".anonFunction3", scope: !1, file: !1, line: 10, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = !DILocation(line: 0, column: 0, scope: !5)
!14 = !DILocation(line: 4, column: 9, scope: !5)
!15 = !DILocation(line: 6, column: 0, scope: !5)
!16 = !DILocation(line: 0, column: 0, scope: !7)
!17 = !DILocation(line: 8, column: 16, scope: !7)
!18 = !DILocation(line: 9, column: 10, scope: !7)
!19 = !DILocation(line: 9, column: 10, scope: !7)
!20 = !DILocation(line: 9, column: 10, scope: !7)
!21 = !DILocation(line: 12, column: 12, scope: !7)
!22 = !DILocation(line: 13, column: 15, scope: !7)
!23 = !DILocation(line: 13, column: 15, scope: !7)
!24 = !DILocation(line: 13, column: 15, scope: !7)
!25 = !DILocation(line: 13, column: 15, scope: !7)
!26 = !DILocation(line: 13, column: 15, scope: !7)
!27 = !DILocation(line: 13, column: 15, scope: !7)
!28 = !DILocation(line: 13, column: 15, scope: !7)
!29 = !DILocation(line: 13, column: 15, scope: !7)
!30 = !DILocation(line: 13, column: 15, scope: !7)
!31 = !DILocation(line: 13, column: 15, scope: !7)
!32 = !DILocation(line: 13, column: 15, scope: !7)
!33 = !DILocation(line: 13, column: 15, scope: !7)
!34 = !DILocation(line: 13, column: 15, scope: !7)
!35 = !DILocation(line: 13, column: 4, scope: !7)
!36 = !DILocation(line: 14, column: 10, scope: !7)
!37 = !DILocation(line: 15, column: 15, scope: !7)
!38 = !DILocation(line: 15, column: 15, scope: !7)
!39 = !DILocation(line: 15, column: 15, scope: !7)
!40 = !DILocation(line: 15, column: 15, scope: !7)
!41 = !DILocation(line: 15, column: 15, scope: !7)
!42 = !DILocation(line: 15, column: 15, scope: !7)
!43 = !DILocation(line: 15, column: 15, scope: !7)
!44 = !DILocation(line: 15, column: 15, scope: !7)
!45 = !DILocation(line: 15, column: 15, scope: !7)
!46 = !DILocation(line: 15, column: 15, scope: !7)
!47 = !DILocation(line: 15, column: 15, scope: !7)
!48 = !DILocation(line: 15, column: 15, scope: !7)
!49 = !DILocation(line: 15, column: 15, scope: !7)
!50 = !DILocation(line: 15, column: 4, scope: !7)
!51 = !DILocation(line: 16, column: 10, scope: !7)
!52 = !DILocation(line: 17, column: 15, scope: !7)
!53 = !DILocation(line: 17, column: 15, scope: !7)
!54 = !DILocation(line: 17, column: 15, scope: !7)
!55 = !DILocation(line: 17, column: 15, scope: !7)
!56 = !DILocation(line: 17, column: 15, scope: !7)
!57 = !DILocation(line: 17, column: 15, scope: !7)
!58 = !DILocation(line: 17, column: 15, scope: !7)
!59 = !DILocation(line: 17, column: 15, scope: !7)
!60 = !DILocation(line: 17, column: 15, scope: !7)
!61 = !DILocation(line: 17, column: 15, scope: !7)
!62 = !DILocation(line: 17, column: 15, scope: !7)
!63 = !DILocation(line: 17, column: 15, scope: !7)
!64 = !DILocation(line: 17, column: 15, scope: !7)
!65 = !DILocation(line: 17, column: 4, scope: !7)
!66 = !DILocation(line: 18, column: 0, scope: !7)
!67 = !DILocation(line: 0, column: 0, scope: !9)
!68 = !DILocation(line: 9, column: 16, scope: !9)
!69 = !DILocation(line: 9, column: 68, scope: !9)
!70 = !DILocation(line: 0, column: 0, scope: !11)
!71 = !DILocation(line: 10, column: 13, scope: !11)
!72 = !DILocation(line: 10, column: 75, scope: !11)
