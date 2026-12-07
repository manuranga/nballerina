@_bal_stack_guard = external global ptr
@_Bi04root0 = external constant {i32}
@_Bi04root1 = external constant {i32}
@_Bi04root2 = external constant {i32}
@_Bi04root3 = external constant {i32}
declare ptr addrspace(1) @_bal_panic_construct(i64) cold
declare void @_bal_panic(ptr addrspace(1)) noreturn cold
declare ptr addrspace(1) @_bal_list_construct_8(ptr, i64)
declare void @_Bb02ioprintln(ptr addrspace(1))
declare ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1), i64) nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare ptr addrspace(1) @_bal_mapping_construct(ptr, i64)
declare void @_bal_mapping_init_member(ptr addrspace(1), ptr addrspace(1), ptr addrspace(1))
declare ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) readonly, i64)
declare i64 @_bal_tagged_to_int(ptr addrspace(1) readonly)
define void @_B04rootmain() !dbg !5 {
  %x = alloca i64
  %1 = alloca ptr addrspace(1)
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca i64
  %5 = alloca ptr addrspace(1)
  %6 = alloca ptr addrspace(1)
  %7 = alloca ptr addrspace(1)
  %t = alloca ptr addrspace(1)
  %8 = alloca ptr addrspace(1)
  %9 = alloca i64
  %10 = alloca ptr addrspace(1)
  %11 = alloca ptr addrspace(1)
  %12 = alloca ptr addrspace(1)
  %r = alloca ptr addrspace(1)
  %13 = alloca ptr addrspace(1)
  %14 = alloca i64
  %15 = alloca ptr addrspace(1)
  %16 = alloca ptr addrspace(1)
  %17 = alloca ptr addrspace(1)
  %e = alloca ptr addrspace(1)
  %e.1 = alloca ptr addrspace(1)
  %e.2 = alloca i64
  %18 = alloca ptr addrspace(1)
  %19 = alloca ptr addrspace(1)
  %20 = alloca ptr addrspace(1)
  %21 = alloca ptr addrspace(1)
  %22 = alloca ptr addrspace(1)
  %23 = alloca i8
  %24 = load ptr, ptr @_bal_stack_guard
  %25 = icmp ult ptr %23, %24
  br i1 %25, label %128, label %26
26:
  store i64 1, ptr %x
  %27 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !13
  %28 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 3
  %29 = load ptr addrspace(1), ptr addrspace(1) %28, align 8
  %30 = bitcast ptr addrspace(1) %29 to ptr addrspace(1)
  %31 = and i64 72057594037927935, 1
  %32 = or i64 2449958197289549824, %31
  %33 = getelementptr i8, ptr addrspace(1) null, i64 %32
  %34 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %30, i64 0, i64 0
  store ptr addrspace(1) %33, ptr addrspace(1) %34
  %35 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %27, i64 0, i32 1
  store i64 1, ptr addrspace(1) %35
  %36 = bitcast ptr addrspace(1) %27 to ptr addrspace(1)
  %37 = getelementptr i8, ptr addrspace(1) %36, i64 864691128455135236
  store ptr addrspace(1) %37, ptr %1
  %38 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !14
  %39 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 3
  %40 = load ptr addrspace(1), ptr addrspace(1) %39, align 8
  %41 = bitcast ptr addrspace(1) %40 to ptr addrspace(1)
  %42 = zext i1 1 to i64
  %43 = or i64 %42, 72057594037927936
  %44 = getelementptr i8, ptr addrspace(1) null, i64 %43
  %45 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %41, i64 0, i64 0
  store ptr addrspace(1) %44, ptr addrspace(1) %45
  %46 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %38, i64 0, i32 1
  store i64 1, ptr addrspace(1) %46
  %47 = bitcast ptr addrspace(1) %38 to ptr addrspace(1)
  %48 = getelementptr i8, ptr addrspace(1) %47, i64 864691128455135236
  store ptr addrspace(1) %48, ptr %2
  %49 = load ptr addrspace(1), ptr %2
  call void @_Bb02ioprintln(ptr addrspace(1) %49), !dbg !15
  store ptr addrspace(1) null, ptr %3
  %50 = call i64 @_B_one(), !dbg !16
  store i64 %50, ptr %4
  %51 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !17
  %52 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 3
  %53 = load ptr addrspace(1), ptr addrspace(1) %52, align 8
  %54 = bitcast ptr addrspace(1) %53 to ptr addrspace(1)
  %55 = and i64 72057594037927935, 1
  %56 = or i64 2449958197289549824, %55
  %57 = getelementptr i8, ptr addrspace(1) null, i64 %56
  %58 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %54, i64 0, i64 0
  store ptr addrspace(1) %57, ptr addrspace(1) %58
  %59 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %51, i64 0, i32 1
  store i64 1, ptr addrspace(1) %59
  %60 = bitcast ptr addrspace(1) %51 to ptr addrspace(1)
  %61 = getelementptr i8, ptr addrspace(1) %60, i64 864691128455135236
  store ptr addrspace(1) %61, ptr %5
  %62 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !18
  %63 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %62, i64 0, i32 3
  %64 = load ptr addrspace(1), ptr addrspace(1) %63, align 8
  %65 = bitcast ptr addrspace(1) %64 to ptr addrspace(1)
  %66 = zext i1 1 to i64
  %67 = or i64 %66, 72057594037927936
  %68 = getelementptr i8, ptr addrspace(1) null, i64 %67
  %69 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %65, i64 0, i64 0
  store ptr addrspace(1) %68, ptr addrspace(1) %69
  %70 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %62, i64 0, i32 1
  store i64 1, ptr addrspace(1) %70
  %71 = bitcast ptr addrspace(1) %62 to ptr addrspace(1)
  %72 = getelementptr i8, ptr addrspace(1) %71, i64 864691128455135236
  store ptr addrspace(1) %72, ptr %6
  %73 = load ptr addrspace(1), ptr %6
  call void @_Bb02ioprintln(ptr addrspace(1) %73), !dbg !19
  store ptr addrspace(1) null, ptr %7
  %74 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root2, i64 2), !dbg !20
  %75 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %74, i64 0, i32 3
  %76 = load ptr addrspace(1), ptr addrspace(1) %75, align 8
  %77 = bitcast ptr addrspace(1) %76 to ptr addrspace(1)
  %78 = and i64 72057594037927935, 1
  %79 = or i64 2449958197289549824, %78
  %80 = getelementptr i8, ptr addrspace(1) null, i64 %79
  %81 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %77, i64 0, i64 0
  store ptr addrspace(1) %80, ptr addrspace(1) %81
  %82 = and i64 72057594037927935, 2
  %83 = or i64 2449958197289549824, %82
  %84 = getelementptr i8, ptr addrspace(1) null, i64 %83
  %85 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %77, i64 0, i64 1
  store ptr addrspace(1) %84, ptr addrspace(1) %85
  %86 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %74, i64 0, i32 1
  store i64 2, ptr addrspace(1) %86
  %87 = bitcast ptr addrspace(1) %74 to ptr addrspace(1)
  %88 = getelementptr i8, ptr addrspace(1) %87, i64 864691128455135236
  store ptr addrspace(1) %88, ptr %8
  %89 = load ptr addrspace(1), ptr %8
  store ptr addrspace(1) %89, ptr %t
  %90 = load ptr addrspace(1), ptr %t
  %91 = call ptr addrspace(1) @llvm.ptrmask.p1.i64(ptr addrspace(1) %90, i64 72057594037927928)
  %92 = bitcast ptr addrspace(1) %91 to ptr addrspace(1)
  %93 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %92, i64 0, i32 1
  %94 = load i64, ptr addrspace(1) %93, align 8
  %95 = icmp ult i64 0, %94
  br i1 %95, label %130, label %200
96:
  %97 = load ptr addrspace(1), ptr %e
  store ptr addrspace(1) %97, ptr %e.1
  %98 = load ptr addrspace(1), ptr %e.1
  store ptr addrspace(1) %98, ptr %22
  br label %126
99:
  %100 = load ptr addrspace(1), ptr %e
  %101 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %100), !dbg !31
  store i64 %101, ptr %e.2
  %102 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !32
  %103 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 3
  %104 = load ptr addrspace(1), ptr addrspace(1) %103, align 8
  %105 = bitcast ptr addrspace(1) %104 to ptr addrspace(1)
  %106 = load i64, ptr %e.2
  %107 = and i64 72057594037927935, %106
  %108 = or i64 2449958197289549824, %107
  %109 = getelementptr i8, ptr addrspace(1) null, i64 %108
  %110 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %105, i64 0, i64 0
  store ptr addrspace(1) %109, ptr addrspace(1) %110
  %111 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %102, i64 0, i32 1
  store i64 1, ptr addrspace(1) %111
  %112 = bitcast ptr addrspace(1) %102 to ptr addrspace(1)
  %113 = getelementptr i8, ptr addrspace(1) %112, i64 864691128455135236
  store ptr addrspace(1) %113, ptr %18
  %114 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !33
  %115 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 3
  %116 = load ptr addrspace(1), ptr addrspace(1) %115, align 8
  %117 = bitcast ptr addrspace(1) %116 to ptr addrspace(1)
  %118 = zext i1 1 to i64
  %119 = or i64 %118, 72057594037927936
  %120 = getelementptr i8, ptr addrspace(1) null, i64 %119
  %121 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %117, i64 0, i64 0
  store ptr addrspace(1) %120, ptr addrspace(1) %121
  %122 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %114, i64 0, i32 1
  store i64 1, ptr addrspace(1) %122
  %123 = bitcast ptr addrspace(1) %114 to ptr addrspace(1)
  %124 = getelementptr i8, ptr addrspace(1) %123, i64 864691128455135236
  store ptr addrspace(1) %124, ptr %19
  %125 = load ptr addrspace(1), ptr %19
  call void @_Bb02ioprintln(ptr addrspace(1) %125), !dbg !34
  store ptr addrspace(1) null, ptr %20
  call void @_B_narrowed(i64 1), !dbg !35
  store ptr addrspace(1) null, ptr %21
  ret void
126:
  %127 = load ptr addrspace(1), ptr %22
  call void @_bal_panic(ptr addrspace(1) %127), !dbg !36
  unreachable
128:
  %129 = call ptr addrspace(1) @_bal_panic_construct(i64 1796), !dbg !11
  call void @_bal_panic(ptr addrspace(1) %129), !dbg !12
  unreachable
130:
  %131 = getelementptr {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %92, i64 0, i32 0
  %132 = load ptr, ptr addrspace(1) %131, align 8
  %133 = getelementptr {i32, i32, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr, [0 x i64]}, ptr %132, i64 0, i32 6
  %134 = load ptr, ptr %133, align 8
  %135 = call i64 %134(ptr addrspace(1) %90, i64 0)
  store i64 %135, ptr %9
  %136 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !21
  %137 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %136, i64 0, i32 3
  %138 = load ptr addrspace(1), ptr addrspace(1) %137, align 8
  %139 = bitcast ptr addrspace(1) %138 to ptr addrspace(1)
  %140 = load i64, ptr %9
  %141 = and i64 72057594037927935, %140
  %142 = or i64 2449958197289549824, %141
  %143 = getelementptr i8, ptr addrspace(1) null, i64 %142
  %144 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %139, i64 0, i64 0
  store ptr addrspace(1) %143, ptr addrspace(1) %144
  %145 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %136, i64 0, i32 1
  store i64 1, ptr addrspace(1) %145
  %146 = bitcast ptr addrspace(1) %136 to ptr addrspace(1)
  %147 = getelementptr i8, ptr addrspace(1) %146, i64 864691128455135236
  store ptr addrspace(1) %147, ptr %10
  %148 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !22
  %149 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %148, i64 0, i32 3
  %150 = load ptr addrspace(1), ptr addrspace(1) %149, align 8
  %151 = bitcast ptr addrspace(1) %150 to ptr addrspace(1)
  %152 = zext i1 1 to i64
  %153 = or i64 %152, 72057594037927936
  %154 = getelementptr i8, ptr addrspace(1) null, i64 %153
  %155 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %151, i64 0, i64 0
  store ptr addrspace(1) %154, ptr addrspace(1) %155
  %156 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %148, i64 0, i32 1
  store i64 1, ptr addrspace(1) %156
  %157 = bitcast ptr addrspace(1) %148 to ptr addrspace(1)
  %158 = getelementptr i8, ptr addrspace(1) %157, i64 864691128455135236
  store ptr addrspace(1) %158, ptr %11
  %159 = load ptr addrspace(1), ptr %11
  call void @_Bb02ioprintln(ptr addrspace(1) %159), !dbg !23
  store ptr addrspace(1) null, ptr %12
  %160 = call ptr addrspace(1) @_bal_mapping_construct(ptr @_Bi04root3, i64 1), !dbg !24
  %161 = and i64 72057594037927935, 1
  %162 = or i64 2449958197289549824, %161
  %163 = getelementptr i8, ptr addrspace(1) null, i64 %162
  call void @_bal_mapping_init_member(ptr addrspace(1) %160, ptr addrspace(1) getelementptr(i8, ptr addrspace(1) null, i64 2738188573441261409), ptr addrspace(1) %163), !dbg !25
  store ptr addrspace(1) %160, ptr %13
  %164 = load ptr addrspace(1), ptr %13
  store ptr addrspace(1) %164, ptr %r
  %165 = load ptr addrspace(1), ptr %r
  %166 = call ptr addrspace(1) @_bal_mapping_indexed_get(ptr addrspace(1) %165, i64 0), !dbg !26
  %167 = call i64 @_bal_tagged_to_int(ptr addrspace(1) %166), !dbg !27
  store i64 %167, ptr %14
  %168 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !28
  %169 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %168, i64 0, i32 3
  %170 = load ptr addrspace(1), ptr addrspace(1) %169, align 8
  %171 = bitcast ptr addrspace(1) %170 to ptr addrspace(1)
  %172 = load i64, ptr %14
  %173 = and i64 72057594037927935, %172
  %174 = or i64 2449958197289549824, %173
  %175 = getelementptr i8, ptr addrspace(1) null, i64 %174
  %176 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %171, i64 0, i64 0
  store ptr addrspace(1) %175, ptr addrspace(1) %176
  %177 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %168, i64 0, i32 1
  store i64 1, ptr addrspace(1) %177
  %178 = bitcast ptr addrspace(1) %168 to ptr addrspace(1)
  %179 = getelementptr i8, ptr addrspace(1) %178, i64 864691128455135236
  store ptr addrspace(1) %179, ptr %15
  %180 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !29
  %181 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %180, i64 0, i32 3
  %182 = load ptr addrspace(1), ptr addrspace(1) %181, align 8
  %183 = bitcast ptr addrspace(1) %182 to ptr addrspace(1)
  %184 = zext i1 1 to i64
  %185 = or i64 %184, 72057594037927936
  %186 = getelementptr i8, ptr addrspace(1) null, i64 %185
  %187 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %183, i64 0, i64 0
  store ptr addrspace(1) %186, ptr addrspace(1) %187
  %188 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %180, i64 0, i32 1
  store i64 1, ptr addrspace(1) %188
  %189 = bitcast ptr addrspace(1) %180 to ptr addrspace(1)
  %190 = getelementptr i8, ptr addrspace(1) %189, i64 864691128455135236
  store ptr addrspace(1) %190, ptr %16
  %191 = load ptr addrspace(1), ptr %16
  call void @_Bb02ioprintln(ptr addrspace(1) %191), !dbg !30
  store ptr addrspace(1) null, ptr %17
  %192 = and i64 72057594037927935, 1
  %193 = or i64 2449958197289549824, %192
  %194 = getelementptr i8, ptr addrspace(1) null, i64 %193
  store ptr addrspace(1) %194, ptr %e
  %195 = load ptr addrspace(1), ptr %e
  %196 = addrspacecast ptr addrspace(1) %195 to ptr
  %197 = ptrtoint ptr %196 to i64
  %198 = and i64 %197, 2233785415175766016
  %199 = icmp eq i64 %198, 432345564227567616
  br i1 %199, label %96, label %99
200:
  %201 = call ptr addrspace(1) @_bal_panic_construct(i64 3077), !dbg !11
  store ptr addrspace(1) %201, ptr %22
  br label %126
}
define internal void @_B_narrowed(i64 %0) !dbg !7 {
  %n = alloca i64
  %n.1 = alloca i64
  %n.2 = alloca i64
  %2 = alloca ptr addrspace(1)
  %3 = alloca ptr addrspace(1)
  %4 = alloca ptr addrspace(1)
  %5 = alloca i8
  %6 = load ptr, ptr @_bal_stack_guard
  %7 = icmp ult ptr %5, %6
  br i1 %7, label %41, label %8
8:
  store i64 %0, ptr %n
  %9 = load i64, ptr %n
  %10 = icmp sle i64 1, %9
  %11 = icmp sge i64 1, %9
  %12 = and i1 %10, %11
  br i1 %12, label %13, label %38
13:
  %14 = load i64, ptr %n
  store i64 %14, ptr %n.1
  %15 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root0, i64 1), !dbg !39
  %16 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 3
  %17 = load ptr addrspace(1), ptr addrspace(1) %16, align 8
  %18 = bitcast ptr addrspace(1) %17 to ptr addrspace(1)
  %19 = and i64 72057594037927935, 1
  %20 = or i64 2449958197289549824, %19
  %21 = getelementptr i8, ptr addrspace(1) null, i64 %20
  %22 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %18, i64 0, i64 0
  store ptr addrspace(1) %21, ptr addrspace(1) %22
  %23 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %15, i64 0, i32 1
  store i64 1, ptr addrspace(1) %23
  %24 = bitcast ptr addrspace(1) %15 to ptr addrspace(1)
  %25 = getelementptr i8, ptr addrspace(1) %24, i64 864691128455135236
  store ptr addrspace(1) %25, ptr %2
  %26 = call ptr addrspace(1) @_bal_list_construct_8(ptr @_Bi04root1, i64 1), !dbg !40
  %27 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 3
  %28 = load ptr addrspace(1), ptr addrspace(1) %27, align 8
  %29 = bitcast ptr addrspace(1) %28 to ptr addrspace(1)
  %30 = zext i1 1 to i64
  %31 = or i64 %30, 72057594037927936
  %32 = getelementptr i8, ptr addrspace(1) null, i64 %31
  %33 = getelementptr inbounds [0 x ptr addrspace(1)], ptr addrspace(1) %29, i64 0, i64 0
  store ptr addrspace(1) %32, ptr addrspace(1) %33
  %34 = getelementptr inbounds {ptr, i64, i64, ptr addrspace(1)}, ptr addrspace(1) %26, i64 0, i32 1
  store i64 1, ptr addrspace(1) %34
  %35 = bitcast ptr addrspace(1) %26 to ptr addrspace(1)
  %36 = getelementptr i8, ptr addrspace(1) %35, i64 864691128455135236
  store ptr addrspace(1) %36, ptr %3
  %37 = load ptr addrspace(1), ptr %3
  call void @_Bb02ioprintln(ptr addrspace(1) %37), !dbg !41
  store ptr addrspace(1) null, ptr %4
  br label %40
38:
  %39 = load i64, ptr %n
  store i64 %39, ptr %n.2
  br label %40
40:
  ret void
41:
  %42 = call ptr addrspace(1) @_bal_panic_construct(i64 5124), !dbg !37
  call void @_bal_panic(ptr addrspace(1) %42), !dbg !38
  unreachable
}
define internal i64 @_B_one() !dbg !9 {
  %1 = alloca i8
  %2 = load ptr, ptr @_bal_stack_guard
  %3 = icmp ult ptr %1, %2
  br i1 %3, label %5, label %4
4:
  ret i64 1
5:
  %6 = call ptr addrspace(1) @_bal_panic_construct(i64 6660), !dbg !42
  call void @_bal_panic(ptr addrspace(1) %6), !dbg !43
  unreachable
}
!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!2}
!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = !DIFile(filename:"../../../compiler/testSuite/15-broad/ref1-v.bal", directory:".")
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = distinct !DISubprogram(name:"main", linkageName:"_B04rootmain", scope: !1, file: !1, line: 7, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !6)
!6 = !{}
!7 = distinct !DISubprogram(name:"narrowed", linkageName:"_B_narrowed", scope: !1, file: !1, line: 20, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !8)
!8 = !{}
!9 = distinct !DISubprogram(name:"one", linkageName:"_B_one", scope: !1, file: !1, line: 26, type: !3, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !10)
!10 = !{}
!11 = !DILocation(line: 0, column: 0, scope: !5)
!12 = !DILocation(line: 7, column: 16, scope: !5)
!13 = !DILocation(line: 9, column: 15, scope: !5)
!14 = !DILocation(line: 9, column: 15, scope: !5)
!15 = !DILocation(line: 9, column: 4, scope: !5)
!16 = !DILocation(line: 10, column: 16, scope: !5)
!17 = !DILocation(line: 10, column: 15, scope: !5)
!18 = !DILocation(line: 10, column: 15, scope: !5)
!19 = !DILocation(line: 10, column: 4, scope: !5)
!20 = !DILocation(line: 11, column: 15, scope: !5)
!21 = !DILocation(line: 12, column: 15, scope: !5)
!22 = !DILocation(line: 12, column: 15, scope: !5)
!23 = !DILocation(line: 12, column: 4, scope: !5)
!24 = !DILocation(line: 13, column: 10, scope: !5)
!25 = !DILocation(line: 13, column: 10, scope: !5)
!26 = !DILocation(line: 14, column: 17, scope: !5)
!27 = !DILocation(line: 14, column: 17, scope: !5)
!28 = !DILocation(line: 14, column: 15, scope: !5)
!29 = !DILocation(line: 14, column: 15, scope: !5)
!30 = !DILocation(line: 14, column: 4, scope: !5)
!31 = !DILocation(line: 16, column: 16, scope: !5)
!32 = !DILocation(line: 16, column: 15, scope: !5)
!33 = !DILocation(line: 16, column: 15, scope: !5)
!34 = !DILocation(line: 16, column: 4, scope: !5)
!35 = !DILocation(line: 17, column: 4, scope: !5)
!36 = !DILocation(line: 18, column: 0, scope: !5)
!37 = !DILocation(line: 0, column: 0, scope: !7)
!38 = !DILocation(line: 20, column: 9, scope: !7)
!39 = !DILocation(line: 22, column: 19, scope: !7)
!40 = !DILocation(line: 22, column: 19, scope: !7)
!41 = !DILocation(line: 22, column: 8, scope: !7)
!42 = !DILocation(line: 0, column: 0, scope: !9)
!43 = !DILocation(line: 26, column: 9, scope: !9)
