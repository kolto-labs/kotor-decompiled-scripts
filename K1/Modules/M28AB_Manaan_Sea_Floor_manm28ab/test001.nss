// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == FALSE) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
 		RemoveSuits();
 	}
 }
