import ballerina/io;

const USAGE = "usage: grammar spec SPEC.html | lint GRAMMAR, where a GRAMMAR is files separated by `:`, each overriding the ones before";

public function main(string command, string... args) returns error? {
    match [command, args.length()] {
        ["spec", 1] => {
            io:print(check specGrammar(check io:fileReadString(args[0])));
        }
        ["lint", 1] => {
            check lintGrammar(args[0]);
        }
        _ => {
            return error(USAGE);
        }
    }
}

function lintGrammar(string paths) returns error? {
    Layer[] layers = check readGrammar(paths);
    Layer top = layers.pop();
    map<Rhs> base = layersDefinitions(layers);
    Diagnostic[] diags = lint(top.prods, base);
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

type Layer record {|
    string path;
    Production[] prods;
|};

function readGrammar(string paths) returns Layer[]|error {
    Layer[] layers = [];
    foreach string path in re `:`.split(paths) {
        string text = check io:fileReadString(path);
        Production[]|SyntaxError prods = parseGrammar(path.endsWith(".md") ? markdownGrammar(text) : text);
        if prods is SyntaxError {
            return error(string `${path}:${prods.detail().line}: ${prods.message()}`);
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
