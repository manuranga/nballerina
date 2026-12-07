import ballerina/io;

public function main() {
    final int|string y = "two";
    function () returns int f = function () returns int {
        if y is string {
            function () returns int g = function () returns int {
                return y.length();
            };
            return g();
        }
        return 0;
    };
    io:println(f()); // @output 3
}
