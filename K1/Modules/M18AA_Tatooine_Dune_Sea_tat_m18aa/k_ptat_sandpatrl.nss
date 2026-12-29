#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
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
