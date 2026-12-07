public function main() {
    int[]|string v = [1];
    if v is int[] {
        function () f = function () {
            v[0] = 2; // @error
        };
        f();
    }
    v = "s";
}
