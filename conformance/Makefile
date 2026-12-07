BAL?=bal
include ../epsilon-gc.mk
JAVA?=$(shell ../test/findJava.sh)
GRAMMAR_JAR=../build/grammar/bin/nballerina.grammar.jar
SUBSET=../extra/grammar/spec-2024R1.txt:../docs/subset15.md
BASE=ballerina-spec/conformance
BALT_FILES=$(sort $(shell find $(BASE)/lang -name '*.balt'))
TARGETS=all test manifest clean

all:

test: tests.stamp
	$(MAKE) -f conformance.mk test

tests.stamp: manifest.txt transform.bal $(BALT_FILES) $(GRAMMAR_JAR) ../docs/subset15.md
	rm -rf tests out
	mkdir -p out
	$(JAVA) -jar $(GRAMMAR_JAR) classify $(SUBSET) $(BALT_FILES) >out/classify.txt
	$(BAL) run transform.bal -- --base $(BASE) --manifest manifest.txt --classified out/classify.txt \
	    --expectedManifest out/manifest.txt --out tests $(BALT_FILES)
	touch $@

# Updates the syntax exclusions in manifest.txt from the classification
manifest:
	-$(MAKE) tests.stamp
	cp out/manifest.txt manifest.txt

clean:
	rm -rf out tests tests.stamp

.PHONY: $(TARGETS)
