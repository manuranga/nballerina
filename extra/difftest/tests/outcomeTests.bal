import ballerina/test;

@test:Config {}
function testOutcome() {
    [Impl, Run, Outcome][] cases = [
        ["nballerina", { phase: "run", status: 0, stdout: "1\n", stderr: "" }, { kind: "output", stdout: "1\n" }],
        ["nballerina", { phase: "compile", status: 1, stdout: "", stderr: "a.bal:1:2: unimplemented error: x\n  f()\nerror: compilation of 1 file failed" },
         { kind: "unimplemented", reason: "a.bal:1:2: unimplemented error: x" }],
        ["nballerina", { phase: "compile", status: 1, stdout: "", stderr: "error: internal error: x" }, { kind: "crash", reason: "error: internal error: x" }],
        ["nballerina", { phase: "link", status: 1, stdout: "", stderr: "llvm-link: invalid" }, { kind: "crash", reason: "llvm-link: invalid" }],
        ["nballerina", { phase: "run", status: 134, stdout: "1\n", stderr: "panic: divide by zero\n    f 3" }, { kind: "panic", stdout: "1\n", reason: "panic: divide by zero" }],
        ["nballerina", { phase: "run", status: 139, stdout: "", stderr: "" }, { kind: "crash" }],
        ["nballerina", { phase: "run", status: 124, stdout: "", stderr: "" }, { kind: "timeout" }],
        ["jballerina", { phase: "run", status: 1, stdout: "", stderr: "Compiling source\nERROR [a.bal:(4:1,4:1)] missing semicolon token\nerror: compilation contains errors" },
         { kind: "syntax", reason: "ERROR [a.bal:(4:1,4:1)] missing semicolon token" }],
        ["jballerina", { phase: "run", status: 1, stdout: "", stderr: "ERROR [a.bal:(5:18,5:41)] missing required parameter 'b' in call to 'f()'\nerror: compilation contains errors" },
         { kind: "semantic", reason: "ERROR [a.bal:(5:18,5:41)] missing required parameter 'b' in call to 'f()'" }],
        ["jballerina", { phase: "run", status: 1, stdout: "", stderr: "ERROR [a.bal:(3:13,3:16)] incompatible types\nerror: compilation contains errors" },
         { kind: "semantic", reason: "ERROR [a.bal:(3:13,3:16)] incompatible types" }],
        ["jballerina", { phase: "run", status: 1, stdout: "a\n", stderr: "Running executable\n\nerror: bad\n\tat a:main(a.bal:4)" }, { kind: "panic", stdout: "a\n", reason: "error: bad" }],
        ["jballerina", { phase: "run", status: 1, stdout: "", stderr: "ERROR [.:(1:1,1:1)] Compilation failed due to an unhandled exception\nerror: compilation contains errors" },
         { kind: "crash", reason: "ERROR [.:(1:1,1:1)] Compilation failed due to an unhandled exception" }],
        ["jballerina", { phase: "run", status: 1, stdout: "", stderr: "Running executable\n\nerror: java.lang.VerifyError: Bad type" }, { kind: "crash", reason: "error: java.lang.VerifyError: Bad type" }],
        ["nutcracker", { phase: "run", status: 1, stdout: "", stderr: "error[SYNTAX_ERROR]: missing semicolon token\n --> a.bal:4:1" },
         { kind: "syntax", reason: "error[SYNTAX_ERROR]: missing semicolon token" }],
        ["nutcracker", { phase: "run", status: 1, stdout: "", stderr: "fatal[UNIMPLEMENTED_ERROR]: x unimplemented" },
         { kind: "unimplemented", reason: "fatal[UNIMPLEMENTED_ERROR]: x unimplemented" }],
        ["nutcracker", { phase: "run", status: 1, stdout: "", stderr: "error[INTERNAL_ERROR]: x" }, { kind: "crash", reason: "error[INTERNAL_ERROR]: x" }],
        ["nutcracker", { phase: "run", status: 2, stdout: "", stderr: "panic: runtime error\ngoroutine 1" }, { kind: "crash", reason: "panic: runtime error" }]
    ];
    foreach var [impl, r, expected] in cases {
        test:assertEquals(outcome(impl, r), expected, r.stderr);
    }
}

@test:Config {}
function testCategory() {
    Outcome a = { kind: "output", stdout: "a\n" };
    Outcome b = { kind: "output", stdout: "b\n" };
    Outcome p = { kind: "panic", stdout: "a\n", reason: "x" };
    Outcome syntax = { kind: "syntax" };
    Outcome unimplemented = { kind: "unimplemented" };
    [Outcome, Outcome, Outcome, Category][] cases = [
        [a, a, a, "agree"],
        [p, { kind: "panic", stdout: "a\n", reason: "y" }, p, "agree"],
        [b, a, a, "nballerina differs"],
        [unimplemented, a, a, "unimplemented in subset"],
        [{ kind: "crash" }, a, a, "nballerina crash"],
        [a, b, a, "jballerina differs"],
        [a, a, p, "nutcracker differs"],
        [a, b, p, "all differ"],
        [syntax, { kind: "semantic" }, syntax, "error kind differs"]
    ];
    foreach var [nballerina, jballerina, nutcracker, expected] in cases {
        test:assertEquals(category({ nballerina, jballerina, nutcracker }), expected);
    }
}
