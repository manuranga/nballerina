# SSTT oracle

This checks the type checker's subtyping against [SSTT](https://github.com/E-Sh4rk/sstt), an independent implementation of set-theoretic types (Laurent and Nguyễn, "Implementing Set-Theoretic Types", OOPSLA 2026); it is accurate as of subset 15. Tracking issue: [#89](https://github.com/manuranga/nballerina/issues/89).

It translates the type definitions of a module, as parsed by `front.syntax`, into SSTT types, and asks SSTT about each `// @type` test in the module. Working from the syntax rather than from nBallerina's `SemType` keeps the translation independent of how the front end builds types.

## Running

SSTT's web build is vendored in `extra/third-party/sstt` by the third-party sync; `run.js` answers a file of SSTT REPL commands, one per line, in one process. It needs node 22 or later, so the root `make test` leaves it out; CI runs it as a step of its own.

In this directory:

* `make test` checks the `@type` tests of `compiler/testSuite/semtype` and of `fixtures`; it fails if SSTT disagrees with a test or rejects a translation.
* `make pairs` checks the random pairs of types that the compiler's long-running test `testSsttPairs` writes to `build/sstt-pairs`, one file per pair, named by the seed of its run; each has a `@type` test giving the relation that nBallerina finds between the two types. The long-running workflow runs both.
* `make calibrate TYPE_REL=dir` also checks the `@type` tests of jBallerina's `type-rel` directory.

The tool reports each test that SSTT disagrees with, with the definitions it needs, or that SSTT rejects or that is not translated; then the count of each outcome. `-CqueryFile=file` keeps the queries sent to SSTT in `file`.

## Encoding

Basic types are disjoint, either by kind (SSTT's enums, intervals and arrows) or by a tag:

| Ballerina | SSTT |
| --- | --- |
| `()`, `true`, `false` | enums `nil`, `true`, `false` |
| `int` and its subtypes | integer intervals |
| `string` | `str(enum) \| chr(code points)`: a string of one code point is `chr(c)`, another is `str(s)` for an enum `s` |
| `float`, `decimal` | `flt(enum)`, `dec(enum)`, with an enum for each shape |
| list | `lst(cons)`, where `cons` is nested pairs of members ending in `lend` |
| mapping | `map({ ... })` |
| `table<R>` | `tbl(cons)` of rows |
| `error<D>` | `err(D & readonly & map<any\|error>)` |
| function | an arrow from `lst(parameters)` to the return type |
| object | `obj(map({ ... }))` of members `fld(T)` and `mth(F)` |
| xml | `xml(...)` of an item, `lend`, or a cons of two or more items |
| `typedesc`, `handle` | enums |

A mutable member is a *cell*: `T | rw(T)`, where `rw` is a tag that preserves intersection and emptiness but not union (`define rw(&&)`), so that `rw(int|string)` is not a subtype of `rw(int) | rw(string)`. An immutable member is just `T`. `readonly` is the recursive type whose lists, mappings, tables and xml have only immutable members, and `readonly & T` is an intersection.

Recursive types are SSTT `where` groups; a test's operands each come with the group of definitions they reach. Unknown names in SSTT silently become enums, so names of definitions are prefixed with `u_`, and labels with `l_`.

## Modelling choices

Where the spec is clear, the encoding follows it; elsewhere it follows nBallerina's model. These are the choices made where the spec is not clear:

1. Mutable members are covariant but do not distribute over union: `(int|string)[1]` is a proper supertype of `[int]|[string]`, though the two have the same shapes.
2. The length of a list is part of its shape, and is not tracked as mutable: `T[]` is `[]|[T, T...]`.
3. The absence of a mutable optional field is tracked as mutable, with a tag `opt`: `record {| int a?; |}` is a proper supertype of `record {| int a; |}|record {||}`.
4. A field that can only be absent is no field: `map<never>` and `record {| int a?; |} & record {| string a?; |}` are both `record {||}`.
5. Every object has every member, as in nBallerina; a member not in the type is any field or method; field types are covariant; `object {}` is the top type of objects.
6. `xml:Text` includes the empty sequence.
7. Function parameter lists are immutable lists.
8. A table is a list of mutable rows.
9. The detail of `error<D>` is `D & readonly & map<any|error>`; the part of `D` that is not a mapping is ignored.
10. `readonly` has no objects, futures or streams.

These follow the spec where nBallerina may differ:

* The type of a readonly field is the intersection of readonly and its type descriptor ([#93](https://github.com/manuranga/nballerina/issues/93)).
* Text items are never adjacent, since they are merged: `xml<xml:Text>` is `xml:Text`.
* `0.0` and `-0.0` have the same shape, and there is one NaN; decimals that differ only in precision have the same shape.
* `string:Char` is the strings of one code point, excluding surrogates.

`fixtures/model-t.bal` has a test for each of these.

## Left out

A test is reported as unsupported if it needs any of these:

* a projection, such as `T[0]`;
* a fixed-length list longer than 100 members, since SSTT spells out each one;
* a constant expression other than a literal, a negated literal, or a reference to a constant;
* a reference with a module prefix, other than the `int`, `string` and `xml` lang library types.

A file that nBallerina's parser rejects is left out whole; this includes `typedesc<T>`, `stream`, `future`, `distinct`, and qualifiers of functions and objects.

## SSTT

The translation avoids a negated `rw` inside a recursive type: SSTT can then find a type to be non-empty that it also prints as `empty`. For example, after `define rw(&&) ;;` and `type g = r where r = nil | (rw(r | true) \ rw(true)) ;;`, the query `(rw(nil | true) \ rw(true)) \ g ;;` prints `empty`, but `(rw(nil | true) \ rw(true)) <= g ;;` is `false`.

A query typical of the tests takes about 2 ms; checking `compiler/testSuite/semtype` takes about 2 s.
