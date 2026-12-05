import ballerina/io;

public function main() {
    int m = 7;
    io:println([m, m] is [int, int]); // @output true
    io:println([m, m] is [7, 7]); // @output false
    io:println([1, "a"] is [int, string]); // @output true
    boolean b = [1, 2, 3] is int[];
    io:println(b); // @output true
    io:println({ a: m } is record {| int a; |}); // @output true
}
