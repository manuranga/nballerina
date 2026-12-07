@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bt04root1 = external constant {i32, i32, [0 x ptr]}
@_Bi04root2 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare i1 @_bal_type_contains(ptr readonly, ptr addrspace(1) readonly)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %i = alloca i64
  %b = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca i1
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca i64
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca i64
  %11 = alloca ptr addrspace(1)
  %12 = alloca i1
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca i64
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %18 = alloca ptr addrspace(1)
  %19 = alloca i64
  %20 = alloca ptr addrspace(1)
  %21 = alloca i1
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca i64
  %25 = alloca ptr addrspace(1)
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %29 = alloca ptr addrspace(1)
  %30 = alloca ptr addrspace(1)
  %31 = alloca i8
  %32 = load ptr, ptr @_bal_stack_guard
  %33 = icmp ult ptr %31, %32
  br i1 %33, label %227, label %34
34:
  store i64 300, ptr %i
  store i64 7, ptr %b
  %35 = load i64, ptr %i
  %36 = and i64 %35, 255
  store i64 %36, ptr %1
  %37 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !9
  %38 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %37, i64 0, i32 3
  %39 = load ptr addrspace(1), ptr addrspace(1) %38, align 8
  %40 = bitcast ptr addrspace(1) %39 to ptr addrspace(1)
  %41 = load i64, ptr %1
  %42 = and i64 72057594037927935, %41
  %43 = or i64 2449958197289549824, %42
  %44 = getelementptr i8, ptr addrspace(1) null, i64 %43
  %45 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %40, i64 0, i64 0
  store ptr addrspace(1) %44, ptr addrspace(1) %45
  %46 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %37, i64 0, i32 1
  store i64 1, ptr addrspace(1) %46
  %47 = bitcast ptr addrspace(1) %37 to ptr addrspace(1)
  %48 = getelementptr i8, ptr addrspace(1) %47, i64 864691128455135236
  store ptr addrspace(1) %48, ptr %2
  %49 = load ptr addrspace(1), ptr %2
  %50 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %49), !dbg !10
  store i1 %50, ptr %3
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !11
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = load i1, ptr %3
  %56 = zext i1 %55 to i64
  %57 = or i64 %56, 72057594037927936
  %58 = getelementptr i8, ptr addrspace(1) null, i64 %57
  %59 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %58, ptr addrspace(1) %59
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %60
  %61 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %62 = getelementptr i8, ptr addrspace(1) %61, i64 864691128455135236
  store ptr addrspace(1) %62, ptr %4
  %63 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %63), !dbg !12
  store ptr addrspace(1) null, ptr %5
  %64 = load i64, ptr %b
  %65 = and i64 %64, 255
  store i64 %65, ptr %6
  %66 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !13
  %67 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 3
  %68 = load ptr addrspace(1), ptr addrspace(1) %67, align 8
  %69 = bitcast ptr addrspace(1) %68 to ptr addrspace(1)
  %70 = load i64, ptr %6
  %71 = and i64 72057594037927935, %70
  %72 = or i64 2449958197289549824, %71
  %73 = getelementptr i8, ptr addrspace(1) null, i64 %72
  %74 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %69, i64 0, i64 0
  store ptr addrspace(1) %73, ptr addrspace(1) %74
  %75 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 1
  store i64 1, ptr addrspace(1) %75
  %76 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %77 = getelementptr i8, ptr addrspace(1) %76, i64 864691128455135236
  store ptr addrspace(1) %77, ptr %7
  %78 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !14
  %79 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 3
  %80 = load ptr addrspace(1), ptr addrspace(1) %79, align 8
  %81 = bitcast ptr addrspace(1) %80 to ptr addrspace(1)
  %82 = zext i1 1 to i64
  %83 = or i64 %82, 72057594037927936
  %84 = getelementptr i8, ptr addrspace(1) null, i64 %83
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %81, i64 0, i64 0
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %78, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %78 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %8
  %89 = load ptr addrspace(1), ptr %8
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !15
  store ptr addrspace(1) null, ptr %9
  %90 = load i64, ptr %b
  %91 = or i64 %90, 1
  store i64 %91, ptr %10
  %92 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !16
  %93 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %92, i64 0, i32 3
  %94 = load ptr addrspace(1), ptr addrspace(1) %93, align 8
  %95 = bitcast ptr addrspace(1) %94 to ptr addrspace(1)
  %96 = load i64, ptr %10
  %97 = and i64 72057594037927935, %96
  %98 = or i64 2449958197289549824, %97
  %99 = getelementptr i8, ptr addrspace(1) null, i64 %98
  %100 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %95, i64 0, i64 0
  store ptr addrspace(1) %99, ptr addrspace(1) %100
  %101 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %92, i64 0, i32 1
  store i64 1, ptr addrspace(1) %101
  %102 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %103 = getelementptr i8, ptr addrspace(1) %102, i64 864691128455135236
  store ptr addrspace(1) %103, ptr %11
  %104 = load ptr addrspace(1), ptr %11
  %105 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %104), !dbg !17
  store i1 %105, ptr %12
  %106 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !18
  %107 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %106, i64 0, i32 3
  %108 = load ptr addrspace(1), ptr addrspace(1) %107, align 8
  %109 = bitcast ptr addrspace(1) %108 to ptr addrspace(1)
  %110 = load i1, ptr %12
  %111 = zext i1 %110 to i64
  %112 = or i64 %111, 72057594037927936
  %113 = getelementptr i8, ptr addrspace(1) null, i64 %112
  %114 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %109, i64 0, i64 0
  store ptr addrspace(1) %113, ptr addrspace(1) %114
  %115 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %106, i64 0, i32 1
  store i64 1, ptr addrspace(1) %115
  %116 = bitcast ptr addrspace(1) %106 to ptr addrspace(1)
  %117 = getelementptr i8, ptr addrspace(1) %116, i64 864691128455135236
  store ptr addrspace(1) %117, ptr %13
  %118 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %118), !dbg !19
  store ptr addrspace(1) null, ptr %14
  %119 = load i64, ptr %b
  %120 = load i64, ptr %b
  %121 = or i64 %119, %120
  store i64 %121, ptr %15
  %122 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !20
  %123 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %122, i64 0, i32 3
  %124 = load ptr addrspace(1), ptr addrspace(1) %123, align 8
  %125 = bitcast ptr addrspace(1) %124 to ptr addrspace(1)
  %126 = load i64, ptr %15
  %127 = and i64 72057594037927935, %126
  %128 = or i64 2449958197289549824, %127
  %129 = getelementptr i8, ptr addrspace(1) null, i64 %128
  %130 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %125, i64 0, i64 0
  store ptr addrspace(1) %129, ptr addrspace(1) %130
  %131 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %122, i64 0, i32 1
  store i64 1, ptr addrspace(1) %131
  %132 = bitcast ptr addrspace(1) %122 to ptr addrspace(1)
  %133 = getelementptr i8, ptr addrspace(1) %132, i64 864691128455135236
  store ptr addrspace(1) %133, ptr %16
  %134 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !21
  %135 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %134, i64 0, i32 3
  %136 = load ptr addrspace(1), ptr addrspace(1) %135, align 8
  %137 = bitcast ptr addrspace(1) %136 to ptr addrspace(1)
  %138 = zext i1 1 to i64
  %139 = or i64 %138, 72057594037927936
  %140 = getelementptr i8, ptr addrspace(1) null, i64 %139
  %141 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %137, i64 0, i64 0
  store ptr addrspace(1) %140, ptr addrspace(1) %141
  %142 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %134, i64 0, i32 1
  store i64 1, ptr addrspace(1) %142
  %143 = bitcast ptr addrspace(1) %134 to ptr addrspace(1)
  %144 = getelementptr i8, ptr addrspace(1) %143, i64 864691128455135236
  store ptr addrspace(1) %144, ptr %17
  %145 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %145), !dbg !22
  store ptr addrspace(1) null, ptr %18
  %146 = load i64, ptr %i
  %147 = and i64 63, %146
  %148 = ashr i64 255, %147
  store i64 %148, ptr %19
  %149 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !23
  %150 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %149, i64 0, i32 3
  %151 = load ptr addrspace(1), ptr addrspace(1) %150, align 8
  %152 = bitcast ptr addrspace(1) %151 to ptr addrspace(1)
  %153 = load i64, ptr %19
  %154 = and i64 72057594037927935, %153
  %155 = or i64 2449958197289549824, %154
  %156 = getelementptr i8, ptr addrspace(1) null, i64 %155
  %157 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %152, i64 0, i64 0
  store ptr addrspace(1) %156, ptr addrspace(1) %157
  %158 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %149, i64 0, i32 1
  store i64 1, ptr addrspace(1) %158
  %159 = bitcast ptr addrspace(1) %149 to ptr addrspace(1)
  %160 = getelementptr i8, ptr addrspace(1) %159, i64 864691128455135236
  store ptr addrspace(1) %160, ptr %20
  %161 = load ptr addrspace(1), ptr %20
  %162 = call i1 @_bal_type_contains(ptr @_Bt04root1, ptr addrspace(1) %161), !dbg !24
  store i1 %162, ptr %21
  %163 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !25
  %164 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %163, i64 0, i32 3
  %165 = load ptr addrspace(1), ptr addrspace(1) %164, align 8
  %166 = bitcast ptr addrspace(1) %165 to ptr addrspace(1)
  %167 = load i1, ptr %21
  %168 = zext i1 %167 to i64
  %169 = or i64 %168, 72057594037927936
  %170 = getelementptr i8, ptr addrspace(1) null, i64 %169
  %171 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %166, i64 0, i64 0
  store ptr addrspace(1) %170, ptr addrspace(1) %171
  %172 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %163, i64 0, i32 1
  store i64 1, ptr addrspace(1) %172
  %173 = bitcast ptr addrspace(1) %163 to ptr addrspace(1)
  %174 = getelementptr i8, ptr addrspace(1) %173, i64 864691128455135236
  store ptr addrspace(1) %174, ptr %22
  %175 = load ptr addrspace(1), ptr %22
  call void @_Bb02ioprintln(ptr addrspace(1) %175), !dbg !26
  store ptr addrspace(1) null, ptr %23
  %176 = load i64, ptr %b
  %177 = load i64, ptr %i
  %178 = and i64 63, %177
  %179 = ashr i64 %176, %178
  store i64 %179, ptr %24
  %180 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !27
  %181 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %180, i64 0, i32 3
  %182 = load ptr addrspace(1), ptr addrspace(1) %181, align 8
  %183 = bitcast ptr addrspace(1) %182 to ptr addrspace(1)
  %184 = load i64, ptr %24
  %185 = and i64 72057594037927935, %184
  %186 = or i64 2449958197289549824, %185
  %187 = getelementptr i8, ptr addrspace(1) null, i64 %186
  %188 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %183, i64 0, i64 0
  store ptr addrspace(1) %187, ptr addrspace(1) %188
  %189 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %180, i64 0, i32 1
  store i64 1, ptr addrspace(1) %189
  %190 = bitcast ptr addrspace(1) %180 to ptr addrspace(1)
  %191 = getelementptr i8, ptr addrspace(1) %190, i64 864691128455135236
  store ptr addrspace(1) %191, ptr %25
  %192 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !28
  %193 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %192, i64 0, i32 3
  %194 = load ptr addrspace(1), ptr addrspace(1) %193, align 8
  %195 = bitcast ptr addrspace(1) %194 to ptr addrspace(1)
  %196 = zext i1 1 to i64
  %197 = or i64 %196, 72057594037927936
  %198 = getelementptr i8, ptr addrspace(1) null, i64 %197
  %199 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %195, i64 0, i64 0
  store ptr addrspace(1) %198, ptr addrspace(1) %199
  %200 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %192, i64 0, i32 1
  store i64 1, ptr addrspace(1) %200
  %201 = bitcast ptr addrspace(1) %192 to ptr addrspace(1)
  %202 = getelementptr i8, ptr addrspace(1) %201, i64 864691128455135236
  store ptr addrspace(1) %202, ptr %26
  %203 = load ptr addrspace(1), ptr %26
  call void @_Bb02ioprintln(ptr addrspace(1) %203), !dbg !29
  store ptr addrspace(1) null, ptr %27
  %204 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !30
  %205 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %204, i64 0, i32 3
  %206 = load ptr addrspace(1), ptr addrspace(1) %205, align 8
  %207 = bitcast ptr addrspace(1) %206 to ptr addrspace(1)
  %208 = and i64 72057594037927935, 1
  %209 = or i64 2449958197289549824, %208
  %210 = getelementptr i8, ptr addrspace(1) null, i64 %209
  %211 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %207, i64 0, i64 0
  store ptr addrspace(1) %210, ptr addrspace(1) %211
  %212 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %204, i64 0, i32 1
  store i64 1, ptr addrspace(1) %212
  %213 = bitcast ptr addrspace(1) %204 to ptr addrspace(1)
  %214 = getelementptr i8, ptr addrspace(1) %213, i64 864691128455135236
  store ptr addrspace(1) %214, ptr %28
  %215 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 1), !dbg !31
  %216 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %215, i64 0, i32 3
  %217 = load ptr addrspace(1), ptr addrspace(1) %216, align 8
  %218 = bitcast ptr addrspace(1) %217 to ptr addrspace(1)
  %219 = zext i1 1 to i64
  %220 = or i64 %219, 72057594037927936
  %221 = getelementptr i8, ptr addrspace(1) null, i64 %220
  %222 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %218, i64 0, i64 0
  store ptr addrspace(1) %221, ptr addrspace(1) %222
  %223 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %215, i64 0, i32 1
  store i64 1, ptr addrspace(1) %223
  %224 = bitcast ptr addrspace(1) %215 to ptr addrspace(1)
  %225 = getelementptr i8, ptr addrspace(1) %224, i64 864691128455135236
  store ptr addrspace(1) %225, ptr %29
  %226 = load ptr addrspace(1), ptr %29
  call void @_Bb02ioprintln(ptr addrspace(1) %226), !dbg !32
  store ptr addrspace(1) null, ptr %30
  ret void
227:
  %228 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %228), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-broad/bitwise1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 6, column: 15, scope: !5)
!10 = !DILocation(line: 6, column: 26, scope: !5)
!11 = !DILocation(line: 6, column: 15, scope: !5)
!12 = !DILocation(line: 6, column: 4, scope: !5)
!13 = !DILocation(line: 7, column: 15, scope: !5)
!14 = !DILocation(line: 7, column: 15, scope: !5)
!15 = !DILocation(line: 7, column: 4, scope: !5)
!16 = !DILocation(line: 8, column: 15, scope: !5)
!17 = !DILocation(line: 8, column: 23, scope: !5)
!18 = !DILocation(line: 8, column: 15, scope: !5)
!19 = !DILocation(line: 8, column: 4, scope: !5)
!20 = !DILocation(line: 9, column: 15, scope: !5)
!21 = !DILocation(line: 9, column: 15, scope: !5)
!22 = !DILocation(line: 9, column: 4, scope: !5)
!23 = !DILocation(line: 10, column: 15, scope: !5)
!24 = !DILocation(line: 10, column: 27, scope: !5)
!25 = !DILocation(line: 10, column: 15, scope: !5)
!26 = !DILocation(line: 10, column: 4, scope: !5)
!27 = !DILocation(line: 11, column: 15, scope: !5)
!28 = !DILocation(line: 11, column: 15, scope: !5)
!29 = !DILocation(line: 11, column: 4, scope: !5)
!30 = !DILocation(line: 12, column: 15, scope: !5)
!31 = !DILocation(line: 12, column: 15, scope: !5)
!32 = !DILocation(line: 12, column: 4, scope: !5)
