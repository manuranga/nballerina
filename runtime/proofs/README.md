# Proofs of the value encodings

These are Z3 proofs that the tagged value encodings described in [rtvalue.md](../../docs/rtvalue.md) are sound, both in the runtime and in the code the compiler generates. Run them with `make test` here; they need `clang` and a recent `z3` (CI uses 5.4.1; 4.8 times out).

* `model.smt2` models, in SMT-LIB bit-vector logic, each function or macro that builds or reads tagged values; a comment names the C or Ballerina code that each definition models.
* `spec.smt2` says what the encodings mean: the set of values each constructor can build, and what a small string is.
* The other `.smt2` files are the proofs. Each one names itself, checks that its hypotheses are satisfiable (`sat`), then that they imply its goal (`unsat`); `prove.sh` checks both.
* The constants are not copied: `consts.c` includes `balrt.h` and `tag.h`, and `nback.h`, which `nback.sed` makes from the compiler's integer constants (`tag.bal`, `build.bal`, `scaffold.bal`), and prints them all as SMT-LIB definitions. `constants.smt2` proves that the two sides agree.

The proofs assume that

* heap and global addresses are 8-byte aligned and below 2^48;
* the target is little-endian;
* `llvm.ptrmask` is bitwise and, and `getelementptr i8` is addition.

They do not cover

* the contents of the heap objects that floats, decimals, medium and large strings, lists, mappings and functions point to;
* the call sites: that the compiler uses `buildImmediateTaggedInt` only for ints it knows are immediate, or `_bal_tagged_clear_exact_ptr` only on values that are not immediate;
* basic types that have no constructor yet.

The function models are written by hand, so a change to a modeled function needs the same change to its model.
