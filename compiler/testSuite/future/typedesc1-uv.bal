import ballerina/io;

type T int;

public function main() {
    any x = T;
    io:println(x is int); // @output false
}
