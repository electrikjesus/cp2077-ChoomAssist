# Validation and upload checklist

## Layout

```
ChoomAssistComfort/
  info.json
  scripts/cyberpunk/items/actions/itemActionsHelper.script   # ConsumeItem hook
  scripts/cyberpunk/systems/choomAssistComfortSystem.script  # payloads + tick
  tweaks/choomassist_comfort_chips.tweak                     # native REDmod items
  r6/tweaks/choomassist_comfort_chips.yaml                   # TweakXL mirror (docs / PC frameworks)
```

Official SCC does **not** accept community `func` / `ref` / `@wrapMethod` in the local REDmod deploy path used here. Hooks are classic path overlays under `scripts/cyberpunk/…`.

## Deploy (Proton / Windows)

```bat
cd "...\Cyberpunk 2077\tools\redmod\bin"
redMod.exe deploy -root="...\Cyberpunk 2077" -mod=ChoomAssistComfort -force -reportProgress
```

Confirm after deploy:

- `r6/cache/modded/final.redscripts` contains `ChoomAssistComfort`
- `r6/cache/modded/tweakdb_ep1.str` contains `ChoomAssistComfort_AssistChip` (and siblings)
- Chip records must also expose LongLasting flats (e.g. `Items.ChoomAssistComfort_AssistChip.iconPath`,
  `.itemType` / inherited consumable fields) — **not** only `.quality` / `.canDrop`.
  Thin clones of `Items.HealthBooster` in a mod-only `.tweak` fail to flatten and never grant.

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
