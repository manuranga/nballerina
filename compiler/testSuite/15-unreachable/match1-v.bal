import ballerina/io;

public function main() {
    io:println(afterWildcard(2)); // @output any
    io:println(afterWildcardExpr(2)); // @output any
    io:println(afterTrueFalse(false)); // @output false
}

function afterWildcard(any v) returns string {
    match v {
        _ => {
            return "any";
        }
        1 => {
        }
        2 => {
            panic error("unreachable");
        }
    }
}

function afterWildcardExpr(int n) returns string {
    match n + 1 {
        _ => {
            return "any";
        }
        1 => {
            panic error("unreachable");
            panic error(n.toHexString());
        }
    }
}

function afterTrueFalse(boolean b) returns string {
    string s = "";
    match b {
        true => {
            s = "true";
        }
        false => {
            s = "false";
        }
        _ => {
        }
    }
    return s;
}
