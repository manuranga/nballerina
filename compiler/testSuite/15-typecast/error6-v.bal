import ballerina/io;

public function main() {
    any a = 1;
    int i = <int>a;
    io:println(i); // @output 1
    any|error x = 2;
    int j = <int>checkpanic x;
    io:println(j); // @output 2
    if x is int {
        int k = <int>x;
        io:println(k); // @output 2
    }
    int|error t = <int|error>x;
    io:println(t); // @output 2
    error|string|int y = <error|int>x;
    io:println(y); // @output 2
    any|error z = <any|error>f();
    io:println(z is error); // @output true
    error e = <error>f();
    io:println(e.message()); // @output oops
    int n = <int>3.0;
    io:println(n); // @output 3
}

function f() returns int|error {
    return error("oops");
}
