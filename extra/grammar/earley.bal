// An Earley recognizer, with nullable nonterminals handled as in Aycock and Horspool,
// "Practical Earley Parsing" (2002).

type Token readonly & record {|
    string text;
    // No white space before
    boolean joined;
    boolean punct;
    int line = 1;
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

function recognizes(Bnf b, string root, Token[] tokens) returns boolean => failureIndex(b, root, tokens) == ();

// Returns the index of the first token that cannot be consumed, or () if the tokens match root.
// For `X but not Y`, predicting X also predicts Y, and X is completed only once its set has no
// other work, and only if Y has not been completed over the same tokens.
function failureIndex(Bnf b, string root, Token[] tokens) returns int? {
    int n = tokens.length();
    Chart chart = {
        sets: from int _ in 0 ... n select [],
        keys: from int _ in 0 ... n select {},
        waiting: from int _ in 0 ... n select {}
    };
    foreach int alt in 0 ..< b.rules.get(root).length() {
        addItem(b, chart, 0, { lhs: root, alt, dot: 0, origin: 0 });
    }
    int reached = 0;
    foreach int i in 0 ... n {
        Item[] set = chart.sets[i];
        if set.length() > 0 {
            reached = i;
        }
        // Nonterminal and origin of each item completed in this set
        map<true> completed = {};
        Item[] deferred = [];
        int k = 0;
        while true {
            if k == set.length() {
                if deferred.length() == 0 {
                    break;
                }
                Item item = deferred.pop();
                if !completed.hasKey(string `${b.exceptions.get(item.lhs)} ${item.origin}`) {
                    complete(b, chart, completed, i, item);
                }
                continue;
            }
            Item item = set[k];
            k += 1;
            Symbol[] rhs = b.rules.get(item.lhs)[item.alt];
            if item.dot == rhs.length() {
                if b.exceptions.hasKey(item.lhs) {
                    deferred.push(item);
                }
                else {
                    complete(b, chart, completed, i, item);
                }
                continue;
            }
            Symbol sym = rhs[item.dot];
            if sym is string {
                predict(b, chart, i, sym);
                string? except = b.exceptions[sym];
                if except != () {
                    predict(b, chart, i, except);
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
        // Only the waiting items of a finished set are needed
        if i < n {
            chart.sets[i] = [];
            chart.keys[i] = {};
        }
    }
    foreach Item item in chart.sets[n] {
        if item.lhs == root && item.origin == 0 && item.dot == b.rules.get(root)[item.alt].length() {
            return ();
        }
    }
    return reached;
}

function predict(Bnf b, Chart chart, int i, string name) {
    foreach int alt in 0 ..< b.rules.get(name).length() {
        addItem(b, chart, i, { lhs: name, alt, dot: 0, origin: i });
    }
}

function complete(Bnf b, Chart chart, map<true> completed, int i, Item item) {
    completed[string `${item.lhs} ${item.origin}`] = true;
    foreach Item parent in chart.waiting[item.origin][item.lhs] ?: [] {
        addItem(b, chart, i, advance(parent));
    }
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
