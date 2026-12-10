import ballerina/io;

public function main() {
    int i = 3;
    decimal d = 2.5;
    io:println(d * i == 7.5d); // @output true
    io:println(i * d == 7.5d); // @output true
    io:println(d / i); // @output 0.8333333333333333333333333333333333
    io:println(d % i); // @output 2.5
    d *= i;
    io:println(d == 7.5d); // @output true
}
