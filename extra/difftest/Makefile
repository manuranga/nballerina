BAL?=bal
include ../../epsilon-gc.mk
JAVA?=$(shell ../../test/findJava.sh)
LLVM_SUFFIX?=
CLANG?=clang$(LLVM_SUFFIX)
LLVM_LINK?=llvm-link$(LLVM_SUFFIX)
JBALLERINA?=bal
NUTCRACKER?=nutcracker
TIMEOUT?=60
BUILD_DIR=../../build/difftest
DIFFTEST_JAR=$(BUILD_DIR)/bin/nballerina.difftest.jar
DIFFTEST=$(JAVA) -jar $(DIFFTEST_JAR)
GRAMMAR_JAR=../../build/grammar/bin/nballerina.grammar.jar
SPEC=../grammar/spec-2024R1.txt
SUBSET_DOC=../../docs/subset15.md
SUBSET=$(SPEC):$(SUBSET_DOC)
NBALLERINA_JAR=../../build/compiler/bin/nballerina.jar
RUNTIME=../../runtime
NBALLERINA_DEPS=$(NBALLERINA_JAR) $(RUNTIME)/balrt.a $(RUNTIME)/balrt_inline.bc
SUITE=../../compiler/testSuite
SUITE_PATTERN=[0-9][0-9]-*/*-[vp].bal
# Tests that import modules of their own are left out, as only nBallerina can run them
SINGLE_MODULE=$(foreach f,$(1),$(if $(wildcard $(basename $(f)).modules),,$(f)))
SUITE_TESTS=$(call SINGLE_MODULE,$(wildcard $(SUITE)/$(SUITE_PATTERN)))
ifndef SEED
SEED:=$(shell date +%s)
endif
COUNT?=200
GENERATED_DIR=$(BUILD_DIR)/generated/$(SEED)
IMPLS=nballerina jballerina nutcracker
ASAN_RUNTIME=$(BUILD_DIR)/runtime-asan
# -fno-sanitize=function until #44 is fixed
ASAN_CFLAGS=-O1 -g -fno-omit-frame-pointer -fsanitize=address,undefined -fno-sanitize=function -fno-sanitize-recover=all \
	-fsanitize-ignorelist=$(abspath $(RUNTIME))/sanitize-ignore.txt
export JAVA CLANG LLVM_LINK JBALLERINA NUTCRACKER TIMEOUT NBALLERINA_JAR RUNTIME
TARGETS=all clean test baseline generated shrink report guided

all: $(DIFFTEST_JAR)

test:
	$(BAL) test --target-dir $(BUILD_DIR) $(BAL_BUILD_FLAGS)

clean:
	rm -rf $(BUILD_DIR)

# Runs the valid and panic tests of the compiler
baseline:
	$(MAKE) SRC_DIR=$(SUITE) PATTERN='$(SUITE_PATTERN)' RESULT_DIR=$(BUILD_DIR)/baseline report

# Runs COUNT programs generated from SEED by mutating the valid and panic tests
generated:
	$(MAKE) -C ../grammar all
	rm -rf $(GENERATED_DIR)
	mkdir -p $(GENERATED_DIR)/src
	$(JAVA) -jar $(GRAMMAR_JAR) generate $(SUBSET) $(SPEC) $(SEED) $(COUNT) $(GENERATED_DIR)/src $(SUITE_TESTS) \
		| tee $(GENERATED_DIR)/mutations.txt
	$(MAKE) SRC_DIR=$(GENERATED_DIR)/src PATTERN='*.bal' RESULT_DIR=$(GENERATED_DIR)/results report

# Shrinks the program in FILE, e.g. make shrink FILE=../../compiler/testSuite/01-int/add3-v.bal
shrink: $(DIFFTEST_JAR) $(NBALLERINA_DEPS)
	mkdir -p $(BUILD_DIR)/shrink/$(basename $(notdir $(FILE)))
	$(DIFFTEST) shrink $(FILE) $(BUILD_DIR)/shrink/$(basename $(notdir $(FILE))) $(SUBSET_DOC)

# Builds what ./gt needs: the tools, nBallerina, and a copy of its runtime with sanitizers
guided: $(DIFFTEST_JAR) $(NBALLERINA_DEPS)
	$(MAKE) -C ../grammar all
	mkdir -p $(ASAN_RUNTIME)
	rsync -a --exclude='*.o' --exclude='*.bc' --exclude='*.a' --exclude=tests $(RUNTIME)/ $(ASAN_RUNTIME)
	$(MAKE) -C $(ASAN_RUNTIME) dist CFLAGS='$(ASAN_CFLAGS)'

# Runs each program matching PATTERN in SRC_DIR on each implementation, and reports the findings
PROGRAMS=$(patsubst $(SRC_DIR)/%.bal,%,$(call SINGLE_MODULE,$(wildcard $(SRC_DIR)/$(PATTERN))))

report: $(DIFFTEST_JAR) $(foreach i,$(IMPLS),$(PROGRAMS:%=$(RESULT_DIR)/%/$(i).status))
	$(MAKE) -C ../grammar all
	$(JAVA) -jar $(GRAMMAR_JAR) classify $(SUBSET) $(PROGRAMS:%=$(SRC_DIR)/%.bal) | sed 's;^$(SRC_DIR)/;;' >$(RESULT_DIR)/classify.txt
	$(DIFFTEST) compare $(RESULT_DIR) $(RESULT_DIR)/classify.txt $(SUBSET_DOC) >$(RESULT_DIR).txt; status=$$?; cat $(RESULT_DIR).txt; exit $$status

$(RESULT_DIR)/%/nballerina.status: $(SRC_DIR)/%.bal $(NBALLERINA_DEPS)
	./run.sh nballerina $< $(@D)

$(RESULT_DIR)/%/jballerina.status: $(SRC_DIR)/%.bal
	./run.sh jballerina $< $(@D)

$(RESULT_DIR)/%/nutcracker.status: $(SRC_DIR)/%.bal
	./run.sh nutcracker $< $(@D)

$(DIFFTEST_JAR): $(wildcard *.bal)
	$(BAL) build --target-dir $(BUILD_DIR) $(BAL_BUILD_FLAGS)

.PHONY: $(TARGETS)
