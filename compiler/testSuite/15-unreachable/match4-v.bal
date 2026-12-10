import ballerina/io;

public function main() {
    io:println(duplicateConst(1)); // @output one
    io:println(duplicateConst(2)); // @output other
    io:println(duplicateWildcard(2)); // @output any
    io:println(outsideType(1)); // @output one
    io:println(outsideType(3)); // @output other
    io:println(outsideTypeExpr(2)); // @output three
    io:println(onlyError(error("e"))); // @output error
    io:println(beforeDefault(1)); // @output 2
}

function duplicateConst(int v) returns string {
    match v {
        1 => {
            return "one";
        }
        1 => {
        }
        2|1 => {
        }
    }
    return "other";
}

function duplicateWildcard(any v) returns string {
    match v {
        _ => {
            return "any";
        }
        _ => {
            panic error("unreachable");
        }
    }
}

function outsideType(int v) returns string {
    match v {
        "one" => {
        }
        true|() => {
            panic error("unreachable");
        }
        1 => {
            return "one";
        }
        _ => {
            return "other";
        }
    }
}

function outsideTypeExpr(int n) returns string {
    match n + 1 {
        "three" => {
        }
        3 => {
            return "three";
        }
    }
    return "other";
}

function onlyError(error e) returns string {
    match e {
        _ => {
            panic error("unreachable");
        }
    }
    return "error";
}

function beforeDefault(int v) returns int {
    match v {
        "one" => {
        }
        _ => {
            return v + 1;
        }
    }
}
