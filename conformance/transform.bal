// Checks manifest.txt against the classification of the conformance cases by the subset grammar,
// and writes the included cases, transformed for nBallerina, to tests/.
import ballerina/io;
import ballerina/file;

public type Options record {|
    // Directory that the paths in the manifest are relative to
    string base;
    string manifest;
    // Output of `grammar classify` for the same files
    string classified;
    // Where to write the manifest that agrees with the classification
    string expectedManifest;
    string out;
|};

type BaltCase record {|
    string path;
    // Line of the first line of content
    int line;
    string id;
    string[] header;
    string[] content;
|};

public function main(string[] paths, *Options opts) returns error? {
    map<string> manifest = check readManifest(opts.manifest);
    map<string> classified = check readClassified(opts.classified);
    string[] expected = [];
    string[] disagreements = [];
    map<BaltCase[]> included = {};
    foreach string path in paths {
        string relPath = check file:relativePath(opts.base, path);
        foreach BaltCase c in check readCases(path, relPath) {
            string key = c.path + " " + c.id;
            string? status = manifest[key];
            string? cls = classified[path + ":" + c.line.toString()];
            if cls == () {
                return error(string `${path}:${c.line}: not classified`);
            }
            string expectedStatus = expectedCaseStatus(status, cls);
            expected.push(key + " " + expectedStatus);
            if status != expectedStatus {
                disagreements.push(string `${path}:${c.line}: ${key} ${status ?: "missing"}, expected ${expectedStatus}`);
            }
            if status == "in" {
                BaltCase[]? cases = included[path];
                if cases == () {
                    included[path] = [c];
                }
                else {
                    cases.push(c);
                }
            }
            _ = manifest.removeIfHasKey(key);
        }
    }
    check io:fileWriteLines(opts.expectedManifest, expected);
    foreach string key in manifest.keys() {
        disagreements.push(string `${key}: not a case`);
    }
    if disagreements.length() > 0 {
        io:println("\n".'join(...disagreements));
        return error(string `${opts.manifest} disagrees with the classification in ${disagreements.length()} lines; ${opts.expectedManifest} agrees`);
    }
    foreach var [path, cases] in included.entries() {
        string[] parts = check file:splitPath(path);
        string dir = check file:joinPath(opts.out, parts[parts.length() - 2]);
        check file:createDir(dir, file:RECURSIVE);
        check io:fileWriteLines(check file:joinPath(dir, parts[parts.length() - 1]),
                                from BaltCase c in cases from string line in transformCase(c) select line);
    }
}

// The classification decides syntax exclusions; other statuses are curated by hand.
// A parser-error case without a syntax error is mislabelled, which is a problem in the test.
function expectedCaseStatus(string? status, string classified) returns string {
    if classified == "in" {
        return status == () || status.startsWith("out syntax:") ? "in" : status;
    }
    if status != () && status.startsWith("out test:") && classified == "no syntax error" {
        return status;
    }
    return "out syntax: " + classified;
}

// Lines are `path id in` or `path id out kind: detail`, where kind is one of syntax, semantic,
// bug and test.
function readManifest(string path) returns map<string>|error {
    map<string> manifest = {};
    foreach string line in check io:fileReadLines(path) {
        if line == "" || line.startsWith("#") {
            continue;
        }
        int? idStart = line.indexOf(" ");
        int? idEnd = idStart == () ? () : line.indexOf(" ", idStart + 1);
        if idEnd == () {
            return error(string `bad manifest line: ${line}`);
        }
        string key = line.substring(0, idEnd);
        if manifest.hasKey(key) {
            return error(string `duplicate manifest line: ${line}`);
        }
        manifest[key] = line.substring(key.length() + 1);
    }
    return manifest;
}

// Maps `path:line` to `in`, or to the reason a case is out, without line numbers.
function readClassified(string path) returns map<string>|error {
    map<string> classified = {};
    foreach string line in check io:fileReadLines(path) {
        int? sep = line.indexOf(": ");
        if sep == () {
            continue;
        }
        string result = line.substring(sep + 2);
        int? out = result.indexOf("out: ");
        string reason = out == () ? "in" : result.substring(out + "out: ".length());
        reason = replaceLineNumber(reason, ", but first error expected at line ", " before the first expected error");
        classified[line.substring(0, sep)] = replaceLineNumber(reason, " at line ", "");
    }
    return classified;
}

// Replaces the first `prefix` that is followed by a line number, and the number.
function replaceLineNumber(string s, string prefix, string replacement) returns string {
    int? i = s.indexOf(prefix);
    while i != () {
        int numberStart = i + prefix.length();
        int numberEnd = numberStart;
        while numberEnd < s.length() && "0123456789".includes(s[numberEnd]) {
            numberEnd += 1;
        }
        if numberEnd > numberStart {
            return s.substring(0, i) + replacement + s.substring(numberEnd);
        }
        i = s.indexOf(prefix, i + 1);
    }
    return s;
}

function readCases(string path, string relPath) returns BaltCase[]|error {
    string[] lines = check io:fileReadLines(path);
    BaltCase[] cases = [];
    map<int> idCounts = {};
    int i = 0;
    while i < lines.length() {
        if !lines[i].startsWith("Test-Case:") {
            return error(string `${path}:${i + 1}: expected Test-Case`);
        }
        int headerStart = i;
        while i < lines.length() && lines[i].trim() != "" {
            i += 1;
        }
        string[] header = lines.slice(headerStart, i);
        i += 1;
        int contentStart = i;
        while i < lines.length() && !lines[i].startsWith("Test-Case:") {
            i += 1;
        }
        string[] content = lines.slice(contentStart, i);
        while content.length() > 0 && content[content.length() - 1].trim() == "" {
            _ = content.pop();
        }
        string id = caseHash(header[0] + "\n" + "\n".'join(...content));
        int count = idCounts[id] ?: 0;
        idCounts[id] = count + 1;
        cases.push({ path: relPath, line: contentStart + 1, id: count == 0 ? id : id + "." + count.toString(), header, content });
    }
    return cases;
}

// 32-bit FNV-1a of the code points, so that a case keeps its ID when other cases change.
function caseHash(string s) returns string {
    int h = 0x811C9DC5;
    foreach int c in s.toCodePointInts() {
        h = ((h ^ c) * 0x01000193) & 0xFFFFFFFF;
    }
    string hex = h.toHexString();
    return "00000000".substring(hex.length()) + hex;
}

// nBallerina runs `main` and needs `ballerina/io` to be imported.
function transformCase(BaltCase c) returns string[] {
    string[] lines = [...c.header, string `Case-Id: ${c.path}:${c.line} ${c.id}`, ""];
    if c.content.some(line => line.includes("io:")) {
        lines.push("import ballerina/io;");
    }
    foreach string line in c.content {
        string l = line.startsWith("function init()") ? "public function main()" + line.substring("function init()".length()) : line;
        // An empty `@output` needs the space that would separate it from the output
        lines.push(l.endsWith("@output") ? l + " " : l);
    }
    return lines;
}
