import ballerina/io;

public function main() {
    string|int|error v = "x";
    string|int s = <string|int>v; // @error
    io:println(s);
}
