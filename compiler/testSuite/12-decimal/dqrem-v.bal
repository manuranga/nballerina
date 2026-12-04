import ballerina/io;

// Vectors from dqRemainder.decTest 2.62 of the General Decimal Arithmetic testcases
// (https://speleotrove.com/decimal/), keeping those that apply to Ballerina's decimal type.
public function main() {
    io:println("dqrem001 ", rem(1d, 1d)); // @output dqrem001 0
    io:println("dqrem007 ", rem(1d, 3d)); // @output dqrem007 1
    io:println("dqrem012 ", rem(-2.4d, 1d)); // @output dqrem012 -0.4
    io:println("dqrem018 ", rem(2E0d, 2d)); // @output dqrem018 0
    io:println("dqrem024 ", rem(5d, 0.200d)); // @output dqrem024 0
    io:println("dqrem033 ", rem(1d, 16d)); // @output dqrem033 1
    io:println("dqrem043 ", rem(1d, -16d)); // @output dqrem043 1
    io:println("dqrem052 ", rem(-1d, 8d)); // @output dqrem052 -1
    io:println("dqrem062 ", rem(-1d, -8d)); // @output dqrem062 -1
    io:println("dqrem068 ", rem(999999999.5d, 1d)); // @output dqrem068 0.5
    io:println("dqrem080 ", rem(0E0d, 1d)); // @output dqrem080 0
    io:println("dqrem145 ", rem(0.5d, 2.01d)); // @output dqrem145 0.50
    io:println("dqrem151 ", rem(1d, 2d)); // @output dqrem151 1
    io:println("dqrem156 ", rem(1d, 7d)); // @output dqrem156 1
    io:println("dqrem162 ", rem(3d, 1d)); // @output dqrem162 0
    io:println("dqrem167 ", rem(8d, 1d)); // @output dqrem167 0
    io:println("dqrem174 ", rem(0.52d, 1.020d)); // @output dqrem174 0.520
    io:println("dqrem235 ", rem(-0.6d, 1.020d)); // @output dqrem235 -0.600
    io:println("dqrem304 ", rem(13d, 50d)); // @output dqrem304 13
    io:println("dqrem310 ", rem(1.033d, 1d)); // @output dqrem310 0.033
    io:println("dqrem316 ", rem(1033d, 50d)); // @output dqrem316 33
    io:println("dqrem321 ", rem(2.400d, 1d)); // @output dqrem321 0.400
    io:println("dqrem327 ", rem(1d, 0.300d)); // @output dqrem327 0.100
    io:println("dqrem332 ", rem(1.0000d, 0.3d)); // @output dqrem332 0.1000
    io:println("dqrem338 ", rem(0.50d, 2.01d)); // @output dqrem338 0.50
    io:println("dqrem344 ", rem(0.5d, 0.50000000001d)); // @output dqrem344 0.50000000000
    io:println("dqrem349 ", rem(0.5d, 0.49999999999d)); // @output dqrem349 1E-11
    io:println("dqrem355 ", rem(4.001d, 2d)); // @output dqrem355 0.001
    io:println("dqrem361 ", rem(0.8d, 12d)); // @output dqrem361 0.8
    io:println("dqrem366 ", rem(2.400d, 2d)); // @output dqrem366 0.400
    io:println("dqrem385 ", rem(12345d, 1.1d)); // @output dqrem385 0.8
    io:println("dqrem390 ", rem(12345d, 4.9d)); // @output dqrem390 1.9
    io:println("dqrem396 ", rem(12345d, 5.001d)); // @output dqrem396 2.532
    io:println("dqrem404 ", rem(0.5555d, 1d)); // @output dqrem404 0.5555
    io:println("dqrem409 ", rem(0.555555555d, 1d)); // @output dqrem409 0.555555555
    io:println("dqrem656 ", rem(0d, -1d)); // @output dqrem656 0
    io:println("dqrem804 ", rem(1d, 1234567800d)); // @output dqrem804 1
    io:println("dqrem809 ", rem(12345678901d, 100d)); // @output dqrem809 1
    io:println("dqrem823 ", rem(1234567800d, 10d)); // @output dqrem823 0
    io:println("dqrem828 ", rem(1d, 1234567891d)); // @output dqrem828 1
    io:println("dqrem841 ", rem(100000000.4d, 1d)); // @output dqrem841 0.4
    io:println("dqrem852 ", rem(1000003d, 5d)); // @output dqrem852 3
    io:println("dqrem857 ", rem(13d, 5d)); // @output dqrem857 3
    io:println("dqrem864 ", rem(123e1d, 1000000000000000d)); // @output dqrem864 1230
    io:println("dqrem875 ", rem(123e1d, 10000000000d)); // @output dqrem875 1230
    io:println("dqrem880 ", rem(123e1d, 1000000d)); // @output dqrem880 1230
    io:println("dqrem886 ", rem(123e1d, 1d)); // @output dqrem886 0
    io:println("dqrem894 ", rem(123e1d, 200000000000d)); // @output dqrem894 1230
    io:println("dqrem901 ", rem(123e1d, 200000d)); // @output dqrem901 1230
    io:println("dqrem910 ", rem(123e1d, 5000000000000000d)); // @output dqrem910 1230
    io:println("dqrem915 ", rem(123e1d, 50000000000d)); // @output dqrem915 1230
    io:println("dqrem922 ", rem(123e1d, 50000d)); // @output dqrem922 1230
    io:println("dqrem931 ", rem(123e1d, 900000000000000d)); // @output dqrem931 1230
    io:println("dqrem936 ", rem(123e1d, 9000000000d)); // @output dqrem936 1230
    io:println("dqrem943 ", rem(123e1d, 9000d)); // @output dqrem943 1230
    io:println("dqrem961 ", rem(123e1d, 2999999999999999d)); // @output dqrem961 1230
    io:println("dqrem967 ", rem(123e1d, 8999999999999999d)); // @output dqrem967 1230
    io:println("dqrem1057 ", rem(-1e-277d, 1e+311d)); // @output dqrem1057 -1E-277
    io:println("dqrem1122 ", rem(1234567890123456789012345678901234d, 1.0000000000000000000000000000001d)); // @output dqrem1122 0.5432109876543210987654321098890
    io:println("dqrem1128 ", rem(1234567890123456789012345678901234d, 5.0000000000000000000000000000001d)); // @output dqrem1128 4.3086421975308642197530864219759
}

function rem(decimal x, decimal y) returns decimal {
    return x % y;
}
