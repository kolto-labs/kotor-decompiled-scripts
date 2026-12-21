#include "k_inc_tat"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((((GetDroid1RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_01")) && (GetIsInConversation(OBJECT_SELF) == 0))) {
			ActionPlayAnimation(21, 1.0, 5.0);
		}
		if ((((GetDroid2RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_02")) && (GetIsInConversation(OBJECT_SELF) == 0))) {
			ActionPlayAnimation(21, 1.0, 5.0);
		}
		if ((((GetDroid3RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_03")) && (GetIsInConversation(OBJECT_SELF) == 0))) {
			ActionPlayAnimation(21, 1.0, 5.0);
		}
		if ((((GetDroid4RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_04")) && (GetIsInConversation(OBJECT_SELF) == 0))) {
			ActionPlayAnimation(21, 1.0, 5.0);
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
					int nPattern = GetListenPatternNumber();
					if ((nPattern == (-1))) {
						object oPC = GetFirstPC();
						object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
						ClearAllActions();
						AssignCommand(oTat18_10tanis_01, ClearAllActions());
						if ((UT_GetTalkedToBooleanFlag(oTat18_10tanis_01) == 1)) {
							BeginConversation("", OBJECT_INVALID);
							return;
						}
						else {
							ExecuteScript("k_def_dialbool", OBJECT_SELF, nPattern);
							SetTanisShoutLocal(1, oTat18_10tanis_01);
							AssignCommand(oTat18_10tanis_01, ActionStartConversation(oTat18_10tanis_01, "", 0, 0, 1, "", "", "", "", "", ""));
						}
					}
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
