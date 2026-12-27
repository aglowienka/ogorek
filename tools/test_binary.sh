#!/usr/bin/env bash
# Formats every input file of testdata/cases with a built binary and compares the results.
# usage: tools/test_binary.sh BINARY
set -euo pipefail

binary=$(realpath "$1")
cases=$(realpath "$(dirname "$0")/../testdata/cases")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

mkdir "$work/actual" "$work/expected"
for input in "$cases"/*.input.feature; do
    name=$(basename "$input" .input.feature)
    cp "$input" "$work/actual/$name.feature"
    cp "$cases/$name.expected.feature" "$work/expected/$name.feature"
done

if "$binary" check "$work/actual" 2>/dev/null; then
    echo "check accepts files that are not formatted" >&2
    exit 1
fi
"$binary" format "$work/actual"
diff -r "$work/expected" "$work/actual"
"$binary" check "$work/actual"
