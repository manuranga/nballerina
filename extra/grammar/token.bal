// Splits Ballerina source into tokens: words, numbers, string literals, byte array literals,
// documentation strings and single punctuation characters. Multi-character terminals such as `>>=` are matched
// against joined punctuation tokens, so that `map<map<int>>` needs no special case.
// A backtick string is split as BacktickString is defined: see templateTokens.
function sourceTokens(string src) returns Token[] {
    Token[] tokens = [];
    _ = addTokens(src.toCodePointInts(), 0, 1, tokens, false);
    return tokens;
}

// Adds the tokens of cps from begin; in an interpolation, stops before the `}` that ends it.
// Returns the index and the line where it stopped.
function addTokens(int[] cps, int begin, int beginLine, Token[] tokens, boolean interpolation) returns [int, int] {
    boolean joined = false;
    // Only white space since the start of the line
    boolean lineStart = !interpolation;
    int line = beginLine;
    int depth = 0;
    int i = begin;
    while i < cps.length() {
        int c = cps[i];
        int j;
        boolean punct = false;
        if c == 0x20 || c == 0x9 || c == 0xA || c == 0xD {
            joined = false;
            lineStart = lineStart || c == 0xA;
            line += c == 0xA ? 1 : 0;
            i += 1;
            continue;
        }
        else if c == 0x2F && at(cps, i + 1) == 0x2F {
            joined = false;
            i = scanWhile(cps, i, x => x != 0xA);
            continue;
        }
        else if c == 0x60 {
            [i, line] = addTemplateTokens(cps, i, line, tokens, joined);
            joined = true;
            lineStart = false;
            continue;
        }
        else if c == 0x23 && lineStart {
            j = documentationEnd(cps, i);
        }
        else if isDigit(c) || (c == 0x2E && isDigit(at(cps, i + 1))) {
            j = numberEnd(cps, i);
        }
        else if isWordStart(c) {
            j = wordEnd(cps, i + 1);
            int k = scanWhile(cps, j, x => isOneOf(x, " \t\n\r"));
            if at(cps, k) == 0x60 && ["base16", "base64"].indexOf(substring(cps, i, j)) != () {
                j = quotedEnd(cps, k);
            }
        }
        else if c == 0x22 {
            j = quotedEnd(cps, i);
        }
        else {
            if interpolation && c == 0x7D && depth == 0 {
                return [i, line];
            }
            depth += c == 0x7B ? 1 : c == 0x7D ? -1 : 0;
            j = i + 1;
            punct = true;
        }
        tokens.push({ text: substring(cps, i, j), joined, punct, line, offset: i });
        line += cps.slice(i, j).filter(x => x == 0xA).length();
        joined = true;
        lineStart = false;
        i = j;
    }
    return [i, line];
}

// Adds the tokens of the backtick string at begin, as BacktickString is defined: `"`"`, then for each
// character outside interpolations a token, except that a run of `$` before a character other than
// `{`, `` ` `` or `$` is one token with it, and before `{` is a token for each `$` but the last then
// `"${"`, the tokens of the expression, and `"}"`. Returns the index after it and the line there.
function addTemplateTokens(int[] cps, int begin, int beginLine, Token[] tokens, boolean joined) returns [int, int] {
    int line = beginLine;
    tokens.push({ text: "`", joined, punct: true, line, offset: begin });
    int i = begin + 1;
    while i < cps.length() && cps[i] != 0x60 {
        int end = cps[i] == 0x24 ? scanWhile(cps, i, x => x == 0x24) : i;
        int next = at(cps, end);
        if cps[i] == 0x24 && (next == 0x7B || next == 0x60 || next == -1) {
            foreach int k in i ..< (next == 0x7B ? end - 1 : end) {
                tokens.push({ text: "$", joined: true, punct: false, line, offset: k });
            }
            if next != 0x7B {
                i = end;
                continue;
            }
            tokens.push({ text: "${", joined: true, punct: true, line, offset: end - 1 });
            [i, line] = addTokens(cps, end + 1, line, tokens, true);
            if i < cps.length() {
                tokens.push({ text: "}", joined: false, punct: true, line, offset: i });
                i += 1;
            }
            continue;
        }
        tokens.push({ text: substring(cps, i, end + 1), joined: true, punct: false, line, offset: i, inTemplate: true });
        line += cps[end] == 0xA ? 1 : 0;
        i = end + 1;
    }
    if i < cps.length() {
        tokens.push({ text: "`", joined: true, punct: true, line, offset: i });
        i += 1;
    }
    return [i, line];
}

// The end of the documentation lines starting at begin, after the newline of the last; a line is
// documentation if its first character other than a space or tab is `#`.
function documentationEnd(int[] cps, int begin) returns int {
    int i = begin;
    while true {
        i = int:min(scanWhile(cps, i, x => x != 0xA) + 1, cps.length());
        int next = scanWhile(cps, i, x => x == 0x20 || x == 0x9);
        if at(cps, next) != 0x23 {
            return i;
        }
    }
}

function isWordStart(int c) returns boolean => isAsciiLetter(c) || c == 0x5F || c == 0x27 || c == 0x5C || c > 0x7F;

function wordEnd(int[] cps, int begin) returns int {
    int i = begin;
    while i < cps.length() {
        int c = cps[i];
        if c == 0x5C {
            i += 2;
        }
        else if isAsciiLetter(c) || isDigit(c) || c == 0x5F || c > 0x7F {
            i += 1;
        }
        else {
            break;
        }
    }
    return int:min(i, cps.length());
}

// Approximates the longest floating-point-literal or int-literal; the grammar decides which it is.
function numberEnd(int[] cps, int begin) returns int {
    boolean hex = at(cps, begin) == 0x30 && (at(cps, begin + 1) == 0x78 || at(cps, begin + 1) == 0x58);
    function (int) returns boolean digit = hex ? isHexDigit : isDigit;
    int i = scanWhile(cps, hex ? begin + 2 : begin, digit);
    if at(cps, i) == 0x2E && digit(at(cps, i + 1)) {
        i = scanWhile(cps, i + 1, digit);
    }
    if isOneOf(at(cps, i), hex ? "pP" : "eE") {
        int j = isOneOf(at(cps, i + 1), "+-") ? i + 2 : i + 1;
        if isDigit(at(cps, j)) {
            i = scanWhile(cps, j, isDigit);
        }
    }
    if !hex && isOneOf(at(cps, i), "fFdD") {
        i += 1;
    }
    return i;
}

// The end of a string literal or backtick string; interpolations in a backtick string are not tokenized.
function quotedEnd(int[] cps, int begin) returns int {
    int quote = cps[begin];
    int i = begin + 1;
    while i < cps.length() && cps[i] != quote && !(quote == 0x22 && cps[i] == 0xA) {
        i += cps[i] == 0x5C && quote == 0x22 ? 2 : 1;
    }
    return i < cps.length() && cps[i] == quote ? i + 1 : i;
}

// Returns -1 past the end.
function at(int[] cps, int i) returns int => i < cps.length() ? cps[i] : -1;

function isOneOf(int c, string chars) returns boolean => c >= 0 && chars.includes(cp(c));
