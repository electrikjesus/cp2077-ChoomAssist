# Validation and upload checklist

## Layout

```
ChoomAssistComfort/
  info.json
  scripts/cyberpunk/items/actions/itemActionsHelper.script   # ConsumeItem hook
  scripts/cyberpunk/systems/choomAssistComfortSystem.script  # payloads + tick
  tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak
      # full vanilla copy + chip clones (REDmod requires this path for inheritance)
  r6/tweaks/choomassist_comfort_chips.yaml                   # TweakXL mirror (docs / PC frameworks)
```

Official SCC does **not** accept community `func` / `ref` / `@wrapMethod` in the local REDmod deploy path used here. Hooks are classic path overlays under `scripts/cyberpunk/…`.

Do **not** define new items only under `tweaks/*.tweak` at the mod root — REDmod will register names but will not flatten inheritance from `HealthBooster` / `LongLasting`, so `GiveItemByTDBID` grants nothing.

## Deploy (Proton / Windows)

```bat
cd "...\Cyberpunk 2077\tools\redmod\bin"
redMod.exe deploy -root="...\Cyberpunk 2077" -mod=ChoomAssistComfort -force -reportProgress
```

Confirm after deploy:

- `r6/cache/modded/final.redscripts` contains `ChoomAssistComfort`
- `r6/cache/modded/tweakdb_ep1.str` contains `ChoomAssistComfort_AssistChip` (and siblings)
- After deploy, `Items.ChoomAssistComfort_AssistChip` flats should match a vanilla booster
  (iconPath / objectActions / OnEquip / …). Only `.quality`+`.canDrop` means inheritance failed.
- On load, Activity Log should show `ChoomAssistComfort: grant on attach` and
  `EnsureChips assistQty=1` (0 means GiveItem still failed).

## Launch

Steam launch options must include `-modded` (e.g. `-modded %command%`).

## Smoke test

- [ ] Five chips appear under Consumables after load (not quickhacks)
- [ ] Assist Chip applies Classic assists
- [ ] Eddies Chip adds money
- [ ] Ghost Chip applies stealth extras
- [ ] Access Chip opens a locked door / unlocks a vehicle under reticle
- [ ] Guardian Chip toggles invulnerability + ammo top-up + no fall damage
- [ ] Chips restock after use; quickslot works on gamepad

## mod.io

Upload via REDmod’s packaging path. Frame as accessibility / comfort. Credit Open Sesame / Mingming Cui for Bypass locks.
