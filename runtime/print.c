#include "balrt.h"
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include "third-party/ryu/ryu/ryu.h"
#include "third-party/decNumber/decQuad.h"

#define STYLE_DIRECT 0
#define STYLE_INFORMAL 1

struct PrintStack {
    TaggedPtr p;
    struct PrintStack *next;
};

static int stackContains(struct PrintStack *stackPtr, TaggedPtr p);
static void printFloat(FILE *fp, double d);

static void printStringLiteralChar(FILE *fp, int c) {
    int escape;
    switch (c) {
    case '"':
    case '\\':
        escape = c;
        break;
    case '\n':
        escape = 'n';
        break;
    case '\r':
        escape = 'r';
        break;
    case '\t':
        escape = 't';
        break;
    default:
        fputc(c, fp);
        return;
    }
    fputc('\\', fp);
    fputc(escape, fp);
}

static void printTaggedInner(FILE *fp, TaggedPtr p, int style, struct PrintStack *stackPtr) {
    double d;
    int tag = getTag(p);
    switch (tag & UT_MASK) {
        case 0:
            if (p != 0) {
                fprintf(stderr, "zero tag with non-zero payload %p\n", p);
                abort();
            }
            if (style == STYLE_INFORMAL) {
                fputs("null", fp);
            }
            break;
        case TAG_BOOLEAN:
            fprintf(fp, "%s", taggedToBoolean(p) ? "true" : "false");
            break;
        case TAG_INT:
            fprintf(fp, "%" PRId64, taggedToInt(p));
            break;
        case TAG_FLOAT:
            d = taggedToFloat(p);
            if (isnan(d)) {
                fprintf(fp, "NaN");
                break;
            }
            if (isinf(d)) {
                fprintf(fp, d < 0.0l ? "-Infinity" : "Infinity");
                break;
            }
            if (d == 0.0) {
                fprintf(fp, signbit(d) ? "-0.0" : "0.0");
                break;
            }
            printFloat(fp, d);
            break;
        case TAG_ERROR:
            {
                fputs("error(", fp);
                ErrorPtr ep = taggedToPtr(p);
                printTaggedInner(fp, ep->message, STYLE_INFORMAL, NULL);
                fputs(")", fp);
            }
            break;
        case TAG_LIST:
            if (stackContains(stackPtr, p)) {
                fputs("...", fp);
            }
            else {
                ListPtr lp = taggedToPtr(p);
                struct PrintStack stack;
                int i;
                fputs("[", fp);
                stack.next = stackPtr;
                stack.p = p;
                for (i = 0; i < lp->tpArray.length; i++) {
                    if (i > 0) {
                        fputs(",", fp);
                    }
                    printTaggedInner(fp, lp->desc->get(p, i), STYLE_INFORMAL, &stack);
                }
                fputs("]", fp);
            }
            break;
        case TAG_MAPPING:
            if (stackContains(stackPtr, p)) {
                fputs("...", fp);
            }
            else {
                MappingPtr mp = taggedToPtr(p);
                struct PrintStack stack;
                int i;
                fputs("{", fp);
                stack.next = stackPtr;
                stack.p = p;
                for (i = 0; i < mp->fArray.length; i++) {
                    if (i > 0) {
                        fputs(",", fp);
                    }
                    printTaggedInner(fp, mp->fArray.members[i].key, STYLE_INFORMAL, 0);
                    fputs(":", fp);
                    printTaggedInner(fp, mp->fArray.members[i].value, STYLE_INFORMAL, &stack);
                }
                fputs("}", fp);
            }
            break; 
        case TAG_STRING:
            {
                StringLength len = taggedStringLength(p);
                int64_t nBytes = len.nBytes;
                char *bytes = taggedStringBytes(&p);
                if (style == STYLE_INFORMAL) {
                    fputc('"', fp);
                    for (int64_t i = 0; i < nBytes; i++) {
                        printStringLiteralChar(fp, bytes[i]);
                    }
                    fputc('"', fp);
                }
                else {
                    fwrite(bytes, 1, nBytes, fp);
                }
            }
            break;
        case TAG_DECIMAL:
            {
                char decStr[DECQUAD_String];
                decQuadToString((decQuad *)taggedToPtr(p), decStr);
                fprintf(fp, "%s", decStr);
            }
            break;
        case TAG_FUNCTION:
            {
                UntypedPtr ptr = taggedToPtr(p);
                fprintf(fp, "function %p", ptr);
            }
            break;
        default:
            fprintf(stderr, "unknown tag %d\n", tag);
            abort();
    }
}

static void printTagged(FILE *fp, TaggedPtr p, int style, struct PrintStack *stackPtr) {
    ListPtr lp = taggedToPtr(p);
    struct PrintStack stack;
    int i;
    stack.next = stackPtr;
    stack.p = p;
    for (i = 0; i < lp->tpArray.length; i++) {
        printTaggedInner(fp, lp->desc->get(p, i), style, &stack);
    }
}

static int stackContains(struct PrintStack *stackPtr, TaggedPtr p) {
    while (stackPtr) {
        if (p == stackPtr->p) {
            return 1;
        }
        stackPtr = stackPtr->next;
    }
    return 0;
}

void BAL_LIB_IO_NAME(println)(TaggedPtr p) {
#ifdef STACK_DEBUG
    fprintf(stderr, "Used stack %ld bytes\n", (long)((_bal_stack_guard + STACK_SIZE) - (char *)__builtin_frame_address(0)));
#endif
    printTagged(stdout, p, STYLE_DIRECT, NULL);
    putchar('\n');
}

// Prints the shortest digits closest to d, which is finite and non-zero, with an exponent outside 1e-6 <= |d| < 1e21
static void printFloat(FILE *fp, double d) {
    static const char zeros[] = "000000000000000000000";
    char sci[25];
    d2s_buffered(fabs(d), sci);
    char *e = strchr(sci, 'E');
    *e = '\0';
    int point = atoi(e + 1) + 1;
    char digits[18];
    int len = 0;
    for (char *p = sci; *p != '\0'; p++) {
        if (*p != '.') {
            digits[len++] = *p;
        }
    }
    digits[len] = '\0';
    if (d < 0) {
        fputc('-', fp);
    }
    if (len <= point && point <= 21) {
        fprintf(fp, "%s%.*s.0", digits, point - len, zeros);
    }
    else if (0 < point && point <= 21) {
        fprintf(fp, "%.*s.%s", point, digits, digits + point);
    }
    else if (-6 < point && point <= 0) {
        fprintf(fp, "0.%.*s%s", -point, zeros, digits);
    }
    else {
        fprintf(fp, "%c%s%se%+03d", digits[0], len > 1 ? "." : "", digits + 1, point - 1);
    }
}
