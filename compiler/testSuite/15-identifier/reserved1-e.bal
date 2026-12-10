import ballerina/io;

public function main() {
    int transactional = 1; // @error
    io:println(transactional);
}
