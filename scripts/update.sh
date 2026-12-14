#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo=c3-oss/mactoolbox
tag=${1:-$(gh api "repos/$repo/releases" --jq '[.[] | select(.draft == false and .prerelease == false)][0].tag_name // empty')}
if [[ -z "$tag" ]]; then exit 0; fi
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
version=${tag#v}
file=Casks/mactoolbox.rb
current=$(awk -F'"' '/^  version / {print $2}' "$file")
if [[ "$version" == "$current" && $# == 0 ]]; then exit 0; fi
python3 -c 'import sys; sys.exit(tuple(map(int, sys.argv[1].split("."))) < tuple(map(int, sys.argv[2].split("."))))' "$version" "$current"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
dmg="MacToolbox-$version-universal.dmg"
url="https://github.com/$repo/releases/download/$tag"
curl -fsSL --retry 3 "$url/checksums.txt" -o "$tmp/checksums.txt"
curl -fsSL --retry 3 "$url/$dmg" -o "$tmp/$dmg"
sum=$(shasum -a 256 "$tmp/$dmg" | awk '{print $1}')
grep -Fxq "$sum  $dmg" "$tmp/checksums.txt"
sed -E "s/^  version .*/  version \"$version\"/; s/^  sha256 .*/  sha256 \"$sum\"/" "$file" >"$tmp/cask"
cp "$tmp/cask" "$file"
