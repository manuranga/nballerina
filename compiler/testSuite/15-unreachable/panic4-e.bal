import ballerina/io;

public function main() {
    if false {
        panic error("unreachable");
        io:println("unreachable"); // @error
    }
}
