// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == FALSE) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
 		AssignCommand(GetObjectByTag("man26_reptech", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 	DelayCommand(10.0, SignalEvent(OBJECT_SELF, EventUserDefined(20)));
 }
