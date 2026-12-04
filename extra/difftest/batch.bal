import ballerina/file;
import ballerina/io;
import ballerina/lang.regexp;
import ballerina/os;

// Cases are run many to a program, since most of the time of a run does not depend on the size of the program;
// a few programs are run at a time.
const BATCH_SIZE = 50;
const PARALLEL = 3;

// Returns the outcome of each case by implementation and id of the case; the cases that compile are run
// with sanitizers too, if asked for. Leaves the programs and their results in dir, which must be new.
function runCases(string dir, Case[] cases, boolean sanitizers = true) returns map<map<Outcome>>|error {
    map<Outcome> nballerina = check implOutcomes(dir, "nballerina-check", cases);
    Case[] accepted = cases.filter(c => !nballerina.hasKey(c.id));
    future<map<Outcome>|error> asan = start implOutcomes(dir, "nballerina-asan", sanitizers ? accepted : []);
    map<Outcome> ran = check implOutcomes(dir, "nballerina", accepted);
    foreach string id in ran.keys() {
        nballerina[id] = ran.get(id);
    }
    map<Outcome> sanitized = check wait asan;
    return { nballerina, "nballerina-asan": sanitized };
}

function implOutcomes(string dir, Impl impl, Case[] cases) returns map<Outcome>|error {
    map<Outcome> outcomes = {};
    future<map<Outcome>|error>[] running = [];
    foreach int i in int:range(0, cases.length(), BATCH_SIZE) {
        future<map<Outcome>|error> batch = start batchOutcomes(string `${dir}/${impl}-${i}`, impl, cases.slice(i, int:min(i + BATCH_SIZE, cases.length())));
        running.push(batch);
        if running.length() == PARALLEL || i + BATCH_SIZE >= cases.length() {
            foreach var f in running {
                map<Outcome> decided = check wait f;
                foreach string id in decided.keys() {
                    outcomes[id] = decided.get(id);
                }
            }
            running.removeAll();
        }
    }
    return outcomes;
}

// Runs the cases in one program, and again as long as the outcome of the program does not decide those of all its cases.
function batchOutcomes(string prefix, Impl impl, Case[] cases) returns map<Outcome>|error {
    if impl == "nballerina-check" {
        return rejections(prefix, cases);
    }
    map<Outcome> outcomes = {};
    Case[][] batches = [cases];
    int n = 0;
    while batches.length() > 0 {
        Case[] batch = batches.shift();
        var [program, starts] = pack(batch);
        string file = string `${prefix}-${n}.bal`;
        check io:fileWriteString(file, program);
        batches.push(...attribute(impl, batch, starts, check run(impl, file, string `${prefix}-${n}`), outcomes));
        n += 1;
    }
    return outcomes;
}

// Returns the outcome of each case that has a compile error. The compiler stops at the first error of a program,
// but compiles each of the files it is given, so each case is compiled as a file on its own.
function rejections(string dir, Case[] cases) returns map<Outcome>|error {
    check file:createDir(dir);
    foreach Case c in cases {
        check io:fileWriteString(string `${dir}/${c.n}.bal`, IMPORTS + c.text);
    }
    map<string[]> errors = {};
    string file = "";
    foreach string line in re `\n`.split((check run("nballerina-check", dir, dir)).stderr) {
        file = firstMatch(re `.*/([0-9]+)\.bal:[0-9]+:[0-9]+: .*`, [line])[0] ?: file;
        errors[file] = [...errors[file] ?: [], line];
    }
    return map from Case c in cases
               let string[]? own = errors[c.n.toString()]
               where own != ()
               select [c.id, outcome("nballerina", { phase: "compile", status: 1, stdout: "", stderr: "\n".'join(...own) })];
}

function run(Impl impl, string file, string dir) returns Run|error {
    os:Process p = check os:exec({ value: RUN_SCRIPT, arguments: [impl, file, dir] });
    _ = check p.waitForExit();
    return readRun(dir, impl);
}

// Adds to outcomes the outcome of each case of the batch that r decides; returns the batches still to be run.
// A case that stops the program leaves the cases after it to be run. A compile error leaves the cases
// that it is not in; if it is in none, each half of the batch is run.
function attribute(Impl impl, Case[] batch, int[] starts, Run r, map<Outcome> outcomes) returns Case[][] {
    Outcome o = outcome(impl, r);
    // The last line of r.stdout has no newline
    string[] outputs = re `${LABEL}[0-9]+\n`.split(r.stdout + "\n").slice(1);
    int ran = outputs.length();
    if o.kind == "output" || ran > 0 {
        foreach int i in 0 ..< ran {
            boolean stopped = o.kind != "output" && i == ran - 1;
            outcomes[batch[i].id] = stopped ? { kind: o.kind, stdout: outputs[i], reason: o.reason } : { kind: "output", stdout: outputs[i] };
        }
        return ran < batch.length() ? [batch.slice(ran)] : [];
    }
    string[] lines = re `\n`.split(r.stderr);
    int?[] located = from string line in lines select errorCase(starts, line);
    Case[] rest = from int i in 0 ..< batch.length() where located.indexOf(i) == () select batch[i];
    if rest.length() < batch.length() {
        foreach int i in 0 ..< batch.length() {
            if located.indexOf(i) != () {
                string[] own = from int j in 0 ..< lines.length() where located[j] == () || located[j] == i select lines[j];
                outcomes[batch[i].id] = outcome(impl, { phase: r.phase, status: r.status, stdout: "", stderr: "\n".'join(...own) });
            }
        }
        return rest.length() > 0 ? [rest] : [];
    }
    if batch.length() == 1 {
        outcomes[batch[0].id] = o;
        return [];
    }
    return [batch.slice(0, batch.length() / 2), batch.slice(batch.length() / 2)];
}

final regexp:RegExp locatedError = re `[^ ]*\.bal:([0-9]+):[0-9]+: .*error.*`;

// Returns the index of the case that the line locates a compile error in, if any.
function errorCase(int[] starts, string line) returns int? {
    var [at, _] = firstMatch(locatedError, [line]);
    int? found = ();
    foreach int i in 0 ..< starts.length() {
        if at != () && starts[i] <= checkpanic int:fromString(at) {
            found = i;
        }
    }
    return found;
}
