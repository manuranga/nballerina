import ballerina/test;

@test:Config {}
function testSourceTokens() {
    test:assertEquals(from Token t in sourceTokens("x>>=1.5e-3f;// c\n'int \"a\\\"b\"`x${y}`.5")
                      select [t.text, t.joined, t.punct], [
        ["x", false, false], [">", true, true], [">", true, true], ["=", true, true], ["1.5e-3f", true, false],
        [";", true, true], ["'int", false, false], ["\"a\\\"b\"", false, false], ["`", true, true], ["x", true, false],
        ["${", true, true], ["y", false, false], ["}", false, true], ["`", true, true],
        [".5", true, false]
    ]);
    test:assertEquals(from Token t in sourceTokens("1..<0x1Fp2.e") select t.text, ["1", ".", ".", "<", "0x1Fp2", ".", "e"]);
}

@test:Config {}
function testCoverage() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar("s := \"a\" [t] \"b\"\nt := \"c\" | s")));
    test:assertEquals(from Sentence s in coverage(b, "s") select s.text, ["a b", "a c b", "a a b b"]);
}

@test:Config {}
function testInclusion() returns error? {
    Bnf subset = check bnf(definitions(check parseGrammar("e := t | e \"+\" t\nt := \"x\" | \"(\" e \")\"")));
    Bnf superset = check bnf(definitions(check parseGrammar("e := \"x\" | e \"+\" e | \"(\" \"x\" \")\"")));
    Inclusion result = inclusion(subset, superset, ["e"]);
    test:assertEquals(from Counterexample c in result.counterexamples select c.sentence.text, ["( x + x )"]);
    test:assertEquals(inclusion(superset, subset, ["e"]).counterexamples, []);
}

@test:Config {}
function testUnterminatedString() {
    test:assertEquals(from Token t in sourceTokens("\"ab\nc") select [t.text, t.line], [["\"ab", 1], ["c", 2]]);
}
