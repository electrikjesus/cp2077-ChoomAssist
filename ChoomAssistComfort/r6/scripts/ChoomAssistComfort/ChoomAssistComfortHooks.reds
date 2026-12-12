// ChoomAssistComfort — chip consume hooks and player attach / update.
// Copyright (C) 2021-2026 Jon West <electrikjesus@gmail.com>
// SPDX-License-Identifier: GPL-3.0-or-later

public abstract class ChoomAssistComfortChips {
  public static func IsChip(tdbid: TweakDBID) -> Bool {
    return Equals(tdbid, t"Items.ChoomAssistComfort_AssistChip")
      || Equals(tdbid, t"Items.ChoomAssistComfort_EddiesChip")
      || Equals(tdbid, t"Items.ChoomAssistComfort_GhostChip")
      || Equals(tdbid, t"Items.ChoomAssistComfort_AccessChip")
      || Equals(tdbid, t"Items.ChoomAssistComfort_GuardianChip");
  }

  public static func Handle(executor: wref<GameObject>, tdbid: TweakDBID) -> Void {
    let gi = executor.GetGame();
    let sys = ChoomAssistComfortSystem.GetInstance(gi);
    if !IsDefined(sys) {
      return;
    };
    if Equals(tdbid, t"Items.ChoomAssistComfort_AssistChip") {
      sys.ApplyClassicAssists();
    } else {
      if Equals(tdbid, t"Items.ChoomAssistComfort_EddiesChip") {
        sys.AddEddies();
      } else {
        if Equals(tdbid, t"Items.ChoomAssistComfort_GhostChip") {
          sys.ApplyGhostStealth();
        } else {
          if Equals(tdbid, t"Items.ChoomAssistComfort_AccessChip") {
            sys.BypassLocksLookAt();
          } else {
            if Equals(tdbid, t"Items.ChoomAssistComfort_GuardianChip") {
              sys.ToggleGuardian();
            };
          };
        };
      };
    };
    sys.RestockChip(executor, tdbid);
  }
}

@wrapMethod(ItemActionsHelper)
public final static func ConsumeItem(executor: wref<GameObject>, itemID: ItemID, fromInventory: Bool) -> Void {
  let tdbid = ItemID.GetTDBID(itemID);
  if ChoomAssistComfortChips.IsChip(tdbid) {
    ChoomAssistComfortChips.Handle(executor, tdbid);
    return;
  };
  wrappedMethod(executor, itemID, fromInventory);
}

@wrapMethod(PlayerPuppet)
protected cb func OnGameAttached() -> Bool {
  let result = wrappedMethod();
  let sys = ChoomAssistComfortSystem.GetInstance(this.GetGame());
  if IsDefined(sys) {
    sys.EnsureChips();
    sys.StartTickLoop();
  };
  return result;
}

@wrapMethod(PlayerPuppet)
protected cb func OnMakePlayerVisibleAfterSpawn() -> Bool {
  let result = wrappedMethod();
  let sys = ChoomAssistComfortSystem.GetInstance(this.GetGame());
  if IsDefined(sys) {
    sys.EnsureChips();
    sys.StartTickLoop();
  };
  return result;
}
