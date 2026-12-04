import ballerina/io;

type O object {
    public int x;
};

public function main() {
    io:println(1); // @output 1
}

function get(O o) returns int {
    return o.x;
}
