import ballerina/io;

type R record {
    int a;
};

public function main() {
    map<int>? m = { a: 1 };
    io:println(m["a"]); // @output 1
    io:println(m["b"] == ()); // @output true
    m = ();
    io:println(m[key()] == ()); // @output key
    // @output true
    R? r = { a: 2 };
    int? a = r["a"];
    io:println(a); // @output 2
    io:println(r["b"] == ()); // @output true
    () n = ();
    io:println(n[key()] == ()); // @output key
    // @output true
}

function key() returns string {
    io:println("key");
    return "a";
}
