#!/usr/bin/env bash
# Points the cask at the latest Velair release, using the checksums GitHub publishes for its files.
set -euo pipefail

release=$(gh api repos/JoSanson/velair/releases/latest)
version=$(jq -r '.tag_name | ltrimstr("v")' <<<"$release")
digest() {
  jq -r --arg name "$1" '.assets[] | select(.name == $name) | .digest | ltrimstr("sha256:")' <<<"$release"
}
arm=$(digest "Velair-${version}-arm64.dmg")
intel=$(digest "Velair-${version}.dmg")

for value in "$version" "$arm" "$intel"; do
  if [[ -z "$value" || "$value" == "null" ]]; then
    echo "release ${version} has no complete pair of disk images yet" >&2
    exit 1
  fi
done

cask=Casks/velair.rb
sed -i.bak -E \
  -e "s/^  version \".*\"/  version \"${version}\"/" \
  -e "s/^  sha256 arm:   \".*\",/  sha256 arm:   \"${arm}\",/" \
  -e "s/^         intel: \".*\"/         intel: \"${intel}\"/" \
  "$cask"
rm "${cask}.bak"
echo "cask at ${version}"
