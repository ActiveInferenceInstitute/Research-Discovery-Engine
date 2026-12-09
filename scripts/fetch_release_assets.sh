#!/usr/bin/env bash
# fetch_release_assets.sh — download the media kept out of the repository from the
# `large-files-v1` GitHub release into their original paths, checking each SHA-256
# against Docs/videos/release-manifest.tsv (the 7.2 MB Discovery Engine animation).
#   scripts/fetch_release_assets.sh            all files
#   scripts/fetch_release_assets.sh <pattern>  only paths matching a grep -E pattern
set -euo pipefail
cd "$(dirname "$0")/.."
base=https://github.com/ActiveInferenceInstitute/Research-Discovery-Engine/releases/download/large-files-v1
# macOS's /sbin/sha256sum has no verification mode; shasum -a 256 does.
if command -v shasum >/dev/null 2>&1; then
  check() { printf '%s  %s\n' "$1" "$2" | shasum -a 256 -c --status; }
else
  check() { printf '%s  %s\n' "$1" "$2" | sha256sum -c --status; }
fi
tail -n +2 Docs/videos/release-manifest.tsv | grep -E -- "${1:-.}" | while IFS=$'\t' read -r asset bytes sha path; do
  if [ -f "$path" ] && check "$sha" "$path"; then continue; fi
  mkdir -p "$(dirname "$path")"
  curl -fsSL --retry 3 -o "$path.part" "$base/$asset"
  check "$sha" "$path.part" || { echo "checksum mismatch: $asset" >&2; rm -f "$path.part"; exit 1; }
  mv "$path.part" "$path"; echo "fetched $path"
done
