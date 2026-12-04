// An Earley recognizer, with nullable nonterminals handled as in Aycock and Horspool,
// "Practical Earley Parsing" (2002).

type Token readonly & record {|
    string text;
    // No white space before
    boolean joined;
    boolean punct;
|};

type Item readonly & record {|
    string lhs;
    int alt;
    int dot;
    int origin;
|};

type Chart record {|
    Item[][] sets;
    map<true>[] keys;
    // For each set, the items waiting on each nonterminal
    map<Item[]>[] waiting;
|};

function recognizes(Bnf b, string root, Token[] tokens, string[] active = []) returns boolean {
    return failureIndex(b, root, tokens, active) == ();
}

// Returns the index of the first token that cannot be consumed, or () if the tokens match root.
// Active holds the exception checks in progress.
function failureIndex(Bnf b, string root, Token[] tokens, string[] active = []) returns int? {
    int n = tokens.length();
    Chart chart = {
        sets: from int _ in 0 ... n select [],
        keys: from int _ in 0 ... n select {},
        waiting: from int _ in 0 ... n select {}
    };
    map<boolean> exceptionCache = {};
    foreach int alt in 0 ..< b.rules.get(root).length() {
        addItem(b, chart, 0, { lhs: root, alt, dot: 0, origin: 0 });
    }
    int reached = 0;
    foreach int i in 0 ... n {
        Item[] set = chart.sets[i];
        if set.length() > 0 {
            reached = i;
        }
        int k = 0;
        while k < set.length() {
            Item item = set[k];
            k += 1;
            Symbol[] rhs = b.rules.get(item.lhs)[item.alt];
            if item.dot == rhs.length() {
                if !isExcepted(b, exceptionCache, active, item, i, tokens) {
                    foreach Item parent in chart.waiting[item.origin][item.lhs] ?: [] {
                        addItem(b, chart, i, advance(parent));
                    }
                }
                continue;
            }
            Symbol sym = rhs[item.dot];
            if sym is string {
                foreach int alt in 0 ..< b.rules.get(sym).length() {
                    addItem(b, chart, i, { lhs: sym, alt, dot: 0, origin: i });
                }
                if b.nullable.hasKey(sym) {
                    addItem(b, chart, i, advance(item));
                }
            }
            else {
                foreach int j in scanEnds(b, sym, tokens, i) {
                    addItem(b, chart, j, advance(item));
                }
            }
        }
    }
    foreach Item item in chart.sets[n] {
        if item.lhs == root && item.origin == 0 && item.dot == b.rules.get(root)[item.alt].length()
           && !isExcepted(b, exceptionCache, active, item, n, tokens) {
            return ();
        }
    }
    return reached;
}

function addItem(Bnf b, Chart chart, int i, Item item) {
    string key = string `${item.lhs} ${item.alt} ${item.dot} ${item.origin}`;
    if chart.keys[i].hasKey(key) {
        return;
    }
    chart.keys[i][key] = true;
    chart.sets[i].push(item);
    Symbol[] rhs = b.rules.get(item.lhs)[item.alt];
    if item.dot < rhs.length() {
        Symbol sym = rhs[item.dot];
        if sym is string {
            Item[]? waiting = chart.waiting[i][sym];
            if waiting == () {
                chart.waiting[i][sym] = [item];
            }
            else {
                waiting.push(item);
            }
        }
    }
}

function advance(Item item) returns Item {
    return { lhs: item.lhs, alt: item.alt, dot: item.dot + 1, origin: item.origin };
}

// Checking `X but not Y` against Y may need the same check again, for an X that cannot
// contribute to Y (such as array-member-type-descriptor); such a check fails.
function isExcepted(Bnf b, map<boolean> cache, string[] active, Item item, int end, Token[] tokens) returns boolean {
    string? except = b.exceptions[item.lhs];
    if except == () {
        return false;
    }
    string key = string `${item.lhs} ${item.origin} ${end}`;
    boolean? excepted = cache[key];
    if excepted != () {
        return excepted;
    }
    Token[] span = tokens.slice(item.origin, end);
    string activeKey = except + " " + " ".'join(...span.map(t => t.text));
    boolean e = active.indexOf(activeKey) != () || recognizes(b, except, span, [...active, activeKey]);
    cache[key] = e;
    return e;
}

// Returns the indices just after each way sym can consume tokens starting at i.
function scanEnds(Bnf b, Scan sym, Token[] tokens, int i) returns int[] {
    if i >= tokens.length() {
        return [];
    }
    if sym is CharSet {
        return isInCharSet(sym, tokens[i].text) ? [i + 1] : [];
    }
    if sym is Terminal {
        string text = tokens[i].text;
        int j = i + 1;
        while text.length() < sym.text.length() && j < tokens.length() && tokens[j].joined {
            text += tokens[j].text;
            j += 1;
        }
        return text == sym.text ? [j] : [];
    }
    if !tokens[i].punct {
        boolean matches = !b.reserved.hasKey(tokens[i].text) && recognizes(b, sym.name, charTokens(tokens[i].text));
        return matches ? [i + 1] : [];
    }
    int[] ends = [];
    string text = "";
    int j = i;
    while j < tokens.length() && tokens[j].punct && (j == i || tokens[j].joined) {
        text += tokens[j].text;
        j += 1;
        if recognizes(b, sym.name, charTokens(text)) {
            ends.push(j);
        }
    }
    return ends;
}

function isInCharSet(CharSet set, string text) returns boolean {
    int[] cps = text.toCodePointInts();
    if cps.length() != 1 {
        return false;
    }
    int c = cps[0];
    return set.ranges.some(r => c >= r[0] && c <= r[1]) != set.negated;
}

function charTokens(string text) returns Token[] {
    return from int c in text.toCodePointInts() select { text: cp(c), joined: true, punct: true };
}
