import ballerina/io;

// Vectors from dqMinus.decTest 2.62 of the General Decimal Arithmetic testcases
// (https://speleotrove.com/decimal/), keeping those that apply to Ballerina's decimal type.
public function main() {
    io:println("dqmns001 ", neg(7.50d)); // @output dqmns001 -7.50
    io:println("dqmns101 ", neg(7d)); // @output dqmns101 -7
    io:println("dqmns102 ", neg(-7d)); // @output dqmns102 7
    io:println("dqmns103 ", neg(75d)); // @output dqmns103 -75
    io:println("dqmns104 ", neg(-75d)); // @output dqmns104 75
    io:println("dqmns105 ", neg(7.50d)); // @output dqmns105 -7.50
    io:println("dqmns106 ", neg(-7.50d)); // @output dqmns106 7.50
    io:println("dqmns107 ", neg(7.500d)); // @output dqmns107 -7.500
    io:println("dqmns108 ", neg(-7.500d)); // @output dqmns108 7.500
    io:println("dqmns111 ", neg(0d)); // @output dqmns111 0
    io:println("dqmns121 ", neg(2682682682682682682682682682682682d)); // @output dqmns121 -2682682682682682682682682682682682
    io:println("dqmns122 ", neg(-2682682682682682682682682682682682d)); // @output dqmns122 2682682682682682682682682682682682
    io:println("dqmns123 ", neg(1341341341341341341341341341341341d)); // @output dqmns123 -1341341341341341341341341341341341
    io:println("dqmns124 ", neg(-1341341341341341341341341341341341d)); // @output dqmns124 1341341341341341341341341341341341
    io:println("dqmns131 ", neg(9.999999999999999999999999999999999E+6144d)); // @output dqmns131 -9.999999999999999999999999999999999E+6144
    io:println("dqmns132 ", neg(1E-6143d)); // @output dqmns132 -1E-6143
    io:println("dqmns133 ", neg(1.000000000000000000000000000000000E-6143d)); // @output dqmns133 -1.000000000000000000000000000000000E-6143
    io:println("dqmns136 ", neg(-1.000000000000000000000000000000000E-6143d)); // @output dqmns136 1.000000000000000000000000000000000E-6143
    io:println("dqmns137 ", neg(-1E-6143d)); // @output dqmns137 1E-6143
    io:println("dqmns138 ", neg(-9.999999999999999999999999999999999E+6144d)); // @output dqmns138 9.999999999999999999999999999999999E+6144
}

function neg(decimal x) returns decimal {
    return -x;
}
