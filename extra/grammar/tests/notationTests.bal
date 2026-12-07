import ballerina/test;

@test:Config {}
function testParse() returns error? {
    Production[] prods = check parseGrammar(string `a := "x" [b]* | 'y"'NR
  | 0xA .. "z" | ^ b
b := a+ but not ("x" | c?)`);
    test:assertEquals(prods, [
        {
            name: "a",
            rhs: <Choice>{
                alternatives: [
                    <Seq>{ members: [<Terminal>{ text: "x" }, <Repeat>{ body: <Option>{ body: <Ref>{ name: "b" } }, min: 0 }] },
                    <Terminal>{ text: "y\"", nr: true },
                    <CharRange>{ min: 0xA, max: 0x7A },
                    <Complement>{ body: <Ref>{ name: "b" } }
                ]
            },
            line: 1
        },
        {
            name: "b",
            rhs: <Difference>{
                body: <Repeat>{ body: <Ref>{ name: "a" }, min: 1 },
                except: <Choice>{ alternatives: [<Terminal>{ text: "x" }, <Option>{ body: <Ref>{ name: "c" } }] }
            },
            line: 3
        }
    ]);
}

@test:Config {}
function testParseError() {
    [string, int][] cases = [
        ["a := b\nc = d", 2],
        ["a := \"x", 1],
        ["a :=\n  b | ", 2],
        ["a := b # comment", 1],
        ["a := \"xy\" .. \"z\"", 1]
    ];
    foreach var [text, line] in cases {
        Production[]|SyntaxError result = parseGrammar(text);
        if result is SyntaxError {
            test:assertEquals(result.detail().line, line, text);
        }
        else {
            test:assertFail(text);
        }
    }
}

@test:Config {}
function testLint() returns error? {
    Production[] prods = check parseGrammar("a := b c\nb := \"x\" | b d\nb := \"y\"\nd := \"z\"\ne := a");
    test:assertEquals(lint("a", prods, { c: <Terminal>{ text: "c" } }), [
        { line: 3, message: "duplicate definition of b" },
        { line: 5, message: "unused e" }
    ]);
    test:assertEquals(lint("a", prods, {})[1], { line: 1, message: "undefined c in a" });
    test:assertEquals(inherited(prods, { c: <Terminal>{ text: "c" }, f: <Terminal>{ text: "f" } }), ["c"]);
}

@test:Config {}
function testMarkdownGrammar() {
    test:assertEquals(markdownGrammar("# T\n```grammar\na := b\n```\n```\nc := d\n```\n```grammar\ne := f\n```"),
                      "\n\na := b\n\n\n\n\n\ne := f\n");
}

@test:Config {}
function testSpecGrammar() returns error? {
    string html = string `<code class="grammar">x</code><pre
class="grammar">where-clause := <code>where</code><sub>NR</sub> expression
StringChar := ^ ( 0xA | <code>\</code> | <code>"</code> | <code>&lt;</code> )
</pre><pre class="grammar">wait-future-expr := expression <em>but not</em> mapping-constructor-expr</pre>`;
    test:assertEquals(markupText(html), string `<code class="grammar">x</code><pre
class="grammar">where-clause := "where"NR expression
StringChar := ^ ( 0xA | "\" | '"' | "<" )
</pre><pre class="grammar">wait-future-expr := expression but not mapping-constructor-expr</pre>`);
    test:assertEquals(markupText("<code>a<i>b</i></code> <code>&amp;lt;</code>"), "<code>a<i>b</i></code> \"&lt;\"");
    test:assertTrue(specGrammar(html) is error);
}
