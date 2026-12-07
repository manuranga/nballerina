import ballerina/io;

public function main() {
    boolean b = true;
    if b {
        int|string x = "one";
        x = 1;
        io:println(x); // @output 1
    }
    int|string x = 2;
    if x is int {
        function () returns int f = function () returns int {
            return x;
        };
        io:println(f()); // @output 2
    }
}
