import ballerina/io;

function f() returns int {
    return 1;
    panic error("unreachable");
    io:println("unreachable"); // @error
}

public function main() {
}
