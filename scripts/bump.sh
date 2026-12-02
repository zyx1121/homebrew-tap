#!/bin/sh
# Point a formula at the latest GitHub release of its repo.
# Usage: scripts/bump.sh <formula> <owner/repo> <asset>
set -eu
formula="Formula/$1.rb"
tag=$(gh release view -R "$2" --json tagName -q .tagName)
sha=$(gh release download "$tag" -R "$2" -p "$3.sha256" -O - | cut -d' ' -f1)
url="https://github.com/$2/releases/download/$tag/$3"
sed -i.bak \
  -e "s|^  url \".*\"|  url \"$url\"|" \
  -e "s|^  version \".*\"|  version \"${tag#v}\"|" \
  -e "s|^  sha256 \".*\"|  sha256 \"$sha\"|" \
  "$formula"
rm "$formula.bak"
echo "$1 $tag"
