// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub4();
 int sub1();

 int sub4() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01);
 }

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05);
 }

 int StartingConditional() {
 	if (((sub1() == 1) && (GetKraytDeadGlobal() == 0)) && (sub4() == 1)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
