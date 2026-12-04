import ballerina/io;

type R record {|
    int x?;
    int y;
|};

public function main() {
    R r = { y: 1 };
    io:println(r.y); // @output 1
}
