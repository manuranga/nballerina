import ballerina/file;
import ballerina/io;

// Reports, for each profile, the tests in the subset and those that the features unlock: tests outside the
// subset that use a feature and otherwise only alternatives of the subset. Writes each unlocked test, and each
// test outside the subset that uses only its alternatives, to dir, named after the profile, as nBallerina would
// compile it.
function unlock(string subsetPaths, string specPaths, string testsPath, string featuresPath, string dir, string[] profilePaths) returns error? {
    Bnf subset = check bnf(layersDefinitions(check readGrammar(subsetPaths)));
    map<true> used = subsetAlts(subset, check bnf(layersDefinitions(check readGrammar(specPaths))), check readProfiles(testsPath));
    // A line of features is ids, optionally followed by `:` and a description
    map<true> features = map from string line in check io:fileReadLines(featuresPath)
                         from string id in re `\s+`.split(re `:.*`.replace(line, "").trim()) where id != ""
                         select [id, true];
    foreach string path in profilePaths {
        string name = re `\.[^.]*$`.replace(check file:basename(path), "");
        map<int> inFiles = {};
        map<int> unlockedFiles = {};
        // Tests that only use alternatives of the subset, but are not in it, by the first token not matched
        map<int> outside = {};
        foreach Profile p in check readProfiles(path) {
            TestCase t = (check testCases(p.path)).filter(c => c.line == p.line)[0];
            Classification c = classify(subset, MODULE_PART, t);
            string[]? ids = p.ids;
            if c.inSubset {
                inFiles[p.path] = (inFiles[p.path] ?: 0) + 1;
            }
            else if ids != () && ids.every(id => used.hasKey(id)) {
                string token = re ` at line.*| before .*|, but .*`.replace(c.reason, "");
                int n = outside.reduce(sum, 0);
                outside[token] = (outside[token] ?: 0) + 1;
                check io:fileWriteString(string `${dir}/${name}-outside-${n}.bal`, nballerinaSource(t));
                io:println(string `${name}-outside-${n}: ${p.path}:${p.line}: ${c.reason}`);
            }
            else if ids != () && ids.every(id => used.hasKey(id) || features.hasKey(id)) {
                int n = unlockedFiles.reduce(sum, 0);
                unlockedFiles[p.path] = (unlockedFiles[p.path] ?: 0) + 1;
                check io:fileWriteString(string `${dir}/${name}-${n}.bal`, nballerinaSource(t));
                io:println(string `${name}-${n}: ${p.path}:${p.line}`);
            }
        }
        io:println(string `${name}: ${inFiles.reduce(sum, 0)} cases (${inFiles.length()} files) in the subset; `
                   + string `${unlockedFiles.reduce(sum, 0)} cases (${unlockedFiles.length()} files) unlocked; `
                   + string `${outside.reduce(sum, 0)} cases outside the subset that use only its alternatives: `
                   + ", ".'join(...from var [token, n] in outside.entries() order by n descending limit 5 select string `${token} ${n}`));
    }
    io:println(CONTEXT_NOTE);
}

const CONTEXT_NOTE = "Unlocked counts are upper bounds, since a profile is a set of alternatives without their context:\n"
    + "- an alternative of the subset counts wherever the spec shares it, so `int:MAX_VALUE` in an expression counts as the subset's type `int:Signed32`;\n"
    + "- an optional part that a test omits has no id, so a test without `public` on an object type member counts as in the subset, which requires it.";

function sum(int total, int n) returns int => total + n;

// nBallerina runs `main`, and the cases of the spec's conformance tests use `io` without importing it.
function nballerinaSource(TestCase t) returns string {
    if t.kind == "" {
        return t.src;
    }
    string init = "function init()";
    string[] lines = from string line in re `\n`.split(t.src)
                     select line.startsWith(init) ? "public function main()" + line.substring(init.length()) : line;
    return "\n".'join(...(t.src.includes("io:") ? ["import ballerina/io;", ...lines] : lines));
}
