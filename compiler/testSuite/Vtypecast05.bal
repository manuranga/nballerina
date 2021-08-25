import ballerina/io;

public function main() {
    float f = 10.1;
    int n = <int>f;
    io:println(n); // @output 10

    f = 10.5;
    io:println(<int>f); // @output 10

    f = 11.5;
    io:println(<int>f); // @output 12
}
