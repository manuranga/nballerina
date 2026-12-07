import ballerina/io;

// A float has an exponent outside 1e-6 <= |x| < 1e21, written like toExpString's:
// `e`, a sign, and at least two digits.
public function main() {
    io:println(0.000001); // @output 0.000001
    io:println(-0.000001); // @output -0.000001
    io:println(9.999999999999997e-7); // @output 9.999999999999997e-07
    io:println(-9.999999999999997e-7); // @output -9.999999999999997e-07
    io:println(1.5e-7); // @output 1.5e-07
    io:println(1e-10); // @output 1e-10
    io:println(999999999999999900000.0); // @output 999999999999999900000.0
    io:println(-999999999999999900000.0); // @output -999999999999999900000.0
    io:println(1e21); // @output 1e+21
    io:println(-1e21); // @output -1e+21
    io:println(1.5e21); // @output 1.5e+21
    io:println(1e100); // @output 1e+100
    io:println(1.7976931348623157e308); // @output 1.7976931348623157e+308
    io:println(2.2250738585072014e-308); // @output 2.2250738585072014e-308
    io:println(4.940656e-318); // @output 4.940656e-318
    io:println(5e-324); // @output 5e-324
    io:println(-5e-324); // @output -5e-324
}
