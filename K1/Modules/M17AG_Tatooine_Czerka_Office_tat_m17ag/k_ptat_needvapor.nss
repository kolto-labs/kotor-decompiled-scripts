// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub2();

 int sub2() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03);
 }

 int StartingConditional() {
 	object oSpeaker = GetPCSpeaker();
 	object object3 = GetItemPossessedBy(oSpeaker, "tat17_vaporator");
 	if (((GetTuskenJobGlobal() == 1) && (GetIsObjectValid(object3) == FALSE)) && (sub2() == 0)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
