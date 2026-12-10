import ballerina/io;

public function main() {
    test(true); // @output true
    test(1.5); // @output 1.5
}

function test(boolean|float x) {
    while x is boolean {
        break;
    }
    io:println(x);
}
