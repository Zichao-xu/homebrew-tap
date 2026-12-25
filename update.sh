#!/bin/bash
# Point the formula at the newest stable Xtrim release that has both Mac archives.
# A release may update other platforms only.
set -euo pipefail
repo=Zichao-xu/Xtrim
formula=Formula/xtrim.rb
fail() { echo "::error::$*" >&2; exit 1; }
tag=$(gh api --paginate "repos/$repo/releases?per_page=100" --jq '.[]
  | select((.draft or .prerelease) | not)
  | select(["SHA256SUMS", "xtrim-darwin-amd64.zip", "xtrim-darwin-arm64.zip"] - [.assets[].name] == [])
  | .tag_name' | grep -Ex 'v[0-9]+(\.[0-9]+){0,2}' | sort -V | tail -1) || fail "no $repo release has both Mac archives"
version=$(awk -F'"' '/^  version / {print $2}' "$formula")
[[ -n "$version" ]] || fail "no version in $formula"
[[ $(printf '%s\n' "v$version" "$tag" | sort -V | tail -1) == "$tag" ]] || fail "$tag is older than v$version"
if [[ "$version" == "${tag#v}" && ${GITHUB_EVENT_NAME:-} == schedule ]]; then exit 0; fi
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
gh release download "$tag" -R "$repo" -D "$work" -p SHA256SUMS -p 'xtrim-darwin-*.zip'
for arch in arm64 amd64; do
  file=xtrim-darwin-$arch.zip
  hash=$(awk -v f="$file" '$2 == f {print $1}' "$work/SHA256SUMS")
  [[ "$hash" =~ ^[a-f0-9]{64}$ ]] || fail "$tag has no checksum for $file"
  (cd "$work"; echo "$hash  $file" | shasum -a 256 -c -) || fail "$file does not match its checksum"
  for bin in xtrim xtrim-mesh axis; do
    unzip -Z1 "$work/$file" "xtrim-darwin-$arch/$bin" >/dev/null || fail "$file has no $bin"
  done
  sed -i.bak "/$file/{n;s/sha256 \".*\"/sha256 \"$hash\"/;}" "$formula"
  grep -Fq "$hash" "$formula" || fail "cannot update $formula"
done
sed -i.bak "s/^  version .*/  version \"${tag#v}\"/" "$formula"
rm "$formula.bak"
if [[ "$version" == "${tag#v}" ]]; then git diff --exit-code "$formula"; fi
echo "TAG=$tag" >> "${GITHUB_ENV:-/dev/null}"
