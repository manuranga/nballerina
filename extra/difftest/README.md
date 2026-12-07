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
* `restricted`: the program is in the subset, and nBallerina rejected it with an unimplemented error whose id a semantic restriction of the subset lists, as `(unimplemented: ID, ...)` in [subset15.md](../../docs/subset15.md#semantic-restrictions); the program is taken to break that restriction, which correctness allows, without checking that it does;
* `unimplemented in subset`: the program is in the subset, and nBallerina rejected it with an unimplemented error whose id no semantic restriction lists, which is a restriction missing from the subset or a bug; this fails the run;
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

## Guided testing

`./gt` tests nBallerina on its own, without another implementation. A driver, which is an agent or a person, chooses an area of the language, writes generators for it and decides what to try next; the tool generates and runs the cases and gives each a verdict. The driver never decides whether a case is wrong: a verdict comes only from a crash, a sanitizer, a check that the case makes of itself, or a transform that should not change what the program does.

`make guided` builds what `./gt` needs, including a copy of the runtime built with sanitizers. To test another build of the compiler, set `NBALLERINA_JAR`, `RUNTIME` and `ASAN_RUNTIME` for both `make guided` and `./gt`. Sessions and findings are kept in `GUIDED_DIR`, by default `guided` at the root of the repository; what runs leave is in `build/difftest/guided`.

### Generators

A generator is a file `gen/NAME.balg`: Ballerina source with holes written `${name}`, after a header of comment lines that give the alternatives of each hole, one per line, simplest first:

```
// A type test joined to a boolean by a logical operator.
// op: ||
// op: &&
// right: true
// right: b
// use: io:println("then");
// use: int w = v; io:println(w + 1);
// otherwise?: else { io:println("else"); }
function case${n}() {
    f${n}(1, true);
    f${n}("a", false);
}

function f${n}(int|string v, boolean b) {
    if v is int ${op} ${right} {
        ${use}
    }
    ${otherwise}
    io:println(v, " ", b);
}
```

* A *case* is the source with one alternative chosen for each hole. Its id is the id of the generator, which is its name and a hash of the file, then the index of each choice: `NAME@HASH:1.0.1.0`.
* `name?:` gives a hole whose simplest alternative is empty. An alternative is one line and cannot contain a hole.
* Cases are run many to a program, so every name that the source defines must contain `${n}`, which is a different number in each case. The source must define `function case${n}()`, which is what runs; its output is the output of the case. `ballerina/io` is imported.
* A case *checks itself* by printing a line that starts with `@fail` when it finds a result wrong, for example when the two sides of a law such as `(a || (b && c)) == ((a || b) && (a || c))` differ.
* The source must be in the subset; cases that are not show up as rejected. Remember that an unused variable and unreachable code are errors.

### Transforms

A transform rewrites a case so that it must still print the same; `gt run` also runs what each transform makes of each case it applies to, with the id of the case followed by `/` and the transform. A transform may change whether the program is accepted, since narrowing and reachability depend on the form of a condition; each says which way acceptance is preserved.

| Transform | From | To | Acceptance |
| --- | --- | --- | --- |
| `split-or` | `if a \|\| b S E` | `if a S else if b S E` | if the original is accepted, so is the result |
| `split-and` | `if a && b S E` | `if a { if b S E } E` | if the original is accepted, so is the result |
| `value-cond` | `boolean v = e;` | `boolean v = false; if e { v = true; }` | if the result is accepted, so is the original |
| `cond-value` | `if e S E` | `boolean c = e; if c S E` | not preserved |

Here E is the else part, if any. A transform applies to the first place in the case where it can; `T+T` applies one and then the other. The split transforms leave a condition alone if an operand is a boolean literal that would make a branch unreachable. A result that is rejected for unreachable code does not count against a transform, since splitting a condition whose operand has a singleton type has that effect. A result can also be rightly rejected where the original is not if a block depends on the wider type of a variable, as in `x == "a"` under `x is int || b`: read the error before believing a `breaks acceptance`.

### Verdicts

Each case gets the first of these verdicts that holds:

* `crash`: the compiler panicked or reported an internal error, its output was not valid LLVM IR, or the program died other than by a panic;
* `timeout`;
* `sanitizer`: the outcome with the sanitizers is not the outcome without them;
* `check failed`: the case printed a line starting with `@fail`;
* `T changes output`: the output of the case transformed by T is not that of the original;
* `T breaks acceptance`: one of the two is accepted and the other is not, against what T preserves;
* `rejected`: the case, not transformed, has a compile error. This is not a finding: it is expected of some cases of most generators, and tells the driver what the generator gets wrong;
* `ok`.

Cases that are not `ok` are put in *groups* by signature: the verdict and the messages it is about, without locations and numbers. A group keeps its id, `G1`, `G2`, ..., throughout a session.

A group is matched against the known bugs listed in `known/known.json` (and in `known` under `GUIDED_DIR`), if there is such a file. It is a JSON list; an entry has the issue (`ref`), a regular expression for the signature (`signature`), regular expressions for the constructs that the source of a case must contain (`constructs`), and a generator in the same directory that shows the bug (`repro`) with the transforms to apply to it (`transforms`). A group is `known #N` if its signature matches and all its cases have the constructs; if only the signature matches it is `known? #N`, which is a hint and nothing more. The list is for bugs that are open: an entry for a fixed bug would hide its return, so remove the entry with the fix, and keep the generator that found the bug, which then shows a regression as a new group.

### Commands

* `gt start NAME GOAL...` starts a session and makes it the current one; `gt status` summarises the current session for someone who has not seen it.
* `gt hyp add TEXT...`, `gt hyp update ID TEXT...` and `gt hyp close ID TEXT...` keep the hypotheses being tested; `gt note TEXT...` records an observation, and `gt note --next TEXT...` what to do next.
* `gt run GENERATOR` runs up to 100 cases (`--count N`), the first ones of the product of the alternatives or, with `--pick random`, random ones from `--seed N`; and with them what each transform makes of them (`--meta none`, or a list such as `--meta split-or,value-cond+split-or`). A session has 30 minutes of machine time (`--budget MINUTES`).
* `gt show GROUP` lists the cases of a group; with `--holes` it also counts, for each alternative of each hole, the choices run with it and how many of those are in the group, which shows what the group depends on.
* `gt shrink GROUP` shrinks the first case of the group, and `gt shrink CASE` that case, to one with the same signature: first by simpler alternatives, then by deleting lines (not for `check failed`, since that could break the check). It prints the programs that are left and their outcomes.
* `gt record GROUP` records what the group was shrunk to as a finding, in a directory `findings/F-HASH` under `GUIDED_DIR` with the programs, a write-up and a draft of an issue; or says which known bug it is.
* `gt known` lists the known bugs; `gt known recheck` runs the generator of each and says whether the bug still shows.

Every command takes `--json`, and prints last the command that gives its result again. The exit status is 1 if a run has a new group that is a finding and not a known bug, or a recheck finds a known bug that does not reproduce; 2 if the command failed; otherwise 0.

A session goes like this: start it; state a hypothesis; write a generator and run it; if most cases are rejected, read the errors and fix the generator; for each group that is a finding, look at `show --holes`, shrink it, read the programs, and record it; note what to try next.
