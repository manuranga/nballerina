import ballerina/io;

public function main() {
    final int|string x = 1;
    function () returns int|string f = function () returns int|string {
        return x;
    };
    if x is int {
        io:println(x + 1); // @output 2
    }
    io:println(f()); // @output 1
}
