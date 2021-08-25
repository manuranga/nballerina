import ballerina/io;

public function main() {
    float i = <float>f(); // @panic bad type cast
    io:println(i); // @output 4.86
}

function f() returns float|boolean {
    return 4.86;
}
