// GetStringByStrRef hotfix

#include "k_inc_man"

 int StartingConditional() {
 	int int1 = ((GetGlobalNumber("MAN_SHOP") == 1) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02));
 	if (int1) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 0);
 	}
 	return int1;
 }
