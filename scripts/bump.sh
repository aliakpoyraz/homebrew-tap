#!/bin/sh
# Usage: scripts/bump.sh <version> <path/to/Lithe-<version>.zip>
# Writes the version and the zip's SHA-256 into Casks/lithe.rb.
set -eu
version="$1"
zip="$2"
sum=$(shasum -a 256 "${zip}" | cut -d' ' -f1)
cd "$(dirname "$0")/.."
sed -i '' -E "s/^  version \".*\"/  version \"${version}\"/; s/^  sha256 \".*\"/  sha256 \"${sum}\"/" Casks/lithe.rb
echo "Casks/lithe.rb → ${version} ${sum}"
