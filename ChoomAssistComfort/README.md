# ChoomAssistComfort (mod.io / REDmod)

Accessibility comfort package for Cyberpunk 2077’s in-game **Mods** menu (mod.io Cross-Platform Mod Support). **No CET.**

This is the REDmod edition on branch `modio/choomassist-comfort`. The full CET overlay remains on `main`.

## What you get

Five consumable **chips** (grant themselves into inventory when you load a save). Put them on the vanilla **consumable quickslot / D-pad** — not the quickhack wheel:

| Chip (effect) | Inventory name (borrowed LocKey) | Icon | Tooltip fingerprint | Action |
| --- | --- | --- | --- | --- |
| Assist | Perk Point skillbook title | `perk_point_skillbook` | int **11** | Classic all-assists + progression |
| Eddies | Attribute Point skillbook title | `crafting_skillbook` | int **22** / 100000 | +100000 eddies |
| Ghost | Cool skillbook title | `stealth_skillbook` | int **33** | Full stealth bundle |
| Access | Technical Ability skillbook title | `engineering_skillbook` | int **44** | Unlock door/vehicle under reticle |
| Guardian | Body skillbook title | `brawling_skillbook` | int **55** | Toggle invuln / ammo / no fall damage |

True “Assist Chip” strings need ArchiveXL. Until then: five Legendary **skillbook** icons with those titles — not food and not Max Health Boost.

Guardian is a **toggle** (use again to turn off). Scripted quest kills can still end the run.

## Settings → Mods button

That menu is **mod.io** (sign in with a CD PROJEKT RED account). It does **not** list local folders under `mods/`. Local REDmod packages load when the game is launched with `-modded` after a successful `redMod deploy`.

## Install (local PC / REDmod)

1. Copy this folder to `Cyberpunk 2077/mods/ChoomAssistComfort` with:
   - `info.json`
   - `scripts/cyberpunk/...` (official SCC overlays)
   - `tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak`
2. Deploy: `redMod.exe deploy -root="<game>" -mod=ChoomAssistComfort -force`
3. Launch with `-modded` (Steam launch options: `-modded %command%`).
4. Load a save. You should receive the five chips in **Consumables**.
5. Assign them to consumable quickslots.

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
