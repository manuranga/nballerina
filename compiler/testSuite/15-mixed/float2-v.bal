import ballerina/io;

public function main() {
    int i = 2;
    float f = 1.5;
    f *= i;
    io:println(f); // @output 3.0
    f /= i;
    io:println(f); // @output 1.5
    float[] v = [1.0];
    v[0] *= i;
    io:println(v[0]); // @output 2.0
}
