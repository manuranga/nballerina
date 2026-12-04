type Sentence readonly & record {|
    string production;
    int alt;
    string text;
|};

// Returns sentences of root that together use every alternative of every nonterminal reachable
// from root (each choice of an optional or repeated part is an alternative), and every alternative of
// every nonterminal in each position where it occurs in an alternative. Each sentence is the smallest
// that does so.
function coverage(Bnf b, string root) returns Sentence[] {
    map<string[]> min = minimalYields(b);
    map<[string[], string[]]> contexts = minimalContexts(b, root, min);
    string sep = b.lexical.hasKey(root) ? "" : " ";
    Sentence[] sentences = [];
    map<true> seen = {};
    foreach string name in contexts.keys() {
        var [before, after] = contexts.get(name);
        Symbol[][] alternatives = b.rules.get(name);
        foreach int alt in 0 ..< alternatives.length() {
            Symbol[] a = alternatives[alt];
            string[][] yields = [];
            string[]? y = yield(b, min, a);
            if y != () {
                yields.push(y);
            }
            foreach int k in 0 ..< a.length() {
                Symbol sym = a[k];
                string[]? pre = yield(b, min, a.slice(0, k));
                string[]? post = yield(b, min, a.slice(k + 1));
                if sym is string && pre != () && post != () {
                    foreach Symbol[] child in b.rules.get(sym) {
                        string[]? c = yield(b, min, child);
                        if c != () {
                            yields.push([...pre, ...c, ...post]);
                        }
                    }
                }
            }
            foreach string[] middle in yields {
                string text = sep.'join(...[...before, ...middle, ...after]);
                if !seen.hasKey(text) {
                    seen[text] = true;
                    sentences.push({ production: productionName(name), alt, text });
                }
            }
        }
    }
    return sentences;
}

// The shortest yield of each productive nonterminal, as a list of tokens (characters for lexical nonterminals).
function minimalYields(Bnf b) returns map<string[]> {
    map<string[]> min = {};
    boolean changed = true;
    while changed {
        changed = false;
        foreach var [name, alternatives] in b.rules.entries() {
            foreach Symbol[] a in alternatives {
                string[]? y = yield(b, min, a);
                string[]? m = min[name];
                if y != () && !(b.lexical.hasKey(name) && isReserved(b, y)) && (m == () || y.length() < m.length()) {
                    min[name] = y;
                    changed = true;
                }
            }
        }
    }
    return min;
}

// A reserved keyword is not a sample of a token class such as identifier.
function isReserved(Bnf b, string[] pieces) returns boolean => b.reserved.hasKey("".'join(...pieces));

// The shortest yields that can surround each nonterminal reachable from root.
function minimalContexts(Bnf b, string root, map<string[]> min) returns map<[string[], string[]]> {
    map<[string[], string[]]> contexts = { [root]: [[], []] };
    boolean changed = true;
    while changed {
        changed = false;
        foreach string name in contexts.keys() {
            var [before, after] = contexts.get(name);
            foreach Symbol[] a in b.rules.get(name) {
                foreach int k in 0 ..< a.length() {
                    Symbol sym = a[k];
                    string[]? pre = yield(b, min, a.slice(0, k));
                    string[]? post = yield(b, min, a.slice(k + 1));
                    if sym is string && pre != () && post != () {
                        [string[], string[]] c = [[...before, ...pre], [...post, ...after]];
                        [string[], string[]]? current = contexts[sym];
                        if current == () || contextLength(c) < contextLength(current) {
                            contexts[sym] = c;
                            changed = true;
                        }
                    }
                }
            }
        }
    }
    return contexts;
}

function contextLength([string[], string[]] c) returns int => c[0].length() + c[1].length();

// Returns () if a nonterminal in syms has no yield yet.
function yield(Bnf b, map<string[]> min, Symbol[] syms) returns string[]? {
    string[] pieces = [];
    foreach Symbol sym in syms {
        if sym is string {
            string[]? m = min[sym];
            if m == () {
                return ();
            }
            pieces.push(...m);
        }
        else if sym is Terminal {
            pieces.push(sym.text);
        }
        else if sym is CharSet {
            pieces.push(sampleChar(sym));
        }
        else {
            string[]? m = min[sym.name];
            if m == () {
                return ();
            }
            pieces.push("".'join(...m));
        }
    }
    return pieces;
}

// Prefers a printable ASCII character, then a letter outside ASCII.
function sampleChar(CharSet set) returns string {
    int[] candidates = [0x61, ...from Range r in set.ranges select r[0], ...from int c in 0x21 ... 0x7E select c, 0xC0];
    foreach int c in candidates {
        if isInCharSet(set, cp(c)) {
            return cp(c);
        }
    }
    return cp(set.ranges[0][0]);
}
