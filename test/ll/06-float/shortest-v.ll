@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.str0 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 22, i16 22, [28 x i8] c"2.9802322387695312E-8 \00\00\00\00\00\00"}, align 8
@.str1 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 22, i16 22, [28 x i8] c"-2.109808898695963E16 \00\00\00\00\00\00"}, align 8
@.str2 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 22, i16 22, [28 x i8] c"3.565696426638848E286 \00\00\00\00\00\00"}, align 8
@.str3 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 22, i16 22, [28 x i8] c"9.352546905515962E198 \00\00\00\00\00\00"}, align 8
@.str4 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 23, i16 23, [28 x i8] c"1.1641915941515765E147 \00\00\00\00\00"}, align 8
@.str5 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 21, i16 21, [28 x i8] c"6.113038548785718E16 \00\00\00\00\00\00\00"}, align 8
@.str6 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 21, i16 21, [28 x i8] c"1.96041390321612E167 \00\00\00\00\00\00\00"}, align 8
@.str7 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 23, i16 23, [28 x i8] c"1.1483344720436904E-85 \00\00\00\00\00"}, align 8
@.str8 = internal unnamed_addr constant {i16, i16, [20 x i8]} {i16 20, i16 20, [20 x i8] c"8.16763205492402E16 "}, align 8
@.str9 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 23, i16 23, [28 x i8] c"1.5693361765301175E106 \00\00\00\00\00"}, align 8
@.str10 = internal unnamed_addr constant {i16, i16, [20 x i8]} {i16 20, i16 20, [20 x i8] c"6.56880548938384E39 "}, align 8
@.str11 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 23, i16 23, [28 x i8] c"6.461782125206272E-220 \00\00\00\00\00"}, align 8
@.str12 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 21, i16 21, [28 x i8] c"2.576980327478044E17 \00\00\00\00\00\00\00"}, align 8
@.str13 = internal unnamed_addr constant {i16, i16, [28 x i8]} {i16 22, i16 22, [28 x i8] c"1.8820702707321848E15 \00\00\00\00\00\00"}, align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare ptr addrspace(1) @_bal_float_to_tagged(double)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64, i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
define void @_B04rootmain() !dbg !5 {
  %1 = alloca double
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca double
  %5 = alloca double
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca double
  %9 = alloca ptr addrspace(1)
  %10 = alloca ptr addrspace(1)
  %11 = alloca double
  %12 = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca double
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca double
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca double
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca double
  %24 = alloca ptr addrspace(1)
  %25 = alloca ptr addrspace(1)
  %26 = alloca double
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %29 = alloca double
  %30 = alloca ptr addrspace(1)
  %31 = alloca ptr addrspace(1)
  %32 = alloca double
  %33 = alloca ptr addrspace(1)
  %34 = alloca ptr addrspace(1)
  %35 = alloca double
  %36 = alloca ptr addrspace(1)
  %37 = alloca ptr addrspace(1)
  %38 = alloca double
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %41 = alloca double
  %42 = alloca ptr addrspace(1)
  %43 = alloca ptr addrspace(1)
  %44 = alloca ptr addrspace(1)
  %45 = alloca ptr addrspace(1)
  %46 = alloca i8
  %47 = load ptr, ptr @_bal_stack_guard
  %48 = icmp ult ptr %46, %47
  br i1 %48, label %245, label %49
49:
  %50 = call double @_B_scaled(i64 1, i64 -25), !dbg !11
  store double %50, ptr %1
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !12
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str0 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %55
  %56 = load double, ptr %1
  %57 = call ptr addrspace(1) @_bal_float_to_tagged(double %56), !dbg !13
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 1
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 2, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %2
  %62 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %62), !dbg !14
  store ptr addrspace(1) null, ptr %3
  %63 = call double @_B_scaled(i64 1318630561684977, i64 4), !dbg !15
  store double %63, ptr %4
  %64 = load double, ptr %4
  %65 = fneg double %64
  store double %65, ptr %5
  %66 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !16
  %67 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 3
  %68 = load ptr addrspace(1), ptr addrspace(1) %67, align 8
  %69 = bitcast ptr addrspace(1) %68 to ptr addrspace(1)
  %70 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %69, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str1 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %70
  %71 = load double, ptr %5
  %72 = call ptr addrspace(1) @_bal_float_to_tagged(double %71), !dbg !17
  %73 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %69, i64 0, i64 1
  store ptr addrspace(1) %72, ptr addrspace(1) %73
  %74 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %66, i64 0, i32 1
  store i64 2, ptr addrspace(1) %74
  %75 = bitcast ptr addrspace(1) %66 to ptr addrspace(1)
  %76 = getelementptr i8, ptr addrspace(1) %75, i64 864691128455135236
  store ptr addrspace(1) %76, ptr %6
  %77 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %77), !dbg !18
  store ptr addrspace(1) null, ptr %7
  %78 = call double @_B_scaled(i64 8436809905484291, i64 899), !dbg !19
  store double %78, ptr %8
  %79 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !20
  %80 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 3
  %81 = load ptr addrspace(1), ptr addrspace(1) %80, align 8
  %82 = bitcast ptr addrspace(1) %81 to ptr addrspace(1)
  %83 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %82, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str2 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %83
  %84 = load double, ptr %8
  %85 = call ptr addrspace(1) @_bal_float_to_tagged(double %84), !dbg !21
  %86 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %82, i64 0, i64 1
  store ptr addrspace(1) %85, ptr addrspace(1) %86
  %87 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %79, i64 0, i32 1
  store i64 2, ptr addrspace(1) %87
  %88 = bitcast ptr addrspace(1) %79 to ptr addrspace(1)
  %89 = getelementptr i8, ptr addrspace(1) %88, i64 864691128455135236
  store ptr addrspace(1) %89, ptr %9
  %90 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %90), !dbg !22
  store ptr addrspace(1) null, ptr %10
  %91 = call double @_B_scaled(i64 2201063337588811, i64 610), !dbg !23
  store double %91, ptr %11
  %92 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !24
  %93 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %92, i64 0, i32 3
  %94 = load ptr addrspace(1), ptr addrspace(1) %93, align 8
  %95 = bitcast ptr addrspace(1) %94 to ptr addrspace(1)
  %96 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %95, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str3 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %96
  %97 = load double, ptr %11
  %98 = call ptr addrspace(1) @_bal_float_to_tagged(double %97), !dbg !25
  %99 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %95, i64 0, i64 1
  store ptr addrspace(1) %98, ptr addrspace(1) %99
  %100 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %92, i64 0, i32 1
  store i64 2, ptr addrspace(1) %100
  %101 = bitcast ptr addrspace(1) %92 to ptr addrspace(1)
  %102 = getelementptr i8, ptr addrspace(1) %101, i64 864691128455135236
  store ptr addrspace(1) %102, ptr %12
  %103 = load ptr addrspace(1), ptr %12
  call void @_Bb02ioprintln(ptr addrspace(1) %103), !dbg !26
  store ptr addrspace(1) null, ptr %13
  %104 = call double @_B_scaled(i64 6560642148319943, i64 436), !dbg !27
  store double %104, ptr %14
  %105 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !28
  %106 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %105, i64 0, i32 3
  %107 = load ptr addrspace(1), ptr addrspace(1) %106, align 8
  %108 = bitcast ptr addrspace(1) %107 to ptr addrspace(1)
  %109 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %108, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str4 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %109
  %110 = load double, ptr %14
  %111 = call ptr addrspace(1) @_bal_float_to_tagged(double %110), !dbg !29
  %112 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %108, i64 0, i64 1
  store ptr addrspace(1) %111, ptr addrspace(1) %112
  %113 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %105, i64 0, i32 1
  store i64 2, ptr addrspace(1) %113
  %114 = bitcast ptr addrspace(1) %105 to ptr addrspace(1)
  %115 = getelementptr i8, ptr addrspace(1) %114, i64 864691128455135236
  store ptr addrspace(1) %115, ptr %15
  %116 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %116), !dbg !30
  store ptr addrspace(1) null, ptr %16
  %117 = call double @_B_scaled(i64 1910324546495537, i64 5), !dbg !31
  store double %117, ptr %17
  %118 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !32
  %119 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %118, i64 0, i32 3
  %120 = load ptr addrspace(1), ptr addrspace(1) %119, align 8
  %121 = bitcast ptr addrspace(1) %120 to ptr addrspace(1)
  %122 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %121, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str5 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %122
  %123 = load double, ptr %17
  %124 = call ptr addrspace(1) @_bal_float_to_tagged(double %123), !dbg !33
  %125 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %121, i64 0, i64 1
  store ptr addrspace(1) %124, ptr addrspace(1) %125
  %126 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %118, i64 0, i32 1
  store i64 2, ptr addrspace(1) %126
  %127 = bitcast ptr addrspace(1) %118 to ptr addrspace(1)
  %128 = getelementptr i8, ptr addrspace(1) %127, i64 864691128455135236
  store ptr addrspace(1) %128, ptr %18
  %129 = load ptr addrspace(1), ptr %18
  call void @_Bb02ioprintln(ptr addrspace(1) %129), !dbg !34
  store ptr addrspace(1) null, ptr %19
  %130 = call double @_B_scaled(i64 467885915659775, i64 507), !dbg !35
  store double %130, ptr %20
  %131 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !36
  %132 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %131, i64 0, i32 3
  %133 = load ptr addrspace(1), ptr addrspace(1) %132, align 8
  %134 = bitcast ptr addrspace(1) %133 to ptr addrspace(1)
  %135 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %134, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str6 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %135
  %136 = load double, ptr %20
  %137 = call ptr addrspace(1) @_bal_float_to_tagged(double %136), !dbg !37
  %138 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %134, i64 0, i64 1
  store ptr addrspace(1) %137, ptr addrspace(1) %138
  %139 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %131, i64 0, i32 1
  store i64 2, ptr addrspace(1) %139
  %140 = bitcast ptr addrspace(1) %131 to ptr addrspace(1)
  %141 = getelementptr i8, ptr addrspace(1) %140, i64 864691128455135236
  store ptr addrspace(1) %141, ptr %21
  %142 = load ptr addrspace(1), ptr %21
  call void @_Bb02ioprintln(ptr addrspace(1) %142), !dbg !38
  store ptr addrspace(1) null, ptr %22
  %143 = call double @_B_scaled(i64 8037425300066813, i64 -335), !dbg !39
  store double %143, ptr %23
  %144 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !40
  %145 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %144, i64 0, i32 3
  %146 = load ptr addrspace(1), ptr addrspace(1) %145, align 8
  %147 = bitcast ptr addrspace(1) %146 to ptr addrspace(1)
  %148 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %147, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str7 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %148
  %149 = load double, ptr %23
  %150 = call ptr addrspace(1) @_bal_float_to_tagged(double %149), !dbg !41
  %151 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %147, i64 0, i64 1
  store ptr addrspace(1) %150, ptr addrspace(1) %151
  %152 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %144, i64 0, i32 1
  store i64 2, ptr addrspace(1) %152
  %153 = bitcast ptr addrspace(1) %144 to ptr addrspace(1)
  %154 = getelementptr i8, ptr addrspace(1) %153, i64 864691128455135236
  store ptr addrspace(1) %154, ptr %24
  %155 = load ptr addrspace(1), ptr %24
  call void @_Bb02ioprintln(ptr addrspace(1) %155), !dbg !42
  store ptr addrspace(1) null, ptr %25
  %156 = call double @_B_scaled(i64 638096254290939, i64 7), !dbg !43
  store double %156, ptr %26
  %157 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !44
  %158 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %157, i64 0, i32 3
  %159 = load ptr addrspace(1), ptr addrspace(1) %158, align 8
  %160 = bitcast ptr addrspace(1) %159 to ptr addrspace(1)
  %161 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %160, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str8 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %161
  %162 = load double, ptr %26
  %163 = call ptr addrspace(1) @_bal_float_to_tagged(double %162), !dbg !45
  %164 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %160, i64 0, i64 1
  store ptr addrspace(1) %163, ptr addrspace(1) %164
  %165 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %157, i64 0, i32 1
  store i64 2, ptr addrspace(1) %165
  %166 = bitcast ptr addrspace(1) %157 to ptr addrspace(1)
  %167 = getelementptr i8, ptr addrspace(1) %166, i64 864691128455135236
  store ptr addrspace(1) %167, ptr %27
  %168 = load ptr addrspace(1), ptr %27
  call void @_Bb02ioprintln(ptr addrspace(1) %168), !dbg !46
  store ptr addrspace(1) null, ptr %28
  %169 = call double @_B_scaled(i64 7704017969059319, i64 300), !dbg !47
  store double %169, ptr %29
  %170 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !48
  %171 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 3
  %172 = load ptr addrspace(1), ptr addrspace(1) %171, align 8
  %173 = bitcast ptr addrspace(1) %172 to ptr addrspace(1)
  %174 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %173, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str9 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %174
  %175 = load double, ptr %29
  %176 = call ptr addrspace(1) @_bal_float_to_tagged(double %175), !dbg !49
  %177 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %173, i64 0, i64 1
  store ptr addrspace(1) %176, ptr addrspace(1) %177
  %178 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %170, i64 0, i32 1
  store i64 2, ptr addrspace(1) %178
  %179 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %180 = getelementptr i8, ptr addrspace(1) %179, i64 864691128455135236
  store ptr addrspace(1) %180, ptr %30
  %181 = load ptr addrspace(1), ptr %30
  call void @_Bb02ioprintln(ptr addrspace(1) %181), !dbg !50
  store ptr addrspace(1) null, ptr %31
  %182 = call double @_B_scaled(i64 679198568556277, i64 83), !dbg !51
  store double %182, ptr %32
  %183 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !52
  %184 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i64 0, i32 3
  %185 = load ptr addrspace(1), ptr addrspace(1) %184, align 8
  %186 = bitcast ptr addrspace(1) %185 to ptr addrspace(1)
  %187 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %186, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str10 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %187
  %188 = load double, ptr %32
  %189 = call ptr addrspace(1) @_bal_float_to_tagged(double %188), !dbg !53
  %190 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %186, i64 0, i64 1
  store ptr addrspace(1) %189, ptr addrspace(1) %190
  %191 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %183, i64 0, i32 1
  store i64 2, ptr addrspace(1) %191
  %192 = bitcast ptr addrspace(1) %183 to ptr addrspace(1)
  %193 = getelementptr i8, ptr addrspace(1) %192, i64 864691128455135236
  store ptr addrspace(1) %193, ptr %33
  %194 = load ptr addrspace(1), ptr %33
  call void @_Bb02ioprintln(ptr addrspace(1) %194), !dbg !54
  store ptr addrspace(1) null, ptr %34
  %195 = call double @_B_scaled(i64 8218241972541901, i64 -781), !dbg !55
  store double %195, ptr %35
  %196 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !56
  %197 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 3
  %198 = load ptr addrspace(1), ptr addrspace(1) %197, align 8
  %199 = bitcast ptr addrspace(1) %198 to ptr addrspace(1)
  %200 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %199, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str11 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %200
  %201 = load double, ptr %35
  %202 = call ptr addrspace(1) @_bal_float_to_tagged(double %201), !dbg !57
  %203 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %199, i64 0, i64 1
  store ptr addrspace(1) %202, ptr addrspace(1) %203
  %204 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 1
  store i64 2, ptr addrspace(1) %204
  %205 = bitcast ptr addrspace(1) %196 to ptr addrspace(1)
  %206 = getelementptr i8, ptr addrspace(1) %205, i64 864691128455135236
  store ptr addrspace(1) %206, ptr %36
  %207 = load ptr addrspace(1), ptr %36
  call void @_Bb02ioprintln(ptr addrspace(1) %207), !dbg !58
  store ptr addrspace(1) null, ptr %37
  %208 = call double @_B_scaled(i64 1006632940421111, i64 8), !dbg !59
  store double %208, ptr %38
  %209 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !60
  %210 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 3
  %211 = load ptr addrspace(1), ptr addrspace(1) %210, align 8
  %212 = bitcast ptr addrspace(1) %211 to ptr addrspace(1)
  %213 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %212, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str12 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %213
  %214 = load double, ptr %38
  %215 = call ptr addrspace(1) @_bal_float_to_tagged(double %214), !dbg !61
  %216 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %212, i64 0, i64 1
  store ptr addrspace(1) %215, ptr addrspace(1) %216
  %217 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %209, i64 0, i32 1
  store i64 2, ptr addrspace(1) %217
  %218 = bitcast ptr addrspace(1) %209 to ptr addrspace(1)
  %219 = getelementptr i8, ptr addrspace(1) %218, i64 864691128455135236
  store ptr addrspace(1) %219, ptr %39
  %220 = load ptr addrspace(1), ptr %39
  call void @_Bb02ioprintln(ptr addrspace(1) %220), !dbg !62
  store ptr addrspace(1) null, ptr %40
  %221 = call double @_B_scaled(i64 7528281082928739, i64 -2), !dbg !63
  store double %221, ptr %41
  %222 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !64
  %223 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 3
  %224 = load ptr addrspace(1), ptr addrspace(1) %223, align 8
  %225 = bitcast ptr addrspace(1) %224 to ptr addrspace(1)
  %226 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %225, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) addrspacecast(ptr bitcast(ptr @.str13 to ptr) to ptr addrspace(1)), i64 360287970189639680), ptr addrspace(1) %226
  %227 = load double, ptr %41
  %228 = call ptr addrspace(1) @_bal_float_to_tagged(double %227), !dbg !65
  %229 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %225, i64 0, i64 1
  store ptr addrspace(1) %228, ptr addrspace(1) %229
  %230 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %222, i64 0, i32 1
  store i64 2, ptr addrspace(1) %230
  %231 = bitcast ptr addrspace(1) %222 to ptr addrspace(1)
  %232 = getelementptr i8, ptr addrspace(1) %231, i64 864691128455135236
  store ptr addrspace(1) %232, ptr %42
  %233 = load ptr addrspace(1), ptr %42
  call void @_Bb02ioprintln(ptr addrspace(1) %233), !dbg !66
  store ptr addrspace(1) null, ptr %43
  %234 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 2), !dbg !67
  %235 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %234, i64 0, i32 3
  %236 = load ptr addrspace(1), ptr addrspace(1) %235, align 8
  %237 = bitcast ptr addrspace(1) %236 to ptr addrspace(1)
  %238 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %237, i64 0, i64 0
  store ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738187612227519793), ptr addrspace(1) %238
  %239 = call ptr addrspace(1) @_bal_float_to_tagged(double 0x44B52D02C7E14AF6), !dbg !68
  %240 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %237, i64 0, i64 1
  store ptr addrspace(1) %239, ptr addrspace(1) %240
  %241 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %234, i64 0, i32 1
  store i64 2, ptr addrspace(1) %241
  %242 = bitcast ptr addrspace(1) %234 to ptr addrspace(1)
  %243 = getelementptr i8, ptr addrspace(1) %242, i64 864691128455135236
  store ptr addrspace(1) %243, ptr %44
  %244 = load ptr addrspace(1), ptr %44
  call void @_Bb02ioprintln(ptr addrspace(1) %244), !dbg !69
  store ptr addrspace(1) null, ptr %45
  ret void
245:
  %246 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %246), !dbg !10
  unreachable
}
define internal double @_B_scaled(i64 %0, i64 %1) !dbg !7 {
  %m = alloca i64
  %e = alloca i64
  %f = alloca double
  %3 = alloca double
  %i = alloca i64
  %4 = alloca i1
  %5 = alloca double
  %6 = alloca i64
  %7 = alloca i1
  %8 = alloca double
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca i8
  %12 = load ptr, ptr @_bal_stack_guard
  %13 = icmp ult ptr %11, %12
  br i1 %13, label %46, label %14
14:
  store i64 %0, ptr %m
  store i64 %1, ptr %e
  %15 = load i64, ptr %m
  %16 = sitofp i64 %15 to double
  store double %16, ptr %3
  %17 = load double, ptr %3
  store double %17, ptr %f
  %18 = load i64, ptr %e
  store i64 %18, ptr %i
  br label %19
19:
  %20 = load i64, ptr %i
  %21 = icmp sgt i64 %20, 0
  store i1 %21, ptr %4
  %22 = load i1, ptr %4
  br i1 %22, label %23, label %30
23:
  %24 = load double, ptr %f
  %25 = fmul double %24, 2.0
  store double %25, ptr %5
  %26 = load double, ptr %5
  store double %26, ptr %f
  %27 = load i64, ptr %i
  %28 = call {i64, i1} @llvm.ssub.with.overflow.i64.i64(i64 %27, i64 1)
  %29 = extractvalue {i64, i1} %28, 1
  br i1 %29, label %56, label %53
30:
  br label %31
31:
  %32 = load i64, ptr %i
  %33 = icmp slt i64 %32, 0
  store i1 %33, ptr %7
  %34 = load i1, ptr %7
  br i1 %34, label %35, label %42
35:
  %36 = load double, ptr %f
  %37 = fdiv double %36, 2.0
  store double %37, ptr %8
  %38 = load double, ptr %8
  store double %38, ptr %f
  %39 = load i64, ptr %i
  %40 = call {i64, i1} @llvm.sadd.with.overflow.i64.i64(i64 %39, i64 1)
  %41 = extractvalue {i64, i1} %40, 1
  br i1 %41, label %51, label %48
42:
  %43 = load double, ptr %f
  ret double %43
44:
  %45 = load ptr addrspace(1), ptr %10
  call void @_bal_panic(ptr addrspace(1) %45), !dbg !72
  unreachable
46:
  %47 = call ptr addrspace(1) @_bal_panic_construct(i64 6148), !dbg !70
  call void @_bal_panic(ptr addrspace(1) %47), !dbg !71
  unreachable
48:
  %49 = extractvalue {i64, i1} %40, 0
  store i64 %49, ptr %9
  %50 = load i64, ptr %9
  store i64 %50, ptr %i
  br label %31
51:
  %52 = call ptr addrspace(1) @_bal_panic_construct(i64 8449), !dbg !70
  store ptr addrspace(1) %52, ptr %10
  br label %44
53:
  %54 = extractvalue {i64, i1} %28, 0
  store i64 %54, ptr %6
  %55 = load i64, ptr %6
  store i64 %55, ptr %i
  br label %19
56:
  %57 = call ptr addrspace(1) @_bal_panic_construct(i64 7425), !dbg !70
  store ptr addrspace(1) %57, ptr %10
  br label %44
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/06-float/shortest-v.bal", directory:"")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"scaled", linkageName:"_B_scaled", scope: !1, file: !1, line: 24, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 5, column: 16, scope: !5)
!11 = !DILocation(line: 6, column: 41, scope: !5)
!12 = !DILocation(line: 6, column: 15, scope: !5)
!13 = !DILocation(line: 6, column: 15, scope: !5)
!14 = !DILocation(line: 6, column: 4, scope: !5)
!15 = !DILocation(line: 7, column: 42, scope: !5)
!16 = !DILocation(line: 7, column: 15, scope: !5)
!17 = !DILocation(line: 7, column: 15, scope: !5)
!18 = !DILocation(line: 7, column: 4, scope: !5)
!19 = !DILocation(line: 8, column: 41, scope: !5)
!20 = !DILocation(line: 8, column: 15, scope: !5)
!21 = !DILocation(line: 8, column: 15, scope: !5)
!22 = !DILocation(line: 8, column: 4, scope: !5)
!23 = !DILocation(line: 9, column: 41, scope: !5)
!24 = !DILocation(line: 9, column: 15, scope: !5)
!25 = !DILocation(line: 9, column: 15, scope: !5)
!26 = !DILocation(line: 9, column: 4, scope: !5)
!27 = !DILocation(line: 10, column: 42, scope: !5)
!28 = !DILocation(line: 10, column: 15, scope: !5)
!29 = !DILocation(line: 10, column: 15, scope: !5)
!30 = !DILocation(line: 10, column: 4, scope: !5)
!31 = !DILocation(line: 11, column: 40, scope: !5)
!32 = !DILocation(line: 11, column: 15, scope: !5)
!33 = !DILocation(line: 11, column: 15, scope: !5)
!34 = !DILocation(line: 11, column: 4, scope: !5)
!35 = !DILocation(line: 12, column: 40, scope: !5)
!36 = !DILocation(line: 12, column: 15, scope: !5)
!37 = !DILocation(line: 12, column: 15, scope: !5)
!38 = !DILocation(line: 12, column: 4, scope: !5)
!39 = !DILocation(line: 13, column: 42, scope: !5)
!40 = !DILocation(line: 13, column: 15, scope: !5)
!41 = !DILocation(line: 13, column: 15, scope: !5)
!42 = !DILocation(line: 13, column: 4, scope: !5)
!43 = !DILocation(line: 14, column: 39, scope: !5)
!44 = !DILocation(line: 14, column: 15, scope: !5)
!45 = !DILocation(line: 14, column: 15, scope: !5)
!46 = !DILocation(line: 14, column: 4, scope: !5)
!47 = !DILocation(line: 15, column: 42, scope: !5)
!48 = !DILocation(line: 15, column: 15, scope: !5)
!49 = !DILocation(line: 15, column: 15, scope: !5)
!50 = !DILocation(line: 15, column: 4, scope: !5)
!51 = !DILocation(line: 16, column: 39, scope: !5)
!52 = !DILocation(line: 16, column: 15, scope: !5)
!53 = !DILocation(line: 16, column: 15, scope: !5)
!54 = !DILocation(line: 16, column: 4, scope: !5)
!55 = !DILocation(line: 17, column: 42, scope: !5)
!56 = !DILocation(line: 17, column: 15, scope: !5)
!57 = !DILocation(line: 17, column: 15, scope: !5)
!58 = !DILocation(line: 17, column: 4, scope: !5)
!59 = !DILocation(line: 18, column: 40, scope: !5)
!60 = !DILocation(line: 18, column: 15, scope: !5)
!61 = !DILocation(line: 18, column: 15, scope: !5)
!62 = !DILocation(line: 18, column: 4, scope: !5)
!63 = !DILocation(line: 19, column: 41, scope: !5)
!64 = !DILocation(line: 19, column: 15, scope: !5)
!65 = !DILocation(line: 19, column: 15, scope: !5)
!66 = !DILocation(line: 19, column: 4, scope: !5)
!67 = !DILocation(line: 20, column: 15, scope: !5)
!68 = !DILocation(line: 20, column: 15, scope: !5)
!69 = !DILocation(line: 20, column: 4, scope: !5)
!70 = !DILocation(line: 0, column: 0, scope: !7)
!71 = !DILocation(line: 24, column: 9, scope: !7)
!72 = !DILocation(line: 36, column: 0, scope: !7)
