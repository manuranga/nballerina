import ballerina/file;
import ballerina/io;

// Reports, for each profile, the tests in the subset, those outside it that use a feature, and those that the
// features unlock: tests outside the subset that use a feature and otherwise only alternatives of the subset.
// The classification of each test in the subset is read from the file next to the profile, with the extension
// `.classify`. Writes each unlocked test, and each test outside the subset that uses only its alternatives, to
// dir, named after the profile, as nBallerina would compile it.
function unlock(string subsetPaths, string specPaths, string testsPath, string featuresPath, string dir, string[] profilePaths) returns error? {
    Bnf subset = check bnf(layersDefinitions(check readGrammar(subsetPaths)));
    map<true> used = subsetAlts(subset, check bnf(layersDefinitions(check readGrammar(specPaths))), check readProfiles(testsPath));
    map<true> features = map from string line in check io:fileReadLines(featuresPath)
                         from string id in featureIds(line) select [id, true];
    foreach string path in profilePaths {
        string name = withoutExtension(check file:basename(path));
        map<Classification> classes = check readClassifications(check io:fileReadString(withoutExtension(path) + ".classify"));
        Tally t = check tally(check readProfiles(path), classes, used, features);
        map<TestCase[]> cases = {};
        // Tests that only use alternatives of the subset, but are not in it, by the first token not matched
        map<int> outside = {};
        foreach int n in 0 ..< t.outside.length() {
            var [p, reason] = t.outside[n];
            string token = unmatchedToken(reason);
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

// A line of features is ids, optionally followed by `:` and a description.
function featureIds(string line) returns string[] {
    int? colon = line.indexOf(":");
    string ids = replaceAll(colon == () ? line : line.substring(0, colon), "\t", " ");
    return from string id in split(ids, " ") where id != "" select id;
}

function withoutExtension(string path) returns string {
    int? dot = path.lastIndexOf(".");
    return dot == () ? path : path.substring(0, dot);
}

// The token in a reason from `classify`.
function unmatchedToken(string reason) returns string {
    int end = reason.length();
    foreach string suffix in [" at line", " before ", ", but "] {
        end = int:min(end, reason.indexOf(suffix) ?: end);
    }
    return reason.substring(0, end);
}

// Reads the output of `classify`, by path and line.
function readClassifications(string text) returns map<Classification>|error {
    map<Classification> classes = {};
    foreach string line in split(text, "\n") {
        foreach var [path, n, rest] in locations(line) {
            Classification? c = classification(rest);
            if c != () {
                classes[path + ":" + n] = c;
                break;
            }
        }
    }
    return classes;
}

// Reads `in` or `out: reason`, after the kind of a case if it has one.
function classification(string s) returns Classification? {
    int? space = s.indexOf(" ");
    string result = space != () && isKind(s.substring(0, space)) ? s.substring(space + 1) : s;
    if result == "in" {
        return { inSubset: true };
    }
    return result.startsWith("out: ") ? { inSubset: false, reason: result.substring("out: ".length()) } : ();
}

// The kind of a case, such as `parser-error`, is lower-case letters and hyphens.
function isKind(string s) returns boolean => s != "" && s.toCodePointInts().every(c => (c >= 0x61 && c <= 0x7A) || c == 0x2D);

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
    string[] lines = from string line in split(t.src, "\n")
                     select line.startsWith(init) ? "public function main()" + line.substring(init.length()) : line;
    return "\n".'join(...(t.src.includes("io:") ? ["import ballerina/io;", ...lines] : lines));
}
