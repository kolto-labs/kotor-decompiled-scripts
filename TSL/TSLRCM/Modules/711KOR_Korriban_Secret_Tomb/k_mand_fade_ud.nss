#include "k_inc_ai_old"
#include "k_inc_utility"
#include "k_inc_kor_quest"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetStandardFaction(OBJECT_SELF) == 1)) {
			GN_OldDetermineCombatRound(OBJECT_INVALID);
		}
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
				int nCurHP = GetCurrentHitPoints(GetFirstPC());
				if (((GetCurrentHitPoints(GetFirstPC()) < 5) && (!GetLocalBoolean(OBJECT_SELF, 42)))) {
					SetLocalBoolean(OBJECT_SELF, 42, 1);
					SurrenderToEnemies();
					CancelCombat(GetFirstPC());
					NoClicksFor(1.2);
					DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
					QuestFail();
				}
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
							if (((GetCurrentHitPoints(OBJECT_SELF) < 5) && (!GetLocalBoolean(OBJECT_SELF, 40)))) {
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								SetXP(GetFirstPC(), (((GetLevelByPosition(1, OBJECT_SELF) - 1) * 50) + GetXP(GetFirstPC())));
								DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
								if ((GetGlobalNumber("711KOR_Vision_Track") == 3)) {
									int nGlobal = GetGlobalNumber("711KOR_Mand_Dead");
									AurPostString(("Mandies Killed: " + IntToString(nGlobal)), 5, 5, 2.0);
									if ((nGlobal == 5)) {
										QuestSuccess();
									}
									IncrementGlobalNumber("711KOR_Mand_Dead", 1);
								}
								if (((GetGlobalNumber("711KOR_Vision_Track") == 1) && (GetTag(OBJECT_SELF) == "npc_v_malak"))) {
									QuestSuccess();
								}
								if ((GetGlobalNumber("711KOR_Vision_Track") >= 5)) {
									QuestSuccess();
								}
							}
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == 1011)) {
											}
											else {
												if ((nUser == HOSTILE_RETREAT)) {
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
