import ballerina/io;

public function main() {
    any a = 1;
    if a !is anydata {
        any b = a;
        io:println(b);
    }
    io:println(a); // @output 1
}
