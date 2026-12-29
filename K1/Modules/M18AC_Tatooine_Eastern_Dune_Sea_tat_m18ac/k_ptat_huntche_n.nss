// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub3();
 int sub1();

 int sub3() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
 }

 int sub1() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
 }

 int StartingConditional() {
 	if ((sub1() == 1) && (sub3() == 0)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
