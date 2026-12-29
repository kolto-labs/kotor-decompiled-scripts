#include "k_inc_generic"
#include "k_inc_utility"

// Prototypes
void sub2();
void sub1();

void sub2() {
	ApplyEffectToObject(0, EffectHeal(GetMaxHitPoints(GetFirstPC())), GetFirstPC(), 0.0);
	RemoveAvailableNPC(7);
	SetMinOneHP(GetFirstPC(), 0);
	SetGlobalBoolean("MAL_TURNINTO_REMOTE", 1);
	AssignCommand(GetFirstPC(), DelayCommand(0.5, StartNewModule("901MAL", "wp_remote_start", "", "", "", "", "", "")));
	DestroyObject(GetObjectByTag("Hanharr", 0), 0.0, 0, 0.0, 0);
}

void sub1() {
	SwitchPlayerCharacter((-1));
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
				int nCurHP = GetCurrentHitPoints(GetPartyLeader());
				if ((nCurHP < 5) && (!GetLocalBoolean(OBJECT_SELF, 40))) {
					SetGlobalNumber("000_Mira_Dead", 1);
					SetLocalBoolean(OBJECT_SELF, 40, 1);
					ChangeToStandardFaction(OBJECT_SELF, 5);
					SurrenderToEnemies();
					CancelCombat(OBJECT_SELF);
					CancelCombat(GetPartyLeader());
					NoClicksFor(4.0);
					ClearAllActions();
					AssignCommand(GetPartyLeader(), ClearAllActions());
					ClearAllEffects();
					AssignCommand(GetPartyLeader(), ClearAllEffects());
					ActionPlayAnimation(107, 1.0, 1.0);
					DelayCommand(0.1, AssignCommand(GetPartyLeader(), ActionPlayAnimation(26, 1.0, (-1.0))));
					SetLocalBoolean(OBJECT_SELF, SW_FLAG_AI_OFF, 1);
					DelayCommand(2.0, SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0));
					DelayCommand(2.0, SetFadeUntilScript());
					DelayCommand(4.0, sub1());
					DelayCommand(4.2, sub2());
				}
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
							int int6 = GetCurrentHitPoints(OBJECT_SELF);
							if ((int6 < 10) && (!GetLocalBoolean(OBJECT_SELF, 40))) {
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								ChangeToStandardFaction(OBJECT_SELF, 5);
								SurrenderToEnemies();
								CancelCombat(OBJECT_SELF);
								CancelCombat(GetPartyLeader());
								NoClicksFor(4.0);
								ClearAllActions();
								AssignCommand(GetPartyLeader(), ClearAllActions());
								ClearAllEffects();
								AssignCommand(GetPartyLeader(), ClearAllEffects());
								SetLocalBoolean(OBJECT_SELF, SW_FLAG_AI_OFF, 1);
								DelayCommand(0.8, AssignCommand(GetPartyLeader(), ActionStartConversation(OBJECT_SELF, "902mira", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
								SetGlobalFadeOut(0.1, 0.5, 0.0, 0.0, 0.0);
								DelayCommand(0.6, ActionJumpToLocation(GetLocation(GetWaypointByTag("sp_hanharr_end"))));
								DelayCommand(0.6, AssignCommand(GetPartyLeader(), ActionJumpToLocation(GetLocation(GetWaypointByTag("sp_mira_end")))));
								object oPortcullis1 = GetObjectByTag("Portcullis1", 0);
								DelayCommand(0.5, SetLocked(oPortcullis1, 0));
								DelayCommand(2.0, AssignCommand(oPortcullis1, ActionOpenDoor(oPortcullis1)));
							}
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
	}
}
