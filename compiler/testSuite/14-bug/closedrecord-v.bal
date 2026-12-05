import ballerina/io;

type Open record {
    int x;
};

type Closed record {|
    int x;
|};

type OpenInt record {|
    int x;
    int...;
|};

public function main() {
    Open r = { x: 1 };
    io:println(r is Closed); // @output false
    OpenInt s = { x: 1 };
    io:println(s is Closed); // @output false
    Closed c = { x: 1 };
    any a = c;
    io:println(a is Closed); // @output true
}
