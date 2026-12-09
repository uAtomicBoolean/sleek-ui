#!/usr/bin/env bash
# Usage: set-version.sh <version>
#
# Writes <version> (e.g. 2.0.2) in every file that holds the project's version:
# - Cargo.toml: the `version` of the [package] section.
# - ui/app-logic.slint: `AppLogic.version`, prefixed with "v".
set -euo pipefail

version="${1:?usage: set-version.sh <version>}"

# The first `version = "..."` line of Cargo.toml is the one of the [package] section.
sed -i -E "0,/^version = \"[^\"]*\"/s//version = \"${version}\"/" Cargo.toml
if ! grep -qx "version = \"${version}\"" Cargo.toml; then
    echo "::error file=Cargo.toml::Could not set the package version to ${version}."
    exit 1
fi

sed -i -E "s/^(\s*out property <string> version: )\"[^\"]*\";/\1\"v${version}\";/" ui/app-logic.slint
if ! grep -q "out property <string> version: \"v${version}\";" ui/app-logic.slint; then
    echo "::error file=ui/app-logic.slint::Could not set AppLogic.version to v${version}."
    exit 1
fi

echo "Version set to ${version} in Cargo.toml and ui/app-logic.slint."
