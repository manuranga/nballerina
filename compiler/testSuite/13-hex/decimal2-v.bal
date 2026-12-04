import ballerina/io;

public function main() {
    decimal d = 0x12;
    io:println(d); // @output 18
    decimal d2 = 0xFFFFFFFFFFFFFFFFFF;
    io:println(d2); // @output 4722366482869645213695
    decimal|string d3 = 0X1aB;
    io:println(d3); // @output 427
}
