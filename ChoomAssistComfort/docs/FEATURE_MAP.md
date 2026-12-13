# ChoomAssistComfort feature map

Source: CET `assists.lua` / `qol.lua` / Open Sesame `init.lua` on branch `modio/choomassist-comfort`.

## Triggers (quickslot chips)

| Chip TweakDBID | Label | Payload |
| --- | --- | --- |
| `Items.ChoomAssistComfort_AssistChip` | Assist Chip | Classic all-assists + progression max |
| `Items.ChoomAssistComfort_EddiesChip` | Eddies Chip | +100000 eddies |
| `Items.ChoomAssistComfort_GhostChip` | Ghost Chip | Full stealth bundle |
| `Items.ChoomAssistComfort_AccessChip` | Access Chip | Look-at door/vehicle unlock (Open Sesame) |
| `Items.ChoomAssistComfort_GuardianChip` | Guardian Chip | Toggle: no damage taken, infinite ammo, no fall damage |

## Classic assists (Assist Chip)

Applied at Classic-tier values. `reaperChipSafety`, Immortal/Invulnerable, and Full-stealth-only rows are excluded from Classic.

| ID | Stat / special | Classic value |
| --- | --- | --- |
| carryCapacity | CarryCapacity AdditiveMultiplier | 19 (20x) |
| fallDamage | FallDamageReduction Additive | 100 (0% remaining) |
| healSpeed | HealingItemsRechargeDuration Multiplier | 0.1 |
| healMaxCharges | HealingItemMaxCharges AdditiveMultiplier | 19 |
| healCharges | HealingItemEffectiveCapacity AdditiveMultiplier | 19 |
| infiniteStamina | special / stamina regen | on |
| oxygen | Oxygen AdditiveMultiplier | 9 |
| breachTime | BreachMinigameTimerDuration AdditiveMultiplier | 9 |
| breachLoot | etc. | 9 |
| skillCheckBody/Int/Tech | *SkillCheck Additive | 20 |
| memory / memoryOnDefeat | Memory / MemoryRegen AdditiveMultiplier | 9 |
| hackCost* | *Cost Reduction Additive | 90 |
| grenade/launcher/camo/overclock/housing | gadget stats | Classic max |
| movement flags | CanCrouch, CanSprint, … | on |
| armor | Armor AdditiveMultiplier | 9 |
| explosion/dot reduction | Additive | 90 |
| adrenaline | AdditiveMultiplier | 9 |
| detection/visibility/tbhVis | Multiplier remaining ~0.1 | −90% |
| mitigationChance/Strength | Additive | 50 |
| critChance | Additive | 100 |
| overkillCrit | CritDamage Additive | 999999 |
| hackSpreadDistance/Number | AdditiveMultiplier | 8 / 4 |

## Full stealth extras (Ghost Chip only)

| ID | Value |
| --- | --- |
| detection / visibility | −95% |
| tbhVis | −90% |
| opticalCamo | 10x recharge |
| evasion | +50 |
| mitigationChance / Strength | 50 / 100 |
| qhImmunity / qhShield | +1 |

## Dropped (not in this package)

Visual Comfort, Performance, item/cyberware dumps, Reaper fact hack, Open Sesame kill/explode, CET ImGui.
