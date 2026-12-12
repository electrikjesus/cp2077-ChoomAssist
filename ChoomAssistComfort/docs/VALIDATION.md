# Validation and upload checklist

Run these on a **Windows** machine with Cyberpunk 2077 2.5+ and the REDmod DLC tools installed. This Linux workspace cannot execute `RedMod.exe`.

## 1. Layout check

```
ChoomAssistComfort/
  info.json
  r6/tweaks/choomassist_comfort_chips.yaml
  r6/scripts/ChoomAssistComfort/*.reds
```

Copy to `Cyberpunk 2077/mods/ChoomAssistComfort`.

## 2. Compile / blacklist

```bat
cd "C:\...\Cyberpunk 2077\tools\redmod\bin"
RedMod.exe validate-mod-scripts -root="C:\...\Cyberpunk 2077" -compile -directory="C:\...\mods\ChoomAssistComfort"
```

Fix any illegal-function or type errors, then re-run until clean. Common fixes if the official compiler differs from community redscript:

- `Equals(a, b)` → `a == b`
- `ArraySize(x)` → `x.Size()`
- `ArrayPush(x, v)` → `x.PushBack(v)`
- `ArrayClear(x)` → `x.Clear()`
- `FTLog` → `LogChannel(n"DEBUG", "...")`
- DelayCallback / PlayerDevelopment / Door PS API renames per NativeDB

## 3. Local load

1. Create `Cyberpunk 2077/r6/c77/`
2. Copy compiled `*.redscripts` / `*.h64` from the mod `r6/cache` into `r6/c77` (optionally rename to the mod name)
3. Launch with `-LoadScriptMods`
4. Load a save and confirm chips appear

## 4. Smoke test

- [ ] Assist Chip applies Classic assists (carry, armor, crit, etc.)
- [ ] Eddies Chip adds money
- [ ] Ghost Chip applies stealth extras
- [ ] Access Chip opens a locked door / unlocks a vehicle under reticle
- [ ] Guardian Chip toggles invulnerability + ammo top-up + no fall damage
- [ ] Chips restock after use; quickslot works on gamepad

## 5. mod.io

Upload via REDmod’s packaging/upload path. Frame the listing as accessibility / comfort. Credit Open Sesame / Mingming Cui for Bypass locks.
