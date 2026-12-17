#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oPC = GetFirstPC();
		object oKas22_wookf_trig = GetObjectByTag("kas22_wookf_trig", 0);
		if (((((GetObjectSeen(GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF), OBJECT_SELF) == 0) && (GetDistanceToObject(oPC) < 20.0)) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) && (GetIsObjectValid(oKas22_wookf_trig) == 0))) {
			ClearAllActions();
			CancelCombat(OBJECT_SELF);
			ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "");
		}
	}
	else {
		if ((nUser == 1002)) {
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
