// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
 }

 int StartingConditional() {
 	if (sub1() == 0) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
