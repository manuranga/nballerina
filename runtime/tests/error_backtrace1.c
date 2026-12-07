#include <assert.h>
#include "string_utils.h"

HASH_DEFINE_KEY;
// Backtraces show only Ballerina functions, whose names start with _B
void _B_func3() {
    TaggedPtr taggedErr = _bal_error_construct(makeString("Func3 error"), 7);
    ErrorPtr ep = (ErrorPtr)taggedToPtr(taggedErr);
    _bal_error_backtrace_print(ep, 1, stdout);
}

void _B_func2() {
    TaggedPtr taggedErr = _bal_error_construct(makeString("Func2 error"), 13);
    ErrorPtr ep = (ErrorPtr)taggedToPtr(taggedErr);
    _bal_error_backtrace_print(ep, 1, stdout); 
    _B_func3();
}

void _B_func1() {
    TaggedPtr taggedErr = _bal_error_construct(makeString("Func1 error"), 20);
    ErrorPtr ep = (ErrorPtr)taggedToPtr(taggedErr);
    _bal_error_backtrace_print(ep, 1, stdout);
    _B_func2();
}

int main() {
    _B_func1();
}
