import ballerina/io;

public function main() {
    test(1); // @output int
    // @output 1
    test(1.5); // @output 1.5
}

function test(int|float x) {
    if x is int {
        io:println("int");
    }
    io:println(x);
}
