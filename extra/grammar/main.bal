import ballerina/io;

const USAGE = "usage: grammar spec SPEC.html | lint GRAMMAR | check SUBSET SUPERSET | classify GRAMMAR FILE... | profile GRAMMAR FILE... | frontier SUBSET SPEC TESTS | unlock SUBSET SPEC TESTS FEATURES DIR PROFILE... | generate SUBSET SUPERSET SEED COUNT DIR FILE... | transform GRAMMAR NAMES DIR FILE..., where a GRAMMAR is files separated by `:`, each overriding the ones before";

public function main(string command, string... args) returns error? {
    match [command, args.length()] {
        ["spec", 1] => {
            io:print(check specGrammar(check io:fileReadString(args[0])));
        }
        ["lint", 1] => {
            check lintGrammar(args[0]);
        }
        ["check", 2] => {
            check checkInclusion(args[0], args[1]);
        }
        ["classify", var n] if n > 1 => {
            check classifyFiles(args[0], args.slice(1));
        }
        ["profile", var n] if n > 1 => {
            check profileFiles(args[0], args.slice(1));
        }
        ["frontier", 3] => {
            check printFrontier(args[0], args[1], args[2]);
        }
        ["unlock", var n] if n > 5 => {
            check unlock(args[0], args[1], args[2], args[3], args[4], args.slice(5));
        }
        ["generate", var n] if n > 5 => {
            check generate(args[0], args[1], check int:fromString(args[2]), check int:fromString(args[3]), args[4], args.slice(5));
        }
        ["transform", var n] if n > 3 => {
            check transformFiles(args[0], args[1], args[2], args.slice(3));
        }
        _ => {
            return error(USAGE);
        }
    }
}

function lintGrammar(string paths) returns error? {
    Layer[] layers = check readGrammar(paths);
    string root = startSymbol(layers);
    Layer top = layers.pop();
    map<Rhs> base = layersDefinitions(layers);
    Diagnostic[] diags = lint(root, top.prods, base);
    foreach Diagnostic d in diags {
        io:println(string `${top.path}:${d.line}: ${d.message}`);
    }
    string[] names = inherited(top.prods, base);
    if names.length() > 0 {
        io:println(string `${top.path}: inherited: ${" ".'join(...names)}`);
    }
    if diags.length() > 0 {
        return error(string `${diags.length()} lint errors`);
    }
}

const MAX_REPORTED = 3;

function checkInclusion(string subsetPaths, string supersetPaths) returns error? {
    Layer[] subset = check readGrammar(subsetPaths);
    map<Rhs> supersetDefs = layersDefinitions(check readGrammar(supersetPaths));
    map<true> names = {};
    foreach Production p in subset[subset.length() - 1].prods {
        if supersetDefs.hasKey(p.name) {
            names[p.name] = true;
        }
    }
    Inclusion result = inclusion(check bnf(layersDefinitions(subset)), check bnf(supersetDefs), names.keys());
    map<int> counts = {};
    foreach Counterexample c in result.counterexamples {
        int count = counts[c.name] ?: 0;
        counts[c.name] = count + 1;
        if count < MAX_REPORTED {
            var { production, alt, text } = c.sentence;
            io:println(string `${c.name}: ${production} alternative ${alt + 1}: ${text}`);
        }
    }
    foreach var [name, count] in counts.entries() {
        if count > MAX_REPORTED {
            io:println(string `${name}: ${count - MAX_REPORTED} more counterexamples`);
        }
    }
    int n = result.counterexamples.length();
    io:println(string `${names.length()} nonterminals, ${result.sentences} sentences, ${n} counterexamples`);
    // Other nonterminals can differ, as when a subset restructures a production
    string root = startSymbol(subset);
    if counts.hasKey(root) {
        return error(string `${root} of ${subsetPaths} is not included in ${supersetPaths}`);
    }
}

function classifyFiles(string paths, string[] files) returns error? {
    Layer[] layers = check readGrammar(paths);
    Bnf b = check bnf(layersDefinitions(layers));
    string root = startSymbol(layers);
    int inCount = 0;
    int outCount = 0;
    foreach string path in files {
        foreach TestCase t in check testCases(path) {
            Classification c = classify(b, root, t);
            string kind = t.kind == "" ? "" : t.kind + " ";
            if c.inSubset {
                inCount += 1;
                io:println(string `${path}:${t.line}: ${kind}in`);
            }
            else {
                outCount += 1;
                io:println(string `${path}:${t.line}: ${kind}out: ${c.reason}`);
            }
        }
    }
    io:println(string `${inCount} in, ${outCount} out`);
}

function testCases(string path) returns TestCase[]|error {
    string text = check io:fileReadString(path);
    return path.endsWith(".balt") ? baltCases(text) : [{ src: text }];
}

type Layer record {|
    string path;
    Production[] prods;
|};

function readGrammar(string paths) returns Layer[]|error {
    Layer[] layers = [];
    foreach string path in split(paths, ":") {
        string text = check io:fileReadString(path);
        Production[]|SyntaxError prods = parseGrammar(path.endsWith(".md") ? markdownGrammar(text) : text);
        if prods is SyntaxError {
            return error(string `${path}:${prods.detail().line}: ${prods.message()}`);
        }
        if prods.length() == 0 {
            return error(string `${path}: no productions`);
        }
        layers.push({ path, prods });
    }
    return layers;
}

function layersDefinitions(Layer[] layers) returns map<Rhs> {
    map<Rhs> defs = {};
    foreach Layer layer in layers {
        defs = definitions(layer.prods, defs);
    }
    return defs;
}

// The spec's grammar is in the spec's order, which starts with identifier.
function startSymbol(Layer[] layers) returns string {
    Production[] prods = layers[layers.length() - 1].prods;
    return prods.some(p => p.name == MODULE_PART) ? MODULE_PART : prods[0].name;
}

function split(string s, string separator) returns string[] {
    string[] parts = [];
    int begin = 0;
    int? i = s.indexOf(separator);
    while i != () {
        parts.push(s.substring(begin, i));
        begin = i + separator.length();
        i = s.indexOf(separator, begin);
    }
    parts.push(s.substring(begin));
    return parts;
}
