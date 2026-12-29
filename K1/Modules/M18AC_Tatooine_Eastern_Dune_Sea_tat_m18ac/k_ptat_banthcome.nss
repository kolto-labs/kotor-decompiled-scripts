// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub3();

 int sub3() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05);
 }

 int StartingConditional() {
 	if ((GetBanthaFollowLocal() == 1) && (sub3() == 0)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
