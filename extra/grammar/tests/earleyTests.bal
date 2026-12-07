import ballerina/io;
import ballerina/test;

@test:Config {}
function testSpecSentences() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(check io:fileReadString("spec-2024R1.txt"))));
    [string, string, boolean][] cases = [
        ["module-part", "function main() { int x = 1; }", true],
        ["module-part", "function main() { int x = 1 }", false],
        ["module-part", "# Adds one.\n#\n# + x - a number\nfunction f(int x) returns int { return x + 1; }", true],
        ["module-part", "type R record {\n    # The name.\n    string name;\n};", true],
        ["module-part", "function f() { int x = 1; # not documentation\n}", false],
        ["import-decl", "import ballerina/lang.int;", true],
        ["import-decl", "import ballerina/lang.'int;", false],
        ["import-decl", "import wso2/nballerina.types.'json as j;", false],
        ["module-part", "function int() {}", false],
        ["expression", "a + b * c", true],
        ["expression", "x >> 2 >>> 3", true],
        ["expression", "x > > 2", false],
        ["type-descriptor", "map<map<int>>", true],
        ["type-descriptor", "int[][]", true],
        ["type-descriptor", "int|string[]?", true],
        ["statement", "x >>= 1;", true],
        ["statement", "x > >= 1;", false],
        ["expression", "1.5e10", true],
        ["expression", "0x1p3", true],
        ["expression", "\"a\\tb\"", true],
        ["expression", "int:MAX_VALUE", true],
        ["expression", "'int", true],
        ["expression", "string `a${b + 1}c`", true],
        ["expression", "string `${foo.bar} $$x $`", true],
        ["expression", "xml `<a>${x}</a>`", true],
        ["expression", "`a${string `b${c}`}d`", true],
        ["expression", "string `${kind}_create`", true],
        ["expression", "string `a${b +}c`", false],
        ["expression", "int", false],
        ["identifier", "foo", true],
        ["floating-point-literal", "0x1.8p1", true],
        ["floating-point-literal", "1.", false]
    ];
    foreach var [root, src, expected] in cases {
        Token[] tokens = b.lexical.hasKey(root) ? charTokens(src) : sourceTokens(src);
        test:assertEquals(recognizes(b, root, tokens), expected, src);
    }
}

@test:Config {}
function testReservedKeywords() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `s := "a" | "b" "c"NR | "c" | d
d := "e"NR | identifier
identifier := "A" .. "z"+`)));
    test:assertEquals(b.reserved, { a: true, b: true });
}

@test:Config {}
function testParseTree() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `m := call*
call := "f" "(" [arg] ")" ";"
arg := "x" | "y" "+" arg`)));
    Node? tree = parse(b, "m", sourceTokens("f(x);\nf(y + x);"));
    if tree == () {
        test:assertFail("no parse");
    }
    test:assertEquals(from Node n in treeNodes(tree) where n.name == "arg" select [n.begin, n.end, n.alt], [[2, 3, 0], [7, 10, 1], [9, 10, 0]]);
    test:assertEquals(parse(b, "m", sourceTokens("f(y);")), ());
}

@test:Config {}
function testDeepTree() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(string `m := call*
call := "f" "(" ")" ";"`)));
    Node? tree = parse(b, "m", sourceTokens("".'join(...from int i in 0 ..< 20000 select "f();")));
    if tree == () {
        test:assertFail("no parse");
    }
    test:assertEquals(treeNodes(tree).filter(n => n.name == "call").length(), 20000);
}
