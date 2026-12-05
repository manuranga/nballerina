import ballerina/io;

public function main() {
    string s = "\u{D800}"; // @error
    io:println(s + "\u{110000}");
}
