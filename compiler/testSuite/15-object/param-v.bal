import ballerina/io;

type O object {
    public int x;
};

public function main() {
    io:println(isObject(())); // @output false
    io:println(isObject(1)); // @output false
}

function isObject(O|int? v) returns boolean {
    if v is () {
        return false;
    }
    else if v is int {
        return false;
    }
    return true;
}

function f(O o) returns O {
    return o;
}
