import ballerina/io;

public function main() {
    int i = <int>f(); // @error
    io:println(i);
}

function f() returns int|error {
    return 1;
}
