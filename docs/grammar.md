# Grammar notation

The grammars of the current [subset](subset15.md) and of the [type subset](type-subset.md) are machine-readable: they use the notation of the [Ballerina language spec](https://ballerina.io/spec/lang/2024R1/#notation), written as plain text. The grammars of tagged subsets are left as they were written.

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

As in the spec, the `rhs` of a symbol that starts with a lower-case letter implicitly allows white space and comments between its terminals and nonterminals. A *lexical* nonterminal, one that starts with an upper-case letter or that is defined only in terms of lexical nonterminals and characters (such as `identifier` and `int-literal`), matches a single token, unless it refers to a nonterminal that is not lexical: `BacktickString` refers to `interpolation`, which has an `expression`, so a template is several tokens. A *reserved keyword* is a word used as a terminal in a production that is not lexical, and never with `NR`; it is not an `identifier`, nor matched by a lexical nonterminal that refers to `identifier`. Another lexical nonterminal can match it: `int` is a `RestrictedIdentifier`, so `import ballerina/lang.int;` is an `import-decl`, and `import ballerina/lang.'int;` is not, since the name of a module has no escapes ([ballerina-spec#791](https://github.com/ballerina-platform/ballerina-spec/issues/791#issuecomment-918795694)). (The spec has `"join"NR` in `join-clause`, but plain `"join"` in `special-method-name`; `join` is not reserved since 2023R1.)

In a document, the grammar is the content of the code blocks fenced with ` ```grammar `. For example:

```grammar
array-type-desc := array-member-type-desc array-dimension+
array-dimension := "[" [ array-length ] "]"
array-member-type-desc := type-desc but not array-type-desc
array-length := int-literal | const-reference-expr
```

A grammar can be layered on others: a nonterminal that it references but does not define is taken from the grammars below it. A subset grammar is layered on the spec grammar, which is how it gets `identifier`, `int-literal`, `string-literal` and the like; the type subset grammar is layered on the current subset grammar.
