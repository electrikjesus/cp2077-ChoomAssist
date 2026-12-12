#!/usr/bin/env bash
# Structural check for ChoomAssistComfort (no RedMod.exe required).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
fail=0
need() {
  if [[ ! -e "$1" ]]; then
    echo "MISSING: $1"
    fail=1
  else
    echo "OK: $1"
  fi
}
need "$ROOT/info.json"
need "$ROOT/README.md"
need "$ROOT/CREDITS.md"
need "$ROOT/r6/tweaks/choomassist_comfort_chips.yaml"
need "$ROOT/r6/scripts/ChoomAssistComfort/ChoomAssistComfortSystem.reds"
need "$ROOT/r6/scripts/ChoomAssistComfort/ChoomAssistComfortHooks.reds"
need "$ROOT/docs/FEATURE_MAP.md"
need "$ROOT/docs/VALIDATION.md"

python3 -c "
import json
from pathlib import Path
p = Path(r'$ROOT/info.json')
data = json.loads(p.read_text())
assert data.get('name') == 'ChoomAssistComfort'
assert data.get('version')
print('OK: info.json parses, name=', data['name'], 'version=', data['version'])
"

chips=(
  Items.ChoomAssistComfort_AssistChip
  Items.ChoomAssistComfort_EddiesChip
  Items.ChoomAssistComfort_GhostChip
  Items.ChoomAssistComfort_AccessChip
  Items.ChoomAssistComfort_GuardianChip
)
for c in "${chips[@]}"; do
  if grep -q "$c" "$ROOT/r6/tweaks/choomassist_comfort_chips.yaml" \
     && grep -q "$c" "$ROOT/r6/scripts/ChoomAssistComfort/ChoomAssistComfortHooks.reds"; then
    echo "OK: chip wired $c"
  else
    echo "MISSING wiring: $c"
    fail=1
  fi
done

if grep -qE 'open_sesame_kill|ExplodeVehicle|:Kill\(' "$ROOT/r6/scripts/ChoomAssistComfort/"*.reds; then
  echo "FAIL: kill/explode path should not be present"
  fail=1
else
  echo "OK: no Open Sesame kill/explode"
fi

if grep -qiE 'GameOptions|ImGui' "$ROOT/r6/scripts/ChoomAssistComfort/"*.reds; then
  echo "FAIL: CET-only APIs in scripts"
  fail=1
else
  echo "OK: no GameOptions/ImGui in scripts"
fi

exit "$fail"
