import ballerina/test;

import wso2/nballerina.types as t;
import wso2/nballerina.front.syntax as s;

@test:Config { groups: ["longRunning", "private"] }
function testSubtyping() {
    testSemtypePropositions(generator = generateSubtypeProposition);
}

@test:Config { groups: ["longRunning", "private"] }
function testNonEmptyTypes() {
    testSemtypePropositions(generator = generateNonEmptyProposition);
}

@test:Config { groups: ["longRunning", "private"] }
function testReturnTypes() {
    testSemtypePropositions(generator = generateReturnTypePropositions);
}

@test:Config { groups: ["longRunning", "private"] }
function testSsttPairs() returns error? {
    check writeSsttPairs(3, 1000);
}

// Seed 772 makes a record type with a field named `on`
@test:Config {}
function testPrintedTypesParse() returns error? {
    PropositionGenContext cx = new (t:typeContext(new), 772);
    foreach int depth in 0 ... 1 {
        foreach int _ in 0 ... 30 {
            SubtypeProposition p = generateSubtypeProposition(cx, { depth, rands: [] });
            foreach int i in [p.left, p.right] {
                string src = check cx.types.typeToString(i);
                s:SourceFile file = s:createSourceFile(sourceLines(src), { filename: "" });
                s:ModulePart|error part = s:parseModulePart(check s:scanModulePart(file, 0));
                test:assertTrue(part !is error, "printed type does not parse:\n" + src);
            }
        }
    }
}

function sourceLines(string src) returns string[] {
    string[] lines = [];
    int i = 0;
    while true {
        int? j = src.indexOf("\n", i);
        if j == () {
            lines.push(src.substring(i));
            return lines;
        }
        lines.push(src.substring(i, j));
        i = j + 1;
    }
}
