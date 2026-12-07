public function main() {
    int|string x = 1;
    if x is int {
        function () returns int f = function () returns int {
            int i = 0;
            while i < 1 {
                i += 1;
            }
            return x; // @error
        };
        x = "s";
        _ = f();
    }
}
