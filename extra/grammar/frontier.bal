import ballerina/io;

// Prints the frontier of the subset in the spec, with the text of each alternative.
function printFrontier(string subsetPaths, string specPaths, string testsPath) returns error? {
    Bnf spec = check bnf(layersDefinitions(check readGrammar(specPaths)));
    map<true> used = subsetAlts(check bnf(layersDefinitions(check readGrammar(subsetPaths))), spec, check readProfiles(testsPath));
    map<Alt> alts = map from Alt?[] rule in spec.alts from Alt? a in rule where a != () select [a.id, a];
    foreach string[] ids in frontier(spec, used) {
        io:println(string `${" ".'join(...ids)}: ${"; ".'join(...from string id in ids select rhsText(alts.get(id).rhs))}`);
    }
}

// Each alternative that is not used, in a production or part that is, with the fewest other unused
// alternatives it needs to derive a sentence. An alternative that is a single nonterminal that cannot
// derive a sentence is listed once for each of its alternatives.
function frontier(Bnf b, map<true> used) returns string[][] {
    map<true> usedNames = map from string id in used.keys() select [re `/`.split(id)[0], true];
    map<true> productive = productiveNames(b, used);
    string[][] result = [];
    foreach var [name, rule] in b.alts.entries() {
        foreach int i in 0 ..< rule.length() {
            Alt? a = rule[i];
            string? parent = a == () ? () : parentId(a.id);
            if a != () && !used.hasKey(a.id) && (parent == () ? usedNames.hasKey(name) : used.hasKey(parent)) {
                result.push(...entries(b, productive, {}, name, i));
            }
        }
    }
    return result;
}

// The id of the alternative that contains the part with this alternative, or () for an alternative of a production.
function parentId(string id) returns string? {
    string[] path = re `/`.split(id);
    return path.length() == 2 ? () : "/".'join(...path.slice(0, path.length() - 2));
}

function entries(Bnf b, map<true> productive, map<true> expanding, string name, int alt) returns string[][] {
    Alt? a = b.alts.get(name)[alt];
    string[] prefix = a == () ? [] : [a.id];
    Symbol[] syms = b.rules.get(name)[alt];
    Symbol sym = syms.length() == 1 ? syms[0] : "";
    if sym is string && b.rules.hasKey(sym) && !productive.hasKey(sym) && !expanding.hasKey(sym) {
        map<true> inner = { ...expanding, [sym]: true };
        return from int i in 0 ..< b.rules.get(sym).length()
               from string[] e in entries(b, productive, inner, sym, i)
               select [...prefix, ...e];
    }
    string[]? ids = need(b, productive, { ...expanding, [name]: true }, syms);
    return ids == () ? [] : [[...prefix, ...ids]];
}

// The ids of the fewest unproductive alternatives that syms need to derive a sentence, or () if they cannot.
function need(Bnf b, map<true> productive, map<true> expanding, Symbol[] syms) returns string[]? {
    string[] ids = [];
    foreach Symbol sym in syms {
        if sym !is string || productive.hasKey(sym) {
            continue;
        }
        if expanding.hasKey(sym) {
            return ();
        }
        map<true> inner = { ...expanding, [sym]: true };
        string[]? best = ();
        foreach int i in 0 ..< b.rules.get(sym).length() {
            Alt? a = b.alts.get(sym)[i];
            string[]? w = need(b, productive, inner, b.rules.get(sym)[i]);
            if w != () && (best == () || w.length() + 1 < best.length()) {
                best = a == () ? w : [a.id, ...w];
            }
        }
        if best == () {
            return ();
        }
        ids.push(...best);
    }
    return ids;
}

// Nonterminals that derive a sentence using only the used alternatives of the grammar.
function productiveNames(Bnf b, map<true> used) returns map<true> {
    map<true> productive = {};
    boolean changed = true;
    while changed {
        changed = false;
        foreach var [name, rules] in b.rules.entries() {
            if productive.hasKey(name) {
                continue;
            }
            foreach int i in 0 ..< rules.length() {
                Alt? a = b.alts.get(name)[i];
                if (a == () || used.hasKey(a.id)) && rules[i].every(s => !(s is string) || productive.hasKey(s)) {
                    productive[name] = true;
                    changed = true;
                    break;
                }
            }
        }
    }
    return productive;
}
