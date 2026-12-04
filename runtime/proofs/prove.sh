#!/bin/sh
# Usage: prove.sh FILE.smt2...
# Each proof echoes its name, then checks that its hypotheses are satisfiable (sat)
# and that they imply its goal (unsat).
status=0
for f in "$@"; do
    cat consts.smt2 model.smt2 spec.smt2 "$f" | ${Z3:-z3} -in -T:60 | awk -v file="$f" '
        /^(sat|unsat|unknown|timeout)$/ || /^\(error/ {
            want = (n++ % 2 == 0) ? "sat" : "unsat"
            if ($0 != want) { print file ": " name ": " $0 ", expected " want; failed = 1 }
            next
        }
        { name = $0; proofs++ }
        END {
            if (proofs == 0 || n != 2 * proofs) { print file ": " name ": incomplete output"; failed = 1 }
            if (!failed) print file ": " proofs " proved"
            exit failed
        }' || status=1
done
exit $status
