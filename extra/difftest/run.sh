#!/bin/bash
# Runs a .bal file on one implementation; writes IMPL.out, IMPL.err and IMPL.status (phase and exit status) in DIR.
# Uses JAVA, NBALLERINA_JAR, RUNTIME, CLANG, LLVM_LINK, JBALLERINA, NUTCRACKER and TIMEOUT (seconds per phase).
# nballerina-asan is nballerina with the runtime in ASAN_RUNTIME, which is built with sanitizers;
# nballerina-check only compiles, and FILE.bal is a directory of files.
if test $# -ne 3; then
    echo "usage: $0 nballerina|nballerina-asan|nballerina-check|jballerina|nutcracker FILE.bal DIR" >&2
    exit 1
fi
impl=$1
src=$2
dir=$3
if test ! -e "$src"; then
    echo "$src: no such file" >&2
    exit 1
fi
mkdir -p "$dir"

# Runs a command with a time limit, killing its process group; exits with 124 on timeout
limit() {
    perl -e '$t = shift; $p = fork; if ($p == 0) { setpgrp; exec @ARGV; exit 127 }
        $SIG{ALRM} = sub { kill 9, -$p; exit 124 }; alarm $t; waitpid $p, 0;
        exit($? & 127 ? 128 + ($? & 127) : $? >> 8)' "${TIMEOUT:-60}" "$@"
}

# Runs a phase, appending to IMPL.out and IMPL.err, and records its status
phase() {
    name=$1
    shift
    limit "$@" >>"$dir/$impl.out" 2>>"$dir/$impl.err"
    status=$?
    echo "$name $status" >"$dir/$impl.status"
    return $status
}

rm -f "$dir/$impl.out" "$dir/$impl.err"
case $impl in
nballerina|nballerina-asan)
    flags=-O2
    if test $impl = nballerina-asan; then
        RUNTIME=$ASAN_RUNTIME
        flags="-O1 -g -fsanitize=address,undefined -fno-sanitize-recover=all"
        # The runtime has no GC, so everything leaks
        export ASAN_OPTIONS=detect_leaks=0
    fi
    tmp="$dir/$impl.tmp"
    rm -rf "$tmp"
    mkdir -p "$tmp"
    phase compile "$JAVA" -jar "$NBALLERINA_JAR" --outDir "$tmp" "$src" &&
    phase link sh -c 'cd "$1" && for f in *.ll; do "$2" --disable-auto-upgrade-debug-info -o "${f%.ll}.bc" "$f" "$3/balrt_inline.bc" || exit; done &&
        "$4" $5 -o prog *.bc "$3/balrt.a" -lm' link "$tmp" "${LLVM_LINK:-llvm-link}" "$(cd "$RUNTIME" && pwd)" "${CLANG:-clang}" "$flags" &&
    phase run "$tmp/prog"
    rm -rf "$tmp"
    ;;
nballerina-check)
    # Compiles each .bal file in the directory $src on its own, for the compile errors of them all
    mkdir -p "$dir/$impl.tmp"
    phase compile "$JAVA" -jar "$NBALLERINA_JAR" --outDir "$dir/$impl.tmp" "$src"/*.bal
    rm -rf "$dir/$impl.tmp"
    ;;
jballerina)
    phase run "${JBALLERINA:-bal}" run --offline "$src"
    ;;
nutcracker)
    phase run "${NUTCRACKER:-nutcracker}" run "$src"
    ;;
*)
    echo "unknown implementation $impl" >&2
    exit 1
    ;;
esac
exit 0
