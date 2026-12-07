public function main() {
    int v = 10;
    match v {
        f => { // @error
        }
    }
}

function f() {
}
