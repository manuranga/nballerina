COMPILER_JAR=../../../build/compiler/bin/nballerina.jar
JAVA ?= $(shell ../../../test/findJava.sh)
TARGETS=all test testll compile
LLVM_SUFFIX ?=
CLANG ?= clang$(LLVM_SUFFIX)
LLVM_LINK ?= llvm-link$(LLVM_SUFFIX)
OPT ?= opt$(LLVM_SUFFIX)
CFLAGS ?= -O2
RT=../../../runtime/balrt.a
RT_INLINE=../../../runtime/balrt_inline.bc

# A case has an expect file only if it compiled as expected
expect_files = $(wildcard ./expect/*.txt)
diff_files = $(addsuffix .diff, $(addprefix result/, $(basename $(notdir $(expect_files)))))
exe_files = $(addsuffix .exe, $(addprefix result/, $(basename $(notdir $(expect_files)))))
balt_files = $(wildcard $(balt_dir)/*.balt)

test: all
	$(MAKE) -f ../../balt-sub.mk tdir=$(tdir) testll

all:
	if test $(COMPILER_JAR) -nt compile.stamp; then rm -f compile.stamp; fi
	$(MAKE) -f ../../balt-sub.mk tdir=$(tdir) compile

compile: compile.stamp

# Cases that fail to compile as expected are listed in compile.txt, and are reported with the others by testll
compile.stamp: $(balt_files)
	mkdir -p ll expect
	-$(JAVA) -jar $(COMPILER_JAR) --outDir ll --expectOutDir expect $^ >compile.txt 2>&1
	@touch $@

# This compiles, runs and checks the output of ll/*.ll
testll: fail.txt $(expect_files) $(exe_files)

fail.txt: compile.txt $(diff_files)
	@cat compile.txt >$@
	@for f in $(diff_files); do \
		if test -s $$f; then \
			echo $(tdir)/`basename $$f .diff` failed >>$@; \
		fi \
	done
	@cat $@
	@test ! -s $@

result/%.diff: result/%.exe expect/%.txt
	-../../runcheck.sh $^ >$@

# macOS scans each new executable on its first run, which takes longer than running a case, so the cases are links to one
result/%.exe: result/cases.exe
	ln -f $< $@

result/cases.exe: $(exe_files:.exe=.case.bc) result/dispatch.o $(RT)
	$(CLANG) $(CFLAGS) -rdynamic -o $@ $^

result/dispatch.o: ../../../test/dispatch.c
	@mkdir -p result
	$(CLANG) $(CFLAGS) -c -o $@ $<

# A case's files, with all but its renamed _bal_main internalized so that cases don't clash, and RT_INLINE
# optnone keeps the case's debug info, which inlining into _bal_main, which has none, would drop
result/%.case.bc: ll/%.ll ll/%._init.ll $(RT_INLINE)
	@mkdir -p result
	sed -e 's/^define void @_bal_main()/define void @"_bal_main.$*"() noinline optnone/' ll/$*._init.ll >result/$*._init.ll
	$(LLVM_LINK) --disable-auto-upgrade-debug-info -o result/$*.own.bc $< result/$*._init.ll
	$(OPT) --disable-auto-upgrade-debug-info -passes=internalize -internalize-public-api-list=_bal_main.$* -o result/$*.own.bc result/$*.own.bc
	$(LLVM_LINK) --disable-auto-upgrade-debug-info -o $@ result/$*.own.bc $(RT_INLINE)

clean:
	-rm -rf actual compile.stamp compile.txt expect fail.txt ll result

.SECONDARY:

.PHONY: $(TARGETS)
