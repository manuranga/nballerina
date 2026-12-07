public function main() {
    int|string x = 1;
    if x is int {
        function () returns int f = function () returns int {
            return x; // @error
        };
        _ = f();
    }
    function () g = function () {
        x = "s";
    };
    g();
}
