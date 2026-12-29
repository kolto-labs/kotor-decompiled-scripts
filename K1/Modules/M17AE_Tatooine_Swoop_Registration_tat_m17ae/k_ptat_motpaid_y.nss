// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
 }

 int StartingConditional() {
 	if (sub1() == 1) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
