// A grammar is turned into BNF for recognition and generation.
// Each nonterminal is either lexical, matched against the characters of a token,
// or syntactic, matched against tokens; a reference from a syntactic production to a
// lexical nonterminal is a TokenClass. Only lower-case syntactic productions have alternatives.

type Bnf record {|
    map<Symbol[][]> rules = {};
    // For each rule, the alternative of the grammar that each of its alternatives derives, if any
    map<Alt?[]> alts = {};
    // A nonterminal maps to the nonterminal that it must not match (from `but not`)
    map<string> exceptions = {};
    map<true> lexical;
    map<true> nullable = {};
    map<true> reserved;
    // Lexical nonterminals that refer to identifier, which a reserved keyword is not
    map<true> identifiers;
    // Whether each lexical nonterminal matches each text scanned, keyed by name and text
    map<boolean> lexicalMatches = {};
    int freshCount = 0;
|};

// An alternative of a syntactic production, or of an optional, repeated or grouped part of one.
// Its id is the name of the production, then the index of the alternative, and then for each part
// that contains it, the index of the part in its sequence and of the alternative in the part.
type Alt readonly & record {|
    string id;
    Rhs rhs;
|};

type Symbol string|Scan;

type Scan Terminal|CharSet|TokenClass;

const CHAR_SET = "charSet";
const TOKEN_CLASS = "tokenClass";

type CharSet readonly & record {|
    CHAR_SET kind = CHAR_SET;
    Range[] ranges;
    boolean negated = false;
|};

type Range readonly & [int, int];

type TokenClass readonly & record {|
    TOKEN_CLASS kind = TOKEN_CLASS;
    string name;
|};

function bnf(map<Rhs> defs) returns Bnf|error {
    map<true> lexical = lexicalNames(defs);
    Bnf b = { lexical, reserved: reservedKeywords(defs), identifiers: identifierNames(defs, lexical) };
    foreach var [name, rhs] in defs.entries() {
        check addRules(b, defs, name, rhs, b.lexical.hasKey(name) || isUpperCase(name) ? () : name);
    }
    b.nullable = nullableNames(b.rules);
    return b;
}

// The alternatives of rhs are given ids under path, unless it is ().
function addRules(Bnf b, map<Rhs> defs, string name, Rhs rhs, string? path) returns error? {
    if rhs is Difference {
        string except = freshName(b, name);
        check addRules(b, defs, except, rhs.except, ());
        b.exceptions[name] = except;
        return addRules(b, defs, name, rhs.body, path);
    }
    Rhs[] alternatives = rhs is Choice ? rhs.alternatives : [rhs];
    Symbol[][] rules = [];
    Alt?[] alts = [];
    foreach int i in 0 ..< alternatives.length() {
        string? id = subPath(path, i);
        rules.push(check symbols(b, defs, name, alternatives[i], id));
        alts.push(alt(id, alternatives[i]));
    }
    b.rules[name] = rules;
    b.alts[name] = alts;
}

function symbols(Bnf b, map<Rhs> defs, string name, Rhs rhs, string? path) returns Symbol[]|error {
    Rhs[] members = rhs is Seq ? rhs.members : [rhs];
    Symbol[] syms = [];
    foreach int k in 0 ..< members.length() {
        syms.push(check symbol(b, defs, name, members[k], subPath(path, k)));
    }
    return syms;
}

function subPath(string? path, int i) returns string? => path == () ? () : string `${path}/${i + 1}`;

function alt(string? id, Rhs rhs) returns Alt? => id == () ? () : { id, rhs };

function symbol(Bnf b, map<Rhs> defs, string name, Rhs rhs, string? path) returns Symbol|error {
    if rhs is Terminal {
        return rhs;
    }
    if rhs is CharRange {
        return <CharSet>{ ranges: [[rhs.min, rhs.max]] };
    }
    if rhs is Complement {
        return <CharSet>{ ranges: (check charRanges(defs, rhs.body)).cloneReadOnly(), negated: true };
    }
    if rhs is Ref {
        return b.lexical.hasKey(rhs.name) && !b.lexical.hasKey(name) ? <TokenClass>{ name: rhs.name } : rhs.name;
    }
    if rhs is Difference {
        return error(string `${"but not"} must be at the top level of ${name}`);
    }
    string fresh = freshName(b, name);
    if rhs is Option {
        check addRules(b, defs, fresh, rhs.body, path);
        b.rules.get(fresh).push([]);
        b.alts.get(fresh).push(());
    }
    else if rhs is Repeat {
        // A repeated choice is a group, so that its alternatives are those of the part
        boolean group = rhs.body is Choice;
        Symbol[] body = group ? [check symbol(b, defs, name, rhs.body, path)] : check symbols(b, defs, fresh, rhs.body, subPath(path, 0));
        Alt? a = group ? () : alt(subPath(path, 0), rhs.body);
        // Left recursion, since right recursion takes quadratic time in Earley
        b.rules[fresh] = [rhs.min == 0 ? [] : body, [fresh, ...body]];
        b.alts[fresh] = [rhs.min == 0 ? () : a, a];
    }
    else {
        check addRules(b, defs, fresh, rhs, path);
    }
    return fresh;
}

// A fresh name keeps the name of its production before the `#`.
function freshName(Bnf b, string name) returns string {
    b.freshCount += 1;
    string base = productionName(name);
    if b.lexical.hasKey(base) {
        b.lexical[base + "#" + b.freshCount.toString()] = true;
    }
    return base + "#" + b.freshCount.toString();
}

function productionName(string name) returns string {
    int? i = name.indexOf("#");
    return i == () ? name : name.substring(0, i);
}

function charRanges(map<Rhs> defs, Rhs rhs) returns Range[]|error {
    if rhs is Terminal && rhs.text.length() == 1 {
        int c = rhs.text.toCodePointInts()[0];
        return [[c, c]];
    }
    if rhs is CharRange {
        return [[rhs.min, rhs.max]];
    }
    if rhs is Choice {
        Range[] ranges = [];
        foreach Rhs a in rhs.alternatives {
            ranges.push(...check charRanges(defs, a));
        }
        return ranges;
    }
    if rhs is Ref && defs.hasKey(rhs.name) {
        return charRanges(defs, defs.get(rhs.name));
    }
    return error("operand of ^ must be a character set");
}

// Upper-case nonterminals are lexical, as are lower-case ones defined only by lexical ones and characters,
// except those that refer to a syntactic nonterminal: `BacktickString` has `interpolation`.
function lexicalNames(map<Rhs> defs) returns map<true> {
    map<true> names = {};
    foreach var [name, rhs] in defs.entries() {
        Rhs[] terms = subterms(rhs);
        boolean lexical = isUpperCase(name);
        if !lexical && !terms.some(t => t is Ref && !isUpperCase(t.name)) {
            lexical = terms.some(t => t is Ref|CharRange|Complement);
        }
        if lexical {
            names[name] = true;
        }
    }
    boolean changed = true;
    while changed {
        changed = false;
        foreach string name in names.keys() {
            if subterms(defs.get(name)).some(t => t is Ref && defs.hasKey(t.name) && !names.hasKey(t.name)) {
                _ = names.remove(name);
                changed = true;
            }
        }
    }
    return names;
}

// Reserved keywords are the words used as terminals in syntactic productions, and never as NR.
// (The spec has `"join"NR`, but also `"join"` in special-method-name.)
function reservedKeywords(map<Rhs> defs) returns map<true> {
    map<true> lexical = lexicalNames(defs);
    map<boolean> words = {};
    foreach var [name, rhs] in defs.entries() {
        if !lexical.hasKey(name) {
            foreach Rhs t in subterms(rhs) {
                if t is Terminal && isWord(t.text) {
                    words[t.text] = (words[t.text] ?: true) && !t.nr;
                }
            }
        }
    }
    return map from var [word, reserved] in words.entries() where reserved select [word, true];
}

// Others can match a reserved keyword: a RestrictedIdentifier, such as `int` in `import ballerina/lang.int;`.
function identifierNames(map<Rhs> defs, map<true> lexical) returns map<true> {
    map<true> names = { identifier: true };
    boolean changed = true;
    while changed {
        changed = false;
        foreach string name in lexical.keys() {
            if !names.hasKey(name) && subterms(defs.get(name)).some(t => t is Ref && names.hasKey(t.name)) {
                names[name] = true;
                changed = true;
            }
        }
    }
    return names;
}

function nullableNames(map<Symbol[][]> rules) returns map<true> {
    map<true> nullable = {};
    boolean changed = true;
    while changed {
        changed = false;
        foreach var [name, alternatives] in rules.entries() {
            if !nullable.hasKey(name) && alternatives.some(a => a.every(s => s is string && nullable.hasKey(s))) {
                nullable[name] = true;
                changed = true;
            }
        }
    }
    return nullable;
}

function isUpperCase(string name) returns boolean {
    int c = name.toCodePointInts()[0];
    return c >= 0x41 && c <= 0x5A;
}

function isWord(string s) returns boolean {
    return s.toCodePointInts().every(c => isAsciiLetter(c) || c == 0x5F);
}
