import ballerina/io;

const decimal C = -0.0d - 1.7976931348623157E308d;

public function main() {
    io:println(C); // @output -1.7976931348623157E+308
    io:println(-0.0d - 1.7976931348623157E308d); // @output -1.7976931348623157E+308
    io:println(-1.7976931348623157E308d - 0E10d); // @output -1.7976931348623157E+308
    io:println(0d - 5E1d); // @output -5E+1
    io:println(5E33d - -0d); // @output 5E+33
    io:println(-0.00d - 7d); // @output -7
    io:println(1.5d - 0d); // @output 1.5
    io:println(0d - 1E-6143d); // @output -1E-6143
    io:println(0.0d - -0E-10d); // @output 0
    io:println(sub(-0.0d, 1.7976931348623157E308d)); // @output -1.7976931348623157E+308
    io:println(sub(-1.7976931348623157E308d, 0E10d)); // @output -1.7976931348623157E+308
    io:println(sub(0d, 5E1d)); // @output -5E+1
    io:println(sub(5E33d, -0d)); // @output 5E+33
    io:println(sub(-0.00d, 7d)); // @output -7
    io:println(sub(1.5d, 0d)); // @output 1.5
    io:println(sub(0d, 1E-6143d)); // @output -1E-6143
    io:println(sub(0.0d, -0E-10d)); // @output 0
}

function sub(decimal x, decimal y) returns decimal {
    return x - y;
}
