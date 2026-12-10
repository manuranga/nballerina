@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@.dec0 = internal unnamed_addr constant [2 x i64] [i64 27017403133889751, i64 -6750614366451662848], align 8
@.dec1 = internal unnamed_addr constant [2 x i64] [i64 5, i64 -6771091671007363072], align 8
@.dec2 = internal unnamed_addr constant [2 x i64] [i64 5, i64 2454532165661097984], align 8
@.dec3 = internal unnamed_addr constant [2 x i64] [i64 7, i64 -6771162039751540736], align 8
@.dec4 = internal unnamed_addr constant [2 x i64] [i64 21, i64 2452139628359057408], align 8
@.dec5 = internal unnamed_addr constant [2 x i64] [i64 1, i64 -9221049868296912896], align 8
@.dec6 = internal unnamed_addr constant [2 x i64] [i64 0, i64 2452209997103235072], align 8
@.dec7 = internal unnamed_addr constant [2 x i64] [i64 27017403133889751, i64 2472757670403112960], align 8
@.dec8 = internal unnamed_addr constant [2 x i64] [i64 5, i64 2452280365847412736], align 8
@.dec9 = internal unnamed_addr constant [2 x i64] [i64 7, i64 2452209997103235072], align 8
@.dec10 = internal unnamed_addr constant [2 x i64] [i64 1, i64 2322168557862912], align 8
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare {ptr addrspace(1), i64} @_bal_decimal_sub(ptr addrspace(1) readonly, ptr addrspace(1))
define void @_B04rootmain() !dbg !5 {
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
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
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca ptr addrspace(1)
  %24 = alloca ptr addrspace(1)
  %25 = alloca ptr addrspace(1)
  %26 = alloca ptr addrspace(1)
  %27 = alloca ptr addrspace(1)
  %28 = alloca ptr addrspace(1)
  %29 = alloca ptr addrspace(1)
  %30 = alloca ptr addrspace(1)
  %31 = alloca ptr addrspace(1)
  %32 = alloca ptr addrspace(1)
  %33 = alloca ptr addrspace(1)
  %34 = alloca ptr addrspace(1)
  %35 = alloca ptr addrspace(1)
  %36 = alloca ptr addrspace(1)
  %37 = alloca ptr addrspace(1)
  %38 = alloca ptr addrspace(1)
  %39 = alloca ptr addrspace(1)
  %40 = alloca ptr addrspace(1)
  %41 = alloca ptr addrspace(1)
  %42 = alloca ptr addrspace(1)
  %43 = alloca i8
  %44 = load ptr, ptr @_bal_stack_guard
  %45 = icmp ult ptr %43, %44
  br i1 %45, label %266, label %46
46:
  %47 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !11
  %48 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 3
  %49 = load ptr addrspace(1), ptr addrspace(1) %48, align 8
  %50 = bitcast ptr addrspace(1) %49 to ptr addrspace(1)
  %51 = addrspacecast ptr bitcast(ptr @.dec0 to ptr) to ptr addrspace(1)
  %52 = getelementptr i8, ptr addrspace(1) %51, i64 288230376151711744
  %53 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %50, i64 0, i64 0
  store ptr addrspace(1) %52, ptr addrspace(1) %53
  %54 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %47, i64 0, i32 1
  store i64 1, ptr addrspace(1) %54
  %55 = bitcast ptr addrspace(1) %47 to ptr addrspace(1)
  %56 = getelementptr i8, ptr addrspace(1) %55, i64 864691128455135236
  store ptr addrspace(1) %56, ptr %1
  %57 = load ptr addrspace(1), ptr %1
  call void @_Bb02ioprintln(ptr addrspace(1) %57), !dbg !12
  store ptr addrspace(1) null, ptr %2
  %58 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !13
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %58, i64 0, i32 3
  %60 = load ptr addrspace(1), ptr addrspace(1) %59, align 8
  %61 = bitcast ptr addrspace(1) %60 to ptr addrspace(1)
  %62 = addrspacecast ptr bitcast(ptr @.dec0 to ptr) to ptr addrspace(1)
  %63 = getelementptr i8, ptr addrspace(1) %62, i64 288230376151711744
  %64 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %61, i64 0, i64 0
  store ptr addrspace(1) %63, ptr addrspace(1) %64
  %65 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %58, i64 0, i32 1
  store i64 1, ptr addrspace(1) %65
  %66 = bitcast ptr addrspace(1) %58 to ptr addrspace(1)
  %67 = getelementptr i8, ptr addrspace(1) %66, i64 864691128455135236
  store ptr addrspace(1) %67, ptr %3
  %68 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %68), !dbg !14
  store ptr addrspace(1) null, ptr %4
  %69 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !15
  %70 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %69, i64 0, i32 3
  %71 = load ptr addrspace(1), ptr addrspace(1) %70, align 8
  %72 = bitcast ptr addrspace(1) %71 to ptr addrspace(1)
  %73 = addrspacecast ptr bitcast(ptr @.dec0 to ptr) to ptr addrspace(1)
  %74 = getelementptr i8, ptr addrspace(1) %73, i64 288230376151711744
  %75 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %72, i64 0, i64 0
  store ptr addrspace(1) %74, ptr addrspace(1) %75
  %76 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %69, i64 0, i32 1
  store i64 1, ptr addrspace(1) %76
  %77 = bitcast ptr addrspace(1) %69 to ptr addrspace(1)
  %78 = getelementptr i8, ptr addrspace(1) %77, i64 864691128455135236
  store ptr addrspace(1) %78, ptr %5
  %79 = load ptr addrspace(1), ptr %5
  call void @_Bb02ioprintln(ptr addrspace(1) %79), !dbg !16
  store ptr addrspace(1) null, ptr %6
  %80 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !17
  %81 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %80, i64 0, i32 3
  %82 = load ptr addrspace(1), ptr addrspace(1) %81, align 8
  %83 = bitcast ptr addrspace(1) %82 to ptr addrspace(1)
  %84 = addrspacecast ptr bitcast(ptr @.dec1 to ptr) to ptr addrspace(1)
  %85 = getelementptr i8, ptr addrspace(1) %84, i64 288230376151711744
  %86 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %83, i64 0, i64 0
  store ptr addrspace(1) %85, ptr addrspace(1) %86
  %87 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %80, i64 0, i32 1
  store i64 1, ptr addrspace(1) %87
  %88 = bitcast ptr addrspace(1) %80 to ptr addrspace(1)
  %89 = getelementptr i8, ptr addrspace(1) %88, i64 864691128455135236
  store ptr addrspace(1) %89, ptr %7
  %90 = load ptr addrspace(1), ptr %7
  call void @_Bb02ioprintln(ptr addrspace(1) %90), !dbg !18
  store ptr addrspace(1) null, ptr %8
  %91 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !19
  %92 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 3
  %93 = load ptr addrspace(1), ptr addrspace(1) %92, align 8
  %94 = bitcast ptr addrspace(1) %93 to ptr addrspace(1)
  %95 = addrspacecast ptr bitcast(ptr @.dec2 to ptr) to ptr addrspace(1)
  %96 = getelementptr i8, ptr addrspace(1) %95, i64 288230376151711744
  %97 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %94, i64 0, i64 0
  store ptr addrspace(1) %96, ptr addrspace(1) %97
  %98 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %91, i64 0, i32 1
  store i64 1, ptr addrspace(1) %98
  %99 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %100 = getelementptr i8, ptr addrspace(1) %99, i64 864691128455135236
  store ptr addrspace(1) %100, ptr %9
  %101 = load ptr addrspace(1), ptr %9
  call void @_Bb02ioprintln(ptr addrspace(1) %101), !dbg !20
  store ptr addrspace(1) null, ptr %10
  %102 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !21
  %103 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 3
  %104 = load ptr addrspace(1), ptr addrspace(1) %103, align 8
  %105 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %106 = addrspacecast ptr bitcast(ptr @.dec3 to ptr) to ptr addrspace(1)
  %107 = getelementptr i8, ptr addrspace(1) %106, i64 288230376151711744
  %108 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %105, i64 0, i64 0
  store ptr addrspace(1) %107, ptr addrspace(1) %108
  %109 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 1
  store i64 1, ptr addrspace(1) %109
  %110 = bitcast ptr addrspace(1) %102 to ptr addrspace(1)
  %111 = getelementptr i8, ptr addrspace(1) %110, i64 864691128455135236
  store ptr addrspace(1) %111, ptr %11
  %112 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %112), !dbg !22
  store ptr addrspace(1) null, ptr %12
  %113 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !23
  %114 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %113, i64 0, i32 3
  %115 = load ptr addrspace(1), ptr addrspace(1) %114, align 8
  %116 = bitcast ptr addrspace(1) %115 to ptr addrspace(1)
  %117 = addrspacecast ptr bitcast(ptr @.dec4 to ptr) to ptr addrspace(1)
  %118 = getelementptr i8, ptr addrspace(1) %117, i64 288230376151711744
  %119 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %116, i64 0, i64 0
  store ptr addrspace(1) %118, ptr addrspace(1) %119
  %120 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %113, i64 0, i32 1
  store i64 1, ptr addrspace(1) %120
  %121 = bitcast ptr addrspace(1) %113 to ptr addrspace(1)
  %122 = getelementptr i8, ptr addrspace(1) %121, i64 864691128455135236
  store ptr addrspace(1) %122, ptr %13
  %123 = load ptr addrspace(1), ptr %13
  call void @_Bb02ioprintln(ptr addrspace(1) %123), !dbg !24
  store ptr addrspace(1) null, ptr %14
  %124 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !25
  %125 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %124, i64 0, i32 3
  %126 = load ptr addrspace(1), ptr addrspace(1) %125, align 8
  %127 = bitcast ptr addrspace(1) %126 to ptr addrspace(1)
  %128 = addrspacecast ptr bitcast(ptr @.dec5 to ptr) to ptr addrspace(1)
  %129 = getelementptr i8, ptr addrspace(1) %128, i64 288230376151711744
  %130 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %127, i64 0, i64 0
  store ptr addrspace(1) %129, ptr addrspace(1) %130
  %131 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %124, i64 0, i32 1
  store i64 1, ptr addrspace(1) %131
  %132 = bitcast ptr addrspace(1) %124 to ptr addrspace(1)
  %133 = getelementptr i8, ptr addrspace(1) %132, i64 864691128455135236
  store ptr addrspace(1) %133, ptr %15
  %134 = load ptr addrspace(1), ptr %15
  call void @_Bb02ioprintln(ptr addrspace(1) %134), !dbg !26
  store ptr addrspace(1) null, ptr %16
  %135 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !27
  %136 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %135, i64 0, i32 3
  %137 = load ptr addrspace(1), ptr addrspace(1) %136, align 8
  %138 = bitcast ptr addrspace(1) %137 to ptr addrspace(1)
  %139 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %140 = getelementptr i8, ptr addrspace(1) %139, i64 288230376151711744
  %141 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %138, i64 0, i64 0
  store ptr addrspace(1) %140, ptr addrspace(1) %141
  %142 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %135, i64 0, i32 1
  store i64 1, ptr addrspace(1) %142
  %143 = bitcast ptr addrspace(1) %135 to ptr addrspace(1)
  %144 = getelementptr i8, ptr addrspace(1) %143, i64 864691128455135236
  store ptr addrspace(1) %144, ptr %17
  %145 = load ptr addrspace(1), ptr %17
  call void @_Bb02ioprintln(ptr addrspace(1) %145), !dbg !28
  store ptr addrspace(1) null, ptr %18
  %146 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %147 = getelementptr i8, ptr addrspace(1) %146, i64 288230376151711744
  %148 = addrspacecast ptr bitcast(ptr @.dec7 to ptr) to ptr addrspace(1)
  %149 = getelementptr i8, ptr addrspace(1) %148, i64 288230376151711744
  %150 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %147, ptr addrspace(1) %149), !dbg !29
  store ptr addrspace(1) %150, ptr %19
  %151 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !30
  %152 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %151, i64 0, i32 3
  %153 = load ptr addrspace(1), ptr addrspace(1) %152, align 8
  %154 = bitcast ptr addrspace(1) %153 to ptr addrspace(1)
  %155 = load ptr addrspace(1), ptr %19
  %156 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %154, i64 0, i64 0
  store ptr addrspace(1) %155, ptr addrspace(1) %156
  %157 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %151, i64 0, i32 1
  store i64 1, ptr addrspace(1) %157
  %158 = bitcast ptr addrspace(1) %151 to ptr addrspace(1)
  %159 = getelementptr i8, ptr addrspace(1) %158, i64 864691128455135236
  store ptr addrspace(1) %159, ptr %20
  %160 = load ptr addrspace(1), ptr %20
  call void @_Bb02ioprintln(ptr addrspace(1) %160), !dbg !31
  store ptr addrspace(1) null, ptr %21
  %161 = addrspacecast ptr bitcast(ptr @.dec0 to ptr) to ptr addrspace(1)
  %162 = getelementptr i8, ptr addrspace(1) %161, i64 288230376151711744
  %163 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %164 = getelementptr i8, ptr addrspace(1) %163, i64 288230376151711744
  %165 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %162, ptr addrspace(1) %164), !dbg !32
  store ptr addrspace(1) %165, ptr %22
  %166 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !33
  %167 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %166, i64 0, i32 3
  %168 = load ptr addrspace(1), ptr addrspace(1) %167, align 8
  %169 = bitcast ptr addrspace(1) %168 to ptr addrspace(1)
  %170 = load ptr addrspace(1), ptr %22
  %171 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %169, i64 0, i64 0
  store ptr addrspace(1) %170, ptr addrspace(1) %171
  %172 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %166, i64 0, i32 1
  store i64 1, ptr addrspace(1) %172
  %173 = bitcast ptr addrspace(1) %166 to ptr addrspace(1)
  %174 = getelementptr i8, ptr addrspace(1) %173, i64 864691128455135236
  store ptr addrspace(1) %174, ptr %23
  %175 = load ptr addrspace(1), ptr %23
  call void @_Bb02ioprintln(ptr addrspace(1) %175), !dbg !34
  store ptr addrspace(1) null, ptr %24
  %176 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %177 = getelementptr i8, ptr addrspace(1) %176, i64 288230376151711744
  %178 = addrspacecast ptr bitcast(ptr @.dec8 to ptr) to ptr addrspace(1)
  %179 = getelementptr i8, ptr addrspace(1) %178, i64 288230376151711744
  %180 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %177, ptr addrspace(1) %179), !dbg !35
  store ptr addrspace(1) %180, ptr %25
  %181 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !36
  %182 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %181, i64 0, i32 3
  %183 = load ptr addrspace(1), ptr addrspace(1) %182, align 8
  %184 = bitcast ptr addrspace(1) %183 to ptr addrspace(1)
  %185 = load ptr addrspace(1), ptr %25
  %186 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %184, i64 0, i64 0
  store ptr addrspace(1) %185, ptr addrspace(1) %186
  %187 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %181, i64 0, i32 1
  store i64 1, ptr addrspace(1) %187
  %188 = bitcast ptr addrspace(1) %181 to ptr addrspace(1)
  %189 = getelementptr i8, ptr addrspace(1) %188, i64 864691128455135236
  store ptr addrspace(1) %189, ptr %26
  %190 = load ptr addrspace(1), ptr %26
  call void @_Bb02ioprintln(ptr addrspace(1) %190), !dbg !37
  store ptr addrspace(1) null, ptr %27
  %191 = addrspacecast ptr bitcast(ptr @.dec2 to ptr) to ptr addrspace(1)
  %192 = getelementptr i8, ptr addrspace(1) %191, i64 288230376151711744
  %193 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %194 = getelementptr i8, ptr addrspace(1) %193, i64 288230376151711744
  %195 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %192, ptr addrspace(1) %194), !dbg !38
  store ptr addrspace(1) %195, ptr %28
  %196 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !39
  %197 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 3
  %198 = load ptr addrspace(1), ptr addrspace(1) %197, align 8
  %199 = bitcast ptr addrspace(1) %198 to ptr addrspace(1)
  %200 = load ptr addrspace(1), ptr %28
  %201 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %199, i64 0, i64 0
  store ptr addrspace(1) %200, ptr addrspace(1) %201
  %202 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %196, i64 0, i32 1
  store i64 1, ptr addrspace(1) %202
  %203 = bitcast ptr addrspace(1) %196 to ptr addrspace(1)
  %204 = getelementptr i8, ptr addrspace(1) %203, i64 864691128455135236
  store ptr addrspace(1) %204, ptr %29
  %205 = load ptr addrspace(1), ptr %29
  call void @_Bb02ioprintln(ptr addrspace(1) %205), !dbg !40
  store ptr addrspace(1) null, ptr %30
  %206 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %207 = getelementptr i8, ptr addrspace(1) %206, i64 288230376151711744
  %208 = addrspacecast ptr bitcast(ptr @.dec9 to ptr) to ptr addrspace(1)
  %209 = getelementptr i8, ptr addrspace(1) %208, i64 288230376151711744
  %210 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %207, ptr addrspace(1) %209), !dbg !41
  store ptr addrspace(1) %210, ptr %31
  %211 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !42
  %212 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %211, i64 0, i32 3
  %213 = load ptr addrspace(1), ptr addrspace(1) %212, align 8
  %214 = bitcast ptr addrspace(1) %213 to ptr addrspace(1)
  %215 = load ptr addrspace(1), ptr %31
  %216 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %214, i64 0, i64 0
  store ptr addrspace(1) %215, ptr addrspace(1) %216
  %217 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %211, i64 0, i32 1
  store i64 1, ptr addrspace(1) %217
  %218 = bitcast ptr addrspace(1) %211 to ptr addrspace(1)
  %219 = getelementptr i8, ptr addrspace(1) %218, i64 864691128455135236
  store ptr addrspace(1) %219, ptr %32
  %220 = load ptr addrspace(1), ptr %32
  call void @_Bb02ioprintln(ptr addrspace(1) %220), !dbg !43
  store ptr addrspace(1) null, ptr %33
  %221 = addrspacecast ptr bitcast(ptr @.dec4 to ptr) to ptr addrspace(1)
  %222 = getelementptr i8, ptr addrspace(1) %221, i64 288230376151711744
  %223 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %224 = getelementptr i8, ptr addrspace(1) %223, i64 288230376151711744
  %225 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %222, ptr addrspace(1) %224), !dbg !44
  store ptr addrspace(1) %225, ptr %34
  %226 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !45
  %227 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %226, i64 0, i32 3
  %228 = load ptr addrspace(1), ptr addrspace(1) %227, align 8
  %229 = bitcast ptr addrspace(1) %228 to ptr addrspace(1)
  %230 = load ptr addrspace(1), ptr %34
  %231 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %229, i64 0, i64 0
  store ptr addrspace(1) %230, ptr addrspace(1) %231
  %232 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %226, i64 0, i32 1
  store i64 1, ptr addrspace(1) %232
  %233 = bitcast ptr addrspace(1) %226 to ptr addrspace(1)
  %234 = getelementptr i8, ptr addrspace(1) %233, i64 864691128455135236
  store ptr addrspace(1) %234, ptr %35
  %235 = load ptr addrspace(1), ptr %35
  call void @_Bb02ioprintln(ptr addrspace(1) %235), !dbg !46
  store ptr addrspace(1) null, ptr %36
  %236 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %237 = getelementptr i8, ptr addrspace(1) %236, i64 288230376151711744
  %238 = addrspacecast ptr bitcast(ptr @.dec10 to ptr) to ptr addrspace(1)
  %239 = getelementptr i8, ptr addrspace(1) %238, i64 288230376151711744
  %240 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %237, ptr addrspace(1) %239), !dbg !47
  store ptr addrspace(1) %240, ptr %37
  %241 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !48
  %242 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %241, i64 0, i32 3
  %243 = load ptr addrspace(1), ptr addrspace(1) %242, align 8
  %244 = bitcast ptr addrspace(1) %243 to ptr addrspace(1)
  %245 = load ptr addrspace(1), ptr %37
  %246 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %244, i64 0, i64 0
  store ptr addrspace(1) %245, ptr addrspace(1) %246
  %247 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %241, i64 0, i32 1
  store i64 1, ptr addrspace(1) %247
  %248 = bitcast ptr addrspace(1) %241 to ptr addrspace(1)
  %249 = getelementptr i8, ptr addrspace(1) %248, i64 864691128455135236
  store ptr addrspace(1) %249, ptr %38
  %250 = load ptr addrspace(1), ptr %38
  call void @_Bb02ioprintln(ptr addrspace(1) %250), !dbg !49
  store ptr addrspace(1) null, ptr %39
  %251 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %252 = getelementptr i8, ptr addrspace(1) %251, i64 288230376151711744
  %253 = addrspacecast ptr bitcast(ptr @.dec6 to ptr) to ptr addrspace(1)
  %254 = getelementptr i8, ptr addrspace(1) %253, i64 288230376151711744
  %255 = call ptr addrspace(1) @_B_sub(ptr addrspace(1) %252, ptr addrspace(1) %254), !dbg !50
  store ptr addrspace(1) %255, ptr %40
  %256 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !51
  %257 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %256, i64 0, i32 3
  %258 = load ptr addrspace(1), ptr addrspace(1) %257, align 8
  %259 = bitcast ptr addrspace(1) %258 to ptr addrspace(1)
  %260 = load ptr addrspace(1), ptr %40
  %261 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %259, i64 0, i64 0
  store ptr addrspace(1) %260, ptr addrspace(1) %261
  %262 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %256, i64 0, i32 1
  store i64 1, ptr addrspace(1) %262
  %263 = bitcast ptr addrspace(1) %256 to ptr addrspace(1)
  %264 = getelementptr i8, ptr addrspace(1) %263, i64 864691128455135236
  store ptr addrspace(1) %264, ptr %41
  %265 = load ptr addrspace(1), ptr %41
  call void @_Bb02ioprintln(ptr addrspace(1) %265), !dbg !52
  store ptr addrspace(1) null, ptr %42
  ret void
266:
  %267 = call ptr addrspace(1) @_bal_panic_construct(i64 1284), !dbg !9
  call void @_bal_panic(ptr addrspace(1) %267), !dbg !10
  unreachable
}
define internal ptr addrspace(1) @_B_sub(ptr addrspace(1) %0, ptr addrspace(1) %1) !dbg !7 {
  %x = alloca ptr addrspace(1)
  %y = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %16, label %8
8:
  store ptr addrspace(1) %0, ptr %x
  store ptr addrspace(1) %1, ptr %y
  %9 = load ptr addrspace(1), ptr %x
  %10 = load ptr addrspace(1), ptr %y
  %11 = call {ptr addrspace(1), i64} @_bal_decimal_sub(ptr addrspace(1) %9, ptr addrspace(1) %10), !dbg !55
  %12 = extractvalue {ptr addrspace(1), i64} %11, 1
  %13 = icmp ne i64 %12, 0
  br i1 %13, label %21, label %18
14:
  %15 = load ptr addrspace(1), ptr %4
  call void @_bal_panic(ptr addrspace(1) %15), !dbg !56
  unreachable
16:
  %17 = call ptr addrspace(1) @_bal_panic_construct(i64 6404), !dbg !53
  call void @_bal_panic(ptr addrspace(1) %17), !dbg !54
  unreachable
18:
  %19 = extractvalue {ptr addrspace(1), i64} %11, 0
  store ptr addrspace(1) %19, ptr %3
  %20 = load ptr addrspace(1), ptr %3
  ret ptr addrspace(1) %20
21:
  %22 = or i64 %12, 6656
  %23 = call ptr addrspace(1) @_bal_panic_construct(i64 %22), !dbg !53
  store ptr addrspace(1) %23, ptr %4
  br label %14
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/12-decimal/sub7-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 5, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"sub", linkageName:"_B_sub", scope: !1, file: !1, line: 25, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = !DILocation(line: 0, column: 0, scope: !5)
!10 = !DILocation(line: 5, column: 16, scope: !5)
!11 = !DILocation(line: 6, column: 15, scope: !5)
!12 = !DILocation(line: 6, column: 4, scope: !5)
!13 = !DILocation(line: 7, column: 15, scope: !5)
!14 = !DILocation(line: 7, column: 4, scope: !5)
!15 = !DILocation(line: 8, column: 15, scope: !5)
!16 = !DILocation(line: 8, column: 4, scope: !5)
!17 = !DILocation(line: 9, column: 15, scope: !5)
!18 = !DILocation(line: 9, column: 4, scope: !5)
!19 = !DILocation(line: 10, column: 15, scope: !5)
!20 = !DILocation(line: 10, column: 4, scope: !5)
!21 = !DILocation(line: 11, column: 15, scope: !5)
!22 = !DILocation(line: 11, column: 4, scope: !5)
!23 = !DILocation(line: 12, column: 15, scope: !5)
!24 = !DILocation(line: 12, column: 4, scope: !5)
!25 = !DILocation(line: 13, column: 15, scope: !5)
!26 = !DILocation(line: 13, column: 4, scope: !5)
!27 = !DILocation(line: 14, column: 15, scope: !5)
!28 = !DILocation(line: 14, column: 4, scope: !5)
!29 = !DILocation(line: 15, column: 15, scope: !5)
!30 = !DILocation(line: 15, column: 15, scope: !5)
!31 = !DILocation(line: 15, column: 4, scope: !5)
!32 = !DILocation(line: 16, column: 15, scope: !5)
!33 = !DILocation(line: 16, column: 15, scope: !5)
!34 = !DILocation(line: 16, column: 4, scope: !5)
!35 = !DILocation(line: 17, column: 15, scope: !5)
!36 = !DILocation(line: 17, column: 15, scope: !5)
!37 = !DILocation(line: 17, column: 4, scope: !5)
!38 = !DILocation(line: 18, column: 15, scope: !5)
!39 = !DILocation(line: 18, column: 15, scope: !5)
!40 = !DILocation(line: 18, column: 4, scope: !5)
!41 = !DILocation(line: 19, column: 15, scope: !5)
!42 = !DILocation(line: 19, column: 15, scope: !5)
!43 = !DILocation(line: 19, column: 4, scope: !5)
!44 = !DILocation(line: 20, column: 15, scope: !5)
!45 = !DILocation(line: 20, column: 15, scope: !5)
!46 = !DILocation(line: 20, column: 4, scope: !5)
!47 = !DILocation(line: 21, column: 15, scope: !5)
!48 = !DILocation(line: 21, column: 15, scope: !5)
!49 = !DILocation(line: 21, column: 4, scope: !5)
!50 = !DILocation(line: 22, column: 15, scope: !5)
!51 = !DILocation(line: 22, column: 15, scope: !5)
!52 = !DILocation(line: 22, column: 4, scope: !5)
!53 = !DILocation(line: 0, column: 0, scope: !7)
!54 = !DILocation(line: 25, column: 9, scope: !7)
!55 = !DILocation(line: 26, column: 13, scope: !7)
!56 = !DILocation(line: 27, column: 0, scope: !7)
