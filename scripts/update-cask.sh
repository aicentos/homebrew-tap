#!/usr/bin/env bash
set -euo pipefail
version=$(curl -fsSL https://dl.centfox.aicentos.com/app/latest-mac.yml | awk '/^version:/{print $2}')
sed -i.bak -E "s/version \".*\"/version \"$version\"/" Casks/centfox.rb
rm -f Casks/centfox.rb.bak
echo "centfox cask -> $version"
