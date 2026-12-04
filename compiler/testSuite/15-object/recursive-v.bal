import ballerina/io;

type O object {
    public O? next;
    public function f(O o) returns O?;
};

public function main() {
    any a = ();
    io:println(a is O?); // @output true
    io:println(a is O); // @output false
    io:println(a is function (O) returns O?); // @output false
}

function id(O o) returns O? {
    return o;
}
