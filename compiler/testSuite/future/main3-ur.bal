import ballerina/io;

public function main() returns error? {
    io:println("start"); // @output start
    int n = check parse("x"); // @return-error not a number
    io:println(n);
}

function parse(string s) returns int|error {
    return error("not a number");
}
