import ballerina/io;

public function main() {
    int i = 10;
    float f = <float>i;
    io:println(f); // @output 10.0

    i = 9223372036854775807;
    // xxx better to print in hex so it's more portable 
    io:println(<float>i); // @output 9223372036854776000.0
}
