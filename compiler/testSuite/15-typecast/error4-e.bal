import ballerina/io;

public function main() {
    int|error t = 1;
    any a = <any>t; // @error
    io:println(a);
}
