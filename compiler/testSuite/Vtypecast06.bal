import ballerina/io;

public function main() {
    // xxx add case <int>10.1
    int i = <int>f();
    io:println(i); // @output 10
}

public function f() returns int|boolean {
    return 10;
}
