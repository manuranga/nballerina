import ballerina/io;

type R record {|
    readonly int x;
|};

public function main() {
    R r = { x: 1 };
    io:println(r.x); // @output 1
}
