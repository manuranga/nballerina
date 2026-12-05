import ballerina/io;

type R record {
    int a;
};

public function main() {
    map<int>? m = { a: 1 };
    io:println(m["a"]); // @output 1
    io:println(m["b"] == ()); // @output true
    m = ();
    io:println(m[name()] == ()); // @output name
    // @output true
    R? r = { a: 2 };
    int? a = r["a"];
    io:println(a); // @output 2
    io:println(r["b"] == ()); // @output true
    () n = ();
    io:println(n[name()] == ()); // @output name
    // @output true
}

function name() returns string {
    io:println("name");
    return "a";
}
