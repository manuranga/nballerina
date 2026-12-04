import ballerina/io;
import ballerina/os;

// The category of a finding, and the kind of outcome on each implementation.
type Signature readonly & [Category, Kind, Kind, Kind];

// Must be run from the directory of this package, with the environment that run.sh needs.
const RUN_SCRIPT = "./run.sh";

// A generated program outside the subset has a name ending with this.
const OUT_SUFFIX = "-out";

// Shrinks a program by deleting lines while its signature stays the same; writes the result to dir/shrunk.bal.
function shrink(string file, string dir) returns error? {
    boolean inSubset = !file.endsWith(OUT_SUFFIX + ".bal");
    string[] lines = re `\n`.split(check io:fileReadString(file));
    Signature sig = check signature(dir, lines, inSubset);
    if sig[0] is "agree"|"rejected" {
        return error(string `${file} is not a finding: ${sig[0]}`);
    }
    io:println(string `${sig.toString()}: ${lines.length()} lines`);
    lines = check shrinkLines(lines, function(string[] candidate) returns boolean|error => check signature(dir, candidate, inSubset) == sig);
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

function signature(string dir, string[] lines, boolean inSubset) returns Signature|error {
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
    return [category(o, inSubset), o.nballerina.kind, o.jballerina.kind, o.nutcracker.kind];
}
