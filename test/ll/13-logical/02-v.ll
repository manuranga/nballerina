@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.str2 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 8, i16 8, [12 x i8] c"lhsFalse\00\00\00\00"}, align 8
@.str3 = internal unnamed_addr constant {i16, i16, [12 x i8]} {i16 8, i16 8, [12 x i8] c"rhsFalse\00\00\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = alloca i1
  %2 = alloca i1
  %3 = alloca i1
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i1
  %7 = alloca i1
  %8 = alloca i1
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca i1
  %12 = alloca i1
  %13 = alloca i1
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca i1
  %17 = alloca i1
  %18 = alloca i1
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca i1
  %22 = alloca i1
  %23 = alloca i1
  %24 = alloca ptr addrspace(1)
  %25 = alloca ptr addrspace(1)
  %26 = alloca i1
  %27 = alloca i1
  %28 = alloca i1
  %29 = alloca ptr addrspace(1)
  %30 = alloca ptr addrspace(1)
  %31 = alloca i1
  %32 = alloca i1
  %33 = alloca i1
  %34 = alloca ptr addrspace(1)
  %35 = alloca ptr addrspace(1)
  %36 = alloca i1
  %37 = alloca i1
  %38 = alloca i1
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %41 = alloca i8
  %42 = load ptr, ptr @_bal_stack_guard
  %43 = icmp ult ptr %41, %42
  br i1 %43, label %221, label %44
44:
  %45 = call i1 @_B04rootlhsTrue(), !dbg !17
  store i1 %45, ptr %1
  %46 = load i1, ptr %1
  br i1 %46, label %47, label %50
47:
  %48 = call i1 @_B04rootrhsTrue(), !dbg !18
  store i1 %48, ptr %2
  %49 = load i1, ptr %2
  br i1 %49, label %51, label %52
50:
  store i1 0, ptr %3
  br label %53
51:
  store i1 1, ptr %3
  br label %53
52:
  store i1 0, ptr %3
  br label %53
53:
  %54 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !19
  %55 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 3
  %56 = load ptr addrspace(1), ptr addrspace(1) %55, align 8
  %57 = bitcast ptr addrspace(1) %56 to ptr addrspace(1)
  %58 = load i1, ptr %3
  %59 = zext i1 %58 to i64
  %60 = or i64 %59, 72057594037927936
  %61 = getelementptr i8, ptr addrspace(1) null, i64 %60
  %62 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %57, i64 0, i64 0
  store ptr addrspace(1) %61, ptr addrspace(1) %62
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %54, i64 0, i32 1
  store i64 1, ptr addrspace(1) %63
  %64 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 864691128455135236
  store ptr addrspace(1) %65, ptr %4
  %66 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %66), !dbg !20
  store ptr addrspace(1) null, ptr %5
  %67 = call i1 @_B04rootlhsFalse(), !dbg !21
  store i1 %67, ptr %6
  %68 = load i1, ptr %6
  br i1 %68, label %69, label %72
69:
  %70 = call i1 @_B04rootrhsTrue(), !dbg !22
  store i1 %70, ptr %7
  %71 = load i1, ptr %7
  br i1 %71, label %73, label %74
72:
  store i1 0, ptr %8
  br label %75
73:
  store i1 1, ptr %8
  br label %75
74:
  store i1 0, ptr %8
  br label %75
75:
  %76 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !23
  %77 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %76, i64 0, i32 3
  %78 = load ptr addrspace(1), ptr addrspace(1) %77, align 8
  %79 = bitcast ptr addrspace(1) %78 to ptr addrspace(1)
  %80 = load i1, ptr %8
  %81 = zext i1 %80 to i64
  %82 = or i64 %81, 72057594037927936
  %83 = getelementptr i8, ptr addrspace(1) null, i64 %82
  %84 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %79, i64 0, i64 0
  store ptr addrspace(1) %83, ptr addrspace(1) %84
  %85 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %76, i64 0, i32 1
  store i64 1, ptr addrspace(1) %85
  %86 = bitcast ptr addrspace(1) %76 to ptr addrspace(1)
  %87 = getelementptr i8, ptr addrspace(1) %86, i64 864691128455135236
  store ptr addrspace(1) %87, ptr %9
  %88 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %88), !dbg !24
  store ptr addrspace(1) null, ptr %10
  %89 = call i1 @_B04rootlhsTrue(), !dbg !25
  store i1 %89, ptr %11
  %90 = load i1, ptr %11
  br i1 %90, label %91, label %94
91:
  %92 = call i1 @_B04rootrhsFalse(), !dbg !26
  store i1 %92, ptr %12
  %93 = load i1, ptr %12
  br i1 %93, label %95, label %96
94:
  store i1 0, ptr %13
  br label %97
95:
  store i1 1, ptr %13
  br label %97
96:
  store i1 0, ptr %13
  br label %97
97:
  %98 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !27
  %99 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 3
  %100 = load ptr addrspace(1), ptr addrspace(1) %99, align 8
  %101 = bitcast ptr addrspace(1) %100 to ptr addrspace(1)
  %102 = load i1, ptr %13
  %103 = zext i1 %102 to i64
  %104 = or i64 %103, 72057594037927936
  %105 = getelementptr i8, ptr addrspace(1) null, i64 %104
  %106 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %101, i64 0, i64 0
  store ptr addrspace(1) %105, ptr addrspace(1) %106
  %107 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %98, i64 0, i32 1
  store i64 1, ptr addrspace(1) %107
  %108 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %109 = getelementptr i8, ptr addrspace(1) %108, i64 864691128455135236
  store ptr addrspace(1) %109, ptr %14
  %110 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %110), !dbg !28
  store ptr addrspace(1) null, ptr %15
  %111 = call i1 @_B04rootlhsFalse(), !dbg !29
  store i1 %111, ptr %16
  %112 = load i1, ptr %16
  br i1 %112, label %113, label %116
113:
  %114 = call i1 @_B04rootrhsFalse(), !dbg !30
  store i1 %114, ptr %17
  %115 = load i1, ptr %17
  br i1 %115, label %117, label %118
116:
  store i1 0, ptr %18
  br label %119
117:
  store i1 1, ptr %18
  br label %119
118:
  store i1 0, ptr %18
  br label %119
119:
  %120 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !31
  %121 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %120, i64 0, i32 3
  %122 = load ptr addrspace(1), ptr addrspace(1) %121, align 8
  %123 = bitcast ptr addrspace(1) %122 to ptr addrspace(1)
  %124 = load i1, ptr %18
  %125 = zext i1 %124 to i64
  %126 = or i64 %125, 72057594037927936
  %127 = getelementptr i8, ptr addrspace(1) null, i64 %126
  %128 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %123, i64 0, i64 0
  store ptr addrspace(1) %127, ptr addrspace(1) %128
  %129 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %120, i64 0, i32 1
  store i64 1, ptr addrspace(1) %129
  %130 = bitcast ptr addrspace(1) %120 to ptr addrspace(1)
  %131 = getelementptr i8, ptr addrspace(1) %130, i64 864691128455135236
  store ptr addrspace(1) %131, ptr %19
  %132 = load ptr addrspace(1), ptr %19
  call void @_Bb02ioprintln(ptr addrspace(1) %132), !dbg !32
  store ptr addrspace(1) null, ptr %20
  %133 = call i1 @_B04rootlhsTrue(), !dbg !33
  store i1 %133, ptr %21
  %134 = load i1, ptr %21
  br i1 %134, label %135, label %136
135:
  store i1 1, ptr %23
  br label %141
136:
  %137 = call i1 @_B04rootrhsTrue(), !dbg !34
  store i1 %137, ptr %22
  %138 = load i1, ptr %22
  br i1 %138, label %139, label %140
139:
  store i1 1, ptr %23
  br label %141
140:
  store i1 0, ptr %23
  br label %141
141:
  %142 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !35
  %143 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %142, i64 0, i32 3
  %144 = load ptr addrspace(1), ptr addrspace(1) %143, align 8
  %145 = bitcast ptr addrspace(1) %144 to ptr addrspace(1)
  %146 = load i1, ptr %23
  %147 = zext i1 %146 to i64
  %148 = or i64 %147, 72057594037927936
  %149 = getelementptr i8, ptr addrspace(1) null, i64 %148
  %150 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %145, i64 0, i64 0
  store ptr addrspace(1) %149, ptr addrspace(1) %150
  %151 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %142, i64 0, i32 1
  store i64 1, ptr addrspace(1) %151
  %152 = bitcast ptr addrspace(1) %142 to ptr addrspace(1)
  %153 = getelementptr i8, ptr addrspace(1) %152, i64 864691128455135236
  store ptr addrspace(1) %153, ptr %24
  %154 = load ptr addrspace(1), ptr %24
  call void @_Bb02ioprintln(ptr addrspace(1) %154), !dbg !36
  store ptr addrspace(1) null, ptr %25
  %155 = call i1 @_B04rootlhsFalse(), !dbg !37
  store i1 %155, ptr %26
  %156 = load i1, ptr %26
  br i1 %156, label %157, label %158
157:
  store i1 1, ptr %28
  br label %163
158:
  %159 = call i1 @_B04rootrhsTrue(), !dbg !38
  store i1 %159, ptr %27
  %160 = load i1, ptr %27
  br i1 %160, label %161, label %162
161:
  store i1 1, ptr %28
  br label %163
162:
  store i1 0, ptr %28
  br label %163
163:
  %164 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !39
  %165 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %164, i64 0, i32 3
  %166 = load ptr addrspace(1), ptr addrspace(1) %165, align 8
  %167 = bitcast ptr addrspace(1) %166 to ptr addrspace(1)
  %168 = load i1, ptr %28
  %169 = zext i1 %168 to i64
  %170 = or i64 %169, 72057594037927936
  %171 = getelementptr i8, ptr addrspace(1) null, i64 %170
  %172 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %167, i64 0, i64 0
  store ptr addrspace(1) %171, ptr addrspace(1) %172
  %173 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %164, i64 0, i32 1
  store i64 1, ptr addrspace(1) %173
  %174 = bitcast ptr addrspace(1) %164 to ptr addrspace(1)
  %175 = getelementptr i8, ptr addrspace(1) %174, i64 864691128455135236
  store ptr addrspace(1) %175, ptr %29
  %176 = load ptr addrspace(1), ptr %29
  call void @_Bb02ioprintln(ptr addrspace(1) %176), !dbg !40
  store ptr addrspace(1) null, ptr %30
  %177 = call i1 @_B04rootlhsTrue(), !dbg !41
  store i1 %177, ptr %31
  %178 = load i1, ptr %31
  br i1 %178, label %179, label %180
179:
  store i1 1, ptr %33
  br label %185
180:
  %181 = call i1 @_B04rootrhsFalse(), !dbg !42
  store i1 %181, ptr %32
  %182 = load i1, ptr %32
  br i1 %182, label %183, label %184
183:
  store i1 1, ptr %33
  br label %185
184:
  store i1 0, ptr %33
  br label %185
185:
  %186 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !43
  %187 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %186, i64 0, i32 3
  %188 = load ptr addrspace(1), ptr addrspace(1) %187, align 8
  %189 = bitcast ptr addrspace(1) %188 to ptr addrspace(1)
  %190 = load i1, ptr %33
  %191 = zext i1 %190 to i64
  %192 = or i64 %191, 72057594037927936
  %193 = getelementptr i8, ptr addrspace(1) null, i64 %192
  %194 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %189, i64 0, i64 0
  store ptr addrspace(1) %193, ptr addrspace(1) %194
  %195 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %186, i64 0, i32 1
  store i64 1, ptr addrspace(1) %195
  %196 = bitcast ptr addrspace(1) %186 to ptr addrspace(1)
  %197 = getelementptr i8, ptr addrspace(1) %196, i64 864691128455135236
  store ptr addrspace(1) %197, ptr %34
  %198 = load ptr addrspace(1), ptr %34
  call void @_Bb02ioprintln(ptr addrspace(1) %198), !dbg !44
  store ptr addrspace(1) null, ptr %35
  %199 = call i1 @_B04rootlhsFalse(), !dbg !45
  store i1 %199, ptr %36
  %200 = load i1, ptr %36
  br i1 %200, label %201, label %202
201:
  store i1 1, ptr %38
  br label %207
202:
  %203 = call i1 @_B04rootrhsFalse(), !dbg !46
  store i1 %203, ptr %37
  %204 = load i1, ptr %37
  br i1 %204, label %205, label %206
205:
  store i1 1, ptr %38
  br label %207
206:
  store i1 0, ptr %38
  br label %207
207:
  %208 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !47
  %209 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %208, i64 0, i32 3
  %210 = load ptr addrspace(1), ptr addrspace(1) %209, align 8
  %211 = bitcast ptr addrspace(1) %210 to ptr addrspace(1)
  %212 = load i1, ptr %38
  %213 = zext i1 %212 to i64
  %214 = or i64 %213, 72057594037927936
  %215 = getelementptr i8, ptr addrspace(1) null, i64 %214
  %216 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %211, i64 0, i64 0
  store ptr addrspace(1) %215, ptr addrspace(1) %216
  %217 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %208, i64 0, i32 1
  store i64 1, ptr addrspace(1) %217
  %218 = bitcast ptr addrspace(1) %208 to ptr addrspace(1)
  %219 = getelementptr i8, ptr addrspace(1) %218, i64 864691128455135236
  store ptr addrspace(1) %219, ptr %39
  %220 = load ptr addrspace(1), ptr %39
  call void @_Bb02ioprintln(ptr addrspace(1) %220), !dbg !48
  store ptr addrspace(1) null, ptr %40
  ret void
221:
  %222 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !15
  call void @_bal_panic(ptr addrspace(1) %222), !dbg !16
  unreachable
}
define i1 @_B04rootlhsTrue() !dbg !7 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %16, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !51
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2694689085954680940), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !52
  store ptr addrspace(1) null, ptr %2
  ret i1 1
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 8196), !dbg !49
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !50
  unreachable
}
define i1 @_B04rootrhsTrue() !dbg !9 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %16, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !55
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2694689085954680946), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !56
  store ptr addrspace(1) null, ptr %2
  ret i1 1
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 9476), !dbg !53
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !54
  unreachable
}
define i1 @_B04rootlhsFalse() !dbg !11 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %16, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !59
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str2 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !60
  store ptr addrspace(1) null, ptr %2
  ret i1 0
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 10756), !dbg !57
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !58
  unreachable
}
define i1 @_B04rootrhsFalse() !dbg !13 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %16, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !63
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str3 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !64
  store ptr addrspace(1) null, ptr %2
  ret i1 0
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 12036), !dbg !61
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !62
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/13-logical/02-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"lhsTrue", linkageName:"_B04rootlhsTrue", scope: !1, file: !1, line: 32, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"rhsTrue", linkageName:"_B04rootrhsTrue", scope: !1, file: !1, line: 37, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = distinct !DISubprogram(name:"lhsFalse", linkageName:"_B04rootlhsFalse", scope: !1, file: !1, line: 42, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !12)
!12 = !{}
!13 = distinct !DISubprogram(name:"rhsFalse", linkageName:"_B04rootrhsFalse", scope: !1, file: !1, line: 47, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !14)
!14 = !{}
!15 = !DILocation(line: 0, column: 0, scope: !5)
!16 = !DILocation(line: 2, column: 16, scope: !5)
!17 = !DILocation(line: 3, column: 15, scope: !5)
!18 = !DILocation(line: 3, column: 28, scope: !5)
!19 = !DILocation(line: 3, column: 15, scope: !5)
!20 = !DILocation(line: 3, column: 4, scope: !5)
!21 = !DILocation(line: 7, column: 15, scope: !5)
!22 = !DILocation(line: 7, column: 29, scope: !5)
!23 = !DILocation(line: 7, column: 15, scope: !5)
!24 = !DILocation(line: 7, column: 4, scope: !5)
!25 = !DILocation(line: 10, column: 15, scope: !5)
!26 = !DILocation(line: 10, column: 28, scope: !5)
!27 = !DILocation(line: 10, column: 15, scope: !5)
!28 = !DILocation(line: 10, column: 4, scope: !5)
!29 = !DILocation(line: 14, column: 15, scope: !5)
!30 = !DILocation(line: 14, column: 29, scope: !5)
!31 = !DILocation(line: 14, column: 15, scope: !5)
!32 = !DILocation(line: 14, column: 4, scope: !5)
!33 = !DILocation(line: 17, column: 15, scope: !5)
!34 = !DILocation(line: 17, column: 28, scope: !5)
!35 = !DILocation(line: 17, column: 15, scope: !5)
!36 = !DILocation(line: 17, column: 4, scope: !5)
!37 = !DILocation(line: 20, column: 15, scope: !5)
!38 = !DILocation(line: 20, column: 29, scope: !5)
!39 = !DILocation(line: 20, column: 15, scope: !5)
!40 = !DILocation(line: 20, column: 4, scope: !5)
!41 = !DILocation(line: 24, column: 15, scope: !5)
!42 = !DILocation(line: 24, column: 28, scope: !5)
!43 = !DILocation(line: 24, column: 15, scope: !5)
!44 = !DILocation(line: 24, column: 4, scope: !5)
!45 = !DILocation(line: 27, column: 15, scope: !5)
!46 = !DILocation(line: 27, column: 29, scope: !5)
!47 = !DILocation(line: 27, column: 15, scope: !5)
!48 = !DILocation(line: 27, column: 4, scope: !5)
!49 = !DILocation(line: 0, column: 0, scope: !7)
!50 = !DILocation(line: 32, column: 16, scope: !7)
!51 = !DILocation(line: 33, column: 15, scope: !7)
!52 = !DILocation(line: 33, column: 4, scope: !7)
!53 = !DILocation(line: 0, column: 0, scope: !9)
!54 = !DILocation(line: 37, column: 16, scope: !9)
!55 = !DILocation(line: 38, column: 15, scope: !9)
!56 = !DILocation(line: 38, column: 4, scope: !9)
!57 = !DILocation(line: 0, column: 0, scope: !11)
!58 = !DILocation(line: 42, column: 16, scope: !11)
!59 = !DILocation(line: 43, column: 15, scope: !11)
!60 = !DILocation(line: 43, column: 4, scope: !11)
!61 = !DILocation(line: 0, column: 0, scope: !13)
!62 = !DILocation(line: 47, column: 16, scope: !13)
!63 = !DILocation(line: 48, column: 15, scope: !13)
!64 = !DILocation(line: 48, column: 4, scope: !13)
