#!/usr/bin/env bash
# Checks the version of a built binary, formats every input file of testdata/cases and compares the results.
# usage: tools/test_binary.sh BINARY
set -euo pipefail

binary=$(realpath "$1")
root=$(realpath "$(dirname "$0")/..")
cases="$root/testdata/cases"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

version=$(sed -n 's/^ *version: "\(.*\)".*/\1/p' "$root/package.blood")
if [[ "$("$binary" --version)" != *"$version"* ]]; then
    echo "the binary does not report version $version of package.blood" >&2
    exit 1
fi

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
