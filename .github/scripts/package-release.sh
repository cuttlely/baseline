#!/usr/bin/env bash
set -euo pipefail

tag=${1:?Pass a release tag}
if [[ ! $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?(\+[0-9A-Za-z.-]+)?$ ]]; then
  echo "Expected a tag such as v1.2.3 or v1.2.3-rc.1" >&2
  exit 1
fi

commit=$(git rev-parse HEAD)
out="${RUNNER_TEMP:?}/release"
archive="source-$tag.tar.gz"
mkdir -p "$out"
# The commit supplies file timestamps. Suppress gzip's filename and clock.
git archive --format=tar --prefix="source-$tag/" "$commit" | gzip -n -9 > "$out/$archive"
cd "$out"
jq -n --arg tag "$tag" --arg commit "$commit" --arg archive "$archive" \
  '{version: $tag[1:], tag: $tag, commit: $commit, archive: $archive}' > release-manifest.json
sha256sum "$archive" release-manifest.json > SHA256SUMS.txt
sha256sum -c SHA256SUMS.txt
