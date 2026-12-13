#!/usr/bin/env bash
# Build a clean mod.io / local REDmod zip for ChoomAssistComfort.
set -euo pipefail
DOCS="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$DOCS/.." && pwd)"
REPO="$(cd "$ROOT/.." && pwd)"

"$DOCS/check-package.sh"

VER="$(python3 -c "import json; print(json.load(open('$ROOT/info.json'))['version'])")"
NAME="ChoomAssistComfort"
DIST="$REPO/dist"
STAGE="$DIST/staging/$NAME"
ZIP="$DIST/${NAME}-${VER}.zip"

rm -rf "$STAGE"
mkdir -p "$STAGE"

# Explicit allowlist — no archive_src/, docs/, or orphan paths.
cp -a "$ROOT/info.json" "$ROOT/INSTALL.md" "$ROOT/README.md" "$ROOT/CREDITS.md" "$STAGE/"
cp -a "$ROOT/archives" "$STAGE/"
cp -a "$ROOT/scripts" "$STAGE/"
cp -a "$ROOT/tweaks" "$STAGE/"
mkdir -p "$STAGE/r6"
cp -a "$ROOT/r6/tweaks" "$STAGE/r6/"

# Guard: staging must not contain developer-only trees
for banned in archive_src docs r6/scripts; do
  if [[ -e "$STAGE/$banned" ]]; then
    echo "FAIL: banned path in staging: $banned"
    exit 1
  fi
done

mkdir -p "$DIST"
rm -f "$ZIP"
(
  cd "$DIST/staging"
  zip -r -q "$ZIP" "$NAME"
)

echo "OK: $ZIP"
echo "Unzip into: Cyberpunk 2077/mods/  (so you get mods/ChoomAssistComfort/)"
echo "Contents:"
unzip -l "$ZIP" | head -60
