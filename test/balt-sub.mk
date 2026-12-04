COMPILER_JAR=../../../build/compiler/bin/nballerina.jar
JAVA ?= $(shell ../../../test/findJava.sh)
TARGETS=all test testll compile
LLVM_SUFFIX ?=
CLANG ?= clang$(LLVM_SUFFIX)
LLVM_LINK ?= llvm-link$(LLVM_SUFFIX)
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

result/%.bc: ll/%.ll $(RT_INLINE)
	@mkdir -p result
	$(LLVM_LINK) --disable-auto-upgrade-debug-info -o $@ $^

result/%.exe: result/%.bc result/%._init.bc $(RT)
	$(CLANG) $(CFLAGS) -o $@ $^

clean:
	-rm -rf actual compile.stamp compile.txt expect fail.txt ll result

.SECONDARY:

.PHONY: $(TARGETS)
