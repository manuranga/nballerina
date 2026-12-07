import ballerina/io;

type R record {|
    1 a;
|};

public function main() {
    1 x = 1;
    io:println([x] is [1]); // @output true
    io:println([one()] is [1]); // @output true
    [1, 2] t = [1, 2];
    io:println([t[0]] is [1]); // @output true
    R r = { a: 1 };
    io:println([r.a] is [1]); // @output true
    1|error e = 1;
    io:println([checkpanic e] is [1]); // @output true
    narrowed(1);
}

function narrowed(int n) {
    if n == 1 {
        io:println([n] is [1]); // @output true
    }
}

function one() returns 1 {
    return 1;
}
