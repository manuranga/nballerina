import ballerina/io;

type T int[io:println]; // @error

public function main() {
    T v = [];
}
