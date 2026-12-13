# ChoomAssistComfort (mod.io / REDmod)

Accessibility comfort package for Cyberpunk 2077’s in-game **Mods** menu (mod.io Cross-Platform Mod Support). **No CET.**

**Players:** start with **[INSTALL.md](INSTALL.md)** (simple install + how to use the chips).

Version **0.3.0**. REDmod edition on branch `modio/choomassist-comfort`. The rest of this file is for packaging and local-PC debugging.

## What you get

Five consumable **chips** (grant themselves into inventory when you load a save). Put them on the vanilla **consumable quickslot / D-pad** — not the quickhack wheel:

| Chip | Inventory name | Icon | Action |
| --- | --- | --- | --- |
| Assist | **Assist Chip** | `perk_point_skillbook` | Classic all-assists + progression |
| Eddies | **Eddies Chip** | `crafting_skillbook` | +100000 eddies |
| Ghost | **Ghost Chip** | `stealth_skillbook` | Full stealth bundle |
| Access | **Access Chip** | `engineering_skillbook` | Unlock door/vehicle under reticle |
| Guardian | **Guardian Chip** | `brawling_skillbook` | Toggle invuln / ammo / no fall damage |

Names/descriptions come from `archives/ChoomAssistComfort.archive` + `.archive.xl` (ArchiveXL localization syntax). Rebuild from [archive_src/](archive_src/README.md) (developer tree; not in the release zip).

Guardian is a **toggle** (use again to turn off). Scripted quest kills can still end the run.

## Settings → Mods button

That menu is **mod.io** (sign in with a CD PROJEKT RED account). It does **not** list local folders under `mods/`. Local REDmod packages load when the game is launched with `-modded` after a successful `redMod deploy`.

## Install (local PC / REDmod)

1. Unzip so you have `Cyberpunk 2077/mods/ChoomAssistComfort/` with:
   - `info.json`
   - `archives/ChoomAssistComfort.archive` + `.archive.xl`
   - `scripts/cyberpunk/…` (official SCC path overlays)
   - `tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak`
   - `r6/tweaks/choomassist_comfort_chips.yaml` (TweakXL mirror; optional for names)
2. Deploy:
   ```bat
   cd "...\Cyberpunk 2077\tools\redmod\bin"
   redMod.exe deploy -root="...\Cyberpunk 2077" -mod=ChoomAssistComfort -force -reportProgress
   ```
3. Launch with `-modded` (Steam: `%command% -modded`).
4. Load a save. Activity Log should show `CAC:` grant lines; Consumables should list the five chips.

See [docs/VALIDATION.md](docs/VALIDATION.md).

### Local PC names (optional)

mod.io / console merges XL localization without Nexus ArchiveXL. For **local** `-modded` testing on PC so tooltips show **Assist Chip** etc.:

- Steam/Proton: `WINEDLLOVERRIDES=winmm=n,b %command% -modded`
- Mirror `archives/*` into `archive/pc/mod/`
- RED4ext (2.51-capable build) + ArchiveXL 1.29+ (+ Codeware/TweakXL as needed)
- Do **not** let an empty redscript/`scc` compile replace `r6/cache/modded/final.redscripts` — that drops REDmod `CAC:` grant scripts. Prefer `EnableCompilation = "false"` while testing XL locally, then `redMod deploy` again if grants vanish.

## Publish (mod.io)

1. From the repo: `ChoomAssistComfort/docs/package.sh`  
   → writes `dist/ChoomAssistComfort-0.3.0.zip` (allowlisted REDmod tree only).
2. Upload that zip via REDmod’s packaging/upload flow (preferred) or the mod.io website so cloud cooking validates scripts.
3. Listing copy: frame as **accessibility / comfort**; credit **Open Sesame** / Mingming Cui for Bypass locks ([CREDITS.md](CREDITS.md)).
4. ArchiveXL **Localization** syntax (`.archive` + `.archive.xl`) is cross-platform on mod.io — players do not need Nexus ArchiveXL for names on that path.

`docs/check-package.sh` is the pre-flight structural check (also run by `package.sh`).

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
