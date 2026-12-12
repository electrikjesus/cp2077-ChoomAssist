// ChoomAssistComfort — ScriptableSystem holding assist / ghost / guardian state.
// Copyright (C) 2021-2026 Jon West <electrikjesus@gmail.com>
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Door / vehicle unlock logic adapted from Open Sesame by Mingming Cui (GPL-3.0).

public class ChoomAssistComfortSystem extends ScriptableSystem {
  private let m_assistActive: Bool;
  private let m_ghostActive: Bool;
  private let m_guardianActive: Bool;
  private let m_assistMods: array<ref<gameStatModifierData>>;
  private let m_ghostMods: array<ref<gameStatModifierData>>;
  private let m_guardianMods: array<ref<gameStatModifierData>>;
  private let m_progressionDone: Bool;
  private let m_tickStarted: Bool;

  public static func GetInstance(gi: GameInstance) -> ref<ChoomAssistComfortSystem> {
    return GameInstance.GetScriptableSystemsContainer(gi).Get(n"ChoomAssistComfortSystem") as ChoomAssistComfortSystem;
  }

  private func OnAttach() -> Void {
    this.m_assistActive = false;
    this.m_ghostActive = false;
    this.m_guardianActive = false;
    this.m_progressionDone = false;
    this.m_tickStarted = false;
  }

  public func IsGuardianActive() -> Bool {
    return this.m_guardianActive;
  }

  private func LogMsg(msg: String) -> Void {
    FTLog("[ChoomAssistComfort] " + msg);
  }

  private func Player() -> wref<PlayerPuppet> {
    return GameInstance.GetPlayerSystem(this.GetGameInstance()).GetLocalPlayerMainGameObject() as PlayerPuppet;
  }

  private func ClearAssistMods() -> Void {
    let player = this.Player();
    if IsDefined(player) {
      let stats = GameInstance.GetStatsSystem(this.GetGameInstance());
      let id: StatsObjectID = Cast<StatsObjectID>(player.GetEntityID());
      let i = 0;
      while i < ArraySize(this.m_assistMods) {
        stats.RemoveModifier(id, this.m_assistMods[i]);
        i += 1;
      };
    };
    ArrayClear(this.m_assistMods);
  }

  private func ClearGhostMods() -> Void {
    let player = this.Player();
    if IsDefined(player) {
      let stats = GameInstance.GetStatsSystem(this.GetGameInstance());
      let id: StatsObjectID = Cast<StatsObjectID>(player.GetEntityID());
      let i = 0;
      while i < ArraySize(this.m_ghostMods) {
        stats.RemoveModifier(id, this.m_ghostMods[i]);
        i += 1;
      };
    };
    ArrayClear(this.m_ghostMods);
  }

  private func ClearGuardianMods() -> Void {
    let player = this.Player();
    if IsDefined(player) {
      let stats = GameInstance.GetStatsSystem(this.GetGameInstance());
      let id: StatsObjectID = Cast<StatsObjectID>(player.GetEntityID());
      let i = 0;
      while i < ArraySize(this.m_guardianMods) {
        stats.RemoveModifier(id, this.m_guardianMods[i]);
        i += 1;
      };
    };
    ArrayClear(this.m_guardianMods);
  }

  private func PushAssistMod(stat: gamedataStatType, kind: gameStatModifierType, value: Float) -> Void {
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    let mod = RPGManager.CreateStatModifier(stat, kind, value);
    GameInstance.GetStatsSystem(this.GetGameInstance()).AddModifier(Cast<StatsObjectID>(player.GetEntityID()), mod);
    ArrayPush(this.m_assistMods, mod);
  }

  private func PushGhostMod(stat: gamedataStatType, kind: gameStatModifierType, value: Float) -> Void {
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    let mod = RPGManager.CreateStatModifier(stat, kind, value);
    GameInstance.GetStatsSystem(this.GetGameInstance()).AddModifier(Cast<StatsObjectID>(player.GetEntityID()), mod);
    ArrayPush(this.m_ghostMods, mod);
  }

  private func PushGuardianMod(stat: gamedataStatType, kind: gameStatModifierType, value: Float) -> Void {
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    let mod = RPGManager.CreateStatModifier(stat, kind, value);
    GameInstance.GetStatsSystem(this.GetGameInstance()).AddModifier(Cast<StatsObjectID>(player.GetEntityID()), mod);
    ArrayPush(this.m_guardianMods, mod);
  }

  public func ApplyClassicAssists() -> Void {
    this.ClearAssistMods();
    this.m_assistActive = true;

    this.PushAssistMod(gamedataStatType.CarryCapacity, gameStatModifierType.AdditiveMultiplier, 19.0);
    this.PushAssistMod(gamedataStatType.FallDamageReduction, gameStatModifierType.Additive, 100.0);
    this.PushAssistMod(gamedataStatType.HealingItemsRechargeDuration, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.HealingItemMaxCharges, gameStatModifierType.AdditiveMultiplier, 19.0);
    this.PushAssistMod(gamedataStatType.HealingItemsCharges, gameStatModifierType.AdditiveMultiplier, 19.0);
    this.PushAssistMod(gamedataStatType.Stamina, gameStatModifierType.Additive, 99999999.0);
    this.PushAssistMod(gamedataStatType.Oxygen, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.MinigameTimeLimitExtension, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.MinigameMaterialsEarned, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.StrengthSkillcheckBonus, gameStatModifierType.Additive, 20.0);
    this.PushAssistMod(gamedataStatType.IntelligenceSkillcheckBonus, gameStatModifierType.Additive, 20.0);
    this.PushAssistMod(gamedataStatType.TechnicalAbilitySkillcheckBonus, gameStatModifierType.Additive, 20.0);
    this.PushAssistMod(gamedataStatType.Memory, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.RestoreMemoryOnDefeat, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.UltimateMemoryCostReduction, gameStatModifierType.Additive, 90.0);
    this.PushAssistMod(gamedataStatType.DeviceMemoryCostReduction, gameStatModifierType.Additive, 90.0);
    this.PushAssistMod(gamedataStatType.StealthHacksCostReduction, gameStatModifierType.Additive, 90.0);
    this.PushAssistMod(gamedataStatType.GrenadesRechargeDuration, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.GrenadesMaxCharges, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.ProjectileLauncherRechargeDuration, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.ProjectileLauncherMaxCharges, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.CWMaskRechargeDuration, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.CWMaskMaxCharges, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.CyberdeckOverclockCooldown, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.HousingBuffsDurationBonus, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.CanCrouch, gameStatModifierType.Additive, 1.0);
    this.PushAssistMod(gamedataStatType.CanSprint, gameStatModifierType.Additive, 1.0);
    this.PushAssistMod(gamedataStatType.CanJump, gameStatModifierType.Additive, 1.0);
    this.PushAssistMod(gamedataStatType.HasDodge, gameStatModifierType.Additive, 1.0);
    this.PushAssistMod(gamedataStatType.HasDoubleJump, gameStatModifierType.Additive, 1.0);
    this.PushAssistMod(gamedataStatType.HasSmartLink, gameStatModifierType.Additive, 1.0);
    this.PushAssistMod(gamedataStatType.Armor, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.DamageReductionExplosion, gameStatModifierType.Additive, 90.0);
    this.PushAssistMod(gamedataStatType.DamageReductionDamageOverTime, gameStatModifierType.Additive, 90.0);
    this.PushAssistMod(gamedataStatType.Adrenaline, gameStatModifierType.AdditiveMultiplier, 9.0);
    this.PushAssistMod(gamedataStatType.Detection, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.Visibility, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.TBHsVisibilityCooldown, gameStatModifierType.Multiplier, 0.1);
    this.PushAssistMod(gamedataStatType.MitigationChance, gameStatModifierType.Additive, 50.0);
    this.PushAssistMod(gamedataStatType.MitigationStrength, gameStatModifierType.AdditiveMultiplier, 0.5);
    this.PushAssistMod(gamedataStatType.CritChance, gameStatModifierType.Additive, 100.0);
    this.PushAssistMod(gamedataStatType.CritDamage, gameStatModifierType.Additive, 999999.0);
    this.PushAssistMod(gamedataStatType.QuickHackSpreadDistance, gameStatModifierType.AdditiveMultiplier, 8.0);
    this.PushAssistMod(gamedataStatType.QuickHackSpreadNumber, gameStatModifierType.AdditiveMultiplier, 4.0);

    this.ApplyProgressionOnce();
    this.LogMsg("Assist Chip: Classic all-assists on.");
  }

  public func ApplyGhostStealth() -> Void {
    this.ClearGhostMods();
    this.m_ghostActive = true;
    this.PushGhostMod(gamedataStatType.Detection, gameStatModifierType.Multiplier, 0.05);
    this.PushGhostMod(gamedataStatType.Visibility, gameStatModifierType.Multiplier, 0.05);
    this.PushGhostMod(gamedataStatType.TBHsVisibilityCooldown, gameStatModifierType.Multiplier, 0.1);
    this.PushGhostMod(gamedataStatType.OpticalCamoRechargeDuration, gameStatModifierType.Multiplier, 0.1);
    this.PushGhostMod(gamedataStatType.Evasion, gameStatModifierType.Additive, 50.0);
    this.PushGhostMod(gamedataStatType.MitigationChance, gameStatModifierType.Additive, 50.0);
    this.PushGhostMod(gamedataStatType.MitigationStrength, gameStatModifierType.AdditiveMultiplier, 1.0);
    this.PushGhostMod(gamedataStatType.QuickHackImmunity, gameStatModifierType.AdditiveMultiplier, 1.0);
    this.PushGhostMod(gamedataStatType.QuickhackShield, gameStatModifierType.AdditiveMultiplier, 1.0);
    this.LogMsg("Ghost Chip: Full stealth on.");
  }

  public func ToggleGuardian() -> Void {
    if this.m_guardianActive {
      this.DisableGuardian();
      this.LogMsg("Guardian Chip: God mode off.");
    } else {
      this.EnableGuardian();
      this.LogMsg("Guardian Chip: God mode on (no damage taken, infinite ammo, no fall damage).");
    }
  }

  private func EnableGuardian() -> Void {
    this.ClearGuardianMods();
    this.m_guardianActive = true;
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    let id = player.GetEntityID();
    GameInstance.GetGodModeSystem(this.GetGameInstance()).AddGodMode(id, gameGodModeType.Invulnerable, n"ChoomAssistComfort");
    StatusEffectHelper.ApplyStatusEffect(player, t"BaseStatusEffect.Invulnerable");
    this.PushGuardianMod(gamedataStatType.FallDamageReduction, gameStatModifierType.Additive, 100.0);
    this.RefillAmmo(player);
  }

  private func DisableGuardian() -> Void {
    let player = this.Player();
    if IsDefined(player) {
      let id = player.GetEntityID();
      GameInstance.GetGodModeSystem(this.GetGameInstance()).RemoveGodMode(id, gameGodModeType.Invulnerable, n"ChoomAssistComfort");
      StatusEffectHelper.RemoveStatusEffect(player, t"BaseStatusEffect.Invulnerable");
    }
    this.ClearGuardianMods();
    this.m_guardianActive = false;
  }

  public func AddEddies() -> Void {
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    GameInstance.GetTransactionSystem(this.GetGameInstance()).GiveItemByTDBID(player, t"Items.money", 100000);
    this.LogMsg("Eddies Chip: +100000 eddies.");
  }

  private func ApplyProgressionOnce() -> Void {
    if this.m_progressionDone {
      return;
    }
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    let data = PlayerDevelopmentSystem.GetInstance(player).GetDevelopmentData(player);
    if !IsDefined(data) {
      return;
    }
    data.SetAttribute(gamedataStatType.Strength, 20.0);
    data.SetAttribute(gamedataStatType.Reflexes, 20.0);
    data.SetAttribute(gamedataStatType.TechnicalAbility, 20.0);
    data.SetAttribute(gamedataStatType.Intelligence, 20.0);
    data.SetAttribute(gamedataStatType.Cool, 20.0);
    data.AddDevelopmentPoints(5, gamedataDevelopmentPointType.Attribute);
    data.AddDevelopmentPoints(5, gamedataDevelopmentPointType.Primary);
    this.GrantSkillbooks(player);
    this.m_progressionDone = true;
    this.LogMsg("Progression: attributes, points, skillbooks.");
  }

  private func GrantSkillbooks(player: wref<PlayerPuppet>) -> Void {
    let ts = GameInstance.GetTransactionSystem(this.GetGameInstance());
    ts.GiveItemByTDBID(player, t"Items.BodySkill_Skillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.BodySkill_Skillbook_Legendary", 1);
    ts.GiveItemByTDBID(player, t"Items.CoolSkill_Skillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.CoolSkill_Skillbook_Legendary", 1);
    ts.GiveItemByTDBID(player, t"Items.IntelligenceSkill_Skillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.IntelligenceSkill_Skillbook_Legendary", 1);
    ts.GiveItemByTDBID(player, t"Items.ReflexesSkill_Skillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.ReflexesSkill_Skillbook_Legendary", 1);
    ts.GiveItemByTDBID(player, t"Items.TechnicalAbilitySkill_Skillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.TechnicalAbilitySkill_Skillbook_Legendary", 1);
    ts.GiveItemByTDBID(player, t"Items.Espionage_Skillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.PerkPointSkillbook", 1);
    ts.GiveItemByTDBID(player, t"Items.AttributePointSkillbook", 1);
  }

  // Adapted from Open Sesame (Mingming Cui, GPL-3.0): look-at door / vehicle unlock only.
  public func BypassLocksLookAt() -> Void {
    let player = this.Player();
    if !IsDefined(player) {
      return;
    }
    let target = GameInstance.GetTargetingSystem(this.GetGameInstance()).GetLookAtObject(player);
    if !IsDefined(target) {
      this.LogMsg("Bypass locks: nothing under the reticle.");
      return;
    }
    let door = target as Door;
    if IsDefined(door) {
      let ps = door.GetDevicePS();
      if IsDefined(ps) {
        if ps.IsSealed() {
          ps.ToggleSealOnDoor();
        };
        if ps.IsLocked() {
          ps.ToggleLockOnDoor();
        };
      };
      door.OpenDoor();
      this.LogMsg("Bypass locks: door opened.");
      return;
    };
    let fake = target as FakeDoor;
    if IsDefined(fake) {
      this.LogMsg("Bypass locks: fake door cannot open.");
      return;
    };
    let vehicle = target as VehicleObject;
    if IsDefined(vehicle) {
      if vehicle.IsDestroyed() {
        this.LogMsg("Bypass locks: vehicle destroyed.");
        return;
      };
      let vehPS = vehicle.GetVehiclePS();
      let vehComp = vehicle.GetVehicleComponent();
      if IsDefined(vehPS) {
        vehPS.UnlockAllVehDoors();
      };
      if IsDefined(vehComp) {
        vehComp.HonkAndFlash();
      };
      this.LogMsg("Bypass locks: vehicle doors unlocked.");
      return;
    };
    this.LogMsg("Bypass locks: look at a door or vehicle.");
  }

  public func EnsureChips() -> Void {
    let player = this.Player();
    if !IsDefined(player) {
      return;
    };
    this.EnsureOneChip(player, t"Items.ChoomAssistComfort_AssistChip");
    this.EnsureOneChip(player, t"Items.ChoomAssistComfort_EddiesChip");
    this.EnsureOneChip(player, t"Items.ChoomAssistComfort_GhostChip");
    this.EnsureOneChip(player, t"Items.ChoomAssistComfort_AccessChip");
    this.EnsureOneChip(player, t"Items.ChoomAssistComfort_GuardianChip");
  }

  private func EnsureOneChip(player: wref<PlayerPuppet>, tdbid: TweakDBID) -> Void {
    let ts = GameInstance.GetTransactionSystem(this.GetGameInstance());
    let itemID = ItemID.FromTDBID(tdbid);
    if ts.GetItemQuantity(player, itemID) < 1 {
      ts.GiveItemByTDBID(player, tdbid, 1);
    };
  }

  public func RestockChip(player: wref<GameObject>, tdbid: TweakDBID) -> Void {
    GameInstance.GetTransactionSystem(this.GetGameInstance()).GiveItemByTDBID(player, tdbid, 1);
  }

  public func StartTickLoop() -> Void {
    if this.m_tickStarted {
      return;
    };
    this.m_tickStarted = true;
    this.QueueTick();
  }

  public func QueueTick() -> Void {
    let cb = new ChoomAssistComfortTickCallback();
    cb.m_sys = this;
    GameInstance.GetDelaySystem(this.GetGameInstance()).DelayCallback(cb, 1.0);
  }

  public func OnDelayedTick() -> Void {
    this.EnsureChips();
    if this.m_guardianActive {
      let player = this.Player();
      if IsDefined(player) {
        this.RefillAmmo(player);
      };
    };
    this.QueueTick();
  }

  private func RefillAmmo(player: wref<PlayerPuppet>) -> Void {
    let ts = GameInstance.GetTransactionSystem(this.GetGameInstance());
    ts.GiveItemByTDBID(player, t"Ammo.HandgunAmmo", 30);
    ts.GiveItemByTDBID(player, t"Ammo.RifleAmmo", 30);
    ts.GiveItemByTDBID(player, t"Ammo.ShotgunAmmo", 20);
    ts.GiveItemByTDBID(player, t"Ammo.SniperRifleAmmo", 10);
    ts.GiveItemByTDBID(player, t"Ammo.Special", 10);
  }
}

public class ChoomAssistComfortTickCallback extends DelayCallback {
  public let m_sys: wref<ChoomAssistComfortSystem>;

  public func Call() -> Void {
    if IsDefined(this.m_sys) {
      this.m_sys.OnDelayedTick();
    };
  }
}
