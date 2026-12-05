import ballerina/lang.regexp;

// The outcome of running a program on an implementation, classified from what run.sh records.

// nballerina-asan is nBallerina with a runtime built with sanitizers; nballerina-check is its compiler alone.
type Impl "nballerina"|"nballerina-asan"|"nballerina-check"|"jballerina"|"nutcracker";

// The implementations that are compared
final readonly & Impl[] impls = ["nballerina", "jballerina", "nutcracker"];

type ErrorKind "syntax"|"semantic"|"unimplemented";

// A crash is a panic or an internal error in the compiler, or invalid output from it.
type Kind "output"|"panic"|ErrorKind|"crash"|"timeout";

type Outcome readonly & record {|
    Kind kind;
    // Compared for output and panic
    string stdout = "";
    // First relevant line of stderr; not compared
    string reason = "";
    // Id of an unimplemented error from nBallerina
    string? id = ();
|};

// What run.sh records: the last phase run and its exit status.
type Run readonly & record {|
    string phase;
    int status;
    string stdout;
    string stderr;
|};

const TIMEOUT_STATUS = 124;
const ABORT_STATUS = 134;

function outcome(Impl impl, Run r) returns Outcome {
    if r.status == TIMEOUT_STATUS {
        return { kind: "timeout" };
    }
    if r.phase == "run" && r.status == 0 {
        return { kind: "output", stdout: r.stdout };
    }
    string[] lines = re `\n`.split(r.stderr);
    match impl {
        "nballerina"|"nballerina-asan" => {
            return nballerinaOutcome(r, lines);
        }
        "jballerina" => {
            return jballerinaOutcome(r, lines);
        }
        _ => {
            return nutcrackerOutcome(r, lines);
        }
    }
}

function nballerinaOutcome(Run r, string[] lines) returns Outcome {
    if r.phase == "compile" {
        var [kind, reason] = firstMatch(re `^.*:[0-9]+:[0-9]+: (?:(syntax|semantic|unimplemented) )?error(\[[a-z-]+\])?: .*`, lines);
        if kind is ErrorKind {
            return { kind, reason, id: unimplementedId(reason) };
        }
        // The compiler did not always print the kind
        if reason != "" {
            return { kind: "semantic", reason };
        }
    }
    else if r.phase == "run" && ((r.status == ABORT_STATUS && lines[0].startsWith("panic: ")) || (r.status == 1 && lines[0].startsWith("error: "))) {
        return { kind: "panic", stdout: r.stdout, reason: lines[0] };
    }
    return crash(lines);
}

function unimplementedId(string reason) returns string? {
    var [id, _] = firstMatch(re `.*: unimplemented error\[([a-z-]+)\]: .*`, [reason]);
    return id;
}

function jballerinaOutcome(Run r, string[] lines) returns Outcome {
    string[] crashes = lines.filter(line => jballerinaCrash.isFullMatch(line));
    if crashes.length() > 0 {
        return crash(crashes);
    }
    if lines.indexOf("error: compilation contains errors") == () {
        return panicOutcome(r, lines);
    }
    string[] errors = lines.filter(line => line.startsWith("ERROR ["));
    string[] syntax = errors.filter(line => jballerinaSyntaxError.isFullMatch(line));
    if syntax.length() > 0 {
        return { kind: "syntax", reason: syntax[0] };
    }
    return errors.length() > 0 ? { kind: "semantic", reason: errors[0] } : crash(lines);
}

// An exception in the compiler, or a Java exception at run time
final regexp:RegExp jballerinaCrash = re `(ballerina: Oh no, something really went wrong.*|ERROR .* Compilation failed due to an unhandled exception|error: java\..*)`;

// Messages of the parser's diagnostics (syntax_diagnostic_message.properties) that cannot be semantic ones
// (compiler.properties), as of 2201.14.2; most syntax errors have one of these.
final regexp:RegExp jballerinaSyntaxError = re `ERROR \[[^\]]*\] (missing (.* token|[^ ]+ keyword|identifier|type descriptor|expression|.* literal|function name|variable name|field name|tuple member|match pattern|binary operator)|invalid token '.*'|invalid expression statement|invalid escape sequence .*|leading zeros in numeric literals|no whitespaces allowed .*|intervening whitespaces .*)`;

function nutcrackerOutcome(Run r, string[] lines) returns Outcome {
    var [code, reason] = firstMatch(re `^(?:error|fatal)\[([A-Z_]+)\]: .*`, lines);
    match code {
        "SYNTAX_ERROR" => {
            return { kind: "syntax", reason };
        }
        "SEMANTIC_ERROR" => {
            return { kind: "semantic", reason };
        }
        "UNIMPLEMENTED_ERROR" => {
            return { kind: "unimplemented", reason };
        }
        () => {
            return panicOutcome(r, lines);
        }
    }
    return crash(lines);
}

// A panic, or an error returned by main, is reported as `error: ` followed by the error.
function panicOutcome(Run r, string[] lines) returns Outcome {
    var [_, reason] = firstMatch(re `^error: .*`, lines);
    return reason == "" ? crash(lines) : { kind: "panic", stdout: r.stdout, reason };
}

// The reason is the report of a sanitizer if there is one.
function crash(string[] lines) returns Outcome {
    var [_, report] = firstMatch(re `.*(Sanitizer|runtime error): .*`, lines);
    return { kind: "crash", reason: report == "" ? lines[0] : report };
}

// Returns the first group, if any, and the first line of lines that matches re.
function firstMatch(regexp:RegExp re, string[] lines) returns [string?, string] {
    foreach string line in lines {
        regexp:Groups? groups = re.fullMatchGroups(line);
        if groups != () {
            regexp:Span? group = groups.length() > 1 ? groups[1] : ();
            return [group == () ? () : group.substring(), line];
        }
    }
    return [(), ""];
}
