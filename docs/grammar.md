# Grammar notation

The grammars of the current [subset](subset15.md) and of the [type subset](type-subset.md) are machine-readable: they use the notation of the [Ballerina language spec](https://ballerina.io/spec/lang/2024R1/#notation), written as plain text, and are checked by the grammar tool in [extra/grammar](../extra/grammar). The grammars of tagged subsets are left as they were written. This is accurate as of subset 15; tracking issue [#31](https://github.com/manuranga/nballerina/issues/31).

## Notation

A grammar is a sequence of productions of the form `symbol := rhs`; a production ends where the next one starts. In `rhs`:

* `"xyz"` or `'xyz'` means the characters `xyz` literally (the spec's `<code>xyz</code>`); there are no escapes, so a terminal containing `"` is quoted with `'`
* `"xyz"NR` means the characters `xyz` literally, and `xyz` is not a reserved keyword
* `0xX` means the single character whose code point is the hexadecimal numeral X
* `^x` means any single character that does not match x, where x is a set of characters
* `x..y` means any single character whose code point is between those of the single characters x and y
* `symbol` means a reference to the production for the nonterminal `symbol`
* `x|y` means x or y
* `[x]` and `x?` mean x zero or one times
* `x*` means x zero or more times
* `x+` means x one or more times
* `(x)` means x (grouping)
* `x but not y`, which may appear only at the top level of `rhs`, means x but not anything that matches y

The spec's `x&y` is not supported, since the spec's grammar does not use it. A grammar has no comments: an annotation is either expressed in the grammar, or is a semantic restriction stated in prose outside it.

As in the spec, the `rhs` of a symbol that starts with a lower-case letter implicitly allows white space and comments between its terminals and nonterminals. A *lexical* nonterminal, one that starts with an upper-case letter or that is defined only in terms of lexical nonterminals and characters (such as `identifier` and `int-literal`), matches a single token, unless it refers to a nonterminal that is not lexical: `BacktickString` refers to `interpolation`, which has an `expression`, so a template is several tokens. A *reserved keyword* is a word used as a terminal in a production that is not lexical, and never with `NR`; it is not an `identifier`. (The spec has `"join"NR` in `join-clause`, but plain `"join"` in `special-method-name`; `join` is not reserved since 2023R1.)

In a document, the grammar is the content of the code blocks fenced with ` ```grammar `. For example:

```grammar
array-type-desc := array-member-type-desc array-dimension+
array-dimension := "[" [ array-length ] "]"
array-member-type-desc := type-desc but not array-type-desc
array-length := int-literal | const-reference-expr
```

A grammar can be layered on others: a nonterminal that it references but does not define is taken from the grammars below it. A subset grammar is layered on the spec grammar, which is how it gets `identifier`, `int-literal`, `string-literal` and the like; the type subset grammar is layered on the current subset grammar.

## Spec grammar

[spec-2024R1.txt](../extra/grammar/spec-2024R1.txt) is the grammar of the spec at tag `v2024R1`, extracted from `lang/spec.html` as the spec's own `check-grammar.sh` does, and converted to this notation by `grammar spec`. The extraction corrects these errata:

* a missing `|` between the alternatives of `shift-expr`;
* a leading `|` in `other-type-descriptor`;
* `object-visibility-qual` is required in `method-defn`; it is made optional, as in `object-field`, since a method without one has module-level visibility, and jBallerina accepts it;
* `UnicodePatternSyntaxChar` is defined in prose; it is replaced by the characters outside ASCII with the Unicode property `Pattern_Syntax`, which is immutable.

## Tool

The tool takes a *grammar* as a list of files separated by `:`, each layered on the ones before it, for example `spec-2024R1.txt:../../docs/subset15.md`.

* `grammar lint GRAMMAR` reports, in the last file, nonterminals that are defined more than once, referenced but not defined in any layer, or defined but not referenced (except for the first, which is the start symbol). It also lists the nonterminals taken from lower layers.
* `grammar check SUBSET SUPERSET` checks, for each nonterminal defined by the last file of `SUBSET` and defined in `SUPERSET`, that the language of the nonterminal in `SUBSET` is included in its language in `SUPERSET`. Inclusion between context-free grammars is undecidable, so this is a bounded search for counterexamples, not a proof. For each nonterminal, it generates a set of sentences that together use every alternative of every nonterminal reachable from it, each the smallest that uses its alternative, and reports those that `SUPERSET` does not recognize; recognition uses an Earley parser. It fails only if there are counterexamples for the start symbol of `SUBSET`, since another nonterminal can legitimately differ, as when the retarget of subset 15 to 2024R1 moved `check f();` from `call-stmt` to `checking-stmt`.
* `grammar classify GRAMMAR FILE...` decides whether each test is syntactically in the language of the start symbol of `GRAMMAR`, and if not, reports the first token that cannot be matched, or the name of the method if that token is the parenthesis of a method call. A `.bal` file is one test; a `.balt` file, in the format of the spec's conformance tests, holds one test per `Test-Case`. A `parser-error` test cannot match, so it is in if matching fails on the line of its first `@error`: then no construct outside the subset comes before the error, and the compiler is expected to report the error there.
* `grammar profile GRAMMAR FILE...` prints, for each test (as for `classify`) that `module-part` in `GRAMMAR` matches, `in:` and the ids of the alternatives that its parse tree uses; otherwise `out`. `GRAMMAR` is normally the spec's. An *alternative* is an alternative of a production that is not lexical and whose name starts with a lower-case letter, or of an optional, repeated or grouped part of one; lexical nonterminals match tokens, so their alternatives are in no profile, and neither are those of `BacktickString`. An alternative's *id* is the name of its production, then the index of the alternative, then, for each part that contains it, the index of the part in its sequence and of the alternative in the part, where a part that is not a choice has one alternative; indices start at 1. For example, in `local-init-var-decl-stmt := [annots] ["final"] typed-binding-pattern "=" action-or-expr ";"`, `local-init-var-decl-stmt/1` is the only alternative of the production, and `local-init-var-decl-stmt/1/2/1` is `"final"`, which is in the profile of a test only if the test uses `final`; `inferable-type-descriptor/2` is `"var"`. An id depends only on the text of its production, so it is stable as long as the grammar is. The spec's grammar is ambiguous: in `int x = check f();`, `check f()` is both a `checking-expr` and a `checking-action-or-expr`; a profile is that of one of the parse trees, chosen deterministically.
* `grammar frontier SUBSET SPEC TESTS` prints the alternatives of `SPEC` that are the syntactic candidates for the next subset. `TESTS` is the output of `profile SPEC` for tests in `SUBSET`. The *alternatives of the subset* are those in the profiles of `TESTS` and of the coverage sentences of `SUBSET` (as for `check`). A subset nonterminal is thus matched with the spec by its sentences rather than by its name, so it can restrict a spec nonterminal with the same name or with another (`primary-expr` is not in the spec); the tests are needed, since a coverage sentence puts each nonterminal only in its shortest context, which for an expression is a `const` definition, where the spec allows no function call. A nonterminal is *productive* if it derives a sentence using only alternatives of the subset. The frontier is each alternative that is not of the subset, but is either of a production that has an alternative of the subset or in a part of an alternative of the subset, together with the fewest other such alternatives that make its nonterminals productive. An alternative that is a single unproductive nonterminal is instead listed once for each alternative of that nonterminal, so `conditional-expr` gives a line for `?:` and one for the ternary. Each line is ids, then `:` and the text of each alternative:
  ```
  inferable-type-descriptor/2: "var"
  expr-only/25 conditional-expr/1 ternary-conditional-expr/1: conditional-expr; ternary-conditional-expr; expression "?" expression ":" expression
  ```
* `grammar unlock SUBSET SPEC TESTS FEATURES DIR PROFILE...` reports, for each `PROFILE` (the output of `profile SPEC` for a corpus), the tests in `SUBSET` (by `classify`) and those that the alternatives listed in `FEATURES` unlock: tests outside `SUBSET` whose profile has an alternative of `FEATURES`, and otherwise only alternatives of the subset (as for `frontier`, with `TESTS`). Each line of `FEATURES` is ids, optionally followed by `:` and a description, as in the output of `frontier`. Counts are of cases and of distinct files. It writes each unlocked test, and each test outside the subset that uses only its alternatives, to `DIR`, named after its profile and numbered, as nBallerina would compile it: a conformance case gets `main` for `init`, and imports `ballerina/io` if it uses it. A profile is a set of alternatives without their context, so the counts of unlocked tests are upper bounds, as the report says. An alternative of the subset counts wherever the spec shares it: `int:abs(x)` uses the same alternatives as the subset's type `int:Signed32`, so a test outside the subset can use only alternatives of the subset; such tests are counted by the first token that `classify` cannot match, and are never unlocked. An optional part that a test omits has no id, so a restriction that requires it, such as `public` on the members of an object type, is not seen.
* `grammar generate SUBSET SUPERSET SEED COUNT DIR FILE...` writes to `DIR` COUNT programs made by mutating the `FILE`s that are in `SUBSET`, for [differential testing](../extra/difftest/README.md). A mutation replaces the text of one node of the Earley parse tree of a file by another sentence of its nonterminal. Programs alternate between ones in `SUBSET` and ones just outside it. For a program in the subset, the sentence is the text of another node of the file with that nonterminal, or is built from another alternative of the nonterminal in `SUBSET`; for a program outside, it is built from an alternative of the nonterminal in `SUPERSET` whose sentence the nonterminal in `SUBSET` does not match. A sentence is built by filling each nonterminal of the alternative with the text of a node of the file with that nonterminal, preferring a child of the replaced node, and otherwise with a random expansion of bounded depth; so most programs stay well-typed, which sentences of the grammar alone seldom are. Each program is named with its number and `in` or `out`, and ends with a comment saying which mutation made it. The same SEED and files give the same programs.
* `grammar transform GRAMMAR NAMES DIR FILE...` applies transforms to programs, for the guided testing in [extra/difftest](../extra/difftest/README.md), which describes them. `NAMES` is the names of transforms separated by `+`, applied in turn; each rewrites the first node, in preorder, of the parse tree for `GRAMMAR` that it applies to. For each `FILE` to which they all apply, the result is written to a file of the same name in `DIR`. The transforms are written against the nonterminals of the current subset, so `GRAMMAR` is normally that. It prints what the transforms together preserve of whether a program is accepted: `->` if the result is accepted when the original is, `<-` for the converse, `none` otherwise.
* `grammar spec SPEC_HTML` prints the grammar of the spec.

`make frontier` in `extra/grammar` prints the frontier of the current subset, using the profiles of its valid tests.

`make -j unlock FEATURES=... NUTCRACKER_CORPUS=...` runs `unlock` for the conformance tests and the programs in Nutcracker's corpus (its `corpus/bal` directory), then compiles the tests it wrote with nBallerina, and counts the kinds of the first error, with the id of an unimplemented error, such as `unimplemented error[method-call]`. The profiles of the corpora take a few minutes, and are kept.

`make test` in `extra/grammar` lints the current subset and type subset grammars, checks that the previous subset is included in the current one, and checks that each valid test of a subset (`*-v.bal` in `compiler/testSuite/NN-*`) is in the current subset. `make check-spec` checks the current subset against the spec; it is not part of `make test`, since it fails and most of its counterexamples are not errors: a nonterminal of a subset grammar can have the same name as one in the spec but a different meaning (the subset's `additive-expr` includes `multiplicative-expr`, as precedence is explicit), and a subset grammar can be looser than the spec's where a semantic restriction applies (such as `const-expr`). The previous subset's grammar, written before this notation, is converted by a `sed` script.

Consecutive lines whose first character other than white space is `#` are one token, which `DocumentationString` matches. A backtick string is split as `BacktickString` defines it: a token for each character, except for a run of `$`, and the tokens of the expression of each interpolation. The tokens are approximated: a multi-character terminal such as `>>` matches consecutive punctuation characters without white space between them, which also allows `map<map<int>>`; `NoSpaceColon` does not check for white space.
