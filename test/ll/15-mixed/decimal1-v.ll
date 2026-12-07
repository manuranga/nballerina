@_bal_stack_guard = external global ptr
@.dec0 = internal unnamed_addr constant [2 x i64] [i64 37, i64 2452139628359057408], align 8
@.dec1 = internal unnamed_addr constant [2 x i64] [i64 117, i64 2452139628359057408], align 8
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_decimal_from_int(i64)
declare {ptr addrspace(1), i64} @_bal_decimal_mul(ptr addrspace(1) readonly, ptr addrspace(1))
declare i64 @_bal_decimal_cmp(ptr addrspace(1) readonly, ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {ptr addrspace(1), i64} @_bal_decimal_div(ptr addrspace(1) readonly, ptr addrspace(1))
declare {ptr addrspace(1), i64} @_bal_decimal_rem(ptr addrspace(1) readonly, ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %i = alloca i64
  %d = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i1
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i1
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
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
  %21 = alloca i1
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca ptr addrspace(1)
  %25 = alloca i8
  %26 = load ptr, ptr @_bal_stack_guard
  %27 = icmp ult ptr %25, %26
  br i1 %27, label %34, label %28
28:
  store i64 3, ptr %i
  %29 = addrspacecast ptr bitcast(ptr @.dec0 to ptr) to ptr addrspace(1)
  %30 = getelementptr i8, ptr addrspace(1) %29, i64 288230376151711744
  store ptr addrspace(1) %30, ptr %d
  %31 = load i64, ptr %i
  br i1 0, label %43, label %36
32:
  %33 = load ptr addrspace(1), ptr %24
  call void @_bal_panic(ptr addrspace(1) %33), !dbg !32
  unreachable
34:
  %35 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %35), !dbg !8
  unreachable
36:
  %37 = call ptr addrspace(1) @_bal_decimal_from_int(i64 %31), !dbg !9
  store ptr addrspace(1) %37, ptr %1
  %38 = load ptr addrspace(1), ptr %d
  %39 = load ptr addrspace(1), ptr %1
  %40 = call {ptr addrspace(1), i64} @_bal_decimal_mul(ptr addrspace(1) %38, ptr addrspace(1) %39), !dbg !10
  %41 = extractvalue {ptr addrspace(1), i64} %40, 1
  %42 = icmp ne i64 %41, 0
  br i1 %42, label %65, label %44
43:
  br label %32
44:
  %45 = extractvalue {ptr addrspace(1), i64} %40, 0
  store ptr addrspace(1) %45, ptr %2
  %46 = load ptr addrspace(1), ptr %2
  %47 = addrspacecast ptr bitcast(ptr @.dec1 to ptr) to ptr addrspace(1)
  %48 = getelementptr i8, ptr addrspace(1) %47, i64 288230376151711744
  %49 = call i64 @_bal_decimal_cmp(ptr addrspace(1) %46, ptr addrspace(1) %48), !dbg !11
  %50 = icmp eq i64 %49, 0
  store i1 %50, ptr %3
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !12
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
  call void @_Bb02ioprintln(ptr addrspace(1) %63), !dbg !13
  store ptr addrspace(1) null, ptr %5
  %64 = load i64, ptr %i
  br i1 0, label %75, label %68
65:
  %66 = or i64 %41, 1536
  %67 = call ptr addrspace(1) @_bal_panic_construct(i64 %66), !dbg !7
  store ptr addrspace(1) %67, ptr %24
  br label %32
68:
  %69 = call ptr addrspace(1) @_bal_decimal_from_int(i64 %64), !dbg !14
  store ptr addrspace(1) %69, ptr %6
  %70 = load ptr addrspace(1), ptr %6
  %71 = load ptr addrspace(1), ptr %d
  %72 = call {ptr addrspace(1), i64} @_bal_decimal_mul(ptr addrspace(1) %70, ptr addrspace(1) %71), !dbg !15
  %73 = extractvalue {ptr addrspace(1), i64} %72, 1
  %74 = icmp ne i64 %73, 0
  br i1 %74, label %97, label %76
75:
  br label %32
76:
  %77 = extractvalue {ptr addrspace(1), i64} %72, 0
  store ptr addrspace(1) %77, ptr %7
  %78 = load ptr addrspace(1), ptr %7
  %79 = addrspacecast ptr bitcast(ptr @.dec1 to ptr) to ptr addrspace(1)
  %80 = getelementptr i8, ptr addrspace(1) %79, i64 288230376151711744
  %81 = call i64 @_bal_decimal_cmp(ptr addrspace(1) %78, ptr addrspace(1) %80), !dbg !16
  %82 = icmp eq i64 %81, 0
  store i1 %82, ptr %8
  %83 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !17
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 3
  %85 = load ptr addrspace(1), ptr addrspace(1) %84, align 8
  %86 = bitcast ptr addrspace(1) %85 to ptr addrspace(1)
  %87 = load i1, ptr %8
  %88 = zext i1 %87 to i64
  %89 = or i64 %88, 72057594037927936
  %90 = getelementptr i8, ptr addrspace(1) null, i64 %89
  %91 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %86, i64 0, i64 0
  store ptr addrspace(1) %90, ptr addrspace(1) %91
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 1
  store i64 1, ptr addrspace(1) %92
  %93 = bitcast ptr addrspace(1) %83 to ptr addrspace(1)
  %94 = getelementptr i8, ptr addrspace(1) %93, i64 864691128455135236
  store ptr addrspace(1) %94, ptr %9
  %95 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %95), !dbg !18
  store ptr addrspace(1) null, ptr %10
  %96 = load i64, ptr %i
  br i1 0, label %107, label %100
97:
  %98 = or i64 %73, 1792
  %99 = call ptr addrspace(1) @_bal_panic_construct(i64 %98), !dbg !7
  store ptr addrspace(1) %99, ptr %24
  br label %32
100:
  %101 = call ptr addrspace(1) @_bal_decimal_from_int(i64 %96), !dbg !19
  store ptr addrspace(1) %101, ptr %11
  %102 = load ptr addrspace(1), ptr %d
  %103 = load ptr addrspace(1), ptr %11
  %104 = call {ptr addrspace(1), i64} @_bal_decimal_div(ptr addrspace(1) %102, ptr addrspace(1) %103), !dbg !20
  %105 = extractvalue {ptr addrspace(1), i64} %104, 1
  %106 = icmp ne i64 %105, 0
  br i1 %106, label %121, label %108
107:
  br label %32
108:
  %109 = extractvalue {ptr addrspace(1), i64} %104, 0
  store ptr addrspace(1) %109, ptr %12
  %110 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !21
  %111 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %110, i64 0, i32 3
  %112 = load ptr addrspace(1), ptr addrspace(1) %111, align 8
  %113 = bitcast ptr addrspace(1) %112 to ptr addrspace(1)
  %114 = load ptr addrspace(1), ptr %12
  %115 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %113, i64 0, i64 0
  store ptr addrspace(1) %114, ptr addrspace(1) %115
  %116 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %110, i64 0, i32 1
  store i64 1, ptr addrspace(1) %116
  %117 = bitcast ptr addrspace(1) %110 to ptr addrspace(1)
  %118 = getelementptr i8, ptr addrspace(1) %117, i64 864691128455135236
  store ptr addrspace(1) %118, ptr %13
  %119 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %119), !dbg !22
  store ptr addrspace(1) null, ptr %14
  %120 = load i64, ptr %i
  br i1 0, label %131, label %124
121:
  %122 = or i64 %105, 2048
  %123 = call ptr addrspace(1) @_bal_panic_construct(i64 %122), !dbg !7
  store ptr addrspace(1) %123, ptr %24
  br label %32
124:
  %125 = call ptr addrspace(1) @_bal_decimal_from_int(i64 %120), !dbg !23
  store ptr addrspace(1) %125, ptr %15
  %126 = load ptr addrspace(1), ptr %d
  %127 = load ptr addrspace(1), ptr %15
  %128 = call {ptr addrspace(1), i64} @_bal_decimal_rem(ptr addrspace(1) %126, ptr addrspace(1) %127), !dbg !24
  %129 = extractvalue {ptr addrspace(1), i64} %128, 1
  %130 = icmp ne i64 %129, 0
  br i1 %130, label %145, label %132
131:
  br label %32
132:
  %133 = extractvalue {ptr addrspace(1), i64} %128, 0
  store ptr addrspace(1) %133, ptr %16
  %134 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !25
  %135 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %134, i64 0, i32 3
  %136 = load ptr addrspace(1), ptr addrspace(1) %135, align 8
  %137 = bitcast ptr addrspace(1) %136 to ptr addrspace(1)
  %138 = load ptr addrspace(1), ptr %16
  %139 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %137, i64 0, i64 0
  store ptr addrspace(1) %138, ptr addrspace(1) %139
  %140 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %134, i64 0, i32 1
  store i64 1, ptr addrspace(1) %140
  %141 = bitcast ptr addrspace(1) %134 to ptr addrspace(1)
  %142 = getelementptr i8, ptr addrspace(1) %141, i64 864691128455135236
  store ptr addrspace(1) %142, ptr %17
  %143 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %143), !dbg !26
  store ptr addrspace(1) null, ptr %18
  %144 = load i64, ptr %i
  br i1 0, label %155, label %148
145:
  %146 = or i64 %129, 2304
  %147 = call ptr addrspace(1) @_bal_panic_construct(i64 %146), !dbg !7
  store ptr addrspace(1) %147, ptr %24
  br label %32
148:
  %149 = call ptr addrspace(1) @_bal_decimal_from_int(i64 %144), !dbg !27
  store ptr addrspace(1) %149, ptr %19
  %150 = load ptr addrspace(1), ptr %d
  %151 = load ptr addrspace(1), ptr %19
  %152 = call {ptr addrspace(1), i64} @_bal_decimal_mul(ptr addrspace(1) %150, ptr addrspace(1) %151), !dbg !28
  %153 = extractvalue {ptr addrspace(1), i64} %152, 1
  %154 = icmp ne i64 %153, 0
  br i1 %154, label %177, label %156
155:
  br label %32
156:
  %157 = extractvalue {ptr addrspace(1), i64} %152, 0
  store ptr addrspace(1) %157, ptr %20
  %158 = load ptr addrspace(1), ptr %20
  store ptr addrspace(1) %158, ptr %d
  %159 = load ptr addrspace(1), ptr %d
  %160 = addrspacecast ptr bitcast(ptr @.dec1 to ptr) to ptr addrspace(1)
  %161 = getelementptr i8, ptr addrspace(1) %160, i64 288230376151711744
  %162 = call i64 @_bal_decimal_cmp(ptr addrspace(1) %159, ptr addrspace(1) %161), !dbg !29
  %163 = icmp eq i64 %162, 0
  store i1 %163, ptr %21
  %164 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !30
  %165 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %164, i64 0, i32 3
  %166 = load ptr addrspace(1), ptr addrspace(1) %165, align 8
  %167 = bitcast ptr addrspace(1) %166 to ptr addrspace(1)
  %168 = load i1, ptr %21
  %169 = zext i1 %168 to i64
  %170 = or i64 %169, 72057594037927936
  %171 = getelementptr i8, ptr addrspace(1) null, i64 %170
  %172 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %167, i64 0, i64 0
  store ptr addrspace(1) %171, ptr addrspace(1) %172
  %173 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %164, i64 0, i32 1
  store i64 1, ptr addrspace(1) %173
  %174 = bitcast ptr addrspace(1) %164 to ptr addrspace(1)
  %175 = getelementptr i8, ptr addrspace(1) %174, i64 864691128455135236
  store ptr addrspace(1) %175, ptr %22
  %176 = load ptr addrspace(1), ptr %22
  call void @_Bb02ioprintln(ptr addrspace(1) %176), !dbg !31
  store ptr addrspace(1) null, ptr %23
  ret void
177:
  %178 = or i64 %153, 2560
  %179 = call ptr addrspace(1) @_bal_panic_construct(i64 %178), !dbg !7
  store ptr addrspace(1) %179, ptr %24
  br label %32
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-mixed/decimal1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 6, column: 17, scope: !5)
!10 = !DILocation(line: 6, column: 17, scope: !5)
!11 = !DILocation(line: 6, column: 21, scope: !5)
!12 = !DILocation(line: 6, column: 15, scope: !5)
!13 = !DILocation(line: 6, column: 4, scope: !5)
!14 = !DILocation(line: 7, column: 17, scope: !5)
!15 = !DILocation(line: 7, column: 17, scope: !5)
!16 = !DILocation(line: 7, column: 21, scope: !5)
!17 = !DILocation(line: 7, column: 15, scope: !5)
!18 = !DILocation(line: 7, column: 4, scope: !5)
!19 = !DILocation(line: 8, column: 17, scope: !5)
!20 = !DILocation(line: 8, column: 17, scope: !5)
!21 = !DILocation(line: 8, column: 15, scope: !5)
!22 = !DILocation(line: 8, column: 4, scope: !5)
!23 = !DILocation(line: 9, column: 17, scope: !5)
!24 = !DILocation(line: 9, column: 17, scope: !5)
!25 = !DILocation(line: 9, column: 15, scope: !5)
!26 = !DILocation(line: 9, column: 4, scope: !5)
!27 = !DILocation(line: 10, column: 6, scope: !5)
!28 = !DILocation(line: 10, column: 6, scope: !5)
!29 = !DILocation(line: 11, column: 17, scope: !5)
!30 = !DILocation(line: 11, column: 15, scope: !5)
!31 = !DILocation(line: 11, column: 4, scope: !5)
!32 = !DILocation(line: 12, column: 0, scope: !5)
