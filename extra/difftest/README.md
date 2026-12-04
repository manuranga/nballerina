# Differential testing

This runs Ballerina programs on three implementations and compares their outcomes; it is accurate as of subset 15. The implementations are:

* nBallerina, built from this repository;
* jBallerina, the reference implementation;
* [Nutcracker](https://github.com/ballerina-nutcracker/ballerina), an interpreter written in Go.

Tracking issue: [#31](https://github.com/manuranga/nballerina/issues/31).

## Outcomes

`run.sh` runs a program on one implementation, recording its standard output and error, and the exit status of its last phase. The outcome is one of:

* `output`: the program ran to completion;
* `panic`: the program terminated abnormally, by a panic or by an error returned from `main`;
* `syntax`, `semantic` or `unimplemented`: the program was rejected with a compilation error of that kind;
* `crash`: the compiler panicked or reported an internal error, nBallerina's output was not valid LLVM IR, or the program failed with an exception of the implementation (such as a Java exception);
* `timeout`: a phase took longer than `TIMEOUT` seconds (default 60).

Two outcomes are the same if they have the same kind and, for `output` and `panic`, the same standard output. Error messages are not compared, since they differ between implementations. jBallerina does not report the kind of a compilation error; an error is taken as a syntax error if its message is one that only the parser gives, which covers the common syntax errors.

## Findings

`difftest compare` puts each program in a category, and reports each program whose category is a finding. Whether a program is in the subset is decided by `grammar classify` (see [grammar.md](../../docs/grammar.md)).

* `agree`: all three outcomes are the same;
* `rejected`: the program is outside the subset, and nBallerina rejected it with a syntax or unimplemented error, as [correctness](../../docs/correctness.md) allows;
* `unimplemented in subset`: the program is in the subset, and nBallerina rejected it with an unimplemented error, which is right only if the program breaks a semantic restriction of the subset; this fails the run;
* `nballerina crash`;
* `nballerina differs`: jBallerina and Nutcracker agree, and nBallerina does not;
* `jballerina differs`, `nutcracker differs`, `all differ`;
* `error kind differs`: all three rejected the program, with different kinds of error.

The spec decides which outcome is right; agreement between two implementations is evidence, not a vote.

## Running

Build nBallerina first (`make` in the root), and build Nutcracker outside this repository:

```
git clone https://github.com/ballerina-nutcracker/ballerina nutcracker
cd nutcracker && go build -o bal ./cli/cmd
```

and set `NUTCRACKER` to the path of the `bal` it built.

Then, in this directory:

* `make baseline` runs the valid and panic tests in `compiler/testSuite`, except those that import modules of their own, and writes the report to `build/difftest/baseline.txt`;
* `make generated SEED=1 COUNT=200` generates COUNT programs with `grammar generate` (see [grammar.md](../../docs/grammar.md)) and runs them; the programs, the mutation that made each, and the report are in `build/difftest/generated/SEED`. SEED defaults to the time, and is printed;
* `make shrink FILE=...` shrinks a program to one with the same category and outcome kinds, by deleting runs of lines, and writes it to `build/difftest/shrink`.

A generated program's name ends with `-in` if it is in the subset, and `-out` if not; a program outside the subset that nBallerina does not reject must behave as the spec says, as one in the subset must.

Use `make -j` to run programs in parallel. Results are kept, so a rerun only runs what changed; nBallerina's results are redone when the compiler or runtime changes. `JBALLERINA` is the `bal` command of jBallerina, by default `bal`.
