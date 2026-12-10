import ballerina/io;

public function main() {
    byte? b = 221;
    io:println([<byte>21, <byte>b] is [byte, byte]); // @output true
    io:println([<byte>21] is [21]); // @output false
    io:println([<1>1] is [1]); // @output true
    io:println([<byte>(10 + 11)] is [byte]); // @output true
    io:println([<int:Signed8><byte>21] is [int:Signed8 & byte]); // @output true
    io:println([<float>1] is [float]); // @output true
    io:println([<float>1] is [1.0]); // @output false
}
