#!/usr/bin/env bash
# Smoke tests for the froggy-bird module. No host Node required — the syntax
# check runs in a disposable container.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0

echo "── syntax check (node --check, containerized)"
if command -v node >/dev/null 2>&1; then
  node --check froggy-bird.js
else
  docker run --rm -v "$PWD":/app -w /app node:20-alpine node --check froggy-bird.js
fi
echo "   ok"

echo "── public surface: exactly one global (window.FroggyBird)"
globals=$(grep -oE 'window\.[A-Za-z_$][A-Za-z0-9_$]*[[:space:]]*=' froggy-bird.js | grep -v 'window\.FroggyBird' || true)
if [ -n "$globals" ]; then
  echo "   leaked global assignment(s):"
  echo "$globals"
  fail=1
else
  echo "   ok"
fi

echo "── zero raster assets"
if find . -path ./.git -prune -o -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.gif' -o -name '*.webp' -o -name '*.ico' \) -print | grep -q .; then
  echo "   raster file found — this repo is canvas/CSS/SVG only"
  fail=1
else
  echo "   ok"
fi

echo "── forbidden patterns (mirrors the pre-commit scan)"
if [ -f .githooks/patterns.local ]; then
  hits=$(grep -rInE -f <(grep -v '^#' .githooks/patterns.local | grep -v '^[[:space:]]*$') \
    --exclude-dir=.git --exclude-dir=.githooks . || true)
  if [ -n "$hits" ]; then
    echo "$hits"
    fail=1
  else
    echo "   ok"
  fi
else
  echo "   skipped (no .githooks/patterns.local — run workspace sync)"
fi

if [ "$fail" -ne 0 ]; then
  echo "✖ tests failed"
  exit 1
fi
echo "✔ all checks passed"
