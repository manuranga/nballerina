import ballerina/file;
import ballerina/io;
import ballerina/test;

final Template twoHoles = template("g@1", [{ name: "a", alternatives: ["x", "y"] }, { name: "not", alternatives: ["", "!"] }],
                                       ["function case${n}() {", "    io:println(${not}${a});", "}"]);

@test:Config {}
function testTemplate() returns error? {
    string path = check file:createTemp(".balg");
    check io:fileWriteString(path, "// A generator: for tests\n// a: x\n// a: y || z\n// not?: !\nfunction case${n}() {\n    io:println(${not}${a});\n}\n");
    Template t = check readTemplate(path);
    test:assertEquals(t.holes, [{ name: "a", alternatives: ["x", "y || z"] }, { name: "not", alternatives: ["", "!"] }]);
    test:assertEquals(instantiate(t, [1, 1], "3"), "function case3() {\n    io:println(!y || z);\n}");
    test:assertEquals(picks(twoHoles, "product", 0, 10), [[0, 0], [0, 1], [1, 0], [1, 1]]);
    int[][] random = picks(twoHoles, "random", 7, 3);
    test:assertEquals(random, picks(twoHoles, "random", 7, 3));
    test:assertEquals(random.length(), 3);
    test:assertEquals(instantiate(twoHoles, [1, 1], "3"), "function case3() {\n    io:println(!y);\n}");
    test:assertEquals(caseId(twoHoles, [1, 0], "split-or"), "g@1:1.0/split-or");
    test:assertEquals(caseChoices("g@1:1.0/split-or"), [[1, 0], "split-or"]);
    test:assertEquals(caseChoices("g@1:"), [[], ""]);
    var [program, starts] = pack([{ id: "a", n: 4, text: "function case4() {\n}" }, { id: "b", n: 9, text: "function case9() {\n}" }]);
    test:assertEquals(starts, [10, 12]);
    test:assertTrue(program.includes("    io:println(\"@case 9\");\n    case9();\n}\n\nfunction case4() {"));
}

@test:Config {}
function testAttribute() {
    Case[] batch = from int n in 0 ..< 3 select { id: n.toString(), n, text: "" };
    int[] starts = [10, 20, 30];
    map<Outcome> outcomes = {};
    Case[][] rest = attribute("nballerina", batch, starts, { phase: "run", status: 0, stdout: "@case 0\na\n@case 1\n@case 2\nb", stderr: "" }, outcomes);
    test:assertEquals(rest, []);
    test:assertEquals(outcomes, <map<Outcome>>{ "0": { kind: "output", stdout: "a\n" }, "1": { kind: "output", stdout: "" }, "2": { kind: "output", stdout: "b\n" } });
    outcomes = {};
    rest = attribute("nballerina", batch, starts, { phase: "run", status: 134, stdout: "@case 0\na\n@case 1\nb", stderr: "panic: x" }, outcomes);
    test:assertEquals(rest, [[batch[2]]]);
    test:assertEquals(outcomes, <map<Outcome>>{ "0": { kind: "output", stdout: "a\n" }, "1": { kind: "panic", stdout: "b\n", reason: "panic: x" } });
    outcomes = {};
    string stderr = "d/p.bal:25:3: semantic error: bad\n  x\nerror: compilation of 1 file failed";
    rest = attribute("nballerina", batch, starts, { phase: "compile", status: 1, stdout: "", stderr }, outcomes);
    test:assertEquals(rest, [[batch[0], batch[2]]]);
    test:assertEquals(outcomes, <map<Outcome>>{ "1": { kind: "semantic", reason: "d/p.bal:25:3: semantic error: bad" } });
    outcomes = {};
    rest = attribute("nballerina", batch, starts, { phase: "link", status: 1, stdout: "", stderr: "invalid" }, outcomes);
    test:assertEquals(rest, [[batch[0]], [batch[1], batch[2]]]);
    rest = attribute("nballerina", [batch[0]], starts, { phase: "link", status: 1, stdout: "", stderr: "invalid" }, outcomes);
    test:assertEquals(outcomes, <map<Outcome>>{ "0": { kind: "crash", reason: "invalid" } });
}

@test:Config {}
function testCaseSignature() {
    Outcome a = { kind: "output", stdout: "a\n" };
    Outcome b = { kind: "output", stdout: "b\n" };
    Outcome rejected = { kind: "semantic", reason: "d/p.bal:25:3: semantic error: bad 'f12'" };
    Outcome unreachable = { kind: "semantic", reason: "p.bal:2:3: semantic error: unreachable code" };
    Outcome asan = { kind: "crash", reason: "==123==ERROR: AddressSanitizer: SEGV on unknown address 0x0000 (pc 0x1f bp 0x2)" };
    // The outcomes of the original, of the transformed case and of the latter with sanitizers; what the transform preserves
    [Outcome, Outcome, Outcome?, Acceptance?, string][] cases = [
        [a, a, a, (), "ok | nballerina: output"],
        [a, rejected, (), (), "rejected | nballerina: semantic error: bad 'fN'"],
        [a, { kind: "output", stdout: "a\n@fail x\n" }, (), (), "check failed | nballerina: output"],
        [a, a, asan, (), "sanitizer | nballerina: output | nballerina-asan: crash ==N==ERROR: AddressSanitizer: SEGV on unknown address N (pc N bp N)"],
        [a, { kind: "crash", reason: "x" }, (), "->", "crash | nballerina: crash x"],
        [a, a, a, "->", "ok | nballerina: output"],
        [a, b, b, "none", "t changes output | original: output | transformed: output"],
        [a, rejected, (), "->", "t breaks acceptance | original: output | transformed: semantic error: bad 'fN'"],
        [a, unreachable, (), "->", "ok | nballerina: semantic error: unreachable code"],
        [a, rejected, (), "<-", "ok | nballerina: semantic error: bad 'fN'"],
        [rejected, a, a, "<-", "t breaks acceptance | original: semantic error: bad 'fN' | transformed: output"],
        [rejected, a, a, "none", "ok | nballerina: output"]
    ];
    foreach var [original, o, sanitized, acceptance, expected] in cases {
        Case c = { id: acceptance == () ? "g:0" : "g:0/t", n: 0, text: "", acceptance };
        map<Outcome> withSanitizers = sanitized == () ? {} : { [c.id]: sanitized };
        test:assertEquals(caseSignature(c, { nballerina: { "g:0": original, [c.id]: o }, "nballerina-asan": withSanitizers }), expected);
    }
}

@test:Config {}
function testKnownRef() returns error? {
    Known[] known = [{ ref: "#1", signature: "changes output", constructs: ["\\|\\|", "true"], repro: "" }, { ref: "#2", signature: "crash", constructs: [], repro: "" }];
    test:assertEquals(knownRef(known, "t changes output | x", ["a || true", "true || b"]), "#1");
    test:assertEquals(knownRef(known, "t changes output | x", ["a || true", "a || b"]), "#1?");
    test:assertEquals(knownRef(known, "crash | x", ["a"]), "#2?");
    test:assertEquals(knownRef(known, "check failed", ["a || true"]), "");
}
