import ballerina/io;

public function main() {
    1 x = 1;
    true t = true;
    io:println([-x, ~x, x + x] is [-1, -2, 2]); // @output true
    io:println([x + 1] is [2]); // @output false
    io:println([x < x, x == x, !t, t && t] is [false, true, false, true]); // @output true
    io:println([x < 2] is [true]); // @output false
    io:println([x == 1] is [true]); // @output false
    io:println([t && true] is [true]); // @output false
    io:println([false && t] is [false]); // @output false
    io:println([t || x == 1] is [true]); // @output true
    io:println([x == 1 || t] is [true]); // @output false
    io:println([!(x == 1)] is [false]); // @output false
    int i = x;
    io:println([i is int] is [true]); // @output true
    io:println([1 is int] is [true]); // @output true
    io:println([1 is 1] is [true]); // @output false
}
