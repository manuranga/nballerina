public function main() {
    int|string x = 1;
    if x is int {
        function () returns int f = function () returns int {
            int k = 1;
            match k {
                1 => {
                    k = 2;
                }
            }
            return x; // @error
        };
        x = "s";
        _ = f();
    }
}
