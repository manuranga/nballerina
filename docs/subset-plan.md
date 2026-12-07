# Subset plan

This is the plan for growing nBallerina from [subset 15](subset15.md) to the whole of Ballerina [2024R1](https://ballerina.io/spec/lang/2024R1/): the features that are missing, what each requires, what it is worth and what it costs, and the changes to the spec that come with each. It proposes the next step of each of three chains of work, and is redone at every subset tag. It is accurate as of subset 15, before its tag; the numbers were computed at the commits given in [Measurements](#measurements). Tracking issue [#31](https://github.com/manuranga/nballerina/issues/31).

## Method

A *feature* is one feature of the spec at one level of restriction, together with what it *forces in*: the nonterminals its grammar refers to; for a new kind of value, its representation, type test, equality and conversion to a string; the langlib functions whose signatures use it; support in the runtime; and the changes to the spec that it touches (see [Spec changes](#spec-changes)). Features that only make sense together, such as `start`, `wait` and futures, are one feature.

A feature *requires* another when it cannot be implemented and tested without it. A *subset* is a set of features that has the requirements of each of its members, and each new subset adds one feature, which names it. So the plan is the partial order of features, and the order of subsets is decided a step at a time. A feature can start restricted and be lifted by a later one: match patterns bind only a variable until binding patterns arrive, and then take them on.

A subset is a consistent language:

* its grammar is included in the spec's and includes the previous subset's, and a restriction that can be stated in the grammar is;
* any other restriction is a function of static types, so that a violation is rejected at compile time;
* every type in it supports every operation that its grammar allows on the type, unless a restriction says otherwise;
* every function of `lang.T` whose signature fits the subset is in it, except for those it lists;
* a program of the previous subset keeps its meaning.

Here "the spec" is 2024R1 as amended by the changes that the subsets implement ahead of it ([correctness.md](correctness.md)).

The *candidates* for the next subset come from `grammar frontier` (see [grammar.md](grammar.md)): the alternatives of the spec grammar that the subset does not use, in a production that it does. A feature is identified by the ids of its alternatives. A restriction of the subset that is not syntactic, such as which langlib functions can be called, also gives a candidate; the grammar does not show these, and they are marked † below.

The *value* of a feature is the share of files that it reaches in each of three kinds of corpus, weighted:

* half for nBallerina's own sources: the compiler, the tools in `extra/` and `conformance/transform.bal`, without tests. These are the programs that nBallerina should come to compile first.
* a fifth for the spec's conformance tests, where a file holds many cases about one construct; three of its 88 files are empty, so the share is of 85;
* three tenths, shared equally, for six corpora of applications: five public repositories of WSO2, and private repositories, of which only aggregate counts are given.

In nBallerina's sources and the applications, a feature reaches a file that uses it, from the file's profile: the set of alternatives it uses. In the conformance tests, it reaches a file that it *unlocks*: a case outside the subset that uses an alternative of the feature, and otherwise only alternatives of the subset, from `grammar unlock`. Files are counted rather than cases, since a construct repeated in a hundred cases of one file is one thing gained. The conformance tests stay the check of correctness, whatever their weight. The corpus of [Nutcracker](https://github.com/ballerina-nutcracker/ballerina), an interpreter of Ballerina, is not scored: it tests what Nutcracker has built, so a feature it lacks has no tests there. Its unlocked files are shown, since they are programs that can be run against nBallerina.

The *effort* of a feature is the net lines it adds to the compiler and runtime, in buckets: S up to 300, M up to 1000, L up to 3000. A feature over L is split. For scale, most earlier subsets added between 1300 and 2600 net lines each, for several features; compound assignment took about 125, and `match` with constant patterns about 850.

The *score* of a feature is its value, in percent, divided by the limit of its bucket in hundreds of lines (3, 10 or 30). Requirements, gates of the runtime and size come first; the score ranks what is left. A pair of features is scored in the same way, as one set of alternatives, which looks two steps ahead. The inputs are rough, so small differences in score mean nothing, and no optimiser is used.

The plan is a rolling wave. Work proceeds in *chains*, sequences of steps that touch different parts of the compiler, so that they can be done in parallel. The next step of each chain is committed. A step is one feature, or several small features of one chain whose total effort is within S. The *frontier*, the features whose requirements are all done, is scored. Features one requirement *beyond* the frontier are listed, and the rest are grouped into *epochs*. Each step that is merged is tagged with the next subset number, after verifying it again on top of the latest tag: joining two chains can need work that neither had. Garbage collection and strands are a chain in the runtime, outside the subset numbers; they gate the features that need them.

Programs that nBallerina should come to compile are *pull targets*: tools of this repository, the compiler itself, and an HTTP service. A target only breaks ties until it is about two steps away.

## Measurements

| Corpus | Source | Weight | Files | Profiled | In the subset 15 grammar |
|---|---|---|---|---|---|
| Conformance | [ballerina-spec](https://github.com/ballerina-platform/ballerina-spec) `conformance/lang` at `v2024R1` (`e670aaf5`) | 20% | 4482 cases in 85 files | 4430 cases | 2134 cases in 66 files |
| Nutcracker | [ballerina-nutcracker/ballerina](https://github.com/ballerina-nutcracker/ballerina) `corpus/bal` at `7962b21b` | not scored | 3438 | 3314 | 1694 |
| nBallerina | this repository | 50% | 111 | 110 | 4 |
| integration-control-plane | [wso2/integration-control-plane](https://github.com/wso2/integration-control-plane) `icp_server` at `496eb741` | 5% | 61 | 60 | 0 |
| people-ops-suite | [wso2/people-ops-suite](https://github.com/wso2/people-ops-suite) at `0db4577` | 5% | 105 | 98 | 2 |
| open-healthcare-prebuilt-services | [wso2/open-healthcare-prebuilt-services](https://github.com/wso2/open-healthcare-prebuilt-services) at `65a000e` | 5% | 299 | 293 | 3 |
| product-integrator-websubhub | [wso2/product-integrator-websubhub](https://github.com/wso2/product-integrator-websubhub) at `11df918` | 5% | 56 | 56 | 3 |
| integration-samples | [wso2/integration-samples](https://github.com/wso2/integration-samples) at `7fb1c9d` | 5% | 1053 | 1021 | 34 |
| private | 32 private repositories | 5% | 2224 | 2123 | 75 |

nBallerina was at `bb4253cb`, main at `4506f3be` with the change to `extra/grammar/Makefile` that precedes this document, built with jBallerina 2201.14.2. The applications are their sources without tests, with a file whose content repeats an earlier one's left out. In the copies of nBallerina's sources and the applications that were profiled, `key` used as an identifier was renamed, since the grammar tool then reserved it as the spec does; subset 15 now implements the change that unreserves it. `compiler/testJsonTypes.bal` is left out of nBallerina's sources, since it is to move out of the compiler's package.

The counts of unlocked tests are upper bounds. The profile of a file is the set of alternatives it uses, without their context, so an alternative of the subset counts wherever the spec shares it, and an optional part that a file omits is not seen. A test that is unlocked can also break a restriction that is not syntactic, such as calling a langlib function that subset 15 lacks.

For the features marked †, which have no alternatives of their own, the counts are:

* in the conformance tests, for `toString` and `toBalString` and for member access on strings, the cases that the subset grammar matches and the [manifest](../conformance/manifest.txt) excludes for that restriction; for langlib-qualified names, the cases that use only alternatives of the subset and that the subset grammar stops matching at such a name;
* in nBallerina's sources and the applications, the files whose text has the construct: a call of `toString` or `toBalString` by method, a name qualified by a langlib module, a `foreach` that is not over a range. Member access on strings needs types, and is not counted there.

`main` with parameters and packages, which are not features of the grammar of a file, are counted the same way: a `main` with a parameter, and an import of a module of the same package or of an organization other than `ballerina` and `ballerinax`, whose modules are the library.

nBallerina's first error on an unlocked test is a syntax error unless the notes say otherwise. Another kind of error means that the front end already parses the feature.

## Features

`grammar frontier` gives 153 candidates for subset 15. Each is in one of the rows below, with the alternatives that come with it. Requires, effort and the counts are explained above; the applications column is the mean of the six shares. A count with `+` is what the feature adds to its requirements, measured as one set with them.

| Feature | Alternative IDs | Requires | Status | Effort | Conformance cases (files) | nBallerina files | Applications | Nutcracker files | Forces in | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| `foreach` over `..<` |  |  | done (3) |  |  |  |  |  |  |  |
| Method-call syntax for langlib functions |  |  | done (3) |  |  |  |  |  |  |  |
| `string` |  |  | done (4) |  |  |  |  |  |  |  |
| `match` with constant patterns |  |  | done (5) |  |  |  |  |  |  |  |
| `error`, `check` |  |  | done (7) |  |  |  |  |  |  |  |
| Record types |  |  | done (9, 12) |  |  |  |  |  |  |  |
| Singleton types, `byte` |  |  | done (13) |  |  |  |  |  |  |  |
| Function values and closures |  |  | done (15) |  |  |  |  |  |  |  |
| Object type descriptors |  |  | done (15) |  |  |  |  |  |  |  |
| `var` | `inferable-type-descriptor/2` |  | next | S | 122 (45) | 72 | 16% | 15 | broad type of the initializer for a variable that is not `final`; `var` in the `foreach` over a range | in every position of `typed-binding-pattern` that the subset has: now local declarations and `foreach` |
| Conditional expressions: `c ? a : b`, `a ?: b` | `expr-only/25 conditional-expr/1 ternary-conditional-expr/1`; `conditional-expr/2 nil-conditional-expr/1`; `const-expr/13` |  | frontier | S | 42 (30) | 75 | 28% | 16 | narrowing in each branch; evaluation in a `const-expr`; `?` and `:` are ambiguous with optional types and qualified names ([upstream #613](https://github.com/ballerina-platform/nballerina/issues/613)) |  |
| Unary `+` | `unary-numeric-expr/1` |  | next | S | 112 (32) | 0 | 0% | 4 | evaluation in a `const-expr` |  |
| Inclusive range `...` in `foreach` | `range-expr/1` | `foreach` over `..<` | next | S | 123 (3) | 5 | 1% | 0 |  | as the range of a `foreach` only, like `..<`; 256 more cases in the same files use a range as a value (Objects II) |
| `let` expressions | `expr-only/16 let-expr/1 let-var-decl/1` |  | frontier | S | 41 (23) | 1 | 0% | 0 | scope of the declared variables, including capture by closures |  |
| String templates | `expr-only/2 template-expr/1 string-template-expr/1` | `string` | frontier | S | 15 (9) | 44 | 35% | 10 | scanning of backtick strings with interpolations, which the other templates share; ToString as a function that returns a string, which `toString` shares; evaluation in a `const-expr` | 8 of the 14 conformance cases also call other langlib functions |
| Byte array literals `base16`, `base64` | `literal/5` | Singleton types, `byte` | frontier | S | 38 (5) | 0 | 0% | 0 |  | profiled as `template-expr/3 tagged-data-template-expr/1 data-tag/1`, which a regular expression template shares; no corpus test has one of those |
| Constructor shorthands: spread `...x`, computed key `[k]: v`, `{x}` | `spread-list-member/1 spread/1`; `field/2 computed-name-field/1 field-name-expr/1`; `field/3 spread-field/1`; `specific-field/2` |  | frontier | S | 14 (1) | 71 | 17% | 18 |  |  |
| Expression-bodied and inferred anonymous functions | `function-defn-body/2 expr-function-body/1`; `explicit-anonymous-function-expr/1/5/2`; `anonymous-function-expr/2 infer-anonymous-function-expr/1 infer-param-list/1` | Function values and closures | frontier | S | 2 (2) | 30 | 14% | 10 | parameter types inferred from the contextually expected function type | an expression body also for anonymous functions; for methods when classes are in |
| Local variable without initializer | `local-var-decl-stmt/2 local-no-init-var-decl-stmt/1` |  | frontier | S | 1 (1) | 43 | 11% | 20 | definite assignment analysis | module variables without initializer and fields without initializer need the same analysis |
| Named arguments | `other-args/1 named-args/1 named-arg/1 arg-name/1` |  | frontier | S | 0 (0) | 22 | 34% | 14 |  | in every `arg-list` the subset has: now function calls and langlib method calls; `new` when classes are in; first error other than syntax: unimplemented[module] 3 |
| Rest arguments `f(...xs)` | `rest-arg/1 spread/1` |  | frontier | S | 0 (0) | 43 | 9% | 0 |  | no test is unlocked by it alone; shares `spread` with the constructor shorthands |
| Default parameter values | `param-list/2 defaultable-params/1 defaultable-param/1 defaultable-param/1/5/1 default-expression/1`; `param-list/1/2/1` | Function values and closures | frontier | M | 1 (1) | 31 | 17% | 13 | a closure for each default in the function's type descriptor, so calls through function values work | in every `function-signature` the subset has: function definitions, anonymous functions, function types and the methods of object types; at the low end of M after defaults of record fields, which need the same closures |
| List and mapping binding patterns | `binding-pattern/3 list-binding-pattern/1 list-member-binding-patterns/1`; `binding-pattern/4 mapping-binding-pattern/1 field-binding-patterns/2`; `binding-pattern-not-variable-reference/2, /3` |  | frontier | M | 0 (0) | 64 | 20% | 1 | destructuring assignment; rest bindings, which construct a new list or mapping | nearly always written with `var`; in every position of `typed-binding-pattern` that the subset has; shares the walk of a list or mapping with match patterns |
| Match patterns: `var x`, list, mapping; match guard | `match-pattern/1`; `match-pattern/4 list-match-pattern/1 list-member-match-patterns/1`; `match-pattern/5 mapping-match-pattern/1 field-match-patterns/2`; `match-clause/1/2/1 match-guard/1 match-guard-expr/1` | `match` with constant patterns | frontier | M | 1 (1) | 17 | 1% | 13 | a BIR instruction for matching, and narrowing by pattern | the binding pattern of `var` is a variable or `_` until list and mapping binding patterns, which then extend to it |
| Failure handling: `do`, `on fail`, `fail` | `regular-compound-stmt/1 do-stmt/1`; `statement/13 stmt-with-on-fail/1 on-fail-clause/1`; `statement/14 fail-stmt/1` | `error`, `check` | frontier | M | 0 (0) | 0 | 11% | 0 | `check` transfers control to the enclosing `on fail` | no corpus test uses it |
| `lock` statement | `regular-compound-stmt/5 lock-stmt/1` |  | frontier | S | 0 (0) | 3 | 7% | 1 |  | a plain block until there are strands; 90 Nutcracker files use it with other features |
| Documentation strings | `metadata/1/1/1` |  | frontier | S | 0 (0) | 5 | 43% | 2 |  | parsed and ignored |
| Module variables with initializer | `other-decl/6 module-var-decl/1 module-init-var-decl/1 module-init-var-quals/1 module-var-init/1` |  | next | M | 59 (34) | 49 | 48% | 42 | module initialization, in dependency order, and the `init` function ([upstream #512](https://github.com/ballerina-platform/nballerina/issues/512)); `final` | no `isolated` or `configurable`; a module variable is not narrowed; with `var` when both are in; the model for the fields of a class: state, initializers, `init` |
| Parameters of `main` | none |  | frontier | M |  | 6 | 0% |  | conversion of the command-line arguments to the parameter types; options from an included record parameter, when those are in | a restriction in the grammar of subset 15 with no alternative of its own; not measured; every pull target has them |
| Packages: imports by organization, modules of a package | none |  | frontier | M |  | 53 | 35% |  | resolution of a module from its organization and name; initialization of imported modules in order | subset 15 imports only `ballerina/io` and `root.X`; not measured; every pull target but the two smallest tools needs it |
| `enum` declarations | `other-decl/8 module-enum-decl/1 enum-member/1` | Singleton types, `byte` | frontier | S | 0 (0) | 4 | 5% | 5 |  | sugar for constants and a union ([upstream #854](https://github.com/ballerina-platform/nballerina/issues/854)) |
| Classes and `new` | `other-decl/5 module-class-defn/1 class-type-quals/1`; `expr-only/5 new-expr/1 explicit-new-expr/1 class-descriptor/1`; `new-expr/2 implicit-new-expr/1` | Object type descriptors | frontier | L; M after object constructors | 35 (24) | 30 | 35% | 79 | object values: representation, type test, `===`, ToString; construction over several BIR instructions; fields, methods, `self`, `init`; definite assignment of fields in `init`; method calls and field access on objects; `private` | no qualifiers, inclusion, remote or resource methods; includes the method name `join` (`special-method-name/2`); M after object constructors; the arguments of `new` bind as in a function call |
| Object constructor expressions | `expr-only/4 object-constructor-expr/1 object-constructor-block/1` | Object type descriptors | frontier | L; S after classes | 4 (3) | 0 | 9% | 0 | object values, as for classes, with construction over several BIR instructions | S once classes are in; 76 conformance cases use it, nearly all with other features |
| Object type inclusion | `object-member-descriptor/5 object-type-inclusion/1` | Object type descriptors | frontier | S | 0 (0) | 16 | 7% | 8 |  | in object type descriptors; in classes when both are in |
| `isolated` functions | `function-quals/2/1/1 isolated-qual/1`; `function-type-descriptor/2/1/1 isolated-qual/1` |  | frontier | M | 2 (1) | 6 | 46% | 8 | the rules for the body of an isolated function; isolated function types; the isolated bit of every langlib function in the subset | 310 conformance cases use it, 256 of them in the type of a range value; isolated objects and variables wait for classes, module variables and `lock` |
| `readonly` and immutable values | `other-type-descriptor/5 readonly-type-descriptor/1`; `individual-field-descriptor/1/2/1`; `specific-field/1/1/1` |  | frontier | L | 24 (6) | 64 | 14% | 44 | immutable lists and mappings: construction, ImmutableClone, `cloneReadOnly`, `isReadOnly`; read-only fields | the type checker already has it; first error other than syntax: unimplemented[builtin-type] 17, unimplemented[readonly-field] 15, semantic 1 |
| Optional fields and `?.` | `individual-field-descriptor/1/5/1`; `expr-only/8 optional-field-access-expr/1` | Record types | frontier | M | 12 (11) | 8 | 18% | 26 | records without a value for a field, in the runtime ([upstream #1189](https://github.com/ballerina-platform/nballerina/issues/1189)) | the type checker already has optional fields; first error other than syntax: unimplemented[optional-field] 25 |
| Default values of record fields | `individual-field-descriptor/1/5/2 default-expression/1` | Record types, Function values and closures | frontier | M | 2 (1) | 34 | 10% | 20 | a closure for each default in the record's type descriptor, called by the mapping constructor | at the low end of M after default parameters, which need the same closures |
| Record type inclusion | `field-descriptor/2 record-type-inclusion/1` | Record types | frontier | S | 0 (0) | 15 | 5% | 12 |  |  |
| `never` | `other-type-descriptor/4 never-type-descriptor/1` |  | frontier | S | 4 (2) | 0 | 0% | 9 | functions that do not return; fields that cannot be present; reachability after a call that does not return | first error other than syntax: unimplemented[builtin-type] 12 |
| `panic` as an expression | none | `never` | beyond | S |  |  |  |  |  | a change to the spec, so no test has it; mostly useful with `?:` |
| `json` | `other-type-descriptor/11 json-type-descriptor/1` |  | frontier | S | 8 (4) | 1 | 17% | 4 | lax static typing, or a restriction that excludes it | first error other than syntax: unimplemented[builtin-type] 5 |
| Inferred array length `T[*]` | `inferable-array-length/2 inferred-array-length/1` |  | frontier | S | 2 (1) | 0 | 0% | 1 |  |  |
| `typedesc` and `typeof` | `behavioral-type-descriptor/5 typedesc-type-descriptor/1`; `expr-only/17 typeof-expr/1` |  | frontier | M | 7 (7) | 0 | 1% | 0 | typedesc values; a type name as an expression ([#77](https://github.com/manuranga/nballerina/issues/77)) |  |
| Distinct error types | `other-type-descriptor/6 distinct-type-descriptor/1` | `error`, `check` | frontier | M | 0 (0) | 3 | 2% | 2 | type-ids in error values and in type tests | distinct object types come with Objects II and reuse the type-ids |
| `toString` and `toBalString` | none | Method-call syntax for langlib functions | next | M | 269 (25) † | 26 † | 19% † | 1 † | ToString in both styles as a function that returns a string, for every basic type in the subset | cases that the subset grammar matches and the manifest excludes for these functions |
| Langlib-qualified names and lang.int: `int:abs(x)`, `int:MAX_VALUE` | `predeclared-prefix/1 .. /15`; `type-reference/2` | Method-call syntax for langlib functions | frontier | M | 346 (31) † | 38 † | 14% † | 9 † | the lang.int functions and constants; then, module by module, the functions whose signatures fit the subset; langlib type parameters ([spec 11.1](https://ballerina.io/spec/lang/2024R1/#section_11.1)) when lang.array comes | cases that use only alternatives of the subset: the spec shares `int:` with `int:Signed32` |
| Member access on strings `s[i]` | none | `string` | frontier | S | 44 (2) † |  |  | 3 † |  | [upstream #143](https://github.com/ballerina-platform/nballerina/issues/143) |
| `foreach` over lists, mappings and strings | none | `foreach` over `..<` | frontier | M | 0 (0) † | 62 † | 25% † | 30 † | iteration of each basic type; a typed binding pattern in `foreach` | files that use only alternatives of the subset and fail at the `foreach` |
| Module variables without initializer; `import m as _` | `module-var-decl/2 module-no-init-var-decl/1`; `import-prefix/2` | Module variables with initializer | beyond | S | +0 (0) | 1 | 4% | +21 | definite assignment in `init` | S after local variables without initializer, which bring the analysis; otherwise M |
| Included record parameters | `param-list/3 included-record-params/1 included-record-param/1`; `param-list/1/3/1` | Named arguments | beyond | S | +0 (0) | 5 | 1% | +6 |  | first error other than syntax: unimplemented[module] 3 |
| Constants of list and mapping types | `const-expr/3` | `readonly` and immutable values | beyond | S | +0 (0) | 0 | 0% | +0 |  | the subset grammar already matches a constructor in a `const-expr`: 5 Nutcracker files that it matches fail with `expression is not constant`; first error other than syntax: unimplemented[builtin-type] 17, unimplemented[readonly-field] 15, semantic 1 |
| Error detail, cause and type: `error<T>`, `error E(m, c, f = v)` | `error-type-descriptor/1/2/1`; `error-constructor-expr/1/2/1 error-type-reference/1`; `error-arg-list/1/2/1`; `error-arg-list/1/3/1 named-arg/1 arg-name/1`; `binding-pattern/5 error-binding-pattern/1`; `match-pattern/6 error-match-pattern/1` | `error`, `check`, `readonly` and immutable values | beyond | M | +13 (1) | 5 | 11% | +5 | `error:detail`, `error:cause`; error binding and match patterns | first error other than syntax: unimplemented[builtin-type] 17, unimplemented[readonly-field] 15, semantic 1 |
| Tables | `structured-type-descriptor/3 table-type-descriptor/1 row-type-parameter/1`; `structural-constructor-expr/2 table-constructor-expr/1`; `member-access-expr/1/3/2 multi-key-expression/1` | `readonly` and immutable values | beyond | L | +62 (15) | 14 | 0% | +0 | a new basic type: representation, keys, member access, iteration, equality | lang.table is left to the Library chain, and tables in queries to Query II; first error other than syntax: unimplemented[builtin-type] 17, unimplemented[readonly-field] 15, semantic 1 |
| Query expressions | `expression/5 query-expr/1 query-select-expr/1 query-pipeline/1 from-clause/1 select-clause/1` | `foreach` over lists, mappings and strings | beyond | L | +13 (8) | 52 | 11% | +82 | frames and closures for the clauses | `from`, `where`, `let` and `select`, constructing a list or a string; the rest is Query II; measured with every clause, and with `var`, which most of the files also use |
| `trap` | `expression/4 trap-expr/1`; `action-or-expr/5 trap-action-or-expr/1` | Panic unwinding | beyond | S | 5 (5) | 1 | 1% | 6 |  | S after unwinding |
| Panic unwinding |  |  | runtime | L |  |  |  |  |  | a panic now ends the program |
| Garbage collection |  |  | runtime | L |  |  |  |  |  | the design is chosen when the work starts; the order planned upstream was precise roots, then a simple collector |
| Strands |  |  | runtime | L |  |  |  |  |  | BIR for strands first |
| Objects II: distinct, read-only and isolated objects; iterable objects and range values; raw templates | `expr-only/2 template-expr/4`; `class-type-quals/1/1/1 .. /3` | Classes and `new`, Object type inclusion, Distinct error types, `readonly` and immutable values, `isolated` functions, `foreach` over lists, mappings and strings | epoch |  | +0 (0) | 14 | 9% | +0 |  | counts are for raw templates only; 256 conformance cases use a range as a value, which needs all of it; first error other than syntax: unimplemented[builtin-type] 17, unimplemented[readonly-field] 15, semantic 1 |
| Query II: `join`, `order by`, `group by`, `collect`, `limit`, `on conflict`; query actions; streams | `intermediate-clause/4 .. /7`; `action/8 query-action/1`; `behavioral-type-descriptor/7 stream-type-descriptor/1` | Query expressions, Tables, Classes and `new` | epoch |  | +0 (0) | 0 | 6% | +13 |  | counts are for streams only; first error other than syntax: unimplemented[module] 1 |
| Typedesc II: annotations, dependently-typed functions | `other-decl/10 annotation-decl/1`; `annots/1`; `expr-only/10 annot-access-expr/1`; `defaultable-param/1/5/2 inferred-typedesc-default/1` | `typedesc` and `typeof`, Constants of list and mapping types, Default parameter values | epoch |  | +0 (0) | 61 | 25% | +23 |  | first error other than syntax: unimplemented[builtin-type] 17, unimplemented[readonly-field] 15, semantic 1 |
| Concurrency: `start`, `wait`, futures, named workers, message passing, `fork` | `action-or-expr/2 action/1 start-action/1`; `action/2 wait-action/1`; `block-function-body/1/2/1 named-worker-decl/1`; `statement/18 fork-stmt/1` | Strands | epoch |  | 0 (0) | 2 | 3% | 64 |  | first error other than syntax: unimplemented[module] 1 |
| Network: client and service objects, remote and resource methods, listeners, services | `other-decl/1 listener-decl/1`; `other-decl/2 service-decl/1`; `object-member/3, /4`; `action/6, /7` | Classes and `new`, Object constructor expressions, Module variables with initializer | epoch |  | +1 (1) | 0 | 35% | +37 |  | measured with classes, object constructors and module variables |
| Transactions and `retry` | `regular-compound-stmt/6 .. /8`; `action/9 commit-action/1`; `statement/15 rollback-stmt/1`; `expr-only/27 transactional-expr/1` | Failure handling, Classes and `new` | epoch |  | 22 (4) | 0 | 3% | 0 |  |  |
| XML | `sequence-type-descriptor/2 xml-type-descriptor/1`; `template-expr/2 xml-template-expr/1`; `expr-only/9`; `expr-only/26`; `statement/3`; `other-decl/9` |  | parked |  | 74 (8) | 0 | 1% | 50 |  | several steps of L; the details of an XML literal, such as the form of its white space, need not be kept; first error other than syntax: unimplemented[builtin-type] 3 |
| Regular expressions | `template-expr/3 tagged-data-template-expr/1 data-tag/1` |  | parked |  |  | 19 | 8% |  |  | a preview feature of the spec; no conformance test has one; they stay parked, and `extra/grammar` and `conformance/transform.bal`, which use them, are to be rewritten without them |
| `external` functions, `handle`, `configurable` | `function-defn-body/3 external-function-body/1`; `behavioral-type-descriptor/6 handle-type-descriptor/1` |  | parked |  | 2 (2) | 2 | 18% | 2 |  | need a design for native code; the HTTP target will need it |

Status is one of:

* *done*, with the subset; only done features that another feature requires are listed;
* *next*: the committed next step of a chain;
* *frontier*: everything it requires is done;
* *beyond*: it requires a feature of the frontier, or a step of the runtime chain;
* *epoch*: further away, grouped;
* *parked*, with the reason in the notes;
* *runtime*: a step of the runtime chain.

## Dependencies

An arrow points from a feature to one that requires it. Grey is done, green next, yellow the frontier, blue beyond, purple an epoch, orange the runtime chain, and dashed parked.

```mermaid
flowchart LR
  n_d_foreach["foreach over ..<"]:::done
  n_d_langlib["Method-call syntax for langlib functions"]:::done
  n_d_string["string"]:::done
  n_d_match["match with constant patterns"]:::done
  n_d_error["error, check"]:::done
  n_d_record["Record types"]:::done
  n_d_singleton["Singleton types, byte"]:::done
  n_d_fn["Function values and closures"]:::done
  n_d_objtype["Object type descriptors"]:::done
  n_var["var (S)"]:::next
  n_conditional["Conditional expressions (S)"]:::frontier
  n_unary_plus["Unary + (S)"]:::next
  n_range["Inclusive range ... in foreach (S)"]:::next
  n_let["let expressions (S)"]:::frontier
  n_string_template["String templates (S)"]:::frontier
  n_byte_array_literal["Byte array literals base16, base64 (S)"]:::frontier
  n_ctor_shorthands["Constructor shorthands (S)"]:::frontier
  n_function_shorthands["Expression-bodied and inferred anonymous functions (S)"]:::frontier
  n_local_no_init["Local variable without initializer (S)"]:::frontier
  n_named_args["Named arguments (S)"]:::frontier
  n_rest_args["Rest arguments f(...xs) (S)"]:::frontier
  n_default_params["Default parameter values (M)"]:::frontier
  n_binding_patterns["List and mapping binding patterns (M)"]:::frontier
  n_match["Match patterns (M)"]:::frontier
  n_on_fail["Failure handling (M)"]:::frontier
  n_lock["lock statement (S)"]:::frontier
  n_doc["Documentation strings (S)"]:::frontier
  n_module_var["Module variables with initializer (M)"]:::next
  n_main_params["Parameters of main (M)"]:::frontier
  n_packages["Packages (M)"]:::frontier
  n_enum["enum declarations (S)"]:::frontier
  n_class["Classes and new (L)"]:::frontier
  n_object_ctor["Object constructor expressions (L)"]:::frontier
  n_object_inclusion["Object type inclusion (S)"]:::frontier
  n_isolated["isolated functions (M)"]:::frontier
  n_readonly["readonly and immutable values (L)"]:::frontier
  n_optional_fields["Optional fields and ?. (M)"]:::frontier
  n_record_default["Default values of record fields (M)"]:::frontier
  n_record_inclusion["Record type inclusion (S)"]:::frontier
  n_never["never (S)"]:::frontier
  n_panic_expr["panic as an expression (S)"]:::beyond
  n_json["json (S)"]:::frontier
  n_inferred_array_length["Inferred array length T[*] (S)"]:::frontier
  n_typedesc["typedesc and typeof (M)"]:::frontier
  n_distinct["Distinct error types (M)"]:::frontier
  n_langlib_print["toString and toBalString (M)"]:::next
  n_langlib_qualified["Langlib-qualified names and lang.int (M)"]:::frontier
  n_string_member_access["Member access on strings s[i] (S)"]:::frontier
  n_foreach_iterable["foreach over lists, mappings and strings (M)"]:::frontier
  n_module_var_no_init["Module variables without initializer; import m as _ (S)"]:::beyond
  n_included_record_params["Included record parameters (S)"]:::beyond
  n_structured_const["Constants of list and mapping types (S)"]:::beyond
  n_error_detail["Error detail, cause and type (M)"]:::beyond
  n_table["Tables (L)"]:::beyond
  n_query["Query expressions (L)"]:::beyond
  n_trap["trap (S)"]:::beyond
  n_r_unwind["Panic unwinding (L)"]:::runtime
  n_r_gc["Garbage collection (L)"]:::runtime
  n_r_strand["Strands (L)"]:::runtime
  n_e_objects["Objects II"]:::epoch
  n_e_query["Query II"]:::epoch
  n_e_meta["Typedesc II"]:::epoch
  n_e_conc["Concurrency"]:::epoch
  n_e_net["Network"]:::epoch
  n_e_trans["Transactions and retry"]:::epoch
  n_e_xml["XML"]:::parked
  n_e_regexp["Regular expressions"]:::parked
  n_e_extern["external functions, handle, configurable"]:::parked
  n_d_foreach --> n_range
  n_d_string --> n_string_template
  n_d_singleton --> n_byte_array_literal
  n_d_fn --> n_function_shorthands
  n_d_fn --> n_default_params
  n_d_match --> n_match
  n_d_error --> n_on_fail
  n_d_singleton --> n_enum
  n_d_objtype --> n_class
  n_d_objtype --> n_object_ctor
  n_d_objtype --> n_object_inclusion
  n_d_record --> n_optional_fields
  n_d_record --> n_record_default
  n_d_fn --> n_record_default
  n_d_record --> n_record_inclusion
  n_never --> n_panic_expr
  n_d_error --> n_distinct
  n_d_langlib --> n_langlib_print
  n_d_langlib --> n_langlib_qualified
  n_d_string --> n_string_member_access
  n_d_foreach --> n_foreach_iterable
  n_module_var --> n_module_var_no_init
  n_named_args --> n_included_record_params
  n_readonly --> n_structured_const
  n_d_error --> n_error_detail
  n_readonly --> n_error_detail
  n_readonly --> n_table
  n_foreach_iterable --> n_query
  n_r_unwind --> n_trap
  n_class --> n_e_objects
  n_object_inclusion --> n_e_objects
  n_distinct --> n_e_objects
  n_readonly --> n_e_objects
  n_isolated --> n_e_objects
  n_foreach_iterable --> n_e_objects
  n_query --> n_e_query
  n_table --> n_e_query
  n_class --> n_e_query
  n_typedesc --> n_e_meta
  n_structured_const --> n_e_meta
  n_default_params --> n_e_meta
  n_r_strand --> n_e_conc
  n_class --> n_e_net
  n_object_ctor --> n_e_net
  n_module_var --> n_e_net
  n_on_fail --> n_e_trans
  n_class --> n_e_trans
  classDef done fill:#e0e0e0,stroke:#9e9e9e,color:#000
  classDef next fill:#a5d6a7,stroke:#2e7d32,color:#000
  classDef frontier fill:#fff9c4,stroke:#f9a825,color:#000
  classDef beyond fill:#bbdefb,stroke:#1565c0,color:#000
  classDef epoch fill:#e1bee7,stroke:#6a1b9a,color:#000
  classDef runtime fill:#ffcc80,stroke:#ef6c00,color:#000
  classDef parked fill:#fafafa,stroke:#bdbdbd,color:#000,stroke-dasharray: 4
```

Each arrow is justified by the spec, an issue or the code:

| Feature | Requires | Why |
|---|---|---|
| Inclusive range `...` in `foreach` | `foreach` over `..<` | the range is part of the `foreach-stmt` of [subset 15](subset15.md); a range elsewhere is an object ([spec 6.26](https://ballerina.io/spec/lang/2024R1/#section_6.26)) |
| String templates | `string` | the result is a string, and an interpolation is converted with ToString ([spec 6.6.1](https://ballerina.io/spec/lang/2024R1/#section_6.6.1)) |
| Byte array literals `base16`, `base64` | Singleton types, `byte` | its type is `byte[N]` ([spec 6.5](https://ballerina.io/spec/lang/2024R1/#section_6.5)) |
| Expression-bodied and inferred anonymous functions | Function values and closures | both are forms of function definition and of `anonymous-function-expr` ([spec 6.18](https://ballerina.io/spec/lang/2024R1/#section_6.18), [spec 7.3.3](https://ballerina.io/spec/lang/2024R1/#section_7.3.3)) |
| Default parameter values | Function values and closures | each default is a closure in the function's type descriptor ([spec 5.5.2](https://ballerina.io/spec/lang/2024R1/#functions)) |
| Match patterns | `match` with constant patterns | [upstream #255](https://github.com/ballerina-platform/nballerina/issues/255) builds on constant patterns |
| Failure handling | `error`, `check` | `on fail` handles the failure of a `check` ([spec 7.23.2](https://ballerina.io/spec/lang/2024R1/#section_7.23.2)) |
| `enum` declarations | Singleton types, `byte` | an enum is shorthand for constants and a union of their singleton types ([spec 8.9](https://ballerina.io/spec/lang/2024R1/#section_8.9), [upstream #854](https://github.com/ballerina-platform/nballerina/issues/854)) |
| Classes and `new` | Object type descriptors | a class is an object type that also constructs objects ([spec 8.6](https://ballerina.io/spec/lang/2024R1/#section_8.6)); no object value exists yet (`SUBSET` comments in `nback/scaffold.bal` and `nback/init.bal`) |
| Object constructor expressions | Object type descriptors | constructs an object of an object type ([spec 6.8.1](https://ballerina.io/spec/lang/2024R1/#section_6.8.1)) |
| Object type inclusion | Object type descriptors | an alternative of `object-member-descriptor` ([spec 5.5.3.8](https://ballerina.io/spec/lang/2024R1/#section_5.5.3.8)) |
| Optional fields and `?.` | Record types | a part of `individual-field-descriptor` ([spec 5.4.2.2](https://ballerina.io/spec/lang/2024R1/#section_5.4.2.2)); rejected as `unimplemented error[optional-field]` in `front/resolveTypes.bal` |
| Default values of record fields | Record types | a part of `individual-field-descriptor` ([spec 5.4.2.2](https://ballerina.io/spec/lang/2024R1/#section_5.4.2.2)) |
| Default values of record fields | Function values and closures | each default is a closure in the record type descriptor ([spec 5.4.2.2](https://ballerina.io/spec/lang/2024R1/#section_5.4.2.2)) |
| Record type inclusion | Record types | an alternative of `field-descriptor` ([spec 5.4.2.2](https://ballerina.io/spec/lang/2024R1/#section_5.4.2.2)) |
| `panic` as an expression | `never` | the expression has type `never` ([spec#857](https://github.com/ballerina-platform/ballerina-spec/issues/857)) |
| Distinct error types | `error`, `check` | only object and error values belong to a distinct type ([spec 5.6.6](https://ballerina.io/spec/lang/2024R1/#distinct_types)); the type-ids of an error come from the contextually expected type of its constructor ([spec 6.17](https://ballerina.io/spec/lang/2024R1/#section_6.17)) |
| `toString` and `toBalString` | Method-call syntax for langlib functions | adds to the functions that [subset 15](subset15.md) allows by method call (the table in `front/lib.bal`) |
| Langlib-qualified names and lang.int | Method-call syntax for langlib functions | the same functions, called by qualified name ([spec 11](https://ballerina.io/spec/lang/2024R1/#lang_library)) |
| Member access on strings `s[i]` | `string` | [upstream #143](https://github.com/ballerina-platform/nballerina/issues/143) depends on the string type |
| `foreach` over lists, mappings and strings | `foreach` over `..<` | lifts the range-only `foreach-stmt` of [subset 15](subset15.md) ([spec 7.21.1](https://ballerina.io/spec/lang/2024R1/#section_7.21.1)) |
| Module variables without initializer; `import m as _` | Module variables with initializer | the variable must be initialized in the module's `init` function ([spec 8.7](https://ballerina.io/spec/lang/2024R1/#section_8.7)) |
| Included record parameters | Named arguments | a named argument gives the value of a field of the included record ([spec 5.5.2](https://ballerina.io/spec/lang/2024R1/#functions), [spec 6.15](https://ballerina.io/spec/lang/2024R1/#function_call)) |
| Constants of list and mapping types | `readonly` and immutable values | a structural constructor in a `const-expr` constructs an immutable value ([spec 6.4](https://ballerina.io/spec/lang/2024R1/#section_6.4)) |
| Error detail, cause and type | `error`, `check` | extends the error constructor and error type ([spec 6.17](https://ballerina.io/spec/lang/2024R1/#section_6.17)) |
| Error detail, cause and type | `readonly` and immutable values | the detail is an immutable mapping, built with ImmutableClone; `error:detail` returns `readonly & T` ([spec 5.5.1](https://ballerina.io/spec/lang/2024R1/#section_5.5.1), [spec 6.17](https://ballerina.io/spec/lang/2024R1/#section_6.17)) |
| Tables | `readonly` and immutable values | the keys of a table are read-only fields of its members ([spec 5.4.3](https://ballerina.io/spec/lang/2024R1/#tables)) |
| Query expressions | `foreach` over lists, mappings and strings | a `from` clause iterates an iterable value ([spec 6.35.1](https://ballerina.io/spec/lang/2024R1/#section_6.35.1)) |
| `trap` | Panic unwinding | `_bal_panic` does not return (`runtime/balrt.h`); [upstream #45](https://github.com/ballerina-platform/nballerina/issues/45) |
| Objects II | Classes and `new` | distinct, read-only and isolated classes ([spec 8.6](https://ballerina.io/spec/lang/2024R1/#section_8.6)); a range and a raw template are objects ([spec 6.26](https://ballerina.io/spec/lang/2024R1/#section_6.26), [spec 6.6.4](https://ballerina.io/spec/lang/2024R1/#section_6.6.4)) |
| Objects II | Object type inclusion | an iterable object includes `object:Iterable` ([spec 5.7.2](https://ballerina.io/spec/lang/2024R1/#section_5.7.2)) |
| Objects II | Distinct error types | `Iterable` and `RawTemplate` are distinct object types ([spec 11.3.10](https://ballerina.io/spec/lang/2024R1/#lang.object)) |
| Objects II | `readonly` and immutable values | a read-only class; the `strings` field of `RawTemplate` is `readonly & string[]` ([spec 5.7.5](https://ballerina.io/spec/lang/2024R1/#section_5.7.5)) |
| Objects II | `isolated` functions | the methods of an isolated object follow the rules for isolated functions ([spec 8.6](https://ballerina.io/spec/lang/2024R1/#section_8.6), [spec 7.3.5](https://ballerina.io/spec/lang/2024R1/#isolated_functions)) |
| Objects II | `foreach` over lists, mappings and strings | `foreach` over an object uses its `iterator` method ([spec 5.7.2](https://ballerina.io/spec/lang/2024R1/#section_5.7.2)) |
| Query II | Query expressions | the remaining clauses of [spec 6.35](https://ballerina.io/spec/lang/2024R1/#section_6.35) |
| Query II | Tables | `table` as a `query-construct-type`; `on conflict` ([spec 6.35.10](https://ballerina.io/spec/lang/2024R1/#section_6.35.10)) |
| Query II | Classes and `new` | a stream is constructed with `new` from a `StreamImplementor` object ([spec 5.5.7](https://ballerina.io/spec/lang/2024R1/#section_5.5.7)) |
| Typedesc II | `typedesc` and `typeof` | `.@` applies to a typedesc ([spec 6.13](https://ballerina.io/spec/lang/2024R1/#section_6.13)); `<>` is the default of a typedesc parameter ([spec 5.5.2](https://ballerina.io/spec/lang/2024R1/#functions)) |
| Typedesc II | Constants of list and mapping types | the value of a `const` annotation is a mapping constructor that is a `const-expr` ([spec 9.1](https://ballerina.io/spec/lang/2024R1/#section_9.1)) |
| Typedesc II | Default parameter values | `inferred-typedesc-default` is an alternative of `defaultable-param` ([spec 5.5.2](https://ballerina.io/spec/lang/2024R1/#functions)) |
| Concurrency | Strands | each is defined in terms of strands ([spec 7.2](https://ballerina.io/spec/lang/2024R1/#section_7.2)); [upstream #926](https://github.com/ballerina-platform/nballerina/issues/926) |
| Network | Classes and `new` | client and service objects are objects with remote and resource methods ([spec 5.5.3.1](https://ballerina.io/spec/lang/2024R1/#section_5.5.3.1)) |
| Network | Object constructor expressions | the body of a `service-decl` is an `object-constructor-block` ([spec 8.3.2](https://ballerina.io/spec/lang/2024R1/#section_8.3.2)) |
| Network | Module variables with initializer | a `listener-decl` declares a variable like a final module variable, initialized during module initialization ([spec 8.3.1](https://ballerina.io/spec/lang/2024R1/#section_8.3.1)) |
| Transactions and `retry` | Failure handling | `retry` and `transaction` act on the failure of their block ([spec 7.23.3](https://ballerina.io/spec/lang/2024R1/#section_7.23.3), [spec 7.24](https://ballerina.io/spec/lang/2024R1/#transactions)) |
| Transactions and `retry` | Classes and `new` | `retry` creates a `RetryManager` object from a class ([spec 7.23.3](https://ballerina.io/spec/lang/2024R1/#section_7.23.3)) |

Some pairs that look dependent are not, and have no arrow:

* An object constructor does not require classes, nor the reverse. Whichever comes first brings object values, and the other is then S.
* `lock` does not require strands: with one strand it is a block ([spec 7.22](https://ballerina.io/spec/lang/2024R1/#lock_statement)). It is not observable until there are strands.
* A distinct error type does not require the extended error constructor: the type-ids of an error come from the contextually expected type.
* Binding patterns and query expressions do not require `var`, though most code writes them with it.
* String templates do not require `toString`; both need the ToString operation as a function that returns a string.

Two gates are judgements about the runtime rather than requirements of the spec, and are not drawn. A program that runs for long, such as a service, needs garbage collection, since the runtime never frees memory (`runtime/alloc.c`). A listener that handles requests concurrently needs strands.

## Shared machinery

Features are also linked by what they share. Neither of two such features requires the other, so there is no arrow, but the link sets effort and order. There are three kinds.

A *family* is a set of features that the spec defines in parallel, by the same rule. The first member to be done pays for the machinery, and the others are cheaper. The families that touch the frontier:

| Family | Members | What they share | Effect on the plan |
|---|---|---|---|
| Module and object | module variables; classes | state with initializers, an `init` that can fail, isolated state under `lock` ([spec 8.2](https://ballerina.io/spec/lang/2024R1/#section_8.2), [6.8.1.5](https://ballerina.io/spec/lang/2024R1/#section_6.8.1.5), [7.22](https://ballerina.io/spec/lang/2024R1/#lock_statement), [8.3.3](https://ballerina.io/spec/lang/2024R1/#section_8.3.3)) | one chain, module variables first: they are the smaller half, and classes then repeat them for each object |
| Declarations without initializer | local variables; module variables; fields of a class | definite assignment: before use, in the module's `init`, in the `init` method ([spec 7.11](https://ballerina.io/spec/lang/2024R1/#section_7.11), [8.7](https://ballerina.io/spec/lang/2024R1/#section_8.7), [6.8.1.5](https://ballerina.io/spec/lang/2024R1/#section_6.8.1.5)) | local variables without initializer come before classes, though they are in another chain |
| Defaults | record fields; parameters | a closure for each default in a type descriptor ([spec 5.4.2.2](https://ballerina.io/spec/lang/2024R1/#section_5.4.2.2), [5.5.2](https://ballerina.io/spec/lang/2024R1/#functions)) | adjacent steps of one chain; the second is at the low end of M |
| Object values | classes; object constructors; later service declarations | the object value, its fields, methods and `init`, and its construction over several BIR instructions ([spec 8.6](https://ballerina.io/spec/lang/2024R1/#section_8.6), [6.8.1](https://ballerina.io/spec/lang/2024R1/#section_6.8.1), [8.3.2](https://ballerina.io/spec/lang/2024R1/#section_8.3.2); [upstream #929](https://github.com/ballerina-platform/nballerina/issues/929)) | the first is L; then classes are M, or object constructors S |
| Templates | string templates; later raw, XML and regular expression templates | backtick strings with interpolations ([spec 6.6](https://ballerina.io/spec/lang/2024R1/#section_6.6)) | string templates bring the scanning |
| ToString | `toString` and `toBalString`; string templates | the ToString operation as a function ([spec 5.8.5](https://ballerina.io/spec/lang/2024R1/#ToString)) | whichever is second is smaller |
| Patterns | binding patterns; match patterns | the walk of a list or mapping, and its typing ([spec 5.9.1](https://ballerina.io/spec/lang/2024R1/#section_5.9.1), [7.20.1](https://ballerina.io/spec/lang/2024R1/#section_7.20.1)) | adjacent steps of one chain; match patterns bind only a variable until binding patterns arrive |
| Spread | rest arguments; spread in list and mapping constructors | `...x` ([spec 6.7](https://ballerina.io/spec/lang/2024R1/#section_6.7), [6.15](https://ballerina.io/spec/lang/2024R1/#function_call)) | one chain; a constructor with a spread is easier once construction can span several BIR instructions ([upstream #929](https://github.com/ballerina-platform/nballerina/issues/929)) |
| Type-ids | distinct errors; later distinct objects | type-ids in values and in type tests ([spec 5.1.5](https://ballerina.io/spec/lang/2024R1/#section_5.1.5)) | distinct errors bring them |

A *position* is a use of one nonterminal by several productions. A feature of the nonterminal must work in every position that the subset has, unless a restriction says otherwise, and a new position takes on every feature that the nonterminal already has. This is most of the work of joining two chains. The widest in the spec's grammar:

* `typed-binding-pattern`, in 10 productions: local and module declarations, `foreach`, `let`, `from`, `join` and `on fail`. `var` and binding patterns are features of it.
* `function-signature`, in 9: function definitions, anonymous functions, function types, and the method declarations and definitions of objects. Default parameters and included record parameters are features of it.
* `arg-list`, in 8: function and method calls, `new`, remote calls and `retry`. Named and rest arguments are features of it.
* `isolated-qual`, in 8: functions, function types, object types, classes, module variables and services.
* `const-expr` mirrors `expression`: unary `+`, conditional expressions and string templates are in both, so each also needs evaluation at compile time. `action-or-expr` mirrors it too, so when actions arrive, `check`, `trap`, type casts and queries each gain an action form.

A *cross-cutting rule* is one that every construct must be fitted into:

* immutability: constants, error detail, table keys and annotations all use ImmutableClone ([spec 5.8.2.2](https://ballerina.io/spec/lang/2024R1/#ImmutableClone)), which is why they follow `readonly`;
* isolation: every langlib function is `isolated`, and some have a parameter marked `@isolatedParam` ([spec 11.1](https://ballerina.io/spec/lang/2024R1/#section_11.1)), so `isolated` functions and the Library chain meet in the table of langlib functions;
* langlib type parameters ([spec 11.1](https://ballerina.io/spec/lang/2024R1/#section_11.1)): lang.int and the two functions of lang.value do not need them, and lang.array does;
* narrowing: conditional expressions, and match patterns and guards, each narrow a variable; only local variables and parameters are narrowed, so module variables are not ([spec 7.12](https://ballerina.io/spec/lang/2024R1/#conditional_variable_type_narrowing)).

## Spec changes

nBallerina runs ahead of the spec: a subset can implement a change that the spec's issues have settled but no release has, listing it under "Implemented spec changes" in the subset's document and in every later one until a release adopts it ([correctness.md](correctness.md)). A change enters only with a feature that touches it, as part of that feature's step; never on its own. Each one needs agreement before it is implemented, and must be implementable in jBallerina as well. A released spec, jBallerina or a conformance test that disagrees with one is expected, and is not a reason to undo it.

What is settled is read from James Clark's own comments on the spec's issues, linked below. A *conclusion* is one he stated as decided; a *proposal* is a view he stated firmly, or an issue he opened saying what the spec should do; a *tentative* one he hedged. Only conclusions and proposals are candidates; tentative ones are listed where they bear on a feature's design.

| Feature | Change | Spec issue | James |
|---|---|---|---|
| `var` | `var` infers a type from the shapes of the initializer, not a type descriptor | [spec#870](https://github.com/ballerina-platform/ballerina-spec/issues/870#issuecomment-869366842) | proposal |
| Conditional expressions | which of `x ? a:b:c` and `x ? a : b:c` a declarative rule prefers; James's parser prefers the qualified name | [spec#1004](https://github.com/ballerina-platform/ballerina-spec/issues/1004) | tentative |
| String templates | an interpolation may have type nil; other types are left open | [spec#796](https://github.com/ballerina-platform/ballerina-spec/issues/796#issuecomment-810073205) | proposal |
| Constructor shorthands | a computed key whose type is a string singleton is treated as a literal key | [spec#772](https://github.com/ballerina-platform/ballerina-spec/issues/772) | proposal |
| Match patterns | an identifier that names a read-only type is a match pattern | [spec#882](https://github.com/ballerina-platform/ballerina-spec/issues/882#issuecomment-887889183) | proposal |
| Match patterns | a `match` statement whose clauses are exhaustive narrows, after it, to the union of their narrowings | [spec#1012](https://github.com/ballerina-platform/ballerina-spec/issues/1012#issuecomment-999248039) | proposal |
| Module variables with initializer | module-level initializers run in an order where nothing is used before it is initialized; when there is none, a cycle is a compile-time error | [spec#35](https://github.com/ballerina-platform/ballerina-spec/issues/35#issuecomment-1512357879) | conclusion |
| Module variables with initializer | a cycle through a default or an annotation is a compile-time error, distinguishing calls from constructions | [spec#1231](https://github.com/ballerina-platform/ballerina-spec/issues/1231#issuecomment-1512363998) | conclusion |
| Module variables with initializer | a `final` variable is narrowed; whether a module variable is, is left open | [spec#1260](https://github.com/ballerina-platform/ballerina-spec/issues/1260#issuecomment-1656250520) | proposal |
| Packages | an import may appear anywhere before the first use of its prefix | [spec#662](https://github.com/ballerina-platform/ballerina-spec/issues/662#issuecomment-735050485) | proposal |
| `enum` declarations | no duplicate members; `enum E { X, *T }` was preferred, with its design open | [spec#830](https://github.com/ballerina-platform/ballerina-spec/issues/830#issuecomment-997131671) | conclusion |
| Classes and `new` | `self` in a class with no fields is isolated | [spec#811](https://github.com/ballerina-platform/ballerina-spec/issues/811) | proposal |
| Classes and `new` | `self.x` is narrowed when the field is `final` or read-only | [spec#845](https://github.com/ballerina-platform/ballerina-spec/issues/845#issuecomment-840411311) | tentative |
| Object type inclusion | two included fields with the same name are an error; the rule also covers remote and resource methods | [spec#1230](https://github.com/ballerina-platform/ballerina-spec/issues/1230#issuecomment-1512423807) | conclusion |
| `readonly` and immutable values | narrowing by a read-only field whose type is disjoint from another member's | [spec#1017](https://github.com/ballerina-platform/ballerina-spec/issues/1017#issuecomment-1005318435) | proposal |
| Optional fields and `?.` | `e?.x` on a union is allowed when a member declares `x` and none has it as a rest field | [spec#496](https://github.com/ballerina-platform/ballerina-spec/issues/496#issuecomment-616992840) | proposal |
| Optional fields and `?.` | `m?.x` on `map<T>` | [spec#716](https://github.com/ballerina-platform/ballerina-spec/issues/716) | tentative |
| Record type inclusion | an intersection such as `readonly & R` may be included | [spec#1224](https://github.com/ballerina-platform/ballerina-spec/issues/1224#issuecomment-1465471272) | conclusion |
| Record type inclusion | inclusion copies annotations; one that is not constant is a closure | [spec#1311](https://github.com/ballerina-platform/ballerina-spec/issues/1311#issuecomment-2216245296) | conclusion |
| `never` | `never _ = x;` is allowed, to state that code is unreachable | [spec#913](https://github.com/ballerina-platform/ballerina-spec/issues/913) | proposal |
| `panic` as an expression | `panic` is an expression of type `never` | [spec#857](https://github.com/ballerina-platform/ballerina-spec/issues/857) | proposal |
| `json` | `j?.a?.b` stays lax | [spec#879](https://github.com/ballerina-platform/ballerina-spec/issues/879#issuecomment-864748302) | conclusion |
| `json` | `T1 & T2` is lax if either is | [spec#1232](https://github.com/ballerina-platform/ballerina-spec/issues/1232#issuecomment-1522604489) | tentative |
| Included record parameters | an intersection such as `readonly & R` may be an included record parameter | [spec#1224](https://github.com/ballerina-platform/ballerina-spec/issues/1224#issuecomment-1465471272) | conclusion |
| Constants of list and mapping types | a `const-expr` may refer to function, type, class and `enum` definitions | [spec#815](https://github.com/ballerina-platform/ballerina-spec/issues/815) | proposal |
| Error detail, cause and type | an error constructor whose expected type is a union chooses as a mapping constructor does | [spec#817](https://github.com/ballerina-platform/ballerina-spec/issues/817#issuecomment-834086795) | conclusion |
| Error detail, cause and type | an error match pattern that leaves the message or cause out matches any | [spec#617](https://github.com/ballerina-platform/ballerina-spec/issues/617#issuecomment-703195785) | conclusion |
| Tables | the key specifier of a table constructor gives its members an expected type | [spec#1092](https://github.com/ballerina-platform/ballerina-spec/issues/1092#issuecomment-1124443458) | proposal |
| Query expressions | an array built by a query has the broad type of the `select` expression as its member type | [spec#1309](https://github.com/ballerina-platform/ballerina-spec/issues/1309#issuecomment-2216315191) | proposal |
| Query expressions | reachability considers only conditions: `where false` makes the body unreachable | [spec#1142](https://github.com/ballerina-platform/ballerina-spec/issues/1142#issuecomment-1193038858) | conclusion |
| `trap` | the spec gives the distinct error type of each panic, not its message | [spec#807](https://github.com/ballerina-platform/ballerina-spec/issues/807) | proposal |
| Query II | no `;` after a query action statement | [spec#963](https://github.com/ballerina-platform/ballerina-spec/issues/963) | proposal |
| Concurrency | `var y = <- w1;` is allowed, typed like `var y = 50;` | [spec#373](https://github.com/ballerina-platform/ballerina-spec/issues/373#issuecomment-549210953) | conclusion |
| Concurrency | a worker name in a closure is a `final` variable of type `future<T>` | [spec#821](https://github.com/ballerina-platform/ballerina-spec/issues/821#issuecomment-824719778) | proposal |
| Concurrency | a receive action is an isolated expression | [spec#779](https://github.com/ballerina-platform/ballerina-spec/issues/779) | proposal |
| Concurrency | sending an isolated object does not clone it | [spec#784](https://github.com/ballerina-platform/ballerina-spec/issues/784) | proposal |
| Concurrency | `runtime:yield` | [spec#706](https://github.com/ballerina-platform/ballerina-spec/issues/706) | proposal |
| XML | the static type of concatenating `xml` and `string` is as jBallerina has it | [spec#937](https://github.com/ballerina-platform/ballerina-spec/issues/937#issuecomment-927942124) | conclusion |
| XML | `x?.att` on `xml:Element` has type `string?` | [spec#702](https://github.com/ballerina-platform/ballerina-spec/issues/702) | proposal |
| Regular expressions | a stricter grammar of character classes before regular expressions leave preview | [spec#1250](https://github.com/ballerina-platform/ballerina-spec/issues/1250#issuecomment-1746088147) | conclusion |
| Regular expressions | backreferences only when there is demand | [spec#1239](https://github.com/ballerina-platform/ballerina-spec/issues/1239#issuecomment-1532347201) | tentative |

The upstream issues of nBallerina that each feature closes or follows:

* Conditional expressions: [#613](https://github.com/ballerina-platform/nballerina/issues/613#issuecomment-949123547) (parsing `?` and `:`)
* Match patterns: [#255](https://github.com/ballerina-platform/nballerina/issues/255#issuecomment-885347732) (list and mapping match patterns, as a BIR instruction), [#928](https://github.com/ballerina-platform/nballerina/issues/928) (BIR design for match patterns)
* Module variables with initializer: [#512](https://github.com/ballerina-platform/nballerina/issues/512) (module `init`, ordered by imports), [#456](https://github.com/ballerina-platform/nballerina/issues/456) (mangling of `main`)
* `enum` declarations: [#854](https://github.com/ballerina-platform/nballerina/issues/854)
* Classes and `new`: [#929](https://github.com/ballerina-platform/nballerina/issues/929) (construction over several BIR instructions)
* Object constructor expressions: [#929](https://github.com/ballerina-platform/nballerina/issues/929)
* Optional fields and `?.`: [#501](https://github.com/ballerina-platform/nballerina/issues/501), [#1189](https://github.com/ballerina-platform/nballerina/issues/1189) (optional fields in the backend)
* `never`: [#1214](https://github.com/ballerina-platform/nballerina/issues/1214) (`never` in the front end)
* Distinct error types: [#500](https://github.com/ballerina-platform/nballerina/issues/500) (an atom for each distinct type)
* Member access on strings `s[i]`: [#142](https://github.com/ballerina-platform/nballerina/issues/142), [#143](https://github.com/ballerina-platform/nballerina/issues/143), [#960](https://github.com/ballerina-platform/nballerina/issues/960)
* Error detail, cause and type: [#790](https://github.com/ballerina-platform/nballerina/issues/790) (`error()` match pattern)
* `trap`: [#45](https://github.com/ballerina-platform/nballerina/issues/45#issuecomment-859981126) (three ways to unwind)
* Garbage collection: [#165](https://github.com/ballerina-platform/nballerina/issues/165) (precise roots), [#300](https://github.com/ballerina-platform/nballerina/issues/300) (a simple copying collector)
* Strands: [#926](https://github.com/ballerina-platform/nballerina/issues/926#issuecomment-1047461507) (BIR for strands)

Some changes touch features that subset 15 already has, so they belong with subset 15, or with whichever subset next changes that feature, rather than with a step of this plan. The changes that subset 15 implements, some of which, such as `key` not being reserved, have no row here, are listed in [its document](subset15.md#implemented-spec-changes-since-2024r1).

| Change | Spec issue | James | nBallerina |
|---|---|---|---|
| a floating-point literal out of range is a compile-time error | [spec#939](https://github.com/ballerina-platform/ballerina-spec/issues/939#issuecomment-940628695) | conclusion | not implemented |
| a constant expression whose evaluation would panic is a compile-time error | [spec#1168](https://github.com/ballerina-platform/ballerina-spec/issues/1168#issuecomment-1251000500) | conclusion | implemented |
| capturing a narrowed variable undoes the narrowing unless it is final or could have been | [spec#1043](https://github.com/ballerina-platform/ballerina-spec/issues/1043#issuecomment-1039862681) | conclusion | implemented |
| a reference to a constant is typed as its literal would be | [spec#1025](https://github.com/ballerina-platform/ballerina-spec/issues/1025#issuecomment-1016294370) | conclusion | implemented |
| `string:Char + ""` has type `string:Char` | [spec#944](https://github.com/ballerina-platform/ballerina-spec/issues/944#issuecomment-930126582) | conclusion | not implemented |
| the string of a decimal keeps its precision, with an exponent only where needed | [spec#1046](https://github.com/ballerina-platform/ballerina-spec/issues/1046#issuecomment-1042623014) | conclusion | precision kept, as in `7.50`; an exponent where IEEE 754 decimal uses one, as in `1E-7` |
| filling does not make a list constructor ambiguous: `int[1]\|int[2] x = [17]` chooses `int[1]` | [spec#1145](https://github.com/ballerina-platform/ballerina-spec/issues/1145#issuecomment-1251789750) | proposal | implemented: an alternative is chosen by length, without filling |
| the informal string of a float keeps `1.0` | [spec#909](https://github.com/ballerina-platform/ballerina-spec/issues/909#issuecomment-987508881) | conclusion | implemented |
| a list or record type with only infinite shapes is an error | [spec#1152](https://github.com/ballerina-platform/ballerina-spec/issues/1152) | proposal | implemented |
| operands are evaluated left to right | [spec#150](https://github.com/ballerina-platform/ballerina-spec/issues/150#issuecomment-876052364) | proposal | implemented |
| a decimal result that would be subnormal is zero | [spec#995](https://github.com/ballerina-platform/ballerina-spec/issues/995) | proposal | implemented |
| `m.x = v` when the type has no field descriptors, such as `map<T>` | [spec#417](https://github.com/ballerina-platform/ballerina-spec/issues/417) | proposal | not implemented |
| string literals accept the escapes of JSON | [spec#722](https://github.com/ballerina-platform/ballerina-spec/issues/722) | proposal | not implemented |
| the rule against casting away `error` applies only when `error` is written | [spec#744](https://github.com/ballerina-platform/ballerina-spec/issues/744) | proposal | neither rule is checked ([#137](https://github.com/manuranga/nballerina/issues/137)) |
| precise types for shifts, such as `int:Unsigned16` for `E >> 16` | [spec#848](https://github.com/ballerina-platform/ballerina-spec/issues/848) | proposal | not implemented: only `>>` and `>>>` keep the type of a left operand within `int:Unsigned32` |
| the expected type of a constructor is normalized to a union of atomic types | [spec#1143](https://github.com/ballerina-platform/ballerina-spec/issues/1143#issuecomment-1199027654) | proposal | implemented for subset 15, without `readonly`: an inherent type is chosen among semantic alternatives, which covers intersections |
| `equals`, `ascending` and `descending` are not reserved | [spec#1255](https://github.com/ballerina-platform/ballerina-spec/issues/1255) | proposal | not implemented |

Some things are deliberately not planned: types whose shapes are only infinite (co-inductive types) are prohibited rather than supported ([spec#1152](https://github.com/ballerina-platform/ballerina-spec/issues/1152)); `var` takes its type from its initializer, never from later uses; regular expressions get backreferences only when there is demand ([spec#1239](https://github.com/ballerina-platform/ballerina-spec/issues/1239#issuecomment-1532347201)); and the details of an XML literal, such as its white space, need not be kept.

## Scores

The frontier, by score. Each corpus's column is the share of its files that the feature reaches, in percent; for the private corpus, also the number of its 32 repositories with such a file.

| Rank | Feature | Effort | Conformance | nBallerina | ICP | people-ops | open-healthcare | websubhub | samples | private | Value | Score |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Conditional expressions | S | 35 | 68 | 67 | 18 | 15 | 36 | 7 | 25 (29) | 49.5 | 16.5 |
| 2 | `var` | S | 53 | 65 | 23 | 5 | 9 | 38 | 1 | 17 (28) | 48.0 | 16.0 |
| 3 | Constructor shorthands | S | 1 | 65 | 20 | 29 | 4 | 27 | 5 | 18 (25) | 37.6 | 12.5 |
| 4 | String templates | S | 11 | 40 | 65 | 32 | 17 | 41 | 22 | 35 (30) | 32.7 | 10.9 |
| 5 | Local variable without initializer | S | 1 | 39 | 32 | 4 | 6 | 9 | 2 | 10 (28) | 22.9 | 7.6 |
| 6 | Rest arguments `f(...xs)` | S | 0 | 39 | 18 | 12 | 4 | 11 | 3 | 7 (18) | 22.3 | 7.4 |
| 7 | Named arguments | S | 0 | 20 | 68 | 11 | 13 | 43 | 38 | 30 (31) | 20.2 | 6.7 |
| 8 | Expression-bodied and inferred anonymous functions | S | 2 | 27 | 28 | 26 | 2 | 12 | 3 | 11 (22) | 18.2 | 6.1 |
| 9 | Documentation strings | S | 0 | 5 | 32 | 88 | 16 | 59 | 9 | 57 (32) | 15.3 | 5.1 |
| 10 | Module variables with initializer | M | 40 | 45 | 40 | 40 | 77 | 38 | 55 | 39 (31) | 44.7 | 4.5 |
| 11 | `foreach` over lists, mappings and strings † | M | 0 | 56 | 60 | 20 | 15 | 29 | 6 | 22 (29) | 35.8 | 3.6 |
| 12 | List and mapping binding patterns | M | 0 | 58 | 43 | 8 | 10 | 39 | 4 | 17 (30) | 35.2 | 3.5 |
| 13 | Packages | M | 0 | 48 | 77 | 15 | 6 | 68 | 2 | 44 (24) | 34.7 | 3.5 |
| 14 | Object type inclusion | S | 0 | 15 | 8 | 5 | 3 | 14 | 1 | 7 (27) | 9.2 | 3.1 |
| 15 | Langlib-qualified names and lang.int † | M | 36 | 35 | 25 | 8 | 8 | 30 | 3 | 11 (28) | 28.8 | 2.9 |
| 16 | Record type inclusion | S | 0 | 14 | 5 | 6 | 2 | 11 | 1 | 6 (22) | 8.3 | 2.8 |
| 17 | Unary `+` | S | 38 | 0 | 0 | 0 | 0 | 0 | 0 | 0 (0) | 7.5 | 2.5 |
| 18 | `toString` and `toBalString` † | M | 29 | 24 | 42 | 13 | 10 | 12 | 11 | 25 (30) | 23.4 | 2.3 |
| 19 | `json` | S | 5 | 1 | 38 | 10 | 13 | 14 | 6 | 22 (29) | 6.6 | 2.2 |
| 20 | `let` expressions | S | 27 | 1 | 0 | 0 | 0 | 0 | 0 | 0 (2) | 5.9 | 2.0 |
| 21 | Default parameter values | M | 1 | 28 | 38 | 12 | 8 | 27 | 2 | 15 (28) | 19.4 | 1.9 |
| 22 | Default values of record fields | M | 1 | 31 | 17 | 14 | 3 | 11 | 2 | 14 (29) | 18.7 | 1.9 |
| 23 | `isolated` functions | M | 1 | 5 | 82 | 40 | 24 | 75 | 7 | 49 (30) | 16.8 | 1.7 |
| 24 | `lock` statement | S | 0 | 3 | 8 | 2 | 4 | 25 | 2 | 3 (20) | 3.6 | 1.2 |
| 25 | Optional fields and `?.` | M | 13 | 7 | 30 | 20 | 6 | 23 | 5 | 23 (31) | 11.7 | 1.2 |
| 26 | `readonly` and immutable values | L | 7 | 58 | 25 | 17 | 8 | 20 | 2 | 12 (24) | 34.7 | 1.2 |
| 27 | `enum` declarations | S | 0 | 4 | 8 | 8 | 0 | 2 | 1 | 9 (31) | 3.3 | 1.1 |
| 28 | Inclusive range `...` in `foreach` | S | 4 | 5 | 0 | 2 | 1 | 0 | 0 | 2 (8) | 3.2 | 1.1 |
| 29 | Classes and `new` | L | 28 | 27 | 45 | 31 | 18 | 36 | 42 | 38 (32) | 29.7 | 1.0 |
| 30 | Match patterns | M | 1 | 15 | 3 | 0 | 0 | 0 | 0 | 1 (4) | 8.2 | 0.8 |
| 31 | Byte array literals `base16`, `base64` | S | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 (0) | 1.2 | 0.4 |
| 32 | Failure handling | M | 0 | 0 | 18 | 3 | 3 | 11 | 25 | 7 (16) | 3.3 | 0.3 |
| 33 | Parameters of `main` | M | 0 | 5 | 0 | 0 | 0 | 0 | 0 | 0 (1) | 2.7 | 0.3 |
| 34 | Distinct error types | M | 0 | 3 | 2 | 1 | 0 | 5 | 1 | 3 (12) | 2.0 | 0.2 |
| 35 | `typedesc` and `typeof` | M | 8 | 0 | 0 | 0 | 3 | 0 | 0 | 0 (5) | 1.8 | 0.2 |
| 36 | `never` | S | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 1 (7) | 0.5 | 0.2 |
| 37 | Member access on strings `s[i]` † | S | 2 |  |  |  |  |  |  |  | 0.5 | 0.2 |
| 38 | Object constructor expressions | L | 4 | 0 | 17 | 5 | 6 | 5 | 10 | 9 (30) | 3.3 | 0.1 |
| 39 | Inferred array length `T[*]` | S | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 (0) | 0.2 | 0.1 |

Pairs, as one set of alternatives each:

| Pair | Effort | Conformance | nBallerina | Applications | Value | Score | Better member alone |
|---|---|---|---|---|---|---|---|
| `var` + Conditional expressions | S + S | 60 | 80 | 34 | 62.2 | 10.4 | 16.5 |
| `var` + String templates | S + S | 53 | 75 | 40 | 59.8 | 10.0 | 16.0 |
| `var` + Constructor shorthands | S + S | 53 | 78 | 27 | 57.8 | 9.6 | 16.0 |
| `var` + Named arguments | S + S | 53 | 67 | 40 | 56.3 | 9.4 | 16.0 |
| `var` + Local variable without initializer | S + S | 53 | 72 | 21 | 52.9 | 8.8 | 16.0 |
| `var` + Expression-bodied and inferred anonymous functions | S + S | 53 | 68 | 26 | 52.3 | 8.7 | 16.0 |
| `var` + `let` expressions | S + S | 61 | 65 | 16 | 49.6 | 8.3 | 16.0 |
| `var` + Unary `+` | S + S | 61 | 65 | 16 | 49.6 | 8.3 | 16.0 |
| `var` + Inclusive range `...` in `foreach` | S + S | 54 | 67 | 16 | 49.2 | 8.2 | 16.0 |
| Module variables with initializer + Conditional expressions | M + S | 52 | 80 | 63 | 69.4 | 5.3 | 16.5 |
| `var` + Module variables with initializer | S + M | 61 | 76 | 57 | 67.6 | 5.2 | 16.0 |
| Default parameter values + Conditional expressions | M + S | 36 | 78 | 33 | 56.2 | 4.3 | 16.5 |
| `var` + List and mapping binding patterns | S + M | 53 | 68 | 25 | 52.1 | 4.0 | 16.0 |
| `var` + Match patterns | S + M | 54 | 68 | 16 | 49.8 | 3.8 | 16.0 |
| Module variables with initializer + `enum` declarations | M + S | 40 | 46 | 52 | 46.8 | 3.6 | 4.5 |
| Module variables with initializer + `isolated` functions | M + M | 41 | 45 | 73 | 53.0 | 2.7 | 4.5 |
| Default parameter values + Named arguments | M + S | 1 | 35 | 39 | 29.7 | 2.3 | 6.7 |
| `var` + Classes and `new` | S + L | 60 | 71 | 44 | 60.5 | 1.8 | 16.0 |
| Unary `+` + Inclusive range `...` in `foreach` | S + S | 39 | 5 | 1 | 10.3 | 1.7 | 2.5 |
| Module variables with initializer + Classes and `new` | M + L | 42 | 59 | 62 | 56.6 | 1.4 | 4.5 |
| Optional fields and `?.` + Default values of record fields | M + M | 15 | 33 | 22 | 26.0 | 1.3 | 1.9 |
| Classes and `new` + Default parameter values | L + M | 35 | 41 | 43 | 40.5 | 1.0 | 1.9 |
| Classes and `new` + `isolated` functions | L + M | 28 | 29 | 59 | 38.0 | 1.0 | 1.7 |
| Classes and `new` + Object type inclusion | L + S | 28 | 28 | 35 | 30.3 | 0.9 | 3.1 |
| Classes and `new` + `readonly` and immutable values | L + L | 28 | 69 | 41 | 52.6 | 0.9 | 1.2 |
| Classes and `new` + Object constructor expressions | L + L | 31 | 27 | 36 | 30.7 | 0.5 | 1.0 |

Four things stand out.

* nBallerina's sources and the applications want different things. The compiler and its tools are written in expressions: conditional expressions, `var`, constructor shorthands, binding patterns and `readonly` are each in more than half of their files. The applications are services: `isolated` is in 82% of one corpus and half of the private one, and named arguments, documentation strings, `json` and classes are common, while `var` is less common. The weights let nBallerina's sources lead, which favours what the pull targets need.
* Small features of expressions lead: the first nine are all S. Unary `+`, `let` and the inclusive range are worth something only in the conformance tests; no corpus of programs uses them much.
* Module variables have the highest value after the first two, and in every corpus, but are M, so they rank tenth; they are the first feature that is not S.
* No pair scores above its better member. Use is counted by feature, so two features at most add up; only the conformance tests reward having both, and `var` with `let` or unary `+` unlocks 7 more of their 85 files than `var` alone.

In the private corpus, each of the leading features is used in most of its 32 repositories, so no one repository decides them.

## Next steps

There are three chains. They are divided by the part of the compiler that a step changes most, so that steps of different chains seldom meet. Each step names its subset.

| Chain | Changes mostly | Next step | Effort | Score | Rank |
|---|---|---|---|---|---|
| Expressions and statements | parser, `front/expr.bal`, `front/stmt.bal` | `var`, with unary `+` and inclusive range `...` in `foreach` | S | 17.0 | 2 |
| Modules, objects and data | module level of the front end, BIR, `nback`, runtime values | Module variables with initializer | M | 4.5 | 10 |
| Library | runtime, `front/lib.bal` | `toString` and `toBalString` | M | 2.3 | 18 |

**Expressions and statements: `var`, with unary `+` and the inclusive range.** `var` and conditional expressions lead the frontier, at 16.0 and 16.5, the same within the accuracy of the inputs. `var` goes first because the spec's direction for it is settled: it infers a type from the initializer ([Spec changes](#spec-changes)), and subset 15 already gives a reference to a constant the broad type of its literal ([spec#1025](https://github.com/ballerina-platform/ballerina-spec/issues/1025#issuecomment-1016294370)), which is what `var` infers from a constant. For conditional expressions, how `x ? a:b:c` parses is still open, and the step also forces in evaluation in a `const-expr`.

This is the one step that groups features. Unary `+` and the inclusive range `...` of a `foreach` each add an operator to what subset 15 already parses and types, an estimated few dozen lines each, so the three stay within S; the step then reaches 62% of the conformance files rather than 53%, counting the cases that either pair unlocks, which is a lower bound. Those two are worth little alone, since no corpus of programs uses them, and would otherwise wait. No other two S features of the chain are clearly small enough to share a step, so they stay steps of their own: conditional expressions next, then constructor shorthands, string templates, a local variable without initializer, and rest and named arguments. The three shorthands of constructors are already one row.

**Modules, objects and data: module variables.** They are the first feature that is not S, and are used across every corpus: 45% of nBallerina's files, and 38% to 77% of each corpus of applications. They bring module initialization and the `init` function, with initializers ordered so that none is used before it is initialized, and a compile-time error for a cycle ([spec#35](https://github.com/ballerina-platform/ballerina-spec/issues/35#issuecomment-1512357879)); listeners, isolated variables and module variables without initializer all require them. Classes, the other half of their family, fall to 1.0 as an L feature that nBallerina's sources use less than the applications do; they get cheaper after module variables, and after local variables without initializer in the first chain, which bring definite assignment. Packages (3.5), which the pull targets need, are the other candidate of this chain.

**Library: `toString` and `toBalString`.** The consistency rule for langlib is not met by subset 15, which has six langlib functions, and this chain closes the gap a module at a time. `toString` and `toBalString` come first: their 269 conformance cases in 25 files are otherwise in the subset, so the count is measured rather than bounded, and a quarter of nBallerina's files call them. The step makes the runtime's two printing styles into functions that return a string. Langlib-qualified names with lang.int follow (2.9; 346 conformance cases in 31 files fail only there), and then the native functions of `ballerina/io` and `ballerina/file` that every pull target calls, which this plan does not score.

Each change to the spec listed with a feature needs agreement before its step.

## Epochs

Beyond the look-ahead, the features group into epochs. Their order is fixed only by what they require.

1. **Now: expressions, module state, library.** The three chains above, through the frontier. All of it requires only what subset 15 has.
2. **Objects and data.** Classes and object constructors, with construction over several BIR instructions, then Objects II; `readonly`, then error detail, constants of structured types and tables; optional fields, defaults and inclusion for records; `never`, then `panic` as an expression. This is where the compiler's own sources mostly lie.
3. **Iteration and query.** `foreach` over values, binding patterns, query expressions, then Query II with tables and streams.
4. **Typedesc II.** Annotations and dependently-typed functions, after `typedesc`, constants of structured types and default parameters. Much of lang.value (`cloneWithType`, `ensureType`, `fromJsonWithType`) waits for this.
5. **Concurrency.** Gated by strands in the runtime, which come after BIR can represent them ([upstream #926](https://github.com/ballerina-platform/nballerina/issues/926#issuecomment-1047461507)).
6. **Network.** Client and service objects, listeners and services, after classes, object constructors and module variables; in practice after Concurrency and garbage collection, and after the native `io` and `file` functions, with a library to serve.
7. **Transactions**, after failure handling and classes.

XML, regular expressions and `external` functions are parked: see the notes in the table.

The runtime chain is planned separately. From this plan's side, panic unwinding is needed only by `trap`, strands by the Concurrency epoch, and garbage collection by no test, but by the larger pull targets, the compiler first. Upstream, the order of garbage collection was to find precise roots on the stack ([#165](https://github.com/ballerina-platform/nballerina/issues/165)) and then build a simple collector ([#300](https://github.com/ballerina-platform/nballerina/issues/300)); the design will be chosen again when that work starts.

## Pull targets

The pull targets are programs that nBallerina should come to compile. A target is *reached* when nBallerina compiles it to a native executable that gives the same results as under jBallerina. They form a ladder towards compiling the compiler: three tools of this repository that are programs on their own, then the modules of the compiler in the order of their dependencies, then the compiler. `extra/grammar` matters most: it is the nearest real program, and one that would be used natively.

The *distance* of a target is the number of features of this plan that its sources use, counted from their profiles; a module is counted with the modules it imports. The library functions that it calls are counted separately: the functions of `ballerina/io` and `ballerina/file`, and the langlib functions other than the four that subset 15 has. `extra/regex` comes first on the ladder as the smallest program, but is the furthest of the three tools, since `types.regex` brings in the module `types`.

| Target | Files | Lines | Features: next, frontier, beyond, further | Library functions | Langlib functions |
|---|---|---|---|---|---|
| `extra/regex` with `types.regex` | 33 | 6854 | 29: 3, 21, 5, 0 | 5 | 27 |
| `conformance/transform.bal` | 1 | 178 | 9: 1, 6, 2, 0 | 7 | 18 |
| `extra/grammar` | 15 | 2256 | 18: 3, 13, 2, 0 | 7 | 37 |
| module `comm.lib` | 4 | 189 | 9: 2, 6, 1, 0 | 0 | 8 |
| module `comm.sexpr` | 2 | 228 | 10: 2, 8, 0, 0 | 0 | 8 |
| module `comm.diagnostic` | 6 | 458 | 18: 2, 15, 1, 0 | 4 | 9 |
| module `types.sexpr` | 3 | 295 | 10: 2, 8, 0, 0 | 0 | 8 |
| module `comm.err` | 7 | 504 | 21: 2, 17, 2, 0 | 4 | 9 |
| module `print.llvm` | 9 | 2630 | 25: 3, 18, 3, 1 | 4 | 23 |
| module `types` | 31 | 6487 | 28: 3, 21, 4, 0 | 4 | 27 |
| module `bir` | 33 | 8096 | 29: 3, 21, 4, 1 | 4 | 27 |
| module `front.syntax` | 42 | 11614 | 29: 3, 21, 4, 1 | 4 | 30 |
| module `types.json` | 33 | 6919 | 29: 3, 22, 4, 0 | 4 | 27 |
| module `types.regex` | 32 | 6831 | 28: 3, 21, 4, 0 | 4 | 27 |
| module `bir.sexpr` | 37 | 9244 | 32: 3, 23, 4, 2 | 4 | 31 |
| module `front` | 52 | 18097 | 31: 3, 22, 5, 1 | 5 | 36 |
| module `nback` | 50 | 15588 | 31: 3, 22, 5, 1 | 4 | 39 |
| module `tback` | 38 | 9297 | 32: 3, 23, 4, 2 | 4 | 31 |
| the compiler | 79 | 27403 | 34: 3, 23, 6, 2 | 11 | 49 |

Every one of the four programs has a `main` with parameters, and three of them take their options as an included record parameter. The features that the three tools and the compiler use, with the number of files that use each:

| Target | Features |
|---|---|
| `extra/regex` with `types.regex` | Conditional expressions 21, Module variables with initializer 19, Constructor shorthands 18, `readonly` and immutable values 17, `var` 15, Local variable without initializer 13, Query expressions 12, Classes and `new` 11, List and mapping binding patterns 10, Default parameter values 10, Default values of record fields 9, Rest arguments `f(...xs)` 9, Named arguments 7, Object type inclusion 7, Langlib-qualified names and lang.int 5, String templates 5, `isolated` functions 4, Match patterns 4, `lock` statement 3, Inclusive range `...` in `foreach` 3, Record type inclusion 3, Expression-bodied and inferred anonymous functions 2, Tables 2, Distinct error types 1, Documentation strings 1, `enum` declarations 1, Error detail, cause and type 1, Included record parameters 1, Module variables without initializer; `import m as _` 1 |
| `conformance/transform.bal` | List and mapping binding patterns 1, Conditional expressions 1, Constructor shorthands 1, Expression-bodied and inferred anonymous functions 1, Included record parameters 1, Query expressions 1, Rest arguments `f(...xs)` 1, String templates 1, `var` 1 |
| `extra/grammar` | Conditional expressions 14, Constructor shorthands 13, String templates 12, `readonly` and immutable values 11, Rest arguments `f(...xs)` 11, List and mapping binding patterns 10, Query expressions 10, Expression-bodied and inferred anonymous functions 9, `var` 9, Default values of record fields 6, Default parameter values 2, Module variables with initializer 2, Inclusive range `...` in `foreach` 2, Distinct error types 1, Error detail, cause and type 1, `isolated` functions 1, Local variable without initializer 1, Match patterns 1 |
| the compiler | `var` 51, Conditional expressions 47, Constructor shorthands 47, `readonly` and immutable values 45, Module variables with initializer 42, Local variable without initializer 40, List and mapping binding patterns 39, Query expressions 30, Classes and `new` 28, Default parameter values 26, Default values of record fields 22, Named arguments 20, Rest arguments `f(...xs)` 20, String templates 20, Object type inclusion 16, Objects II 14, Tables 14, Record type inclusion 13, Match patterns 12, Expression-bodied and inferred anonymous functions 11, Langlib-qualified names and lang.int 11, Optional fields and `?.` 6, Documentation strings 5, `isolated` functions 5, `enum` declarations 4, Included record parameters 3, `lock` statement 3, Inclusive range `...` in `foreach` 3, Distinct error types 2, Error detail, cause and type 2, Typedesc II 1, `let` expressions 1, Module variables without initializer; `import m as _` 1, `trap` 1 |

**Compiling the compiler** needs, by these counts and by reading its sources:

* language: the 34 features above; `main` with command-line parameters and an included record of options; imports by organization, and the modules of a package; `foreach` over lists and mappings;
* library: 49 langlib functions, among them `cloneReadOnly`, `cloneWithType`, `ensureType`, `toString`, `toBalString` and the `fromString` functions of the numeric types; of `ballerina/io` `fileReadLines`, `fileWriteLines`, `fileWriteString`, `fprintln`, `println`; of `ballerina/file` `basename`, `getAbsolutePath`, `joinPath`, `normalizePath`, `parentPath`, `readDir`; these are implemented natively, before HTTP;
* runtime: garbage collection;
* output that is the same from run to run;
* not strands, and not the Network epoch.

The sources also use `key` as an identifier, 34 times in 7 of its 79 files, which subset 15 now allows.

Every target is far more than two steps away, so the targets only break ties: among features with similar scores they favour those that all four programs use: `var`, conditional expressions, constructor shorthands, binding patterns, query expressions, string templates, rest arguments and function shorthands. `conformance/transform.bal` and `extra/grammar` also use regular expressions, which this plan parks; they are to be rewritten without them, so their distances do not count them.

**Serving HTTP.** A service that answers `Hello, World!`,

```ballerina
import ballerina/http;

service / on new http:Listener(9090) {
    resource function get greeting() returns string {
        return "Hello, World!";
    }
}
```

uses three features of this plan: a `service-decl` with a resource method (Network), whose body is an object constructor, and `new` with a class. It also imports `ballerina/http`, and that is the distance. The Ballerina sources of the library ([module-ballerina-http](https://github.com/ballerina-platform/module-ballerina-http) at `4cefdd2f`, without tests) are 70 files. With their documentation lines removed, the spec grammar of the tool matches 54 of them, which use these features:

| Status | Features, with the number of files that use each |
|---|---|
| next | `var` 19, Module variables with initializer 8 |
| frontier | `isolated` functions 46, Classes and `new` 32, Default parameter values 18, Optional fields and `?.` 13, `readonly` and immutable values 12, Named arguments 11, Default values of record fields 11, `lock` statement 10, Object type inclusion 8, Record type inclusion 6, Conditional expressions 5, Distinct error types 5, Local variable without initializer 5, String templates 4, `typedesc` and `typeof` 4, Failure handling 3, List and mapping binding patterns 2, `enum` declarations 2, Langlib-qualified names and lang.int 2, Constructor shorthands 1, `json` 1, Rest arguments `f(...xs)` 1 |
| beyond | Error detail, cause and type 15, Included record parameters 5, Tables 1, `trap` 1 |
| epoch | Typedesc II 23, Network 18, Query II 5 |
| parked | `external` functions, `handle`, `configurable` 12, Regular expressions 5 |

That is 33 features. The sources also declare 156 `external` functions, implemented by 53,000 lines of Java, and import 17 other library modules. So the route to this target is a listener written for nBallerina's runtime rather than this library, which needs a design for native code as well as strands and garbage collection. It is further away than the ladder, and also only breaks ties: it favours `isolated` functions, classes and default parameters.

## What the measurements miss

* A feature with no alternative of its own cannot be given to `unlock`. The four marked † were measured from the manifest and from the token where the subset grammar stops matching, and in the other corpora from the text. Relational operators on operands that may be nil, and field access on objects, are restrictions of subset 15 that were not measured.
* Using a feature is not the same as being unlocked by it: a file of an application uses many features, and is compiled only when it has them all. The ladder of pull targets measures that for the programs that matter most.
* The tool's tokens are approximate. A file that uses a quoted identifier as a module name, such as `lang.'float`, has no profile; the spec's grammar does not allow it. Profiles of the applications cover 3651 of 3798 of their files.
* `base16` and `base64` literals have the profile of a tagged data template, so byte array literals and regular expression templates cannot be told apart by alternatives.
* A qualified type reference such as `int:Signed32` has the profile of a `tagged-data-type-descriptor`, which the spec's grammar also allows there. So `type-reference/2` is on the frontier although subset 15 has qualified type references; it is used only by a type inclusion with a qualified name.
* An effort is an estimate from reading the code and from the history; none has been checked by doing the work.

## Reproducing

`make frontier` in `extra/grammar` prints the candidates. For a file `F` with the ids of a set of alternatives on one line,

```
make -C extra/grammar -j unlock FEATURES=F NUTCRACKER_CORPUS=... ICP_CORPUS=... PEOPLE_OPS_CORPUS=... OPEN_HEALTHCARE_CORPUS=... WEBSUBHUB_CORPUS=... INTEGRATION_SAMPLES_CORPUS=... PRIVATE_CORPORA=...
```

prints its counts and nBallerina's first errors; [grammar.md](grammar.md) describes the variables. The profiles of the corpora take from a minute to five for each corpus, and an hour for the private corpus, once; `unlock` then takes about 40 seconds for a set.

The alternatives of each feature, as given to `unlock`, are below. A feature that was measured with its requirements is listed with its own alternatives only.

<details>
<summary>Feature sets</summary>

```
inferable-type-descriptor/2: var
conditional-expr/1 conditional-expr/2 const-expr/13 expr-only/25 nil-conditional-expr/1 ternary-conditional-expr/1: Conditional expressions
unary-numeric-expr/1: Unary +
const-expr/8 range-expr/1: Inclusive range ... in foreach
expr-only/16 let-expr/1 let-expr/1/3/1 let-expr/1/3/1/1/1 let-var-decl/1: let expressions
const-expr/2 expr-only/2 interpolation/1 string-template-expr/1 template-expr/1: String templates
const-expr/2 data-tag/1 expr-only/2 tagged-data-template-expr/1 template-expr/3: Byte array literals base16, base64
computed-name-field/1 field-name-expr/1 field/2 field/3 specific-field/2 spread-field/1 spread-list-member/1 spread/1: Constructor shorthands
anonymous-function-expr/2 explicit-anonymous-function-expr/1/5/2 expr-function-body/1 function-defn-body/2 infer-anonymous-function-expr/1 infer-param-list/1 infer-param-list/2 infer-param-list/2/2/1 infer-param-list/2/2/1/2/1: Expression-bodied and inferred anonymous functions
local-no-init-var-decl-stmt/1 local-no-init-var-decl-stmt/1/2/1 local-var-decl-stmt/2: Local variable without initializer
arg-name/1 named-arg/1 named-args/1 named-args/1/2/1 other-args/1: Named arguments
other-args/2 rest-arg/1 spread/1: Rest arguments f(...xs)
default-expression/1 defaultable-param/1 defaultable-param/1/3/1 defaultable-param/1/5/1 defaultable-params/1 defaultable-params/1/2/1 param-list/1/2/1 param-list/2 param-list/2/3/1: Default parameter values
binding-pattern-not-variable-reference/2 binding-pattern-not-variable-reference/3 binding-pattern/3 binding-pattern/4 destructuring-assignment-stmt/1 field-binding-pattern/1 field-binding-pattern/2 field-binding-patterns/1 field-binding-patterns/1/2/1 field-binding-patterns/1/3/1 field-binding-patterns/2 list-binding-pattern/1 list-member-binding-patterns/1 list-member-binding-patterns/1/2/1 list-member-binding-patterns/1/3/1 mapping-binding-pattern/1 rest-binding-pattern/1: List and mapping binding patterns
field-match-pattern/1 field-match-patterns/1 field-match-patterns/1/2/1 field-match-patterns/2 list-match-pattern/1 list-member-match-patterns/1 list-member-match-patterns/1/2/1 list-member-match-patterns/1/3/1 list-member-match-patterns/2 mapping-match-pattern/1 match-clause/1/2/1 match-guard-expr/1 match-guard/1 match-pattern/1 match-pattern/4 match-pattern/5 rest-match-pattern/1: Match patterns
do-stmt/1 fail-stmt/1 on-fail-clause/1 on-fail-clause/1/3/1 regular-compound-stmt/1 statement/13 statement/14 stmt-with-on-fail/1: Failure handling
lock-stmt/1 regular-compound-stmt/5: lock statement
metadata/1/1/1: Documentation strings
module-init-var-decl/1 module-init-var-decl/1/2/1 module-init-var-quals/1 module-init-var-quals/1/1/1 module-var-decl/1 module-var-init/1 other-decl/6: Module variables with initializer
enum-member/1 enum-member/1/3/1 module-enum-decl/1 module-enum-decl/1/2/1 module-enum-decl/1/7/1 module-enum-decl/1/9/1 other-decl/8: enum declarations
class-descriptor/1 class-descriptor/2 class-member/1 class-member/2 class-type-quals/1 explicit-new-expr/1 expr-only/5 field-initializer/1 implicit-new-expr/1 implicit-new-expr/1/2/1 method-defn-body/1 method-defn/1 method-defn/1/2/1 method-name/2 module-class-defn/1 module-class-defn/1/2/1 module-class-defn/1/7/1 module-class-defn/1/9/1 new-expr/1 new-expr/2 object-field/1 object-field/1/2/1 object-field/1/3/1 object-field/1/6/1 object-visibility-qual/1 object-visibility-qual/2 other-decl/5 special-method-name/1 special-method-name/2: Classes and new
expr-only/4 field-initializer/1 method-defn-body/1 method-defn/1 method-defn/1/2/1 method-name/2 object-constructor-block/1 object-constructor-block/1/2/1 object-constructor-expr/1 object-constructor-expr/1/4/1 object-field/1 object-field/1/2/1 object-field/1/3/1 object-field/1/6/1 object-member/1 object-member/2 object-visibility-qual/1 object-visibility-qual/2 special-method-name/1 special-method-name/2: Object constructor expressions
class-member/5 object-member-descriptor/5 object-type-inclusion/1: Object type inclusion
class-type-quals/1/1/3 function-quals/2/1/1 function-type-descriptor/2/1/1 isolated-qual/1 module-init-var-quals/1/1/2 object-type-quals/1 remote-method-quals/2 resource-method-quals/2 service-decl/1/2/1: isolated functions
class-type-quals/1/1/2 individual-field-descriptor/1/2/1 other-type-descriptor/5 readonly-type-descriptor/1 specific-field/1/1/1 specific-field/2/1/1: readonly and immutable values
expr-only/8 individual-field-descriptor/1/5/1 optional-field-access-expr/1: Optional fields and ?.
default-expression/1 individual-field-descriptor/1/5/2: Default values of record fields
field-descriptor/2 record-type-inclusion/1: Record type inclusion
never-type-descriptor/1 other-type-descriptor/4: never
json-type-descriptor/1 other-type-descriptor/11: json
inferable-array-length/2 inferred-array-length/1: Inferred array length T[*]
behavioral-type-descriptor/5 expr-only/17 typedesc-type-descriptor/1 typedesc-type-descriptor/1/2/1 typeof-expr/1: typedesc and typeof
class-type-quals/1/1/1 distinct-type-descriptor/1 other-type-descriptor/6: Distinct error types
import-prefix/2 module-no-init-var-decl/1 module-no-init-var-decl/1/3/1 module-var-decl/2 other-decl/6: Module variables without initializer; import m as _
included-record-param/1 included-record-param/1/4/1 included-record-params/1 included-record-params/1/2/1 param-list/1/3/1 param-list/2/2/1 param-list/3: Included record parameters
const-expr/3: Constants of list and mapping types
arg-name/1 binding-pattern-not-variable-reference/4 binding-pattern/5 error-arg-list-binding-pattern/2 error-arg-list-match-pattern/2 error-arg-list/1/2/1 error-arg-list/1/3/1 error-binding-pattern/1 error-constructor-expr/1/2/1 error-match-pattern/1 error-type-descriptor/1/2/1 error-type-reference/1 match-pattern/6 named-arg/1: Error detail, cause and type
key-constraint/1 key-constraint/2 key-specifier/1 key-specifier/1/3/1 key-specifier/1/3/1/2/1 key-type-constraint/1 member-access-expr/1/3/2 multi-key-expression/1 multi-key-expression/1/2/1 row-list/1 row-list/1/2/1 row-type-parameter/1 structural-constructor-expr/2 structured-type-descriptor/3 table-constructor-expr/1 table-constructor-expr/1/2/1 table-constructor-expr/1/4/1 table-type-descriptor/1 table-type-descriptor/1/3/1: Tables
action-or-expr/2 action-or-expr/6 action-stmt/1 action/8 collect-action-clause/1 collect-clause/1 do-clause/1 expression/5 from-action-clause/1 from-clause/1 group-by-clause/1 group-by-clause/1/4/1 grouping-key/1 grouping-key/2 intermediate-action-clause/1 intermediate-action-clause/2 intermediate-action-clause/3 intermediate-action-clause/4 intermediate-action-clause/5 intermediate-action-clause/6 intermediate-action-clause/7 intermediate-clause/1 intermediate-clause/2 intermediate-clause/3 intermediate-clause/4 intermediate-clause/5 intermediate-clause/6 intermediate-clause/7 join-action-clause/1 join-action-clause/1/1/1 join-clause/1 join-clause/1/1/1 join-on-condition/1 let-action-clause/1 let-action-clause/1/3/1 let-action-var-decl/1 let-clause/1 let-clause/1/3/1 let-var-decl/1 limit-clause/1 on-conflict-clause/1 order-by-clause/1 order-by-clause/1/4/1 order-by-clause/1/4/1/1/1 order-direction/1 order-direction/2 order-key/1 order-key/1/2/1 query-action-or-expr/1 query-action-or-expr/2 query-action-pipeline/1 query-action-pipeline/1/2/1 query-action/1 query-collect-action-or-expr/1 query-collect-expr/1 query-construct-type/1 query-construct-type/2 query-expr/1 query-expr/2 query-pipeline/1 query-pipeline/1/2/1 query-select-action-or-expr/1 query-select-action-or-expr/1/1/1 query-select-action-or-expr/1/4/1 query-select-expr/1 query-select-expr/1/1/1 select-action-clause/1 select-clause/1 statement/1 where-clause/1: Query expressions
action-or-expr/5 expression/4 trap-action-or-expr/1 trap-expr/1: trap
const-expr/2 expr-only/2 raw-template-expr/1 template-expr/4: Objects II (raw templates)
behavioral-type-descriptor/7 class-descriptor/3 stream-type-descriptor/1 stream-type-descriptor/1/2/1 stream-type-parameters/1 stream-type-parameters/1/3/1: Query II (streams)
annot-access-expr/1 annot-attach-point/1 annot-attach-point/2 annot-attach-points/1 annot-attach-points/1/2/1 annot-tag-reference/1 annot-tag-reference/2 annot-tag/1 annot-value/1 annot-value/1/1/1 annotation-decl/1 annotation-decl/1/2/1 annotation-decl/1/3/1 annotation-decl/1/5/1 annotation-decl/1/7/1 annotation/1 annots/1 annots/1/1/1 defaultable-param/1/1/1 dual-attach-point-ident/1 dual-attach-point-ident/2 dual-attach-point-ident/3 dual-attach-point-ident/3/1/1 dual-attach-point-ident/3/1/2 dual-attach-point-ident/4 dual-attach-point-ident/5 dual-attach-point-ident/6 dual-attach-point-ident/7 dual-attach-point-ident/7/1/1 dual-attach-point-ident/7/1/2 dual-attach-point/1 dual-attach-point/1/1/1 explicit-anonymous-function-expr/1/1/1 expr-only/10 let-action-clause/1/3/1/1/1 let-clause/1/3/1/1/1 let-expr/1/3/1/1/1 let-var-decl/1/1/1 local-init-var-decl-stmt/1/1/1 member-type-descriptor/1/1/1 metadata/1/2/1 named-worker-decl/1/1/1 object-constructor-expr/1/1/1 other-decl/10 required-param/1/1/1 rest-param/1/1/1 return-type-descriptor/1/1/1/2/1 source-only-attach-point-ident/1 source-only-attach-point-ident/3 source-only-attach-point-ident/4 source-only-attach-point-ident/7 source-only-attach-point/1 type-cast-param/1 type-cast-param/1/1/1 type-cast-param/2: Typedesc II (annotations)
action-or-expr/2 action-stmt/1 action/1 action/2 action/3 action/4 action/5 alternate-receive-action/1 alternate-receive-action/1/3/1 alternate-wait-action/1 alternate-wait-action/1/3/1 async-send-action/1 behavioral-type-descriptor/4 block-function-body/1/2/1 block-function-body/1/2/1/2/1 call-action-or-expr/1 call-action-or-expr/2 default-worker-init/1 default-worker-init/1/1/1 flush-action/1 fork-stmt/1 fork-stmt/1/3/1 future-type-descriptor/1 future-type-descriptor/1/2/1 multiple-receive-action/1 multiple-wait-action/1 multiple-wait-action/1/4/1 named-worker-decl/1 named-worker-decl/1/7/1 peer-worker/2 receive-action/1 receive-action/2 receive-action/3 receive-field/1 send-action/1 send-action/2 single-receive-action/1 single-wait-action/1 start-action/1 start-action/1/1/1 statement/1 statement/18 sync-send-action/1 wait-action/1 wait-action/2 wait-action/3 wait-field/1 wait-field/2 wait-future-expr/1 worker-name/1: Concurrency
absolute-resource-path/1 absolute-resource-path/2 absolute-resource-path/2/1/1 action-or-expr/2 action-stmt/1 action/6 action/7 attach-point/1 attach-point/2 call-action-or-expr/3 call-action-or-expr/4 class-member/3 class-member/4 class-type-quals/1/1/4 client-remote-method-call-action/1 client-resource-access-action/1 client-resource-access-action/1/4/1 client-resource-access-action/1/5/1 client-resource-access-action/1/6/1 computed-resource-access-path-segment/1 dot-resource-path/1 expression-list/1 expression-list/1/2/1 listener-decl/1 listener-decl/1/2/1 listener-decl/1/4/1 object-member-descriptor/3 object-member-descriptor/4 object-member/3 object-member/4 object-network-qual/1 object-network-qual/2 object-type-quals/1/2/1 object-type-quals/2/1/1 other-decl/1 other-decl/2 remote-method-decl/1 remote-method-defn/1 remote-method-name/1 remote-method-quals/1 remote-method-quals/2 remote-method-quals/3 remote-qual/1 resource-access-path-segment/1 resource-access-path-segment/2 resource-access-path-segments/1 resource-access-path-segments/1/2/1 resource-access-path/1 resource-method-decl/1 resource-method-defn/1 resource-method-name/1 resource-method-quals/1 resource-method-quals/2 resource-path-rest-param/1 resource-path-rest-param/1/5/1 resource-path-segment-name/1 resource-path-segment-param/1 resource-path-segment-param/1/4/1 resource-path-segment/1 resource-path-segment/2 resource-path/1 resource-path/2 resource-path/2/2/1 resource-path/2/3/1 resource-path/3 resource-qual/1 root-resource-path/1 service-decl/1 service-decl/1/4/1 service-decl/1/5/1 service-decl/1/9/1 statement/1: Network (with the service declaration)
action-or-expr/2 action/9 commit-action/1 expr-only/27 function-quals/1 function-quals/2/2/1 named-worker-decl/1/2/1 regular-compound-stmt/6 regular-compound-stmt/7 regular-compound-stmt/8 remote-method-quals/3 retry-spec/1 retry-spec/1/2/1 retry-stmt/1 retry-transaction-stmt/1 rollback-stmt/1 statement/15 transaction-stmt/1 transactional-expr/1 transactional-qual/1: Transactions and retry
const-expr/2 expr-only/2 expr-only/26 expr-only/9 module-xmlns-decl/1 other-decl/9 sequence-type-descriptor/2 statement/3 template-expr/2 variable-reference/3 xml-all-children-step/1 xml-atomic-name-pattern/1 xml-atomic-name-pattern/2 xml-atomic-name-pattern/3 xml-atomic-name-pattern/4 xml-attribute-access-expr/1 xml-attribute-access-expr/2 xml-attribute-name/1 xml-attribute-name/2 xml-element-children-step/1 xml-element-descendants-step/1 xml-filter-expr/1 xml-name-pattern/1 xml-name-pattern/1/2/1 xml-name-pattern/1/2/1/1/1 xml-namespace-prefix/1 xml-namespace-uri/1 xml-navigate-expr/1 xml-navigate-expr/2 xml-optional-attribute-access-expr/1 xml-qualified-name/1 xml-required-attribute-access-expr/1 xml-step-expr/1 xml-step-start/1 xml-step-start/2 xml-step-start/3 xml-template-expr/1 xml-type-descriptor/1 xml-type-descriptor/1/2/1 xmlns-decl-stmt/1 xmlns-decl/1 xmlns-decl/1/3/1: XML
behavioral-type-descriptor/6 external-function-body/1 external-function-body/1/2/1 function-defn-body/3 handle-type-descriptor/1 module-init-var-quals/2 module-var-init/2: external functions, handle, configurable
```

</details>
