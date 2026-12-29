// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub3(int intParam1);
 int sub1();

 void sub3(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04, intParam1);
 	}
 	return;
 }

 int sub1() {
 	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04);
 }

 int StartingConditional() {
 	if ((GetGlobalBoolean("kas_ChuundarDead") == TRUE) && (sub1() == 0)) {
 		sub3(1);
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
