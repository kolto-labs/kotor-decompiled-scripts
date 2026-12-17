#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		int nRandom = Random(3);
		int int5 = Random(9);
		object object1 = GetItemPossessedBy(OBJECT_SELF, "tat17_sandperdis");
		object oTat18_sandpatrol = GetObjectByTag("tat18_sandpatrol", int5);
		if (((GetIsObjectValid(object1) == 1) && ((GetGlobalBoolean("tat_TuskenMad") == 1) || (GetGlobalBoolean("tat_TuskenJob") == 1)))) {
			DestroyObject(object1, 0.0, 0, 0.0);
		}
		if (((nRandom == 0) && (GetIsInCombat(OBJECT_SELF) == 0))) {
			ActionMoveToObject(oTat18_sandpatrol, 0, 1.0);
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
