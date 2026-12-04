type InsnNameMapping readonly & record {|
    string sexpr;
    string bir;
    string? op = ();
|};

final readonly & InsnNameMapping[] INSN_NAMES = [
    { sexpr:"abnormal-ret"         , bir:"INSN_ABNORMAL_RET" },
    { sexpr:"catch"                , bir:"INSN_CATCH" },
    { sexpr:"convert-to-decimal"   , bir:"INSN_CONVERT_TO_DECIMAL" },
    { sexpr:"convert-to-float"     , bir:"INSN_CONVERT_TO_FLOAT" },
    { sexpr:"convert-to-int"       , bir:"INSN_CONVERT_TO_INT" },
    { sexpr:"decimal-negate"       , bir:"INSN_DECIMAL_NEGATE" },
    { sexpr:"error-construct"      , bir:"INSN_ERROR_CONSTRUCT" },
    { sexpr:"float-negate"         , bir:"INSN_FLOAT_NEGATE" },
    { sexpr:"list-set"             , bir:"INSN_LIST_SET" },
    { sexpr:"mapping-filling-get"  , bir:"INSN_MAPPING_FILLING_GET" },
    { sexpr:"mapping-get"          , bir:"INSN_MAPPING_GET" },
    { sexpr:"mapping-set"          , bir:"INSN_MAPPING_SET" },
    { sexpr:"panic"                , bir:"INSN_PANIC" },
    { sexpr:"ret"                  , bir:"INSN_RET" },
    { sexpr:"str-concat"           , bir:"INSN_STR_CONCAT" },
    // hand picked
    { sexpr:"set"                  , bir:"INSN_ASSIGN" },
    { sexpr:"boolean!"             , bir:"INSN_BOOLEAN_NOT" },
    { sexpr:"less-than"            , bir:"INSN_COMPARE",                        op: "<" },
    { sexpr:"less-than-or-equal"   , bir:"INSN_COMPARE",                        op: "<=" },
    { sexpr:"greater-than"         , bir:"INSN_COMPARE",                        op: ">" },
    { sexpr:"greater-than-or-equal", bir:"INSN_COMPARE",                        op: ">=" },
    { sexpr:"decimal%"             , bir:"INSN_DECIMAL_ARITHMETIC_BINARY",      op: "%" },
    { sexpr:"decimal*"             , bir:"INSN_DECIMAL_ARITHMETIC_BINARY",      op: "*" },
    { sexpr:"decimal+"             , bir:"INSN_DECIMAL_ARITHMETIC_BINARY",      op: "+" },
    { sexpr:"decimal-"             , bir:"INSN_DECIMAL_ARITHMETIC_BINARY",      op: "-" },
    { sexpr:"decimal/"             , bir:"INSN_DECIMAL_ARITHMETIC_BINARY",      op: "/" },
    { sexpr:"not-equal"            , bir:"INSN_EQUALITY",                       op: "!=" },
    { sexpr:"not-exact-equal"      , bir:"INSN_EQUALITY",                       op: "!==" },
    { sexpr:"equal"                , bir:"INSN_EQUALITY",                       op: "==" },
    { sexpr:"exact-equal"          , bir:"INSN_EQUALITY",                       op: "===" },
    { sexpr:"float%"               , bir:"INSN_FLOAT_ARITHMETIC_BINARY",        op: "%" },
    { sexpr:"float*"               , bir:"INSN_FLOAT_ARITHMETIC_BINARY",        op: "*" },
    { sexpr:"float+"               , bir:"INSN_FLOAT_ARITHMETIC_BINARY",        op: "+" },
    { sexpr:"float-"               , bir:"INSN_FLOAT_ARITHMETIC_BINARY",        op: "-" },
    { sexpr:"float/"               , bir:"INSN_FLOAT_ARITHMETIC_BINARY",        op: "/" },
    { sexpr:"int%"                 , bir:"INSN_INT_ARITHMETIC_BINARY",          op: "%" },
    { sexpr:"int*"                 , bir:"INSN_INT_ARITHMETIC_BINARY",          op: "*" },
    { sexpr:"int+"                 , bir:"INSN_INT_ARITHMETIC_BINARY",          op: "+" },
    { sexpr:"int-"                 , bir:"INSN_INT_ARITHMETIC_BINARY",          op: "-" },
    { sexpr:"int/"                 , bir:"INSN_INT_ARITHMETIC_BINARY",          op: "/" },
    { sexpr:"int&"                 , bir:"INSN_INT_BITWISE_BINARY",             op: "&" },
    { sexpr:"int<<"                , bir:"INSN_INT_BITWISE_BINARY",             op: "<<" },
    { sexpr:"int>>"                , bir:"INSN_INT_BITWISE_BINARY",             op: ">>" },
    { sexpr:"int>>>"               , bir:"INSN_INT_BITWISE_BINARY",             op: ">>>" },
    { sexpr:"int^"                 , bir:"INSN_INT_BITWISE_BINARY",             op: "^" },
    { sexpr:"int|"                 , bir:"INSN_INT_BITWISE_BINARY",             op: "|" },
    { sexpr:"no-panic-int%"        , bir:"INSN_INT_NO_PANIC_ARITHMETIC_BINARY", op: "%" },
    { sexpr:"no-panic-int*"        , bir:"INSN_INT_NO_PANIC_ARITHMETIC_BINARY", op: "*" },
    { sexpr:"no-panic-int+"        , bir:"INSN_INT_NO_PANIC_ARITHMETIC_BINARY", op: "+" },
    { sexpr:"no-panic-int-"        , bir:"INSN_INT_NO_PANIC_ARITHMETIC_BINARY", op: "-" },
    { sexpr:"no-panic-int/"        , bir:"INSN_INT_NO_PANIC_ARITHMETIC_BINARY", op: "/" },
    { sexpr:"list-construct"       , bir:"INSN_LIST_CONSTRUCT_RW" }
];

final table<InsnNameMapping> key(sexpr) INSN_NAMES_BIR_OP = table key (sexpr) from var m in INSN_NAMES select m;
final table<InsnNameMapping> key(bir, op) INSN_NAMES_SEXPR = table key (bir, op) from var m in INSN_NAMES select m;
