#include "k_inc_generic"
#include "k_inc_utility"

void StopEncounterCombat(object oZuulan) {
	object oLeader = GetPartyMemberByIndex(0);
	object oFirstCompanion = GetPartyMemberByIndex(1);
	object oSecondCompanion = GetPartyMemberByIndex(2);
	object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
	object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
	CancelCombat(oZuulan);
	CancelCombat(oLeader);
	if (GetIsObjectValid(oFirstCompanion)) {
		CancelCombat(oFirstCompanion);
	}
	if (GetIsObjectValid(oSecondCompanion)) {
		CancelCombat(oSecondCompanion);
	}
	if (GetIsObjectValid(oDan_cut_droid1)) {
		AssignCommand(oDan_cut_droid1, ActionSurrenderToEnemies());
		CancelCombat(oDan_cut_droid1);
	}
	if (GetIsObjectValid(oSecondCompanion)) {
		AssignCommand(oDan_cut_droid2, ActionSurrenderToEnemies());
		CancelCombat(oDan_cut_droid2);
	}
}

void main() {
	int nUserEvent = GetUserDefinedEventNumber();
	if ((nUserEvent == 1001)) {
	}
	else {
		if ((nUserEvent == 1002)) {
		}
		else {
			if ((nUserEvent == 1003)) {
			}
			else {
				if ((nUserEvent == 1004)) {
				}
				else {
					if ((nUserEvent == 1005)) {
					}
					else {
						if ((nUserEvent == 1006)) {
						}
						else {
							if ((nUserEvent == 1007)) {
								object oPC = GetFirstPC();
								object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
								object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
								object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
								if ((((((!GetIsObjectValid(oDan_cut_droid1)) || GetIsDead(oDan_cut_droid1)) && ((!GetIsObjectValid(oDan_cut_droid2)) || GetIsDead(oDan_cut_droid2))) && (UT_GetTalkedToBooleanFlag(oDan_cut_zuulan) == 0)) && (!GetIsInConversation(oDan_cut_zuulan)))) {
									UT_SetTalkedToBooleanFlag(oDan_cut_zuulan, 1);
									ChangeToStandardFaction(oDan_cut_droid1, 4);
									ChangeToStandardFaction(oDan_cut_droid2, 4);
									ChangeToStandardFaction(oDan_cut_zuulan, 4);
									StopEncounterCombat(oDan_cut_zuulan);
									NoClicksFor(1.2);
									DelayCommand(0.2, AssignCommand(oDan_cut_zuulan, ActionSurrenderToEnemies()));
									DelayCommand(0.4, AssignCommand(oDan_cut_zuulan, ClearAllEffects()));
									DelayCommand(1.0, AssignCommand(oDan_cut_zuulan, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
								}
							}
							else {
								if ((nUserEvent == 1008)) {
								}
								else {
									if ((nUserEvent == 1009)) {
									}
									else {
										if ((nUserEvent == 1010)) {
										}
										else {
											if ((nUserEvent == 1011)) {
											}
											else {
												if ((nUserEvent == HOSTILE_RETREAT)) {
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
