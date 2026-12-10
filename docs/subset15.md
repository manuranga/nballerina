# Language subset 15

For programs that are in the subset, the compiler should conform to the Ballerina Language Specification [2024R1](https://ballerina.io/spec/lang/2024R1/).

## Summary

* Only values allowed are of basic type nil, boolean, int, float, decimal, string, list, mapping, error and function.
* At module level
   * function definitions
      * no default arguments
      * `main` has no parameters
      * no module `init` function
      * may be declared `public`
   * const definitions
      * not of structured types
   * type definitions
* Type descriptors:
   * predefined basic type name: `boolean`, `decimal`, `error`, `float`, `int`, `string`
   * nil type `()`
   * singletons of basic type boolean, int, float, decimal, string
   * `any` type
   * `byte` type
   * `anydata` type
   * optional type: `T?`
   * unions: `T1|T2`
   * intersections: `T1&T2`
   * structure types
      * map type: `map<T>`
      * array type: `T[]`
      * record types: `record { T1 f1; T2 f2; }` and `record {| T1 f1; T2 f2; R...; |}`
      * tuple types: `[T1, T2]` and `[T1, T2, R...]`
   * function types
      * bare function type: `function`
      * proper subtypes of `function` such as: `function(T1) returns T2`
   * `object` type
   * a reference to a type defined by a type definition
   * a built-in subtype of `int` or `string`, such as `int:Unsigned8` or `string:Char`
* Statements:
   * function/method call statement
   * `check` and `checkpanic` statements
   * local variable declaration with explicit type descriptor and initializer
      * binding pattern is either an identifier or `_`
   * assignment
      * assignment statement `L = E;`
      * compound assignment `L op= E;`
      * lvalues for fields `L.x`
      * lvalues for a list or mapping `L[E]`
      * assignment to wildcard binding pattern `_ = E;`
   * `return` statement
   * `if`/`else` statements
   * `while` statement
   * `break` and `continue` statements
   * `foreach` statements that use  `<..`
   * `match` statement with match patterns that are const
   * `panic` statement
* Expressions:
   * literals for nil, boolean, int, float and string
   * binary operators: `+`, `-`, `*`, `/`, `%`, `<`, `<=`, `>`, `>=`, `==`, `!=`, `===`, `!==`, `&`, `^`, `|`, `<<`, `>>`, `>>>`, `&&`, `||`
   * unary operators: `-`, `!`, `~`
   * type cast `<T>E`
   * type test `E is T`, `E !is T`
   * function call
   * method call `v.f(args)` syntax for calling langlib functions
   * member access `E[i]` for both list and mapping
   * field access `E.f`
   * list constructor `[E1, E2, ..., En]`
   * mapping constructor `{ f1: E1, f2: E2,..., fn: En }`
   * error constructor `error(msg)`
   * `check` expression
   * `checkpanic` expression
   * anonymous function with explicit parameter types `function (T1 P1, T2 P2, ..., Tn Pn) { ... }`
* Langlib functions:
  * `array:length`
  * `array:push`
  * `string:length`
  * `map:length`
  * `int:toHexString`
  * `error:message`
* Ballerina library functions:
  * `io:println`

## Grammar

This deals explicitly with operator precedence and associativity. It uses the [notation](grammar.md) of the spec. Nonterminals not defined here are as in the spec: the tokens `int-literal` and `CompoundAssignmentOperator`, and the lexical nonterminals used by `floating-point-literal`, `identifier` and `string-literal`. A `CodePoint` is restricted to the range of valid code points that the spec states in prose: less than 0xD800, or greater than 0xDFFF and at most 0x10FFFF. Comments starting with `//` are allowed as in the spec.

```grammar
module-part := import-decl* module-defn*
import-decl :=
   "import" "ballerina"NR "/" "io"NR ["as" import-prefix] ";"
   | "import" "root"NR "." module-name ["as" import-prefix] ";"

module-name :=
   identifier
   | module-name "." identifier

import-prefix := identifier

module-defn := function-defn | const-defn | type-defn

function-defn := ["public"] "function" (function-name signature | "main"NR "(" ")" ["returns" type-desc]) stmt-block [";"]
function-name := identifier but not "main"NR
signature := "(" [param-list] ")" [ "returns" type-desc ]

const-defn := ["public"] "const" [builtin-type-name] identifier "=" const-expr ";"

type-defn := ["public"] "type" identifier type-desc ";"

type-desc := union-type-desc

union-type-desc :=
  intersection-type-desc
  | union-type-desc "|" intersection-type-desc

intersection-type-desc :=
  postfix-type-desc
  | intersection-type-desc "&" postfix-type-desc

postfix-type-desc :=
  primary-type-desc
  | optional-type-desc
  | array-type-desc

optional-type-desc := postfix-type-desc "?"

array-type-desc := array-member-type-desc array-dimension+
array-dimension := "[" [ array-length ] "]"
array-member-type-desc := type-desc but not array-type-desc
array-length :=
  int-literal
  | const-reference-expr

primary-type-desc :=
  builtin-type-name
  | nil-type-desc
  | singleton-type-desc
  | "(" type-desc ")"
  | type-reference
  | map-type-desc
  | record-type-desc
  | tuple-type-desc
  | function-type-desc
  | object-type-desc

builtin-type-name := "any" | "anydata" | "boolean" | "byte" | "int" | "decimal" | "float" | "string" | "error" | "function"

nil-type-desc := nil-literal

singleton-type-desc := simple-const-expr

type-reference := identifier | qualified-identifier | ("int" | "string") ":" identifier

map-type-desc := "map" "<" type-desc ">"

record-type-desc := inclusive-record-type-desc | exclusive-record-type-desc
inclusive-record-type-desc := "record" "{" field-desc* "}"
exclusive-record-type-desc := "record" "{|" field-desc* [rest-field-desc] "|}"
field-desc := type-desc identifier ";"
rest-field-desc := type-desc "..." ";"

tuple-type-desc := "[" tuple-member-type-desc-list "]"
tuple-member-type-desc-list :=
   type-desc ("," type-desc)* ["," tuple-rest-desc]
   | [ tuple-rest-desc ]
tuple-rest-desc := type-desc "..."

function-type-desc := "function" "(" [function-type-param-list] ")" [ "returns" type-desc ]
function-type-param-list :=
   function-type-param ("," function-type-param)* ["," function-type-rest-param]
   | function-type-rest-param
function-type-param := type-desc [identifier]
function-type-rest-param := type-desc "..." [identifier]

param-list :=
   param ("," param)* ["," rest-param]
   | rest-param
param := type-desc identifier
rest-param := type-desc "..." identifier

object-type-desc := "object" "{" object-member-desc* "}"
object-member-desc := object-field-desc | method-decl
object-field-desc := "public" type-desc identifier ";"
method-decl := "public" "function" method-name signature ";"
method-name := identifier | special-method-name
special-method-name := "map" | "start"

stmt-block := "{" statement* "}"

statement :=
  local-var-decl-stmt
  | call-stmt
  | checking-stmt
  | assign-stmt
  | compound-assign-stmt
  | destructuring-assign-stmt
  | return-stmt
  | if-else-stmt
  | while-stmt
  | break-stmt
  | continue-stmt
  | foreach-stmt
  | panic-stmt
  | match-stmt

local-var-decl-stmt := ["final"] type-desc binding-pattern "=" expression ";"

binding-pattern := identifier | wildcard-binding-pattern

call-stmt := call-expr ";"

call-expr :=
   function-call-expr
   | method-call-expr

checking-stmt := checking-expr ";"

assign-stmt := lvexpr "=" expression ";"

compound-assign-stmt := lvexpr CompoundAssignmentOperator expression ";"

destructuring-assign-stmt := wildcard-binding-pattern "=" expression ";"

wildcard-binding-pattern := "_"

lvexpr :=
   variable-reference-lvexpr
   | field-access-lvexpr
   | member-access-lvexpr

variable-reference-lvexpr := identifier

field-access-lvexpr := lvexpr "." identifier

member-access-lvexpr := lvexpr "[" expression "]"

return-stmt := "return" [expression] ";"

if-else-stmt := "if" expression stmt-block ["else" (if-else-stmt | stmt-block)]

while-stmt := "while" expression stmt-block

break-stmt := "break" ";"

continue-stmt := "continue" ";"

foreach-stmt := "foreach" "int" identifier "in" additive-expr "..<" additive-expr stmt-block

panic-stmt := "panic" expression ";"

match-stmt := "match" expression "{" match-clause+ "}"

match-clause := match-pattern-list "=>" stmt-block
match-pattern-list :=
   match-pattern
   | match-pattern-list "|" match-pattern

match-pattern :=
   "_"
   | simple-const-expr

simple-const-expr :=
   literal
   | "-" int-literal
   | "-" floating-point-literal
   | const-reference-expr

const-expr := logical-or-expr

const-reference-expr := identifier | qualified-identifier

expression := logical-or-expr

logical-or-expr :=
  logical-and-expr
  | logical-or-expr "||" logical-and-expr

logical-and-expr :=
  bitwise-or-expr
  | logical-and-expr "&&" bitwise-or-expr

bitwise-or-expr :=
  bitwise-xor-expr
  | bitwise-or-expr "|" bitwise-xor-expr

bitwise-xor-expr :=
  bitwise-and-expr
  | bitwise-xor-expr "^" bitwise-and-expr

bitwise-and-expr :=
  equality-expr
  | bitwise-and-expr "&" equality-expr

equality-expr :=
  relational-expr
  | equality-expr "==" relational-expr
  | equality-expr "!=" relational-expr
  | equality-expr "===" relational-expr
  | equality-expr "!==" relational-expr

relational-expr :=
  shift-expr
  | shift-expr "<" shift-expr
  | shift-expr "<=" shift-expr
  | shift-expr ">" shift-expr
  | shift-expr ">=" shift-expr
  | shift-expr ["!"] "is" type-desc

shift-expr :=
  additive-expr
  | shift-expr "<<" additive-expr
  | shift-expr ">>" additive-expr
  | shift-expr ">>>" additive-expr

additive-expr :=
  multiplicative-expr
  | additive-expr "+" multiplicative-expr
  | additive-expr "-" multiplicative-expr

multiplicative-expr :=
  unary-expr
  | multiplicative-expr "*" unary-expr
  | multiplicative-expr "/" unary-expr
  | multiplicative-expr "%" unary-expr

unary-expr :=
  primary-expr
  | "-" unary-expr
  | "!" unary-expr
  | "~" unary-expr
  | type-cast-expr
  | checking-expr

type-cast-expr := "<" type-desc ">" unary-expr

checking-expr := checking-keyword unary-expr

checking-keyword := "check" | "checkpanic"

primary-expr :=
  literal
  | error-constructor-expr
  | member-access-expr
  | field-access-expr
  | function-call-expr
  | method-call-expr
  | variable-reference-expr
  | list-constructor-expr
  | mapping-constructor-expr
  | explicit-anonymous-function-expr
  | "(" expression ")"

literal := nil-literal | boolean-literal | int-literal | floating-point-literal | string-literal
nil-literal := "(" ")" | "null"
boolean-literal := "true" | "false"

error-constructor-expr := "error" "(" expression ")"

list-constructor-expr := "[" [expr-list] "]"

expr-list := expression ["," expression ]*

mapping-constructor-expr := "{" [field-list] "}"

field-list := field ["," field ]*

field := field-name ":" expression

field-name := string-literal | identifier

explicit-anonymous-function-expr := "function" signature stmt-block

member-access-expr := primary-expr "[" expression "]"

field-access-expr := primary-expr "." identifier

function-call-expr := function-reference arg-list

method-call-expr := primary-expr "." langlib-method-name arg-list
langlib-method-name := "length"NR | "push"NR | "toHexString"NR | "message"NR

arg-list := "(" [expr-list] ")"

function-reference := identifier | qualified-identifier

qualified-identifier := module-prefix ":" identifier

module-prefix := identifier

variable-reference-expr := identifier | qualified-identifier

floating-point-literal := DecimalFloatingPointNumber
identifier := AsciiLetter (AsciiLetter | Digit | "_")*
string-literal := '"' (StringChar | StringSingleEscape | NumericEscape)* '"'
NumericEscape := "\u{" CodePoint "}"
CodePoint := "0"* (HexDigit [HexDigit [HexDigit]] | BmpLeadHexDigit HexDigit HexDigit HexDigit | ("D" | "d") "0" .. "7" HexDigit HexDigit | NonZeroHexDigit HexDigit HexDigit HexDigit HexDigit | "10" HexDigit HexDigit HexDigit HexDigit)
BmpLeadHexDigit := "1" .. "9" | "A" .. "C" | "a" .. "c" | "E" | "F" | "e" | "f"
NonZeroHexDigit := "1" .. "9" | "A" .. "F" | "a" .. "f"
```

Language spec syntax references:
* [identifier](https://ballerina.io/spec/lang/2024R1/#identifier)
* [string-literal](https://ballerina.io/spec/lang/2024R1/#string-literal)
* [floating-point-literal](https://ballerina.io/spec/lang/2024R1/#floating-point-literal)
* [int-literal](https://ballerina.io/spec/lang/2024R1/#int-literal)
* [const-expr](https://ballerina.io/spec/lang/2024R1/#const-expr)
* [CompoundAssignmentOperator](https://ballerina.io/spec/lang/2024R1/#CompoundAssignmentOperator)

## Semantic restrictions

There are the following additional restrictions. A restriction that the compiler enforces with an unimplemented error ends with its ids, as `(unimplemented: ID, ...)`; [differential testing](../extra/difftest/README.md) reads them.

 * a `const-expr` must also satisfy the restrictions of [const-expr](https://ballerina.io/spec/lang/2024R1/#const-expr) in the spec
 * a `const-reference-expr` must refer to something defined with a `const-defn`
 * a `variable-reference-expr` can refer to a parameter, local variable, constant or function, but not to a type (unimplemented: typedesc-value)

 * member access `s[i]` is not supported when `s` has type `string` (unimplemented: string-member-access)
 * field access `o.f` is not supported when `o` has an object type (unimplemented: object-field-access)
 * a module `init` function is not supported (unimplemented: init-function)
 * the return type of `main` must not include `error` (unimplemented: main-error)

Method call syntax can be used for calling the following langlib functions (unimplemented: langlib-function, method-call):

* `array:length`
* `array:push`
* `string:length`
* `map:length`
* `int:toHexString`
* `error:message`

The grammar allows two kinds of `import`.

1. `ballerina/io`, with the following restrictions
   * the only function from `ballerina/io` that can be called is `println` (unimplemented: library-function)
   * `println` only accepts a single argument (which is of type `any`)
2. A module name starting with `root`. An `import root.X;` in a file `F.bal` will read the module from the files `F.modules/X/*.bal`.

## Notes

* `list-constructor-expr` and `mapping-constructor-expr` are not allowed within a `const-expr`.
* Types in type definitions are restricted in the same way as other type descriptors: every type definition, whether or not it is referenced, must match the type-defn grammar in this document. The larger [grammar supported for semantic type-checking](type-subset.md) applies only with `--showTypes`.
* After a variable is captured, its type can no longer be narrowed (e.g. by a type test) unless the variable is final or could have been final (it is never assigned after its declaration).
* An unreachable `panic` statement is type-checked with the variable types in effect where it occurs; in a branch that cannot be taken, variables are not narrowed to `never`.

## Additions from subset 14

* Add support for `function` values
* Add support for anonymous functions
* Add support for `object` type descriptors with restrictions

## Implemented spec changes since 2024R1

* [#150](https://github.com/ballerina-platform/ballerina-spec/issues/150#issuecomment-876052364) - operands are evaluated left to right
* [#356](https://github.com/ballerina-platform/ballerina-spec/issues/356) - an unused local variable is a compile-time error
* [#995](https://github.com/ballerina-platform/ballerina-spec/issues/995) - a decimal result that would be subnormal is zero, not a panic
* [#1014](https://github.com/ballerina-platform/ballerina-spec/issues/1014#issuecomment-1299552136) - a list or mapping type whose member type is a union is not a subtype of the union of the types with each alternative as the member type: `[int|string]` is not a subtype of `[int]|[string]`, nor is `record {| int|string a; |}` a subtype of `record {| int a; |}|record {| string a; |}`; and on the falsity of `x is T`, `x` is narrowed to its type minus `T`, not to the read-only difference
* [#1024](https://github.com/ballerina-platform/ballerina-spec/issues/1024#issuecomment-1016003543) - decimal values must not use hexadecimal literals
* [#1025](https://github.com/ballerina-platform/ballerina-spec/issues/1025#issuecomment-1016294370) - a reference to a constant has the same broad type as a literal
* [#1043](https://github.com/ballerina-platform/ballerina-spec/issues/1043#issuecomment-1039862681) - capturing a variable in an anonymous function is treated as an assignment to it, unless the variable is final or could have been final
* [#1152](https://github.com/ballerina-platform/ballerina-spec/issues/1152) - a list or record type that contains only infinite shapes is a compile-time error
* [#1168](https://github.com/ballerina-platform/ballerina-spec/issues/1168#issuecomment-1251000500) - a constant expression whose evaluation would panic is a compile-time error
* an expression that always panics is a compile-time error: one whose static type would be a singleton type ([#902](https://github.com/ballerina-platform/ballerina-spec/issues/902)) but whose evaluation fails, extending [#1168](https://github.com/ballerina-platform/ballerina-spec/issues/1168#issuecomment-1251000500) beyond const-expr; also a constant index out of range of a tuple or fixed-length list
* `key` is not a reserved keyword; it is recognized by context after `table`
