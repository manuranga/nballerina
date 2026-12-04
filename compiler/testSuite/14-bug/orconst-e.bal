public function main() {
    int|string x = "a";
    if x is int || true {
        int _ = x; // @error
    }
}
