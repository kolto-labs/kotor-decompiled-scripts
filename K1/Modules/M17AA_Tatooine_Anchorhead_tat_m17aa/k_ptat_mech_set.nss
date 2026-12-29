// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub3(int intParam1);
 void sub1(int intParam1);

 void sub3(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
 	}
 	return;
 }

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
 	}
 	return;
 }

 void main() {
 	sub1(1);
 	sub3(0);
 	GiveGoldToCreature(GetFirstPC(), 25);
 }
