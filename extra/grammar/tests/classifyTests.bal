import ballerina/test;

@test:Config {}
function testBaltCases() {
    string balt = "Test-Case: output\nDescription: d\nLabels: a,\n  b\n\nfunction init() {\n}\n\nTest-Case: parser-error\nLabels: c\n\nx\n";
    test:assertEquals(baltCases(balt), [
        { kind: "output", line: 6, src: "function init() {\n}\n" },
        { kind: "parser-error", line: 12, src: "x\n" }
    ]);
}

@test:Config {}
function testClassify() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `m := ("f" "(" ")" ";")*`)));
    test:assertEquals(classify(b, "m", { src: "f();\nf();" }), <Classification>{ inSubset: true });
    test:assertEquals(classify(b, "m", { src: "f();\ng();" }), <Classification>{ inSubset: false, reason: "unexpected g at line 2" });
    test:assertEquals(classify(b, "m", { kind: PARSER_ERROR, line: 3, src: "f();\nf(; // @error" }), <Classification>{ inSubset: true });
    test:assertEquals(classify(b, "m", { kind: PARSER_ERROR, line: 3, src: "g();\nf(; // @error" }),
                      <Classification>{ inSubset: false, reason: "unexpected g at line 3, but first error expected at line 4" });
    test:assertEquals(classify(b, "m", { kind: PARSER_ERROR, src: "f();" }), <Classification>{ inSubset: false, reason: "no syntax error" });
}

@test:Config {}
function testClassifyMethodName() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `m := ("a" "." ("b" "(" ")" | "c") ";")*`)));
    test:assertEquals(classify(b, "m", { src: "a.b();\na.c();" }), <Classification>{ inSubset: false, reason: "unexpected c at line 2" });
    test:assertEquals(classify(b, "m", { src: "a.c(" }), <Classification>{ inSubset: false, reason: "unexpected c at line 1" });
    test:assertEquals(classify(b, "m", { src: "a.(" }), <Classification>{ inSubset: false, reason: "unexpected ( at line 1" });
}

@test:Config {}
function testStartSymbol() returns error? {
    test:assertEquals(startSymbol(check readGrammar("spec-2024R1.txt")), "module-part");
    test:assertEquals(startSymbol(check readGrammar("spec-2024R1.txt:../../docs/subset15.md:../../docs/type-subset.md")), "type-defn");
}
