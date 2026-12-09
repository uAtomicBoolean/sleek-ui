#!/usr/bin/env bash
# Usage: min-slint-version.sh
#
# Prints the minimum Slint version supported by the library, as X.Y.Z.
# It is the version requirement of `slint-build` in Cargo.toml (e.g. "1.19" -> 1.19.0):
# the release workflow checks that the library compiles with exactly this version.
set -euo pipefail

req="$(cargo metadata --format-version 1 --no-deps \
    | jq -r '[.packages[0].dependencies[] | select(.name == "slint-build") | .req][0] // empty')"

if [ -z "$req" ]; then
    echo "::error file=Cargo.toml::No slint-build dependency found." >&2
    exit 1
fi

# Cargo shows "1.19" as "^1.19". Only plain requirements are supported.
version="${req#^}"
version="${version#=}"
if ! [[ "$version" =~ ^[0-9]+(\.[0-9]+){0,2}$ ]]; then
    echo "::error file=Cargo.toml::Unsupported slint-build requirement '${req}', use a plain version such as \"1.19\"." >&2
    exit 1
fi

IFS=. read -r major minor patch <<< "$version"
echo "${major}.${minor:-0}.${patch:-0}"
