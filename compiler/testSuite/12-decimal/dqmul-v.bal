import ballerina/io;

// Vectors from dqMultiply.decTest 2.62 of the General Decimal Arithmetic testcases
// (https://speleotrove.com/decimal/), keeping those that apply to Ballerina's decimal type.
public function main() {
    io:println("dqmul000 ", mul(2d, 2d)); // @output dqmul000 4
    io:println("dqmul004 ", mul(1.20d, 2d)); // @output dqmul004 2.40
    io:println("dqmul007 ", mul(-1.20d, 2d)); // @output dqmul007 -2.40
    io:println("dqmul011 ", mul(2.5d, 4d)); // @output dqmul011 10.0
    io:println("dqmul016 ", mul(9.99999999999999999d, 9.99999999999999999d)); // @output dqmul016 99.99999999999999980000000000000000
    io:println("dqmul021 ", mul(0d, 0d)); // @output dqmul021 0
    io:println("dqmul038 ", mul(5.00d, -1E-3d)); // @output dqmul038 -0.00500
    io:println("dqmul052 ", mul(0.9d, 0.8d)); // @output dqmul052 0.72
    io:println("dqmul062 ", mul(123.45d, 1e+9d)); // @output dqmul062 1.2345E+11
    io:println("dqmul065 ", mul(123.45d, 1e12d)); // @output dqmul065 1.2345E+14
    io:println("dqmul090 ", mul(1230123456456789d, 0.1d)); // @output dqmul090 123012345645678.9
    io:println("dqmul103 ", mul(9d, 900d)); // @output dqmul103 8100
    io:println("dqmul107 ", mul(9d, 9000000d)); // @output dqmul107 81000000
    io:println("dqmul110 ", mul(9d, 9000000000d)); // @output dqmul110 81000000000
    io:println("dqmul114 ", mul(9d, 90000000000000d)); // @output dqmul114 810000000000000
    io:println("dqmul133 ", mul(3d, 300d)); // @output dqmul133 900
    io:println("dqmul136 ", mul(3d, 300000d)); // @output dqmul136 900000
    io:println("dqmul140 ", mul(3d, 3000000000d)); // @output dqmul140 9000000000
    io:println("dqmul144 ", mul(3d, 30000000000000d)); // @output dqmul144 90000000000000
    io:println("dqmul148 ", mul(3d, 300000000000000000d)); // @output dqmul148 900000000000000000
    io:println("dqmul151 ", mul(3d, 300000000000000000000d)); // @output dqmul151 900000000000000000000
    io:println("dqmul301 ", mul(900000000000000000d, 9d)); // @output dqmul301 8100000000000000000
    io:println("dqmul305 ", mul(900000000000000000d, 90000d)); // @output dqmul305 81000000000000000000000
    io:println("dqmul308 ", mul(900000000000000000d, 90000000d)); // @output dqmul308 81000000000000000000000000
    io:println("dqmul312 ", mul(900000000000000000d, 900000000000d)); // @output dqmul312 810000000000000000000000000000
    io:println("dqmul316 ", mul(900000000000000000d, 9000000000000000d)); // @output dqmul316 8100000000000000000000000000000000
    io:println("dqmul320 ", mul(9000000000000000000000d, 9000000000000000d)); // @output dqmul320 8.100000000000000000000000000000000E+37
    io:println("dqmul323 ", mul(9000000000000000000000000d, 9000000000000000d)); // @output dqmul323 8.100000000000000000000000000000000E+40
    io:println("dqmul547 ", mul(1d, 0d)); // @output dqmul547 0
    io:println("dqmul563 ", mul(0d, 1.0d)); // @output dqmul563 0
    io:println("dqmul907 ", mul(1d, 0.09999999999999999999999999999999999d)); // @output dqmul907 0.09999999999999999999999999999999999
    io:println("dqmul912 ", mul(130E-2d, 12E-1d)); // @output dqmul912 1.560
    io:println("dqmul1002 ", mul(1d, 100d)); // @output dqmul1002 100
    io:println("dqmul1005 ", mul(1d, 100000d)); // @output dqmul1005 100000
    io:println("dqmul1009 ", mul(1d, 1000000000d)); // @output dqmul1009 1000000000
    io:println("dqmul1013 ", mul(1d, 10000000000000d)); // @output dqmul1013 10000000000000
    io:println("dqmul1017 ", mul(1d, 100000000000000000000000000d)); // @output dqmul1017 100000000000000000000000000
    io:println("dqmul1020 ", mul(1d, 1000000000000000000000000000000000d)); // @output dqmul1020 1000000000000000000000000000000000
    io:println("dqmul1024 ", mul(10d, 1000d)); // @output dqmul1024 10000
    io:println("dqmul1028 ", mul(10d, 10000000d)); // @output dqmul1028 100000000
    io:println("dqmul1031 ", mul(10d, 10000000000d)); // @output dqmul1031 100000000000
    io:println("dqmul1035 ", mul(10d, 100000000000000d)); // @output dqmul1035 1000000000000000
    io:println("dqmul1039 ", mul(10d, 1000000000000000000000000000d)); // @output dqmul1039 10000000000000000000000000000
    io:println("dqmul1043 ", mul(100d, 10d)); // @output dqmul1043 1000
    io:println("dqmul1046 ", mul(100d, 10000d)); // @output dqmul1046 1000000
    io:println("dqmul1050 ", mul(100d, 100000000d)); // @output dqmul1050 10000000000
    io:println("dqmul1054 ", mul(100d, 1000000000000d)); // @output dqmul1054 100000000000000
    io:println("dqmul1057 ", mul(100d, 1000000000000000000000000d)); // @output dqmul1057 100000000000000000000000000
    io:println("dqmul1061 ", mul(1000d, 0.01d)); // @output dqmul1061 10.00
    io:println("dqmul1065 ", mul(1000d, 100d)); // @output dqmul1065 100000
    io:println("dqmul1069 ", mul(1000d, 1000000d)); // @output dqmul1069 1000000000
    io:println("dqmul1072 ", mul(1000d, 1000000000d)); // @output dqmul1072 1000000000000
    io:println("dqmul1076 ", mul(1000d, 1000000000000000d)); // @output dqmul1076 1000000000000000000
    io:println("dqmul1080 ", mul(1000d, 1000000000000000000000000000000d)); // @output dqmul1080 1000000000000000000000000000000000
    io:println("dqmul1083 ", mul(10000d, 0.1d)); // @output dqmul1083 1000.0
    io:println("dqmul1087 ", mul(10000d, 1000d)); // @output dqmul1087 10000000
    io:println("dqmul1091 ", mul(10000d, 10000000d)); // @output dqmul1091 100000000000
    io:println("dqmul1095 ", mul(10000d, 100000000000d)); // @output dqmul1095 1000000000000000
    io:println("dqmul1098 ", mul(10000d, 100000000000000000000000d)); // @output dqmul1098 1000000000000000000000000000
    io:println("dqmul1108 ", mul(10000d, 99999999999d)); // @output dqmul1108 999999999990000
}

function mul(decimal x, decimal y) returns decimal {
    return x * y;
}
