function f(any v) returns int {
    match v {
        _ => {
            return 1;
        }
        _ => {
            if v is int { // @error
                return 2;
            }
        }
    }
}

public function main() {
}
