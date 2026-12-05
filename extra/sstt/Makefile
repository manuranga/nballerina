BAL?=bal
BAL_BUILD_FLAGS?=--offline
JAVA?=$(shell ../../test/findJava.sh)
BUILD_DIR=../../build/sstt
SSTT_JAR=$(BUILD_DIR)/bin/nballerina.sstt.jar
SSTT=$(JAVA) -jar $(abspath $(SSTT_JAR)) $(abspath run.js)
COMPILER_PACK=../../build/pack/bala/wso2-nballerina-any-0.1.0.bala
COMPILER_SRC=$(wildcard ../../compiler/*.bal) $(wildcard ../../compiler/modules/*/*.bal)
SUITE=../../compiler/testSuite
TARGETS=all clean test calibrate pairs
# JBUG jBallerina's semtype Env.typeAtom reuses atom indices after a GC, giving spurious type errors; a GC that never collects avoids it
export JAVA_OPTS += -XX:+UnlockExperimentalVMOptions -XX:+UseEpsilonGC -Xmx12g

all: $(SSTT_JAR)

clean:
	rm -rf $(BUILD_DIR)

# Checks the @type tests of the compiler and of fixtures against SSTT
test: $(SSTT_JAR)
	cd $(SUITE) && $(SSTT) semtype/*-t*.bal
	$(SSTT) fixtures/*.bal

# Also checks the @type tests in TYPE_REL, e.g. jBallerina's tests/jballerina-semtype-port-test/src/test/resources/test-src/type-rel
calibrate: $(SSTT_JAR)
	-cd $(SUITE) && $(SSTT) semtype/*-t*.bal
	-cd $(TYPE_REL)/.. && $(SSTT) $(notdir $(TYPE_REL))/*.bal

# Checks the pairs of types written by the compiler's long-running test testSsttPairs
pairs: $(SSTT_JAR)
	$(SSTT) ../../build/sstt-pairs/*.bal

$(SSTT_JAR): $(wildcard *.bal) $(COMPILER_PACK)
	$(BAL) build --target-dir $(BUILD_DIR) $(BAL_BUILD_FLAGS)

$(COMPILER_PACK): $(COMPILER_SRC)
	$(MAKE) -C ../.. target=pack compiler.d

.PHONY: $(TARGETS)
