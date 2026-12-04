#include "balrt.h"
#include "hash.h"

char *_bal_stack_guard;
extern TaggedPtr _bal_main();

HASH_DEFINE_KEY;

int main() {
    _bal_stack_guard = __builtin_frame_address(0) - STACK_SIZE;
    TaggedPtr err = _bal_main();
    if (err == NIL) {
        return 0;
    }
    fputs("error: ", stderr);
    _bal_error_message_print(taggedToPtr(err), stderr);
    putc('\n', stderr);
    return 1;
}
