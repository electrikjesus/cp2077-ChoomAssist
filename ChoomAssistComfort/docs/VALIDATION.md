# Validation and upload checklist

## Layout

```
ChoomAssistComfort/
  info.json
  archives/
    ChoomAssistComfort.archive       # localization CR2W (cooked)
    ChoomAssistComfort.archive.xl    # ArchiveXL localization registration
  archive_src/                       # rebuild sources (see archive_src/README.md)
  scripts/cyberpunk/items/actions/itemActionsHelper.script
  scripts/cyberpunk/systems/choomAssistComfortSystem.script
  scripts/cyberpunk/player/player.script
  tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak
  r6/tweaks/choomassist_comfort_chips.yaml
```

Official SCC does **not** accept community `func` / `ref` / `@wrapMethod` in the local REDmod deploy path used here. Hooks are classic path overlays under `scripts/cyberpunk/…`.

Do **not** define new items only under `tweaks/*.tweak` at the mod root — REDmod will register names but will not flatten inheritance from `HealthBooster` / `LongLasting`, so `GiveItemByTDBID` grants nothing.

## Localization LocKeys

| secondaryKey | English |
| --- | --- |
| `CAC_AssistChip_name` / `_desc` | Assist Chip / assists + progression |
| `CAC_EddiesChip_name` / `_desc` | Eddies Chip / eddies payout |
| `CAC_GhostChip_name` / `_desc` | Ghost Chip / stealth |
| `CAC_AccessChip_name` / `_desc` | Access Chip / bypass locks |
| `CAC_GuardianChip_name` / `_desc` | Guardian Chip / god-mode toggle |

Tweaks reference them as `LocKey#CAC_AssistChip_name` (etc.). Rebuild archive after editing `archive_src/.../en-us.json.json`.

## Deploy (Proton / Windows)

```bat
cd "...\Cyberpunk 2077\tools\redmod\bin"
redMod.exe deploy -root="...\Cyberpunk 2077" -mod=ChoomAssistComfort -force -reportProgress
```

Confirm after deploy:

- `r6/cache/modded/final.redscripts` contains `ChoomAssistComfort` / `CAC:`
- `r6/cache/modded/tweakdb_ep1.str` contains `ChoomAssistComfort_AssistChip` and `CAC_AssistChip_name`
- `mods/ChoomAssistComfort/archives/ChoomAssistComfort.archive` is present with `.archive.xl`
- On load, Activity Log shows `CAC: delayed grant` / `CAC: Assist in inventory`
- Inventory tooltips show **Assist Chip**, **Eddies Chip**, etc.
  - Blank title with Tier 5 / Long-lasting only = `LocKey#CAC_*` wired but ArchiveXL not merging
    (local PC needs RED4ext + ArchiveXL + Codeware + TweakXL + redscript/`scc`, with
    `archive/pc/mod/ChoomAssistComfort.archive(.xl)` and `r6/tweaks/choomassist_comfort_chips.yaml`;
    or test via mod.io). Quit the game fully before redeploying — plugins load only at launch.

## Launch

Steam launch options must include `-modded` (e.g. `-modded %command%`).

## Smoke test

- [ ] Five chips appear under Consumables after load with correct custom names
- [ ] Assist Chip applies Classic assists
- [ ] Eddies Chip adds money
- [ ] Ghost Chip applies stealth extras
- [ ] Access Chip opens a locked door / unlocks a vehicle under reticle
- [ ] Guardian Chip toggles invulnerability + ammo top-up + no fall damage
- [ ] Chips restock after use; quickslot works on gamepad

## mod.io

Upload via REDmod’s packaging path. Frame as accessibility / comfort. Credit Open Sesame / Mingming Cui for Bypass locks. ArchiveXL **Localization** syntax is listed as cross-platform in CDPR’s mod.io content guide.
