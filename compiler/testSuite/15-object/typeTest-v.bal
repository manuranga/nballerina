import ballerina/io;

type O object {
    public int x;
    public function f(int y) returns int;
};

public function main() {
    any a = 1;
    io:println(a is O); // @output false
    io:println(a is object {}); // @output false
    io:println(a is O|int); // @output true
    O|int[] b = [];
    io:println(b is O); // @output false
}
