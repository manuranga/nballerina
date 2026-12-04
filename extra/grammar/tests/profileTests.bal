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
