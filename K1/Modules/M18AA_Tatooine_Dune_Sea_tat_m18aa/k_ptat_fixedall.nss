#include "k_inc_tat"

int StartingConditional() {
	object oTat18_10droid_01 = GetObjectByTag("tat18_10droid_01", 0);
	object oTat18_10droid_02 = GetObjectByTag("tat18_10droid_02", 0);
	object oTat18_10droid_03 = GetObjectByTag("tat18_10droid_03", 0);
	object oTat18_10droid_04 = GetObjectByTag("tat18_10droid_04", 0);
	if (((((GetDroid1RiddleLocal() == 1) && (GetDroid2RiddleLocal() == 1)) && (GetDroid3RiddleLocal() == 1)) && (GetDroid4RiddleLocal() == 1))) {
		return 1;
	}
	else {
		if (((((GetDroid1RiddleLocal() == 1) && (GetDroid2RiddleLocal() == 1)) && (GetDroid3RiddleLocal() == 1)) && (GetIsObjectValid(oTat18_10droid_04) == 0))) {
			return 1;
		}
		else {
			if (((((GetDroid1RiddleLocal() == 1) && (GetDroid2RiddleLocal() == 1)) && (GetIsObjectValid(oTat18_10droid_03) == 0)) && (GetDroid4RiddleLocal() == 1))) {
				return 1;
			}
			else {
				if (((((GetDroid1RiddleLocal() == 1) && (GetIsObjectValid(oTat18_10droid_02) == 0)) && (GetDroid3RiddleLocal() == 1)) && (GetDroid4RiddleLocal() == 1))) {
					return 1;
				}
				else {
					if (((((GetIsObjectValid(oTat18_10droid_01) == 0) && (GetDroid2RiddleLocal() == 1)) && (GetDroid3RiddleLocal() == 1)) && (GetDroid4RiddleLocal() == 1))) {
						return 1;
					}
					else {
						return 0;
					}
				}
			}
		}
	}
}
