// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05);
 }

 int StartingConditional() {
 	if (sub1() == 1) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
