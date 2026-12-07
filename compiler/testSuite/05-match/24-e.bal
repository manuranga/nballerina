import ballerina/io;

public function main() {
    int v = 10;
    match v {
        io:println => { // @error
        }
    }
}
