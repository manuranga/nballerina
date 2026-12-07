// JBUG the spec's form is `ballerina/lang.float`, which jBallerina rejects since `float` is a keyword
import ballerina/lang.'float as floats;
import wso2/nballerina.front.syntax as s;

// A type, or a command, in the syntax of the SSTT REPL
type Sstt string;

type Unsupported distinct error;

// The longest fixed-length list that is translated; SSTT spells out each member
const MAX_FIXED_LENGTH = 100;

// Encodings of the basic types, the cells and readonly, which the translations refer to by name
final readonly & string[] PRELUDE = [
    "define rw(&&) ; opt(&&) ;;",
    "type int64 = (-9223372036854775808..9223372036854775807) ;;",
    "type boolean = true | false ;;",
    "type string = str(enum) | chr((0..55295) | (57344..1114111)) ;;",
    "type xmlItem = xml(xtext | xelro | xelrw | xpiro | xpirw | xcomro | xcomrw) ;;",
    "type xmlRoItem = xml(xtext | xelro | xpiro | xcomro) ;;",
    "type xmlTop = " + xmlSequence("xmlItem") + " ;;",
    "type xmlRo = " + xmlSequence("xmlRoItem") + " ;;",
    "type readonly = r where r = nil | boolean | int64 | string | flt(enum) | dec(enum) | err(map({ ;; r? })) | typedesc | handle | arrow"
        + " | lst(l) | map({ ;; r? }) | tbl(t) | xmlRo and l = lend | (r, l) and t = lend | (map({ ;; r? }), t) ;;",
    "type error = err(readonly & map({ ;; any? })) ;;",
    "type val = r where r = nil | boolean | int64 | string | flt(enum) | dec(enum) | error | typedesc | handle | arrow | future | stream"
        + " | lst(l) | m | tbl(t) | xmlTop | obj(any) and l = lend | (r | rw(r), l) and m = map({ ;; (r | rw(r) | opt(r))? })"
        + " and t = lend | (m | rw(m), t) ;;",
    "type objectMember = " + cell("fld(" + cell("val \\ error") + ") | mth(arrow)") + " ;;",
    "type anydata = r where r = nil | boolean | int64 | string | flt(enum) | dec(enum) | lst(l) | m | tbl(t) | xmlTop"
        + " and l = lend | (r | rw(r), l) and m = map({ ;; (r | rw(r) | opt(r))? }) and t = lend | (m | rw(m), t) ;;",
    "type json = r where r = nil | boolean | int64 | string | flt(enum) | dec(enum) | lst(l) | map({ ;; (r | rw(r) | opt(r))? })"
        + " and l = lend | (r | rw(r), l) ;;"
];

final readonly & map<string> BUILTIN = {
    "any": "val \\ error",
    "anydata": "anydata",
    "boolean": "boolean",
    "byte": "(0..255)",
    "decimal": "dec(enum)",
    "error": "error",
    "float": "flt(enum)",
    "function": "arrow",
    "handle": "handle",
    "int": "int64",
    "json": "json",
    "never": "empty",
    "null": "nil",
    "readonly": "readonly",
    "string": "string",
    "typedesc": "typedesc",
    "xml": "xmlTop"
};

final readonly & map<map<string>> LANG_LIB = {
    "int": {
        Signed8: "(-128..127)",
        Signed16: "(-32768..32767)",
        Signed32: "(-2147483648..2147483647)",
        Unsigned8: "(0..255)",
        Unsigned16: "(0..65535)",
        Unsigned32: "(0..4294967295)"
    },
    "string": { Char: "chr((0..55295) | (57344..1114111))" },
    "xml": {
        Element: "xml(xelro | xelrw)",
        Comment: "xml(xcomro | xcomrw)",
        ProcessingInstruction: "xml(xpiro | xpirw)",
        Text: "xml(lend | xtext)"
    }
};

// The type definitions and constants of a module, and the translations of the definitions so far
type Module record {|
    map<s:TypeDefn> types;
    map<s:ConstDefn> consts;
    map<Defn|Unsupported> defns = {};
|};

// A recursion variable of a where group, and its type
type Equation [string, Sstt];

// The equations translating a type definition, and the definitions they refer to
type Defn record {|
    Equation[] equations;
    string[] refs;
|};

type Cx record {|
    Module mod;
    string name;
    Equation[] equations = [];
    string[] refs = [];
|};

function createModule(s:ModulePart part) returns Module {
    Module mod = { types: {}, consts: {} };
    foreach var defn in part.defns {
        if defn is s:TypeDefn {
            mod.types[defn.name] = defn;
        }
        else if defn is s:ConstDefn {
            mod.consts[defn.name] = defn;
        }
    }
    return mod;
}

// The type named by a type definition or a constant, with a where group for the definitions it needs.
function namedType(Module mod, string name) returns Sstt|Unsupported {
    s:ConstDefn? c = mod.consts[name];
    if c != () {
        return singleton(check constValue(mod, c.expr));
    }
    Equation[] group = [];
    foreach string n in check reached(mod, name) {
        group.push(...(check defn(mod, n)).equations);
    }
    return "(" + defnVar(name) + " where " + " and ".'join(...from var [v, t] in group select v + " = " + t) + ")";
}

// The names of the type definitions that the definition of name refers to, directly or indirectly, and name.
function reached(Module mod, string name) returns string[]|Unsupported {
    string[] names = [name];
    int i = 0;
    while i < names.length() {
        foreach string ref in (check defn(mod, names[i])).refs {
            if names.indexOf(ref) == () {
                names.push(ref);
            }
        }
        i += 1;
    }
    return names;
}

function defn(Module mod, string name) returns Defn|Unsupported {
    Defn|Unsupported? memo = mod.defns[name];
    if memo != () {
        return memo;
    }
    s:TypeDefn? typeDefn = mod.types[name];
    Defn|Unsupported d;
    if typeDefn == () {
        d = error Unsupported(string `${name} is not a type definition`);
    }
    else {
        Cx cx = { mod, name };
        Sstt|Unsupported t = typeDescSstt(cx, typeDefn.td);
        if t is Unsupported {
            d = t;
        }
        else {
            Defn translated = { equations: [[defnVar(name), t], ...cx.equations], refs: cx.refs };
            d = translated;
        }
    }
    mod.defns[name] = d;
    return d;
}

function typeDescSstt(Cx cx, s:TypeDesc typeDesc) returns Sstt|Unsupported {
    if typeDesc is s:BuiltinTypeDesc {
        return BUILTIN.get(typeDesc.builtinTypeName);
    }
    else if typeDesc is s:BinaryTypeDesc {
        Sstt[] operands = [];
        foreach var operand in typeDesc.tds {
            operands.push(paren(check typeDescSstt(cx, operand)));
        }
        return string:'join(" " + typeDesc.op + " ", ...operands);
    }
    else if typeDesc is s:UnaryTypeDesc {
        Sstt t = check typeDescSstt(cx, typeDesc.td);
        match typeDesc.op {
            "!" => {
                return "val \\ " + paren(t);
            }
            "?" => {
                return t + " | nil";
            }
        }
        return t;
    }
    else if typeDesc is s:SingletonTypeDesc {
        return singleton(check constValue(cx.mod, typeDesc.valueExpr));
    }
    else if typeDesc is s:TypeDescRef {
        return typeRefSstt(cx, typeDesc);
    }
    else if typeDesc is s:TupleTypeDesc {
        Sstt[] members = [];
        foreach var m in typeDesc.members {
            members.push(cell(check typeDescSstt(cx, m)));
        }
        s:TypeDesc? rest = typeDesc.rest;
        return "lst(" + cons(cx, members, rest == () ? () : cell(check typeDescSstt(cx, rest))) + ")";
    }
    else if typeDesc is s:ArrayTypeDesc {
        return arraySstt(cx, check typeDescSstt(cx, typeDesc.member), typeDesc.dimensions.reverse());
    }
    else if typeDesc is s:MappingTypeDesc {
        return mappingSstt(cx, typeDesc);
    }
    else if typeDesc is s:FunctionTypeDesc {
        return functionSstt(cx, typeDesc);
    }
    else if typeDesc is s:ErrorTypeDesc {
        return "err(" + paren(check typeDescSstt(cx, typeDesc.detail)) + " & readonly & map({ ;; any? }))";
    }
    else if typeDesc is s:XmlSequenceTypeDesc {
        return xmlSequence(helper(cx, paren(check typeDescSstt(cx, typeDesc.constituent)) + " & xmlItem"));
    }
    else if typeDesc is s:TableTypeDesc {
        return "tbl(" + cons(cx, [], cell(check typeDescSstt(cx, typeDesc.row))) + ")";
    }
    return objectSstt(cx, typeDesc);
}

function typeRefSstt(Cx cx, s:TypeDescRef typeDesc) returns Sstt|Unsupported {
    string? prefix = typeDesc.prefix;
    string name = typeDesc.typeName;
    if prefix != () {
        Sstt? t = LANG_LIB[prefix][name];
        if t == () {
            return error Unsupported(string `${prefix}:${name}`);
        }
        return t;
    }
    s:ConstDefn? c = cx.mod.consts[name];
    if c != () {
        return singleton(check constValue(cx.mod, c.expr));
    }
    if !cx.mod.types.hasKey(name) {
        return error Unsupported(string `reference to undefined type ${name}`);
    }
    if cx.refs.indexOf(name) == () {
        cx.refs.push(name);
    }
    return defnVar(name);
}

// Dimensions are innermost first.
function arraySstt(Cx cx, Sstt member, s:SimpleConstExpr?[] dimensions) returns Sstt|Unsupported {
    Sstt t = member;
    foreach var len in dimensions {
        if len == () {
            t = "lst(" + cons(cx, [], cell(t)) + ")";
        }
        else {
            ConstValue n = check constValue(cx.mod, len);
            if n !is int || n < 0 {
                return error Unsupported("array length is not a non-negative int");
            }
            if n > MAX_FIXED_LENGTH {
                return error Unsupported(string `array length ${n} is more than ${MAX_FIXED_LENGTH}`);
            }
            Sstt c = helper(cx, cell(t));
            t = "lst(" + cons(cx, from int _ in 0 ..< n select c, ()) + ")";
        }
    }
    return t;
}

function mappingSstt(Cx cx, s:MappingTypeDesc typeDesc) returns Sstt|Unsupported {
    Sstt[] fields = [];
    foreach var { name, typeDesc: fieldTypeDesc, ro, opt } in typeDesc.fields ?: [] {
        Sstt t = check typeDescSstt(cx, fieldTypeDesc);
        Sstt f;
        if ro {
            f = paren(t) + " & readonly";
            f = opt ? paren(f) + "?" : f;
        }
        else {
            f = opt ? paren(optionalCell(t)) + "?" : cell(t);
        }
        fields.push(label(name) + " : " + f);
    }
    s:TypeDesc|s:INCLUSIVE_RECORD_TYPE_DESC? rest = typeDesc.rest;
    string tail = "";
    if rest is s:TypeDesc {
        tail = " ;; " + paren(optionalCell(check typeDescSstt(cx, rest))) + "?";
    }
    else if rest == s:INCLUSIVE_RECORD_TYPE_DESC {
        tail = " ;; " + paren(optionalCell("anydata")) + "?";
    }
    return "map({ " + " ; ".'join(...fields) + tail + " })";
}

// Every object has every member, as in nBallerina; one not in the type is any field or method.
function objectSstt(Cx cx, s:ObjectTypeDesc typeDesc) returns Sstt|Unsupported {
    if typeDesc.members.length() == 0 {
        return "obj(any)";
    }
    Sstt[] members = [];
    foreach var member in typeDesc.members {
        Sstt t = check typeDescSstt(cx, member.td);
        members.push(label(member.name) + " : " + cell(member is s:FieldMemberDesc ? "fld(" + cell(t) + ")" : "mth(" + t + ")"));
    }
    return "obj(map({ " + " ; ".'join(...members) + " ;; objectMember }))";
}

function functionSstt(Cx cx, s:FunctionTypeDesc typeDesc) returns Sstt|Unsupported {
    Sstt[] params = [];
    Sstt? rest = ();
    foreach var param in typeDesc.params {
        Sstt t = paren(check typeDescSstt(cx, param.td));
        if param.isRest {
            rest = t;
        }
        else {
            params.push(t);
        }
    }
    s:TypeDesc? ret = typeDesc.ret;
    return "lst(" + cons(cx, params, rest) + ") -> " + paren(ret == () ? "nil" : check typeDescSstt(cx, ret));
}

// A list of members, then any number of rest members, as cons cells ending in lend.
function cons(Cx cx, Sstt[] members, Sstt? rest) returns Sstt {
    Sstt t = "lend";
    if rest != () {
        t = helperVar(cx);
        cx.equations.push([t, "lend | (" + paren(rest) + ", " + t + ")"]);
    }
    foreach Sstt m in members.reverse() {
        t = "(" + paren(m) + ", " + t + ")";
    }
    return t;
}

// The sequences of zero or more items of a type; text items are never adjacent, since they are merged.
function xmlSequence(Sstt items) returns Sstt {
    Sstt text = paren(items) + " & xml(xtext)";
    Sstt nonText = paren(items) + " \\ xml(xtext)";
    return string `(xml(lend) | ${items} | xml((${text}, (${nonText}, n)) | (${nonText}, (${text}, t)) | (${nonText}, (${nonText}, n)))`
        + string ` where n = lend | (${text}, t) | (${nonText}, n) and t = lend | (${nonText}, n))`;
}

// A mutable member.
function cell(Sstt t) returns Sstt {
    return paren(t) + " | rw(" + t + ")";
}

// A mutable field that may be absent; opt is the ability to remove it.
function optionalCell(Sstt t) returns Sstt {
    return paren(t) + " | rw(" + t + ") | opt(" + t + ")";
}

// A new variable for t in the where group of the definition.
function helper(Cx cx, Sstt t) returns string {
    string v = helperVar(cx);
    cx.equations.push([v, t]);
    return v;
}

// The variable that the next equation of the definition defines.
function helperVar(Cx cx) returns string {
    return string `h${cx.equations.length()}_${defnVar(cx.name)}`;
}

function defnVar(string name) returns string {
    return ident("u", name);
}

function label(string name) returns string {
    return ident("l", name);
}

// An SSTT identifier for an arbitrary string; distinct strings give distinct identifiers.
function ident(string prefix, string s) returns string {
    if re `[A-Za-z0-9_]*`.isFullMatch(s) {
        return prefix + "_" + s;
    }
    return prefix + "x_" + s.toBytes().toBase16();
}

function paren(Sstt t) returns Sstt {
    return "(" + t + ")";
}

type ConstValue int|string|boolean|()|float|decimal;

function singleton(ConstValue v) returns Sstt {
    if v is int {
        return v.toString();
    }
    else if v is string {
        int[] cps = v.toCodePointInts();
        return cps.length() == 1 ? string `chr(${cps[0]})` : string `str(${ident("s", v)})`;
    }
    else if v is boolean {
        return v.toString();
    }
    else if v is () {
        return "nil";
    }
    else if v is float {
        // All NaNs are one value, and the zeros have the same shape
        float f = v.isNaN() ? floats:NaN : (v == 0.0 ? 0.0 : v);
        int bits = f.toBitsInt();
        return string `flt(f_${bits < 0 ? "m" + (-bits).toHexString() : bits.toHexString()})`;
    }
    return string `dec(${decimalAtom(v)})`;
}

// The shape of a decimal ignores its precision, so trailing zeros are dropped.
function decimalAtom(decimal d) returns string {
    string str = d.toString();
    boolean negative = str.startsWith("-");
    string digits = negative ? str.substring(1) : str;
    int exp = 0;
    int? e = digits.indexOf("E");
    if e != () {
        string expDigits = digits.substring(e + 1);
        exp = checkpanic int:fromString(expDigits.startsWith("+") ? expDigits.substring(1) : expDigits);
        digits = digits.substring(0, e);
    }
    int? point = digits.indexOf(".");
    if point != () {
        exp -= digits.length() - point - 1;
        digits = digits.substring(0, point) + digits.substring(point + 1);
    }
    while digits.length() > 1 && digits.startsWith("0") {
        digits = digits.substring(1);
    }
    if digits == "0" {
        return "d_0";
    }
    while digits.endsWith("0") {
        digits = digits.substring(0, digits.length() - 1);
        exp += 1;
    }
    return string `d_${negative ? "m" : ""}${digits}e${exp < 0 ? "m" : ""}${exp.abs()}`;
}

function constValue(Module mod, s:Expr expr) returns ConstValue|Unsupported {
    if expr is s:LiteralExpr {
        return expr.value;
    }
    else if expr is s:IntLiteralExpr {
        int|error n = s:intFromIntLiteral(expr.base, expr.digits);
        return n is int ? n : error Unsupported("int literal out of range");
    }
    else if expr is s:FpLiteralExpr {
        float|decimal|error v = expr.typeSuffix == s:DECIMAL_TYPE_SUFFIX ? decimal:fromString(expr.untypedLiteral)
                                                                          : float:fromString(expr.untypedLiteral);
        return v is error ? error Unsupported("floating point literal") : v;
    }
    else if expr is s:UnaryExpr && expr.op == "-" {
        ConstValue v = check constValue(mod, expr.operand);
        if v is int && v != int:MIN_VALUE {
            return -v;
        }
        else if v is float {
            return -v;
        }
        else if v is decimal {
            return -v;
        }
    }
    else if expr is s:VarRefExpr && expr.prefix == () {
        s:ConstDefn? c = mod.consts[expr.name];
        if c != () {
            return constValue(mod, c.expr);
        }
    }
    return error Unsupported("constant expression");
}
