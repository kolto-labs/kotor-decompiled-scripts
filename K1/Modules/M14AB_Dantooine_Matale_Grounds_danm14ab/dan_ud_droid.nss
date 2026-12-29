#include "k_inc_generic"
#include "k_inc_utility"

void sub3(object objectParam1);

void sub3(object objectParam1) {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
	object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
	CancelCombat(objectParam1);
	CancelCombat(oNPC);
	if (GetIsObjectValid(oMember)) {
		CancelCombat(oMember);
	}
	if (GetIsObjectValid(oMember2)) {
		CancelCombat(oMember2);
	}
	if (GetIsObjectValid(oDan_cut_droid1)) {
		AssignCommand(oDan_cut_droid1, ActionSurrenderToEnemies());
		CancelCombat(oDan_cut_droid1);
	}
	if (GetIsObjectValid(oMember2)) {
		AssignCommand(oDan_cut_droid2, ActionSurrenderToEnemies());
		CancelCombat(oDan_cut_droid2);
	}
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
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
								object oPC = GetFirstPC();
								object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
								object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
								object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
								if (((((!GetIsObjectValid(oDan_cut_droid1)) || GetIsDead(oDan_cut_droid1)) && ((!GetIsObjectValid(oDan_cut_droid2)) || GetIsDead(oDan_cut_droid2))) && (UT_GetTalkedToBooleanFlag(oDan_cut_zuulan) == FALSE)) && (!GetIsInConversation(oDan_cut_zuulan))) {
									UT_SetTalkedToBooleanFlag(oDan_cut_zuulan, 1);
									ChangeToStandardFaction(oDan_cut_droid1, 4);
									ChangeToStandardFaction(oDan_cut_droid2, 4);
									ChangeToStandardFaction(oDan_cut_zuulan, 4);
									sub3(oDan_cut_zuulan);
									NoClicksFor(1.2);
									DelayCommand(0.2, AssignCommand(oDan_cut_zuulan, ActionSurrenderToEnemies()));
									DelayCommand(0.4, AssignCommand(oDan_cut_zuulan, ClearAllEffects()));
									DelayCommand(1.0, AssignCommand(oDan_cut_zuulan, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
								}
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
