CLANG ?= clang
MODULES=../../compiler/modules
NBACK_SOURCES=$(MODULES)/types/tag.bal $(MODULES)/nback/build.bal $(MODULES)/nback/scaffold.bal
PROOFS=constants.smt2 builtins.smt2 tag.smt2 int.smt2 boolean.smt2 eq.smt2 string.smt2 pointer.smt2 exact.smt2

test: consts.smt2
	./prove.sh $(PROOFS)

consts.smt2: consts
	./consts >$@

consts: consts.c nback.h ../balrt.h ../tag.h
	$(CLANG) -Wall -Wextra -o $@ consts.c

nback.h: nback.sed $(NBACK_SOURCES)
	sed -E -f nback.sed $(NBACK_SOURCES) >$@

clean:
	-rm -f consts consts.smt2 nback.h

.PHONY: test clean
.DELETE_ON_ERROR:
