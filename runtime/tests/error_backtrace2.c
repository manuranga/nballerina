#include <assert.h>
#include <stdio.h>
#include "string_utils.h"

HASH_DEFINE_KEY;
// Backtraces show only Ballerina functions, whose names start with _B
void _B_func2(int);
void _B_func1(int);

int decrement(int i) {
    return --i;
}

void _B_func1(int j) {
    _B_func2(decrement(j));
}

void _B_func2(int j) {
    if (j >= 0) {
        _B_func1(decrement(j));
    } 
    else {
        TaggedPtr taggedErr = _bal_error_construct(makeString("Func1 error"), 23);
        ErrorPtr ep = (ErrorPtr)taggedToPtr(taggedErr);
        _bal_error_backtrace_print(ep, 1, stdout);
    }
}

int main() {
    _B_func1(3);
}
