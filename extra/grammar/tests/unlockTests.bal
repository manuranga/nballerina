import ballerina/test;

@test:Config {}
function testNballerinaSource() {
    test:assertEquals(nballerinaSource({ kind: "output", src: "function init() {\n    io:println(1);\n}" }),
                      "import ballerina/io;\npublic function main() {\n    io:println(1);\n}");
    test:assertEquals(nballerinaSource({ src: "function init() {\n}" }), "function init() {\n}");
}
