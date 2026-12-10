import ballerina/io;

public function main() {
    io:println(f()); // @output 1
};

function f() returns int {
    return 1;
};
