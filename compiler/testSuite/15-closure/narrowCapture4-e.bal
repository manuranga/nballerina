public function main() {
    int|string x = 1;
    if x is int {
        function () returns int f = function () returns int {
            int n = 0;
            foreach int i in 0 ..< 2 {
                n += i;
            }
            return x + n; // @error
        };
        x = "s";
        _ = f();
    }
}
