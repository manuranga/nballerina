public function main() {
    int x = 1;
    if x is byte {
        function () returns byte f = function () returns byte {
            return x; // @error
        };
        _ = f();
    }
    x += 1;
}
