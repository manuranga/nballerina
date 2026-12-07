// Parses the grammar notation described in docs/grammar.md.

type SyntaxError distinct error<record {| int line; |}>;

type Production readonly & record {|
    string name;
    Rhs rhs;
    int line;
|};

type Rhs Terminal|CharRange|Ref|Seq|Choice|Option|Repeat|Complement|Difference;

const TERMINAL = "terminal";
const CHAR_RANGE = "charRange";
const REF = "ref";
const SEQ = "seq";
const CHOICE = "choice";
const OPTION = "option";
const REPEAT = "repeat";
const COMPLEMENT = "complement";
const DIFFERENCE = "difference";

type Terminal readonly & record {|
    TERMINAL kind = TERMINAL;
    string text;
    // Not a reserved keyword (NR in the spec)
    boolean nr = false;
|};

type CharRange readonly & record {|
    CHAR_RANGE kind = CHAR_RANGE;
    int min;
    int max;
|};

type Ref readonly & record {|
    REF kind = REF;
    string name;
|};

type Seq readonly & record {|
    SEQ kind = SEQ;
    Rhs[] members;
|};

type Choice readonly & record {|
    CHOICE kind = CHOICE;
    Rhs[] alternatives;
|};

type Option readonly & record {|
    OPTION kind = OPTION;
    Rhs body;
|};

type Repeat readonly & record {|
    REPEAT kind = REPEAT;
    Rhs body;
    0|1 min;
|};

// `^x`: any single character not matching x
type Complement readonly & record {|
    COMPLEMENT kind = COMPLEMENT;
    Rhs body;
|};

// `x but not y`
type Difference readonly & record {|
    DIFFERENCE kind = DIFFERENCE;
    Rhs body;
    Rhs except;
|};

type Lexeme readonly & record {|
    LexemeKind kind;
    string text;
    int line;
|};

type LexemeKind "name"|"terminal"|"op"|"end";

function parseGrammar(string text) returns Production[]|SyntaxError {
    Parser p = { lexemes: check scanNotation(text) };
    Production[] prods = [];
    while peek(p).kind != "end" {
        Lexeme name = check expect(p, "name");
        _ = check expect(p, "op", ":=");
        prods.push({ name: name.text, rhs: check parseRhs(p), line: name.line });
    }
    return prods;
}

type Parser record {|
    Lexeme[] lexemes;
    int i = 0;
|};

function parseRhs(Parser p) returns Rhs|SyntaxError {
    Rhs body = check parseChoice(p);
    if isName(p, "but") {
        p.i += 1;
        if !isName(p, "not") {
            return syntaxError(peek(p), "expected `not` after `but`");
        }
        p.i += 1;
        return <Difference>{ body, except: check parseChoice(p) };
    }
    return body;
}

function parseChoice(Parser p) returns Rhs|SyntaxError {
    Rhs[] alternatives = [check parseSeq(p)];
    while isOp(p, "|") {
        p.i += 1;
        alternatives.push(check parseSeq(p));
    }
    return alternatives.length() == 1 ? alternatives[0] : <Choice>{ alternatives: alternatives.cloneReadOnly() };
}

function parseSeq(Parser p) returns Rhs|SyntaxError {
    Rhs[] members = [];
    while startsPrimary(p) {
        members.push(check parseItem(p));
    }
    if members.length() == 0 {
        return syntaxError(peek(p), "expected a symbol");
    }
    return members.length() == 1 ? members[0] : <Seq>{ members: members.cloneReadOnly() };
}

function startsPrimary(Parser p) returns boolean {
    Lexeme t = peek(p);
    match t.kind {
        "terminal" => {
            return true;
        }
        "name" => {
            Lexeme next = p.lexemes[p.i + 1];
            return t.text != "but" && !(next.kind == "op" && next.text == ":=");
        }
        "op" => {
            return t.text == "(" || t.text == "[" || t.text == "^";
        }
    }
    return false;
}

function parseItem(Parser p) returns Rhs|SyntaxError {
    Rhs r = check parsePrimary(p);
    while true {
        if isOp(p, "?") {
            r = <Option>{ body: r };
        }
        else if isOp(p, "*") {
            r = <Repeat>{ body: r, min: 0 };
        }
        else if isOp(p, "+") {
            r = <Repeat>{ body: r, min: 1 };
        }
        else {
            return r;
        }
        p.i += 1;
    }
}

function parsePrimary(Parser p) returns Rhs|SyntaxError {
    Lexeme t = peek(p);
    p.i += 1;
    if t.kind == "name" {
        return <Ref>{ name: t.text };
    }
    if t.kind == "terminal" {
        if isOp(p, "NR") {
            p.i += 1;
            return <Terminal>{ text: t.text, nr: true };
        }
        if !isOp(p, "..") {
            return <Terminal>{ text: t.text };
        }
        p.i += 1;
        return <CharRange>{ min: check codePoint(t), max: check codePoint(check expect(p, "terminal")) };
    }
    match t.text {
        "^" => {
            return <Complement>{ body: check parsePrimary(p) };
        }
        "(" => {
            Rhs r = check parseChoice(p);
            _ = check expect(p, "op", ")");
            return r;
        }
        "[" => {
            Rhs r = check parseChoice(p);
            _ = check expect(p, "op", "]");
            return <Option>{ body: r };
        }
    }
    return syntaxError(t, string `unexpected ${t.text}`);
}

// Writes rhs in the notation, with parentheses only where they are needed.
function rhsText(Rhs rhs) returns string {
    if rhs is Terminal {
        return (rhs.text.includes("\"") ? "'" + rhs.text + "'" : "\"" + rhs.text + "\"") + (rhs.nr ? "NR" : "");
    }
    if rhs is CharRange {
        return string `0x${rhs.min.toHexString().toUpperAscii()} .. 0x${rhs.max.toHexString().toUpperAscii()}`;
    }
    if rhs is Ref {
        return rhs.name;
    }
    if rhs is Seq {
        return " ".'join(...from Rhs m in rhs.members select m is Choice ? "(" + rhsText(m) + ")" : rhsText(m));
    }
    if rhs is Choice {
        return " | ".'join(...from Rhs a in rhs.alternatives select rhsText(a));
    }
    if rhs is Option {
        return "[" + rhsText(rhs.body) + "]";
    }
    if rhs is Repeat {
        return atomText(rhs.body) + (rhs.min == 0 ? "*" : "+");
    }
    if rhs is Complement {
        return "^" + atomText(rhs.body);
    }
    return rhsText(rhs.body) + " but not " + rhsText(rhs.except);
}

function atomText(Rhs rhs) returns string => rhs is Seq|Choice ? "(" + rhsText(rhs) + ")" : rhsText(rhs);

function codePoint(Lexeme t) returns int|SyntaxError {
    int[] cps = t.text.toCodePointInts();
    if cps.length() != 1 {
        return syntaxError(t, "range bound must be a single character");
    }
    return cps[0];
}

function peek(Parser p) returns Lexeme => p.lexemes[p.i];

function isOp(Parser p, string text) returns boolean {
    Lexeme t = peek(p);
    return t.kind == "op" && t.text == text;
}

function isName(Parser p, string text) returns boolean {
    Lexeme t = peek(p);
    return t.kind == "name" && t.text == text;
}

function expect(Parser p, LexemeKind kind, string? text = ()) returns Lexeme|SyntaxError {
    Lexeme t = peek(p);
    if t.kind != kind || (text != () && t.text != text) {
        return syntaxError(t, string `expected ${text ?: kind}`);
    }
    p.i += 1;
    return t;
}

// A hex character such as 0xA is returned as a terminal.
function scanNotation(string text) returns Lexeme[]|SyntaxError {
    Lexeme[] lexemes = [];
    int line = 1;
    int[] cps = text.toCodePointInts();
    int i = 0;
    while i < cps.length() {
        int c = cps[i];
        string ch = cp(c);
        if c == 0xA {
            line += 1;
            i += 1;
        }
        else if ch == " " || ch == "\t" || ch == "\r" {
            i += 1;
        }
        else if ch == "0" && i + 1 < cps.length() && cp(cps[i + 1]) == "x" {
            int j = scanWhile(cps, i + 2, isHexDigit);
            int|error n = int:fromHexString(substring(cps, i + 2, j));
            if n is error || j == i + 2 {
                return error SyntaxError("bad hex character", line = line);
            }
            lexemes.push({ kind: "terminal", text: cp(n), line });
            i = j;
        }
        else if isNameStart(c) {
            int j = scanWhile(cps, i, isNameChar);
            lexemes.push({ kind: "name", text: substring(cps, i, j), line });
            i = j;
        }
        else if ch == "\"" || ch == "'" {
            int j = i + 1;
            while j < cps.length() && cps[j] != c && cps[j] != 0xA {
                j += 1;
            }
            if j == cps.length() || cps[j] != c || j == i + 1 {
                return error SyntaxError("unterminated terminal", line = line);
            }
            lexemes.push({ kind: "terminal", text: substring(cps, i + 1, j), line });
            i = j + 1;
            if substring(cps, i, i + 2) == "NR" && !(i + 2 < cps.length() && isNameChar(cps[i + 2])) {
                lexemes.push({ kind: "op", text: "NR", line });
                i += 2;
            }
        }
        else {
            string op = substring(cps, i, i + 2);
            if op != ":=" && op != ".." {
                op = ch;
                if "|[]()?*+^".indexOf(op) == () {
                    return error SyntaxError(string `unexpected character ${op}`, line = line);
                }
            }
            lexemes.push({ kind: "op", text: op, line });
            i += op.length();
        }
    }
    lexemes.push({ kind: "end", text: "end of grammar", line });
    return lexemes;
}

function scanWhile(int[] cps, int begin, function (int) returns boolean f) returns int {
    int i = begin;
    while i < cps.length() && f(cps[i]) {
        i += 1;
    }
    return i;
}

function syntaxError(Lexeme t, string msg) returns SyntaxError {
    return error SyntaxError(msg, line = t.line);
}

function isNameStart(int c) returns boolean => isAsciiLetter(c);

function isNameChar(int c) returns boolean => isAsciiLetter(c) || isDigit(c) || c == 0x2D;

function isAsciiLetter(int c) returns boolean => (c >= 0x41 && c <= 0x5A) || (c >= 0x61 && c <= 0x7A);

function isDigit(int c) returns boolean => c >= 0x30 && c <= 0x39;

function isHexDigit(int c) returns boolean => isDigit(c) || (c >= 0x41 && c <= 0x46) || (c >= 0x61 && c <= 0x66);

function cp(int c) returns string => checkpanic string:fromCodePointInt(c);

function substring(int[] cps, int begin, int end) returns string {
    return checkpanic string:fromCodePointInts(cps.slice(begin, int:min(end, cps.length())));
}
