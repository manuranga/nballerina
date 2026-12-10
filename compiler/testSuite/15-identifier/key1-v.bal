import ballerina/io;

type Entry record {|
    string key;
|};

public function main() {
    io:println(key({ key: "k" })); // @output k
}

function key(Entry e) returns string {
    string key = e.key;
    return key;
}
