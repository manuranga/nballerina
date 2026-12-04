import ballerina/test;

@test:Config {}
function testProfile() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `module-part := stmt*
stmt := "var" ["final"] "x" ";" | ("a" | "b")+ ";"`)));
    Node? tree = parse(b, MODULE_PART, sourceTokens("var x; a b;"));
    if tree == () {
        test:assertFail("no parse");
    }
    test:assertEquals(profile(b, tree), ["module-part/1", "module-part/1/1/1", "stmt/1", "stmt/2", "stmt/2/1/1", "stmt/2/1/2"]);
}

@test:Config {}
function testFrontier() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `m := s*
s := e ";" | "var" e ";" | ["final"] "let" e ";"
e := "x" | c | e "+" e
c := t | n
t := e "?" e ":" e
n := e "?:" e`)));
    map<true> used = { "m/1": true, "m/1/1/1": true, "s/1": true, "e/1": true };
    test:assertEquals(frontier(b, used), [["s/2"], ["s/3"], ["e/2", "c/1", "t/1"], ["e/2", "c/2", "n/1"], ["e/3"]]);
}

@test:Config {}
function testRhsText() returns error? {
    string text = string `"a"NR [b | c] (d e)* ^"f" | 'g"' | "a" .. "z"`;
    test:assertEquals(rhsText((check parseGrammar("x := " + text))[0].rhs), string `"a"NR [b | c] (d e)* ^"f" | 'g"' | 0x61 .. 0x7A`);
}
