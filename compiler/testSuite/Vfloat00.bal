import ballerina/io;
public function main() {
    float f = 0.1;
    io:println(f); // @output 0.1

    // XXX fix precision
    io:println(0.333333333); // @output 0.333333
}
