#!/usr/bin/env bash
# Structural check for ChoomAssistComfort REDmod package (no redMod.exe required).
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
need "$ROOT/INSTALL.md"
need "$ROOT/README.md"
need "$ROOT/CREDITS.md"
need "$ROOT/archives/ChoomAssistComfort.archive"
need "$ROOT/archives/ChoomAssistComfort.archive.xl"
need "$ROOT/scripts/info.json"
need "$ROOT/scripts/cyberpunk/player/player.script"
need "$ROOT/scripts/cyberpunk/systems/choomAssistComfortSystem.script"
need "$ROOT/scripts/cyberpunk/items/actions/itemActionsHelper.script"
need "$ROOT/tweaks/info.json"
need "$ROOT/tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak"
need "$ROOT/r6/tweaks/choomassist_comfort_chips.yaml"

if [[ -d "$ROOT/r6/scripts" ]]; then
  echo "FAIL: stale r6/scripts/ must not ship (use scripts/cyberpunk/…)"
  fail=1
else
  echo "OK: no stale r6/scripts/"
fi

python3 -c "
import json
from pathlib import Path
root = Path(r'$ROOT')
root_info = json.loads((root / 'info.json').read_text())
assert root_info.get('name') == 'ChoomAssistComfort', root_info
ver = root_info.get('version')
assert ver, 'root version missing'
for rel in ('scripts/info.json', 'tweaks/info.json'):
    data = json.loads((root / rel).read_text())
    assert data.get('name') == 'ChoomAssistComfort', rel
    assert data.get('version') == ver, f'{rel} version {data.get(\"version\")} != {ver}'
print('OK: info.json parses, name=ChoomAssistComfort version=', ver)
"

chips=(
  AssistChip
  EddiesChip
  GhostChip
  AccessChip
  GuardianChip
)
tweak="$ROOT/tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak"
yaml="$ROOT/r6/tweaks/choomassist_comfort_chips.yaml"
for short in "${chips[@]}"; do
  rec="ChoomAssistComfort_${short}"
  if grep -q "$rec" "$tweak" \
     && grep -q "Items.$rec" "$yaml" \
     && grep -q "LocKey#CAC_${short}_name" "$tweak"; then
    echo "OK: chip wired $rec + LocKey#CAC_${short}_name"
  else
    echo "MISSING wiring: $rec (tweak/yaml/LocKey)"
    fail=1
  fi
done

if grep -q 'choomassist_comfort' "$ROOT/archives/ChoomAssistComfort.archive.xl"; then
  echo "OK: archive.xl localization path"
else
  echo "FAIL: archive.xl missing choomassist_comfort localization entry"
  fail=1
fi

if grep -rqE 'open_sesame_kill|ExplodeVehicle' "$ROOT/scripts/cyberpunk"; then
  echo "FAIL: kill/explode path should not be present"
  fail=1
else
  echo "OK: no Open Sesame kill/explode"
fi

if grep -rqiE 'GameOptions|ImGui' "$ROOT/scripts/cyberpunk"; then
  echo "FAIL: CET-only APIs in scripts"
  fail=1
else
  echo "OK: no GameOptions/ImGui in scripts"
fi

exit "$fail"
