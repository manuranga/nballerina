#!/bin/sh
# Compiles the out of date test cases of the given test directories in one run of the compiler,
# rather than sub.mk's run for each directory, which is several times slower, and brings their compile.stamp up to date.
# If compiling fails, it changes nothing, so that sub.mk compiles each directory on its own and reports the errors.
# Run in out/batch, so that the source paths, which the outputs record, are the same as sub.mk's.
# usage: compile.sh compiler output-dir test-dir...

compiler=$1
outputDir=$2
shift 2
case "$compiler" in
*.jar) run="${JAVA:-`../../findJava.sh`} -jar $compiler";;
*) run=$compiler;;
esac
srcDir=../../../compiler/testSuite
files=
for d in "$@"; do
    stamp=../$d/compile.stamp
    for f in $srcDir/$d/*-[vpor].bal; do
        if test -f "$f" && { test ! -f $stamp || test "$compiler" -nt $stamp || test "$f" -nt $stamp; }; then
            files="$files $f"
        fi
    done
done
rm -rf new
if test -n "$files"; then
    if ! $run --outDir new --rootDir $srcDir $files >compile.txt 2>&1; then
        echo "compiling each directory on its own, since compiling them together failed"
        exit 0
    fi
    for d in "$@"; do
        mkdir -p ../$d/$outputDir
        test -d new/$d || continue
        for f in new/$d/*; do
            cmp -s $f ../$d/$outputDir/${f##*/} || mv $f ../$d/$outputDir/
        done
    done
    rm -rf new
fi
for d in "$@"; do
    mkdir -p ../$d
    touch ../$d/compile.stamp
done
