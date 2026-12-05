// Splits Ballerina source into tokens: words, numbers, string literals, backtick strings,
// documentation strings and single punctuation characters. Multi-character terminals such as `>>=` are matched
// against joined punctuation tokens, so that `map<map<int>>` needs no special case.
function sourceTokens(string src) returns Token[] {
    int[] cps = src.toCodePointInts();
    Token[] tokens = [];
    boolean joined = false;
    // Only white space since the start of the line
    boolean lineStart = true;
    int line = 1;
    int i = 0;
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
        else if c == 0x23 && lineStart {
            j = documentationEnd(cps, i);
        }
        else if isDigit(c) || (c == 0x2E && isDigit(at(cps, i + 1))) {
            j = numberEnd(cps, i);
        }
        else if isWordStart(c) {
            j = wordEnd(cps, i + 1);
        }
        else if c == 0x22 || c == 0x60 {
            j = quotedEnd(cps, i);
        }
        else {
            j = i + 1;
            punct = true;
        }
        tokens.push({ text: substring(cps, i, j), joined, punct, line, offset: i });
        line += cps.slice(i, j).filter(x => x == 0xA).length();
        joined = true;
        lineStart = false;
        i = j;
    }
    return tokens;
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
