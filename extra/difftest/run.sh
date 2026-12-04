#!/bin/bash
# Runs a .bal file on one implementation; writes IMPL.out, IMPL.err and IMPL.status (phase and exit status) in DIR.
# Uses JAVA, NBALLERINA_JAR, RUNTIME, CLANG, LLVM_LINK, JBALLERINA, NUTCRACKER and TIMEOUT (seconds per phase).
if test $# -ne 3; then
    echo "usage: $0 nballerina|jballerina|nutcracker FILE.bal DIR" >&2
    exit 1
fi
impl=$1
src=$2
dir=$3
if test ! -f "$src"; then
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
nballerina)
    tmp="$dir/nballerina.tmp"
    rm -rf "$tmp"
    mkdir -p "$tmp"
    phase compile "$JAVA" -jar "$NBALLERINA_JAR" --outDir "$tmp" "$src" &&
    phase link sh -c 'cd "$1" && for f in *.ll; do "$2" --disable-auto-upgrade-debug-info -o "${f%.ll}.bc" "$f" "$3/balrt_inline.bc" || exit; done &&
        "$4" -O2 -o prog *.bc "$3/balrt.a" -lm' link "$tmp" "${LLVM_LINK:-llvm-link}" "$(cd "$RUNTIME" && pwd)" "${CLANG:-clang}" &&
    phase run "$tmp/prog"
    rm -rf "$tmp"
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
