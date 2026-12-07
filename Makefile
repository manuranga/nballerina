BAL?=bal
LLVM_SUFFIX?=
CLANG?=clang$(LLVM_SUFFIX)
CFLAGS=-O2
JAVA?=$(shell test/findJava.sh)
TARGETS=all clean test
export CLANG CFLAGS BAL JAVA LLVM_SUFFIX
SUBDIRS=compiler.d runtime.d test.d extra/regex.d extra/grammar.d extra/difftest.d conformance.d

all:
	$(MAKE) target=all compiler.d runtime.d extra/regex.d extra/grammar.d extra/difftest.d

test clean:
	$(MAKE) target=$@ $(SUBDIRS)

test: all

$(SUBDIRS):
	$(MAKE) -C $(basename $@) $(target)

.PHONY: $(TARGETS) $(SUBDIRS)
