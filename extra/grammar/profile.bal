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

type Profile readonly & record {|
    string path;
    int line;
    // () if the grammar does not match the test
    string[]? ids;
|};

// Reads the output of `profile`.
function readProfiles(string path) returns Profile[]|error {
    Profile[] profiles = [];
    foreach string line in check io:fileReadLines(path) {
        [string, string, string][] locs = locations(line);
        if locs.length() > 0 {
            var [file, n, result] = locs[0];
            int? i = result.indexOf("in: ");
            profiles.push({
                path: file,
                line: check int:fromString(n),
                ids: i == () ? () : split(result.substring(i + "in: ".length()), " ").cloneReadOnly()
            });
        }
    }
    return profiles;
}

// Each split of a line `path:line: rest` into path, line and rest, the longest path first.
function locations(string line) returns [string, string, string][] {
    [string, string, string][] locs = [];
    int? colon = line.lastIndexOf(":");
    while colon != () {
        int end = colon + 1;
        while end < line.length() && isDigit(line.getCodePoint(end)) {
            end += 1;
        }
        if end > colon + 1 && line.substring(end).startsWith(": ") {
            locs.push([line.substring(0, colon), line.substring(colon + 1, end), line.substring(end + ": ".length())]);
        }
        colon = colon == 0 ? () : line.lastIndexOf(":", colon - 1);
    }
    return locs;
}

// The alternatives of the spec that the subset uses: those in the profiles of the coverage sentences
// of the subset, and in the profiles of its tests.
function subsetAlts(Bnf subset, Bnf spec, Profile[] tests) returns map<true> {
    map<true> ids = map from Profile p in tests from string id in p.ids ?: [] select [id, true];
    foreach Sentence s in coverage(subset, MODULE_PART) {
        Token[] tokens = sourceTokens(s.text);
        // Generation ignores `but not`
        Node? tree = recognizes(subset, MODULE_PART, tokens) ? parse(spec, MODULE_PART, tokens) : ();
        if tree != () {
            foreach string id in profile(spec, tree) {
                ids[id] = true;
            }
        }
    }
    return ids;
}
