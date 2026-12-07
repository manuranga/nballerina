@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bt04root3 = external constant {i32, i32, [0 x ptr]}
@_Bi04root4 = external constant {i32}
@_Bt04root5 = external constant {i32, i32, [0 x ptr]}
@_Bi04root6 = external constant {i32}
@_Bt04root7 = external constant {i32, i32, [0 x ptr]}
@_Bt04root8 = external constant {i32, i32, [0 x ptr]}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
define void @_B04rootmain() !dbg !5 {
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
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca i1
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca i1
  %24 = alloca ptr addrspace(1)
  %25 = alloca ptr addrspace(1)
  %26 = alloca ptr addrspace(1)
  %27 = alloca i1
  %28 = alloca ptr addrspace(1)
  %29 = alloca ptr addrspace(1)
  %30 = alloca i8
  %31 = load ptr, ptr @_bal_stack_guard
  %32 = icmp ult ptr %30, %31
  br i1 %32, label %261, label %33
33:
  %34 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 5), !dbg !9
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 3
  %36 = load ptr addrspace(1), ptr addrspace(1) %35, align 8
  %37 = bitcast ptr addrspace(1) %36 to ptr addrspace(1)
  %38 = and i64 72057594037927935, 1
  %39 = or i64 2449958197289549824, %38
  %40 = getelementptr i8, ptr addrspace(1) null, i64 %39
  %41 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %37, i64 0, i64 0
  store ptr addrspace(1) %40, ptr addrspace(1) %41
  %42 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.0), !dbg !10
  %43 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %37, i64 0, i64 1
  store ptr addrspace(1) %42, ptr addrspace(1) %43
  %44 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %37, i64 0, i64 2
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %44
  %45 = zext i1 1 to i64
  %46 = or i64 %45, 72057594037927936
  %47 = getelementptr i8, ptr addrspace(1) null, i64 %46
  %48 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %37, i64 0, i64 3
  store ptr addrspace(1) %47, ptr addrspace(1) %48
  %49 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %37, i64 0, i64 4
  store ptr addrspace(1) null, ptr addrspace(1) %49
  %50 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %34, i64 0, i32 1
  store i64 5, ptr addrspace(1) %50
  %51 = bitcast ptr addrspace(1) %34 to ptr addrspace(1)
  %52 = getelementptr i8, ptr addrspace(1) %51, i64 864691128455135236
  store ptr addrspace(1) %52, ptr %1
  %53 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !11
  %54 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %53, i64 0, i32 3
  %55 = load ptr addrspace(1), ptr addrspace(1) %54, align 8
  %56 = bitcast ptr addrspace(1) %55 to ptr addrspace(1)
  %57 = zext i1 1 to i64
  %58 = or i64 %57, 72057594037927936
  %59 = getelementptr i8, ptr addrspace(1) null, i64 %58
  %60 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %56, i64 0, i64 0
  store ptr addrspace(1) %59, ptr addrspace(1) %60
  %61 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %53, i64 0, i32 1
  store i64 1, ptr addrspace(1) %61
  %62 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %63 = getelementptr i8, ptr addrspace(1) %62, i64 864691128455135236
  store ptr addrspace(1) %63, ptr %2
  %64 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %64), !dbg !12
  store ptr addrspace(1) null, ptr %3
  %65 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !13
  %66 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 3
  %67 = load ptr addrspace(1), ptr addrspace(1) %66, align 8
  %68 = bitcast ptr addrspace(1) %67 to ptr addrspace(1)
  %69 = and i64 72057594037927935, 1
  %70 = or i64 2449958197289549824, %69
  %71 = getelementptr i8, ptr addrspace(1) null, i64 %70
  %72 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %68, i64 0, i64 0
  store ptr addrspace(1) %71, ptr addrspace(1) %72
  %73 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %65, i64 0, i32 1
  store i64 1, ptr addrspace(1) %73
  %74 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %75 = getelementptr i8, ptr addrspace(1) %74, i64 864691128455135236
  store ptr addrspace(1) %75, ptr %4
  %76 = load ptr addrspace(1), ptr %4
  %77 = call i1 @_bal_type_contains(ptr @_Bt04root3, ptr addrspace(1) %76), !dbg !14
  store i1 %77, ptr %5
  %78 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !15
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 3
  %80 = load ptr addrspace(1), ptr addrspace(1) %79, align 8
  %81 = bitcast ptr addrspace(1) %80 to ptr addrspace(1)
  %82 = load i1, ptr %5
  %83 = zext i1 %82 to i64
  %84 = or i64 %83, 72057594037927936
  %85 = getelementptr i8, ptr addrspace(1) null, i64 %84
  %86 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %81, i64 0, i64 0
  store ptr addrspace(1) %85, ptr addrspace(1) %86
  %87 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 1
  store i64 1, ptr addrspace(1) %87
  %88 = bitcast ptr addrspace(1) %78 to ptr addrspace(1)
  %89 = getelementptr i8, ptr addrspace(1) %88, i64 864691128455135236
  store ptr addrspace(1) %89, ptr %6
  %90 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %90), !dbg !16
  store ptr addrspace(1) null, ptr %7
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !17
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = and i64 72057594037927935, 1
  %96 = or i64 2449958197289549824, %95
  %97 = getelementptr i8, ptr addrspace(1) null, i64 %96
  %98 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %97, ptr addrspace(1) %98
  %99 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %99
  %100 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %101 = getelementptr i8, ptr addrspace(1) %100, i64 864691128455135236
  store ptr addrspace(1) %101, ptr %8
  %102 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !18
  %103 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 3
  %104 = load ptr addrspace(1), ptr addrspace(1) %103, align 8
  %105 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %106 = zext i1 1 to i64
  %107 = or i64 %106, 72057594037927936
  %108 = getelementptr i8, ptr addrspace(1) null, i64 %107
  %109 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %105, i64 0, i64 0
  store ptr addrspace(1) %108, ptr addrspace(1) %109
  %110 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 1
  store i64 1, ptr addrspace(1) %110
  %111 = bitcast ptr addrspace(1) %102 to ptr addrspace(1)
  %112 = getelementptr i8, ptr addrspace(1) %111, i64 864691128455135236
  store ptr addrspace(1) %112, ptr %9
  %113 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %113), !dbg !19
  store ptr addrspace(1) null, ptr %10
  %114 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !20
  %115 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 3
  %116 = load ptr addrspace(1), ptr addrspace(1) %115, align 8
  %117 = bitcast ptr addrspace(1) %116 to ptr addrspace(1)
  %118 = and i64 72057594037927935, 1
  %119 = or i64 2449958197289549824, %118
  %120 = getelementptr i8, ptr addrspace(1) null, i64 %119
  %121 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %117, i64 0, i64 0
  store ptr addrspace(1) %120, ptr addrspace(1) %121
  %122 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 1
  store i64 1, ptr addrspace(1) %122
  %123 = bitcast ptr addrspace(1) %114 to ptr addrspace(1)
  %124 = getelementptr i8, ptr addrspace(1) %123, i64 864691128455135236
  store ptr addrspace(1) %124, ptr %11
  %125 = load ptr addrspace(1), ptr %11
  %126 = call i1 @_bal_type_contains(ptr @_Bt04root3, ptr addrspace(1) %125), !dbg !21
  store i1 %126, ptr %12
  %127 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %128 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %127, i64 0, i32 3
  %129 = load ptr addrspace(1), ptr addrspace(1) %128, align 8
  %130 = bitcast ptr addrspace(1) %129 to ptr addrspace(1)
  %131 = load i1, ptr %12
  %132 = zext i1 %131 to i64
  %133 = or i64 %132, 72057594037927936
  %134 = getelementptr i8, ptr addrspace(1) null, i64 %133
  %135 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %130, i64 0, i64 0
  store ptr addrspace(1) %134, ptr addrspace(1) %135
  %136 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %127, i64 0, i32 1
  store i64 1, ptr addrspace(1) %136
  %137 = bitcast ptr addrspace(1) %127 to ptr addrspace(1)
  %138 = getelementptr i8, ptr addrspace(1) %137, i64 864691128455135236
  store ptr addrspace(1) %138, ptr %13
  %139 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %139), !dbg !23
  store ptr addrspace(1) null, ptr %14
  %140 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root4, i64 6), !dbg !24
  %141 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %140, i64 0, i32 3
  %142 = load ptr addrspace(1), ptr addrspace(1) %141, align 8
  %143 = bitcast ptr addrspace(1) %142 to ptr addrspace(1)
  %144 = and i64 72057594037927935, -1
  %145 = or i64 2449958197289549824, %144
  %146 = getelementptr i8, ptr addrspace(1) null, i64 %145
  %147 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %143, i64 0, i64 0
  store ptr addrspace(1) %146, ptr addrspace(1) %147
  %148 = and i64 72057594037927935, 2
  %149 = or i64 2449958197289549824, %148
  %150 = getelementptr i8, ptr addrspace(1) null, i64 %149
  %151 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %143, i64 0, i64 1
  store ptr addrspace(1) %150, ptr addrspace(1) %151
  %152 = zext i1 0 to i64
  %153 = or i64 %152, 72057594037927936
  %154 = getelementptr i8, ptr addrspace(1) null, i64 %153
  %155 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %143, i64 0, i64 2
  store ptr addrspace(1) %154, ptr addrspace(1) %155
  %156 = zext i1 1 to i64
  %157 = or i64 %156, 72057594037927936
  %158 = getelementptr i8, ptr addrspace(1) null, i64 %157
  %159 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %143, i64 0, i64 3
  store ptr addrspace(1) %158, ptr addrspace(1) %159
  %160 = zext i1 1 to i64
  %161 = or i64 %160, 72057594037927936
  %162 = getelementptr i8, ptr addrspace(1) null, i64 %161
  %163 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %143, i64 0, i64 4
  store ptr addrspace(1) %162, ptr addrspace(1) %163
  %164 = zext i1 1 to i64
  %165 = or i64 %164, 72057594037927936
  %166 = getelementptr i8, ptr addrspace(1) null, i64 %165
  %167 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %143, i64 0, i64 5
  store ptr addrspace(1) %166, ptr addrspace(1) %167
  %168 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %140, i64 0, i32 1
  store i64 6, ptr addrspace(1) %168
  %169 = bitcast ptr addrspace(1) %140 to ptr addrspace(1)
  %170 = getelementptr i8, ptr addrspace(1) %169, i64 864691128455135236
  store ptr addrspace(1) %170, ptr %15
  %171 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !25
  %172 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %171, i64 0, i32 3
  %173 = load ptr addrspace(1), ptr addrspace(1) %172, align 8
  %174 = bitcast ptr addrspace(1) %173 to ptr addrspace(1)
  %175 = zext i1 1 to i64
  %176 = or i64 %175, 72057594037927936
  %177 = getelementptr i8, ptr addrspace(1) null, i64 %176
  %178 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %174, i64 0, i64 0
  store ptr addrspace(1) %177, ptr addrspace(1) %178
  %179 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %171, i64 0, i32 1
  store i64 1, ptr addrspace(1) %179
  %180 = bitcast ptr addrspace(1) %171 to ptr addrspace(1)
  %181 = getelementptr i8, ptr addrspace(1) %180, i64 864691128455135236
  store ptr addrspace(1) %181, ptr %16
  %182 = load ptr addrspace(1), ptr %16
  call void @_Bb02ioprintln(ptr addrspace(1) %182), !dbg !26
  store ptr addrspace(1) null, ptr %17
  %183 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !27
  %184 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i64 0, i32 3
  %185 = load ptr addrspace(1), ptr addrspace(1) %184, align 8
  %186 = bitcast ptr addrspace(1) %185 to ptr addrspace(1)
  %187 = and i64 72057594037927935, -1
  %188 = or i64 2449958197289549824, %187
  %189 = getelementptr i8, ptr addrspace(1) null, i64 %188
  %190 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %186, i64 0, i64 0
  store ptr addrspace(1) %189, ptr addrspace(1) %190
  %191 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i64 0, i32 1
  store i64 1, ptr addrspace(1) %191
  %192 = bitcast ptr addrspace(1) %183 to ptr addrspace(1)
  %193 = getelementptr i8, ptr addrspace(1) %192, i64 864691128455135236
  store ptr addrspace(1) %193, ptr %18
  %194 = load ptr addrspace(1), ptr %18
  %195 = call i1 @_bal_type_contains(ptr @_Bt04root5, ptr addrspace(1) %194), !dbg !28
  store i1 %195, ptr %19
  %196 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %197 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 3
  %198 = load ptr addrspace(1), ptr addrspace(1) %197, align 8
  %199 = bitcast ptr addrspace(1) %198 to ptr addrspace(1)
  %200 = load i1, ptr %19
  %201 = zext i1 %200 to i64
  %202 = or i64 %201, 72057594037927936
  %203 = getelementptr i8, ptr addrspace(1) null, i64 %202
  %204 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %199, i64 0, i64 0
  store ptr addrspace(1) %203, ptr addrspace(1) %204
  %205 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 1
  store i64 1, ptr addrspace(1) %205
  %206 = bitcast ptr addrspace(1) %196 to ptr addrspace(1)
  %207 = getelementptr i8, ptr addrspace(1) %206, i64 864691128455135236
  store ptr addrspace(1) %207, ptr %20
  %208 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %208), !dbg !30
  store ptr addrspace(1) null, ptr %21
  %209 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root6, i64 1), !dbg !31
  %210 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 3
  %211 = load ptr addrspace(1), ptr addrspace(1) %210, align 8
  %212 = bitcast ptr addrspace(1) %211 to ptr addrspace(1)
  %213 = zext i1 1 to i64
  %214 = or i64 %213, 72057594037927936
  %215 = getelementptr i8, ptr addrspace(1) null, i64 %214
  %216 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %212, i64 0, i64 0
  store ptr addrspace(1) %215, ptr addrspace(1) %216
  %217 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 1
  store i64 1, ptr addrspace(1) %217
  %218 = bitcast ptr addrspace(1) %209 to ptr addrspace(1)
  %219 = getelementptr i8, ptr addrspace(1) %218, i64 864691128455135236
  store ptr addrspace(1) %219, ptr %22
  %220 = load ptr addrspace(1), ptr %22
  %221 = call i1 @_bal_type_contains(ptr @_Bt04root7, ptr addrspace(1) %220), !dbg !32
  store i1 %221, ptr %23
  %222 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %223 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 3
  %224 = load ptr addrspace(1), ptr addrspace(1) %223, align 8
  %225 = bitcast ptr addrspace(1) %224 to ptr addrspace(1)
  %226 = load i1, ptr %23
  %227 = zext i1 %226 to i64
  %228 = or i64 %227, 72057594037927936
  %229 = getelementptr i8, ptr addrspace(1) null, i64 %228
  %230 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %225, i64 0, i64 0
  store ptr addrspace(1) %229, ptr addrspace(1) %230
  %231 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 1
  store i64 1, ptr addrspace(1) %231
  %232 = bitcast ptr addrspace(1) %222 to ptr addrspace(1)
  %233 = getelementptr i8, ptr addrspace(1) %232, i64 864691128455135236
  store ptr addrspace(1) %233, ptr %24
  %234 = load ptr addrspace(1), ptr %24
  call void @_Bb02ioprintln(ptr addrspace(1) %234), !dbg !34
  store ptr addrspace(1) null, ptr %25
  %235 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !35
  %236 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %235, i64 0, i32 3
  %237 = load ptr addrspace(1), ptr addrspace(1) %236, align 8
  %238 = bitcast ptr addrspace(1) %237 to ptr addrspace(1)
  %239 = and i64 72057594037927935, 2
  %240 = or i64 2449958197289549824, %239
  %241 = getelementptr i8, ptr addrspace(1) null, i64 %240
  %242 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %238, i64 0, i64 0
  store ptr addrspace(1) %241, ptr addrspace(1) %242
  %243 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %235, i64 0, i32 1
  store i64 1, ptr addrspace(1) %243
  %244 = bitcast ptr addrspace(1) %235 to ptr addrspace(1)
  %245 = getelementptr i8, ptr addrspace(1) %244, i64 864691128455135236
  store ptr addrspace(1) %245, ptr %26
  %246 = load ptr addrspace(1), ptr %26
  %247 = call i1 @_bal_type_contains(ptr @_Bt04root8, ptr addrspace(1) %246), !dbg !36
  store i1 %247, ptr %27
  %248 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !37
  %249 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %248, i64 0, i32 3
  %250 = load ptr addrspace(1), ptr addrspace(1) %249, align 8
  %251 = bitcast ptr addrspace(1) %250 to ptr addrspace(1)
  %252 = load i1, ptr %27
  %253 = zext i1 %252 to i64
  %254 = or i64 %253, 72057594037927936
  %255 = getelementptr i8, ptr addrspace(1) null, i64 %254
  %256 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %251, i64 0, i64 0
  store ptr addrspace(1) %255, ptr addrspace(1) %256
  %257 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %248, i64 0, i32 1
  store i64 1, ptr addrspace(1) %257
  %258 = bitcast ptr addrspace(1) %248 to ptr addrspace(1)
  %259 = getelementptr i8, ptr addrspace(1) %258, i64 864691128455135236
  store ptr addrspace(1) %259, ptr %28
  %260 = load ptr addrspace(1), ptr %28
  call void @_Bb02ioprintln(ptr addrspace(1) %260), !dbg !38
  store ptr addrspace(1) null, ptr %29
  ret void
261:
  %262 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %262), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-broad/literal1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 5, column: 16, scope: !5)
!9 = !DILocation(line: 6, column: 15, scope: !5)
!10 = !DILocation(line: 6, column: 15, scope: !5)
!11 = !DILocation(line: 6, column: 15, scope: !5)
!12 = !DILocation(line: 6, column: 4, scope: !5)
!13 = !DILocation(line: 7, column: 15, scope: !5)
!14 = !DILocation(line: 7, column: 19, scope: !5)
!15 = !DILocation(line: 7, column: 15, scope: !5)
!16 = !DILocation(line: 7, column: 4, scope: !5)
!17 = !DILocation(line: 8, column: 15, scope: !5)
!18 = !DILocation(line: 8, column: 15, scope: !5)
!19 = !DILocation(line: 8, column: 4, scope: !5)
!20 = !DILocation(line: 9, column: 15, scope: !5)
!21 = !DILocation(line: 9, column: 19, scope: !5)
!22 = !DILocation(line: 9, column: 15, scope: !5)
!23 = !DILocation(line: 9, column: 4, scope: !5)
!24 = !DILocation(line: 10, column: 15, scope: !5)
!25 = !DILocation(line: 10, column: 15, scope: !5)
!26 = !DILocation(line: 10, column: 4, scope: !5)
!27 = !DILocation(line: 11, column: 15, scope: !5)
!28 = !DILocation(line: 11, column: 20, scope: !5)
!29 = !DILocation(line: 11, column: 15, scope: !5)
!30 = !DILocation(line: 11, column: 4, scope: !5)
!31 = !DILocation(line: 12, column: 15, scope: !5)
!32 = !DILocation(line: 12, column: 24, scope: !5)
!33 = !DILocation(line: 12, column: 15, scope: !5)
!34 = !DILocation(line: 12, column: 4, scope: !5)
!35 = !DILocation(line: 13, column: 15, scope: !5)
!36 = !DILocation(line: 13, column: 23, scope: !5)
!37 = !DILocation(line: 13, column: 15, scope: !5)
!38 = !DILocation(line: 13, column: 4, scope: !5)
