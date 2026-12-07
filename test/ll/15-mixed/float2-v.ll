@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %i = alloca i64
  %f = alloca double
  %1 = alloca double
  %2 = alloca double
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca double
  %6 = alloca double
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %v = alloca ptr addrspace(1)
  %9 = alloca ptr addrspace(1)
  %10 = alloca double
  %11 = alloca double
  %12 = alloca double
  %13 = alloca double
  %14 = alloca ptr addrspace(1)
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca i8
  %18 = load ptr, ptr @_bal_stack_guard
  %19 = icmp ult ptr %17, %18
  br i1 %19, label %72, label %20
20:
  store i64 2, ptr %i
  store double 1.5, ptr %f
  %21 = load i64, ptr %i
  %22 = sitofp i64 %21 to double
  store double %22, ptr %1
  %23 = load double, ptr %f
  %24 = load double, ptr %1
  %25 = fmul double %23, %24
  store double %25, ptr %2
  %26 = load double, ptr %2
  store double %26, ptr %f
  %27 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !9
  %28 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 3
  %29 = load ptr addrspace(1), ptr addrspace(1) %28, align 8
  %30 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %31 = load double, ptr %f
  %32 = call ptr addrspace(1) @_bal_float_to_tagged(double %31), !dbg !10
  %33 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %30, i64 0, i64 0
  store ptr addrspace(1) %32, ptr addrspace(1) %33
  %34 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 1
  store i64 1, ptr addrspace(1) %34
  %35 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %36 = getelementptr i8, ptr addrspace(1) %35, i64 864691128455135236
  store ptr addrspace(1) %36, ptr %3
  %37 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %37), !dbg !11
  store ptr addrspace(1) null, ptr %4
  %38 = load i64, ptr %i
  %39 = sitofp i64 %38 to double
  store double %39, ptr %5
  %40 = load double, ptr %f
  %41 = load double, ptr %5
  %42 = fdiv double %40, %41
  store double %42, ptr %6
  %43 = load double, ptr %6
  store double %43, ptr %f
  %44 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !12
  %45 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 3
  %46 = load ptr addrspace(1), ptr addrspace(1) %45, align 8
  %47 = bitcast ptr addrspace(1) %46 to ptr addrspace(1)
  %48 = load double, ptr %f
  %49 = call ptr addrspace(1) @_bal_float_to_tagged(double %48), !dbg !13
  %50 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %47, i64 0, i64 0
  store ptr addrspace(1) %49, ptr addrspace(1) %50
  %51 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %44, i64 0, i32 1
  store i64 1, ptr addrspace(1) %51
  %52 = bitcast ptr addrspace(1) %44 to ptr addrspace(1)
  %53 = getelementptr i8, ptr addrspace(1) %52, i64 864691128455135236
  store ptr addrspace(1) %53, ptr %7
  %54 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %54), !dbg !14
  store ptr addrspace(1) null, ptr %8
  %55 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !15
  %56 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %55, i64 0, i32 3
  %57 = load ptr addrspace(1), ptr addrspace(1) %56, align 8
  %58 = bitcast ptr addrspace(1) %57 to ptr addrspace(1)
  %59 = getelementptr inbounds [0 x double], ptr addrspace(1) %58, i64 0, i64 0
  store double 1.0, ptr addrspace(1) %59
  %60 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %55, i64 0, i32 1
  store i64 1, ptr addrspace(1) %60
  %61 = bitcast ptr addrspace(1) %55 to ptr addrspace(1)
  %62 = getelementptr i8, ptr addrspace(1) %61, i64 864691128455135236
  store ptr addrspace(1) %62, ptr %9
  %63 = load ptr addrspace(1), ptr %9
  store ptr addrspace(1) %63, ptr %v
  %64 = load ptr addrspace(1), ptr %v
  %65 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 72057594037927928)
  %66 = bitcast ptr addrspace(1) %65 to ptr addrspace(1)
  %67 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 1
  %68 = load i64, ptr addrspace(1) %67, align 8
  %69 = icmp ult i64 0, %68
  br i1 %69, label %74, label %77
70:
  %71 = load ptr addrspace(1), ptr %16
  call void @_bal_panic(ptr addrspace(1) %71), !dbg !20
  unreachable
72:
  %73 = call ptr addrspace(1) @_bal_panic_construct(i64 772), !dbg !7
  call void @_bal_panic(ptr addrspace(1) %73), !dbg !8
  unreachable
74:
  %75 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %64, i64 4)
  %76 = icmp ne ptr addrspace(1) %75, null
  br i1 %76, label %79, label %85
77:
  %78 = call ptr addrspace(1) @_bal_panic_construct(i64 2821), !dbg !7
  store ptr addrspace(1) %78, ptr %16
  br label %70
79:
  %80 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = getelementptr inbounds [0 x double], ptr addrspace(1) %82, i64 0, i64 0
  %84 = load double, ptr addrspace(1) %83, align 8
  store double %84, ptr %10
  br label %91
85:
  %86 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 0
  %87 = load ptr, ptr addrspace(1) %86, align 8
  %88 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %87, i64 0, i32 9
  %89 = load ptr, ptr %88, align 8
  %90 = call double %89(ptr addrspace(1) %64, i64 0)
  store double %90, ptr %10
  br label %91
91:
  %92 = load i64, ptr %i
  %93 = sitofp i64 %92 to double
  store double %93, ptr %11
  %94 = load double, ptr %10
  %95 = load double, ptr %11
  %96 = fmul double %94, %95
  store double %96, ptr %12
  %97 = load ptr addrspace(1), ptr %v
  %98 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %97, i64 72057594037927928), !dbg !16
  %99 = bitcast ptr addrspace(1) %98 to ptr addrspace(1)
  %100 = load double, ptr %12
  %101 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %97, i64 4)
  %102 = icmp ne ptr addrspace(1) %101, null
  br i1 %102, label %103, label %107
103:
  %104 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %99, i64 0, i32 1
  %105 = load i64, ptr addrspace(1) %104, align 8
  %106 = icmp ult i64 0, %105
  br i1 %106, label %121, label %107
107:
  %108 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %99, i64 0, i32 0
  %109 = load ptr, ptr addrspace(1) %108, align 8
  %110 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %109, i64 0, i32 10
  %111 = load ptr, ptr %110, align 8
  %112 = call i64 %111(ptr addrspace(1) %97, i64 0, double %100)
  %113 = icmp eq i64 %112, 0
  br i1 %113, label %126, label %127
114:
  %115 = load ptr addrspace(1), ptr %v
  %116 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %115, i64 72057594037927928)
  %117 = bitcast ptr addrspace(1) %116 to ptr addrspace(1)
  %118 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %117, i64 0, i32 1
  %119 = load i64, ptr addrspace(1) %118, align 8
  %120 = icmp ult i64 0, %119
  br i1 %120, label %130, label %133
121:
  %122 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %99, i64 0, i32 3
  %123 = load ptr addrspace(1), ptr addrspace(1) %122, align 8
  %124 = bitcast ptr addrspace(1) %123 to ptr addrspace(1)
  %125 = getelementptr inbounds [0 x double], ptr addrspace(1) %124, i64 0, i64 0
  store double %100, ptr addrspace(1) %125
  br label %114
126:
  br label %114
127:
  %128 = or i64 %112, 2816
  %129 = call ptr addrspace(1) @_bal_panic_construct(i64 %128), !dbg !7
  store ptr addrspace(1) %129, ptr %16
  br label %70
130:
  %131 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %115, i64 4)
  %132 = icmp ne ptr addrspace(1) %131, null
  br i1 %132, label %135, label %141
133:
  %134 = call ptr addrspace(1) @_bal_panic_construct(i64 3077), !dbg !7
  store ptr addrspace(1) %134, ptr %16
  br label %70
135:
  %136 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %117, i64 0, i32 3
  %137 = load ptr addrspace(1), ptr addrspace(1) %136, align 8
  %138 = bitcast ptr addrspace(1) %137 to ptr addrspace(1)
  %139 = getelementptr inbounds [0 x double], ptr addrspace(1) %138, i64 0, i64 0
  %140 = load double, ptr addrspace(1) %139, align 8
  store double %140, ptr %13
  br label %147
141:
  %142 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %117, i64 0, i32 0
  %143 = load ptr, ptr addrspace(1) %142, align 8
  %144 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %143, i64 0, i32 9
  %145 = load ptr, ptr %144, align 8
  %146 = call double %145(ptr addrspace(1) %115, i64 0)
  store double %146, ptr %13
  br label %147
147:
  %148 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !17
  %149 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %148, i64 0, i32 3
  %150 = load ptr addrspace(1), ptr addrspace(1) %149, align 8
  %151 = bitcast ptr addrspace(1) %150 to ptr addrspace(1)
  %152 = load double, ptr %13
  %153 = call ptr addrspace(1) @_bal_float_to_tagged(double %152), !dbg !18
  %154 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %151, i64 0, i64 0
  store ptr addrspace(1) %153, ptr addrspace(1) %154
  %155 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %148, i64 0, i32 1
  store i64 1, ptr addrspace(1) %155
  %156 = bitcast ptr addrspace(1) %148 to ptr addrspace(1)
  %157 = getelementptr i8, ptr addrspace(1) %156, i64 864691128455135236
  store ptr addrspace(1) %157, ptr %14
  %158 = load ptr addrspace(1), ptr %14
  call void @_Bb02ioprintln(ptr addrspace(1) %158), !dbg !19
  store ptr addrspace(1) null, ptr %15
  ret void
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-mixed/float2-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 3, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = !DILocation(line: 0, column: 0, scope: !5)
!8 = !DILocation(line: 3, column: 16, scope: !5)
!9 = !DILocation(line: 7, column: 15, scope: !5)
!10 = !DILocation(line: 7, column: 15, scope: !5)
!11 = !DILocation(line: 7, column: 4, scope: !5)
!12 = !DILocation(line: 9, column: 15, scope: !5)
!13 = !DILocation(line: 9, column: 15, scope: !5)
!14 = !DILocation(line: 9, column: 4, scope: !5)
!15 = !DILocation(line: 10, column: 16, scope: !5)
!16 = !DILocation(line: 11, column: 5, scope: !5)
!17 = !DILocation(line: 12, column: 15, scope: !5)
!18 = !DILocation(line: 12, column: 15, scope: !5)
!19 = !DILocation(line: 12, column: 4, scope: !5)
!20 = !DILocation(line: 13, column: 0, scope: !5)
