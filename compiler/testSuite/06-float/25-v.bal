// @productions floating-point-literal unary-expr function-call-expr
import ballerina/io;

public function main() {
    io:println(-327191652653740.44); // @output -327191652653740.44
    io:println(-0.015729657021841297); // @output -0.015729657021841297
    io:println(2.7336118966654477E85); // @output 2.7336118966654477e+85
}
