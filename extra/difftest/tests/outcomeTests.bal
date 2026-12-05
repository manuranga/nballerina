import ballerina/test;

@test:Config {}
function testOutcome() {
    [Impl, Run, Outcome][] cases = [
        ["nballerina", { phase: "run", status: 0, stdout: "1\n", stderr: "" }, { kind: "output", stdout: "1\n" }],
        ["nballerina", { phase: "compile", status: 1, stdout: "", stderr: "a.bal:1:2: unimplemented error[method-call]: x\n  f()\nerror: compilation of 1 file failed" },
         { kind: "unimplemented", reason: "a.bal:1:2: unimplemented error[method-call]: x", id: "method-call" }],
        ["nballerina", { phase: "compile", status: 1, stdout: "", stderr: "a.bal:1:2: error: x\n  f()" }, { kind: "semantic", reason: "a.bal:1:2: error: x" }],
        ["nballerina", { phase: "compile", status: 1, stdout: "", stderr: "error: internal error: x" }, { kind: "crash", reason: "error: internal error: x" }],
        ["nballerina-asan", { phase: "run", status: 1, stdout: "", stderr: "====\n==1==ERROR: AddressSanitizer: SEGV on unknown address\n    #0 f" },
         { kind: "crash", reason: "==1==ERROR: AddressSanitizer: SEGV on unknown address" }],
        ["nballerina", { phase: "link", status: 1, stdout: "", stderr: "llvm-link: invalid" }, { kind: "crash", reason: "llvm-link: invalid" }],
        ["nballerina", { phase: "run", status: 134, stdout: "1\n", stderr: "panic: divide by zero\n    f 3" }, { kind: "panic", stdout: "1\n", reason: "panic: divide by zero" }],
        ["nballerina", { phase: "run", status: 1, stdout: "1\n", stderr: "error: bad" }, { kind: "panic", stdout: "1\n", reason: "error: bad" }],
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
    Outcome unimplemented = { kind: "unimplemented", id: "module" };
    [Outcome, Outcome, Outcome, boolean, Category][] cases = [
        [a, a, a, true, "agree"],
        [p, { kind: "panic", stdout: "a\n", reason: "y" }, p, true, "agree"],
        [b, a, a, true, "nballerina differs"],
        [unimplemented, a, a, true, "unimplemented in subset"],
        [unimplemented, a, b, true, "unimplemented in subset"],
        [unimplemented, a, a, false, "rejected"],
        [{ kind: "unimplemented", id: "init-function" }, a, a, true, "restricted"],
        [syntax, a, b, false, "rejected"],
        [{ kind: "crash" }, a, a, true, "nballerina crash"],
        [a, b, a, true, "jballerina differs"],
        [a, a, p, true, "nutcracker differs"],
        [a, b, p, true, "all differ"],
        [syntax, { kind: "semantic" }, syntax, true, "error kind differs"]
    ];
    foreach var [nballerina, jballerina, nutcracker, inSubset, expected] in cases {
        test:assertEquals(category({ nballerina, jballerina, nutcracker }, inSubset, ["init-function"]), expected);
    }
}

@test:Config {}
function testRestrictedIds() {
    string doc = "* a (unimplemented: a-b)\n* b `(unimplemented: x)`\nc (unimplemented: c, d-e).\n(unimplemented a)\n";
    test:assertEquals(restrictedIds(doc), ["a-b", "x", "c", "d-e"]);
}
