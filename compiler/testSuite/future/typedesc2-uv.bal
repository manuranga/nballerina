import ballerina/io;
import root.types;

public function main() {
    any x = types:T;
    io:println(x is int); // @output false
}
