import ballerina/file;
import ballerina/io;
import ballerina/lang.regexp;

// Reports, for each profile, the tests in the subset, those outside it that use a feature, and those that the
// features unlock: tests outside the subset that use a feature and otherwise only alternatives of the subset.
// The classification of each test in the subset is read from the file next to the profile, with the extension
// `.classify`. Writes each unlocked test, and each test outside the subset that uses only its alternatives, to
// dir, named after the profile, as nBallerina would compile it.
function unlock(string subsetPaths, string specPaths, string testsPath, string featuresPath, string dir, string[] profilePaths) returns error? {
    Bnf subset = check bnf(layersDefinitions(check readGrammar(subsetPaths)));
    map<true> used = subsetAlts(subset, check bnf(layersDefinitions(check readGrammar(specPaths))), check readProfiles(testsPath));
    // A line of features is ids, optionally followed by `:` and a description
    map<true> features = map from string line in check io:fileReadLines(featuresPath)
                         from string id in re `\s+`.split(re `:.*`.replace(line, "").trim()) where id != ""
                         select [id, true];
    foreach string path in profilePaths {
        string name = re `\.[^.]*$`.replace(check file:basename(path), "");
        map<Classification> classes = check readClassifications(check io:fileReadString(re `\.[^.]*$`.replace(path, ".classify")));
        Tally t = check tally(check readProfiles(path), classes, used, features);
        map<TestCase[]> cases = {};
        // Tests that only use alternatives of the subset, but are not in it, by the first token not matched
        map<int> outside = {};
        foreach int n in 0 ..< t.outside.length() {
            var [p, reason] = t.outside[n];
            string token = re ` at line.*| before .*|, but .*`.replace(reason, "");
            outside[token] = (outside[token] ?: 0) + 1;
            check io:fileWriteString(string `${dir}/${name}-outside-${n}.bal`, nballerinaSource(check testCase(cases, p)));
            io:println(string `${name}-outside-${n}: ${p.path}:${p.line}: ${reason}`);
        }
        foreach int n in 0 ..< t.unlocked.length() {
            Profile p = t.unlocked[n];
            check io:fileWriteString(string `${dir}/${name}-${n}.bal`, nballerinaSource(check testCase(cases, p)));
            io:println(string `${name}-${n}: ${p.path}:${p.line}`);
        }
        io:println(string `${name}: ${t.inFiles.reduce(sum, 0)} cases (${t.inFiles.length()} files) in the subset; `
                   + string `${t.usingFiles.reduce(sum, 0)} cases (${t.usingFiles.length()} files) outside it use the features; `
                   + string `${t.unlocked.length()} cases (${t.unlockedFiles.length()} files) unlocked; `
                   + string `${t.outside.length()} cases outside the subset that use only its alternatives: `
                   + ", ".'join(...from var [token, n] in outside.entries() order by n descending limit 5 select string `${token} ${n}`));
    }
    io:println(CONTEXT_NOTE);
}

// Counts of cases by file, and the tests that are written.
type Tally record {|
    map<int> inFiles = {};
    // Outside the subset, using a feature
    map<int> usingFiles = {};
    map<int> unlockedFiles = {};
    Profile[] unlocked = [];
    // Outside the subset, using only its alternatives, with the reason from the classification
    [Profile, string][] outside = [];
|};

function tally(Profile[] profiles, map<Classification> classes, map<true> used, map<true> features) returns Tally|error {
    Tally t = {};
    foreach Profile p in profiles {
        Classification? c = classes[string `${p.path}:${p.line}`];
        if c == () {
            return error(string `${p.path}:${p.line}: not classified`);
        }
        string[]? ids = p.ids;
        if c.inSubset {
            t.inFiles[p.path] = (t.inFiles[p.path] ?: 0) + 1;
        }
        else if ids != () {
            if ids.some(id => features.hasKey(id)) {
                t.usingFiles[p.path] = (t.usingFiles[p.path] ?: 0) + 1;
            }
            if ids.every(id => used.hasKey(id)) {
                t.outside.push([p, c.reason]);
            }
            else if ids.every(id => used.hasKey(id) || features.hasKey(id)) {
                t.unlocked.push(p);
                t.unlockedFiles[p.path] = (t.unlockedFiles[p.path] ?: 0) + 1;
            }
        }
    }
    return t;
}

// Reads the output of `classify`, by path and line.
function readClassifications(string text) returns map<Classification>|error {
    map<Classification> classes = {};
    foreach string line in re `\n`.split(text) {
        regexp:Groups? g = re `(.*):([0-9]+): (?:[a-z-]+ )?(in|out: (.*))`.fullMatchGroups(line);
        if g != () {
            // A group that does not take part in the match is left out at the end
            regexp:Span? reason = g.length() > 4 ? g[4] : ();
            string key = string `${(<regexp:Span>g[1]).substring()}:${(<regexp:Span>g[2]).substring()}`;
            classes[key] = reason == () ? { inSubset: true } : { inSubset: false, reason: reason.substring() };
        }
    }
    return classes;
}

function testCase(map<TestCase[]> cases, Profile p) returns TestCase|error {
    TestCase[] fileCases = cases[p.path] ?: check testCases(p.path);
    cases[p.path] = fileCases;
    return fileCases.filter(c => c.line == p.line)[0];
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
