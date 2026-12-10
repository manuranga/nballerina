import ballerina/io;

public function main() {
    any|error x = 1;
    int i = <int>x; // @error
    io:println(i);
}
