import ballerina/file;
import ballerina/io;
import ballerina/os;

// The category of a finding, and the kind of outcome on each implementation.
type Signature readonly & [Category, Kind, Kind, Kind];

// Must be run from the directory of this package, with the environment that run.sh needs.
const RUN_SCRIPT = "./run.sh";

// A generated program outside the subset has a name ending with this.
const OUT_SUFFIX = "-out";

// Shrinks a program by deleting lines while its signature stays the same; writes the result to dir/shrunk.bal.
function shrink(string file, string dir, string subsetDoc) returns error? {
    boolean inSubset = !file.endsWith(OUT_SUFFIX + ".bal");
    readonly & string[] restricted = restrictedIds(subsetDoc);
    string[] lines = re `\n`.split(check io:fileReadString(file));
    Signature sig = check signature(dir, lines, inSubset, restricted);
    if sig[0] is NotFinding {
        return error(string `${file} is not a finding: ${sig[0]}`);
    }
    io:println(string `${sig.toString()}: ${lines.length()} lines`);
    lines = check shrinkLines(lines, function(string[] candidate) returns boolean|error => check signature(dir, candidate, inSubset, restricted) == sig);
    string shrunk = "\n".'join(...lines) + "\n";
    check io:fileWriteString(dir + "/shrunk.bal", shrunk);
    io:print(shrunk);
}

// Deletes runs of lines as long as keeps holds of what is left, as in delta debugging.
function shrinkLines(string[] program, function (string[]) returns boolean|error keeps) returns string[]|error {
    string[] lines = program;
    int size = lines.length() / 2;
    while size > 0 {
        boolean removed = false;
        int i = 0;
        while i < lines.length() {
            string[] candidate = [...lines.slice(0, i), ...lines.slice(int:min(i + size, lines.length()))];
            if check keeps(candidate) {
                lines = candidate;
                removed = true;
            }
            else {
                i += size;
            }
        }
        if !removed {
            size /= 2;
        }
    }
    return lines;
}

// Shrinks a case of t to one with the same signature: first by choosing simpler alternatives, one hole at a time,
// then by deleting lines, unless the case checks itself, since deleting lines can break the check.
// Returns the id of the case with the simplest choices, and the lines of its generator.
function shrinkCase(string dir, Template t, string id, string sig) returns [string, string[]]|error {
    var [choices, transform] = check caseChoices(id);
    while true {
        int[][] simpler = from int i in 0 ..< choices.length()
                          from int c in 0 ..< choices[i]
                          select [...choices.slice(0, i), c, ...choices.slice(i + 1)];
        int[][] same = simpler.length() == 0 ? [] : check withSignature(dir, t, simpler, transform, sig);
        if same.length() == 0 {
            break;
        }
        choices = same[0];
    }
    string[] lines = re `\n`.split(instantiate(t, choices, "${" + NUMBER_HOLE + "}"));
    return [caseId(t, choices, transform), sig.startsWith(CHECK_FAILED) ? lines : check shrinkLines(lines, function(string[] candidate) returns boolean|error =>
        (check withSignature(dir, template(t.id, [], candidate), [[]], transform, sig)).length() > 0)];
}

// Runs the cases of the choices, transformed if transform is not "", and returns the choices whose case has the signature.
function withSignature(string dir, Template t, int[][] picks, string transform, string sig) returns int[][]|error {
    check freshDir(dir);
    Case[] cases = check templateCases(dir, t, picks, transform == "" ? [] : [transform]);
    map<map<Outcome>> outcomes = check runCases(dir, cases, sig.startsWith(SANITIZER));
    return from int[] choices in picks
           where cases.some(c => c.id == caseId(t, choices, transform) && caseSignature(c, outcomes) == sig)
           select choices;
}

function freshDir(string dir) returns error? {
    if check file:test(dir, file:EXISTS) {
        check file:remove(dir, file:RECURSIVE);
    }
    check file:createDir(dir, file:RECURSIVE);
}

function signature(string dir, string[] lines, boolean inSubset, readonly & string[] restricted) returns Signature|error {
    string file = dir + "/candidate.bal";
    check io:fileWriteString(file, "\n".'join(...lines) + "\n");
    os:Process[] processes = [];
    foreach Impl impl in impls {
        processes.push(check os:exec({ value: RUN_SCRIPT, arguments: [impl, file, dir] }));
    }
    foreach os:Process p in processes {
        _ = check p.waitForExit();
    }
    Outcomes o = check readOutcomes(dir);
    return [category(o, inSubset, restricted), o.nballerina.kind, o.jballerina.kind, o.nutcracker.kind];
}
