import ballerina/io;

function f(error e) {
    match e {
        _ => {
            io:println("error"); // @error
        }
    }
}

public function main() {
}
