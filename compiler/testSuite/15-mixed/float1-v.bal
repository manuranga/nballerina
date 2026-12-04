import ballerina/io;

const float C = 2.5 * 2;
const float D = 3 * 1.5;

public function main() {
    int i = 3;
    float f = 1.5;
    io:println(f * i); // @output 4.5
    io:println(i * f); // @output 4.5
    io:println(f / i); // @output 0.5
    io:println(f % i); // @output 1.5
    float g = i * 2;
    io:println(g); // @output 6.0
    io:println(-7.5 % 2); // @output -1.5
    io:println(C); // @output 5.0
    io:println(D); // @output 4.5
    io:println(f / 0); // @output Infinity
    io:println(9223372036854775807 * 1.0 == 9223372036854775808.0); // @output true
}
