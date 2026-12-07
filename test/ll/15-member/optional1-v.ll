@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) readonly, ptr addrspace(1))
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_tagged_member_clear_exact_any(ptr addrspace(1), ptr addrspace(1)) memory(none)
define void @_B04rootmain() !dbg !5 {
  %m = alloca ptr addrspace(1)
  %1 = alloca ptr addrspace(1)
  %m.1 = alloca ptr addrspace(1)
  %m.2 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %m.3 = alloca ptr addrspace(1)
  %m.4 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca i1
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %m.5 = alloca ptr addrspace(1)
  %m.6 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca i1
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %r = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %a = alloca ptr addrspace(1)
  %r.1 = alloca ptr addrspace(1)
  %r.2 = alloca ptr addrspace(1)
  %18 = alloca i64
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %r.3 = alloca ptr addrspace(1)
  %r.4 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca i1
  %25 = alloca ptr addrspace(1)
  %26 = alloca ptr addrspace(1)
  %n = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %29 = alloca ptr addrspace(1)
  %30 = alloca i8
  %31 = load ptr, ptr @_bal_stack_guard
  %32 = icmp ult ptr %30, %31
  br i1 %32, label %193, label %33
33:
  %34 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root0, i64 1), !dbg !11
  %35 = and i64 72057594037927935, 1
  %36 = or i64 2449958197289549824, %35
  %37 = getelementptr i8, ptr addrspace(1) null, i64 %36
  call void @_bal_mapping_init_member(ptr addrspace(1) %34, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %37), !dbg !12
  store ptr addrspace(1) %34, ptr %1
  %38 = load ptr addrspace(1), ptr %1
  store ptr addrspace(1) %38, ptr %m
  %39 = load ptr addrspace(1), ptr %m
  %40 = addrspacecast ptr addrspace(1) %39 to ptr
  %41 = ptrtoint ptr %40 to i64
  %42 = and i64 %41, 2233785415175766016
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %49, label %44
44:
  %45 = load ptr addrspace(1), ptr %m
  store ptr addrspace(1) %45, ptr %m.2
  %46 = load ptr addrspace(1), ptr %m.2
  %47 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %46, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !13
  store ptr addrspace(1) %47, ptr %2
  %48 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %48, ptr %3
  br label %51
49:
  %50 = load ptr addrspace(1), ptr %m
  store ptr addrspace(1) %50, ptr %m.1
  store ptr addrspace(1) null, ptr %3
  br label %51
51:
  %52 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !14
  %53 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 3
  %54 = load ptr addrspace(1), ptr addrspace(1) %53, align 8
  %55 = bitcast ptr addrspace(1) %54 to ptr addrspace(1)
  %56 = load ptr addrspace(1), ptr %3
  %57 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %55, i64 0, i64 0
  store ptr addrspace(1) %56, ptr addrspace(1) %57
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %52, i64 0, i32 1
  store i64 1, ptr addrspace(1) %58
  %59 = bitcast ptr addrspace(1) %52 to ptr addrspace(1)
  %60 = getelementptr i8, ptr addrspace(1) %59, i64 864691128455135236
  store ptr addrspace(1) %60, ptr %4
  %61 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %61), !dbg !15
  store ptr addrspace(1) null, ptr %5
  %62 = load ptr addrspace(1), ptr %m
  %63 = addrspacecast ptr addrspace(1) %62 to ptr
  %64 = ptrtoint ptr %63 to i64
  %65 = and i64 %64, 2233785415175766016
  %66 = icmp eq i64 %65, 0
  br i1 %66, label %72, label %67
67:
  %68 = load ptr addrspace(1), ptr %m
  store ptr addrspace(1) %68, ptr %m.4
  %69 = load ptr addrspace(1), ptr %m.4
  %70 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %69, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !16
  store ptr addrspace(1) %70, ptr %6
  %71 = load ptr addrspace(1), ptr %6
  store ptr addrspace(1) %71, ptr %7
  br label %74
72:
  %73 = load ptr addrspace(1), ptr %m
  store ptr addrspace(1) %73, ptr %m.3
  store ptr addrspace(1) null, ptr %7
  br label %74
74:
  %75 = load ptr addrspace(1), ptr %7
  %76 = icmp eq ptr addrspace(1) %75, null
  store i1 %76, ptr %8
  %77 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !17
  %78 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 3
  %79 = load ptr addrspace(1), ptr addrspace(1) %78, align 8
  %80 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %81 = load i1, ptr %8
  %82 = zext i1 %81 to i64
  %83 = or i64 %82, 72057594037927936
  %84 = getelementptr i8, ptr addrspace(1) null, i64 %83
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %80, i64 0, i64 0
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %77, i64 0, i32 1
  store i64 1, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %77 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %9
  %89 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %89), !dbg !18
  store ptr addrspace(1) null, ptr %10
  store ptr addrspace(1) null, ptr %m
  %90 = call ptr addrspace(1) @_B_name(), !dbg !19
  store ptr addrspace(1) %90, ptr %11
  %91 = load ptr addrspace(1), ptr %m
  %92 = addrspacecast ptr addrspace(1) %91 to ptr
  %93 = ptrtoint ptr %92 to i64
  %94 = and i64 %93, 2233785415175766016
  %95 = icmp eq i64 %94, 0
  br i1 %95, label %102, label %96
96:
  %97 = load ptr addrspace(1), ptr %m
  store ptr addrspace(1) %97, ptr %m.6
  %98 = load ptr addrspace(1), ptr %11
  %99 = load ptr addrspace(1), ptr %m.6
  %100 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %99, ptr addrspace(1) %98), !dbg !20
  store ptr addrspace(1) %100, ptr %12
  %101 = load ptr addrspace(1), ptr %12
  store ptr addrspace(1) %101, ptr %13
  br label %104
102:
  %103 = load ptr addrspace(1), ptr %m
  store ptr addrspace(1) %103, ptr %m.5
  store ptr addrspace(1) null, ptr %13
  br label %104
104:
  %105 = load ptr addrspace(1), ptr %13
  %106 = icmp eq ptr addrspace(1) %105, null
  store i1 %106, ptr %14
  %107 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !21
  %108 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %107, i64 0, i32 3
  %109 = load ptr addrspace(1), ptr addrspace(1) %108, align 8
  %110 = bitcast ptr addrspace(1) %109 to ptr addrspace(1)
  %111 = load i1, ptr %14
  %112 = zext i1 %111 to i64
  %113 = or i64 %112, 72057594037927936
  %114 = getelementptr i8, ptr addrspace(1) null, i64 %113
  %115 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %110, i64 0, i64 0
  store ptr addrspace(1) %114, ptr addrspace(1) %115
  %116 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %107, i64 0, i32 1
  store i64 1, ptr addrspace(1) %116
  %117 = bitcast ptr addrspace(1) %107 to ptr addrspace(1)
  %118 = getelementptr i8, ptr addrspace(1) %117, i64 864691128455135236
  store ptr addrspace(1) %118, ptr %15
  %119 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %119), !dbg !22
  store ptr addrspace(1) null, ptr %16
  %120 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root2, i64 1), !dbg !23
  %121 = and i64 72057594037927935, 2
  %122 = or i64 2449958197289549824, %121
  %123 = getelementptr i8, ptr addrspace(1) null, i64 %122
  call void @_bal_mapping_init_member(ptr addrspace(1) %120, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %123), !dbg !24
  store ptr addrspace(1) %120, ptr %17
  %124 = load ptr addrspace(1), ptr %17
  store ptr addrspace(1) %124, ptr %r
  %125 = load ptr addrspace(1), ptr %r
  %126 = addrspacecast ptr addrspace(1) %125 to ptr
  %127 = ptrtoint ptr %126 to i64
  %128 = and i64 %127, 2233785415175766016
  %129 = icmp eq i64 %128, 0
  br i1 %129, label %137, label %130
130:
  %131 = load ptr addrspace(1), ptr %r
  store ptr addrspace(1) %131, ptr %r.2
  %132 = load ptr addrspace(1), ptr %r.2
  %133 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %132, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)), !dbg !25
  %134 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %133), !dbg !26
  store i64 %134, ptr %18
  %135 = load i64, ptr %18
  %136 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %135), !dbg !27
  store ptr addrspace(1) %136, ptr %19
  br label %139
137:
  %138 = load ptr addrspace(1), ptr %r
  store ptr addrspace(1) %138, ptr %r.1
  store ptr addrspace(1) null, ptr %19
  br label %139
139:
  %140 = load ptr addrspace(1), ptr %19
  store ptr addrspace(1) %140, ptr %a
  %141 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !28
  %142 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %141, i64 0, i32 3
  %143 = load ptr addrspace(1), ptr addrspace(1) %142, align 8
  %144 = bitcast ptr addrspace(1) %143 to ptr addrspace(1)
  %145 = load ptr addrspace(1), ptr %a
  %146 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %144, i64 0, i64 0
  store ptr addrspace(1) %145, ptr addrspace(1) %146
  %147 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %141, i64 0, i32 1
  store i64 1, ptr addrspace(1) %147
  %148 = bitcast ptr addrspace(1) %141 to ptr addrspace(1)
  %149 = getelementptr i8, ptr addrspace(1) %148, i64 864691128455135236
  store ptr addrspace(1) %149, ptr %20
  %150 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %150), !dbg !29
  store ptr addrspace(1) null, ptr %21
  %151 = load ptr addrspace(1), ptr %r
  %152 = addrspacecast ptr addrspace(1) %151 to ptr
  %153 = ptrtoint ptr %152 to i64
  %154 = and i64 %153, 2233785415175766016
  %155 = icmp eq i64 %154, 0
  br i1 %155, label %162, label %156
156:
  %157 = load ptr addrspace(1), ptr %r
  store ptr addrspace(1) %157, ptr %r.4
  %158 = load ptr addrspace(1), ptr %r.4
  %159 = call ptr addrspace(1) @_bal_mapping_get(ptr addrspace(1) %158, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261410)), !dbg !30
  %160 = call ptr addrspace(1) @_bal_tagged_member_clear_exact_any(ptr addrspace(1) %158, ptr addrspace(1) %159), !dbg !31
  store ptr addrspace(1) %160, ptr %22
  %161 = load ptr addrspace(1), ptr %22
  store ptr addrspace(1) %161, ptr %23
  br label %164
162:
  %163 = load ptr addrspace(1), ptr %r
  store ptr addrspace(1) %163, ptr %r.3
  store ptr addrspace(1) null, ptr %23
  br label %164
164:
  %165 = load ptr addrspace(1), ptr %23
  %166 = icmp eq ptr addrspace(1) %165, null
  store i1 %166, ptr %24
  %167 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !32
  %168 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %167, i64 0, i32 3
  %169 = load ptr addrspace(1), ptr addrspace(1) %168, align 8
  %170 = bitcast ptr addrspace(1) %169 to ptr addrspace(1)
  %171 = load i1, ptr %24
  %172 = zext i1 %171 to i64
  %173 = or i64 %172, 72057594037927936
  %174 = getelementptr i8, ptr addrspace(1) null, i64 %173
  %175 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %170, i64 0, i64 0
  store ptr addrspace(1) %174, ptr addrspace(1) %175
  %176 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %167, i64 0, i32 1
  store i64 1, ptr addrspace(1) %176
  %177 = bitcast ptr addrspace(1) %167 to ptr addrspace(1)
  %178 = getelementptr i8, ptr addrspace(1) %177, i64 864691128455135236
  store ptr addrspace(1) %178, ptr %25
  %179 = load ptr addrspace(1), ptr %25
  call void @_Bb02ioprintln(ptr addrspace(1) %179), !dbg !33
  store ptr addrspace(1) null, ptr %26
  store ptr addrspace(1) null, ptr %n
  %180 = call ptr addrspace(1) @_B_name(), !dbg !34
  store ptr addrspace(1) %180, ptr %27
  %181 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !35
  %182 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %181, i64 0, i32 3
  %183 = load ptr addrspace(1), ptr addrspace(1) %182, align 8
  %184 = bitcast ptr addrspace(1) %183 to ptr addrspace(1)
  %185 = zext i1 1 to i64
  %186 = or i64 %185, 72057594037927936
  %187 = getelementptr i8, ptr addrspace(1) null, i64 %186
  %188 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %184, i64 0, i64 0
  store ptr addrspace(1) %187, ptr addrspace(1) %188
  %189 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %181, i64 0, i32 1
  store i64 1, ptr addrspace(1) %189
  %190 = bitcast ptr addrspace(1) %181 to ptr addrspace(1)
  %191 = getelementptr i8, ptr addrspace(1) %190, i64 864691128455135236
  store ptr addrspace(1) %191, ptr %28
  %192 = load ptr addrspace(1), ptr %28
  call void @_Bb02ioprintln(ptr addrspace(1) %192), !dbg !36
  store ptr addrspace(1) null, ptr %29
  ret void
193:
  %194 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %194), !dbg !10
  unreachable
}
define internal ptr addrspace(1) @_B_name() !dbg !7 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %16, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !39
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188570847961454), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !40
  store ptr addrspace(1) null, ptr %2
  ret ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409)
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 5892), !dbg !37
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !38
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-member/optional1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"name", linkageName:"_B_name", scope: !1, file: !1, line: 23, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 7, column: 16, scope: !5)
!11 = !DILocation(line: 8, column: 18, scope: !5)
!12 = !DILocation(line: 8, column: 18, scope: !5)
!13 = !DILocation(line: 9, column: 16, scope: !5)
!14 = !DILocation(line: 9, column: 15, scope: !5)
!15 = !DILocation(line: 9, column: 4, scope: !5)
!16 = !DILocation(line: 10, column: 16, scope: !5)
!17 = !DILocation(line: 10, column: 15, scope: !5)
!18 = !DILocation(line: 10, column: 4, scope: !5)
!19 = !DILocation(line: 12, column: 17, scope: !5)
!20 = !DILocation(line: 12, column: 16, scope: !5)
!21 = !DILocation(line: 12, column: 15, scope: !5)
!22 = !DILocation(line: 12, column: 4, scope: !5)
!23 = !DILocation(line: 14, column: 11, scope: !5)
!24 = !DILocation(line: 14, column: 11, scope: !5)
!25 = !DILocation(line: 15, column: 14, scope: !5)
!26 = !DILocation(line: 15, column: 14, scope: !5)
!27 = !DILocation(line: 15, column: 14, scope: !5)
!28 = !DILocation(line: 16, column: 15, scope: !5)
!29 = !DILocation(line: 16, column: 4, scope: !5)
!30 = !DILocation(line: 17, column: 16, scope: !5)
!31 = !DILocation(line: 17, column: 16, scope: !5)
!32 = !DILocation(line: 17, column: 15, scope: !5)
!33 = !DILocation(line: 17, column: 4, scope: !5)
!34 = !DILocation(line: 19, column: 17, scope: !5)
!35 = !DILocation(line: 19, column: 15, scope: !5)
!36 = !DILocation(line: 19, column: 4, scope: !5)
!37 = !DILocation(line: 0, column: 0, scope: !7)
!38 = !DILocation(line: 23, column: 9, scope: !7)
!39 = !DILocation(line: 24, column: 15, scope: !7)
!40 = !DILocation(line: 24, column: 4, scope: !7)
