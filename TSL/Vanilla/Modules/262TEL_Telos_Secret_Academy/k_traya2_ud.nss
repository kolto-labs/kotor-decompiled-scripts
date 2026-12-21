#include "k_inc_generic"
#include "k_inc_utility"

void EndAtrisFight() {
	object oLeader = GetPartyLeader();
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
	SetCommandable(1, OBJECT_SELF);
	ClearAllEffects();
	ClearAllActions();
	CancelCombat(OBJECT_SELF);
	CancelCombat(oLeader);
	AssignCommand(oLeader, ClearAllActions());
	AssignCommand(oLeader, ActionWait(1.0));
	if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		effect efHeal = EffectHeal(GetMaxHitPoints(oLeader));
		effect efAtrisHeal = EffectHeal(GetMaxHitPoints(OBJECT_SELF));
		DelayCommand(1.0, ApplyEffectToObject(0, efHeal, oLeader, 0.0));
		DelayCommand(1.0, ApplyEffectToObject(0, efAtrisHeal, OBJECT_SELF, 0.0));
		DelayCommand(2.0, SetLocalBoolean(OBJECT_SELF, 50, 1));
		DelayCommand(1.0, ClearAllActions());
		DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
		DelayCommand(1.5, RestorePlayer());
		DelayCommand(2.0, StartAtrisEndingDialogue());
	}
	else {
		CancelCombat(GetObjectByTag("Handmaiden", 0));
		CancelCombat(GetFirstPC());
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		effect efLeaderHeal = EffectHeal(GetMaxHitPoints(oLeader));
		DelayCommand(1.0, ApplyEffectToObject(0, efLeaderHeal, oLeader, 0.0));
		DelayCommand(2.0, SetLocalBoolean(OBJECT_SELF, 50, 1));
		DelayCommand(1.0, ClearAllActions());
		DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
		DelayCommand(2.0, StartAtrisEscapeDialogue());
	}
}

void RestorePlayer() {
	SwitchPlayerCharacter((-1));
}

void StartAtrisEndingDialogue() {
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetWaypointByTag("sp_pc_atrend2"), 1));
	object oHandmaiden = SpawnAvailableNPC(4, GetLocation(GetWaypointByTag("sp_hand_atrend1")));
	SetMinOneHP(oHandmaiden, 0);
	SetMinOneHP(GetFirstPC(), 0);
	SetLockOrientationInDialog(oHandmaiden, 1);
	effect efHeal = EffectHeal(GetMaxHitPoints(GetFirstPC()));
	ApplyEffectToObject(0, efHeal, GetFirstPC(), 0.0);
	ActionStartConversation(GetFirstPC(), "atrend2", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
}

void StartAtrisEscapeDialogue() {
	object oMedChamber = GetObjectByTag("MedChamber", 0);
	AssignCommand(oMedChamber, ActionOpenDoor(oMedChamber));
	SetLocked(oMedChamber, 0);
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetWaypointByTag("sp_pc_atrend3"), 1));
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	SetLockOrientationInDialog(oHandmaiden, 0);
	AssignCommand(oHandmaiden, ActionJumpToObject(GetWaypointByTag("sp_hand_atrend3"), 1));
	ActionStartConversation(GetFirstPC(), "atrruncs", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
}

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
				if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
					object oLeader = GetPartyLeader();
					if ((GetCurrentHitPoints(oLeader) < 5)) {
						EndAtrisFight();
					}
				}
			}
			else {
				if ((nEvent == 1006)) {
					object oLeader = GetPartyLeader();
					int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
					int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
					int nHealthRatio = (nCurHP / nMaxHP);
					if ((nCurHP < 10)) {
						EndAtrisFight();
					}
				}
				else {
					if ((nEvent == 1007)) {
					}
					else {
						if ((nEvent == 1008)) {
						}
						else {
							if ((nEvent == 1009)) {
							}
							else {
								if ((nEvent == 1010)) {
								}
								else {
									if ((nEvent == 1011)) {
									}
									else {
										if ((nEvent == HOSTILE_RETREAT)) {
											UT_ReturnToBase("wp_homebase");
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
