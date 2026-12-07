import ballerina/test;

@test:Config {}
function testNballerinaSource() {
    test:assertEquals(nballerinaSource({ kind: "output", src: "function init() {\n    io:println(1);\n}" }),
                      "import ballerina/io;\npublic function main() {\n    io:println(1);\n}");
    test:assertEquals(nballerinaSource({ src: "function init() {\n}" }), "function init() {\n}");
}

@test:Config {}
function testTally() returns error? {
    Profile[] profiles = [
        { path: "a.bal", line: 1, ids: ["s/1"] },
        { path: "b.bal", line: 1, ids: ["s/1", "f/1"] },
        { path: "c.bal", line: 1, ids: ["s/1", "f/1", "g/1"] },
        { path: "d.bal", line: 1, ids: ["s/1"] },
        { path: "e.bal", line: 1, ids: () }
    ];
    map<Classification> classes = check readClassifications(string `a.bal:1: in
b.bal:1: out: unexpected f at line 1
c.bal:1: out: unexpected f at line 1
d.bal:1: error out: unexpected int at line 2
e.bal:1: out: unexpected x at line 1
4 in, 1 out`);
    Tally t = check tally(profiles, classes, { "s/1": true }, { "f/1": true });
    test:assertEquals(t.inFiles, { "a.bal": 1 });
    test:assertEquals(t.usingFiles, { "b.bal": 1, "c.bal": 1 });
    test:assertEquals(from Profile p in t.unlocked select p.path, ["b.bal"]);
    test:assertEquals(from var [p, reason] in t.outside select [p.path, reason], [["d.bal", "unexpected int at line 2"]]);
    test:assertTrue(tally(profiles, {}, {}, {}) is error);
}

@test:Config {}
function testFeatures() {
    test:assertEquals(featureIds(" a/1 \tb/2: c d: e"), ["a/1", "b/2"]);
    test:assertEquals(unmatchedToken("unexpected end of input, but first error expected at line 3"), "unexpected end of input");
    test:assertEquals(withoutExtension("a.b/c.profile"), "a.b/c");
}
