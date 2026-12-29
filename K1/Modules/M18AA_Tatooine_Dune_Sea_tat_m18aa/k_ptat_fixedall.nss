// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_06);
 }

 int StartingConditional() {
 	object oTat18_10droid_01 = GetObjectByTag("tat18_10droid_01", 0);
 	object oTat18_10droid_02 = GetObjectByTag("tat18_10droid_02", 0);
 	object oTat18_10droid_03 = GetObjectByTag("tat18_10droid_03", 0);
 	object oTat18_10droid_04 = GetObjectByTag("tat18_10droid_04", 0);
 	if ((((sub1() == 1) && (GetDroid2RiddleLocal() == 1)) && (GetDroid3RiddleLocal() == 1)) && (GetDroid4RiddleLocal() == 1)) {
 		return 1;
 	}
 	else {
 		if ((((sub1() == 1) && (GetDroid2RiddleLocal() == 1)) && (GetDroid3RiddleLocal() == 1)) && (GetIsObjectValid(oTat18_10droid_04) == FALSE)) {
 			return 1;
 		}
 		else {
 			if ((((sub1() == 1) && (GetDroid2RiddleLocal() == 1)) && (GetIsObjectValid(oTat18_10droid_03) == FALSE)) && (GetDroid4RiddleLocal() == 1)) {
 				return 1;
 			}
 			else {
 				if ((((sub1() == 1) && (GetIsObjectValid(oTat18_10droid_02) == FALSE)) && (GetDroid3RiddleLocal() == 1)) && (GetDroid4RiddleLocal() == 1)) {
 					return 1;
 				}
 				else {
 					if ((((GetIsObjectValid(oTat18_10droid_01) == FALSE) && (GetDroid2RiddleLocal() == 1)) && (GetDroid3RiddleLocal() == 1)) && (GetDroid4RiddleLocal() == 1)) {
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
