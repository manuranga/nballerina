TARGETS=test
TDIR=$(sort $(notdir $(wildcard tests/*)))

test: $(TDIR)

$(TDIR):
	mkdir -p out/$@
	$(MAKE) -C out/$@ -f ../../balt-sub.mk tdir=$@ balt_dir=../../tests/$@ $(MAKECMDGOALS)

.PHONY: $(TARGETS) $(TDIR)
