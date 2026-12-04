function f(int|error x) returns error? {
    check x + 1; // @error
}

public function main() {
}
