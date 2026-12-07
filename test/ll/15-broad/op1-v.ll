@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bt04root3 = external constant {i32, i32, [0 x ptr]}
@_Bi04root4 = external constant {i32}
@_Bi04root5 = external constant {i32}
@_Bt04root6 = external constant {i32, i32, [0 x ptr]}
@_Bt04root7 = external constant {i32, i32, [0 x ptr]}
@_Bi04root6 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
define void @_B04rootmain() !dbg !5 {
  %x = alloca i64
  %t = alloca i1
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i1
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca i1
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i1
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca i1
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca i1
  %25 = alloca ptr addrspace(1)
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %29 = alloca ptr addrspace(1)
  %30 = alloca ptr addrspace(1)
  %31 = alloca i1
  %32 = alloca ptr addrspace(1)
  %33 = alloca ptr addrspace(1)
  %34 = alloca ptr addrspace(1)
  %35 = alloca i1
  %36 = alloca ptr addrspace(1)
  %37 = alloca ptr addrspace(1)
  %i = alloca i64
  %38 = alloca ptr addrspace(1)
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %41 = alloca ptr addrspace(1)
  %42 = alloca ptr addrspace(1)
  %43 = alloca ptr addrspace(1)
  %44 = alloca ptr addrspace(1)
  %45 = alloca i1
  %46 = alloca ptr addrspace(1)
  %47 = alloca ptr addrspace(1)
  %48 = alloca i8
  %49 = load ptr, ptr @_bal_stack_guard
  %50 = icmp ult ptr %48, %49
  br i1 %50, label %395, label %51
51:
  store i64 1, ptr %x
  store i1 1, ptr %t
  %52 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 3), !dbg !9
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 3
  %54 = load ptr addrspace(1), ptr addrspace(1) %53, align 8
  %55 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %56 = and i64 72057594037927935, -1
  %57 = or i64 2449958197289549824, %56
  %58 = getelementptr i8, ptr addrspace(1) null, i64 %57
  %59 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 0
  store ptr addrspace(1) %58, ptr addrspace(1) %59
  %60 = and i64 72057594037927935, -2
  %61 = or i64 2449958197289549824, %60
  %62 = getelementptr i8, ptr addrspace(1) null, i64 %61
  %63 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 1
  store ptr addrspace(1) %62, ptr addrspace(1) %63
  %64 = and i64 72057594037927935, 2
  %65 = or i64 2449958197289549824, %64
  %66 = getelementptr i8, ptr addrspace(1) null, i64 %65
  %67 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 2
  store ptr addrspace(1) %66, ptr addrspace(1) %67
  %68 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 1
  store i64 3, ptr addrspace(1) %68
  %69 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %70 = getelementptr i8, ptr addrspace(1) %69, i64 864691128455135236
  store ptr addrspace(1) %70, ptr %1
  %71 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !10
  %72 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %71, i64 0, i32 3
  %73 = load ptr addrspace(1), ptr addrspace(1) %72, align 8
  %74 = bitcast ptr addrspace(1) %73 to ptr addrspace(1)
  %75 = zext i1 1 to i64
  %76 = or i64 %75, 72057594037927936
  %77 = getelementptr i8, ptr addrspace(1) null, i64 %76
  %78 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %74, i64 0, i64 0
  store ptr addrspace(1) %77, ptr addrspace(1) %78
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %71, i64 0, i32 1
  store i64 1, ptr addrspace(1) %79
  %80 = bitcast ptr addrspace(1) %71 to ptr addrspace(1)
  %81 = getelementptr i8, ptr addrspace(1) %80, i64 864691128455135236
  store ptr addrspace(1) %81, ptr %2
  %82 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %82), !dbg !11
  store ptr addrspace(1) null, ptr %3
  %83 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !12
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 3
  %85 = load ptr addrspace(1), ptr addrspace(1) %84, align 8
  %86 = bitcast ptr addrspace(1) %85 to ptr addrspace(1)
  %87 = and i64 72057594037927935, 2
  %88 = or i64 2449958197289549824, %87
  %89 = getelementptr i8, ptr addrspace(1) null, i64 %88
  %90 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %86, i64 0, i64 0
  store ptr addrspace(1) %89, ptr addrspace(1) %90
  %91 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 1
  store i64 1, ptr addrspace(1) %91
  %92 = bitcast ptr addrspace(1) %83 to ptr addrspace(1)
  %93 = getelementptr i8, ptr addrspace(1) %92, i64 864691128455135236
  store ptr addrspace(1) %93, ptr %4
  %94 = load ptr addrspace(1), ptr %4
  %95 = call i1 @_bal_type_contains(ptr @_Bt04root3, ptr addrspace(1) %94), !dbg !13
  store i1 %95, ptr %5
  %96 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !14
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %96, i64 0, i32 3
  %98 = load ptr addrspace(1), ptr addrspace(1) %97, align 8
  %99 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %100 = load i1, ptr %5
  %101 = zext i1 %100 to i64
  %102 = or i64 %101, 72057594037927936
  %103 = getelementptr i8, ptr addrspace(1) null, i64 %102
  %104 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %99, i64 0, i64 0
  store ptr addrspace(1) %103, ptr addrspace(1) %104
  %105 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %96, i64 0, i32 1
  store i64 1, ptr addrspace(1) %105
  %106 = bitcast ptr addrspace(1) %96 to ptr addrspace(1)
  %107 = getelementptr i8, ptr addrspace(1) %106, i64 864691128455135236
  store ptr addrspace(1) %107, ptr %6
  %108 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %108), !dbg !15
  store ptr addrspace(1) null, ptr %7
  %109 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 4), !dbg !16
  %110 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %109, i64 0, i32 3
  %111 = load ptr addrspace(1), ptr addrspace(1) %110, align 8
  %112 = bitcast ptr addrspace(1) %111 to ptr addrspace(1)
  %113 = zext i1 0 to i64
  %114 = or i64 %113, 72057594037927936
  %115 = getelementptr i8, ptr addrspace(1) null, i64 %114
  %116 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %112, i64 0, i64 0
  store ptr addrspace(1) %115, ptr addrspace(1) %116
  %117 = zext i1 1 to i64
  %118 = or i64 %117, 72057594037927936
  %119 = getelementptr i8, ptr addrspace(1) null, i64 %118
  %120 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %112, i64 0, i64 1
  store ptr addrspace(1) %119, ptr addrspace(1) %120
  %121 = zext i1 0 to i64
  %122 = or i64 %121, 72057594037927936
  %123 = getelementptr i8, ptr addrspace(1) null, i64 %122
  %124 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %112, i64 0, i64 2
  store ptr addrspace(1) %123, ptr addrspace(1) %124
  %125 = zext i1 1 to i64
  %126 = or i64 %125, 72057594037927936
  %127 = getelementptr i8, ptr addrspace(1) null, i64 %126
  %128 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %112, i64 0, i64 3
  store ptr addrspace(1) %127, ptr addrspace(1) %128
  %129 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %109, i64 0, i32 1
  store i64 4, ptr addrspace(1) %129
  %130 = bitcast ptr addrspace(1) %109 to ptr addrspace(1)
  %131 = getelementptr i8, ptr addrspace(1) %130, i64 864691128455135236
  store ptr addrspace(1) %131, ptr %8
  %132 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !17
  %133 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %132, i64 0, i32 3
  %134 = load ptr addrspace(1), ptr addrspace(1) %133, align 8
  %135 = bitcast ptr addrspace(1) %134 to ptr addrspace(1)
  %136 = zext i1 1 to i64
  %137 = or i64 %136, 72057594037927936
  %138 = getelementptr i8, ptr addrspace(1) null, i64 %137
  %139 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %135, i64 0, i64 0
  store ptr addrspace(1) %138, ptr addrspace(1) %139
  %140 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %132, i64 0, i32 1
  store i64 1, ptr addrspace(1) %140
  %141 = bitcast ptr addrspace(1) %132 to ptr addrspace(1)
  %142 = getelementptr i8, ptr addrspace(1) %141, i64 864691128455135236
  store ptr addrspace(1) %142, ptr %9
  %143 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %143), !dbg !18
  store ptr addrspace(1) null, ptr %10
  %144 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !19
  %145 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %144, i64 0, i32 3
  %146 = load ptr addrspace(1), ptr addrspace(1) %145, align 8
  %147 = bitcast ptr addrspace(1) %146 to ptr addrspace(1)
  %148 = zext i1 1 to i64
  %149 = or i64 %148, 72057594037927936
  %150 = getelementptr i8, ptr addrspace(1) null, i64 %149
  %151 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %147, i64 0, i64 0
  store ptr addrspace(1) %150, ptr addrspace(1) %151
  %152 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %144, i64 0, i32 1
  store i64 1, ptr addrspace(1) %152
  %153 = bitcast ptr addrspace(1) %144 to ptr addrspace(1)
  %154 = getelementptr i8, ptr addrspace(1) %153, i64 864691128455135236
  store ptr addrspace(1) %154, ptr %11
  %155 = load ptr addrspace(1), ptr %11
  %156 = call i1 @_bal_type_contains(ptr @_Bt04root6, ptr addrspace(1) %155), !dbg !20
  store i1 %156, ptr %12
  %157 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !21
  %158 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %157, i64 0, i32 3
  %159 = load ptr addrspace(1), ptr addrspace(1) %158, align 8
  %160 = bitcast ptr addrspace(1) %159 to ptr addrspace(1)
  %161 = load i1, ptr %12
  %162 = zext i1 %161 to i64
  %163 = or i64 %162, 72057594037927936
  %164 = getelementptr i8, ptr addrspace(1) null, i64 %163
  %165 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %160, i64 0, i64 0
  store ptr addrspace(1) %164, ptr addrspace(1) %165
  %166 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %157, i64 0, i32 1
  store i64 1, ptr addrspace(1) %166
  %167 = bitcast ptr addrspace(1) %157 to ptr addrspace(1)
  %168 = getelementptr i8, ptr addrspace(1) %167, i64 864691128455135236
  store ptr addrspace(1) %168, ptr %13
  %169 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %169), !dbg !22
  store ptr addrspace(1) null, ptr %14
  %170 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !23
  %171 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 3
  %172 = load ptr addrspace(1), ptr addrspace(1) %171, align 8
  %173 = bitcast ptr addrspace(1) %172 to ptr addrspace(1)
  %174 = zext i1 1 to i64
  %175 = or i64 %174, 72057594037927936
  %176 = getelementptr i8, ptr addrspace(1) null, i64 %175
  %177 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %173, i64 0, i64 0
  store ptr addrspace(1) %176, ptr addrspace(1) %177
  %178 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 1
  store i64 1, ptr addrspace(1) %178
  %179 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %180 = getelementptr i8, ptr addrspace(1) %179, i64 864691128455135236
  store ptr addrspace(1) %180, ptr %15
  %181 = load ptr addrspace(1), ptr %15
  %182 = call i1 @_bal_type_contains(ptr @_Bt04root6, ptr addrspace(1) %181), !dbg !24
  store i1 %182, ptr %16
  %183 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %184 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i64 0, i32 3
  %185 = load ptr addrspace(1), ptr addrspace(1) %184, align 8
  %186 = bitcast ptr addrspace(1) %185 to ptr addrspace(1)
  %187 = load i1, ptr %16
  %188 = zext i1 %187 to i64
  %189 = or i64 %188, 72057594037927936
  %190 = getelementptr i8, ptr addrspace(1) null, i64 %189
  %191 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %186, i64 0, i64 0
  store ptr addrspace(1) %190, ptr addrspace(1) %191
  %192 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i64 0, i32 1
  store i64 1, ptr addrspace(1) %192
  %193 = bitcast ptr addrspace(1) %183 to ptr addrspace(1)
  %194 = getelementptr i8, ptr addrspace(1) %193, i64 864691128455135236
  store ptr addrspace(1) %194, ptr %17
  %195 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %195), !dbg !26
  store ptr addrspace(1) null, ptr %18
  %196 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !27
  %197 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 3
  %198 = load ptr addrspace(1), ptr addrspace(1) %197, align 8
  %199 = bitcast ptr addrspace(1) %198 to ptr addrspace(1)
  %200 = zext i1 1 to i64
  %201 = or i64 %200, 72057594037927936
  %202 = getelementptr i8, ptr addrspace(1) null, i64 %201
  %203 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %199, i64 0, i64 0
  store ptr addrspace(1) %202, ptr addrspace(1) %203
  %204 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 1
  store i64 1, ptr addrspace(1) %204
  %205 = bitcast ptr addrspace(1) %196 to ptr addrspace(1)
  %206 = getelementptr i8, ptr addrspace(1) %205, i64 864691128455135236
  store ptr addrspace(1) %206, ptr %19
  %207 = load ptr addrspace(1), ptr %19
  %208 = call i1 @_bal_type_contains(ptr @_Bt04root6, ptr addrspace(1) %207), !dbg !28
  store i1 %208, ptr %20
  %209 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %210 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 3
  %211 = load ptr addrspace(1), ptr addrspace(1) %210, align 8
  %212 = bitcast ptr addrspace(1) %211 to ptr addrspace(1)
  %213 = load i1, ptr %20
  %214 = zext i1 %213 to i64
  %215 = or i64 %214, 72057594037927936
  %216 = getelementptr i8, ptr addrspace(1) null, i64 %215
  %217 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %212, i64 0, i64 0
  store ptr addrspace(1) %216, ptr addrspace(1) %217
  %218 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 1
  store i64 1, ptr addrspace(1) %218
  %219 = bitcast ptr addrspace(1) %209 to ptr addrspace(1)
  %220 = getelementptr i8, ptr addrspace(1) %219, i64 864691128455135236
  store ptr addrspace(1) %220, ptr %21
  %221 = load ptr addrspace(1), ptr %21
  call void @_Bb02ioprintln(ptr addrspace(1) %221), !dbg !30
  store ptr addrspace(1) null, ptr %22
  %222 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !31
  %223 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 3
  %224 = load ptr addrspace(1), ptr addrspace(1) %223, align 8
  %225 = bitcast ptr addrspace(1) %224 to ptr addrspace(1)
  %226 = zext i1 0 to i64
  %227 = or i64 %226, 72057594037927936
  %228 = getelementptr i8, ptr addrspace(1) null, i64 %227
  %229 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %225, i64 0, i64 0
  store ptr addrspace(1) %228, ptr addrspace(1) %229
  %230 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 1
  store i64 1, ptr addrspace(1) %230
  %231 = bitcast ptr addrspace(1) %222 to ptr addrspace(1)
  %232 = getelementptr i8, ptr addrspace(1) %231, i64 864691128455135236
  store ptr addrspace(1) %232, ptr %23
  %233 = load ptr addrspace(1), ptr %23
  %234 = call i1 @_bal_type_contains(ptr @_Bt04root7, ptr addrspace(1) %233), !dbg !32
  store i1 %234, ptr %24
  %235 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %236 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %235, i64 0, i32 3
  %237 = load ptr addrspace(1), ptr addrspace(1) %236, align 8
  %238 = bitcast ptr addrspace(1) %237 to ptr addrspace(1)
  %239 = load i1, ptr %24
  %240 = zext i1 %239 to i64
  %241 = or i64 %240, 72057594037927936
  %242 = getelementptr i8, ptr addrspace(1) null, i64 %241
  %243 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %238, i64 0, i64 0
  store ptr addrspace(1) %242, ptr addrspace(1) %243
  %244 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %235, i64 0, i32 1
  store i64 1, ptr addrspace(1) %244
  %245 = bitcast ptr addrspace(1) %235 to ptr addrspace(1)
  %246 = getelementptr i8, ptr addrspace(1) %245, i64 864691128455135236
  store ptr addrspace(1) %246, ptr %25
  %247 = load ptr addrspace(1), ptr %25
  call void @_Bb02ioprintln(ptr addrspace(1) %247), !dbg !34
  store ptr addrspace(1) null, ptr %26
  %248 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root6, i64 1), !dbg !35
  %249 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %248, i64 0, i32 3
  %250 = load ptr addrspace(1), ptr addrspace(1) %249, align 8
  %251 = bitcast ptr addrspace(1) %250 to ptr addrspace(1)
  %252 = zext i1 1 to i64
  %253 = or i64 %252, 72057594037927936
  %254 = getelementptr i8, ptr addrspace(1) null, i64 %253
  %255 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %251, i64 0, i64 0
  store ptr addrspace(1) %254, ptr addrspace(1) %255
  %256 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %248, i64 0, i32 1
  store i64 1, ptr addrspace(1) %256
  %257 = bitcast ptr addrspace(1) %248 to ptr addrspace(1)
  %258 = getelementptr i8, ptr addrspace(1) %257, i64 864691128455135236
  store ptr addrspace(1) %258, ptr %27
  %259 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !36
  %260 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %259, i64 0, i32 3
  %261 = load ptr addrspace(1), ptr addrspace(1) %260, align 8
  %262 = bitcast ptr addrspace(1) %261 to ptr addrspace(1)
  %263 = zext i1 1 to i64
  %264 = or i64 %263, 72057594037927936
  %265 = getelementptr i8, ptr addrspace(1) null, i64 %264
  %266 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %262, i64 0, i64 0
  store ptr addrspace(1) %265, ptr addrspace(1) %266
  %267 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %259, i64 0, i32 1
  store i64 1, ptr addrspace(1) %267
  %268 = bitcast ptr addrspace(1) %259 to ptr addrspace(1)
  %269 = getelementptr i8, ptr addrspace(1) %268, i64 864691128455135236
  store ptr addrspace(1) %269, ptr %28
  %270 = load ptr addrspace(1), ptr %28
  call void @_Bb02ioprintln(ptr addrspace(1) %270), !dbg !37
  store ptr addrspace(1) null, ptr %29
  %271 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !38
  %272 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %271, i64 0, i32 3
  %273 = load ptr addrspace(1), ptr addrspace(1) %272, align 8
  %274 = bitcast ptr addrspace(1) %273 to ptr addrspace(1)
  %275 = zext i1 1 to i64
  %276 = or i64 %275, 72057594037927936
  %277 = getelementptr i8, ptr addrspace(1) null, i64 %276
  %278 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %274, i64 0, i64 0
  store ptr addrspace(1) %277, ptr addrspace(1) %278
  %279 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %271, i64 0, i32 1
  store i64 1, ptr addrspace(1) %279
  %280 = bitcast ptr addrspace(1) %271 to ptr addrspace(1)
  %281 = getelementptr i8, ptr addrspace(1) %280, i64 864691128455135236
  store ptr addrspace(1) %281, ptr %30
  %282 = load ptr addrspace(1), ptr %30
  %283 = call i1 @_bal_type_contains(ptr @_Bt04root6, ptr addrspace(1) %282), !dbg !39
  store i1 %283, ptr %31
  %284 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %285 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %284, i64 0, i32 3
  %286 = load ptr addrspace(1), ptr addrspace(1) %285, align 8
  %287 = bitcast ptr addrspace(1) %286 to ptr addrspace(1)
  %288 = load i1, ptr %31
  %289 = zext i1 %288 to i64
  %290 = or i64 %289, 72057594037927936
  %291 = getelementptr i8, ptr addrspace(1) null, i64 %290
  %292 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %287, i64 0, i64 0
  store ptr addrspace(1) %291, ptr addrspace(1) %292
  %293 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %284, i64 0, i32 1
  store i64 1, ptr addrspace(1) %293
  %294 = bitcast ptr addrspace(1) %284 to ptr addrspace(1)
  %295 = getelementptr i8, ptr addrspace(1) %294, i64 864691128455135236
  store ptr addrspace(1) %295, ptr %32
  %296 = load ptr addrspace(1), ptr %32
  call void @_Bb02ioprintln(ptr addrspace(1) %296), !dbg !41
  store ptr addrspace(1) null, ptr %33
  %297 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !42
  %298 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %297, i64 0, i32 3
  %299 = load ptr addrspace(1), ptr addrspace(1) %298, align 8
  %300 = bitcast ptr addrspace(1) %299 to ptr addrspace(1)
  %301 = zext i1 0 to i64
  %302 = or i64 %301, 72057594037927936
  %303 = getelementptr i8, ptr addrspace(1) null, i64 %302
  %304 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %300, i64 0, i64 0
  store ptr addrspace(1) %303, ptr addrspace(1) %304
  %305 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %297, i64 0, i32 1
  store i64 1, ptr addrspace(1) %305
  %306 = bitcast ptr addrspace(1) %297 to ptr addrspace(1)
  %307 = getelementptr i8, ptr addrspace(1) %306, i64 864691128455135236
  store ptr addrspace(1) %307, ptr %34
  %308 = load ptr addrspace(1), ptr %34
  %309 = call i1 @_bal_type_contains(ptr @_Bt04root7, ptr addrspace(1) %308), !dbg !43
  store i1 %309, ptr %35
  %310 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !44
  %311 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %310, i64 0, i32 3
  %312 = load ptr addrspace(1), ptr addrspace(1) %311, align 8
  %313 = bitcast ptr addrspace(1) %312 to ptr addrspace(1)
  %314 = load i1, ptr %35
  %315 = zext i1 %314 to i64
  %316 = or i64 %315, 72057594037927936
  %317 = getelementptr i8, ptr addrspace(1) null, i64 %316
  %318 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %313, i64 0, i64 0
  store ptr addrspace(1) %317, ptr addrspace(1) %318
  %319 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %310, i64 0, i32 1
  store i64 1, ptr addrspace(1) %319
  %320 = bitcast ptr addrspace(1) %310 to ptr addrspace(1)
  %321 = getelementptr i8, ptr addrspace(1) %320, i64 864691128455135236
  store ptr addrspace(1) %321, ptr %36
  %322 = load ptr addrspace(1), ptr %36
  call void @_Bb02ioprintln(ptr addrspace(1) %322), !dbg !45
  store ptr addrspace(1) null, ptr %37
  store i64 1, ptr %i
  %323 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root6, i64 1), !dbg !46
  %324 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %323, i64 0, i32 3
  %325 = load ptr addrspace(1), ptr addrspace(1) %324, align 8
  %326 = bitcast ptr addrspace(1) %325 to ptr addrspace(1)
  %327 = zext i1 1 to i64
  %328 = or i64 %327, 72057594037927936
  %329 = getelementptr i8, ptr addrspace(1) null, i64 %328
  %330 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %326, i64 0, i64 0
  store ptr addrspace(1) %329, ptr addrspace(1) %330
  %331 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %323, i64 0, i32 1
  store i64 1, ptr addrspace(1) %331
  %332 = bitcast ptr addrspace(1) %323 to ptr addrspace(1)
  %333 = getelementptr i8, ptr addrspace(1) %332, i64 864691128455135236
  store ptr addrspace(1) %333, ptr %38
  %334 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !47
  %335 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %334, i64 0, i32 3
  %336 = load ptr addrspace(1), ptr addrspace(1) %335, align 8
  %337 = bitcast ptr addrspace(1) %336 to ptr addrspace(1)
  %338 = zext i1 1 to i64
  %339 = or i64 %338, 72057594037927936
  %340 = getelementptr i8, ptr addrspace(1) null, i64 %339
  %341 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %337, i64 0, i64 0
  store ptr addrspace(1) %340, ptr addrspace(1) %341
  %342 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %334, i64 0, i32 1
  store i64 1, ptr addrspace(1) %342
  %343 = bitcast ptr addrspace(1) %334 to ptr addrspace(1)
  %344 = getelementptr i8, ptr addrspace(1) %343, i64 864691128455135236
  store ptr addrspace(1) %344, ptr %39
  %345 = load ptr addrspace(1), ptr %39
  call void @_Bb02ioprintln(ptr addrspace(1) %345), !dbg !48
  store ptr addrspace(1) null, ptr %40
  %346 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root6, i64 1), !dbg !49
  %347 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %346, i64 0, i32 3
  %348 = load ptr addrspace(1), ptr addrspace(1) %347, align 8
  %349 = bitcast ptr addrspace(1) %348 to ptr addrspace(1)
  %350 = zext i1 1 to i64
  %351 = or i64 %350, 72057594037927936
  %352 = getelementptr i8, ptr addrspace(1) null, i64 %351
  %353 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %349, i64 0, i64 0
  store ptr addrspace(1) %352, ptr addrspace(1) %353
  %354 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %346, i64 0, i32 1
  store i64 1, ptr addrspace(1) %354
  %355 = bitcast ptr addrspace(1) %346 to ptr addrspace(1)
  %356 = getelementptr i8, ptr addrspace(1) %355, i64 864691128455135236
  store ptr addrspace(1) %356, ptr %41
  %357 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !50
  %358 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %357, i64 0, i32 3
  %359 = load ptr addrspace(1), ptr addrspace(1) %358, align 8
  %360 = bitcast ptr addrspace(1) %359 to ptr addrspace(1)
  %361 = zext i1 1 to i64
  %362 = or i64 %361, 72057594037927936
  %363 = getelementptr i8, ptr addrspace(1) null, i64 %362
  %364 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %360, i64 0, i64 0
  store ptr addrspace(1) %363, ptr addrspace(1) %364
  %365 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %357, i64 0, i32 1
  store i64 1, ptr addrspace(1) %365
  %366 = bitcast ptr addrspace(1) %357 to ptr addrspace(1)
  %367 = getelementptr i8, ptr addrspace(1) %366, i64 864691128455135236
  store ptr addrspace(1) %367, ptr %42
  %368 = load ptr addrspace(1), ptr %42
  call void @_Bb02ioprintln(ptr addrspace(1) %368), !dbg !51
  store ptr addrspace(1) null, ptr %43
  %369 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root5, i64 1), !dbg !52
  %370 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %369, i64 0, i32 3
  %371 = load ptr addrspace(1), ptr addrspace(1) %370, align 8
  %372 = bitcast ptr addrspace(1) %371 to ptr addrspace(1)
  %373 = zext i1 1 to i64
  %374 = or i64 %373, 72057594037927936
  %375 = getelementptr i8, ptr addrspace(1) null, i64 %374
  %376 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %372, i64 0, i64 0
  store ptr addrspace(1) %375, ptr addrspace(1) %376
  %377 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %369, i64 0, i32 1
  store i64 1, ptr addrspace(1) %377
  %378 = bitcast ptr addrspace(1) %369 to ptr addrspace(1)
  %379 = getelementptr i8, ptr addrspace(1) %378, i64 864691128455135236
  store ptr addrspace(1) %379, ptr %44
  %380 = load ptr addrspace(1), ptr %44
  %381 = call i1 @_bal_type_contains(ptr @_Bt04root6, ptr addrspace(1) %380), !dbg !53
  store i1 %381, ptr %45
  %382 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !54
  %383 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %382, i64 0, i32 3
  %384 = load ptr addrspace(1), ptr addrspace(1) %383, align 8
  %385 = bitcast ptr addrspace(1) %384 to ptr addrspace(1)
  %386 = load i1, ptr %45
  %387 = zext i1 %386 to i64
  %388 = or i64 %387, 72057594037927936
  %389 = getelementptr i8, ptr addrspace(1) null, i64 %388
  %390 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %385, i64 0, i64 0
  store ptr addrspace(1) %389, ptr addrspace(1) %390
  %391 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %382, i64 0, i32 1
  store i64 1, ptr addrspace(1) %391
  %392 = bitcast ptr addrspace(1) %382 to ptr addrspace(1)
  %393 = getelementptr i8, ptr addrspace(1) %392, i64 864691128455135236
  store ptr addrspace(1) %393, ptr %46
  %394 = load ptr addrspace(1), ptr %46
  call void @_Bb02ioprintln(ptr addrspace(1) %394), !dbg !55
  store ptr addrspace(1) null, ptr %47
  ret void
395:
  %396 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %396), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-broad/op1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 6, column: 15, scope: !5)
!10 = !DILocation(line: 6, column: 15, scope: !5)
!11 = !DILocation(line: 6, column: 4, scope: !5)
!12 = !DILocation(line: 7, column: 15, scope: !5)
!13 = !DILocation(line: 7, column: 23, scope: !5)
!14 = !DILocation(line: 7, column: 15, scope: !5)
!15 = !DILocation(line: 7, column: 4, scope: !5)
!16 = !DILocation(line: 8, column: 15, scope: !5)
!17 = !DILocation(line: 8, column: 15, scope: !5)
!18 = !DILocation(line: 8, column: 4, scope: !5)
!19 = !DILocation(line: 9, column: 15, scope: !5)
!20 = !DILocation(line: 9, column: 23, scope: !5)
!21 = !DILocation(line: 9, column: 15, scope: !5)
!22 = !DILocation(line: 9, column: 4, scope: !5)
!23 = !DILocation(line: 10, column: 15, scope: !5)
!24 = !DILocation(line: 10, column: 24, scope: !5)
!25 = !DILocation(line: 10, column: 15, scope: !5)
!26 = !DILocation(line: 10, column: 4, scope: !5)
!27 = !DILocation(line: 11, column: 15, scope: !5)
!28 = !DILocation(line: 11, column: 27, scope: !5)
!29 = !DILocation(line: 11, column: 15, scope: !5)
!30 = !DILocation(line: 11, column: 4, scope: !5)
!31 = !DILocation(line: 12, column: 15, scope: !5)
!32 = !DILocation(line: 12, column: 28, scope: !5)
!33 = !DILocation(line: 12, column: 15, scope: !5)
!34 = !DILocation(line: 12, column: 4, scope: !5)
!35 = !DILocation(line: 13, column: 15, scope: !5)
!36 = !DILocation(line: 13, column: 15, scope: !5)
!37 = !DILocation(line: 13, column: 4, scope: !5)
!38 = !DILocation(line: 14, column: 15, scope: !5)
!39 = !DILocation(line: 14, column: 29, scope: !5)
!40 = !DILocation(line: 14, column: 15, scope: !5)
!41 = !DILocation(line: 14, column: 4, scope: !5)
!42 = !DILocation(line: 15, column: 15, scope: !5)
!43 = !DILocation(line: 15, column: 27, scope: !5)
!44 = !DILocation(line: 15, column: 15, scope: !5)
!45 = !DILocation(line: 15, column: 4, scope: !5)
!46 = !DILocation(line: 17, column: 15, scope: !5)
!47 = !DILocation(line: 17, column: 15, scope: !5)
!48 = !DILocation(line: 17, column: 4, scope: !5)
!49 = !DILocation(line: 18, column: 15, scope: !5)
!50 = !DILocation(line: 18, column: 15, scope: !5)
!51 = !DILocation(line: 18, column: 4, scope: !5)
!52 = !DILocation(line: 19, column: 15, scope: !5)
!53 = !DILocation(line: 19, column: 24, scope: !5)
!54 = !DILocation(line: 19, column: 15, scope: !5)
!55 = !DILocation(line: 19, column: 4, scope: !5)
