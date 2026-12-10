import ballerina/io;

public function main() {
    int|error t = 1;
    int i = <int>t; // @error
    io:println(i);
}
