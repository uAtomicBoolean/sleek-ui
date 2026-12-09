#!/usr/bin/env bash
# Usage: release-notes.sh <min-slint-version>
#
# Prints the body of the GitHub release of the commit checked out (the tag):
# the minimum Slint version, a link to CHANGELOG.md and the commits since the previous release.
# Needs the full history and the tags (actions/checkout with fetch-depth: 0).
set -euo pipefail

min_slint="${1:?usage: release-notes.sh <min-slint-version>}"
repo_url="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is not set}"

tag_sha="$(git rev-parse HEAD)"

# The previous release is the closest version tag before the tagged commit.
if previous_tag="$(git describe --tags --abbrev=0 --match '[0-9]*.[0-9]*.[0-9]*' HEAD^ 2>/dev/null)"; then
    previous_sha="$(git rev-parse "${previous_tag}^{commit}")"
else
    echo "::warning::No previous release found, the commit range starts at the first commit." >&2
    previous_sha="$(git rev-list --max-parents=0 HEAD | tail -n 1)"
fi

cat <<EOF
**Minimum compatible Slint version: ${min_slint}**

Check out the [CHANGELOG.md](${repo_url}/blob/main/CHANGELOG.md).

For a fully detailed changelog: ${previous_sha}...${tag_sha}
EOF
