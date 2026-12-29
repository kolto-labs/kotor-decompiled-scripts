#include "k_inc_dan"

 void main() {
 	object oEntering = GetEnteringObject();
 	object object3 = GetBastila();
 	if (((GetIsPC(oEntering) && (GetGlobalBoolean("DAN_VISION_DONE") == 0)) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0))) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
 		SetGlobalNumber("DAN_BASTILA_ZONE", 4);
 		ActionStartConversation(oEntering, "dan15_bastila", 0, 0, 1, "", "", "", "", "", "");
 	}
 }
