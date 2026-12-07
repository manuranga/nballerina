import ballerina/io;

public function main() {
    final int|string y = "two";
    function (boolean) returns int f = function (boolean b) returns int {
        if b {
            if y !is string {
                return 0;
            }
        }
        else {
            return -1;
        }
        return y.length();
    };
    io:println(f(true)); // @output 3
}
