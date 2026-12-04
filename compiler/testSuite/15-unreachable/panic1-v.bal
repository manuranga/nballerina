import ballerina/io;

public function main() {
    io:println(afterReturn(2)); // @output 3
    io:println(afterIfElse(true)); // @output 1
    ifFalse();
    whileFalse();
}

function afterReturn(int n) returns int {
    return n + 1;
    panic error("unreachable");
    panic error(n.toHexString());
}

function afterIfElse(boolean b) returns int {
    if b {
        return 1;
    }
    else {
        return 0;
    }
    panic error("unreachable");
}

function ifFalse() {
    if false {
        panic error("unreachable");
    }
    if true {
        io:println("taken"); // @output taken
    }
    else {
        panic error("unreachable");
    }
}

function whileFalse() {
    while false {
        panic error("unreachable");
    }
    io:println("after"); // @output after
}
