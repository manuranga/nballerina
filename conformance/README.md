# Conformance tests

The submodule `ballerina-spec` is pinned to the spec's tag `v2024R1`; its conformance tests are in `ballerina-spec/conformance/lang`. To check it out:
```
git submodule update --init conformance/ballerina-spec
```

`make test` (part of `make test` in the project root) runs every case that [manifest.txt](manifest.txt) includes; the compiler, runtime and grammar tool must be built first. It fails if any included case fails, if a case is missing from the manifest, or if the manifest disagrees with `grammar classify` (see [docs/grammar.md](../docs/grammar.md)).

## Manifest

Each line is a case, `PATH ID in` or `PATH ID out KIND: DETAIL`, in the order of the cases in the files. `PATH` is relative to `ballerina-spec/conformance`; `ID` is a hash of the case's kind and content, so it does not change when other cases are added or changed. A failing case shows its ID, and so does the `Case-Id` header of the case in `tests/`.

`KIND` says why a case is excluded:

* `syntax`: the case is not in the subset 15 grammar; the detail is the first token that `grammar classify` cannot match. These lines are maintained by `make manifest`, which rewrites manifest.txt to agree with the classification.
* `semantic`: the case does not satisfy a semantic restriction of [subset 15](../docs/subset15.md).
* `bug`: the compiler is wrong; the detail is the issue.
* `test`: the case's expected result contradicts the spec.

A case is included only if it passes; a case that fails is not excluded for that reason alone, but because of a restriction, an issue, or an error in the case.

## Running

`make test` writes the included cases, transformed for nBallerina (`init` becomes `main`, and `ballerina/io` is imported), to `tests/`, then compiles and runs them in `out/`, one directory per directory of the suite. An error case must give a semantic error on a line with `@error`; a parser-error case must give a syntax error on the line of its first `@error`; an output case must print its `@output` lines and exit normally; a panic case must panic.
