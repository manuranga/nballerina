import ballerina/io;

// Vectors from Ryu's d2s_test.cc (https://github.com/ulfjack/ryu): the shortest digits that
// round-trip, closest to the value. Each line prints Ryu's form, then Ballerina's.
public function main() {
    io:println("0E0 ", scaled(0, 0)); // @output 0E0 0.0
    io:println("-0E0 ", -scaled(0, 0)); // @output -0E0 -0.0
    io:println("1E0 ", scaled(1, 0)); // @output 1E0 1.0
    io:println("-1E0 ", -scaled(1, 0)); // @output -1E0 -1.0
    io:println("2.2250738585072014E-308 ", scaled(1, -1022)); // @output 2.2250738585072014E-308 2.2250738585072014e-308
    io:println("1.7976931348623157E308 ", scaled(9007199254740991, 971)); // @output 1.7976931348623157E308 1.7976931348623157e+308
    io:println("5E-324 ", scaled(1, -1074)); // @output 5E-324 5e-324
    io:println("4.940656E-318 ", scaled(15625, -1068)); // @output 4.940656E-318 4.940656e-318
    io:println("1.18575755E-316 ", scaled(46875, -1065)); // @output 1.18575755E-316 1.18575755e-316
    io:println("2.989102097996E-312 ", scaled(9453140625, -1068)); // @output 2.989102097996E-312 2.989102097996e-312
    io:println("9.0608011534336E15 ", scaled(276513707075, 15)); // @output 9.0608011534336E15 9060801153433600.0
    io:println("4.708356024711512E18 ", scaled(280639888329, 24)); // @output 4.708356024711512E18 4708356024711512000.0
    io:println("9.409340012568248E18 ", scaled(140210092255, 26)); // @output 9.409340012568248E18 9409340012568248000.0
    io:println("1.2345678E0 ", scaled(5559999084043613, -52)); // @output 1.2345678E0 1.2345678
    io:println("5.764607523034235E39 ", scaled(2384185791015625, 81)); // @output 5.764607523034235E39 5.764607523034235e+39
    io:println("1.152921504606847E40 ", scaled(2384185791015625, 82)); // @output 1.152921504606847E40 1.152921504606847e+40
    io:println("2.305843009213694E40 ", scaled(2384185791015625, 83)); // @output 2.305843009213694E40 2.305843009213694e+40
    io:println("1E0 ", scaled(1, 0)); // @output 1E0 1.0
    io:println("1.2E0 ", scaled(5404319552844595, -52)); // @output 1.2E0 1.2
    io:println("1.23E0 ", scaled(2769713770832855, -51)); // @output 1.23E0 1.23
    io:println("1.234E0 ", scaled(694680242521899, -49)); // @output 1.234E0 1.234
    io:println("1.2345E0 ", scaled(5559693739988877, -52)); // @output 1.2345E0 1.2345
    io:println("1.23456E0 ", scaled(694995494495815, -49)); // @output 1.23456E0 1.23456
    io:println("1.234567E0 ", scaled(5559995481163911, -52)); // @output 1.234567E0 1.234567
    io:println("1.2345678E0 ", scaled(5559999084043613, -52)); // @output 1.2345678E0 1.2345678
    io:println("1.23456789E0 ", scaled(5559999489367579, -52)); // @output 1.23456789E0 1.23456789
    io:println("1.234567895E0 ", scaled(2779999755942789, -51)); // @output 1.234567895E0 1.234567895
    io:println("1.2345678901E0 ", scaled(5559999489817939, -52)); // @output 1.2345678901E0 1.2345678901
    io:println("1.23456789012E0 ", scaled(5559999489908011, -52)); // @output 1.23456789012E0 1.23456789012
    io:println("1.234567890123E0 ", scaled(2779999744960761, -51)); // @output 1.234567890123E0 1.234567890123
    io:println("1.2345678901234E0 ", scaled(1389999872480831, -50)); // @output 1.2345678901234E0 1.2345678901234
    io:println("1.23456789012345E0 ", scaled(5559999489923549, -52)); // @output 1.23456789012345E0 1.23456789012345
    io:println("1.234567890123456E0 ", scaled(694999936240447, -49)); // @output 1.234567890123456E0 1.234567890123456
    io:println("1.2345678901234567E0 ", scaled(5559999489923579, -52)); // @output 1.2345678901234567E0 1.2345678901234567
    io:println("4.294967294E0 ", scaled(4835703276206717, -50)); // @output 4.294967294E0 4.294967294
    io:println("4.294967295E0 ", scaled(4835703277332617, -50)); // @output 4.294967295E0 4.294967295
    io:println("4.294967296E0 ", scaled(4835703278458517, -50)); // @output 4.294967296E0 4.294967296
    io:println("4.294967297E0 ", scaled(4835703279584417, -50)); // @output 4.294967297E0 4.294967297
    io:println("4.294967298E0 ", scaled(4835703280710317, -50)); // @output 4.294967298E0 4.294967298
    io:println("1.7800590868057611E-307 ", scaled(1, -1019)); // @output 1.7800590868057611E-307 1.7800590868057611e-307
    io:println("2.8480945388892175E-306 ", scaled(9007199254740991, -1068)); // @output 2.8480945388892175E-306 2.8480945388892175e-306
    io:println("2.446494580089078E-296 ", scaled(1, -982)); // @output 2.446494580089078E-296 2.446494580089078e-296
    io:println("4.8929891601781557E-296 ", scaled(9007199254740991, -1034)); // @output 4.8929891601781557E-296 4.8929891601781557e-296
    io:println("1.8014398509481984E16 ", scaled(1, 54)); // @output 1.8014398509481984E16 18014398509481984.0
    io:println("3.6028797018963964E16 ", scaled(9007199254740991, 2)); // @output 3.6028797018963964E16 36028797018963964.0
    io:println("2.900835519859558E-216 ", scaled(1, -716)); // @output 2.900835519859558E-216 2.900835519859558e-216
    io:println("5.801671039719115E-216 ", scaled(9007199254740991, -768)); // @output 5.801671039719115E-216 5.801671039719115e-216
    io:println("3.196104012172126E-27 ", scaled(2227359412607875, -139)); // @output 3.196104012172126E-27 3.196104012172126e-27
    io:println("9.007199254740991E15 ", scaled(9007199254740991, 0)); // @output 9.007199254740991E15 9007199254740991.0
    io:println("9.007199254740992E15 ", scaled(1, 53)); // @output 9.007199254740992E15 9007199254740992.0
    io:println("1E0 ", scaled(1, 0)); // @output 1E0 1.0
    io:println("1.2E1 ", scaled(3, 2)); // @output 1.2E1 12.0
    io:println("1.23E2 ", scaled(123, 0)); // @output 1.23E2 123.0
    io:println("1.234E3 ", scaled(617, 1)); // @output 1.234E3 1234.0
    io:println("1.2345E4 ", scaled(12345, 0)); // @output 1.2345E4 12345.0
    io:println("1.23456E5 ", scaled(1929, 6)); // @output 1.23456E5 123456.0
    io:println("1.234567E6 ", scaled(1234567, 0)); // @output 1.234567E6 1234567.0
    io:println("1.2345678E7 ", scaled(6172839, 1)); // @output 1.2345678E7 12345678.0
    io:println("1.23456789E8 ", scaled(123456789, 0)); // @output 1.23456789E8 123456789.0
    io:println("1.23456789E9 ", scaled(617283945, 1)); // @output 1.23456789E9 1234567890.0
    io:println("1.234567895E9 ", scaled(1234567895, 0)); // @output 1.234567895E9 1234567895.0
    io:println("1.2345678901E10 ", scaled(12345678901, 0)); // @output 1.2345678901E10 12345678901.0
    io:println("1.23456789012E11 ", scaled(30864197253, 2)); // @output 1.23456789012E11 123456789012.0
    io:println("1.234567890123E12 ", scaled(1234567890123, 0)); // @output 1.234567890123E12 1234567890123.0
    io:println("1.2345678901234E13 ", scaled(6172839450617, 1)); // @output 1.2345678901234E13 12345678901234.0
    io:println("1.23456789012345E14 ", scaled(123456789012345, 0)); // @output 1.23456789012345E14 123456789012345.0
    io:println("1.234567890123456E15 ", scaled(19290123283179, 6)); // @output 1.234567890123456E15 1234567890123456.0
    io:println("1E0 ", scaled(1, 0)); // @output 1E0 1.0
    io:println("1E1 ", scaled(5, 1)); // @output 1E1 10.0
    io:println("1E2 ", scaled(25, 2)); // @output 1E2 100.0
    io:println("1E3 ", scaled(125, 3)); // @output 1E3 1000.0
    io:println("1E4 ", scaled(625, 4)); // @output 1E4 10000.0
    io:println("1E5 ", scaled(3125, 5)); // @output 1E5 100000.0
    io:println("1E6 ", scaled(15625, 6)); // @output 1E6 1000000.0
    io:println("1E7 ", scaled(78125, 7)); // @output 1E7 10000000.0
    io:println("1E8 ", scaled(390625, 8)); // @output 1E8 100000000.0
    io:println("1E9 ", scaled(1953125, 9)); // @output 1E9 1000000000.0
    io:println("1E10 ", scaled(9765625, 10)); // @output 1E10 10000000000.0
    io:println("1E11 ", scaled(48828125, 11)); // @output 1E11 100000000000.0
    io:println("1E12 ", scaled(244140625, 12)); // @output 1E12 1000000000000.0
    io:println("1E13 ", scaled(1220703125, 13)); // @output 1E13 10000000000000.0
    io:println("1E14 ", scaled(6103515625, 14)); // @output 1E14 100000000000000.0
    io:println("1E15 ", scaled(30517578125, 15)); // @output 1E15 1000000000000000.0
    io:println("1.000000000000001E15 ", scaled(1000000000000001, 0)); // @output 1.000000000000001E15 1000000000000001.0
    io:println("1.00000000000001E15 ", scaled(500000000000005, 1)); // @output 1.00000000000001E15 1000000000000010.0
    io:println("1.0000000000001E15 ", scaled(250000000000025, 2)); // @output 1.0000000000001E15 1000000000000100.0
    io:println("1.000000000001E15 ", scaled(125000000000125, 3)); // @output 1.000000000001E15 1000000000001000.0
    io:println("1.00000000001E15 ", scaled(62500000000625, 4)); // @output 1.00000000001E15 1000000000010000.0
    io:println("1.0000000001E15 ", scaled(31250000003125, 5)); // @output 1.0000000001E15 1000000000100000.0
    io:println("1.000000001E15 ", scaled(15625000015625, 6)); // @output 1.000000001E15 1000000001000000.0
    io:println("1.00000001E15 ", scaled(7812500078125, 7)); // @output 1.00000001E15 1000000010000000.0
    io:println("1.0000001E15 ", scaled(3906250390625, 8)); // @output 1.0000001E15 1000000100000000.0
    io:println("1.000001E15 ", scaled(1953126953125, 9)); // @output 1.000001E15 1000001000000000.0
    io:println("1.00001E15 ", scaled(976572265625, 10)); // @output 1.00001E15 1000010000000000.0
    io:println("1.0001E15 ", scaled(488330078125, 11)); // @output 1.0001E15 1000100000000000.0
    io:println("1.001E15 ", scaled(244384765625, 12)); // @output 1.001E15 1001000000000000.0
    io:println("1.01E15 ", scaled(123291015625, 13)); // @output 1.01E15 1010000000000000.0
    io:println("1.1E15 ", scaled(67138671875, 14)); // @output 1.1E15 1100000000000000.0
    io:println("8E0 ", scaled(1, 3)); // @output 8E0 8.0
    io:println("6.4E1 ", scaled(1, 6)); // @output 6.4E1 64.0
    io:println("5.12E2 ", scaled(1, 9)); // @output 5.12E2 512.0
    io:println("8.192E3 ", scaled(1, 13)); // @output 8.192E3 8192.0
    io:println("6.5536E4 ", scaled(1, 16)); // @output 6.5536E4 65536.0
    io:println("5.24288E5 ", scaled(1, 19)); // @output 5.24288E5 524288.0
    io:println("8.388608E6 ", scaled(1, 23)); // @output 8.388608E6 8388608.0
    io:println("6.7108864E7 ", scaled(1, 26)); // @output 6.7108864E7 67108864.0
    io:println("5.36870912E8 ", scaled(1, 29)); // @output 5.36870912E8 536870912.0
    io:println("8.589934592E9 ", scaled(1, 33)); // @output 8.589934592E9 8589934592.0
    io:println("6.8719476736E10 ", scaled(1, 36)); // @output 6.8719476736E10 68719476736.0
    io:println("5.49755813888E11 ", scaled(1, 39)); // @output 5.49755813888E11 549755813888.0
    io:println("8.796093022208E12 ", scaled(1, 43)); // @output 8.796093022208E12 8796093022208.0
    io:println("7.0368744177664E13 ", scaled(1, 46)); // @output 7.0368744177664E13 70368744177664.0
    io:println("5.62949953421312E14 ", scaled(1, 49)); // @output 5.62949953421312E14 562949953421312.0
    io:println("9.007199254740992E15 ", scaled(1, 53)); // @output 9.007199254740992E15 9007199254740992.0
    io:println("8E3 ", scaled(125, 6)); // @output 8E3 8000.0
    io:println("6.4E4 ", scaled(125, 9)); // @output 6.4E4 64000.0
    io:println("5.12E5 ", scaled(125, 12)); // @output 5.12E5 512000.0
    io:println("8.192E6 ", scaled(125, 16)); // @output 8.192E6 8192000.0
    io:println("6.5536E7 ", scaled(125, 19)); // @output 6.5536E7 65536000.0
    io:println("5.24288E8 ", scaled(125, 22)); // @output 5.24288E8 524288000.0
    io:println("8.388608E9 ", scaled(125, 26)); // @output 8.388608E9 8388608000.0
    io:println("6.7108864E10 ", scaled(125, 29)); // @output 6.7108864E10 67108864000.0
    io:println("5.36870912E11 ", scaled(125, 32)); // @output 5.36870912E11 536870912000.0
    io:println("8.589934592E12 ", scaled(125, 36)); // @output 8.589934592E12 8589934592000.0
    io:println("6.8719476736E13 ", scaled(125, 39)); // @output 6.8719476736E13 68719476736000.0
    io:println("5.49755813888E14 ", scaled(125, 42)); // @output 5.49755813888E14 549755813888000.0
    io:println("8.796093022208E15 ", scaled(125, 46)); // @output 8.796093022208E15 8796093022208000.0
}

// Returns m * 2^e exactly, when that is a float.
function scaled(int m, int e) returns float {
    float f = <float>m;
    int i = e;
    while i > 0 {
        f = f * 2.0;
        i -= 1;
    }
    while i < 0 {
        f = f / 2.0;
        i += 1;
    }
    return f;
}
