function f(int n) returns int {
    match n + 1 {
        1 => {
            return 1;
        }
        1 => {
            return 2; // @error
        }
    }
    return 0;
}

public function main() {
}
