// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_06);
 }

 void main() {
 	int int1 = GetUserDefinedEventNumber();
 	if (int1 == 1001) {
 		if (((sub1() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_01")) && (GetIsInConversation(OBJECT_SELF) == 0)) {
 			ActionPlayAnimation(21, 1.0, 5.0);
 		}
 		if (((GetDroid2RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_02")) && (GetIsInConversation(OBJECT_SELF) == 0)) {
 			ActionPlayAnimation(21, 1.0, 5.0);
 		}
 		if (((GetDroid3RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_03")) && (GetIsInConversation(OBJECT_SELF) == 0)) {
 			ActionPlayAnimation(21, 1.0, 5.0);
 		}
 		if (((GetDroid4RiddleLocal() == 0) && (GetTag(OBJECT_SELF) == "tat18_10droid_04")) && (GetIsInConversation(OBJECT_SELF) == 0)) {
 			ActionPlayAnimation(21, 1.0, 5.0);
 		}
 	}
 	else {
 		if (int1 == 1002) {
 		}
 		else {
 			if (int1 == 1003) {
 			}
 			else {
 				if (int1 == 1004) {
 					int int11 = GetListenPatternNumber();
 					if (int11 == (-1)) {
 						object oPC = GetFirstPC();
 						object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
 						ClearAllActions();
 						AssignCommand(oTat18_10tanis_01, ClearAllActions());
 						if (UT_GetTalkedToBooleanFlag(oTat18_10tanis_01) == TRUE) {
 							BeginConversation("", OBJECT_INVALID);
 							return;
 						}
 						else {
 							ExecuteScript("k_def_dialbool", OBJECT_SELF, int11);
 							SetTanisShoutLocal(1, oTat18_10tanis_01);
 							AssignCommand(oTat18_10tanis_01, ActionStartConversation(oTat18_10tanis_01, "", 0, 0, 1, "", "", "", "", "", ""));
 						}
 					}
 				}
 				else {
 					if (int1 == 1005) {
 					}
 					else {
 						if (int1 == 1006) {
 						}
 						else {
 							if (int1 == 1007) {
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
