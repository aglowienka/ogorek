#!/usr/bin/env bash
# Writes a version to package.blood and main.blood.
# usage: tools/set_version.sh VERSION
set -euo pipefail

if [[ ! "${1:-}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "usage: tools/set_version.sh MAJOR.MINOR.PATCH" >&2
    exit 1
fi
cd "$(dirname "$0")/.."

# perl, because sed -i differs between Linux and macOS
version=$1 perl -pi -e 's/^(    version: )".*"/$1"$ENV{version}"/' package.blood
version=$1 perl -pi -e 's/^(const VERSION: str = )".*"/$1"$ENV{version}"/' main.blood

grep -qxF "    version: \"$1\"" package.blood
grep -qxF "const VERSION: str = \"$1\"" main.blood
