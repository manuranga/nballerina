import ballerina/io;

public function main() {
    float i = <float>f(); // @panic bad type cast
    io:println(i); // @output 8.0
}

function f() returns int|boolean {
    return 8;
}
