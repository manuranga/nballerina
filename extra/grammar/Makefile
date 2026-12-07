BAL?=bal
include ../../epsilon-gc.mk
GRAMMAR_SRC=$(wildcard *.bal)
BUILD_DIR=../../build/grammar
GRAMMAR_JAR=$(BUILD_DIR)/bin/nballerina.grammar.jar
JAVA?=$(shell ../../test/findJava.sh)
GRAMMAR=$(JAVA) -jar $(GRAMMAR_JAR)
DOCS=../../docs
SPEC=spec-2024R1.txt
SUBSET=$(SPEC):$(DOCS)/subset15.md
PREVIOUS_SUBSET=$(SPEC):$(BUILD_DIR)/subset14.txt
VALID_TESTS=$(wildcard ../../compiler/testSuite/[0-9][0-9]-*/*-v.bal)
CONFORMANCE_TESTS=$(sort $(shell find ../../conformance/ballerina-spec/conformance/lang -name '*.balt' 2>/dev/null))
# nBallerina's own programs, without tests: a corpus of usage rather than of tests
NBALLERINA_SOURCES=$(sort $(wildcard ../../compiler/*.bal ../../compiler/modules/*/*.bal ../../extra/*/*.bal) ../../conformance/transform.bal)
PROFILES=$(BUILD_DIR)/conformance.profile $(BUILD_DIR)/nutcracker.profile $(BUILD_DIR)/nballerina.profile $(BUILD_DIR)/icp.profile
CLASSIFICATIONS=$(PROFILES:.profile=.classify)
# The first error of each compiled test, by the hash of its source
FIRST_ERRORS=$(BUILD_DIR)/first-errors
UNLOCK_DIR=$(BUILD_DIR)/unlock
NBALLERINA_JAR=../../build/compiler/bin/nballerina.jar
TARGETS=all clean test check-spec frontier unlock unlock-results

all: $(GRAMMAR_JAR)

test: $(GRAMMAR_JAR) $(BUILD_DIR)/subset14.txt
	$(BAL) test $(BAL_BUILD_FLAGS)
	$(GRAMMAR) lint $(SUBSET)
	$(GRAMMAR) lint $(SUBSET):$(DOCS)/type-subset.md
	$(GRAMMAR) check $(PREVIOUS_SUBSET) $(SUBSET)
	@echo "classify valid tests"
	@! $(GRAMMAR) classify $(SUBSET) $(VALID_TESTS) | grep ': out'

check-spec: $(GRAMMAR_JAR)
	$(GRAMMAR) check $(SUBSET) $(SPEC)

# The syntactic candidates for the next subset
frontier: $(BUILD_DIR)/subset15.profile
	$(GRAMMAR) frontier $(SUBSET) $(SPEC) $<

$(BUILD_DIR)/subset15.profile: $(GRAMMAR_JAR) $(SPEC) $(VALID_TESTS)
	$(GRAMMAR) profile $(SPEC) $(VALID_TESTS) >$@

# Reports the tests that the alternatives listed in FEATURES unlock, and how nBallerina compiles them
unlock: $(BUILD_DIR)/subset15.profile $(PROFILES) $(CLASSIFICATIONS) $(NBALLERINA_JAR)
	rm -rf $(UNLOCK_DIR)
	mkdir -p $(UNLOCK_DIR)
	$(GRAMMAR) unlock $(SUBSET) $(SPEC) $(BUILD_DIR)/subset15.profile $(FEATURES) $(UNLOCK_DIR) $(PROFILES)
	$(MAKE) unlock-results

unlock-results: $(patsubst %.bal,%.result,$(wildcard $(UNLOCK_DIR)/*.bal))
	@for p in $(basename $(notdir $(PROFILES))); do \
		echo "$$p: nBallerina on the unlocked tests"; \
		cat /dev/null $(UNLOCK_DIR)/$$p-[0-9]*.result | sort | uniq -c | sort -rn; \
		echo "$$p: nBallerina on the tests outside the subset that use only its alternatives"; \
		cat /dev/null $(UNLOCK_DIR)/$$p-outside-*.result | sort | uniq -c | sort -rn; \
	done

# The kind of the first error, `compiled`, or `crash`; kept until nBallerina is rebuilt
$(UNLOCK_DIR)/%.result: $(UNLOCK_DIR)/%.bal
	@mkdir -p $(FIRST_ERRORS); kept=$(FIRST_ERRORS)/$$(git hash-object $<); \
	if [ $$kept -nt $(NBALLERINA_JAR) ]; then cp $$kept $@; \
	else if $(JAVA) -jar $(NBALLERINA_JAR) --outDir $(UNLOCK_DIR) $< >/dev/null 2>$(@:.result=.err); then echo compiled; \
	else sed -n -e 's/^[^ ]*:[0-9]*:[0-9]*: \([a-z]* error[^:]*\): .*/\1/p' -e 's/^error: .*/crash/p' $(@:.result=.err) | head -1; fi >$@ \
	&& cp $@ $$kept; fi

$(BUILD_DIR)/conformance.profile: $(GRAMMAR_JAR) $(SPEC) $(CONFORMANCE_TESTS)
	$(GRAMMAR) profile $(SPEC) $(CONFORMANCE_TESTS) >$@

$(BUILD_DIR)/nutcracker.profile: $(GRAMMAR_JAR) $(SPEC)
	@test -n "$(NUTCRACKER_CORPUS)" || { echo "set NUTCRACKER_CORPUS to the corpus/bal directory of Nutcracker" >&2; exit 1; }
	$(GRAMMAR) profile $(SPEC) $(sort $(shell find $(NUTCRACKER_CORPUS) -name '*.bal')) >$@

$(BUILD_DIR)/nballerina.profile: $(GRAMMAR_JAR) $(SPEC) $(NBALLERINA_SOURCES)
	$(GRAMMAR) profile $(SPEC) $(NBALLERINA_SOURCES) >$@

$(BUILD_DIR)/icp.profile: $(GRAMMAR_JAR) $(SPEC)
	@test -n "$(ICP_CORPUS)" || { echo "set ICP_CORPUS to the icp_server directory of wso2/integration-control-plane" >&2; exit 1; }
	$(GRAMMAR) profile $(SPEC) $(sort $(shell find $(ICP_CORPUS) -name '*.bal' -not -path '*/tests/*')) >$@

# The classification of each test of a corpus in the subset, for unlock
$(BUILD_DIR)/conformance.classify: $(GRAMMAR_JAR) $(SPEC) $(DOCS)/subset15.md $(CONFORMANCE_TESTS)
	$(GRAMMAR) classify $(SUBSET) $(CONFORMANCE_TESTS) >$@

$(BUILD_DIR)/nutcracker.classify: $(GRAMMAR_JAR) $(SPEC) $(DOCS)/subset15.md
	@test -n "$(NUTCRACKER_CORPUS)" || { echo "set NUTCRACKER_CORPUS to the corpus/bal directory of Nutcracker" >&2; exit 1; }
	$(GRAMMAR) classify $(SUBSET) $(sort $(shell find $(NUTCRACKER_CORPUS) -name '*.bal')) >$@

$(BUILD_DIR)/nballerina.classify: $(GRAMMAR_JAR) $(SPEC) $(DOCS)/subset15.md $(NBALLERINA_SOURCES)
	$(GRAMMAR) classify $(SUBSET) $(NBALLERINA_SOURCES) >$@

$(BUILD_DIR)/icp.classify: $(GRAMMAR_JAR) $(SPEC) $(DOCS)/subset15.md
	@test -n "$(ICP_CORPUS)" || { echo "set ICP_CORPUS to the icp_server directory of wso2/integration-control-plane" >&2; exit 1; }
	$(GRAMMAR) classify $(SUBSET) $(sort $(shell find $(ICP_CORPUS) -name '*.bal' -not -path '*/tests/*')) >$@

clean:
	rm -rf $(BUILD_DIR)

$(GRAMMAR_JAR): $(GRAMMAR_SRC)
	$(BAL) build --target-dir $(BUILD_DIR) $(BAL_BUILD_FLAGS)

# Converts the grammar of a tagged subset, written before docs/grammar.md, to the notation;
# its restrictions of imports and method calls, stated in prose, and of the parameters of main, left unstated,
# are made syntactic as in the current subset
$(BUILD_DIR)/subset14.txt: $(DOCS)/subset14.md
	mkdir -p $(BUILD_DIR)
	sed -n '/^```/,/^```/p' $< | sed -e '/^```/d' -e 's/#.*//' -e '/^\/\//d' \
	    -e 's/^\([A-Za-z-]*\) *=/\1 :=/' -e 's/\*but not\*/but not/' \
	    -e '/^[A-Za-z-]* := (as in /d' -e '/^identifier :=/d' \
	    -e 's/^import-decl := .*/import-decl := "import" "ballerina"NR "\/" "io"NR ["as" import-prefix] ";" | "import" "root"NR "." module-name ["as" import-prefix] ";"/' \
	    -e 's/^function-defn := .*/& but not ["public"] "function" "main"NR "(" param-list ")" ["returns" type-desc] stmt-block/' \
	    -e 's/^method-call-expr := .*/method-call-expr := primary-expr "." ("length"NR | "push"NR | "toHexString"NR | "message"NR) arg-list/' >$@

.PHONY: $(TARGETS)
