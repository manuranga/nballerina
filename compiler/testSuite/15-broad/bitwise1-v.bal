import ballerina/io;

public function main() {
    int i = 300;
    byte b = 7;
    io:println([i & 0xFF] is [byte]); // @output false
    io:println([b & 0xFF] is [byte]); // @output true
    io:println([b | 1] is [byte]); // @output false
    io:println([b | b] is [byte]); // @output true
    io:println([0xFF >> i] is [byte]); // @output false
    io:println([b >> i] is [byte]); // @output true
    io:println([<byte>3 & 1] is [byte]); // @output true
}
