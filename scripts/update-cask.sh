#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(curl -fsSL https://dl.centfox.aicentos.com/app/latest-mac.yml | awk '/^version:/{print $2; exit}')
if ! [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "unexpected version from latest-mac.yml: '$version'" >&2
  exit 1
fi
current=$(awk -F'"' '/^  version /{print $2; exit}' Casks/centfox.rb)
if [ "$version" = "$current" ]; then
  echo "centfox cask already at $version"
  exit 0
fi
sed -i.bak -E "s/^  version \".*\"/  version \"$version\"/" Casks/centfox.rb
rm -f Casks/centfox.rb.bak
ruby -c Casks/centfox.rb >/dev/null
echo "centfox cask $current -> $version"
