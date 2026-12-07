import ballerina/io;

function f(any v) {
    match v {
        _ => {
        }
        1 => {
            panic error("unreachable");
            io:println("one"); // @error
        }
    }
}

public function main() {
}
