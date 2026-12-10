import ballerina/io;

// Vectors from dqSubtract.decTest 2.62 of the General Decimal Arithmetic testcases
// (https://speleotrove.com/decimal/), keeping those that apply to Ballerina's decimal type.
public function main() {
    io:println("dqsub001 ", sub(0d, 0d)); // @output dqsub001 0
    io:println("dqsub007 ", sub(2d, 3d)); // @output dqsub007 -1
    io:println("dqsub016 ", sub(-3d, 2d)); // @output dqsub016 -5
    io:println("dqsub026 ", sub(3d, -2d)); // @output dqsub026 5
    io:println("dqsub033 ", sub(1d, 1d)); // @output dqsub033 0
    io:println("dqsub040 ", sub(5.75d, 3.3d)); // @output dqsub040 2.45
    io:println("dqsub045 ", sub(1.3d, 0.3d)); // @output dqsub045 1.0
    io:println("dqsub062 ", sub(7000d, 10000e+34d)); // @output dqsub062 -9.999999999999999999999999999999999E+37
    io:println("dqsub068 ", sub(10000e+34d, 70000d)); // @output dqsub068 9.999999999999999999999999999999993E+37
    io:println("dqsub098 ", sub(3.00d, .3d)); // @output dqsub098 2.70
    io:println("dqsub104 ", sub(3.0d, 0.3d)); // @output dqsub104 2.7
    io:println("dqsub120 ", sub(10.23456784d, 10.23456789d)); // @output dqsub120 -5E-8
    io:println("dqsub126 ", sub(10.23456790d, 10.23456789d)); // @output dqsub126 1E-8
    io:println("dqsub131 ", sub(10.23456781d, 10.23456786d)); // @output dqsub131 -5E-8
    io:println("dqsub137 ", sub(10.23456787d, 10.23456786d)); // @output dqsub137 1E-8
    io:println("dqsub143 ", sub(0.999999999d, 1d)); // @output dqsub143 -1E-9
    io:println("dqsub161 ", sub(0E0d, .97983d)); // @output dqsub161 -0.97983
    io:println("dqsub167 ", sub(0d, .911d)); // @output dqsub167 -0.911
    io:println("dqsub173 ", sub(0d, .2d)); // @output dqsub173 -0.2
    io:println("dqsub205 ", sub(0d, -.307d)); // @output dqsub205 0.307
    io:println("dqsub212 ", sub(0d, -.2234d)); // @output dqsub212 0.2234
    io:println("dqsub223 ", sub(-56267E-9d, 0d)); // @output dqsub223 -0.000056267
    io:println("dqsub229 ", sub(-56267E-1d, 0d)); // @output dqsub229 -5626.7
    io:println("dqsub243 ", sub(0d, -56267E-9d)); // @output dqsub243 0.000056267
    io:println("dqsub249 ", sub(0d, -56267E-1d)); // @output dqsub249 5626.7
    io:println("dqsub323 ", sub(0.9998d, 0.0002d)); // @output dqsub323 0.9996
    io:println("dqsub347 ", sub(10000e+9d, 70d)); // @output dqsub347 9999999999930
    io:println("dqsub353 ", sub(70d, 10000e+9d)); // @output dqsub353 -9999999999930
    io:println("dqsub361 ", sub(1d, 0.0001d)); // @output dqsub361 0.9999
    io:println("dqsub370 ", sub(1d, 0d)); // @output dqsub370 1
    io:println("dqsub911 ", sub(159579.444d, 89827.5229d)); // @output dqsub911 69751.9211
    io:println("dqsub925 ", sub(133.0000000000000000000000000123456d, 43.00000000000000000000000001234560d)); // @output dqsub925 90.00000000000000000000000000000000
    io:println("dqsub390 ", sub(-56267E-10d, 0d)); // @output dqsub390 -0.0000056267
    io:println("dqsub396 ", sub(-56267E-1d, 0d)); // @output dqsub396 -5626.7
    io:println("dqsub402 ", sub(-5E-4d, 0d)); // @output dqsub402 -0.0005
    // Not decTest's answer: nBallerina doesn't apply X3.274's integer rewrite (#172).
    io:println("dqsub407 ", sub(-5E33d, 0d)); // @output dqsub407 -5E+33
    io:println("dqsub421 ", sub(0d, -56267E-6d)); // @output dqsub421 0.056267
    io:println("dqsub426 ", sub(0d, -56267E-1d)); // @output dqsub426 5626.7
    io:println("dqsub432 ", sub(0d, -5E-4d)); // @output dqsub432 0.0005
    // Not decTest's answer: nBallerina doesn't apply X3.274's integer rewrite (#172).
    io:println("dqsub437 ", sub(0d, -5E33d)); // @output dqsub437 5E+33
    io:println("dqsub462 ", sub(1E+12d, -1.111d)); // @output dqsub462 1000000000001.111
    io:println("dqsub468 ", sub(-1d, -7E+15d)); // @output dqsub468 6999999999999999
    io:println("dqsub470 ", sub(0.4444444444444444444444444444444444d, -0.5555555555555555555555555555555563d)); // @output dqsub470 1.000000000000000000000000000000001
    io:println("dqsub474 ", sub(0.4444444444444444444444444444444444d, -0.5555555555555555555555555555555559d)); // @output dqsub474 1.000000000000000000000000000000000
    io:println("dqsub478 ", sub(0.4444444444444444444444444444444444d, -0.5555555555555555555555555555555555d)); // @output dqsub478 0.9999999999999999999999999999999999
    io:println("dqsub480 ", sub(0.4444444444444444444444444444444444d, -0.5555555555555555555555555555555553d)); // @output dqsub480 0.9999999999999999999999999999999997
    io:println("dqsub516 ", sub(1231234555555555555555555567456789d, 1d)); // @output dqsub516 1231234555555555555555555567456788
    io:println("dqsub525 ", sub(1231234555555555555555555567456789d, 0.49d)); // @output dqsub525 1231234555555555555555555567456789
    io:println("dqsub531 ", sub(1231234555555555555555555567456789d, 0.51d)); // @output dqsub531 1231234555555555555555555567456788
    io:println("dqsub536 ", sub(1231234555555555555555555567456789d, 1d)); // @output dqsub536 1231234555555555555555555567456788
    io:println("dqsub542 ", sub(1231234555555555555555555567456788d, 0.500000001d)); // @output dqsub542 1231234555555555555555555567456787
    io:println("dqsub620 ", sub(0d, 1231234555555555555555555567456789d)); // @output dqsub620 -1231234555555555555555555567456789
    io:println("dqsub626 ", sub(0.499999d, 1231234555555555555555555567456789d)); // @output dqsub626 -1231234555555555555555555567456789
    io:println("dqsub631 ", sub(0.51d, 1231234555555555555555555567456789d)); // @output dqsub631 -1231234555555555555555555567456788
    io:println("dqsub637 ", sub(1.00000001d, 1231234555555555555555555567456789d)); // @output dqsub637 -1231234555555555555555555567456788
    io:println("dqsub650 ", sub(0d, 1231234555555555555555555567456789d)); // @output dqsub650 -1231234555555555555555555567456789
    io:println("dqsub673 ", sub(1234567456789d, 1234567456789.5d)); // @output dqsub673 -0.5
    io:println("dqsub684 ", sub(1234567456789d, 1234567456789.9d)); // @output dqsub684 -0.9
    io:println("dqsub689 ", sub(1234567456788d, 1234567456788.9d)); // @output dqsub689 -0.9
    io:println("dqsub901 ", sub(2E-3d, 1.002d)); // @output dqsub901 -1.000
    io:println("dqsub906 ", sub(2.00000E-3d, 1.0020000d)); // @output dqsub906 -1.00000000
    io:println("dqsub1128 ", sub(1E2d, 1E4d)); // @output dqsub1128 -9.9E+3
}

function sub(decimal x, decimal y) returns decimal {
    return x - y;
}
