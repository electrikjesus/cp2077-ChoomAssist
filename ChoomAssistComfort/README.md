# ChoomAssistComfort (mod.io / REDmod)

Accessibility comfort package for Cyberpunk 2077’s in-game **Mods** menu (mod.io Cross-Platform Mod Support). **No CET.**

This is the REDmod edition on branch `modio/choomassist-comfort`. The full CET overlay remains on `main`.

## What you get

Five consumable **chips** (grant themselves into inventory when you load a save). Put them on the vanilla **consumable quickslot / D-pad**:

| Chip (inventory) | Looks like (clone) | Action |
| --- | --- | --- |
| Assist Chip | Health Booster (Legendary) | Classic all-assists + progression (attrs / points / skillbooks) |
| Eddies Chip | Stamina Booster (Legendary) | +100000 eddies |
| Ghost Chip | Oxygen Booster (Legendary) | Full stealth bundle |
| Access Chip (Bypass locks) | Carry Capacity Booster (Legendary) | Unlock/open the door or vehicle under your reticle |
| Guardian Chip (God mode) | MaxDoc / First Aid (Legendary) | Toggle: no damage taken, ammo top-up, no fall damage |

Guardian is a **toggle** (use again to turn off). Scripted quest kills can still end the run.

## Install (REDmod / local PC)

1. Copy the `ChoomAssistComfort` folder to:
   `Cyberpunk 2077/mods/ChoomAssistComfort`
2. Enable REDmod / launch so the mod is deployed.
3. Load a save. You should receive the five chips.
4. Assign them to consumable quickslots.

### Local script test (Windows, from CDPR docs)

```bat
RedMod.exe validate-mod-scripts -root="C:\path\to\Cyberpunk 2077" -compile -directory="C:\path\to\ChoomAssistComfort"
```

Then copy compiled patches from the mod’s `r6/cache` into `r6/c77` and launch with `-LoadScriptMods`.

See [docs/VALIDATION.md](docs/VALIDATION.md).

## Publish (mod.io)

Package this folder with REDmod’s upload flow so cloud cooking validates scripts. Prefer REDmod packaging over a raw website zip.

## Not included

- Visual Comfort / Performance (CET `GameOptions`)
- Item dumps / cyberware grants (quest risk)
- Reaper chip quest fact hack
- Open Sesame kill / explode
- CET ImGui overlay and hotkeys

## Credits

- ChoomAssist / EZGodMode lineage: Jon West (GPL-3.0)
- Door / vehicle unlock adapted from **Open Sesame** by Mingming Cui (GPL-3.0) — see [CREDITS.md](CREDITS.md)

## License

GNU GPL v3. See [LICENSE](../LICENSE) at the repo root and Open Sesame attribution in CREDITS.md.
