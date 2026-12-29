// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 void sub4(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
 	}
 }

 int sub2() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
 }

 int sub1() {
 	return GetGlobalNumber("man_ManaanRaceState");
 }

 int StartingConditional() {
 	if ((sub1() > 0) && (sub2() == 0)) {
 		sub4(1);
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
