#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef __APPLE__
#define PROGRAM_NAME getprogname()
#else
#define PROGRAM_NAME program_invocation_short_name
#endif

// Runs the case that the executable, a link to one with many cases, is named after
void _bal_main() {
    const char *exe = PROGRAM_NAME;
    char name[256];
    snprintf(name, sizeof(name), "_bal_main.%.*s", (int)(strlen(exe) - strlen(".exe")), exe);
    void (*caseMain)() = (void (*)())dlsym(RTLD_DEFAULT, name);
    caseMain();
}
