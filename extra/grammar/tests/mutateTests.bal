import ballerina/test;

@test:Config {}
function testNodeText() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `m := call*
call := "f" "(" [arg] ")" ";"
arg := "x" | "y" "+" arg`)));
    string src = "f(x);\nf(y  +  x);";
    Token[] tokens = sourceTokens(src);
    Node? tree = parse(b, "m", tokens);
    if tree == () {
        test:assertFail("no parse");
    }
    Program p = { path: "", src, tokens, nodes: treeNodes(tree) };
    test:assertEquals(from Node n in p.nodes where n.name == "arg" select nodeText(p, n), ["x", "y  +  x", "x"]);
}

@test:Config {}
function testRandom() {
    Rng x = { state: 7 };
    Rng y = { state: 7 };
    int[] xs = from int _ in 0 ..< 10 select random(x, 10);
    test:assertEquals(xs, from int _ in 0 ..< 10 select random(y, 10));
    test:assertTrue(xs.every(n => n >= 0 && n < 10));
}
