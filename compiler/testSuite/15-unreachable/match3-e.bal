import ballerina/io;

function f(boolean b) {
    match b {
        true => {
        }
        false => {
        }
        _ => {
            io:println("true"); // @error
        }
    }
}

public function main() {
}
