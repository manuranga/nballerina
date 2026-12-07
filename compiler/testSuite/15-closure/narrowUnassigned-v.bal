import ballerina/io;

public function main() {
    int|string x = 1;
    int|string y = "two";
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
    if y is string {
        io:println(y.length() + g()); // @output 6
    }
}
