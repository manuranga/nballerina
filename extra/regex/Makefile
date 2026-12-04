REGEX_SRC=$(wildcard *.bal)
REGEX_JAR=../../build/compiler/extra/bin/nballerina.regex.jar
COMPILER_PACK=../../build/pack/bala/wso2-nballerina-any-0.1.0.bala
COMPILER_SRC=$(wildcard ../../compiler/*.bal) $(wildcard ../../compiler/modules/*/*.bal)
TARGETS=all clean test
# JBUG jBallerina's semtype Env.typeAtom reuses atom indices after a GC, giving spurious type errors; a GC that never collects avoids it
export JAVA_OPTS += -XX:+UnlockExperimentalVMOptions -XX:+UseEpsilonGC -Xmx12g

all: $(REGEX_JAR)

clean:
	rm -f $(REGEX_JAR)

$(REGEX_JAR): $(REGEX_SRC) $(COMPILER_PACK)
	bal build --target-dir ../../build/extra $(BAL_BUILD_FLAGS)

$(COMPILER_PACK): $(COMPILER_SRC)
	$(MAKE) -C ../.. target=pack compiler.d

.PHONY: $(TARGETS)
