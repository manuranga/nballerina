import ballerina/io;

function one() returns int {
    return 1;
}

function add(int|string p) returns function () returns int {
    if p is int {
        return function () returns int {
            return p + 1;
        };
    }
    return function () returns int {
        return p.length();
    };
}

public function main() {
    final (function () returns int)|int f = one;
    final int[]|string v = [1];
    if f is function () returns int {
        if v is int[] {
            function () returns int g = function () returns int {
                function () returns int h = function () returns int {
                    v[0] = f() + 1;
                    return v[0];
                };
                return h();
            };
            io:println(g()); // @output 2
        }
    }
    function () returns int a = add(2);
    io:println(a()); // @output 3
    a = add("four");
    io:println(a()); // @output 4
}
