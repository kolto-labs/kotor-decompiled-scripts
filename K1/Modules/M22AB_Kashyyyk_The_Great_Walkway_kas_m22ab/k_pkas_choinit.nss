#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		object oPC = GetFirstPC();
		object oKas22_wookf_trig = GetObjectByTag("kas22_wookf_trig", 0);
		if (((((GetObjectSeen(GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF), OBJECT_SELF) == 0) && (GetDistanceToObject(oPC) < 20.0)) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) && (GetIsObjectValid(oKas22_wookf_trig) == 0))) {
			ClearAllActions();
			CancelCombat(OBJECT_SELF);
			ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "");
		}
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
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
											if ((int1 == HOSTILE_RETREAT)) {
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
