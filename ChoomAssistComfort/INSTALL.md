# How to install ChoomAssistComfort

You do **not** need Cyber Engine Tweaks (CET). This is a normal **Mods** / REDmod package.

## What you get

After you load a save, five **chips** appear in **Inventory → Consumables**. Use them from a **consumable quickslot** (D-pad / quick use), not the quickhack wheel.

| Chip | What it does |
| --- | --- |
| **Assist Chip** | Classic comfort assists and progression |
| **Eddies Chip** | Adds a large pile of eddies |
| **Ghost Chip** | Full stealth comfort |
| **Access Chip** | Opens the locked door or vehicle you are looking at |
| **Guardian Chip** | Toggle: no damage, ammo top-up, no fall damage (use again to turn off) |

Chips **come back after you use them**. Quest deaths can still end a run even with Guardian on.

---

## Easiest: in-game Mods (mod.io)

Use this if you play through the official **Mods** button.

1. Open **Cyberpunk 2077**.
2. Open **Settings → Mods** (or the **Mods** button on the main menu).
3. Sign in with a **CD PROJEKT RED** account if asked.
4. Find **ChoomAssistComfort** and install / enable it.
5. Let the game finish installing. Restart if it asks you to.
6. Start the game with **mods enabled** (the game usually turns this on for you).
7. **Load a save** (or start a new game and load once).
8. Open **Inventory → Consumables** and look for the five chips.
9. Assign them to consumable quickslots.

The in-game Mods list is **not** the same as a folder you copied by hand. If you installed from a zip, use the steps below instead.

---

## Manual install (zip / copy to `mods`)

Use this if you downloaded a zip (GitHub, a friend, etc.).

1. Quit the game completely.
2. Unzip so you have this folder:

   `Cyberpunk 2077 / mods / ChoomAssistComfort /`

   Inside it you should see `info.json`, plus folders named `archives`, `scripts`, and `tweaks`.
3. Turn **mods** on:
   - **Steam:** Library → Cyberpunk 2077 → Properties → Launch Options:  
     `-modded`  
     (or `%command% -modded` if you already have other options)
   - **GOG / others:** enable REDmod / “modded” in the launcher if you see it; otherwise add `-modded` the same way.
4. Start the game **once** so it can apply the mod. The first launch can take a while (“module loading”).
5. Load a save.
6. Check **Inventory → Consumables** for the five chips.

If the chips never appear, open the game’s **REDmod / mods** tool (under `Cyberpunk 2077/tools/redmod` on PC) and **Deploy** mods, then launch with `-modded` again.

---

## Using the chips

1. Open inventory → **Consumables**.
2. Put each chip on a **consumable** slot (the slot you use for inhalers / food), **not** the cyberware / quickhack wheel.
3. Use the slot in the world.
4. **Access Chip:** look at a locked door or vehicle, then use the chip.
5. **Guardian Chip:** use once to turn on, again to turn off.

---

## If something looks wrong

| What you see | What to do |
| --- | --- |
| No chips at all | Mods are off, or the save has not finished loading. Confirm `-modded` / Mods enabled, wait a few seconds after load, check Consumables (not Weapons). |
| Chips with no name (only “Long-lasting” / blank title) | They still work. Names fill in automatically on the official **Mods (mod.io)** install. A hand-copied `mods` folder on PC may show blank titles unless extra name tools are installed — that is optional. |
| Chip disappeared after use | Wait a moment; they restock. Load the save again if needed. |
| Guardian did not save you from a quest / story death | That is expected. Scripted kills can still end the run. |

You do **not** need extra mods (ArchiveXL, RED4ext, CET) for the chips to **work**. Those are only for nicer names on a local PC copy.

---

Need the developer / packaging notes? See [README.md](README.md).
