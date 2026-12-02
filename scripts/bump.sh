#!/bin/sh
# Point a formula at the latest GitHub release of its repo.
# Usage: scripts/bump.sh <formula> <owner/repo> <asset>
#
# A release gets its assets a few minutes after it is published. Until the
# checksum file is there, leave the formula as it is: a formula without a
# checksum breaks `brew upgrade` for everyone.
set -eu
formula="Formula/$1.rb"
tag=$(gh release view -R "$2" --json tagName -q .tagName)
if ! sums=$(gh release download "$tag" -R "$2" -p "$3.sha256" -O - 2>/dev/null); then
  echo "$1 $tag: no $3.sha256 yet, skipped"
  exit 0
fi
sha=$(echo "$sums" | cut -d' ' -f1)
case "$sha" in
  *[!0-9a-f]* | "") echo "$1 $tag: bad checksum in $3.sha256" >&2; exit 1 ;;
esac
if [ ${#sha} -ne 64 ]; then
  echo "$1 $tag: bad checksum in $3.sha256" >&2
  exit 1
fi
url="https://github.com/$2/releases/download/$tag/$3"
sed -i.bak \
  -e "s|^  url \".*\"|  url \"$url\"|" \
  -e "s|^  version \".*\"|  version \"${tag#v}\"|" \
  -e "s|^  sha256 \".*\"|  sha256 \"$sha\"|" \
  "$formula"
rm "$formula.bak"
echo "$1 $tag"
