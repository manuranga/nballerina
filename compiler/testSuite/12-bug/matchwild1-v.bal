import ballerina/io;

public function foo(any x) {
    match x {
        _
        | _
        => {
            return;
        }
    }
}

public function main() {
    foo(1);
    io:println("done"); // @output done
}
