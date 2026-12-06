#!/bin/sh
# [[id:20261206T093026.535483][Runner:1]]
# tests/run.sh [PATTERN...]: run the test files under tests/bhw/ whose path
# contains one of PATTERNs (all of them by default), against this checkout.
root=$(cd "$(dirname "$0")/.." && pwd)
logs=${XDG_CACHE_HOME:-$HOME/.cache}/guix-bhw-tests
mkdir -p "$logs" && cd "$logs" || exit 2
status=0
for test in $(find "$root/tests/bhw" -name '*.scm' | sort); do
    name=${test#"$root/tests/"}
    if [ $# -gt 0 ]; then
        match=
        for pattern in "$@"; do
            case $name in *"$pattern"*) match=yes ;; esac
        done
        [ -n "$match" ] || continue
    fi
    echo "== $name"
    guix repl -L "$root/modules" -L "$root" -- "$test" || { echo "FAILED: $name"; status=1; }
done
exit $status
# Runner:1 ends here
