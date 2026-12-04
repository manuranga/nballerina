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
  br i1 %24, label %186, label %25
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
  br i1 %42, label %43, label %46
43:
  %44 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %44, ptr %f.1
  %45 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %45, ptr %i.1
  store ptr addrspace(1) null, ptr %3
  br label %56
46:
  %47 = load ptr addrspace(1), ptr %i
  %48 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %47), !dbg !11
  store i64 %48, ptr %i.2
  %49 = load i64, ptr %i.2
  %50 = sitofp i64 %49 to double
  store double %50, ptr %1
  %51 = load double, ptr %f.2
  %52 = load double, ptr %1
  %53 = fmul double %51, %52
  store double %53, ptr %2
  %54 = load double, ptr %2
  %55 = call ptr addrspace(1) @_bal_float_to_tagged(double %54), !dbg !12
  store ptr addrspace(1) %55, ptr %3
  br label %56
56:
  %57 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !13
  %58 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 3
  %59 = load ptr addrspace(1), ptr addrspace(1) %58, align 8
  %60 = bitcast ptr addrspace(1) %59 to ptr addrspace(1)
  %61 = load ptr addrspace(1), ptr %3
  %62 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %60, i64 0, i64 0
  store ptr addrspace(1) %61, ptr addrspace(1) %62
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %57, i64 0, i32 1
  store i64 1, ptr addrspace(1) %63
  %64 = bitcast ptr addrspace(1) %57 to ptr addrspace(1)
  %65 = getelementptr i8, ptr addrspace(1) %64, i64 864691128455135236
  store ptr addrspace(1) %65, ptr %4
  %66 = load ptr addrspace(1), ptr %4
  call void @_Bb02ioprintln(ptr addrspace(1) %66), !dbg !14
  store ptr addrspace(1) null, ptr %5
  %67 = load ptr addrspace(1), ptr %i
  %68 = addrspacecast ptr addrspace(1) %67 to ptr
  %69 = ptrtoint ptr %68 to i64
  %70 = and i64 %69, 2233785415175766016
  %71 = icmp eq i64 %70, 0
  br i1 %71, label %80, label %72
72:
  %73 = load ptr addrspace(1), ptr %i
  %74 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %73), !dbg !15
  store i64 %74, ptr %i.4
  %75 = load ptr addrspace(1), ptr %f
  %76 = addrspacecast ptr addrspace(1) %75 to ptr
  %77 = ptrtoint ptr %76 to i64
  %78 = and i64 %77, 2233785415175766016
  %79 = icmp eq i64 %78, 0
  br i1 %79, label %80, label %83
80:
  %81 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %81, ptr %i.3
  %82 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %82, ptr %f.3
  store ptr addrspace(1) null, ptr %8
  br label %93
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
  br label %93
93:
  %94 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !18
  %95 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %94, i64 0, i32 3
  %96 = load ptr addrspace(1), ptr addrspace(1) %95, align 8
  %97 = bitcast ptr addrspace(1) %96 to ptr addrspace(1)
  %98 = load ptr addrspace(1), ptr %8
  %99 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %97, i64 0, i64 0
  store ptr addrspace(1) %98, ptr addrspace(1) %99
  %100 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %94, i64 0, i32 1
  store i64 1, ptr addrspace(1) %100
  %101 = bitcast ptr addrspace(1) %94 to ptr addrspace(1)
  %102 = getelementptr i8, ptr addrspace(1) %101, i64 864691128455135236
  store ptr addrspace(1) %102, ptr %9
  %103 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %103), !dbg !19
  store ptr addrspace(1) null, ptr %10
  %104 = load ptr addrspace(1), ptr %f
  %105 = addrspacecast ptr addrspace(1) %104 to ptr
  %106 = ptrtoint ptr %105 to i64
  %107 = and i64 %106, 2233785415175766016
  %108 = icmp eq i64 %107, 0
  br i1 %108, label %117, label %109
109:
  %110 = load ptr addrspace(1), ptr %f
  %111 = call double @_bal_tagged_to_float(ptr addrspace(1) %110), !dbg !20
  store double %111, ptr %f.6
  %112 = load ptr addrspace(1), ptr %i
  %113 = addrspacecast ptr addrspace(1) %112 to ptr
  %114 = ptrtoint ptr %113 to i64
  %115 = and i64 %114, 2233785415175766016
  %116 = icmp eq i64 %115, 0
  br i1 %116, label %117, label %120
117:
  %118 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %118, ptr %f.5
  %119 = load ptr addrspace(1), ptr %i
  store ptr addrspace(1) %119, ptr %i.5
  store ptr addrspace(1) null, ptr %13
  br label %130
120:
  %121 = load ptr addrspace(1), ptr %i
  %122 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %121), !dbg !21
  store i64 %122, ptr %i.6
  %123 = load i64, ptr %i.6
  %124 = sitofp i64 %123 to double
  store double %124, ptr %11
  %125 = load double, ptr %f.6
  %126 = load double, ptr %11
  %127 = fdiv double %125, %126
  store double %127, ptr %12
  %128 = load double, ptr %12
  %129 = call ptr addrspace(1) @_bal_float_to_tagged(double %128), !dbg !22
  store ptr addrspace(1) %129, ptr %13
  br label %130
130:
  %131 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !23
  %132 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %131, i64 0, i32 3
  %133 = load ptr addrspace(1), ptr addrspace(1) %132, align 8
  %134 = bitcast ptr addrspace(1) %133 to ptr addrspace(1)
  %135 = load ptr addrspace(1), ptr %13
  %136 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %134, i64 0, i64 0
  store ptr addrspace(1) %135, ptr addrspace(1) %136
  %137 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %131, i64 0, i32 1
  store i64 1, ptr addrspace(1) %137
  %138 = bitcast ptr addrspace(1) %131 to ptr addrspace(1)
  %139 = getelementptr i8, ptr addrspace(1) %138, i64 864691128455135236
  store ptr addrspace(1) %139, ptr %14
  %140 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %140), !dbg !24
  store ptr addrspace(1) null, ptr %15
  %141 = load ptr addrspace(1), ptr %f
  %142 = addrspacecast ptr addrspace(1) %141 to ptr
  %143 = ptrtoint ptr %142 to i64
  %144 = and i64 %143, 2233785415175766016
  %145 = icmp eq i64 %144, 0
  br i1 %145, label %154, label %146
146:
  %147 = load ptr addrspace(1), ptr %f
  %148 = call double @_bal_tagged_to_float(ptr addrspace(1) %147), !dbg !25
  store double %148, ptr %f.8
  %149 = load ptr addrspace(1), ptr %n
  %150 = addrspacecast ptr addrspace(1) %149 to ptr
  %151 = ptrtoint ptr %150 to i64
  %152 = and i64 %151, 2233785415175766016
  %153 = icmp eq i64 %152, 0
  br i1 %153, label %154, label %157
154:
  %155 = load ptr addrspace(1), ptr %f
  store ptr addrspace(1) %155, ptr %f.7
  %156 = load ptr addrspace(1), ptr %n
  store ptr addrspace(1) %156, ptr %n.1
  store ptr addrspace(1) null, ptr %18
  br label %167
157:
  %158 = load ptr addrspace(1), ptr %n
  %159 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %158), !dbg !26
  store i64 %159, ptr %n.2
  %160 = load i64, ptr %n.2
  %161 = sitofp i64 %160 to double
  store double %161, ptr %16
  %162 = load double, ptr %f.8
  %163 = load double, ptr %16
  %164 = fmul double %162, %163
  store double %164, ptr %17
  %165 = load double, ptr %17
  %166 = call ptr addrspace(1) @_bal_float_to_tagged(double %165), !dbg !27
  store ptr addrspace(1) %166, ptr %18
  br label %167
167:
  %168 = load ptr addrspace(1), ptr %18
  %169 = addrspacecast ptr addrspace(1) %168 to ptr
  %170 = ptrtoint ptr %169 to i64
  %171 = and i64 %170, 2233785415175766016
  %172 = icmp eq i64 %171, 0
  store i1 %172, ptr %19
  %173 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !28
  %174 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %173, i64 0, i32 3
  %175 = load ptr addrspace(1), ptr addrspace(1) %174, align 8
  %176 = bitcast ptr addrspace(1) %175 to ptr addrspace(1)
  %177 = load i1, ptr %19
  %178 = zext i1 %177 to i64
  %179 = or i64 %178, 72057594037927936
  %180 = getelementptr i8, ptr addrspace(1) null, i64 %179
  %181 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %176, i64 0, i64 0
  store ptr addrspace(1) %180, ptr addrspace(1) %181
  %182 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %173, i64 0, i32 1
  store i64 1, ptr addrspace(1) %182
  %183 = bitcast ptr addrspace(1) %173 to ptr addrspace(1)
  %184 = getelementptr i8, ptr addrspace(1) %183, i64 864691128455135236
  store ptr addrspace(1) %184, ptr %20
  %185 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %185), !dbg !29
  store ptr addrspace(1) null, ptr %21
  ret void
186:
  %187 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %187), !dbg !8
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
