type Counterexample readonly & record {|
    string name;
    Sentence sentence;
|};

type Inclusion record {|
    int sentences = 0;
    Counterexample[] counterexamples = [];
|};

// Tests that, for each name, the coverage sentences of the subset are in the superset.
// Inclusion between context-free grammars is undecidable, so this finds counterexamples but proves nothing.
function inclusion(Bnf subset, Bnf superset, string[] names) returns Inclusion {
    Inclusion result = {};
    foreach string name in names {
        foreach Sentence s in coverage(subset, name) {
            Token[] tokens = subset.lexical.hasKey(name) ? charTokens(s.text) : sourceTokens(s.text);
            // Generation ignores `but not`
            if !recognizes(subset, name, tokens) {
                continue;
            }
            result.sentences += 1;
            if !recognizes(superset, name, tokens) {
                result.counterexamples.push({ name, sentence: s });
            }
        }
    }
    return result;
}
