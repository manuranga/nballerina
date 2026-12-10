function f(int v) returns int {
    int r = 0;
    match v {
        "one" => {
            r = 1; // @error
        }
        1 => {
            r = 2;
        }
    }
    return r;
}

public function main() {
}
