#!/bin/bash
set -euo pipefail
repo=Zichao-xu/AXIS
tag=$(gh api --paginate "repos/$repo/releases?per_page=100" --jq '.[] | select(.draft == false) | .tag_name' |
  grep -Ex 'v[0-9]+(\.[0-9]+){0,2}' | sort -V | tail -1)
formula=Formula/axis.rb
version=$(awk -F'"' '/^  version / {print $2}' "$formula")
test -n "$version"
[[ $(printf '%s\n' "v$version" "$tag" | sort -V | tail -1) == "$tag" ]]
if [[ "$version" == "${tag#v}" && ${GITHUB_EVENT_NAME:-} == schedule ]]; then exit 0; fi
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
gh release download "$tag" -R "$repo" -D "$work" -p SHA256SUMS -p 'axis-darwin-*.zip'
for arch in arm64 amd64; do
  file=axis-darwin-$arch.zip
  hash=$(awk -v f="$file" '$2 == f {print $1}' "$work/SHA256SUMS")
  [[ "$hash" =~ ^[a-f0-9]{64}$ ]]
  (cd "$work"; echo "$hash  $file" | sha256sum -c -)
  for bin in axis axis-tun lib/axis-mesh/axis-mesh; do
    unzip -Z1 "$work/$file" "axis-darwin-$arch/$bin" >/dev/null
  done
  sed -i "/axis-darwin-$arch.zip/{n;s/sha256 \".*\"/sha256 \"$hash\"/;}" "$formula"
  grep -Fq "$hash" "$formula"
done
sed -i "s/^  version .*/  version \"${tag#v}\"/" "$formula"
if [[ "$version" == "${tag#v}" ]]; then git diff --exit-code "$formula"; fi
echo "TAG=$tag" >> "$GITHUB_ENV"
