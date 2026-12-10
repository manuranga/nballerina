import ballerina/io;

public function main() {
    int by = 1;
    int collect = 2;
    int conflict = 3;
    int group = 4;
    int join = 5;
    int limit = 6;
    int order = 7;
    int outer = 8;
    int select = 9;
    int where = 10;
    io:println(by + collect + conflict + group + join + limit + order + outer + select + where); // @output 55
}
