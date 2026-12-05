import ballerina/file;
import ballerina/io;
import ballerina/os;
import wso2/nballerina.front.syntax as s;

// If not empty, the file in which to keep the queries for SSTT
configurable string queryFile = "";

// A `// @type` test, and its translation into the operands of SSTT subtype queries
type Test record {|
    string loc;
    s:TypeTest test;
    string text;
    Module|Unsupported mod;
    [Sstt, Sstt]|Unsupported operands;
|};

// Checks each `// @type` test in each file against SSTT, which the node script runner answers.
// Reports each test that SSTT does not agree with, with the definitions it needs, or that is not translated;
// then the count of each outcome.
// Fails if SSTT disagrees with a test or rejects a translation.
public function main(string runner, string... paths) returns error? {
    Test[] tests = [];
    foreach string path in paths {
        tests.push(...check fileTests(path));
    }
    Sstt[] queries = [...PRELUDE];
    foreach var { operands } in tests {
        if operands !is Unsupported {
            var [left, right] = operands;
            queries.push(left + " <= " + right + " ;;", right + " <= " + left + " ;;");
        }
    }
    string[] answers = check ask(runner, queries);
    foreach int i in 0 ..< PRELUDE.length() {
        if answers[i] != "" {
            return error(string `prelude: ${PRELUDE[i]}: ${answers[i]}`);
        }
    }
    map<int> counts = {};
    int next = PRELUDE.length();
    foreach var { loc, test, text, mod, operands } in tests {
        string outcome;
        if operands is Unsupported {
            outcome = "unsupported: " + operands.message();
        }
        else {
            outcome = relationOutcome(test.op, answers[next], answers[next + 1]);
            next += 2;
        }
        string kind = outcome == "" ? "agree" : re `:`.split(outcome)[0];
        counts[kind] = (counts[kind] ?: 0) + 1;
        if outcome != "" {
            io:println(string `${loc}: ${text}: ${outcome}`);
        }
        if (kind == "disagree" || kind == "rejected") && mod !is Unsupported {
            foreach string defn in check testSource(mod, test) {
                io:println("    " + re `\n`.replaceAll(defn, "\n    "));
            }
        }
    }
    io:fprintln(io:stderr, ", ".'join(...from var [kind, n] in counts.entries() select string `${n} ${kind}`));
    if counts.hasKey("disagree") || counts.hasKey("rejected") {
        return error("SSTT disagrees with or rejects some tests");
    }
}

// The outcome of a test whose left operand SSTT finds to be a subtype of its right if leq, and conversely if geq.
function relationOutcome(s:SubtypeTestOp op, string leq, string geq) returns string {
    boolean|error l = boolean:fromString(leq);
    boolean|error g = boolean:fromString(geq);
    if l is error || g is error {
        return "rejected: " + (l is error ? leq : geq);
    }
    string rel = l ? (g ? "=" : "<") : (g ? ">" : "<>");
    return rel == op ? "" : "disagree: sstt finds " + rel;
}

function fileTests(string path) returns Test[]|error {
    string[] lines = check io:fileReadLines(path);
    s:ModulePart|error part = modulePart(s:createSourceFile(lines, { filename: path }));
    Module|Unsupported mod = part is error ? error Unsupported("file not parsed: " + part.message()) : createModule(part);
    Test[] tests = [];
    foreach int i in 0 ..< lines.length() {
        string line = lines[i];
        if line.startsWith("// @type") {
            string text = line.substring(9).trim();
            s:TypeTest test = check s:parseTypeTest(text);
            [Sstt, Sstt]|Unsupported operands = mod is Unsupported ? mod : testOperands(mod, test);
            tests.push({ loc: string `${path}:${i + 1}`, test, text, mod, operands });
        }
    }
    return tests;
}

function modulePart(s:SourceFile file) returns s:ModulePart|error {
    return s:parseModulePart(check s:scanModulePart(file, 0));
}

function testOperands(Module mod, s:TypeTest test) returns [Sstt, Sstt]|Unsupported {
    var { left, right } = test;
    if left !is string || right !is string {
        return error Unsupported("projection");
    }
    return [check namedType(mod, left), check namedType(mod, right)];
}

// The source of the definitions that a translated test needs.
function testSource(Module mod, s:TypeTest test) returns string[]|Unsupported {
    string[] names = [];
    foreach var name in [test.left, test.right] {
        if name is string && mod.types.hasKey(name) {
            names.push(...from string n in check reached(mod, name) where names.indexOf(n) == () select n);
        }
    }
    return from string n in names select s:typeDefnToString(mod.types.get(n));
}

// Each query's answer, from one run of SSTT.
function ask(string runner, Sstt[] queries) returns string[]|error {
    string path = queryFile == "" ? check file:createTemp() : queryFile;
    check io:fileWriteLines(path, queries);
    os:Process p = check os:exec({ value: "node", arguments: [runner, path] });
    string out = check string:fromBytes(check p.output());
    int status = check p.waitForExit();
    if queryFile == "" {
        check file:remove(path);
    }
    string[] answers = re `\n`.split(out);
    if status != 0 || answers.length() != queries.length() + 1 {
        return error(string `${runner} failed with status ${status}`);
    }
    return answers.slice(0, queries.length());
}
