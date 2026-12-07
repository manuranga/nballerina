import ballerina/io;

const C = 1;

public function main() {
    io:println([1, 1.0, "a", true, ()] is [int, float, string, boolean, ()]); // @output true
    io:println([1] is [1]); // @output false
    io:println([C] is [int]); // @output true
    io:println([C] is [1]); // @output false
    io:println([-1, 1 + 1, !true, 1 < 2, 1 == 1, 1 === 1] is [int, int, boolean, boolean, boolean, boolean]); // @output true
    io:println([-1] is [-1]); // @output false
    io:println([1 == 1] is [true]); // @output false
    io:println([C + 1] is [2]); // @output false
}
