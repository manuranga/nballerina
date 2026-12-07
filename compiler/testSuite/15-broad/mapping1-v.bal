import ballerina/io;

public function main() {
    1 x = 1;
    int i = 300;
    io:println({ a: <byte>21 } is record {| byte a; |}); // @output true
    io:println({ a: x } is record {| 1 a; |}); // @output true
    io:println({ a: -x } is record {| -1 a; |}); // @output true
    io:println({ a: i & 0xFF } is record {| byte a; |}); // @output false
    io:println({ a: 1 } is record {| 1 a; |}); // @output false
}
