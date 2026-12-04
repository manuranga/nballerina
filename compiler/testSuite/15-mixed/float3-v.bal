import ballerina/io;

public function main() {
    int? i = 3;
    float? f = 1.5;
    int? n = ();
    io:println(f * i); // @output 4.5
    io:println(i * f); // @output 4.5
    io:println(f / i); // @output 0.5
    io:println(f * n is ()); // @output true
}
