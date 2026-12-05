#!/bin/sh
# Downloads the web build that upstream CI deployed from the commit of the sstt submodule
set -e
URL=https://e-sh4rk.github.io/sstt
WASM=wasm.bc.wasm.assets/code-f7ba35cfeb84e2c52b98.wasm
mkdir -p web/wasm.bc.wasm.assets
cd web
for f in version.txt sstt.js $WASM; do curl -sSfL -o $f $URL/$f; done
commit=`git -C ../sstt rev-parse --short=7 HEAD`
grep -q -- "-g$commit\$" version.txt || { echo "deployed build is `cat version.txt`, not $commit" >&2; exit 1; }
sha256sum -c ../sha256.txt
