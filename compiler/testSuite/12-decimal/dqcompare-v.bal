import ballerina/io;

// Vectors from dqCompare.decTest 2.62 of the General Decimal Arithmetic testcases
// (https://speleotrove.com/decimal/), keeping those that apply to Ballerina's decimal type.
public function main() {
    io:println("dqcom001 ", compare(-2d, -2d)); // @output dqcom001 0
    io:println("dqcom010 ", compare(-1d, 2d)); // @output dqcom010 -1
    io:println("dqcom018 ", compare(1d, 0d)); // @output dqcom018 1
    io:println("dqcom032 ", compare(-20d, -10d)); // @output dqcom032 -1
    io:println("dqcom041 ", compare(0E0d, -20d)); // @output dqcom041 1
    io:println("dqcom049 ", compare(10d, 10d)); // @output dqcom049 0
    io:println("dqcom064 ", compare(-2.0d, 1.0d)); // @output dqcom064 -1
    io:println("dqcom080 ", compare(1.0d, 2.0d)); // @output dqcom080 -1
    io:println("dqcom093 ", compare(-9.999999999999999999999999999999999E+6144d, -9.999999999999999999999999999999999E+6144d)); // @output dqcom093 0
    io:println("dqcom108 ", compare(7.0d, 70E-1d)); // @output dqcom108 0
    io:println("dqcom126 ", compare(80E-1d, 7d)); // @output dqcom126 1
    io:println("dqcom143 ", compare(8E+0d, 9.0d)); // @output dqcom143 -1
    io:println("dqcom201 ", compare(-7.0d, 7d)); // @output dqcom201 -1
    io:println("dqcom210 ", compare(-7d, 70E-1d)); // @output dqcom210 -1
    io:println("dqcom227 ", compare(-8.0d, 7E+0d)); // @output dqcom227 -1
    io:println("dqcom245 ", compare(-0.8E+1d, 9d)); // @output dqcom245 -1
    io:println("dqcom303 ", compare(7E+0d, -7.0d)); // @output dqcom303 1
    io:println("dqcom320 ", compare(8.0d, -7.0d)); // @output dqcom320 1
    io:println("dqcom329 ", compare(8d, -.7E+1d)); // @output dqcom329 1
    io:println("dqcom347 ", compare(8.0d, -9E+0d)); // @output dqcom347 1
    io:println("dqcom404 ", compare(-70E-1d, -7.0d)); // @output dqcom404 0
    io:println("dqcom422 ", compare(-8d, -7.0d)); // @output dqcom422 -1
    io:println("dqcom440 ", compare(-8.0d, -9.0d)); // @output dqcom440 1
    io:println("dqcom448 ", compare(-8.0d, -90E-1d)); // @output dqcom448 1
    io:println("dqcom457 ", compare(1000d, 10.0d)); // @output dqcom457 1
    io:println("dqcom474 ", compare(123.999999999999999999456000000000E+89d, 123.999999999999999999456E+89d)); // @output dqcom474 0
    io:println("dqcom482 ", compare(123.9999999999999999994560E+89d, 123.999999999999999999456E+89d)); // @output dqcom482 0
    io:println("dqcom494 ", compare(123.999999999999999999456E-89d, 123.999999999999999999456000E-89d)); // @output dqcom494 0
    io:println("dqcom505 ", compare(1d, 1E-10d)); // @output dqcom505 1
    io:println("dqcom513 ", compare(1d, 1E-2d)); // @output dqcom513 1
    io:println("dqcom523 ", compare(1d, 1E+7d)); // @output dqcom523 -1
    io:println("dqcom531 ", compare(1d, 1E+15d)); // @output dqcom531 -1
    io:println("dqcom548 ", compare(1E-7d, 1d)); // @output dqcom548 -1
    io:println("dqcom557 ", compare(1E+2d, 1d)); // @output dqcom557 1
    io:println("dqcom566 ", compare(1E+10d, 1d)); // @output dqcom566 1
    io:println("dqcom583 ", compare(0.000000987654321d, 1E-12d)); // @output dqcom583 1
    io:println("dqcom592 ", compare(0.000000987654321d, 1E-3d)); // @output dqcom592 -1
    io:println("dqcom600 ", compare(12d, 12.2345d)); // @output dqcom600 -1
    io:println("dqcom609 ", compare(12.000000000d, 12.2345d)); // @output dqcom609 -1
    io:println("dqcom618 ", compare(12.1234d, 12.00000000d)); // @output dqcom618 1
    io:println("dqcom626 ", compare(-12.000000d, -12.2345d)); // @output dqcom626 1
    io:println("dqcom635 ", compare(-12.1234d, -12.00000d)); // @output dqcom635 -1
    io:println("dqcom683 ", compare(12d, 12.000d)); // @output dqcom683 0
    io:println("dqcom691 ", compare(12.0d, 12d)); // @output dqcom691 0
    io:println("dqcom700 ", compare(1234567899999999999999999990123456d, 1234567899999999999999999990123455d)); // @output dqcom700 1
    io:println("dqcom721 ", compare(12345678000d, 1d)); // @output dqcom721 1
    io:println("dqcom729 ", compare(12345678901d, 1d)); // @output dqcom729 1
    io:println("dqcom745 ", compare(1d, 1.000001d)); // @output dqcom745 -1
    io:println("dqcom882 ", compare(0.100d, 9E-6143d)); // @output dqcom882 1
    io:println("dqcom905 ", compare(1e-77d, 1e-11d)); // @output dqcom905 -1
    io:println("dqcomp1006 ", compare(1d, 1.0000000000000000000000000000d)); // @output dqcomp1006 0
    io:println("dqcomp1015 ", compare(1d, 1.0000000000000000000d)); // @output dqcomp1015 0
    io:println("dqcomp1023 ", compare(1d, 1.00000000000d)); // @output dqcomp1023 0
    io:println("dqcomp1032 ", compare(1d, 1.00d)); // @output dqcomp1032 0
    io:println("dqcomp1048 ", compare(1.00000000000000000000000000d, 1d)); // @output dqcomp1048 0
    io:println("dqcomp1056 ", compare(1.000000000000000000d, 1d)); // @output dqcomp1056 0
    io:println("dqcomp1065 ", compare(1.000000000d, 1d)); // @output dqcomp1065 0
    io:println("dqcomp1081 ", compare(0d, 1.000000000000000000000000000000000d)); // @output dqcomp1081 -1
    io:println("dqcomp1089 ", compare(0d, 9.000000000000000000000000000000000d)); // @output dqcomp1089 -1
    io:println("dqcomp1099 ", compare(9.000000000000000000000000000000000d, 0d)); // @output dqcomp1099 1
}

function compare(decimal x, decimal y) returns int {
    if x < y {
        return -1;
    }
    else if x == y {
        return 0;
    }
    return 1;
}
