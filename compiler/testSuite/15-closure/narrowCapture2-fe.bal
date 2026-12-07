public function main() {
    int|string x = 1;
    if x is int {
        function () returns int f = function () returns int {
            if true {
            }
            return x; // @error
        };
        x = "s";
        _ = f();
    }
}
