function one() returns int {
    return 1;
}

public function main() {
    (function () returns int)|int f = one;
    if f is function () returns int {
        function () returns int g = function () returns int {
            return f(); // @error
        };
        _ = g();
    }
    f = 2;
}
