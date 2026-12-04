#!/bin/bash
# Runs long running test $1 for at most $2; running out of time is a warning, not a failure
set -o pipefail
log=`mktemp`
timeout $2 make -C compiler test BAL_TEST_FLAGS="--offline --groups longRunning --tests $1" 2>&1 | tee $log
status=$?
if [ $status -eq 124 ]; then
    msg="$1 ran out of time ($2) at `grep -o 'Seed: [0-9]*, level: [0-9/]*' $log | tail -1`; see #54"
    echo
    echo "::warning::$msg"
    echo "- $msg" >> "$GITHUB_STEP_SUMMARY"
    exit 0
fi
exit $status
