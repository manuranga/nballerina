import ballerina/io;

public function main() {
    final int|string x = 1;
    final int|string y = "two";
    if x is int {
        function () returns int f = function () returns int {
            return x;
        };
        io:println(f()); // @output 1
    }
    function () returns int g = function () returns int {
        if y is string {
            return y.length();
        }
        return 0;
    };
    io:println(g()); // @output 3
}
