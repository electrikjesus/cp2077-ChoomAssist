# ChoomAssistComfort (mod.io / REDmod)

Accessibility comfort package for Cyberpunk 2077’s in-game **Mods** menu (mod.io Cross-Platform Mod Support). **No CET.**

This is the REDmod edition on branch `modio/choomassist-comfort`. The full CET overlay remains on `main`.

## What you get

Five consumable **chips** (grant themselves into inventory when you load a save). Put them on the vanilla **consumable quickslot / D-pad** — not the quickhack wheel:

| Chip | Inventory name | Icon | Action |
| --- | --- | --- | --- |
| Assist | **Assist Chip** | `perk_point_skillbook` | Classic all-assists + progression |
| Eddies | **Eddies Chip** | `crafting_skillbook` | +100000 eddies |
| Ghost | **Ghost Chip** | `stealth_skillbook` | Full stealth bundle |
| Access | **Access Chip** | `engineering_skillbook` | Unlock door/vehicle under reticle |
| Guardian | **Guardian Chip** | `brawling_skillbook` | Toggle invuln / ammo / no fall damage |

Names/descriptions come from `archives/ChoomAssistComfort.archive` + `.archive.xl` (mod.io-compatible ArchiveXL localization). Rebuild from [archive_src/](archive_src/README.md).

Guardian is a **toggle** (use again to turn off). Scripted quest kills can still end the run.

## Settings → Mods button

That menu is **mod.io** (sign in with a CD PROJEKT RED account). It does **not** list local folders under `mods/`. Local REDmod packages load when the game is launched with `-modded` after a successful `redMod deploy`.

## Install (local PC / REDmod)

1. Copy this folder to `Cyberpunk 2077/mods/ChoomAssistComfort` with:
   - `info.json`
   - `archives/ChoomAssistComfort.archive` + `.archive.xl` (custom LocKeys)
   - `scripts/cyberpunk/...` (official SCC overlays)
   - `tweaks/base/gameplay/static_data/database/items/consumables/longlasting.tweak`
2. Deploy: `redMod.exe deploy -root="<game>" -mod=ChoomAssistComfort -force`
3. Launch with `-modded`. On **Proton/Linux**, RED4ext’s `bin/x64/winmm.dll` is skipped unless native winmm wins:
   `WINEDLLOVERRIDES=winmm=n,b %command% -modded`
   After a good load you should see a dated `red4ext/logs/red4ext-*.log` with ArchiveXL loaded.
4. **Custom names:** `LocKey#CAC_*` strings live in `archives/*.archive` and are merged via `.archive.xl`.
   - **mod.io / console:** CDPR’s loader merges ArchiveXL localization syntax (no Nexus RED4ext needed).
   - **Local PC REDmod (verified on game 2.51):** mirror `archives/*` into `archive/pc/mod/`, plus:
     - RED4ext **with 2.51 support** (master/`f4e4ea7` until a 1.32 release)
     - ArchiveXL **1.29+**, Codeware **1.22+**, TweakXL **1.13+** (2.51 betas)
     - If REDscript fails on `Codeware.Global.reds` (`CResource` unknown), stash plugin `Scripts/` folders — **DLL localization still resolves names**.
5. Load a save. Chips should read **Assist Chip**, **Eddies Chip**, **Ghost Chip**, **Access Chip**, **Guardian Chip**.
6. Assign them to consumable quickslots.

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
