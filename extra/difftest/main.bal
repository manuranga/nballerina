import ballerina/file;
import ballerina/io;

const USAGE = "usage: difftest compare DIR CLASSIFIED SUBSET | shrink FILE DIR SUBSET | gt ARG...";

public function main(string command, string... args) returns error? {
    if command == "gt" {
        exit(gt(args));
    }
    match [command, args.length()] {
        ["compare", 3] => {
            check compareResults(args[0], args[1], check io:fileReadString(args[2]));
        }
        ["shrink", 3] => {
            check shrink(args[0], args[1], check io:fileReadString(args[2]));
        }
        _ => {
            return error(USAGE);
        }
    }
}

// Reports each program under dir whose outcomes are a finding, then the count of each category.
// Whether a program is in the subset is read from the output of `grammar classify` for the programs,
// named relative to their source directory. Fails if there is an unimplemented error in the subset
// whose id the semantic restrictions in subsetDoc, the document of the subset, do not list.
function compareResults(string dir, string classified, string subsetDoc) returns error? {
    string root = check file:getAbsolutePath(dir);
    map<boolean> inSubset = map from string line in check io:fileReadLines(classified)
                            let int? sep = line.indexOf(".bal:1: ") where sep != ()
                            select [line.substring(0, sep), line.endsWith(": in")];
    readonly & string[] restricted = restrictedIds(subsetDoc);
    map<int> counts = {};
    foreach string path in check programDirs(root) {
        string name = path.substring(root.length() + 1);
        Outcomes o = check readOutcomes(path);
        boolean? isIn = inSubset[name];
        if isIn == () {
            return error(string `${name}: not classified`);
        }
        Category c = category(o, isIn, restricted);
        counts[c] = (counts[c] ?: 0) + 1;
        if c !is NotFinding {
            io:println(string `${name}: ${c}`);
            foreach string line in describe(o) {
                io:println("    " + line);
            }
        }
    }
    foreach Category c in categories {
        int? n = counts[c];
        if n != () {
            io:println(string `${n} ${c}`);
        }
    }
    if counts.hasKey("unimplemented in subset") {
        return error("unimplemented errors in the subset");
    }
}

// Directories under dir with results, in order.
function programDirs(string dir) returns string[]|error {
    string[] dirs = [];
    if check file:test(dir + "/nballerina.status", file:EXISTS) {
        dirs.push(dir);
    }
    foreach file:MetaData m in check file:readDir(dir) {
        if m.dir {
            dirs.push(...check programDirs(m.absPath));
        }
    }
    return dirs.sort();
}

function readOutcomes(string dir) returns Outcomes|error {
    return {
        nballerina: outcome("nballerina", check readRun(dir, "nballerina")),
        jballerina: outcome("jballerina", check readRun(dir, "jballerina")),
        nutcracker: outcome("nutcracker", check readRun(dir, "nutcracker"))
    };
}

function readRun(string dir, Impl impl) returns Run|error {
    string prefix = string `${dir}/${impl}.`;
    string[] status = re ` `.split((check io:fileReadString(prefix + "status")).trim());
    if status.length() != 2 {
        return error(string `bad status in ${prefix}status`);
    }
    return {
        phase: status[0],
        status: check int:fromString(status[1]),
        stdout: check io:fileReadString(prefix + "out"),
        stderr: check io:fileReadString(prefix + "err")
    };
}

// One line for each implementation; distinct outputs are labelled A, B, C.
function describe(Outcomes o) returns string[] {
    string[] outputs = [];
    string[] lines = [];
    foreach Impl impl in impls {
        Outcome x = o.get(impl);
        string line = string `${impl}: ${x.kind}`;
        if x.kind == "output" || x.kind == "panic" {
            int i = outputs.indexOf(x.stdout) ?: outputs.length();
            if i == outputs.length() {
                outputs.push(x.stdout);
            }
            line += " " + "ABC"[i];
        }
        if x.reason != "" {
            line += ": " + x.reason;
        }
        lines.push(line);
    }
    return lines;
}
