import ballerina/io;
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

@test:Config {}
function testProfileInterpolation() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(check io:fileReadString("spec-2024R1.txt"))));
    Node? tree = parse(b, MODULE_PART, sourceTokens("function f(int x) returns string {\n    return string `n = ${x > 0 ? x : -x}`;\n}"));
    if tree == () {
        test:assertFail("no parse");
    }
    string[] ids = profile(b, tree);
    test:assertTrue(ids.indexOf("string-template-expr/1") != () && ids.indexOf("interpolation/1") != () && ids.indexOf("ternary-conditional-expr/1") != ());
    test:assertFalse(ids.some(id => id.startsWith("Backtick")));
}

@test:Config {}
function testProfileTaggedData() returns error? {
    Bnf b = check bnf(definitions(check parseGrammar(check io:fileReadString("spec-2024R1.txt"))));
    // Source, alternatives its profile has, and alternatives it does not have
    [string, string[], string[]][] cases = [
        ["byte[] a = base16 `aa\n bb`;", ["literal/5"], ["template-expr/3"]],
        ["byte[] a = base64 `AAAA bb==`;", ["literal/5"], ["template-expr/3"]],
        ["var r = re `a+${x}`;", ["template-expr/3", "tagged-data-template-expr/1", "data-tag/1"], ["literal/5"]],
        ["type T m:U;", ["other-type-descriptor/1", "type-reference/2"], ["simple-type-descriptor/5", "tagged-data-type-descriptor/1"]]
    ];
    foreach var [src, used, unused] in cases {
        Node? tree = parse(b, MODULE_PART, sourceTokens(src));
        string[] ids = tree == () ? [] : profile(b, tree);
        test:assertTrue(used.every(id => ids.indexOf(id) != ()) && !unused.some(id => ids.indexOf(id) != ()), src);
    }
}

@test:Config {}
function testLocations() {
    test:assertEquals(locations("a:b:1: c:2: x"), [["a:b:1: c", "2", "x"], ["a:b", "1", "c:2: x"]]);
    test:assertEquals(locations("a:: x:b: 1:"), []);
    test:assertEquals(readClassifications("a.bal:3: out: unexpected \"b:1: c\" at line 3"),
                      { "a.bal:3": { inSubset: false, reason: "unexpected \"b:1: c\" at line 3" } });
}
