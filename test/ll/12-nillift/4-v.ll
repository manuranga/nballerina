@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_int_to_tagged(i64)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
define void @_B04rootmain() !dbg !5 {
  %a = alloca ptr addrspace(1)
  %b = alloca ptr addrspace(1)
  %d = alloca ptr addrspace(1)
  %a.1 = alloca ptr addrspace(1)
  %a.2 = alloca i64
  %b.1 = alloca ptr addrspace(1)
  %b.2 = alloca i64
  %1 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i64
  %6 = alloca ptr addrspace(1)
  %7 = alloca i64
  %8 = alloca i64
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %e = alloca double
  %f = alloca ptr addrspace(1)
  %h = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca double
  %12 = alloca double
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca double
  %17 = alloca ptr addrspace(1)
  %18 = alloca double
  %19 = alloca double
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca i8
  %25 = load ptr, ptr @_bal_stack_guard
  %26 = icmp ult ptr %24, %25
  br i1 %26, label %149, label %27
27:
  %28 = and i64 72057594037927935, 5
  %29 = or i64 2449958197289549824, %28
  %30 = getelementptr i8, ptr addrspace(1) null, i64 %29
  store ptr addrspace(1) %30, ptr %a
  store ptr addrspace(1) null, ptr %b
  %31 = load ptr addrspace(1), ptr %a
  %32 = addrspacecast ptr addrspace(1) %31 to ptr
  %33 = ptrtoint ptr %32 to i64
  %34 = and i64 %33, 2233785415175766016
  %35 = icmp eq i64 %34, 0
  br i1 %35, label %44, label %36
36:
  %37 = load ptr addrspace(1), ptr %a
  %38 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %37), !dbg !13
  store i64 %38, ptr %a.2
  %39 = load ptr addrspace(1), ptr %b
  %40 = addrspacecast ptr addrspace(1) %39 to ptr
  %41 = ptrtoint ptr %40 to i64
  %42 = and i64 %41, 2233785415175766016
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %53, label %46
44:
  %45 = load ptr addrspace(1), ptr %a
  store ptr addrspace(1) %45, ptr %a.1
  store ptr addrspace(1) null, ptr %2
  br label %55
46:
  %47 = load ptr addrspace(1), ptr %b
  %48 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %47), !dbg !14
  store i64 %48, ptr %b.2
  %49 = load i64, ptr %a.2
  %50 = load i64, ptr %b.2
  %51 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %49, i64 %50)
  %52 = extractvalue {i64, i1} %51, 1
  br i1 %52, label %155, label %151
53:
  %54 = load ptr addrspace(1), ptr %b
  store ptr addrspace(1) %54, ptr %b.1
  store ptr addrspace(1) null, ptr %2
  br label %55
55:
  %56 = call ptr addrspace(1) @_B_c(), !dbg !16
  store ptr addrspace(1) %56, ptr %3
  %57 = load ptr addrspace(1), ptr %2
  %58 = addrspacecast ptr addrspace(1) %57 to ptr
  %59 = ptrtoint ptr %58 to i64
  %60 = and i64 %59, 2233785415175766016
  %61 = icmp eq i64 %60, 0
  br i1 %61, label %70, label %62
62:
  %63 = load ptr addrspace(1), ptr %2
  %64 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %63), !dbg !17
  store i64 %64, ptr %5
  %65 = load ptr addrspace(1), ptr %3
  %66 = addrspacecast ptr addrspace(1) %65 to ptr
  %67 = ptrtoint ptr %66 to i64
  %68 = and i64 %67, 2233785415175766016
  %69 = icmp eq i64 %68, 0
  br i1 %69, label %79, label %72
70:
  %71 = load ptr addrspace(1), ptr %2
  store ptr addrspace(1) %71, ptr %4
  store ptr addrspace(1) null, ptr %9
  br label %81
72:
  %73 = load ptr addrspace(1), ptr %3
  %74 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %73), !dbg !18
  store i64 %74, ptr %7
  %75 = load i64, ptr %5
  %76 = load i64, ptr %7
  %77 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %75, i64 %76)
  %78 = extractvalue {i64, i1} %77, 1
  br i1 %78, label %161, label %157
79:
  %80 = load ptr addrspace(1), ptr %3
  store ptr addrspace(1) %80, ptr %6
  store ptr addrspace(1) null, ptr %9
  br label %81
81:
  %82 = load ptr addrspace(1), ptr %9
  store ptr addrspace(1) %82, ptr %d
  %83 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !21
  %84 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 3
  %85 = load ptr addrspace(1), ptr addrspace(1) %84, align 8
  %86 = bitcast ptr addrspace(1) %85 to ptr addrspace(1)
  %87 = load ptr addrspace(1), ptr %d
  %88 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %86, i64 0, i64 0
  store ptr addrspace(1) %87, ptr addrspace(1) %88
  %89 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %83, i64 0, i32 1
  store i64 1, ptr addrspace(1) %89
  %90 = bitcast ptr addrspace(1) %83 to ptr addrspace(1)
  %91 = getelementptr i8, ptr addrspace(1) %90, i64 864691128455135236
  store ptr addrspace(1) %91, ptr %10
  %92 = load ptr addrspace(1), ptr %10
  call void @_Bb02ioprintln(ptr addrspace(1) %92), !dbg !22
  store ptr addrspace(1) null, ptr %11
  store double 5.5, ptr %e
  store ptr addrspace(1) null, ptr %f
  %93 = load ptr addrspace(1), ptr %f
  %94 = addrspacecast ptr addrspace(1) %93 to ptr
  %95 = ptrtoint ptr %94 to i64
  %96 = and i64 %95, 2233785415175766016
  %97 = icmp eq i64 %96, 0
  br i1 %97, label %106, label %98
98:
  %99 = load ptr addrspace(1), ptr %f
  %100 = call double @_bal_tagged_to_float(ptr addrspace(1) %99), !dbg !23
  store double %100, ptr %f.2
  %101 = load double, ptr %e
  %102 = load double, ptr %f.2
  %103 = fadd double %101, %102
  store double %103, ptr %12
  %104 = load double, ptr %12
  %105 = call ptr addrspace(1) @_bal_float_to_tagged(double %104), !dbg !24
  store ptr addrspace(1) %105, ptr %13
  br label %108
106:
  %107 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %107, ptr %f.1
  store ptr addrspace(1) null, ptr %13
  br label %108
108:
  %109 = call ptr addrspace(1) @_B_g(), !dbg !25
  store ptr addrspace(1) %109, ptr %14
  %110 = load ptr addrspace(1), ptr %13
  %111 = addrspacecast ptr addrspace(1) %110 to ptr
  %112 = ptrtoint ptr %111 to i64
  %113 = and i64 %112, 2233785415175766016
  %114 = icmp eq i64 %113, 0
  br i1 %114, label %123, label %115
115:
  %116 = load ptr addrspace(1), ptr %13
  %117 = call double @_bal_tagged_to_float(ptr addrspace(1) %116), !dbg !26
  store double %117, ptr %16
  %118 = load ptr addrspace(1), ptr %14
  %119 = addrspacecast ptr addrspace(1) %118 to ptr
  %120 = ptrtoint ptr %119 to i64
  %121 = and i64 %120, 2233785415175766016
  %122 = icmp eq i64 %121, 0
  br i1 %122, label %133, label %125
123:
  %124 = load ptr addrspace(1), ptr %13
  store ptr addrspace(1) %124, ptr %15
  store ptr addrspace(1) null, ptr %20
  br label %135
125:
  %126 = load ptr addrspace(1), ptr %14
  %127 = call double @_bal_tagged_to_float(ptr addrspace(1) %126), !dbg !27
  store double %127, ptr %18
  %128 = load double, ptr %16
  %129 = load double, ptr %18
  %130 = fadd double %128, %129
  store double %130, ptr %19
  %131 = load double, ptr %19
  %132 = call ptr addrspace(1) @_bal_float_to_tagged(double %131), !dbg !28
  store ptr addrspace(1) %132, ptr %20
  br label %135
133:
  %134 = load ptr addrspace(1), ptr %14
  store ptr addrspace(1) %134, ptr %17
  store ptr addrspace(1) null, ptr %20
  br label %135
135:
  %136 = load ptr addrspace(1), ptr %20
  store ptr addrspace(1) %136, ptr %h
  %137 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !29
  %138 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %137, i64 0, i32 3
  %139 = load ptr addrspace(1), ptr addrspace(1) %138, align 8
  %140 = bitcast ptr addrspace(1) %139 to ptr addrspace(1)
  %141 = load ptr addrspace(1), ptr %h
  %142 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %140, i64 0, i64 0
  store ptr addrspace(1) %141, ptr addrspace(1) %142
  %143 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %137, i64 0, i32 1
  store i64 1, ptr addrspace(1) %143
  %144 = bitcast ptr addrspace(1) %137 to ptr addrspace(1)
  %145 = getelementptr i8, ptr addrspace(1) %144, i64 864691128455135236
  store ptr addrspace(1) %145, ptr %21
  %146 = load ptr addrspace(1), ptr %21
  call void @_Bb02ioprintln(ptr addrspace(1) %146), !dbg !30
  store ptr addrspace(1) null, ptr %22
  ret void
147:
  %148 = load ptr addrspace(1), ptr %23
  call void @_bal_panic(ptr addrspace(1) %148), !dbg !20
  unreachable
149:
  %150 = call ptr addrspace(1) @_bal_panic_construct(i64 516), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %150), !dbg !12
  unreachable
151:
  %152 = extractvalue {i64, i1} %51, 0
  store i64 %152, ptr %1
  %153 = load i64, ptr %1
  %154 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %153), !dbg !15
  store ptr addrspace(1) %154, ptr %2
  br label %55
155:
  %156 = call ptr addrspace(1) @_bal_panic_construct(i64 1281), !dbg !11
  store ptr addrspace(1) %156, ptr %23
  br label %147
157:
  %158 = extractvalue {i64, i1} %77, 0
  store i64 %158, ptr %8
  %159 = load i64, ptr %8
  %160 = call ptr addrspace(1) @_bal_int_to_tagged(i64 %159), !dbg !19
  store ptr addrspace(1) %160, ptr %9
  br label %81
161:
  %162 = call ptr addrspace(1) @_bal_panic_construct(i64 1281), !dbg !11
  store ptr addrspace(1) %162, ptr %23
  br label %147
}
define internal ptr addrspace(1) @_B_c() !dbg !7 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %19, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !33
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261411), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !34
  store ptr addrspace(1) null, ptr %2
  %16 = and i64 72057594037927935, 5
  %17 = or i64 2449958197289549824, %16
  %18 = getelementptr i8, ptr addrspace(1) null, i64 %17
  ret ptr addrspace(1) %18
19:
  %20 = call ptr addrspace(1) @_bal_panic_construct(i64 3588), !dbg !31
  call void @_bal_panic(ptr addrspace(1) %20), !dbg !32
  unreachable
}
define internal ptr addrspace(1) @_B_g() !dbg !9 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca i8
  %4 = load ptr, ptr @_bal_stack_guard
  %5 = icmp ult ptr %3, %4
  br i1 %5, label %17, label %6
6:
  %7 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !37
  %8 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 3
  %9 = load ptr addrspace(1), ptr addrspace(1) %8, align 8
  %10 = bitcast ptr addrspace(1) %9 to ptr addrspace(1)
  %11 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %10, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261415), ptr addrspace(1) %11
  %12 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %7, i64 0, i32 1
  store i64 1, ptr addrspace(1) %12
  %13 = bitcast ptr addrspace(1) %7 to ptr addrspace(1)
  %14 = getelementptr i8, ptr addrspace(1) %13, i64 864691128455135236
  store ptr addrspace(1) %14, ptr %1
  %15 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %15), !dbg !38
  store ptr addrspace(1) null, ptr %2
  %16 = call ptr addrspace(1) @_bal_float_to_tagged(double 6.5), !dbg !39
  ret ptr addrspace(1) %16
17:
  %18 = call ptr addrspace(1) @_bal_panic_construct(i64 4868), !dbg !35
  call void @_bal_panic(ptr addrspace(1) %18), !dbg !36
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-nillift/4-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 2, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"c", linkageName:"_B_c", scope: !1, file: !1, line: 14, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"g", linkageName:"_B_g", scope: !1, file: !1, line: 19, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 2, column: 16, scope: !5)
!13 = !DILocation(line: 5, column: 15, scope: !5)
!14 = !DILocation(line: 5, column: 15, scope: !5)
!15 = !DILocation(line: 5, column: 15, scope: !5)
!16 = !DILocation(line: 5, column: 21, scope: !5)
!17 = !DILocation(line: 5, column: 19, scope: !5)
!18 = !DILocation(line: 5, column: 19, scope: !5)
!19 = !DILocation(line: 5, column: 19, scope: !5)
!20 = !DILocation(line: 12, column: 0, scope: !5)
!21 = !DILocation(line: 6, column: 15, scope: !5)
!22 = !DILocation(line: 6, column: 4, scope: !5)
!23 = !DILocation(line: 10, column: 17, scope: !5)
!24 = !DILocation(line: 10, column: 17, scope: !5)
!25 = !DILocation(line: 10, column: 23, scope: !5)
!26 = !DILocation(line: 10, column: 21, scope: !5)
!27 = !DILocation(line: 10, column: 21, scope: !5)
!28 = !DILocation(line: 10, column: 21, scope: !5)
!29 = !DILocation(line: 11, column: 15, scope: !5)
!30 = !DILocation(line: 11, column: 4, scope: !5)
!31 = !DILocation(line: 0, column: 0, scope: !7)
!32 = !DILocation(line: 14, column: 9, scope: !7)
!33 = !DILocation(line: 15, column: 15, scope: !7)
!34 = !DILocation(line: 15, column: 4, scope: !7)
!35 = !DILocation(line: 0, column: 0, scope: !9)
!36 = !DILocation(line: 19, column: 9, scope: !9)
!37 = !DILocation(line: 20, column: 15, scope: !9)
!38 = !DILocation(line: 20, column: 4, scope: !9)
!39 = !DILocation(line: 21, column: 4, scope: !9)
