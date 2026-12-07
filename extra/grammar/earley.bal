// An Earley recognizer, with nullable nonterminals handled as in Aycock and Horspool,
// "Practical Earley Parsing" (2002).

type Token readonly & record {|
    string text;
    // No white space before
    boolean joined;
    boolean punct;
    int line = 1;
    // Index of the first character in the source
    int offset = 0;
    // Part of a backtick string outside its interpolations, so not a reserved keyword
    boolean inTemplate = false;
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
    // For each nonterminal and origin, the alternative and end of each completed item
    map<[int, int][]> completions = {};
    // For each nonterminal and end, the origin of each completed item
    map<int[]> origins = {};
    // The last set with an item
    int reached = 0;
|};

function recognizes(Bnf b, string root, Token[] tokens) returns boolean => failureIndex(b, root, tokens) == ();

// Returns the index of the first token that cannot be consumed, or () if the tokens match root.
function failureIndex(Bnf b, string root, Token[] tokens) returns int? {
    Chart chart = earleyChart(b, root, tokens);
    return rootEnds(chart, root).indexOf(tokens.length()) == () ? chart.reached : ();
}

function rootEnds(Chart chart, string root) returns int[] {
    return from var [_, end] in chart.completions[string `${root} 0`] ?: [] select end;
}

// A node of a parse tree derives tokens[begin..<end] from alternative alt of name;
// it has a child for each nonterminal of the alternative.
type Node readonly & record {|
    string name;
    int alt;
    int begin;
    int end;
    Node[] children;
|};

// Returns a parse tree of tokens for root, or () if they do not match; for an ambiguous match, any tree.
function parse(Bnf b, string root, Token[] tokens) returns Node? {
    Derivation d = { b, tokens, chart: earleyChart(b, root, tokens) };
    return derive(d, root, 0, tokens.length());
}

// The nodes of a tree, in preorder. Iterative, since a long repetition gives a deep tree.
function treeNodes(Node root) returns Node[] {
    Node[] nodes = [];
    Node[] stack = [root];
    while stack.length() > 0 {
        Node n = stack.pop();
        nodes.push(n);
        int i = n.children.length();
        while i > 0 {
            i -= 1;
            stack.push(n.children[i]);
        }
    }
    return nodes;
}

type Derivation record {|
    Bnf b;
    Token[] tokens;
    Chart chart;
    // Keyed by name, begin and end; () when there is none, or while it is being derived
    map<Node?> nodes = {};
    // Keyed by name and begin, the index of the first completion with each end
    map<map<int>> firstEnds = {};
|};

function derive(Derivation d, string name, int begin, int end) returns Node? {
    string key = string `${name} ${begin} ${end}`;
    if d.nodes.hasKey(key) {
        return d.nodes.get(key);
    }
    d.nodes[key] = ();
    foreach var [alt, e] in d.chart.completions[string `${name} ${begin}`] ?: [] {
        if e == end {
            Node[] & readonly|() children = deriveSymbols(d, d.b.rules.get(name)[alt], begin, end);
            if children != () {
                Node node = { name, alt, begin, end, children };
                d.nodes[key] = node;
                return node;
            }
        }
    }
    return ();
}

function deriveSymbols(Derivation d, Symbol[] syms, int begin, int end) returns Node[] & readonly|() {
    if syms.length() == 0 {
        return begin == end ? [] : ();
    }
    Symbol sym = syms[0];
    if sym is string && syms.length() == 2 && syms[1] is string {
        return deriveSplit(d, sym, <string>syms[1], begin, end);
    }
    if sym is string {
        foreach var [_, e] in d.chart.completions[string `${sym} ${begin}`] ?: [] {
            Node? child = e <= end ? derive(d, sym, begin, e) : ();
            Node[] & readonly|() rest = child == () ? () : deriveSymbols(d, syms.slice(1), e, end);
            if child != () && rest != () {
                return [child, ...rest];
            }
        }
        return ();
    }
    foreach int e in scanEnds(d.b, sym, d.tokens, begin) {
        Node[] & readonly|() rest = e <= end ? deriveSymbols(d, syms.slice(1), e, end) : ();
        if rest != () {
            return rest;
        }
    }
    return ();
}

// Derives first over begin..<e and second over e..<end, choosing e as the general case does, by the order of the
// completions of first, but trying only the e where second ends at end: a long repetition is left recursive,
// so trying every e would take quadratic time.
function deriveSplit(Derivation d, string first, string second, int begin, int end) returns Node[] & readonly|() {
    string firstKey = string `${first} ${begin}`;
    map<int>? indices = d.firstEnds[firstKey];
    if indices == () {
        map<int> m = {};
        [int, int][] ends = d.chart.completions[firstKey] ?: [];
        foreach int k in 0 ..< ends.length() {
            string e = ends[k][1].toString();
            if !m.hasKey(e) {
                m[e] = k;
            }
        }
        d.firstEnds[firstKey] = m;
        indices = m;
    }
    map<int> firstIndices = <map<int>>indices;
    int[] splits = from int e in d.chart.origins[string `${second} ${end}`] ?: []
                   where e >= begin && firstIndices.hasKey(e.toString())
                   order by firstIndices.get(e.toString()) ascending
                   select e;
    foreach int e in splits {
        Node? child = derive(d, first, begin, e);
        Node? rest = child == () ? () : derive(d, second, e, end);
        if child != () && rest != () {
            return [child, rest];
        }
    }
    return ();
}

// For `X but not Y`, predicting X also predicts Y, and X is completed only once its set has no
// other work, and only if Y has not been completed over the same tokens.
function earleyChart(Bnf b, string root, Token[] tokens) returns Chart {
    int n = tokens.length();
    Chart chart = {
        sets: from int _ in 0 ... n select [],
        keys: from int _ in 0 ... n select {},
        waiting: from int _ in 0 ... n select {}
    };
    foreach int alt in 0 ..< b.rules.get(root).length() {
        addItem(b, chart, 0, { lhs: root, alt, dot: 0, origin: 0 });
    }
    foreach int i in 0 ... n {
        Item[] set = chart.sets[i];
        if set.length() > 0 {
            chart.reached = i;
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
    return chart;
}

function predict(Bnf b, Chart chart, int i, string name) {
    foreach int alt in 0 ..< b.rules.get(name).length() {
        addItem(b, chart, i, { lhs: name, alt, dot: 0, origin: i });
    }
}

function complete(Bnf b, Chart chart, map<true> completed, int i, Item item) {
    string key = string `${item.lhs} ${item.origin}`;
    completed[key] = true;
    [int, int][]? ends = chart.completions[key];
    if ends == () {
        chart.completions[key] = [[item.alt, i]];
    }
    else {
        ends.push([item.alt, i]);
    }
    string endKey = string `${item.lhs} ${i}`;
    int[]? origins = chart.origins[endKey];
    if origins == () {
        chart.origins[endKey] = [item.origin];
    }
    else {
        origins.push(item.origin);
    }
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
        boolean matches = (tokens[i].inTemplate || !isExcludedKeyword(b, sym.name, tokens[i].text)) && getLexicalMatch(b, sym.name, tokens[i].text);
        return matches ? [i + 1] : [];
    }
    int[] ends = [];
    string text = "";
    int j = i;
    while j < tokens.length() && tokens[j].punct && (j == i || tokens[j].joined) {
        text += tokens[j].text;
        j += 1;
        if getLexicalMatch(b, sym.name, text) {
            ends.push(j);
        }
    }
    return ends;
}

// The same tokens are scanned again and again, so the matches are cached.
function getLexicalMatch(Bnf b, string name, string text) returns boolean {
    string key = string `${name} ${text}`;
    boolean? cached = b.lexicalMatches[key];
    if cached != () {
        return cached;
    }
    boolean matches = recognizes(b, name, charTokens(text));
    b.lexicalMatches[key] = matches;
    return matches;
}

function isExcludedKeyword(Bnf b, string name, string text) returns boolean => b.identifiers.hasKey(name) && b.reserved.hasKey(text);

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
