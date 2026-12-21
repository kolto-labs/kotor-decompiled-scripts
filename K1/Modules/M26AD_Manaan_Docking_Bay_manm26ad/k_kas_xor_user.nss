#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
			int nGlobal = GetGlobalNumber("K_XOR_AMBUSH");
			if ((nGlobal == 1)) {
				NoClicksFor(1.2);
				DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
			}
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
							object oKas_xor2 = GetObjectByTag("kas_xor2", 0);
							object oKas_xor3 = GetObjectByTag("kas_xor3", 0);
							if ((((GetCurrentHitPoints(OBJECT_SELF) <= 20) && (!GetIsObjectValid(oKas_xor2))) && (!GetIsObjectValid(oKas_xor3)))) {
								ClearAllActions();
								DelayCommand(0.4, SurrenderToEnemies());
								DelayCommand(0.5, CancelCombat(GetPartyMemberByIndex(0)));
								DelayCommand(0.5, CancelCombat(GetPartyMemberByIndex(1)));
								DelayCommand(0.5, CancelCombat(GetPartyMemberByIndex(2)));
								DelayCommand(0.5, CancelCombat(OBJECT_SELF));
								NoClicksFor(1.2);
								DelayCommand(1.0, AssignCommand(GetObjectByTag("invis_xor_conv", 0), ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", "")));
								AdjustReputation(GetFirstPC(), OBJECT_SELF, 100);
							}
							else {
								if ((GetCurrentHitPoints(OBJECT_SELF) <= 20)) {
									UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
									GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
									ChangeToStandardFaction(OBJECT_SELF, 5);
									ClearAllActions();
									DelayCommand(0.4, SurrenderToEnemies());
									DelayCommand(0.8, PlayAnimation(28, 1.0, (-1.0)));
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
