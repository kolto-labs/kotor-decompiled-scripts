#include "k_inc_dan"

 void main() {
 	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
 		SetGlobalNumber("DAN_BASTILA_ZONE", 5);
 		AssignCommand(GetBastila(), ClearAllActions());
 		AssignCommand(GetBastila(), ActionStartConversation(GetFirstPC(), "dan15_bastila", 0, 0, 1, "", "", "", "", "", ""));
 	}
 	else {
 		ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
 	}
 }
