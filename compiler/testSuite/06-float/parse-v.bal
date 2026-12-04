import ballerina/io;

// Vectors from Ryu's s2d_test.cc (https://github.com/ulfjack/ryu) and double-conversion's
// test-strtod.cc (https://github.com/google/double-conversion): each literal must be the
// float closest to it, given here as m * 2^e.
public function main() {
    io:println("123.456 ", same(123.456, scaled(8687443681197687, -46))); // @output 123.456 true
    io:println("1234.56e-1 ", same(1234.56e-1, scaled(8687443681197687, -46))); // @output 1234.56e-1 true
    io:println(".0 ", same(.0, scaled(0, 0))); // @output .0 true
    io:println("1E0 ", same(1E0, scaled(1, 0))); // @output 1E0 true
    io:println("5E-324 ", same(5E-324, scaled(1, -1074))); // @output 5E-324 true
    io:println("2.4703282292062328e-324 ", same(2.4703282292062328e-324, scaled(1, -1074))); // @output 2.4703282292062328e-324 true
    io:println("2.2250738585072012e-308 ", same(2.2250738585072012e-308, scaled(1, -1022))); // @output 2.2250738585072012e-308 true
    io:println("2.2250738585072014e-308 ", same(2.2250738585072014e-308, scaled(1, -1022))); // @output 2.2250738585072014e-308 true
    io:println("0e-2 ", same(0e-2, scaled(0, 0))); // @output 0e-2 true
    io:println("0e999 ", same(0e999, scaled(0, 0))); // @output 0e999 true
    io:println("1e2 ", same(1e2, scaled(25, 2))); // @output 1e2 true
    io:println("1e23 ", same(1e23, scaled(2980232238769531, 25))); // @output 1e23 true
    io:println("1e36 ", same(1e36, scaled(6776263578034403, 67))); // @output 1e36 true
    io:println("1e-2 ", same(1e-2, scaled(5764607523034235, -59))); // @output 1e-2 true
    io:println("1e-20 ", same(1e-20, scaled(6646139978924579, -119))); // @output 1e-20 true
    io:println("1e-25 ", same(1e-25, scaled(8711228593176025, -136))); // @output 1e-25 true
    io:println("2e0 ", same(2e0, scaled(1, 1))); // @output 2e0 true
    io:println("2e20 ", same(2e20, scaled(95367431640625, 21))); // @output 2e20 true
    io:println("2e23 ", same(2e23, scaled(2980232238769531, 26))); // @output 2e23 true
    io:println("2e36 ", same(2e36, scaled(6776263578034403, 68))); // @output 2e36 true
    io:println("2e-2 ", same(2e-2, scaled(5764607523034235, -58))); // @output 2e-2 true
    io:println("2e-20 ", same(2e-20, scaled(6646139978924579, -118))); // @output 2e-20 true
    io:println("2e-25 ", same(2e-25, scaled(8711228593176025, -135))); // @output 2e-25 true
    io:println("9e0 ", same(9e0, scaled(9, 0))); // @output 9e0 true
    io:println("9e20 ", same(9e20, scaled(858306884765625, 20))); // @output 9e20 true
    io:println("9e23 ", same(9e23, scaled(6705522537231445, 27))); // @output 9e23 true
    io:println("9e37 ", same(9e37, scaled(4764560328305439, 74))); // @output 9e37 true
    io:println("9e-2 ", same(9e-2, scaled(3242591731706757, -55))); // @output 9e-2 true
    io:println("9e-20 ", same(9e-20, scaled(934613434536269, -113))); // @output 9e-20 true
    io:println("9e-25 ", same(9e-25, scaled(2450033041830757, -131))); // @output 9e-25 true
    io:println("12345e0 ", same(12345e0, scaled(12345, 0))); // @output 12345e0 true
    io:println("12345e20 ", same(12345e20, scaled(4598870873451233, 28))); // @output 12345e20 true
    io:println("12345e23 ", same(12345e23, scaled(8982169674709439, 37))); // @output 12345e23 true
    io:println("12345e32 ", same(12345e32, scaled(4182648693541735, 68))); // @output 12345e32 true
    io:println("12345e36 ", same(12345e36, scaled(5105772330983563, 81))); // @output 12345e36 true
    io:println("12345e-2 ", same(12345e-2, scaled(8687021468732621, -46))); // @output 12345e-2 true
    io:println("12345e-20 ", same(12345e-20, scaled(5007726931141597, -105))); // @output 12345e-20 true
    io:println("12345e-23 ", same(12345e-23, scaled(1281978094372249, -113))); // @output 12345e-23 true
    io:println("12345678901234e0 ", same(12345678901234e0, scaled(6172839450617, 1))); // @output 12345678901234e0 true
    io:println("12345678901234e2 ", same(12345678901234e2, scaled(154320986265425, 3))); // @output 12345678901234e2 true
    io:println("12345678901234e23 ", same(12345678901234e23, scaled(4182878714226987, 68))); // @output 12345678901234e23 true
    io:println("12345678901234e31 ", same(12345678901234e31, scaled(48695117167977, 101))); // @output 12345678901234e31 true
    io:println("12345678901234e36 ", same(12345678901234e36, scaled(2377691267967627, 112))); // @output 12345678901234e36 true
    io:println("12345678901234e-1 ", same(12345678901234e-1, scaled(2528395038972723, -11))); // @output 12345678901234e-1 true
    io:println("12345678901234e-5 ", same(12345678901234e-5, scaled(8285044863705819, -26))); // @output 12345678901234e-5 true
    io:println("12345678901234e-23 ", same(12345678901234e-23, scaled(4776003194999471, -85))); // @output 12345678901234e-23 true
    io:println("12345678901234e-39 ", same(12345678901234e-39, scaled(8603682483727967, -139))); // @output 12345678901234e-39 true
    io:println("123456789012345e2 ", same(123456789012345e2, scaled(3086419725308625, 2))); // @output 123456789012345e2 true
    io:println("123456789012345e22 ", same(123456789012345e22, scaled(8365757428454313, 67))); // @output 123456789012345e22 true
    io:println("123456789012345e36 ", same(123456789012345e36, scaled(1486057042479827, 116))); // @output 123456789012345e36 true
    io:println("123456789012345e39 ", same(123456789012345e39, scaled(725613790273353, 127))); // @output 123456789012345e39 true
    io:println("123456789012345e-5 ", same(123456789012345e-5, scaled(5178153039816347, -22))); // @output 123456789012345e-5 true
    io:println("123456789012345e-22 ", same(123456789012345e-22, scaled(233203281005843, -74))); // @output 123456789012345e-22 true
    io:println("123456789012345e-25 ", same(123456789012345e-25, scaled(955200638999933, -86))); // @output 123456789012345e-25 true
    io:println("0e1324 ", same(0e1324, scaled(0, 0))); // @output 0e1324 true
    io:println("3e-324 ", same(3e-324, scaled(1, -1074))); // @output 3e-324 true
    io:println("1234e305 ", same(1234e305, scaled(6182859390627681, 971))); // @output 1234e305 true
    io:println("17e307 ", same(17e307, scaled(4258857765019067, 972))); // @output 17e307 true
    io:println("123400000e299 ", same(123400000e299, scaled(4946287512502145, 968))); // @output 123400000e299 true
    io:println("17976931348623157e292 ", same(17976931348623157e292, scaled(9007199254740991, 971))); // @output 17976931348623157e292 true
    io:println("358416272e-33 ", same(358416272e-33, scaled(7805615192264889, -134))); // @output 358416272e-33 true
    io:println("123456789e108 ", same(123456789e108, scaled(7055477659759813, 333))); // @output 123456789e108 true
    io:println("123456789e110 ", same(123456789e110, scaled(2756045960843677, 341))); // @output 123456789e110 true
    io:println("123456789e113 ", same(123456789e113, scaled(5382902267272807, 350))); // @output 123456789e113 true
    io:println("123456789e115 ", same(123456789e115, scaled(65709256192295, 363))); // @output 123456789e115 true
    io:println("1234567890123456789012345e110 ", same(1234567890123456789012345e110, scaled(6119651365919591, 393))); // @output 1234567890123456789012345e110 true
    io:println("1234567890123456789012345e112 ", same(1234567890123456789012345e112, scaled(597622203703085, 403))); // @output 1234567890123456789012345e112 true
    io:println("1234567890123456789012345e115 ", same(1234567890123456789012345e115, scaled(291807716651897, 414))); // @output 1234567890123456789012345e115 true
    io:println("1234567890123456789052345e109 ", same(1234567890123456789052345e109, scaled(4895721092735673, 390))); // @output 1234567890123456789052345e109 true
    io:println("1234567890123456789052345e112 ", same(1234567890123456789052345e112, scaled(597622203703085, 403))); // @output 1234567890123456789052345e112 true
    io:println("1234567890123456789052345e114 ", same(1234567890123456789052345e114, scaled(7470277546288563, 406))); // @output 1234567890123456789052345e114 true
    io:println("72057594037927928e0 ", same(72057594037927928e0, scaled(9007199254740991, 3))); // @output 72057594037927928e0 true
    io:println("7205759403792793199999e-5 ", same(7205759403792793199999e-5, scaled(9007199254740991, 3))); // @output 7205759403792793199999e-5 true
    io:println("9223372036854774784e0 ", same(9223372036854774784e0, scaled(9007199254740991, 10))); // @output 9223372036854774784e0 true
    io:println("922337203685477529599999e-5 ", same(922337203685477529599999e-5, scaled(9007199254740991, 10))); // @output 922337203685477529599999e-5 true
    io:println("10141204801825834086073718800384e0 ", same(10141204801825834086073718800384e0, scaled(9007199254740991, 50))); // @output 10141204801825834086073718800384e0 true
    io:println("1014120480182583464902367222169599999e-5 ", same(1014120480182583464902367222169599999e-5, scaled(9007199254740991, 50))); // @output 1014120480182583464902367222169599999e-5 true
    io:println("5708990770823838890407843763683279797179383808e0 ", same(5708990770823838890407843763683279797179383808e0, scaled(9007199254740991, 99))); // @output 5708990770823838890407843763683279797179383808e0 true
    io:println("5708990770823839207320493820740630171355185151999e-3 ", same(5708990770823839207320493820740630171355185151999e-3, scaled(9007199254740991, 99))); // @output 5708990770823839207320493820740630171355185151999e-3 true
    io:println("22250738585072011e-324 ", same(22250738585072011e-324, scaled(4503599627370495, -1074))); // @output 22250738585072011e-324 true
    io:println("123456e-3 ", same(123456e-3, scaled(8687443681197687, -46))); // @output 123456e-3 true
    io:println("1.453 ", same(1.453, scaled(6543730258569331, -52))); // @output 1.453 true
    io:println("1.453e+3 ", same(1.453e+3, scaled(1453, 0))); // @output 1.453e+3 true
    io:println("1e0 ", same(1e0, scaled(1, 0))); // @output 1e0 true
    io:println("0.2316419 ", same(0.2316419, scaled(4172889498093575, -54))); // @output 0.2316419 true
    io:println("1.7976931348623157e308 ", same(1.7976931348623157e308, scaled(9007199254740991, 971))); // @output 1.7976931348623157e308 true
    io:println("0.99999999999999999 ", same(0.99999999999999999, scaled(1, 0))); // @output 0.99999999999999999 true
    io:println("4.9406564584124654e-324 ", same(4.9406564584124654e-324, scaled(1, -1074))); // @output 4.9406564584124654e-324 true
    io:println("1.2999999999999999E+154 ", same(1.2999999999999999E+154, scaled(8733238939837215, 459))); // @output 1.2999999999999999E+154 true
    io:println("2.2250738585072013e-308 ", same(2.2250738585072013e-308, scaled(1, -1022))); // @output 2.2250738585072013e-308 true
    io:println("0e1 ", same(0e1, scaled(0, 0))); // @output 0e1 true
    io:println("0e2 ", same(0e2, scaled(0, 0))); // @output 0e2 true
    io:println("0e-999 ", same(0e-999, scaled(0, 0))); // @output 0e-999 true
    io:println("1e1 ", same(1e1, scaled(5, 1))); // @output 1e1 true
}

function same(float x, float y) returns boolean {
    return x === y;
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
