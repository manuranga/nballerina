// @productions while-stmt boolean-literal
import ballerina/io;
public function main() {
    while false {
    }
    io:println(1); // @output 1
}
