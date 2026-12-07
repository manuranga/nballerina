#!/bin/bash
# This expects to be run on Linux
# Argument is a executable file
# stdin is expected output of running the file

if test ! -f "$1"; then
    echo usage: $0 prog expect >&2
    exit 1
fi
b=`basename "$1"`
kind=`echo "$b" | sed -e 's/^.*-//' -e 's/.exe$//'`
dir=`dirname "$1"`
parent=`dirname $dir`
out="$parent/actual/$b.txt"
mkdir -p "$parent/actual"
if test $kind == p; then
    balFile=`echo "$b" | sed -e 's/.exe/.bal/'`
    $("./$1" >/dev/null 2>"$out")
    status=$?
    expected=134 # SIGABRT
    grep -v ballerina/lang $out | head -n 2 | sed -e 's/.*bal:/'"$balFile"':/' | diff -u "$2" -
elif test $kind == r; then
    "./$1" >"$out" 2>"$out.err"
    status=$?
    expected=1
    cat "$out.err" >>"$out"
    diff -u "$2" "$out"
else
    "./$1" >"$out"
    status=$?
    expected=0
    diff -u "$2" "$out"
fi
test $status == $expected || echo "exit status $status, expected $expected"

