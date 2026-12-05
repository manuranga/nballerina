public function main() {
    map<int>? m = { a: 1 };
    int _ = m["a"]; // @error
}
