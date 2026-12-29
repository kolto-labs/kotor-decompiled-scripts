#include "k_inc_hawk"

// Prototypes
void sub6(string stringParam1);
void sub5();
void sub4();
void sub3();
void sub2(int intParam1, int intParam2);
void sub1();

void sub6(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void sub5() {
	object oMedChamber = GetObjectByTag("MedChamber", 0);
	AssignCommand(oMedChamber, ActionOpenDoor(oMedChamber));
	SetLocked(oMedChamber, 0);
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetWaypointByTag("sp_pc_atrend3"), 1));
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	SetLockOrientationInDialog(oHandmaiden, 0);
	AssignCommand(oHandmaiden, ActionJumpToObject(GetWaypointByTag("sp_hand_atrend3"), 1));
	ActionStartConversation(GetFirstPC(), "atrruncs", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
}

void sub4() {
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetWaypointByTag("sp_pc_atrend2"), 1));
	object object3 = SpawnAvailableNPC(4, GetLocation(GetWaypointByTag("sp_hand_atrend1")));
	SetMinOneHP(object3, 0);
	SetMinOneHP(GetFirstPC(), 0);
	SetLockOrientationInDialog(object3, 1);
	effect efHeal = EffectHeal(GetMaxHitPoints(GetFirstPC()));
	ApplyEffectToObject(0, efHeal, GetFirstPC(), 0.0);
	ActionStartConversation(GetFirstPC(), "atrend2", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
}

void sub3() {
	SwitchPlayerCharacter((-1));
}

void sub2(int intParam1, int intParam2) {
	SetLocalBoolean(OBJECT_SELF, intParam1, intParam2);
}

void sub1() {
	object oLeader = GetPartyLeader();
	sub2(SW_FLAG_AI_OFF, 1);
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
		effect effect3 = EffectHeal(GetMaxHitPoints(OBJECT_SELF));
		DelayCommand(1.0, ApplyEffectToObject(0, efHeal, oLeader, 0.0));
		DelayCommand(1.0, ApplyEffectToObject(0, effect3, OBJECT_SELF, 0.0));
		DelayCommand(2.0, SetLocalBoolean(OBJECT_SELF, 50, 1));
		DelayCommand(1.0, ClearAllActions());
		DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
		DelayCommand(1.5, sub3());
		DelayCommand(2.0, sub4());
	}
	else {
		CancelCombat(GetObjectByTag("Handmaiden", 0));
		CancelCombat(GetFirstPC());
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		effect effect5 = EffectHeal(GetMaxHitPoints(oLeader));
		DelayCommand(1.0, ApplyEffectToObject(0, effect5, oLeader, 0.0));
		DelayCommand(2.0, SetLocalBoolean(OBJECT_SELF, 50, 1));
		DelayCommand(1.0, ClearAllActions());
		DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
		DelayCommand(2.0, sub5());
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
				if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
					object oLeader = GetPartyLeader();
					if ((GetCurrentHitPoints(oLeader) < 5)) {
						sub1();
					}
				}
			}
			else {
				if ((int1 == 1006)) {
					object object3 = GetPartyLeader();
					int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
					int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
					int int9 = (nCurHP / nMaxHP);
					if ((nCurHP < 10)) {
						sub1();
					}
				}
				else {
					if ((int1 == 1007)) {
					}
					else {
						if ((int1 == 1008)) {
						}
						else {
							if ((int1 == 1009)) {
							}
							else {
								if ((int1 == 1010)) {
								}
								else {
									if ((int1 == 1011)) {
									}
									else {
										if ((int1 == HOSTILE_RETREAT)) {
											sub6("wp_homebase");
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
