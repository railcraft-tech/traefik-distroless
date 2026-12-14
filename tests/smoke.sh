#!/usr/bin/env bash
# Smoke test: the binary runs and reports the Traefik version from VERSION.
# Usage: tests/smoke.sh <image> <version>
set -euo pipefail

image=$1
version=$2

out=$(docker run --rm "$image" version)
echo "$out"

# VERSION 3.8 matches "Version: 3.8.2" (patch from the floating upstream tag).
pattern="^Version:[[:space:]]+v?${version//./\\.}(\.|$)"
if ! grep -Eq "$pattern" <<< "$out"; then
  echo "::error::image does not report Traefik $version" >&2
  exit 1
fi
