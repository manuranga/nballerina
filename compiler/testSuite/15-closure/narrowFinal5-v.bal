import ballerina/io;

public function main() {
    int v = 1;
    final int|string x = 2;
    if x is int && v > 0 {
        function () returns int f = function () returns int {
            v += x;
            return x;
        };
        io:println(f() + v); // @output 5
    }
}
