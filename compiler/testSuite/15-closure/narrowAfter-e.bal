public function main() {
    int|string x = 1;
    function () f = function () {
        x = "s";
    };
    if x is int {
        f();
        int y = x; // @error
        x = y;
    }
}
