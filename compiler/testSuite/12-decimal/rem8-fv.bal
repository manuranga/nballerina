import ballerina/io;

// From dqRemainder.decTest (dqrem772, dqrem1051): the quotient has more than 34 digits.
public function main() {
    io:println(rem(1234568888888887777777777890123456d, 0.1d)); // @output 0
    io:println(rem(1e277d, 1e-311d)); // @output 0
}

function rem(decimal x, decimal y) returns decimal {
    return x % y;
}
