Grammar for type definitions currently supported for semantic type checking.

This is larger than what the compiler supports: when compiling, types are restricted to the type-defn grammar of the current language subset. The full grammar applies only with `--showTypes`.

Unlike the grammar in the Ballerina language spec, this make precedence explicit.

Undefined symbols as defined in the currently implemented subset.

```
type-defn := "type" identifier type-desc ";"

type-desc := union-td

union-td :=
    intersection-td
    | union-td "|" intersection-td

intersection-td :=
    unary-td
    | intersection-td "&" unary-td

// complement; not part of Ballerina, used only for testing
unary-td :=
    postfix-td
    | "!" unary-td

postfix-td := 
  primary-td
  | postfix-td array-dimension+
  | postfix-td "?"

array-dimension := "[" [simple-const-expr] "]"

primary-td :=
  predefined-td
  | int-td
  | string-td
  | map-td
  | object-td
  | record-td
  | tuple-td
  | table-td
  | xml-td
  | error-td
  | function-td
  | nil-td
  | singleton-td
  | td-ref 
  | "(" type-desc ")"
    
nil-td := "(" ")" | "null"
int-td := "int" [ ":" identifier ]
string-td := "string" [ ":" identifier ]
map-td := "map" type-param
error-td := "error" [type-param]

// "returns" takes the longest possible type-desc
function-td := "function" [ "(" opt-param-list ")" ["returns" type-desc] ]
opt-param-list := [ param-list ]
param-list :=
  [ param ("," param)* "," ] rest-param
  | param ("," param)*
param := type-desc [identifier]
rest-param := type-desc "..." [identifier]

tuple-td :=
  "[" "]"
  | "[" td-list ["," type-desc "..."] "]"
  | "[" type-desc "..." "]"

td-list :=
  type-desc
  | td-list "," type-desc

record-td := exclusive-record-td | inclusive-record-td
exclusive-record-td := "record" "{|" field-desc* [type-desc "..." ";"] "|}"
inclusive-record-td := "record" "{" field-desc* "}"
field-desc := ["readonly"] type-desc identifier ["?"] ";"

object-td := "object" "{" member-desc* "}"
member-desc := object-field-desc | method-decl
object-field-desc := "public" type-desc identifier ";"
// parameters must be named
method-decl := "public" "function" method-name "(" opt-param-list ")" ["returns" type-desc] ";"
method-name := identifier | "map"

table-td := "table" type-param
xml-td := "xml" [ ":" identifier | type-param ]

type-param := "<" type-desc ">"

td-ref := qualified-identifier | identifier // can also refer to const definition

qualified-identifier = module-prefix ":" identifier

module-prefix = identifier

predefined-td :=
    "any"
    | "anydata"
    | "boolean"
    | "byte"
    | "decimal"
    | "float"
    | "handle"
    | "json"
    | "never"
    | "readonly"
    | "typedesc"

singleton-td = simple-const-expr
```
