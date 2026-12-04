import ballerina/io;

// A test is a module.
const MODULE_PART = "module-part";

// Prints, for each test that the grammar matches, the ids of the alternatives that its parse tree uses.
function profileFiles(string paths, string[] files) returns error? {
    Bnf b = check bnf(layersDefinitions(check readGrammar(paths)));
    foreach string path in files {
        foreach TestCase t in check testCases(path) {
            Node? tree = parse(b, MODULE_PART, sourceTokens(t.src));
            string result = tree == () ? "out" : "in: " + " ".'join(...profile(b, tree));
            io:println(string `${path}:${t.line}: ${t.kind == "" ? "" : t.kind + " "}${result}`);
        }
    }
}

// For an ambiguous match, this is the profile of one of the trees.
function profile(Bnf b, Node tree) returns string[] {
    map<true> ids = {};
    foreach Node n in treeNodes(tree) {
        Alt? a = b.alts.get(n.name)[n.alt];
        if a != () {
            ids[a.id] = true;
        }
    }
    return ids.keys().sort();
}
