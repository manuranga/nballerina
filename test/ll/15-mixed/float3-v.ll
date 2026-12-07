@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare double @_bal_tagged_to_float(ptr addrspace(1) readonly)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %i = alloca ptr addrspace(1)
  %f = alloca ptr addrspace(1)
  %n = alloca ptr addrspace(1)
  %f.1 = alloca ptr addrspace(1)
  %f.2 = alloca double
  %i.1 = alloca ptr addrspace(1)
  %i.2 = alloca i64
  %1 = alloca double
  %2 = alloca double
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %i.3 = alloca ptr addrspace(1)
  %i.4 = alloca i64
  %f.3 = alloca ptr addrspace(1)
  %f.4 = alloca double
  %6 = alloca double
  %7 = alloca double
  %8 = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %f.5 = alloca ptr addrspace(1)
  %f.6 = alloca double
  %i.5 = alloca ptr addrspace(1)
  %i.6 = alloca i64
  %11 = alloca double
  %12 = alloca double
  %13 = alloca ptr addrspace(1)
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %f.7 = alloca ptr addrspace(1)
  %f.8 = alloca double
  %n.1 = alloca ptr addrspace(1)
  %n.2 = alloca i64
  %16 = alloca double
  %17 = alloca double
  %18 = alloca ptr addrspace(1)
  %19 = alloca i1
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca i8
  %23 = load ptr, ptr @_bal_stack_guard
  %24 = icmp ult ptr %22, %23
  br i1 %24, label %190, label %25
25:
  %26 = and i64 72057594037927935, 3
  %27 = or i64 2449958197289549824, %26
  %28 = getelementptr i8, ptr addrspace(1) null, i64 %27
  store ptr addrspace(1) %28, ptr %i
  %29 = call ptr addrspace(1) @_bal_float_to_tagged(double 1.5), !dbg !9
  store ptr addrspace(1) %29, ptr %f
  store ptr addrspace(1) null, ptr %n
  %30 = load ptr addrspace(1), ptr %f
  %31 = addrspacecast ptr addrspace(1) %30 to ptr
  %32 = ptrtoint ptr %31 to i64
  %33 = and i64 %32, 2233785415175766016
  %34 = icmp eq i64 %33, 0
  br i1 %34, label %43, label %35
35:
  %36 = load ptr addrspace(1), ptr %f
  %37 = call double @_bal_tagged_to_float(ptr addrspace(1) %36), !dbg !10
  store double %37, ptr %f.2
  %38 = load ptr addrspace(1), ptr %i
  %39 = addrspacecast ptr addrspace(1) %38 to ptr
  %40 = ptrtoint ptr %39 to i64
  %41 = and i64 %40, 2233785415175766016
  %42 = icmp eq i64 %41, 0
  br i1 %42, label %55, label %45
43:
  %44 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %44, ptr %f.1
  store ptr addrspace(1) null, ptr %3
  br label %57
45:
  %46 = load ptr addrspace(1), ptr %i
  %47 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %46), !dbg !11
  store i64 %47, ptr %i.2
  %48 = load i64, ptr %i.2
  %49 = sitofp i64 %48 to double
  store double %49, ptr %1
  %50 = load double, ptr %f.2
  %51 = load double, ptr %1
  %52 = fmul double %50, %51
  store double %52, ptr %2
  %53 = load double, ptr %2
  %54 = call ptr addrspace(1) @_bal_float_to_tagged(double %53), !dbg !12
  store ptr addrspace(1) %54, ptr %3
  br label %57
55:
  %56 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %56, ptr %i.1
  store ptr addrspace(1) null, ptr %3
  br label %57
57:
  %58 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !13
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %58, i64 0, i32 3
  %60 = load ptr addrspace(1), ptr addrspace(1) %59, align 8
  %61 = bitcast ptr addrspace(1) %60 to ptr addrspace(1)
  %62 = load ptr addrspace(1), ptr %3
  %63 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %61, i64 0, i64 0
  store ptr addrspace(1) %62, ptr addrspace(1) %63
  %64 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %58, i64 0, i32 1
  store i64 1, ptr addrspace(1) %64
  %65 = bitcast ptr addrspace(1) %58 to ptr addrspace(1)
  %66 = getelementptr i8, ptr addrspace(1) %65, i64 864691128455135236
  store ptr addrspace(1) %66, ptr %4
  %67 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %67), !dbg !14
  store ptr addrspace(1) null, ptr %5
  %68 = load ptr addrspace(1), ptr %i
  %69 = addrspacecast ptr addrspace(1) %68 to ptr
  %70 = ptrtoint ptr %69 to i64
  %71 = and i64 %70, 2233785415175766016
  %72 = icmp eq i64 %71, 0
  br i1 %72, label %81, label %73
73:
  %74 = load ptr addrspace(1), ptr %i
  %75 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %74), !dbg !15
  store i64 %75, ptr %i.4
  %76 = load ptr addrspace(1), ptr %f
  %77 = addrspacecast ptr addrspace(1) %76 to ptr
  %78 = ptrtoint ptr %77 to i64
  %79 = and i64 %78, 2233785415175766016
  %80 = icmp eq i64 %79, 0
  br i1 %80, label %93, label %83
81:
  %82 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %82, ptr %i.3
  store ptr addrspace(1) null, ptr %8
  br label %95
83:
  %84 = load ptr addrspace(1), ptr %f
  %85 = call double @_bal_tagged_to_float(ptr addrspace(1) %84), !dbg !16
  store double %85, ptr %f.4
  %86 = load i64, ptr %i.4
  %87 = sitofp i64 %86 to double
  store double %87, ptr %6
  %88 = load double, ptr %6
  %89 = load double, ptr %f.4
  %90 = fmul double %88, %89
  store double %90, ptr %7
  %91 = load double, ptr %7
  %92 = call ptr addrspace(1) @_bal_float_to_tagged(double %91), !dbg !17
  store ptr addrspace(1) %92, ptr %8
  br label %95
93:
  %94 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %94, ptr %f.3
  store ptr addrspace(1) null, ptr %8
  br label %95
95:
  %96 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !18
  %97 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %96, i64 0, i32 3
  %98 = load ptr addrspace(1), ptr addrspace(1) %97, align 8
  %99 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %100 = load ptr addrspace(1), ptr %8
  %101 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %99, i64 0, i64 0
  store ptr addrspace(1) %100, ptr addrspace(1) %101
  %102 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %96, i64 0, i32 1
  store i64 1, ptr addrspace(1) %102
  %103 = bitcast ptr addrspace(1) %96 to ptr addrspace(1)
  %104 = getelementptr i8, ptr addrspace(1) %103, i64 864691128455135236
  store ptr addrspace(1) %104, ptr %9
  %105 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %105), !dbg !19
  store ptr addrspace(1) null, ptr %10
  %106 = load ptr addrspace(1), ptr %f
  %107 = addrspacecast ptr addrspace(1) %106 to ptr
  %108 = ptrtoint ptr %107 to i64
  %109 = and i64 %108, 2233785415175766016
  %110 = icmp eq i64 %109, 0
  br i1 %110, label %119, label %111
111:
  %112 = load ptr addrspace(1), ptr %f
  %113 = call double @_bal_tagged_to_float(ptr addrspace(1) %112), !dbg !20
  store double %113, ptr %f.6
  %114 = load ptr addrspace(1), ptr %i
  %115 = addrspacecast ptr addrspace(1) %114 to ptr
  %116 = ptrtoint ptr %115 to i64
  %117 = and i64 %116, 2233785415175766016
  %118 = icmp eq i64 %117, 0
  br i1 %118, label %131, label %121
119:
  %120 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %120, ptr %f.5
  store ptr addrspace(1) null, ptr %13
  br label %133
121:
  %122 = load ptr addrspace(1), ptr %i
  %123 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %122), !dbg !21
  store i64 %123, ptr %i.6
  %124 = load i64, ptr %i.6
  %125 = sitofp i64 %124 to double
  store double %125, ptr %11
  %126 = load double, ptr %f.6
  %127 = load double, ptr %11
  %128 = fdiv double %126, %127
  store double %128, ptr %12
  %129 = load double, ptr %12
  %130 = call ptr addrspace(1) @_bal_float_to_tagged(double %129), !dbg !22
  store ptr addrspace(1) %130, ptr %13
  br label %133
131:
  %132 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %132, ptr %i.5
  store ptr addrspace(1) null, ptr %13
  br label %133
133:
  %134 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !23
  %135 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %134, i64 0, i32 3
  %136 = load ptr addrspace(1), ptr addrspace(1) %135, align 8
  %137 = bitcast ptr addrspace(1) %136 to ptr addrspace(1)
  %138 = load ptr addrspace(1), ptr %13
  %139 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %137, i64 0, i64 0
  store ptr addrspace(1) %138, ptr addrspace(1) %139
  %140 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %134, i64 0, i32 1
  store i64 1, ptr addrspace(1) %140
  %141 = bitcast ptr addrspace(1) %134 to ptr addrspace(1)
  %142 = getelementptr i8, ptr addrspace(1) %141, i64 864691128455135236
  store ptr addrspace(1) %142, ptr %14
  %143 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %143), !dbg !24
  store ptr addrspace(1) null, ptr %15
  %144 = load ptr addrspace(1), ptr %f
  %145 = addrspacecast ptr addrspace(1) %144 to ptr
  %146 = ptrtoint ptr %145 to i64
  %147 = and i64 %146, 2233785415175766016
  %148 = icmp eq i64 %147, 0
  br i1 %148, label %157, label %149
149:
  %150 = load ptr addrspace(1), ptr %f
  %151 = call double @_bal_tagged_to_float(ptr addrspace(1) %150), !dbg !25
  store double %151, ptr %f.8
  %152 = load ptr addrspace(1), ptr %n
  %153 = addrspacecast ptr addrspace(1) %152 to ptr
  %154 = ptrtoint ptr %153 to i64
  %155 = and i64 %154, 2233785415175766016
  %156 = icmp eq i64 %155, 0
  br i1 %156, label %169, label %159
157:
  %158 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %158, ptr %f.7
  store ptr addrspace(1) null, ptr %18
  br label %171
159:
  %160 = load ptr addrspace(1), ptr %n
  %161 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %160), !dbg !26
  store i64 %161, ptr %n.2
  %162 = load i64, ptr %n.2
  %163 = sitofp i64 %162 to double
  store double %163, ptr %16
  %164 = load double, ptr %f.8
  %165 = load double, ptr %16
  %166 = fmul double %164, %165
  store double %166, ptr %17
  %167 = load double, ptr %17
  %168 = call ptr addrspace(1) @_bal_float_to_tagged(double %167), !dbg !27
  store ptr addrspace(1) %168, ptr %18
  br label %171
169:
  %170 = load ptr addrspace(1), ptr %n
  store ptr addrspace(1) %170, ptr %n.1
  store ptr addrspace(1) null, ptr %18
  br label %171
171:
  %172 = load ptr addrspace(1), ptr %18
  %173 = addrspacecast ptr addrspace(1) %172 to ptr
  %174 = ptrtoint ptr %173 to i64
  %175 = and i64 %174, 2233785415175766016
  %176 = icmp eq i64 %175, 0
  store i1 %176, ptr %19
  %177 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !28
  %178 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %177, i64 0, i32 3
  %179 = load ptr addrspace(1), ptr addrspace(1) %178, align 8
  %180 = bitcast ptr addrspace(1) %179 to ptr addrspace(1)
  %181 = load i1, ptr %19
  %182 = zext i1 %181 to i64
  %183 = or i64 %182, 72057594037927936
  %184 = getelementptr i8, ptr addrspace(1) null, i64 %183
  %185 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %180, i64 0, i64 0
  store ptr addrspace(1) %184, ptr addrspace(1) %185
  %186 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %177, i64 0, i32 1
  store i64 1, ptr addrspace(1) %186
  %187 = bitcast ptr addrspace(1) %177 to ptr addrspace(1)
  %188 = getelementptr i8, ptr addrspace(1) %187, i64 864691128455135236
  store ptr addrspace(1) %188, ptr %20
  %189 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %189), !dbg !29
  store ptr addrspace(1) null, ptr %21
  ret void
190:
  %191 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %191), !dbg !8
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-mixed/float3-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 5, column: 13, scope: !5)
!10 = !DILocation(line: 7, column: 17, scope: !5)
!11 = !DILocation(line: 7, column: 17, scope: !5)
!12 = !DILocation(line: 7, column: 17, scope: !5)
!13 = !DILocation(line: 7, column: 15, scope: !5)
!14 = !DILocation(line: 7, column: 4, scope: !5)
!15 = !DILocation(line: 8, column: 17, scope: !5)
!16 = !DILocation(line: 8, column: 17, scope: !5)
!17 = !DILocation(line: 8, column: 17, scope: !5)
!18 = !DILocation(line: 8, column: 15, scope: !5)
!19 = !DILocation(line: 8, column: 4, scope: !5)
!20 = !DILocation(line: 9, column: 17, scope: !5)
!21 = !DILocation(line: 9, column: 17, scope: !5)
!22 = !DILocation(line: 9, column: 17, scope: !5)
!23 = !DILocation(line: 9, column: 15, scope: !5)
!24 = !DILocation(line: 9, column: 4, scope: !5)
!25 = !DILocation(line: 10, column: 17, scope: !5)
!26 = !DILocation(line: 10, column: 17, scope: !5)
!27 = !DILocation(line: 10, column: 17, scope: !5)
!28 = !DILocation(line: 10, column: 15, scope: !5)
!29 = !DILocation(line: 10, column: 4, scope: !5)
