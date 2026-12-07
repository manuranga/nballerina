import ballerina/test;

@test:Config {}
function testTransforms() returns error? {
    Bnf b = check bnf(layersDefinitions(check readGrammar("spec-2024R1.txt:../../docs/subset15.md")));
    [string, string, string?][] cases = [
        ["split-or", "if a || b && c { f(); } else { g(); }", "if a { f(); } else if b && c { f(); } else { g(); }"],
        ["split-or", "if a || b || c { f(); }", "if a || b { f(); } else if c { f(); }"],
        ["split-or", "if (a || b) && c { f(); }", ()],
        ["split-or", "if true || b { f(); }", ()],
        ["split-or", "if a { f(); } else if x is int || true { g(); }", "if a { f(); } else if x is int { g(); } else if true { g(); }"],
        ["split-and", "if a && b { f(); } else { g(); }", "if a { if b { f(); } else { g(); } } else { g(); }"],
        ["split-and", "if a || b && c { f(); }", ()],
        ["split-and", "if a && true { f(); }", ()],
        ["value-cond", "boolean v = a || b;", "boolean v = false; if a || b { v = true; }"],
        ["value-cond", "final boolean v = a || b;", ()],
        ["value-cond", "boolean v = a;", ()],
        ["cond-value", "if x is int { f(); } else { g(); }", "boolean cond5 = x is int; if cond5 { f(); } else { g(); }"],
        ["cond-value", "if a { f(); }", ()]
    ];
    foreach var [name, stmt, expected] in cases {
        string? result = transformed(b, transforms.get(name), string `function f() { ${stmt} }`);
        test:assertEquals(result, expected == () ? () : string `function f() { ${expected} }`, stmt);
    }
}
