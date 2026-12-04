import ballerina/io;

public function main() {
    object { public int x; }? o = ();
    io:println(o is ()); // @output true
}
