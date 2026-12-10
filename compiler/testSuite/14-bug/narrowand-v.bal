import ballerina/io;

public function main() {
    test("s", true); // @output both
    test("s", 1.5); // @output s
    test(1, true); // @output 1
}

function test(int|string x, boolean|float y) {
    if x is string && y is boolean {
        io:println("both");
    }
    else {
        io:println(x);
    }
}
