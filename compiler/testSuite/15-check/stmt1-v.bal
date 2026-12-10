import ballerina/io;

public function main() {
    io:println(propagate(())); // @output 
    io:println(propagate(error("e"))); // @output error("e")
    error? ok = ();
    checkpanic ok;
    checkpanic (ok);
    io:println("done"); // @output done
}

function propagate(error? e) returns error? {
    check e;
    check (e);
    error?[] errors = [e];
    check errors[0];
    return;
}
