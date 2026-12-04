BAL?=bal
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
TARGETS=all clean test check-spec frontier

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

$(BUILD_DIR)/subset15.profile: $(GRAMMAR_JAR) $(VALID_TESTS)
	$(GRAMMAR) profile $(SPEC) $(VALID_TESTS) >$@

clean:
	rm -rf $(BUILD_DIR)

$(GRAMMAR_JAR): $(GRAMMAR_SRC)
	$(BAL) build --target-dir $(BUILD_DIR) $(BAL_BUILD_FLAGS)

# Converts the grammar of a tagged subset, written before docs/grammar.md, to the notation
$(BUILD_DIR)/subset14.txt: $(DOCS)/subset14.md
	mkdir -p $(BUILD_DIR)
	sed -n '/^```/,/^```/p' $< | sed -e '/^```/d' -e 's/#.*//' -e '/^\/\//d' \
	    -e 's/^\([A-Za-z-]*\) *=/\1 :=/' -e 's/\*but not\*/but not/' \
	    -e '/^[A-Za-z-]* := (as in /d' -e '/^identifier :=/d' >$@

.PHONY: $(TARGETS)
