import ballerina/io;

public function main() {
    boolean t = true;
    boolean f = false;
    io:println(t || t && f); // @output true
    io:println(f && (f || t)); // @output false
    if t || t && f {
        io:println("then"); // @output then
    }
    if f && (f || t) {
        io:println("then");
    }
    else {
        io:println("else"); // @output else
    }
}
